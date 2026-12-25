; ==========================================================================
; Ultima I (Pony Canyon) para MSX2: las mazmorras, DG.COM
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ======================================================================
; CODIGO 0x0100..0x0103  (3 bytes)
; ======================================================================


arranque:
	jp arranque_c		;0100   ; vuelve con arranque_c()

; ----------------------------------------------------------------------
; DATOS error_de_disco_ultimo: Lo que apunto error_de_disco
;   0x0103..0x0105  (2 bytes)
DATA_error_de_disco_ultimo:
	defb 000h,000h	; 0103

; ======================================================================
; CODIGO 0x0105..0x014a  (69 bytes)
; ======================================================================


arranque_c:		; La pila al final de la memoria, el recuperador de errores de disco a 0xD700 y la linea de ordenes acabada en cero
	ld hl,(00006h)		;0105
	ld sp,hl			;0108
	xor a			;0109
	ld (00103h),a		;010a   ; error_de_disco_ultimo = 0
	ld de,0d700h		;010d
	ld hl,error_de_disco		;0110
	ld bc,00017h		;0113
	ldir		;0116   ; copia(0xD700 <- &error_de_disco, 23)
	ld hl,00080h		;0118
	ld e,(hl)			;011b
	ld d,000h		;011c
	inc hl			;011e
	ex de,hl			;011f
	add hl,de			;0120
	ld (hl),000h		;0121   ; *(v0080+129) = 0
	ex de,hl			;0123
	jp _main		;0124   ; vuelve con _main(129)
error_de_disco:		; Se copia a 0xD700; MSX-DOS lo llama cuando falla el disco: apunta el error y decide si se reintenta
	ld hl,00103h		;0127
	ld a,(hl)			;012a
	or a			;012b
	jr nz,error_de_disco_0137		;012c   ; HL = 259; C = C; A = error_de_disco_ultimo; if (error_de_disco_ultimo) a 0x0137
	bit 7,c		;012e   ; bit 7,c
	jr nz,error_de_disco_013A		;0130   ; if (nz?) a 0x013A
	or 00ah		;0132
	jr z,error_de_disco_013A		;0134   ; if (!(A|10)) a 0x013A
	ld (hl),c			;0136   ; *HL = (char)BC
error_de_disco_0137:
	ld c,000h		;0137
	ret			;0139
error_de_disco_013A:
	ld (hl),c			;013a   ; *HL = (char)BC
	ld c,002h		;013b
	ret			;013d
ultimo_error:		; El error de disco apuntado; lo borra
	push af			;013e
	ld hl,00103h		;013f
	ld a,(hl)			;0142
	ld (hl),000h		;0143   ; error_de_disco_ultimo = 0
	ld l,a			;0145
	ld h,000h		;0146
	pop af			;0148
	ret			;0149

; ----------------------------------------------------------------------
; DATOS nombre: El nombre del personaje. Aqui empieza la ficha, 180 bytes, que
;   es lo primero que se graba
;   0x014a..0x015a  (16 bytes)
DATA_nombre:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 014a  ................

; ----------------------------------------------------------------------
; DATOS raza: 0 humano, 1 elfo, 2 enano, 3 bobbit
;   0x015a..0x015c  (2 bytes)
DATA_raza:
	defb 000h,000h	; 015a

; ----------------------------------------------------------------------
; DATOS oficio: 0 guerrero, 1 clerigo, 2 mago, 3 ladron
;   0x015c..0x015e  (2 bytes)
DATA_oficio:
	defb 000h,000h	; 015c

; ----------------------------------------------------------------------
; DATOS sexo: 0 hombre, 1 mujer
;   0x015e..0x0160  (2 bytes)
DATA_sexo:
	defb 000h,000h	; 015e

; ----------------------------------------------------------------------
; DATOS vida: Los puntos de vida. Los seis atributos que siguen se nombran
;   tambien desde aqui: vida[1] a vida[6]
;   0x0160..0x0162  (2 bytes)
DATA_vida:
	defb 000h,000h	; 0160

; ----------------------------------------------------------------------
; DATOS fuerza
;   0x0162..0x0164  (2 bytes)
DATA_fuerza:
	defb 000h,000h	; 0162

; ----------------------------------------------------------------------
; DATOS agilidad
;   0x0164..0x0166  (2 bytes)
DATA_agilidad:
	defb 000h,000h	; 0164

; ----------------------------------------------------------------------
; DATOS aguante
;   0x0166..0x0168  (2 bytes)
DATA_aguante:
	defb 000h,000h	; 0166

; ----------------------------------------------------------------------
; DATOS carisma
;   0x0168..0x016a  (2 bytes)
DATA_carisma:
	defb 000h,000h	; 0168

; ----------------------------------------------------------------------
; DATOS sabiduria
;   0x016a..0x016c  (2 bytes)
DATA_sabiduria:
	defb 000h,000h	; 016a

; ----------------------------------------------------------------------
; DATOS inteligencia
;   0x016c..0x016e  (2 bytes)
DATA_inteligencia:
	defb 000h,000h	; 016c

; ----------------------------------------------------------------------
; DATOS dinero: En peniques: 10 son una moneda de plata y 100 una de oro
;   0x016e..0x0170  (2 bytes)
DATA_dinero:
	defb 000h,000h	; 016e

; ----------------------------------------------------------------------
; DATOS experiencia
;   0x0170..0x0172  (2 bytes)
DATA_experiencia:
	defb 000h,000h	; 0170

; ----------------------------------------------------------------------
; DATOS comida
;   0x0172..0x0174  (2 bytes)
DATA_comida:
	defb 000h,000h	; 0172

; ----------------------------------------------------------------------
; DATOS arma: La que se lleva en la mano, de 0 a 15
;   0x0174..0x0176  (2 bytes)
DATA_arma:
	defb 000h,000h	; 0174

; ----------------------------------------------------------------------
; DATOS hechizo: El que esta preparado, de 0 a 10
;   0x0176..0x0178  (2 bytes)
DATA_hechizo:
	defb 000h,000h	; 0176

; ----------------------------------------------------------------------
; DATOS armadura: La que se lleva puesta, de 0 a 5
;   0x0178..0x017a  (2 bytes)
DATA_armadura:
	defb 000h,000h	; 0178

; ----------------------------------------------------------------------
; DATOS transporte: 0 a pie, 1 caballo, 2 carro, 3 balsa, 4 fragata, 5
;   aeromovil, 6 lanzadera, 7 maquina del tiempo
;   0x017a..0x017c  (2 bytes)
DATA_transporte:
	defb 000h,000h	; 017a

; ----------------------------------------------------------------------
; DATOS semilla: La del azar, que nace al crear el personaje
;   0x017c..0x017e  (2 bytes)
DATA_semilla:
	defb 000h,000h	; 017c

; ----------------------------------------------------------------------
; DATOS x: Columna del mapa, de 0 a 167
;   0x017e..0x0180  (2 bytes)
DATA_x:
	defb 000h,000h	; 017e

; ----------------------------------------------------------------------
; DATOS y: Fila del mapa, de 0 a 155
;   0x0180..0x0182  (2 bytes)
DATA_y:
	defb 000h,000h	; 0180

; ----------------------------------------------------------------------
; DATOS con_ruido: 0 si el jugador ha quitado los ruidos con la N
;   0x0182..0x0184  (2 bytes)
DATA_con_ruido:
	defb 000h,000h	; 0182

; ----------------------------------------------------------------------
; DATOS misiones: Una por rey: 0 sin pedir, 1 cumplida, -1 encargada
;   0x0184..0x0196  (18 bytes)
DATA_misiones:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0184  ................
	defb 000h,000h	; 0194

; ----------------------------------------------------------------------
; DATOS gemas: Roja, verde, azul y blanca
;   0x0196..0x019e  (8 bytes)
DATA_gemas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0196  ........

; ----------------------------------------------------------------------
; DATOS armaduras: Cuantas hay de cada una; la 0, la piel, vale -1: siempre se
;   tiene
;   0x019e..0x01aa  (12 bytes)
DATA_armaduras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 019e  ............

; ----------------------------------------------------------------------
; DATOS armas: Cuantas hay de cada una; la 0, las manos, vale -1
;   0x01aa..0x01ca  (32 bytes)
DATA_armas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01ba  ................

; ----------------------------------------------------------------------
; DATOS hechizos: Cuantos hay de cada uno; el 0, rezar, vale -1
;   0x01ca..0x01e0  (22 bytes)
DATA_hechizos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01ca  ................
	defb 000h,000h,000h,000h,000h,000h	; 01da

; ----------------------------------------------------------------------
; DATOS transportes: Cuantos hay de cada uno; el 0, a pie, vale -1
;   0x01e0..0x01f0  (16 bytes)
DATA_transportes:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01e0  ................

; ----------------------------------------------------------------------
; DATOS naves_derribadas
;   0x01f0..0x01f2  (2 bytes)
DATA_naves_derribadas:
	defb 000h,000h	; 01f0

; ----------------------------------------------------------------------
; DATOS ultimo_monumento: El ultimo que se ha visitado: dos veces seguidas no
;   da nada
;   0x01f2..0x01f4  (2 bytes)
DATA_ultimo_monumento:
	defb 000h,000h	; 01f2

; ----------------------------------------------------------------------
; DATOS cuantos_guardados
;   0x01f4..0x01f6  (2 bytes)
DATA_cuantos_guardados:
	defb 000h,000h	; 01f4

; ----------------------------------------------------------------------
; DATOS pasos_guardados: Los turnos jugados (32 bits, con los dos bytes que
;   siguen)
;   0x01f6..0x01f8  (2 bytes)
DATA_pasos_guardados:
	defb 000h,000h	; 01f6

; ----------------------------------------------------------------------
; DATOS pasos_guardados_alto
;   0x01f8..0x01fe  (6 bytes)
DATA_pasos_guardados_alto:
	defb 000h,000h,000h,000h,000h,000h	; 01f8

; ----------------------------------------------------------------------
; DATOS cosas: Lo que hay suelto por el mundo, 40 fichas de 16 bytes: casilla
;   que se pinta, terreno de debajo, x, y, vida y seis bytes sin usar. La 0 es
;   el jugador; de la 19 a la 47, monstruos; de la 11 a la 18, transportes
;   aparcados
;   0x01fe..0x047e  (640 bytes)
DATA_cosas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 020e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 021e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 022e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 023e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 024e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 025e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 026e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 027e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 028e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 029e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 02ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 02be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 02ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 02de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 02ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 02fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 030e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 031e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 032e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 033e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 034e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 035e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 036e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 037e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 038e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 039e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 03ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 03be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 03ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 03de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 03ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 03fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 040e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 041e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 042e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 043e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 044e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 045e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 046e  ................

; ----------------------------------------------------------------------
; DATOS arg_ficha: argv[1]: el numero del personaje, de 1 a 4
;   0x047e..0x0480  (2 bytes)
DATA_arg_ficha:
	defb 000h,000h	; 047e

; ----------------------------------------------------------------------
; DATOS arg_origen: argv[2]: de que programa se viene: O, T, D, S o M
;   0x0480..0x0482  (2 bytes)
DATA_arg_origen:
	defb 000h,000h	; 0480

; ----------------------------------------------------------------------
; DATOS pasos_de_hambre
;   0x0482..0x0484  (2 bytes)
DATA_pasos_de_hambre:
	defb 000h,000h	; 0482

; ----------------------------------------------------------------------
; DATOS monstruos: Cuantos hay en el mapa
;   0x0484..0x0486  (2 bytes)
DATA_monstruos:
	defb 000h,000h	; 0484

; ----------------------------------------------------------------------
; DATOS vehiculos: Cuantos hay aparcados
;   0x0486..0x0488  (2 bytes)
DATA_vehiculos:
	defb 000h,000h	; 0486

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v1: Variable de pide_disco_del_juego
;   0x0488..0x048a  (2 bytes)
DATA_pide_disco_del_juego_v1:
	defb 000h,000h	; 0488

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v2: Variable de pide_disco_del_juego
;   0x048a..0x048c  (2 bytes)
DATA_pide_disco_del_juego_v2:
	defb 000h,000h	; 048a

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v3: Variable de pide_disco_del_juego
;   0x048c..0x048e  (2 bytes)
DATA_pide_disco_del_juego_v3:
	defb 000h,000h	; 048c

; ----------------------------------------------------------------------
; DATOS sitio: 0 mundo exterior, 1 pueblo, 2 castillo, 3 mazmorra
;   0x048e..0x0490  (2 bytes)
DATA_sitio:
	defb 000h,000h	; 048e

; ----------------------------------------------------------------------
; DATOS sitio_de_antes
;   0x0490..0x0492  (2 bytes)
DATA_sitio_de_antes:
	defb 000h,000h	; 0490

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v4: Variable de pide_disco_del_juego
;   0x0492..0x0494  (2 bytes)
DATA_pide_disco_del_juego_v4:
	defb 000h,000h	; 0492

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v5: Variable de pide_disco_del_juego
;   0x0494..0x0496  (2 bytes)
DATA_pide_disco_del_juego_v5:
	defb 000h,000h	; 0494

; ----------------------------------------------------------------------
; DATOS es_lord_british: 1 en el castillo de Lord British (el sitio 33): suena
;   su tema al hablarle, y al rey no se le puede hacer dano
;   0x0496..0x0498  (2 bytes)
DATA_es_lord_british:
	defb 000h,000h	; 0496

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v6: Variable de pide_disco_del_juego
;   0x0498..0x049a  (2 bytes)
DATA_pide_disco_del_juego_v6:
	defb 000h,000h	; 0498

; ----------------------------------------------------------------------
; DATOS ultima_cosa: La ultima ficha ocupada de cosas
;   0x049a..0x049c  (2 bytes)
DATA_ultima_cosa:
	defb 000h,000h	; 049a

; ----------------------------------------------------------------------
; DATOS pasos: Los turnos jugados
;   0x049c..0x049e  (2 bytes)
DATA_pasos:
	defb 000h,000h	; 049c

; ----------------------------------------------------------------------
; DATOS comprados: Cuantos transportes se han comprado en el pueblo y hay que
;   dejar fuera
;   0x049e..0x04a0  (2 bytes)
DATA_comprados:
	defb 000h,000h	; 049e

; ----------------------------------------------------------------------
; DATOS lista_comprados
;   0x04a0..0x04c6  (38 bytes)
DATA_lista_comprados:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 04a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 04b0  ................
	defb 000h,000h,000h,000h,000h,000h	; 04c0

; ----------------------------------------------------------------------
; DATOS bufer_musica
;   0x04c6..0x04c8  (2 bytes)
DATA_bufer_musica:
	defb 000h,000h	; 04c6

; ----------------------------------------------------------------------
; DATOS px: Columna en el laberinto, de 0 a 10
;   0x04c8..0x04ca  (2 bytes)
DATA_px:
	defb 000h,000h	; 04c8

; ----------------------------------------------------------------------
; DATOS py: Fila, de 0 a 10
;   0x04ca..0x04cc  (2 bytes)
DATA_py:
	defb 000h,000h	; 04ca

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v7: Variable de pide_disco_del_juego
;   0x04cc..0x04ce  (2 bytes)
DATA_pide_disco_del_juego_v7:
	defb 000h,000h	; 04cc

; ----------------------------------------------------------------------
; DATOS estado_en_pantalla
;   0x04ce..0x04d0  (2 bytes)
DATA_estado_en_pantalla:
	defb 000h,000h	; 04ce

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v8: Variable de pide_disco_del_juego
;   0x04d0..0x04d2  (2 bytes)
DATA_pide_disco_del_juego_v8:
	defb 000h,000h	; 04d0

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v9: Variable de pide_disco_del_juego
;   0x04d2..0x04d4  (2 bytes)
DATA_pide_disco_del_juego_v9:
	defb 000h,000h	; 04d2

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v10: Variable de pide_disco_del_juego
;   0x04d4..0x04d6  (2 bytes)
DATA_pide_disco_del_juego_v10:
	defb 000h,000h	; 04d4

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v11: Variable de pide_disco_del_juego
;   0x04d6..0x04d8  (2 bytes)
DATA_pide_disco_del_juego_v11:
	defb 000h,000h	; 04d6

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v12: Variable de pide_disco_del_juego
;   0x04d8..0x04da  (2 bytes)
DATA_pide_disco_del_juego_v12:
	defb 000h,000h	; 04d8

; ----------------------------------------------------------------------
; DATOS nivel_mazmorra: De 1 a 10; al llegar a 0 se sale
;   0x04da..0x04dc  (2 bytes)
DATA_nivel_mazmorra:
	defb 000h,000h	; 04da

; ----------------------------------------------------------------------
; DATOS rumbo: 3 norte, 4 sur, 2 este, 1 oeste
;   0x04dc..0x04de  (2 bytes)
DATA_rumbo:
	defb 000h,000h	; 04dc

; ----------------------------------------------------------------------
; DATOS vida_ganada: Lo que se recibira al salir, por los monstruos vencidos
;   0x04de..0x04e0  (2 bytes)
DATA_vida_ganada:
	defb 000h,000h	; 04de

; ----------------------------------------------------------------------
; DATOS laberinto (tramo): El piso: 11 x 11 casillas de ocho bytes, por
;   columnas. Los cuatro datos: que hay (0 pasillo, 1 pared, 2 pared con
;   puerta secreta, 3 puerta, 6 escalera de bajar, 7 de subir, 8 campo de
;   fuerza), monstruo (-1, ninguno), cosa (4 cofre, 5 ataud) y vida del
;   monstruo
;   0x04e0..0x04ec  (12 bytes)  de 0x04e0..0x08a8 (968 bytes)
DATA_laberinto:
	defw 00000h,00000h,00000h,00000h	; 04e0
	defw 00000h,00000h	; 04e8

; ----------------------------------------------------------------------
; DATOS regalo_de_la_princesa: 1 cuando una princesa ha dado la maquina del
;   tiempo: OUT.COM la pone en un bosque del noroeste del continente
;   0x04ec..0x04ee  (2 bytes)
DATA_04EC:
	defb 000h,000h	; 04ec

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v13: Datos de pide_disco_del_juego
;   0x04ee..0x0540  (82 bytes)
DATA_pide_disco_del_juego_v13:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 04ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 04fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 050e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 051e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 052e  ................
	defb 000h,000h	; 053e

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v14: Datos de pide_disco_del_juego
;   0x0540..0x0548  (8 bytes)
DATA_pide_disco_del_juego_v14:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0540  ........

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v15: Datos de pide_disco_del_juego
;   0x0548..0x05dc  (148 bytes)
DATA_pide_disco_del_juego_v15:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0548  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0558  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0568  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0578  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0588  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0598  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 05a8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 05b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 05c8  ................
	defb 000h,000h,000h,000h	; 05d8

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v16: Datos de pide_disco_del_juego
;   0x05dc..0x0620  (68 bytes)
DATA_pide_disco_del_juego_v16:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 05dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 05ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 05fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 060c  ................
	defb 000h,000h,000h,000h	; 061c

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v17: Datos de pide_disco_del_juego
;   0x0620..0x06f1  (209 bytes)
DATA_pide_disco_del_juego_v17:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0620  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0630  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0640  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0650  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0660  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0670  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0680  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0690  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 06a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 06b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 06c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 06d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 06e0  ................
	defb 000h	; 06f0

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v18: Datos de pide_disco_del_juego
;   0x06f1..0x0719  (40 bytes)
DATA_pide_disco_del_juego_v18:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 06f1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0701  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0711  ........

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v19: Variable de pide_disco_del_juego
;   0x0719..0x071a  (1 bytes)
DATA_pide_disco_del_juego_v19:
	defb 000h	; 0719

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v20: Datos de pide_disco_del_juego
;   0x071a..0x0760  (70 bytes)
DATA_pide_disco_del_juego_v20:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 071a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 072a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 073a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 074a  ................
	defb 000h,000h,000h,000h,000h,000h	; 075a

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v21: Datos de pide_disco_del_juego
;   0x0760..0x07d0  (112 bytes)
DATA_pide_disco_del_juego_v21:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0760  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0770  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07c0  ................

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v22: Datos de pide_disco_del_juego
;   0x07d0..0x0850  (128 bytes)
DATA_pide_disco_del_juego_v22:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 07f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0800  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0810  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0820  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0830  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0840  ................

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v23: Datos de pide_disco_del_juego
;   0x0850..0x08a8  (88 bytes)
DATA_pide_disco_del_juego_v23:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0850  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0860  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0870  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0880  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0890  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 08a0  ........

; ----------------------------------------------------------------------
; DATOS ya_nacidos: Cuales de los cinco monstruos del piso han salido
;   0x08a8..0x08ad  (5 bytes)
DATA_ya_nacidos:
	defb 000h,000h,000h,000h,000h	; 08a8

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v24: Datos de pide_disco_del_juego
;   0x08ad..0x270f  (7778 bytes)
DATA_pide_disco_del_juego_v24:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 08fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 090d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 091d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 092d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 093d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 094d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 095d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 096d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 097d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 098d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 099d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 09fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0a9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0aad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0abd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0acd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0add  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0aed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0afd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0b9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0bad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0bbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0bcd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0bdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0bed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0bfd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0c9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0cad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0cbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ccd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0cdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ced  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0cfd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0dad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0dbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0dcd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ddd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ded  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0dfd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0e9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ead  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ebd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ecd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0edd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0eed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0efd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0f9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0fad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0fbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0fcd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0fdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0fed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ffd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 100d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 101d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 102d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 103d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 104d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 105d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 106d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 107d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 108d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 109d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 10fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 110d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 111d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 112d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 113d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 114d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 115d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 116d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 117d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 118d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 119d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 11fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 120d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 121d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 122d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 123d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 124d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 125d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 126d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 127d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 128d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 129d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 12fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 130d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 131d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 132d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 133d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 134d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 135d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 136d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 137d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 138d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 139d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 140d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 141d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 142d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 143d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 144d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 145d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 146d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 147d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 148d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 149d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 150d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 151d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 152d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 153d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 154d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 155d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 156d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 157d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 158d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 159d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 160d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 161d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 162d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 163d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 164d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 165d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 166d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 167d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 168d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 169d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 170d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 171d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 172d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 173d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 174d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 175d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 176d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 177d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 178d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 179d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 17fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 180d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 181d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 182d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 183d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 184d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 185d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 186d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 187d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 188d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 189d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 190d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 191d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 192d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 193d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 194d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 195d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 196d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 197d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 198d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 199d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1a9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1abd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1acd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1add  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1afd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bcd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1bfd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ccd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ced  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cfd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dcd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ddd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ded  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dfd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ead  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ebd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ecd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1edd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1eed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1efd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f0d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f2d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f4d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f5d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fcd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fdd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ffd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 200d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 201d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 202d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 203d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 204d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 205d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 206d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 207d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 208d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 209d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 20fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 210d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 211d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 212d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 213d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 214d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 215d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 216d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 217d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 218d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 219d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 220d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 221d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 222d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 223d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 224d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 225d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 226d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 227d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 228d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 229d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 230d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 231d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 232d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 233d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 234d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 235d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 236d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 237d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 238d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 239d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 240d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 241d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 242d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 243d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 244d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 245d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 246d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 247d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 248d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 249d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 250d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 251d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 252d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 253d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 254d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 255d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 256d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 257d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 258d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 259d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 260d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 261d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 262d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 263d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 264d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 265d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 266d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 267d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 268d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 269d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26fd  ................
	defb 000h,000h	; 270d

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v25: Variable de pide_disco_del_juego
;   0x270f..0x2710  (1 bytes)
DATA_pide_disco_del_juego_v25:
	defb 000h	; 270f

; ----------------------------------------------------------------------
; DATOS pide_disco_del_juego_v26: Datos de pide_disco_del_juego
;   0x2710..0x28ad  (413 bytes)
DATA_pide_disco_del_juego_v26:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2710  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2720  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2730  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2740  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2750  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2760  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2770  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 27f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2800  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2810  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2820  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2830  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2840  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2850  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2860  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2870  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2880  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2890  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28a0  .............

; ----------------------------------------------------------------------
; DATOS tecla_de_antes
;   0x28ad..0x28af  (2 bytes)
DATA_tecla_de_antes:
	defb 000h,000h	; 28ad

; ----------------------------------------------------------------------
; DATOS tecla_de_antes_2
;   0x28af..0x28b1  (2 bytes)
DATA_tecla_de_antes_2:
	defb 000h,000h	; 28af

; ----------------------------------------------------------------------
; DATOS puntero_aviso: Al texto de "aqui no se puede dejar"; aqui no lo usa
;   nadie
;   0x28b1..0x28b3  (2 bytes)
DATA_puntero_aviso:
	defb 0b3h,028h	; 28b1

; ----------------------------------------------------------------------
; DATOS txt_28B3: "ココニハ ノコセナイ!"
;   0x28b3..0x28bf  (12 bytes)
DATA_txt_28B3:
	defb 0bah,0bah,0c6h,0cah,020h,0c9h,0bah,0beh,0c5h,0b2h,021h,000h	; 28b3  .... .....!.

; ----------------------------------------------------------------------
; DATOS regalo_de_la_princesa: 1 cuando una princesa ha dado la maquina del
;   tiempo: OUT.COM la pone en un bosque del noroeste del continente
;   0x28bf..0x28c1  (2 bytes)
DATA_28BF:
	defb 000h,000h	; 28bf

; ======================================================================
; CODIGO 0x28c1..0x2920  (95 bytes)
; ======================================================================


pide_disco_del_juego:
	call sube_mensajes		;28c1   ; sube_mensajes()
	ld de,00017h		;28c4   ; Renglon: 23
	ld hl,00001h		;28c7   ; Columna: 1
	call situa		;28ca   ; situa(1, 23)
	ld de,00007h		;28cd   ; Color: 7
	ld hl,02920h		;28d0   ; Texto: txt_2920
	call pon_texto		;28d3   ; pon_texto(txt_2920, 7)
	ld de,00018h		;28d6   ; Renglon: 24
	ld hl,00001h		;28d9   ; Columna: 1
	call situa		;28dc   ; situa(1, 24)
	ld de,00007h		;28df   ; Color: 7
	ld hl,02935h		;28e2   ; Texto: txt_2935
	call pon_texto		;28e5   ; pon_texto(txt_2935, 7)
pide_disco_del_juego_28E8:
	ld hl,00007h		;28e8   ; Color del cursor: 7
	call espera_tecla		;28eb   ; r6 = espera_tecla(7)
	cp 020h		;28ee
	jp nz,pide_disco_del_juego_28E8		;28f0   ; if (r6 != 32) a 0x28E8
	ld de,00017h		;28f3   ; Renglon: 23
	ld hl,00001h		;28f6   ; Columna: 1
	call situa		;28f9   ; situa(1, 23)
	ld de,00007h		;28fc   ; Color: 7
	ld hl,02947h		;28ff   ; Texto: txt_2947
	call pon_texto		;2902   ; pon_texto(txt_2947, 7)
	ld de,00018h		;2905   ; Renglon: 24
	ld hl,00001h		;2908   ; Columna: 1
	call situa		;290b   ; situa(1, 24)
	ld de,00007h		;290e   ; Color: 7
	ld hl,0295ch		;2911   ; Texto: txt_295C
	call pon_texto		;2914   ; r10 = pon_texto(txt_295C, 7)
	ld de,00017h		;2917
	ld hl,00001h		;291a
	jp situa		;291d   ; vuelve con situa(1, 23)

; ----------------------------------------------------------------------
; DATOS txt_2920: "ウルティマディスクをドライブにいれ"
;   0x2920..0x2935  (21 bytes)
DATA_txt_2920:
	defb 0b3h,0d9h,0c3h,0a8h,0cfh,0c3h,0deh,0a8h,0bdh,0b8h,086h,0c4h,0deh,0d7h,0b2h,0cch	; 2920  ................
	defb 0deh,0e6h,092h,0fah,000h	; 2930

; ----------------------------------------------------------------------
; DATOS txt_2935: "スペースキーをおしてください。"
;   0x2935..0x2947  (18 bytes)
DATA_txt_2935:
	defb 0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h	; 2935  ................
	defb 0a1h,000h	; 2945

; ----------------------------------------------------------------------
; DATOS txt_2947: "                    "
;   0x2947..0x295c  (21 bytes)
DATA_txt_2947:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 2947                  
	defb 020h,020h,020h,020h,000h	; 2957

; ----------------------------------------------------------------------
; DATOS txt_295C: "                 "
;   0x295c..0x296e  (18 bytes)
DATA_txt_295C:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 295c                  
	defb 020h,000h	; 296c

; ======================================================================
; CODIGO 0x296e..0x29cd  (95 bytes)
; ======================================================================


pide_disco_de_personajes:		; Nadie la llama en este programa
	call sube_mensajes		;296e   ; sube_mensajes()
	ld de,00017h		;2971   ; Renglon: 23
	ld hl,00001h		;2974   ; Columna: 1
	call situa		;2977   ; situa(1, 23)
	ld de,00007h		;297a   ; Color: 7
	ld hl,029cdh		;297d   ; Texto: txt_29CD
	call pon_texto		;2980   ; pon_texto(txt_29CD, 7)
	ld de,00018h		;2983   ; Renglon: 24
	ld hl,00001h		;2986   ; Columna: 1
	call situa		;2989   ; situa(1, 24)
	ld de,00007h		;298c   ; Color: 7
	ld hl,029e2h		;298f   ; Texto: txt_29E2
	call pon_texto		;2992   ; pon_texto(txt_29E2, 7)
pide_disco_de_personajes_2995:
	ld hl,00007h		;2995   ; Color del cursor: 7
	call espera_tecla		;2998   ; r6 = espera_tecla(7)
	cp 020h		;299b
	jp nz,pide_disco_de_personajes_2995		;299d   ; if (r6 != 32) a 0x2995
	ld de,00017h		;29a0   ; Renglon: 23
	ld hl,00001h		;29a3   ; Columna: 1
	call situa		;29a6   ; situa(1, 23)
	ld de,00007h		;29a9   ; Color: 7
	ld hl,029f4h		;29ac   ; Texto: txt_29F4
	call pon_texto		;29af   ; pon_texto(txt_29F4, 7)
	ld de,00018h		;29b2   ; Renglon: 24
	ld hl,00001h		;29b5   ; Columna: 1
	call situa		;29b8   ; situa(1, 24)
	ld de,00007h		;29bb   ; Color: 7
	ld hl,02a09h		;29be   ; Texto: txt_2A09
	call pon_texto		;29c1   ; r10 = pon_texto(txt_2A09, 7)
	ld de,00017h		;29c4
	ld hl,00001h		;29c7
	jp situa		;29ca   ; vuelve con situa(1, 23)

; ----------------------------------------------------------------------
; DATOS txt_29CD: "キャラクタディスクをドライブにいれ"
;   0x29cd..0x29e2  (21 bytes)
DATA_txt_29CD:
	defb 0b7h,0ach,0d7h,0b8h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,0c4h,0deh,0d7h,0b2h,0cch	; 29cd  ................
	defb 0deh,0e6h,092h,0fah,000h	; 29dd

; ----------------------------------------------------------------------
; DATOS txt_29E2: "スペースキーをおしてください。"
;   0x29e2..0x29f4  (18 bytes)
DATA_txt_29E2:
	defb 0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h	; 29e2  ................
	defb 0a1h,000h	; 29f2

; ----------------------------------------------------------------------
; DATOS txt_29F4: "                    "
;   0x29f4..0x2a09  (21 bytes)
DATA_txt_29F4:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 29f4                  
	defb 020h,020h,020h,020h,000h	; 2a04

; ----------------------------------------------------------------------
; DATOS txt_2A09: "                 "
;   0x2a09..0x2a1b  (18 bytes)
DATA_txt_2A09:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 2a09                  
	defb 020h,000h	; 2a19

; ======================================================================
; CODIGO 0x2a1b..0x2a6a  (79 bytes)
; ======================================================================


suena:		; El ruido HL, si no estan quitados
	push hl			;2a1b
	ld hl,(00182h)		;2a1c   ; con_ruido
	ld a,l			;2a1f
	or h			;2a20
	jp z,suena_2A29		;2a21   ; s0 = HL; if (con_ruido == 0) a 0x2A29
	pop hl			;2a24   ; Cual: (char)s0
	push hl			;2a25   ; Segundo parametro: s0
	call ruido		;2a26   ; ruido((char)s0, s0)
suena_2A29:
	pop bc			;2a29   ; Fuera de la pila: un parametro
	ret			;2a2a
orden_ruido:		; N: quita y pone los ruidos y la musica
	ld de,00007h		;2a2b   ; Color: 7
	ld hl,02a6ah		;2a2e   ; Texto: txt_2A6A
	call pon_texto		;2a31   ; pon_texto(txt_2A6A, 7)
	ld de,00007h		;2a34   ; Color: 7
	ld hl,02a6fh		;2a37   ; Texto: txt_2A6F
	call pon_texto_vuelto		;2a3a   ; pon_texto_vuelto(txt_2A6F, 7)
	ld hl,(00182h)		;2a3d   ; con_ruido
	ld a,l			;2a40
	or h			;2a41
	jp nz,orden_ruido_2A4B		;2a42   ; if (con_ruido != 0) a 0x2A4B
	ld hl,00001h		;2a45
	jp orden_ruido_2A4E		;2a48   ; HL = 1; a 0x2A4E
orden_ruido_2A4B:
	ld hl,00000h		;2a4b   ; HL = 0
orden_ruido_2A4E:
	ld (00182h),hl		;2a4e   ; con_ruido = HL
	ld a,0feh		;2a51   ; Melodia: 254
	call musica		;2a53   ; musica(254)
	ld hl,(00182h)		;2a56   ; con_ruido
	ld a,l			;2a59
	or h			;2a5a
	jp z,orden_ruido_2A64		;2a5b   ; if (con_ruido == 0) a 0x2A64
	ld hl,02a78h		;2a5e   ; "onニ シマス"
	jp dice		;2a61   ; vuelve con dice(txt_2A78)
orden_ruido_2A64:
	ld hl,02a80h		;2a64   ; "offニ シマス"
	jp dice		;2a67   ; vuelve con dice(txt_2A80)

; ----------------------------------------------------------------------
; DATOS txt_2A6A: "ゲーム"
;   0x2a6a..0x2a6f  (5 bytes)
DATA_txt_2A6A:
	defb 0b9h,0deh,0b0h,0d1h,000h	; 2a6a

; ----------------------------------------------------------------------
; DATOS txt_2A6F: "ノ オンガクヲ"
;   0x2a6f..0x2a78  (9 bytes)
DATA_txt_2A6F:
	defb 0c9h,020h,0b5h,0ddh,0b6h,0deh,0b8h,0a6h,000h	; 2a6f  . .......

; ----------------------------------------------------------------------
; DATOS txt_2A78: "onニ シマス"
;   0x2a78..0x2a80  (8 bytes)
DATA_txt_2A78:
	defb 06fh,06eh,0c6h,020h,0bch,0cfh,0bdh,000h	; 2a78  on. ....

; ----------------------------------------------------------------------
; DATOS txt_2A80: "offニ シマス"
;   0x2a80..0x2a89  (9 bytes)
DATA_txt_2A80:
	defb 06fh,066h,066h,0c6h,020h,0bch,0cfh,0bdh,000h	; 2a80  off. ....

; ======================================================================
; CODIGO 0x2a89..0x2a98  (15 bytes)
; ======================================================================


orden_pasar:		; Espacio
	ld de,00007h		;2a89   ; Color: 7
	ld hl,02a98h		;2a8c   ; Texto: txt_2A98
	call pon_texto		;2a8f   ; r1 = pon_texto(txt_2A98, 7)
	ld hl,02a9ch		;2a92   ; ""
	jp dice		;2a95   ; vuelve con dice("")

; ----------------------------------------------------------------------
; DATOS txt_2A98: "パス"
;   0x2a98..0x2a9c  (4 bytes)
DATA_txt_2A98:
	defb 0cah,0dfh,0bdh,000h	; 2a98

; ----------------------------------------------------------------------
; DATOS vacio_2A9C: Un texto vacio: solo pasa de linea
;   0x2a9c..0x2a9d  (1 bytes)
DATA_vacio_2A9C:
	defb 000h	; 2a9c

; ======================================================================
; CODIGO 0x2a9d..0x2aa9  (12 bytes)
; ======================================================================


orden_desconocida:
	ld hl,02aa9h		;2a9d   ; Mensaje: txt_2AA9
	call dice		;2aa0   ; r1 = dice(txt_2AA9)
	ld hl,00001h		;2aa3
	jp suena		;2aa6   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_2AA9: "ナンダッテ"
;   0x2aa9..0x2ab0  (7 bytes)
DATA_txt_2AA9:
	defb 0c5h,0ddh,0c0h,0deh,0afh,0c3h,000h	; 2aa9

; ======================================================================
; CODIGO 0x2ab0..0x2d72  (706 bytes)
; ======================================================================


mira_argumentos:
	cp 031h		;2ab0
	jp c,mira_argumentos_2ABA		;2ab2   ; if (A < 49'1') a 0x2ABA
	cp 035h		;2ab5
	jp c,mira_argumentos_2AC0		;2ab7   ; if (A < 53'5') a 0x2AC0
mira_argumentos_2ABA:
	ld hl,00001h		;2aba   ; Primer parametro de _exit: 1
	call _exit		;2abd   ; _exit(1)
mira_argumentos_2AC0:
	ld hl,(00480h)		;2ac0   ; arg_origen
	ld a,(hl)			;2ac3
	cp 044h		;2ac4
	ret nz			;2ac6   ; if (*arg_origen != 68'D') vuelve
	call recupera_estado		;2ac7   ; r2 = recupera_estado()
	jp empieza_mazmorra		;2aca   ; -> empieza_mazmorra
orden_andar:
	jp mueve_jugador		;2acd   ; vuelve con mueve_jugador(A)
pasa_un_turno:
	ld hl,(0049ch)		;2ad0   ; pasos
	inc hl			;2ad3
	ld (0049ch),hl		;2ad4   ; pasos++
	call turno_de_los_monstruos		;2ad7   ; turno_de_los_monstruos(DE)
	call pinta_vista		;2ada   ; r2 = pinta_vista()
	ld hl,(0048eh)		;2add   ; sitio
	ld (00490h),hl		;2ae0   ; sitio_de_antes = sitio
	ret			;2ae3
principal:
	ld l,e			;2ae4
	ld h,d			;2ae5
	inc hl			;2ae6
	inc hl			;2ae7
	ld a,(hl)			;2ae8
	inc hl			;2ae9
	ld h,(hl)			;2aea
	ld l,a			;2aeb
	ld (0047eh),hl		;2aec   ; arg_ficha = *(int*)(DE+2)
	ex de,hl			;2aef
	inc hl			;2af0
	inc hl			;2af1
	inc hl			;2af2
	inc hl			;2af3
	ld a,(hl)			;2af4
	inc hl			;2af5
	ld h,(hl)			;2af6
	ld l,a			;2af7
	ld (00480h),hl		;2af8   ; arg_origen = *(int*)(DE+4)
	ld hl,00000h		;2afb
	ld (0049eh),hl		;2afe   ; comprados = 0
	ld hl,00000h		;2b01
	ld (028afh),hl		;2b04   ; tecla_de_antes_2 = 0
	ld hl,00000h		;2b07
	ld (028adh),hl		;2b0a   ; tecla_de_antes = 0
	call paleta_de_mazmorra		;2b0d   ; paleta_de_mazmorra()
	ld hl,(0047eh)		;2b10   ; arg_ficha
	ld a,(hl)			;2b13   ; Primer parametro de mira_argumentos: *arg_ficha
	call mira_argumentos		;2b14   ; mira_argumentos(*arg_ficha)
	ld hl,0071ah		;2b17   ; Cuantos bytes: pide_disco_del_juego_v20
	call alloc		;2b1a   ; r3 = alloc(pide_disco_del_juego_v20)
	ld (004c6h),hl		;2b1d   ; bufer_musica = r3
	call empieza_musica		;2b20   ; empieza_musica(r3)
	ld hl,(00182h)		;2b23   ; con_ruido
	ld a,l			;2b26
	or h			;2b27
	jp nz,principal_2B30		;2b28   ; if (con_ruido != 0) a 0x2B30
	ld a,0feh		;2b2b   ; Melodia: 254
	call musica		;2b2d   ; musica(254)
principal_2B30:
	ld hl,(00480h)		;2b30   ; arg_origen
	ld a,l			;2b33
	or h			;2b34
	jp z,principal_2B64		;2b35   ; if (arg_origen == 0) a 0x2B64
	ld hl,(00480h)		;2b38   ; arg_origen
	ld a,(hl)			;2b3b
	cp 053h		;2b3c
	jp z,principal_2B64		;2b3e   ; if (*arg_origen == 83'S') a 0x2B64
	ld hl,(00480h)		;2b41   ; arg_origen
	ld a,(hl)			;2b44
	cp 04dh		;2b45
	jp z,principal_2B64		;2b47   ; if (*arg_origen == 77'M') a 0x2B64
	ld hl,(00160h)		;2b4a   ; vida
	ex de,hl			;2b4d
	ld hl,00000h		;2b4e
	call compara_con_signo		;2b51
	jp nc,principal_2B64		;2b54   ; DE = vida; if (0 >= DE) a 0x2B64
	ld hl,(00172h)		;2b57   ; Primer parametro de pasa_un_turno: comida
	ex de,hl			;2b5a
	ld hl,00000h		;2b5b
	call compara_con_signo		;2b5e
	call c,pasa_un_turno		;2b61   ; if (0 < comida) pasa_un_turno(comida)
principal_2B64:
	call vacia_teclado		;2b64   ; vacia_teclado()
principal_2B67:
	ld hl,(00160h)		;2b67   ; vida
	ex de,hl			;2b6a
	ld hl,00000h		;2b6b
	call compara_con_signo		;2b6e
	jp nc,principal_2B81		;2b71   ; DE = vida; if (0 >= DE) a 0x2B81
	ld hl,(00172h)		;2b74   ; comida
	ex de,hl			;2b77
	ld hl,00000h		;2b78
	call compara_con_signo		;2b7b
	jp c,principal_2BB3		;2b7e   ; if (0 < comida) a 0x2BB3
principal_2B81:
	ld hl,00000h		;2b81
	ld (0048eh),hl		;2b84   ; sitio = 0
	call acaba_musica		;2b87   ; acaba_musica()
	ld hl,(004c6h)		;2b8a   ; Que: bufer_musica
	call free		;2b8d   ; free(bufer_musica, DE?)
	call guarda_estado		;2b90   ; guarda_estado()
	call paleta_normal		;2b93   ; paleta_normal()
principal_2B96:
	ld hl,00000h		;2b96
	push hl			;2b99   ; Cuarto parametro de execl: 0
	ld hl,02d7ah		;2b9a   ; txt_2D7A
	push hl			;2b9d   ; Tercer parametro de execl: txt_2D7A
	ld hl,(0047eh)		;2b9e   ; arg_ficha
	push hl			;2ba1   ; Segundo parametro de execl: arg_ficha
	ld hl,02d72h		;2ba2   ; "out.com"
	push hl			;2ba5   ; Primer parametro de execl: txt_2D72
	call execl		;2ba6   ; execl(txt_2D72, arg_ficha, txt_2D7A, 0)
	pop bc			;2ba9   ; Fuera de la pila: un parametro
	pop bc			;2baa   ; Fuera de la pila: un parametro
	pop bc			;2bab   ; Fuera de la pila: un parametro
	pop bc			;2bac   ; Fuera de la pila: un parametro
	call pide_disco_del_juego		;2bad   ; r13 = pide_disco_del_juego()
	jp principal_2B96		;2bb0   ; a 0x2B96
principal_2BB3:
	ld de,00000h		;2bb3
	push de			;2bb6
	ld de,00018h		;2bb7   ; Renglon: 24
	ld hl,00000h		;2bba   ; Columna: 0
	call adorno_izquierdo		;2bbd   ; adorno_izquierdo(0, 24)
	ld hl,(0048eh)		;2bc0   ; sitio
	ld a,l			;2bc3
	add a,003h		;2bc4   ; Melodia: sitio+3
	call musica		;2bc6   ; musica(sitio+3)
	pop de			;2bc9   ; DE = 0
principal_2BCA:
	push de			;2bca
	call lee_orden		;2bcb   ; r16 = lee_orden()
	ld l,a			;2bce
	pop de			;2bcf
	inc de			;2bd0
	inc l			;2bd1
	dec l			;2bd2
	jp nz,principal_2BDF		;2bd3   ; HL = r16; DE = DE+1; if ((char)HL) a 0x2BDF
	ld a,e			;2bd6
	sub 0dch		;2bd7
	ld a,d			;2bd9
	sbc a,005h		;2bda
	jp c,principal_2BCA		;2bdc   ; if (DE < pide_disco_del_juego_v16u) a 0x2BCA
principal_2BDF:
	push hl			;2bdf
	call vacia_teclado		;2be0   ; vacia_teclado()
	pop hl			;2be3
	inc l			;2be4
	dec l			;2be5
	jp nz,principal_2BFD		;2be6   ; if ((char)HL) a 0x2BFD
	ld l,020h		;2be9   ; Letra: (hi(HL):32)
	push hl			;2beb
	ld a,l			;2bec
	ld de,00000h		;2bed   ; Color: 0
	call pon_letra		;2bf0   ; pon_letra((hi(HL):32), 0)
	ld de,00018h		;2bf3   ; Renglon: 24
	ld hl,00001h		;2bf6   ; Columna: 1
	call situa		;2bf9   ; situa(1, 24)
	pop hl			;2bfc   ; HL = (hi(HL):32)
principal_2BFD:
	push hl			;2bfd
	ld a,l			;2bfe
	cp 003h		;2bff
	jp z,principal_2C7F		;2c01   ; s0 = HL; A = (char)HL; if ((char)HL == 3) a 0x2C7F
	cp 004h		;2c04
	jp z,principal_2C87		;2c06   ; if (A == 4) a 0x2C87
	cp 002h		;2c09
	jp z,principal_2C8F		;2c0b   ; if (A == 2) a 0x2C8F
	cp 001h		;2c0e
	jp z,principal_2C97		;2c10   ; if (A == 1) a 0x2C97
	cp 041h		;2c13
	jp z,principal_2C9F		;2c15   ; if (A == 65'A') a 0x2C9F
	cp 042h		;2c18
	jp z,principal_2CA8		;2c1a   ; if (A == 66'B') a 0x2CA8
	cp 043h		;2c1d
	jp z,principal_2CAE		;2c1f   ; if (A == 67'C') a 0x2CAE
	cp 044h		;2c22
	jp z,principal_2CB4		;2c24   ; if (A == 68'D') a 0x2CB4
	cp 045h		;2c27
	jp z,principal_2CBA		;2c29   ; if (A == 69'E') a 0x2CBA
	cp 046h		;2c2c
	jp z,principal_2CC0		;2c2e   ; if (A == 70'F') a 0x2CC0
	cp 047h		;2c31
	jp z,principal_2CC6		;2c33   ; if (A == 71'G') a 0x2CC6
	cp 048h		;2c36
	jp z,principal_2CCC		;2c38   ; if (A == 72'H') a 0x2CCC
	cp 049h		;2c3b
	jp z,principal_2CD2		;2c3d   ; if (A == 73'I') a 0x2CD2
	cp 04bh		;2c40
	jp z,principal_2CD8		;2c42   ; if (A == 75'K') a 0x2CD8
	cp 04eh		;2c45
	jp z,principal_2CDE		;2c47   ; if (A == 78'N') a 0x2CDE
	cp 04fh		;2c4a
	jp z,principal_2CE4		;2c4c   ; if (A == 79'O') a 0x2CE4
	cp 051h		;2c4f
	jp z,principal_2CEA		;2c51   ; if (A == 81'Q') a 0x2CEA
	cp 052h		;2c54
	jp z,principal_2CF0		;2c56   ; if (A == 82'R') a 0x2CF0
	cp 053h		;2c59
	jp z,principal_2CF6		;2c5b   ; if (A == 83'S') a 0x2CF6
	cp 054h		;2c5e
	jp z,principal_2CFC		;2c60   ; if (A == 84'T') a 0x2CFC
	cp 055h		;2c63
	jp z,principal_2D02		;2c65   ; if (A == 85'U') a 0x2D02
	cp 056h		;2c68
	jp z,principal_2D08		;2c6a   ; if (A == 86'V') a 0x2D08
	cp 058h		;2c6d
	jp z,principal_2D0E		;2c6f   ; if (A == 88'X') a 0x2D0E
	cp 05ah		;2c72
	jp z,principal_2D14		;2c74   ; if (A == 90'Z') a 0x2D14
	cp 020h		;2c77
	jp z,principal_2D29		;2c79   ; if (A == 32) a 0x2D29
	jp principal_2D2F		;2c7c   ; a 0x2D2F
principal_2C7F:
	ld a,003h		;2c7f   ; Primer parametro de orden_andar: 3
	call orden_andar		;2c81   ; r20 = orden_andar(3)
	jp principal_2D32		;2c84   ; a 0x2D32
principal_2C87:
	ld a,004h		;2c87   ; Primer parametro de orden_andar: 4
	call orden_andar		;2c89   ; r21 = orden_andar(4)
	jp principal_2D32		;2c8c   ; a 0x2D32
principal_2C8F:
	ld a,002h		;2c8f   ; Primer parametro de orden_andar: 2
	call orden_andar		;2c91   ; r22 = orden_andar(2)
	jp principal_2D32		;2c94   ; a 0x2D32
principal_2C97:
	ld a,001h		;2c97   ; Primer parametro de orden_andar: 1
	call orden_andar		;2c99   ; r23 = orden_andar(1)
	jp principal_2D32		;2c9c   ; a 0x2D32
principal_2C9F:
	ld hl,0ffffh		;2c9f
	call orden_atacar		;2ca2   ; r24 = orden_atacar()
	jp principal_2D32		;2ca5   ; a 0x2D32
principal_2CA8:
	call orden_subir		;2ca8   ; r25 = orden_subir()
	jp principal_2D32		;2cab   ; a 0x2D32
principal_2CAE:
	call orden_hechizo		;2cae   ; r26 = orden_hechizo()
	jp principal_2D32		;2cb1   ; a 0x2D32
principal_2CB4:
	call orden_soltar		;2cb4   ; r27 = orden_soltar()
	jp principal_2D32		;2cb7   ; a 0x2D32
principal_2CBA:
	call orden_entrar		;2cba   ; r28 = orden_entrar()
	jp principal_2D32		;2cbd   ; a 0x2D32
principal_2CC0:
	call orden_disparar		;2cc0   ; r29 = orden_disparar()
	jp principal_2D32		;2cc3   ; a 0x2D32
principal_2CC6:
	call orden_coger		;2cc6   ; r30 = orden_coger()
	jp principal_2D32		;2cc9   ; a 0x2D32
principal_2CCC:
	call orden_saltar_al_espacio		;2ccc   ; r31 = orden_saltar_al_espacio()
	jp principal_2D32		;2ccf   ; a 0x2D32
principal_2CD2:
	call orden_mirar		;2cd2   ; r32 = orden_mirar()
	jp principal_2D32		;2cd5   ; a 0x2D32
principal_2CD8:
	call orden_escalera		;2cd8   ; r33 = orden_escalera()
	jp principal_2D32		;2cdb   ; a 0x2D32
principal_2CDE:
	call orden_ruido		;2cde   ; r34 = orden_ruido()
	jp principal_2D32		;2ce1   ; a 0x2D32
principal_2CE4:
	call orden_abrir_ataud		;2ce4   ; r35 = orden_abrir_ataud()
	jp principal_2D32		;2ce7   ; a 0x2D32
principal_2CEA:
	call orden_guardar		;2cea   ; r36 = orden_guardar()
	jp principal_2D32		;2ced   ; a 0x2D32
principal_2CF0:
	call orden_preparar		;2cf0   ; r37 = orden_preparar()
	jp principal_2D32		;2cf3   ; a 0x2D32
principal_2CF6:
	call orden_robar		;2cf6   ; r38 = orden_robar()
	jp principal_2D32		;2cf9   ; a 0x2D32
principal_2CFC:
	call orden_hablar		;2cfc   ; r39 = orden_hablar()
	jp principal_2D32		;2cff   ; a 0x2D32
principal_2D02:
	call orden_abrir_cofre		;2d02   ; r40 = orden_abrir_cofre()
	jp principal_2D32		;2d05   ; a 0x2D32
principal_2D08:
	call orden_vista		;2d08   ; r41 = orden_vista()
	jp principal_2D32		;2d0b   ; a 0x2D32
principal_2D0E:
	call orden_bajar		;2d0e   ; r42 = orden_bajar()
	jp principal_2D32		;2d11   ; a 0x2D32
principal_2D14:
	call orden_estado		;2d14   ; orden_estado()
	ld hl,00001h		;2d17
	ld (004ceh),hl		;2d1a   ; estado_en_pantalla = 1
	ld de,00018h		;2d1d   ; Renglon: 24
	ld hl,00000h		;2d20   ; Columna: 0
	call adorno_izquierdo		;2d23   ; r44 = adorno_izquierdo(0, 24)
	jp principal_2D32		;2d26   ; a 0x2D32
principal_2D29:
	call orden_pasar		;2d29   ; r45 = orden_pasar()
	jp principal_2D32		;2d2c   ; a 0x2D32
principal_2D2F:
	call orden_desconocida		;2d2f   ; orden_desconocida()
principal_2D32:
	call pasa_un_turno		;2d32   ; pasa_un_turno(DE)
	pop hl			;2d35
	push hl			;2d36
	ld a,l			;2d37
	cp 03ah		;2d38
	jp nz,principal_2D63		;2d3a   ; if ((char)s0 != 58':') a 0x2D63
	ld hl,(028afh)		;2d3d   ; tecla_de_antes_2
	ld a,l			;2d40
	sub 048h		;2d41
	or h			;2d43
	jp nz,principal_2D63		;2d44   ; if (tecla_de_antes_2 != 72) a 0x2D63
	ld hl,(028adh)		;2d47   ; tecla_de_antes
	ld a,l			;2d4a
	sub 056h		;2d4b
	or h			;2d4d
	jp nz,principal_2D63		;2d4e   ; if (tecla_de_antes != 86) a 0x2D63
	ld hl,02d7ch		;2d51   ; Mensaje: txt_2D7C
	call dice		;2d54   ; dice(txt_2D7C)
	ld hl,02d91h		;2d57   ; Mensaje: txt_2D91
	call dice		;2d5a   ; dice(txt_2D91)
	ld hl,02da5h		;2d5d   ; Mensaje: txt_2DA5
	call dice		;2d60   ; dice(txt_2DA5)
principal_2D63:
	ld hl,(028adh)		;2d63   ; tecla_de_antes
	ld (028afh),hl		;2d66   ; tecla_de_antes_2 = tecla_de_antes
	pop hl			;2d69
	ld h,000h		;2d6a
	ld (028adh),hl		;2d6c   ; tecla_de_antes = (char)s0
	jp principal_2B67		;2d6f   ; a 0x2B67

; ----------------------------------------------------------------------
; DATOS txt_2D72: "out.com"
;   0x2d72..0x2d7a  (8 bytes)
DATA_txt_2D72:
	defb 06fh,075h,074h,02eh,063h,06fh,06dh,000h	; 2d72  out.com.

; ----------------------------------------------------------------------
; DATOS txt_2D7A: "O"
;   0x2d7a..0x2d7c  (2 bytes)
DATA_txt_2D7A:
	defb 04fh,000h	; 2d7a

; ----------------------------------------------------------------------
; DATOS txt_2D7C: "Outside,Town,Dungeon"
;   0x2d7c..0x2d91  (21 bytes)
DATA_txt_2D7C:
	defb 04fh,075h,074h,073h,069h,064h,065h,02ch,054h,06fh,077h,06eh,02ch,044h,075h,06eh	; 2d7c  Outside,Town,Dun
	defb 067h,065h,06fh,06eh,000h	; 2d8c

; ----------------------------------------------------------------------
; DATOS txt_2D91: "Programed by JH1NRR"
;   0x2d91..0x2da5  (20 bytes)
DATA_txt_2D91:
	defb 050h,072h,06fh,067h,072h,061h,06dh,065h,064h,020h,062h,079h,020h,04ah,048h,031h	; 2d91  Programed by JH1
	defb 04eh,052h,052h,000h	; 2da1

; ----------------------------------------------------------------------
; DATOS txt_2DA5: "PC-VAN: AKC86321"
;   0x2da5..0x2db6  (17 bytes)
DATA_txt_2DA5:
	defb 050h,043h,02dh,056h,041h,04eh,03ah,020h,041h,04bh,043h,038h,036h,033h,032h,031h	; 2da5  PC-VAN: AKC86321
	defb 000h	; 2db5

; ----------------------------------------------------------------------
; DATOS orden_atacar_v1: Variable de orden_atacar
;   0x2db6..0x2db8  (2 bytes)
DATA_orden_atacar_v1:
	defb 000h,000h	; 2db6

; ----------------------------------------------------------------------
; DATOS orden_atacar_v2: Variable de orden_atacar
;   0x2db8..0x2dba  (2 bytes)
DATA_orden_atacar_v2:
	defb 000h,000h	; 2db8

; ======================================================================
; CODIGO 0x2dba..0x2def  (53 bytes)
; ======================================================================


orden_atacar:
	ld hl,(00174h)		;2dba   ; arma
	add hl,hl			;2dbd
	ld de,06d62h		;2dbe   ; "<82>mをmゃmーmおm。mヲmーmクmソmトmノmメmリmたmにmうで"
	add hl,de			;2dc1
	ld e,(hl)			;2dc2   ; Texto: nombres_de_armas[arma]
	inc hl			;2dc3
	ld d,(hl)			;2dc4
	ex de,hl			;2dc5
	ld de,00007h		;2dc6   ; Color: 7
	call pon_texto		;2dc9   ; pon_texto(nombres_de_armas[arma], 7)
	ld de,00007h		;2dcc   ; Color: 7
	ld hl,02defh		;2dcf   ; Texto: txt_2DEF
	call pon_texto_vuelto		;2dd2   ; pon_texto_vuelto(txt_2DEF, 7)
	ld hl,(00174h)		;2dd5   ; arma
	add hl,hl			;2dd8
	ld de,06d42h		;2dd9   ; alcance_de_armas
	add hl,de			;2ddc
	ld a,(hl)			;2ddd
	inc hl			;2dde
	or (hl)			;2ddf
	jp nz,ataca		;2de0   ; if (alcance_de_armas[arma] != 0) vuelve con ataca()
	ld hl,02df9h		;2de3   ; Mensaje: txt_2DF9
	call dice		;2de6   ; r3 = dice(txt_2DF9)
	ld hl,00001h		;2de9
	jp suena		;2dec   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_2DEF: "デ コウゲキ!"
;   0x2def..0x2df9  (10 bytes)
DATA_txt_2DEF:
	defb 0c3h,0deh,020h,0bah,0b3h,0b9h,0deh,0b7h,021h,000h	; 2def  .. .....!.

; ----------------------------------------------------------------------
; DATOS txt_2DF9: "?"
;   0x2df9..0x2dfb  (2 bytes)
DATA_txt_2DF9:
	defb 03fh,000h	; 2df9

; ======================================================================
; CODIGO 0x2dfb..0x2e07  (12 bytes)
; ======================================================================


orden_subir:
	ld hl,02e07h		;2dfb   ; Mensaje: txt_2E07
	call dice		;2dfe   ; r1 = dice(txt_2E07)
	ld hl,00001h		;2e01
	jp suena		;2e04   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_2E07: "ノル?"
;   0x2e07..0x2e0b  (4 bytes)
DATA_txt_2E07:
	defb 0c9h,0d9h,03fh,000h	; 2e07

; ======================================================================
; CODIGO 0x2e0b..0x2e6e  (99 bytes)
; ======================================================================


orden_hechizo:
	ld de,00007h		;2e0b   ; Color: 7
	ld hl,02e6eh		;2e0e   ; Texto: txt_2E6E
	call pon_texto_vuelto		;2e11   ; pon_texto_vuelto(txt_2E6E, 7)
	ld hl,(00176h)		;2e14   ; hechizo
	add hl,hl			;2e17
	ld de,06e60h		;2e18   ; "vn}n<82>nぅnきnすnゥnウnケnタnネnPrayer"
	add hl,de			;2e1b
	ld e,(hl)			;2e1c   ; Texto: nombres_de_hechizos[hechizo]
	inc hl			;2e1d
	ld d,(hl)			;2e1e
	ex de,hl			;2e1f
	ld de,00007h		;2e20   ; Color: 7
	call pon_texto		;2e23   ; pon_texto(nombres_de_hechizos[hechizo], 7)
	ld hl,02e73h		;2e26   ; Mensaje: ""
	call dice		;2e29   ; dice("")
	ld hl,(00176h)		;2e2c   ; hechizo
	ld a,l			;2e2f
	or h			;2e30
	jp z,reza		;2e31   ; if (hechizo == 0) vuelve con reza()
	ld hl,(00176h)		;2e34   ; hechizo
	add hl,hl			;2e37
	ld de,001cah		;2e38
	add hl,de			;2e3b
	ld a,(hl)			;2e3c
	inc hl			;2e3d
	or (hl)			;2e3e
	jp nz,orden_hechizo_2E54		;2e3f   ; if (hechizos[hechizo] != 0) a 0x2E54
	ld hl,02e74h		;2e42   ; Mensaje: ""
	call dice		;2e45   ; dice("")
	ld hl,02e75h		;2e48   ; Mensaje: txt_2E75
	call dice		;2e4b   ; r5 = dice(txt_2E75)
	ld hl,00006h		;2e4e
	jp suena		;2e51   ; vuelve con suena(6)
orden_hechizo_2E54:
	ld hl,(00176h)		;2e54   ; hechizo
	add hl,hl			;2e57
	ld de,001cah		;2e58
	add hl,de			;2e5b
	ld a,(hl)			;2e5c
	sub 001h		;2e5d
	ld (hl),a			;2e5f
	inc hl			;2e60
	ld a,(hl)			;2e61
	sbc a,000h		;2e62
	ld (hl),a			;2e64   ; hechizos[hechizo]--
	ld de,00001h		;2e65
	ld hl,(00176h)		;2e68   ; hechizo
	jp lanza_hechizo		;2e6b   ; vuelve con lanza_hechizo(hechizo, 1)

; ----------------------------------------------------------------------
; DATOS txt_2E6E: "マホウ "
;   0x2e6e..0x2e73  (5 bytes)
DATA_txt_2E6E:
	defb 0cfh,0ceh,0b3h,020h,000h	; 2e6e

; ----------------------------------------------------------------------
; DATOS vacio_2E73: Un texto vacio: solo pasa de linea
;   0x2e73..0x2e74  (1 bytes)
DATA_vacio_2E73:
	defb 000h	; 2e73

; ----------------------------------------------------------------------
; DATOS vacio_2E74: Un texto vacio: solo pasa de linea
;   0x2e74..0x2e75  (1 bytes)
DATA_vacio_2E74:
	defb 000h	; 2e74

; ----------------------------------------------------------------------
; DATOS txt_2E75: "マホウヲ ツカイキッタ!"
;   0x2e75..0x2e82  (13 bytes)
DATA_txt_2E75:
	defb 0cfh,0ceh,0b3h,0a6h,020h,0c2h,0b6h,0b2h,0b7h,0afh,0c0h,021h,000h	; 2e75  .... ......!.

; ======================================================================
; CODIGO 0x2e82..0x2e97  (21 bytes)
; ======================================================================


orden_soltar:
	ld de,00007h		;2e82   ; Color: 7
	ld hl,02e97h		;2e85   ; Texto: txt_2E97
	call pon_texto_vuelto		;2e88   ; pon_texto_vuelto(txt_2E97, 7)
	ld hl,00001h		;2e8b   ; Ruido: 1
	call suena		;2e8e   ; r2 = suena(1)
	ld hl,02e9ch		;2e91   ; ""
	jp dice		;2e94   ; vuelve con dice("")

; ----------------------------------------------------------------------
; DATOS txt_2E97: "ステル?"
;   0x2e97..0x2e9c  (5 bytes)
DATA_txt_2E97:
	defb 0bdh,0c3h,0d9h,03fh,000h	; 2e97

; ----------------------------------------------------------------------
; DATOS vacio_2E9C: Un texto vacio: solo pasa de linea
;   0x2e9c..0x2e9d  (1 bytes)
DATA_vacio_2E9C:
	defb 000h	; 2e9c

; ======================================================================
; CODIGO 0x2e9d..0x2eb2  (21 bytes)
; ======================================================================


orden_entrar:
	ld de,00007h		;2e9d   ; Color: 7
	ld hl,02eb2h		;2ea0   ; Texto: txt_2EB2
	call pon_texto_vuelto		;2ea3   ; pon_texto_vuelto(txt_2EB2, 7)
	ld hl,02eb6h		;2ea6   ; Mensaje: txt_2EB6
	call dice		;2ea9   ; r2 = dice(txt_2EB6)
	ld hl,00001h		;2eac
	jp suena		;2eaf   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_2EB2: "ハイル"
;   0x2eb2..0x2eb6  (4 bytes)
DATA_txt_2EB2:
	defb 0cah,0b2h,0d9h,000h	; 2eb2

; ----------------------------------------------------------------------
; DATOS txt_2EB6: "?"
;   0x2eb6..0x2eb8  (2 bytes)
DATA_txt_2EB6:
	defb 03fh,000h	; 2eb6

; ======================================================================
; CODIGO 0x2eb8..0x2ec4  (12 bytes)
; ======================================================================


orden_disparar:
	ld hl,02ec4h		;2eb8   ; Mensaje: txt_2EC4
	call dice		;2ebb   ; r1 = dice(txt_2EC4)
	ld hl,00001h		;2ebe
	jp suena		;2ec1   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_2EC4: "シャゲキ?"
;   0x2ec4..0x2ecb  (7 bytes)
DATA_txt_2EC4:
	defb 0bch,0ach,0b9h,0deh,0b7h,03fh,000h	; 2ec4

; ======================================================================
; CODIGO 0x2ecb..0x2ed7  (12 bytes)
; ======================================================================


orden_coger:
	ld hl,02ed7h		;2ecb   ; Mensaje: txt_2ED7
	call dice		;2ece   ; r1 = dice(txt_2ED7)
	ld hl,00001h		;2ed1
	jp suena		;2ed4   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_2ED7: "トル?"
;   0x2ed7..0x2edb  (4 bytes)
DATA_txt_2ED7:
	defb 0c4h,0d9h,03fh,000h	; 2ed7

; ======================================================================
; CODIGO 0x2edb..0x2ef0  (21 bytes)
; ======================================================================


orden_saltar_al_espacio:
	ld de,00007h		;2edb   ; Color: 7
	ld hl,02ef0h		;2ede   ; Texto: txt_2EF0
	call pon_texto_vuelto		;2ee1   ; pon_texto_vuelto(txt_2EF0, 7)
	ld hl,02efdh		;2ee4   ; Mensaje: ""
	call dice		;2ee7   ; r2 = dice("")
	ld hl,00001h		;2eea
	jp suena		;2eed   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_2EF0: "ハイパージャンプ?"
;   0x2ef0..0x2efd  (13 bytes)
DATA_txt_2EF0:
	defb 0cah,0b2h,0cah,0dfh,0b0h,0bch,0deh,0ach,0ddh,0cch,0dfh,03fh,000h	; 2ef0  ...........?.

; ----------------------------------------------------------------------
; DATOS vacio_2EFD: Un texto vacio: solo pasa de linea
;   0x2efd..0x2efe  (1 bytes)
DATA_vacio_2EFD:
	defb 000h	; 2efd

; ======================================================================
; CODIGO 0x2efe..0x2f07  (9 bytes)
; ======================================================================


orden_mirar:
	ld hl,02f07h		;2efe   ; Mensaje: txt_2F07
	call dice		;2f01   ; r1 = dice(txt_2F07)
	jp busca_puerta_secreta		;2f04   ; vuelve con busca_puerta_secreta()

; ----------------------------------------------------------------------
; DATOS txt_2F07: "ジョウホウ,チョウサ"
;   0x2f07..0x2f13  (12 bytes)
DATA_txt_2F07:
	defb 0bch,0deh,0aeh,0b3h,0ceh,0b3h,02ch,0c1h,0aeh,0b3h,0bbh,000h	; 2f07  ......,.....

; ======================================================================
; CODIGO 0x2f13..0x2f8d  (122 bytes)
; ======================================================================


orden_escalera:		; K: sube o baja; con mirada al este o al oeste no deja
	ld de,00007h		;2f13   ; Color: 7
	ld hl,02f8dh		;2f16   ; Texto: txt_2F8D
	call pon_texto_vuelto		;2f19   ; pon_texto_vuelto(txt_2F8D, 7)
	ld hl,(004c8h)		;2f1c   ; px
	add hl,hl			;2f1f
	add hl,hl			;2f20
	add hl,hl			;2f21
	ld e,l			;2f22
	ld d,h			;2f23
	add hl,hl			;2f24
	ld c,l			;2f25
	ld b,h			;2f26
	add hl,hl			;2f27
	add hl,hl			;2f28
	add hl,de			;2f29
	add hl,bc			;2f2a
	ld de,004e0h		;2f2b
	add hl,de			;2f2e
	ex de,hl			;2f2f
	ld hl,(004cah)		;2f30   ; py
	add hl,hl			;2f33
	add hl,hl			;2f34
	add hl,hl			;2f35
	add hl,de			;2f36
	ld e,(hl)			;2f37
	ld a,e			;2f38
	cp 007h		;2f39
	jp z,orden_escalera_2F50		;2f3b   ; E = laberinto[py*8+px*88]; if (laberinto[py*8+px*88] == 7) a 0x2F50
	ld a,e			;2f3e
	cp 006h		;2f3f
	jp z,orden_escalera_2F50		;2f41   ; if ((char)DE == 6) a 0x2F50
	ld hl,02f97h		;2f44   ; Mensaje: txt_2F97
	call dice		;2f47   ; r2 = dice(txt_2F97)
	ld hl,00001h		;2f4a
	jp suena		;2f4d   ; vuelve con suena(1)
orden_escalera_2F50:
	ld hl,(004dch)		;2f50   ; rumbo
	ld a,l			;2f53
	sub 002h		;2f54
	or h			;2f56
	jp z,orden_escalera_2F63		;2f57   ; if (rumbo == 2) a 0x2F63
	ld hl,(004dch)		;2f5a   ; rumbo
	ld a,l			;2f5d
	dec a			;2f5e
	or h			;2f5f
	jp nz,orden_escalera_2F75		;2f60   ; if (rumbo != 1) a 0x2F75
orden_escalera_2F63:
	ld hl,02f99h		;2f63   ; Mensaje: ""
	call dice		;2f66   ; dice("")
	ld hl,02f9ah		;2f69   ; Mensaje: txt_2F9A
	call dice		;2f6c   ; r4 = dice(txt_2F9A)
	ld hl,00001h		;2f6f
	jp suena		;2f72   ; vuelve con suena(1)
orden_escalera_2F75:
	ld a,e			;2f75
	cp 007h		;2f76
	jp nz,orden_escalera_2F84		;2f78   ; if ((char)DE != 7) a 0x2F84
	ld hl,02fa7h		;2f7b   ; Mensaje: ""
	call dice		;2f7e   ; r5 = dice("")
	jp sube_un_piso		;2f81   ; -> sube_un_piso
orden_escalera_2F84:
	ld hl,02fa8h		;2f84   ; Mensaje: ""
	call dice		;2f87   ; r6 = dice("")
	jp baja_un_piso		;2f8a   ; vuelve con baja_un_piso()

; ----------------------------------------------------------------------
; DATOS txt_2F8D: "ノボリ,クダリ"
;   0x2f8d..0x2f97  (10 bytes)
DATA_txt_2F8D:
	defb 0c9h,0ceh,0deh,0d8h,02ch,0b8h,0c0h,0deh,0d8h,000h	; 2f8d  ....,.....

; ----------------------------------------------------------------------
; DATOS txt_2F97: "?"
;   0x2f97..0x2f99  (2 bytes)
DATA_txt_2F97:
	defb 03fh,000h	; 2f97

; ----------------------------------------------------------------------
; DATOS vacio_2F99: Un texto vacio: solo pasa de linea
;   0x2f99..0x2f9a  (1 bytes)
DATA_vacio_2F99:
	defb 000h	; 2f99

; ----------------------------------------------------------------------
; DATOS txt_2F9A: "ココデハ デキナイ!"
;   0x2f9a..0x2fa7  (13 bytes)
DATA_txt_2F9A:
	defb 0bah,0bah,0c3h,0deh,0cah,020h,0c3h,0deh,0b7h,0c5h,0b2h,021h,000h	; 2f9a  ..... .....!.

; ----------------------------------------------------------------------
; DATOS vacio_2FA7: Un texto vacio: solo pasa de linea
;   0x2fa7..0x2fa8  (1 bytes)
DATA_vacio_2FA7:
	defb 000h	; 2fa7

; ----------------------------------------------------------------------
; DATOS vacio_2FA8: Un texto vacio: solo pasa de linea
;   0x2fa8..0x2fa9  (1 bytes)
DATA_vacio_2FA8:
	defb 000h	; 2fa8

; ======================================================================
; CODIGO 0x2fa9..0x30c6  (285 bytes)
; ======================================================================


orden_abrir_ataud:		; O: el ataud que se pisa. 153 de cada 255 veces hay botin; si no, sale un monstruo delante
	ld de,00007h		;2fa9   ; Color: 7
	ld hl,030c6h		;2fac   ; Texto: txt_30C6
	call pon_texto_vuelto		;2faf   ; pon_texto_vuelto(txt_30C6, 7)
	call delante_x		;2fb2   ; delante_x()
	ex de,hl			;2fb5
	ld hl,(004c8h)		;2fb6   ; px
	add hl,de			;2fb9
	ld (02db8h),hl		;2fba   ; orden_atacar_v2 = px+r2
	call delante_y		;2fbd   ; delante_y()
	ex de,hl			;2fc0
	ld hl,(004cah)		;2fc1   ; py
	add hl,de			;2fc4
	ld (02db6h),hl		;2fc5   ; orden_atacar_v1 = py+r3
	ld hl,030cah		;2fc8   ; Mensaje: txt_30CA
	call dice		;2fcb   ; dice(txt_30CA)
	ld hl,(004c8h)		;2fce   ; px
	add hl,hl			;2fd1
	add hl,hl			;2fd2
	add hl,hl			;2fd3
	ld e,l			;2fd4
	ld d,h			;2fd5
	add hl,hl			;2fd6
	ld c,l			;2fd7
	ld b,h			;2fd8
	add hl,hl			;2fd9
	add hl,hl			;2fda
	add hl,de			;2fdb
	add hl,bc			;2fdc
	ld de,004e0h		;2fdd
	add hl,de			;2fe0
	ex de,hl			;2fe1
	ld hl,(004cah)		;2fe2   ; py
	add hl,hl			;2fe5
	add hl,hl			;2fe6
	add hl,hl			;2fe7
	add hl,de			;2fe8
	inc hl			;2fe9
	inc hl			;2fea
	inc hl			;2feb
	inc hl			;2fec
	ld a,(hl)			;2fed
	sub 005h		;2fee
	inc hl			;2ff0
	or (hl)			;2ff1
	jp z,orden_abrir_ataud_3001		;2ff2   ; if (v04E4b[py*8+px*88] == 5) a 0x3001
	ld hl,030d4h		;2ff5   ; Mensaje: txt_30D4
	call dice		;2ff8   ; r5 = dice(txt_30D4)
	ld hl,00001h		;2ffb
	jp suena		;2ffe   ; vuelve con suena(1)
orden_abrir_ataud_3001:
	ld de,000ffh		;3001   ; Hasta: 255
	ld hl,00001h		;3004   ; Desde: 1
	call azar		;3007   ; r6 = azar(1, 255)
	ld de,00068h		;300a
	call compara_con_signo		;300d
	jp nc,orden_abrir_ataud_3086		;3010   ; if (r6 >= 104) a 0x3086
	ld hl,(02db8h)		;3013   ; orden_atacar_v2
	add hl,hl			;3016
	add hl,hl			;3017
	add hl,hl			;3018
	ld e,l			;3019
	ld d,h			;301a
	add hl,hl			;301b
	ld c,l			;301c
	ld b,h			;301d
	add hl,hl			;301e
	add hl,hl			;301f
	add hl,de			;3020
	add hl,bc			;3021
	ld de,004e0h		;3022
	add hl,de			;3025
	ex de,hl			;3026
	ld hl,(02db6h)		;3027   ; orden_atacar_v1
	add hl,hl			;302a
	add hl,hl			;302b
	add hl,hl			;302c
	add hl,de			;302d
	ld a,(hl)			;302e
	dec a			;302f
	inc hl			;3030
	or (hl)			;3031
	jp z,orden_abrir_ataud_3086		;3032   ; if (laberintob[orden_atacar_v1*8+orden_atacar_v2*88] == 1) a 0x3086
	ld hl,(02db8h)		;3035   ; orden_atacar_v2
	add hl,hl			;3038
	add hl,hl			;3039
	add hl,hl			;303a
	ld e,l			;303b
	ld d,h			;303c
	add hl,hl			;303d
	ld c,l			;303e
	ld b,h			;303f
	add hl,hl			;3040
	add hl,hl			;3041
	add hl,de			;3042
	add hl,bc			;3043
	ld de,004e0h		;3044
	add hl,de			;3047
	ex de,hl			;3048
	ld hl,(02db6h)		;3049   ; orden_atacar_v1
	add hl,hl			;304c
	add hl,hl			;304d
	add hl,hl			;304e
	add hl,de			;304f
	ld a,(hl)			;3050
	sub 002h		;3051
	inc hl			;3053
	or (hl)			;3054
	jp z,orden_abrir_ataud_3086		;3055   ; if (laberintob[orden_atacar_v1*8+orden_atacar_v2*88] == 2) a 0x3086
	ld hl,(02db8h)		;3058   ; orden_atacar_v2
	add hl,hl			;305b
	add hl,hl			;305c
	add hl,hl			;305d
	ld e,l			;305e
	ld d,h			;305f
	add hl,hl			;3060
	ld c,l			;3061
	ld b,h			;3062
	add hl,hl			;3063
	add hl,hl			;3064
	add hl,de			;3065
	add hl,bc			;3066
	ld de,004e0h		;3067
	add hl,de			;306a
	ex de,hl			;306b
	ld hl,(02db6h)		;306c   ; orden_atacar_v1
	add hl,hl			;306f
	add hl,hl			;3070
	add hl,hl			;3071
	add hl,de			;3072
	inc hl			;3073
	inc hl			;3074
	ld a,(hl)			;3075
	inc hl			;3076
	and (hl)			;3077
	inc a			;3078
	jp nz,orden_abrir_ataud_3086		;3079   ; DE = 1248+orden_atacar_v2*88; if (laberinto+2b[orden_atacar_v1*8+orden_atacar_v2*88] != -1) a 0x3086
	ld hl,(02db6h)		;307c   ; orden_atacar_v1
	ex de,hl			;307f
	ld hl,(02db8h)		;3080   ; orden_atacar_v2
	jp sale_monstruo		;3083   ; vuelve con sale_monstruo(orden_atacar_v2, orden_atacar_v1)
orden_abrir_ataud_3086:
	ld hl,(004c8h)		;3086   ; px
	add hl,hl			;3089
	add hl,hl			;308a
	add hl,hl			;308b
	ld e,l			;308c
	ld d,h			;308d
	add hl,hl			;308e
	ld c,l			;308f
	ld b,h			;3090
	add hl,hl			;3091
	add hl,hl			;3092
	add hl,de			;3093
	add hl,bc			;3094
	ld de,004e0h		;3095
	add hl,de			;3098
	ex de,hl			;3099
	ld hl,(004cah)		;309a   ; py
	add hl,hl			;309d
	add hl,hl			;309e
	add hl,hl			;309f
	add hl,de			;30a0
	inc hl			;30a1
	inc hl			;30a2
	inc hl			;30a3
	inc hl			;30a4
	ld de,00000h		;30a5
	ld (hl),e			;30a8
	inc hl			;30a9
	ld (hl),d			;30aa   ; v04E4b[py*8+px*88] = 0
	ld hl,(004dah)		;30ab   ; nivel_mazmorra
	ex de,hl			;30ae
	ld hl,(004dah)		;30af   ; nivel_mazmorra
	call multiplica		;30b2
	ld de,00009h		;30b5
	add hl,de			;30b8   ; Hasta: nivel_mazmorra*nivel_mazmorra+9
	ex de,hl			;30b9
	ld hl,00003h		;30ba   ; Desde: 3
	call azar		;30bd   ; r7 = azar(3, nivel_mazmorra*nivel_mazmorra+9)
	ld de,00000h		;30c0
	jp cobra_botin		;30c3   ; vuelve con cobra_botin(r7, 0)

; ----------------------------------------------------------------------
; DATOS txt_30C6: "アケル"
;   0x30c6..0x30ca  (4 bytes)
DATA_txt_30C6:
	defb 0b1h,0b9h,0d9h,000h	; 30c6

; ----------------------------------------------------------------------
; DATOS txt_30CA: ":フルイ ヒツギ"
;   0x30ca..0x30d4  (10 bytes)
DATA_txt_30CA:
	defb 03ah,0cch,0d9h,0b2h,020h,0cbh,0c2h,0b7h,0deh,000h	; 30ca  :... .....

; ----------------------------------------------------------------------
; DATOS txt_30D4: "ココニ ナイ"
;   0x30d4..0x30db  (7 bytes)
DATA_txt_30D4:
	defb 0bah,0bah,0c6h,020h,0c5h,0b2h,000h	; 30d4

; ======================================================================
; CODIGO 0x30db..0x30e7  (12 bytes)
; ======================================================================


orden_guardar:
	ld hl,030e7h		;30db   ; Mensaje: txt_30E7
	call dice		;30de   ; r1 = dice(txt_30E7)
	ld hl,00001h		;30e1
	jp suena		;30e4   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_30E7: "ホゾン - ココデハ デキナイ!"
;   0x30e7..0x30fb  (20 bytes)
DATA_txt_30E7:
	defb 0ceh,0bfh,0deh,0ddh,020h,02dh,020h,0bah,0bah,0c3h,0deh,0cah,020h,0c3h,0deh,0b7h	; 30e7  .... - ..... ...
	defb 0c5h,0b2h,021h,000h	; 30f7

; ======================================================================
; CODIGO 0x30fb..0x3107  (12 bytes)
; ======================================================================


orden_robar:
	ld hl,03107h		;30fb   ; Mensaje: txt_3107
	call dice		;30fe   ; r1 = dice(txt_3107)
	ld hl,00001h		;3101
	jp suena		;3104   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_3107: "ヌスム?"
;   0x3107..0x310c  (5 bytes)
DATA_txt_3107:
	defb 0c7h,0bdh,0d1h,03fh,000h	; 3107

; ======================================================================
; CODIGO 0x310c..0x3118  (12 bytes)
; ======================================================================


orden_hablar:
	ld hl,03118h		;310c   ; Mensaje: txt_3118
	call dice		;310f   ; r1 = dice(txt_3118)
	ld hl,00001h		;3112
	jp suena		;3115   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_3118: "トリヒキ,ハナシヲ スル?"
;   0x3118..0x3126  (14 bytes)
DATA_txt_3118:
	defb 0c4h,0d8h,0cbh,0b7h,02ch,0cah,0c5h,0bch,0a6h,020h,0bdh,0d9h,03fh,000h	; 3118  ....,.... ..?.

; ======================================================================
; CODIGO 0x3126..0x3132  (12 bytes)
; ======================================================================


orden_vista:
	ld hl,03132h		;3126   ; Mensaje: txt_3132
	call dice		;3129   ; r1 = dice(txt_3132)
	ld hl,00001h		;312c
	jp suena		;312f   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_3132: "ガメンキリカエ?"
;   0x3132..0x313c  (10 bytes)
DATA_txt_3132:
	defb 0b6h,0deh,0d2h,0ddh,0b7h,0d8h,0b6h,0b4h,03fh,000h	; 3132  ........?.

; ======================================================================
; CODIGO 0x313c..0x3151  (21 bytes)
; ======================================================================


orden_abrir_cofre:		; U: si agilidad no llega a un numero de 1 a 75, salta la trampa, menos a los ladrones
	ld de,00007h		;313c   ; Color: 7
	ld hl,03151h		;313f   ; Texto: txt_3151
	call pon_texto_vuelto		;3142   ; pon_texto_vuelto(txt_3151, 7)
	ld de,0004bh		;3145   ; Hasta: 75
	ld hl,00001h		;3148   ; Desde: 1
	call azar		;314b   ; r2 = azar(1, 75)
	jp abre_cofre		;314e   ; -> abre_cofre

; ----------------------------------------------------------------------
; DATOS txt_3151: "アケル"
;   0x3151..0x3155  (4 bytes)
DATA_txt_3151:
	defb 0b1h,0b9h,0d9h,000h	; 3151

; ======================================================================
; CODIGO 0x3155..0x3161  (12 bytes)
; ======================================================================


orden_bajar:
	ld hl,03161h		;3155   ; Mensaje: txt_3161
	call dice		;3158   ; r1 = dice(txt_3161)
	ld hl,00001h		;315b
	jp suena		;315e   ; vuelve con suena(1)

; ----------------------------------------------------------------------
; DATOS txt_3161: "オリル?"
;   0x3161..0x3166  (5 bytes)
DATA_txt_3161:
	defb 0b5h,0d8h,0d9h,03fh,000h	; 3161

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v1: Variable de pared_izquierda
;   0x3166..0x3168  (2 bytes)
DATA_pared_izquierda_v1:
	defb 000h,000h	; 3166

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v2: Variable de pared_izquierda
;   0x3168..0x316a  (2 bytes)
DATA_pared_izquierda_v2:
	defb 000h,000h	; 3168

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v3: Variable de pared_izquierda
;   0x316a..0x316c  (2 bytes)
DATA_pared_izquierda_v3:
	defb 000h,000h	; 316a

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v4: Variable de pared_izquierda
;   0x316c..0x316e  (2 bytes)
DATA_pared_izquierda_v4:
	defb 000h,000h	; 316c

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v5: Variable de pared_izquierda
;   0x316e..0x3170  (2 bytes)
DATA_pared_izquierda_v5:
	defb 000h,000h	; 316e

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v6: Variable de pared_izquierda
;   0x3170..0x3172  (2 bytes)
DATA_pared_izquierda_v6:
	defb 000h,000h	; 3170

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v7: Variable de pared_izquierda
;   0x3172..0x3174  (2 bytes)
DATA_pared_izquierda_v7:
	defb 000h,000h	; 3172

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v8: Variable de pared_izquierda
;   0x3174..0x3176  (2 bytes)
DATA_pared_izquierda_v8:
	defb 000h,000h	; 3174

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v9: Variable de pared_izquierda
;   0x3176..0x3178  (2 bytes)
DATA_pared_izquierda_v9:
	defb 000h,000h	; 3176

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v10: Variable de pared_izquierda
;   0x3178..0x317a  (2 bytes)
DATA_pared_izquierda_v10:
	defb 000h,000h	; 3178

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v11: Variable de pared_izquierda
;   0x317a..0x317c  (2 bytes)
DATA_pared_izquierda_v11:
	defb 000h,000h	; 317a

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v12: Variable de pared_izquierda
;   0x317c..0x317e  (2 bytes)
DATA_pared_izquierda_v12:
	defb 000h,000h	; 317c

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v13: Variable de pared_izquierda
;   0x317e..0x3180  (2 bytes)
DATA_pared_izquierda_v13:
	defb 000h,000h	; 317e

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v14: Variable de pared_izquierda
;   0x3180..0x3182  (2 bytes)
DATA_pared_izquierda_v14:
	defb 000h,000h	; 3180

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v15: Variable de pared_izquierda
;   0x3182..0x3184  (2 bytes)
DATA_pared_izquierda_v15:
	defb 000h,000h	; 3182

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v16: Variable de pared_izquierda
;   0x3184..0x3186  (2 bytes)
DATA_pared_izquierda_v16:
	defb 000h,000h	; 3184

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v17: Variable de pared_izquierda
;   0x3186..0x3188  (2 bytes)
DATA_pared_izquierda_v17:
	defb 000h,000h	; 3186

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v18: Variable de pared_izquierda
;   0x3188..0x318a  (2 bytes)
DATA_pared_izquierda_v18:
	defb 000h,000h	; 3188

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v19: Variable de pared_izquierda
;   0x318a..0x318c  (2 bytes)
DATA_pared_izquierda_v19:
	defb 000h,000h	; 318a

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v20: Variable de pared_izquierda
;   0x318c..0x318e  (2 bytes)
DATA_pared_izquierda_v20:
	defb 000h,000h	; 318c

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v21: Variable de pared_izquierda
;   0x318e..0x3190  (2 bytes)
DATA_pared_izquierda_v21:
	defb 000h,000h	; 318e

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v22: Variable de pared_izquierda
;   0x3190..0x3192  (2 bytes)
DATA_pared_izquierda_v22:
	defb 000h,000h	; 3190

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v23: Variable de pared_izquierda
;   0x3192..0x3194  (2 bytes)
DATA_pared_izquierda_v23:
	defb 000h,000h	; 3192

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v24: Variable de pared_izquierda
;   0x3194..0x3196  (2 bytes)
DATA_pared_izquierda_v24:
	defb 000h,000h	; 3194

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v25: Variable de pared_izquierda
;   0x3196..0x3198  (2 bytes)
DATA_pared_izquierda_v25:
	defb 000h,000h	; 3196

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v26: Variable de pared_izquierda
;   0x3198..0x319a  (2 bytes)
DATA_pared_izquierda_v26:
	defb 000h,000h	; 3198

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v27: Variable de pared_izquierda
;   0x319a..0x319c  (2 bytes)
DATA_pared_izquierda_v27:
	defb 000h,000h	; 319a

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v28: Variable de pared_izquierda
;   0x319c..0x319e  (2 bytes)
DATA_pared_izquierda_v28:
	defb 000h,000h	; 319c

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v29: Variable de pared_izquierda
;   0x319e..0x31a0  (2 bytes)
DATA_pared_izquierda_v29:
	defb 000h,000h	; 319e

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v30: Variable de pared_izquierda
;   0x31a0..0x31a2  (2 bytes)
DATA_pared_izquierda_v30:
	defb 000h,000h	; 31a0

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v31: Variable de pared_izquierda
;   0x31a2..0x31a4  (2 bytes)
DATA_pared_izquierda_v31:
	defb 000h,000h	; 31a2

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v32: Variable de pared_izquierda
;   0x31a4..0x31a6  (2 bytes)
DATA_pared_izquierda_v32:
	defb 000h,000h	; 31a4

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v33: Variable de pared_izquierda
;   0x31a6..0x31a8  (2 bytes)
DATA_pared_izquierda_v33:
	defb 000h,000h	; 31a6

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v34: Variable de pared_izquierda
;   0x31a8..0x31aa  (2 bytes)
DATA_pared_izquierda_v34:
	defb 000h,000h	; 31a8

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v35: Variable de pared_izquierda
;   0x31aa..0x31ac  (2 bytes)
DATA_pared_izquierda_v35:
	defb 000h,000h	; 31aa

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v36: Variable de pared_izquierda
;   0x31ac..0x31ae  (2 bytes)
DATA_pared_izquierda_v36:
	defb 000h,000h	; 31ac

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v37: Variable de pared_izquierda
;   0x31ae..0x31b0  (2 bytes)
DATA_pared_izquierda_v37:
	defb 000h,000h	; 31ae

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v38: Variable de pared_izquierda
;   0x31b0..0x31b2  (2 bytes)
DATA_pared_izquierda_v38:
	defb 000h,000h	; 31b0

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v39: Variable de pared_izquierda
;   0x31b2..0x31b4  (2 bytes)
DATA_pared_izquierda_v39:
	defb 000h,000h	; 31b2

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v40: Variable de pared_izquierda
;   0x31b4..0x31b6  (2 bytes)
DATA_pared_izquierda_v40:
	defb 000h,000h	; 31b4

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v41: Variable de pared_izquierda
;   0x31b6..0x31b8  (2 bytes)
DATA_pared_izquierda_v41:
	defb 000h,000h	; 31b6

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v42: Variable de pared_izquierda
;   0x31b8..0x31ba  (2 bytes)
DATA_pared_izquierda_v42:
	defb 000h,000h	; 31b8

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v43: Variable de pared_izquierda
;   0x31ba..0x31bc  (2 bytes)
DATA_pared_izquierda_v43:
	defb 000h,000h	; 31ba

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v44: Variable de pared_izquierda
;   0x31bc..0x31be  (2 bytes)
DATA_pared_izquierda_v44:
	defb 000h,000h	; 31bc

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v45: Variable de pared_izquierda
;   0x31be..0x31c0  (2 bytes)
DATA_pared_izquierda_v45:
	defb 000h,000h	; 31be

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v46: Variable de pared_izquierda
;   0x31c0..0x31c2  (2 bytes)
DATA_pared_izquierda_v46:
	defb 000h,000h	; 31c0

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v47: Variable de pared_izquierda
;   0x31c2..0x31c4  (2 bytes)
DATA_pared_izquierda_v47:
	defb 000h,000h	; 31c2

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v48: Variable de pared_izquierda
;   0x31c4..0x31c6  (2 bytes)
DATA_pared_izquierda_v48:
	defb 000h,000h	; 31c4

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v49: Variable de pared_izquierda
;   0x31c6..0x31c8  (2 bytes)
DATA_pared_izquierda_v49:
	defb 000h,000h	; 31c6

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v50: Variable de pared_izquierda
;   0x31c8..0x31c9  (1 bytes)
DATA_pared_izquierda_v50:
	defb 000h	; 31c8

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v51: Variable de pared_izquierda
;   0x31c9..0x31ca  (1 bytes)
DATA_pared_izquierda_v51:
	defb 000h	; 31c9

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v52: Variable de pared_izquierda
;   0x31ca..0x31cb  (1 bytes)
DATA_pared_izquierda_v52:
	defb 000h	; 31ca

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v53: Variable de pared_izquierda
;   0x31cb..0x31cc  (1 bytes)
DATA_pared_izquierda_v53:
	defb 000h	; 31cb

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v54: Variable de pared_izquierda
;   0x31cc..0x31cd  (1 bytes)
DATA_pared_izquierda_v54:
	defb 000h	; 31cc

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v55: Variable de pared_izquierda
;   0x31cd..0x31ce  (1 bytes)
DATA_pared_izquierda_v55:
	defb 000h	; 31cd

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v56: Variable de pared_izquierda
;   0x31ce..0x31d0  (2 bytes)
DATA_pared_izquierda_v56:
	defb 000h,000h	; 31ce

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v57: Variable de pared_izquierda
;   0x31d0..0x31d2  (2 bytes)
DATA_pared_izquierda_v57:
	defb 000h,000h	; 31d0

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v58: Variable de pared_izquierda
;   0x31d2..0x31d4  (2 bytes)
DATA_pared_izquierda_v58:
	defb 000h,000h	; 31d2

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v59: Variable de pared_izquierda
;   0x31d4..0x31d6  (2 bytes)
DATA_pared_izquierda_v59:
	defb 000h,000h	; 31d4

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v60: Variable de pared_izquierda
;   0x31d6..0x31d8  (2 bytes)
DATA_pared_izquierda_v60:
	defb 000h,000h	; 31d6

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v61: Variable de pared_izquierda
;   0x31d8..0x31da  (2 bytes)
DATA_pared_izquierda_v61:
	defb 000h,000h	; 31d8

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v62: Variable de pared_izquierda
;   0x31da..0x31dc  (2 bytes)
DATA_pared_izquierda_v62:
	defb 000h,000h	; 31da

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v63: Variable de pared_izquierda
;   0x31dc..0x31de  (2 bytes)
DATA_pared_izquierda_v63:
	defb 000h,000h	; 31dc

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v64: Variable de pared_izquierda
;   0x31de..0x31e0  (2 bytes)
DATA_pared_izquierda_v64:
	defb 000h,000h	; 31de

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v65: Variable de pared_izquierda
;   0x31e0..0x31e2  (2 bytes)
DATA_pared_izquierda_v65:
	defb 000h,000h	; 31e0

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v66: Variable de pared_izquierda
;   0x31e2..0x31e4  (2 bytes)
DATA_pared_izquierda_v66:
	defb 000h,000h	; 31e2

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v67: Variable de pared_izquierda
;   0x31e4..0x31e6  (2 bytes)
DATA_pared_izquierda_v67:
	defb 000h,000h	; 31e4

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v68: Variable de pared_izquierda
;   0x31e6..0x31e8  (2 bytes)
DATA_pared_izquierda_v68:
	defb 000h,000h	; 31e6

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v69: Variable de pared_izquierda
;   0x31e8..0x31ea  (2 bytes)
DATA_pared_izquierda_v69:
	defb 000h,000h	; 31e8

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v70: Variable de pared_izquierda
;   0x31ea..0x31ec  (2 bytes)
DATA_pared_izquierda_v70:
	defb 000h,000h	; 31ea

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v71: Variable de pared_izquierda
;   0x31ec..0x31ee  (2 bytes)
DATA_pared_izquierda_v71:
	defb 000h,000h	; 31ec

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v72: Variable de pared_izquierda
;   0x31ee..0x31f0  (2 bytes)
DATA_pared_izquierda_v72:
	defb 000h,000h	; 31ee

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v73: Variable de pared_izquierda
;   0x31f0..0x31f2  (2 bytes)
DATA_pared_izquierda_v73:
	defb 000h,000h	; 31f0

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v74: Variable de pared_izquierda
;   0x31f2..0x31f4  (2 bytes)
DATA_pared_izquierda_v74:
	defb 000h,000h	; 31f2

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v75: Variable de pared_izquierda
;   0x31f4..0x31f6  (2 bytes)
DATA_pared_izquierda_v75:
	defb 000h,000h	; 31f4

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v76: Variable de pared_izquierda
;   0x31f6..0x31f8  (2 bytes)
DATA_pared_izquierda_v76:
	defb 000h,000h	; 31f6

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v77: Variable de pared_izquierda
;   0x31f8..0x31fa  (2 bytes)
DATA_pared_izquierda_v77:
	defb 000h,000h	; 31f8

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v78: Variable de pared_izquierda
;   0x31fa..0x31fc  (2 bytes)
DATA_pared_izquierda_v78:
	defb 000h,000h	; 31fa

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v79: Variable de pared_izquierda
;   0x31fc..0x31fe  (2 bytes)
DATA_pared_izquierda_v79:
	defb 000h,000h	; 31fc

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v80: Variable de pared_izquierda
;   0x31fe..0x3200  (2 bytes)
DATA_pared_izquierda_v80:
	defb 000h,000h	; 31fe

; ----------------------------------------------------------------------
; DATOS pared_izquierda_v81: Variable de pared_izquierda
;   0x3200..0x3202  (2 bytes)
DATA_pared_izquierda_v81:
	defb 000h,000h	; 3200

; ======================================================================
; CODIGO 0x3202..0x3c9c  (2714 bytes)
; ======================================================================


pared_izquierda:
	ld (03166h),hl		;3202   ; pared_izquierda_v1 = HL
	ex de,hl			;3205
	ld hl,00005h		;3206
	call compara_con_signo		;3209
	ret c			;320c   ; if (5 < HL) vuelve
	ld hl,00007h		;320d
	push hl			;3210   ; Color: 7
	ld hl,(03166h)		;3211   ; pared_izquierda_v1
	add hl,hl			;3214
	ld de,07b96h		;3215   ; perspectiva_y
	add hl,de			;3218
	ld e,(hl)			;3219
	inc hl			;321a
	ld d,(hl)			;321b
	ld hl,00007h		;321c
	add hl,de			;321f
	push hl			;3220   ; A y: perspectiva_y[pared_izquierda_v1]+7
	ld hl,(03166h)		;3221   ; pared_izquierda_v1
	add hl,hl			;3224
	ld de,07b8ah		;3225   ; perspectiva_x
	add hl,de			;3228
	ld e,(hl)			;3229
	inc hl			;322a
	ld d,(hl)			;322b
	ld hl,0001bh		;322c
	add hl,de			;322f
	ld c,l			;3230   ; A x: perspectiva_x[pared_izquierda_v1]+27
	ld b,h			;3231
	ld hl,(03166h)		;3232   ; pared_izquierda_v1
	add hl,hl			;3235
	ld de,07b94h		;3236
	add hl,de			;3239
	ld e,(hl)			;323a
	inc hl			;323b
	ld d,(hl)			;323c
	ld hl,00007h		;323d
	add hl,de			;3240
	push hl			;3241
	ld hl,(03166h)		;3242   ; pared_izquierda_v1
	add hl,hl			;3245
	ld de,07b88h		;3246
	add hl,de			;3249
	ld e,(hl)			;324a
	inc hl			;324b
	ld d,(hl)			;324c
	ld hl,0001bh		;324d
	add hl,de			;3250   ; De x: v7B88[pared_izquierda_v1]+27
	pop de			;3251   ; De y: v7B94[pared_izquierda_v1]+7
	call linea		;3252   ; linea(v7B88[pared_izquierda_v1]+27, v7B94[pared_izquierda_v1]+7, perspectiva_x[pared_izquierda_v1]+27, perspectiva_y[pared_izquierda_v1]+7, 7)
	pop bc			;3255   ; Fuera de la pila: A y
	pop bc			;3256   ; Fuera de la pila: Color
	ld hl,00007h		;3257
	push hl			;325a   ; Color: 7
	ld hl,(03166h)		;325b   ; pared_izquierda_v1
	add hl,hl			;325e
	ld de,07b96h		;325f   ; perspectiva_y
	add hl,de			;3262
	ld de,00098h		;3263
	ld a,e			;3266
	sub (hl)			;3267
	ld e,a			;3268
	inc hl			;3269
	ld a,d			;326a
	sbc a,(hl)			;326b
	ld d,a			;326c
	push de			;326d   ; A y: 152-perspectiva_y[pared_izquierda_v1]
	ld hl,(03166h)		;326e   ; pared_izquierda_v1
	add hl,hl			;3271
	ld de,07b8ah		;3272   ; perspectiva_x
	add hl,de			;3275
	ld e,(hl)			;3276
	inc hl			;3277
	ld d,(hl)			;3278
	ld hl,0001bh		;3279
	add hl,de			;327c
	ld c,l			;327d   ; A x: perspectiva_x[pared_izquierda_v1]+27
	ld b,h			;327e
	ld hl,(03166h)		;327f   ; pared_izquierda_v1
	add hl,hl			;3282
	ld de,07b94h		;3283
	add hl,de			;3286
	ld de,00098h		;3287
	ld a,e			;328a
	sub (hl)			;328b
	ld e,a			;328c
	inc hl			;328d
	ld a,d			;328e
	sbc a,(hl)			;328f
	ld d,a			;3290
	push de			;3291
	ld hl,(03166h)		;3292   ; pared_izquierda_v1
	add hl,hl			;3295
	ld de,07b88h		;3296
	add hl,de			;3299
	ld e,(hl)			;329a
	inc hl			;329b
	ld d,(hl)			;329c
	ld hl,0001bh		;329d
	add hl,de			;32a0   ; De x: v7B88[pared_izquierda_v1]+27
	pop de			;32a1   ; De y: 152-v7B94[pared_izquierda_v1]
	call linea		;32a2   ; r2 = linea(v7B88[pared_izquierda_v1]+27, 152-v7B94[pared_izquierda_v1], perspectiva_x[pared_izquierda_v1]+27, 152-perspectiva_y[pared_izquierda_v1], 7)
	pop bc			;32a5   ; Fuera de la pila: A y
	pop bc			;32a6   ; Fuera de la pila: Color
	ret			;32a7
pared_derecha:
	ld (03168h),hl		;32a8   ; pared_izquierda_v2 = HL
	ex de,hl			;32ab
	ld hl,00005h		;32ac
	call compara_con_signo		;32af
	ret c			;32b2   ; if (5 < HL) vuelve
	ld hl,00007h		;32b3
	push hl			;32b6   ; Color: 7
	ld hl,(03168h)		;32b7   ; pared_izquierda_v2
	add hl,hl			;32ba
	ld de,07b96h		;32bb   ; perspectiva_y
	add hl,de			;32be
	ld e,(hl)			;32bf
	inc hl			;32c0
	ld d,(hl)			;32c1
	ld hl,00007h		;32c2
	add hl,de			;32c5
	push hl			;32c6   ; A y: perspectiva_y[pared_izquierda_v2]+7
	ld hl,(03168h)		;32c7   ; pared_izquierda_v2
	add hl,hl			;32ca
	ld de,07b8ah		;32cb   ; perspectiva_x
	add hl,de			;32ce
	ld de,001e4h		;32cf
	ld a,e			;32d2
	sub (hl)			;32d3
	ld c,a			;32d4   ; A x: 484-perspectiva_x[pared_izquierda_v2]
	inc hl			;32d5
	ld a,d			;32d6
	sbc a,(hl)			;32d7
	ld b,a			;32d8
	ld hl,(03168h)		;32d9   ; pared_izquierda_v2
	add hl,hl			;32dc
	ld de,07b94h		;32dd
	add hl,de			;32e0
	ld e,(hl)			;32e1
	inc hl			;32e2
	ld d,(hl)			;32e3
	ld hl,00007h		;32e4
	add hl,de			;32e7
	push hl			;32e8
	ld hl,(03168h)		;32e9   ; pared_izquierda_v2
	add hl,hl			;32ec
	ld de,07b88h		;32ed
	add hl,de			;32f0
	ld de,001e4h		;32f1
	ld a,e			;32f4
	sub (hl)			;32f5
	ld e,a			;32f6   ; De x: 484-v7B88[pared_izquierda_v2]
	inc hl			;32f7
	ld a,d			;32f8
	sbc a,(hl)			;32f9
	ld d,a			;32fa
	ex de,hl			;32fb
	pop de			;32fc   ; De y: v7B94[pared_izquierda_v2]+7
	call linea		;32fd   ; linea(484-v7B88[pared_izquierda_v2], v7B94[pared_izquierda_v2]+7, 484-perspectiva_x[pared_izquierda_v2], perspectiva_y[pared_izquierda_v2]+7, 7)
	pop bc			;3300   ; Fuera de la pila: A y
	pop bc			;3301   ; Fuera de la pila: Color
	ld hl,00007h		;3302
	push hl			;3305   ; Color: 7
	ld hl,(03168h)		;3306   ; pared_izquierda_v2
	add hl,hl			;3309
	ld de,07b96h		;330a   ; perspectiva_y
	add hl,de			;330d
	ld de,00098h		;330e
	ld a,e			;3311
	sub (hl)			;3312
	ld e,a			;3313
	inc hl			;3314
	ld a,d			;3315
	sbc a,(hl)			;3316
	ld d,a			;3317
	push de			;3318   ; A y: 152-perspectiva_y[pared_izquierda_v2]
	ld hl,(03168h)		;3319   ; pared_izquierda_v2
	add hl,hl			;331c
	ld de,07b8ah		;331d   ; perspectiva_x
	add hl,de			;3320
	ld de,001e4h		;3321
	ld a,e			;3324
	sub (hl)			;3325
	ld c,a			;3326   ; A x: 484-perspectiva_x[pared_izquierda_v2]
	inc hl			;3327
	ld a,d			;3328
	sbc a,(hl)			;3329
	ld b,a			;332a
	ld hl,(03168h)		;332b   ; pared_izquierda_v2
	add hl,hl			;332e
	ld de,07b94h		;332f
	add hl,de			;3332
	ld de,00098h		;3333
	ld a,e			;3336
	sub (hl)			;3337
	ld e,a			;3338
	inc hl			;3339
	ld a,d			;333a
	sbc a,(hl)			;333b
	ld d,a			;333c
	push de			;333d
	ld hl,(03168h)		;333e   ; pared_izquierda_v2
	add hl,hl			;3341
	ld de,07b88h		;3342
	add hl,de			;3345
	ld de,001e4h		;3346
	ld a,e			;3349
	sub (hl)			;334a
	ld e,a			;334b   ; De x: 484-v7B88[pared_izquierda_v2]
	inc hl			;334c
	ld a,d			;334d
	sbc a,(hl)			;334e
	ld d,a			;334f
	ex de,hl			;3350
	pop de			;3351   ; De y: 152-v7B94[pared_izquierda_v2]
	call linea		;3352   ; r2 = linea(484-v7B88[pared_izquierda_v2], 152-v7B94[pared_izquierda_v2], 484-perspectiva_x[pared_izquierda_v2], 152-perspectiva_y[pared_izquierda_v2], 7)
	pop bc			;3355   ; Fuera de la pila: A y
	pop bc			;3356   ; Fuera de la pila: Color
	ret			;3357
pared_de_frente:
	ld (0316eh),hl		;3358   ; pared_izquierda_v5 = HL
	ld hl,00000h		;335b
	ld (0316ch),hl		;335e   ; pared_izquierda_v4 = 0
	ld hl,00000h		;3361
	ld (0316ah),hl		;3364   ; pared_izquierda_v3 = 0
	ld hl,(0316eh)		;3367   ; pared_izquierda_v5
	ld a,l			;336a
	or h			;336b
	jp nz,pared_de_frente_3378		;336c   ; if (pared_izquierda_v5 != 0) a 0x3378
	ld hl,00008h		;336f
	ld (0316ah),hl		;3372   ; pared_izquierda_v3 = 8
	ld (0316ch),hl		;3375   ; pared_izquierda_v4 = 8
pared_de_frente_3378:
	ld hl,(0316eh)		;3378   ; pared_izquierda_v5
	ex de,hl			;337b
	ld hl,00005h		;337c
	call compara_con_signo		;337f
	ret c			;3382   ; if (5 < pared_izquierda_v5) vuelve
	ld hl,00007h		;3383
	push hl			;3386   ; Color: 7
	ld hl,(0316eh)		;3387   ; pared_izquierda_v5
	add hl,hl			;338a
	ld de,07b96h		;338b   ; perspectiva_y
	add hl,de			;338e
	ld e,(hl)			;338f
	inc hl			;3390
	ld d,(hl)			;3391
	ld hl,00007h		;3392
	add hl,de			;3395
	ex de,hl			;3396
	ld hl,(0316ah)		;3397   ; pared_izquierda_v3
	add hl,de			;339a
	push hl			;339b   ; A y: pared_izquierda_v3+perspectiva_y[pared_izquierda_v5]+7
	ld hl,(0316eh)		;339c   ; pared_izquierda_v5
	add hl,hl			;339f
	ld de,07b8ah		;33a0   ; perspectiva_x
	add hl,de			;33a3
	ld de,001e4h		;33a4
	ld a,e			;33a7
	sub (hl)			;33a8
	ld e,a			;33a9
	inc hl			;33aa
	ld a,d			;33ab
	sbc a,(hl)			;33ac
	ld d,a			;33ad
	ld hl,(0316ch)		;33ae   ; pared_izquierda_v4
	ld a,e			;33b1
	sub l			;33b2
	ld c,a			;33b3   ; A x: (ho(484-perspectiva_x[pared_izquierda_v5]-pared_izquierda_v4):(228-perspectiva_x[pared_izquierda_v5*2])-pared_izquierda_v4)
	ld a,d			;33b4
	sbc a,h			;33b5
	ld b,a			;33b6
	ld hl,(0316eh)		;33b7   ; pared_izquierda_v5
	add hl,hl			;33ba
	ld de,07b96h		;33bb   ; perspectiva_y
	add hl,de			;33be
	ld e,(hl)			;33bf
	inc hl			;33c0
	ld d,(hl)			;33c1
	ld hl,00007h		;33c2
	add hl,de			;33c5
	ex de,hl			;33c6
	ld hl,(0316ah)		;33c7   ; pared_izquierda_v3
	add hl,de			;33ca
	push hl			;33cb
	ld hl,(0316eh)		;33cc   ; pared_izquierda_v5
	add hl,hl			;33cf
	ld de,07b8ah		;33d0   ; perspectiva_x
	add hl,de			;33d3
	ld e,(hl)			;33d4
	inc hl			;33d5
	ld d,(hl)			;33d6
	ld hl,0001bh		;33d7
	add hl,de			;33da
	ex de,hl			;33db
	ld hl,(0316ch)		;33dc   ; pared_izquierda_v4
	add hl,de			;33df   ; De x: pared_izquierda_v4+perspectiva_x[pared_izquierda_v5]+27
	pop de			;33e0   ; De y: pared_izquierda_v3+perspectiva_y[pared_izquierda_v5]+7
	call linea		;33e1   ; linea(pared_izquierda_v4+perspectiva_x[pared_izquierda_v5]+27, pared_izquierda_v3+perspectiva_y[pared_izquierda_v5]+7, (ho(484-perspectiva_x[pared_izquierda_v5]-pared_izquierda_v4):(228-perspectiva_x[pared_izquierda_v5*2])-par...
	pop bc			;33e4   ; Fuera de la pila: A y
	pop bc			;33e5   ; Fuera de la pila: Color
	ld hl,00007h		;33e6
	push hl			;33e9   ; Color: 7
	ld hl,(0316eh)		;33ea   ; pared_izquierda_v5
	add hl,hl			;33ed
	ld de,07b96h		;33ee   ; perspectiva_y
	add hl,de			;33f1
	ld de,00098h		;33f2
	ld a,e			;33f5
	sub (hl)			;33f6
	ld e,a			;33f7
	inc hl			;33f8
	ld a,d			;33f9
	sbc a,(hl)			;33fa
	ld d,a			;33fb
	ld hl,(0316ah)		;33fc   ; pared_izquierda_v3
	ld a,e			;33ff
	sub l			;3400
	ld l,a			;3401
	ld a,d			;3402
	sbc a,h			;3403
	ld h,a			;3404
	push hl			;3405   ; A y: (ho(152-perspectiva_y[pared_izquierda_v5]-pared_izquierda_v3):(152-perspectiva_y[pared_izquierda_v5*2])-pared_izquierda_v3)
	ld hl,(0316eh)		;3406   ; pared_izquierda_v5
	add hl,hl			;3409
	ld de,07b8ah		;340a   ; perspectiva_x
	add hl,de			;340d
	ld de,001e4h		;340e
	ld a,e			;3411
	sub (hl)			;3412
	ld e,a			;3413
	inc hl			;3414
	ld a,d			;3415
	sbc a,(hl)			;3416
	ld d,a			;3417
	ld hl,(0316ch)		;3418   ; pared_izquierda_v4
	ld a,e			;341b
	sub l			;341c
	ld c,a			;341d   ; A x: (ho(484-perspectiva_x[pared_izquierda_v5]-pared_izquierda_v4):(228-perspectiva_x[pared_izquierda_v5*2])-pared_izquierda_v4)
	ld a,d			;341e
	sbc a,h			;341f
	ld b,a			;3420
	ld hl,(0316eh)		;3421   ; pared_izquierda_v5
	add hl,hl			;3424
	ld de,07b96h		;3425   ; perspectiva_y
	add hl,de			;3428
	ld de,00098h		;3429
	ld a,e			;342c
	sub (hl)			;342d
	ld e,a			;342e
	inc hl			;342f
	ld a,d			;3430
	sbc a,(hl)			;3431
	ld d,a			;3432
	ld hl,(0316ah)		;3433   ; pared_izquierda_v3
	ld a,e			;3436
	sub l			;3437
	ld l,a			;3438
	ld a,d			;3439
	sbc a,h			;343a
	ld h,a			;343b
	push hl			;343c
	ld hl,(0316eh)		;343d   ; pared_izquierda_v5
	add hl,hl			;3440
	ld de,07b8ah		;3441   ; perspectiva_x
	add hl,de			;3444
	ld e,(hl)			;3445
	inc hl			;3446
	ld d,(hl)			;3447
	ld hl,0001bh		;3448
	add hl,de			;344b
	ex de,hl			;344c
	ld hl,(0316ch)		;344d   ; pared_izquierda_v4
	add hl,de			;3450   ; De x: pared_izquierda_v4+perspectiva_x[pared_izquierda_v5]+27
	pop de			;3451   ; De y: (ho(152-perspectiva_y[pared_izquierda_v5]-pared_izquierda_v3):(152-perspectiva_y[pared_izquierda_v5*2])-pared_izquierda_v3)
	call linea		;3452   ; r2 = linea(pared_izquierda_v4+perspectiva_x[pared_izquierda_v5]+27, (ho(152-perspectiva_y[pared_izquierda_v5]-pared_izquierda_v3):(152-perspectiva_y[pared_izquierda_v5*2])-pared_izquierda_v3), (ho(484-perspectiva_x[pared_izqui...
	pop bc			;3455   ; Fuera de la pila: A y
	pop bc			;3456   ; Fuera de la pila: Color
	ret			;3457
hueco_izquierdo:
	ld (03170h),hl		;3458   ; pared_izquierda_v6 = HL
	ex de,hl			;345b
	ld hl,00005h		;345c
	call compara_con_signo		;345f
	ret c			;3462   ; if (5 < HL) vuelve
	ld hl,00007h		;3463
	push hl			;3466   ; Color: 7
	ld hl,(03170h)		;3467   ; pared_izquierda_v6
	add hl,hl			;346a
	ld de,07b96h		;346b   ; perspectiva_y
	add hl,de			;346e
	ld e,(hl)			;346f
	inc hl			;3470
	ld d,(hl)			;3471
	ld hl,00007h		;3472
	add hl,de			;3475
	push hl			;3476   ; A y: perspectiva_y[pared_izquierda_v6]+7
	ld hl,(03170h)		;3477   ; pared_izquierda_v6
	add hl,hl			;347a
	ld de,07b8ah		;347b   ; perspectiva_x
	add hl,de			;347e
	ld e,(hl)			;347f
	inc hl			;3480
	ld d,(hl)			;3481
	ld hl,0001bh		;3482
	add hl,de			;3485
	ld c,l			;3486   ; A x: perspectiva_x[pared_izquierda_v6]+27
	ld b,h			;3487
	ld hl,(03170h)		;3488   ; pared_izquierda_v6
	add hl,hl			;348b
	ld de,07b96h		;348c   ; perspectiva_y
	add hl,de			;348f
	ld e,(hl)			;3490
	inc hl			;3491
	ld d,(hl)			;3492
	ld hl,00007h		;3493
	add hl,de			;3496
	push hl			;3497
	ld hl,(03170h)		;3498   ; pared_izquierda_v6
	add hl,hl			;349b
	ld de,07b88h		;349c
	add hl,de			;349f
	ld e,(hl)			;34a0
	inc hl			;34a1
	ld d,(hl)			;34a2
	ld hl,0001bh		;34a3
	add hl,de			;34a6   ; De x: v7B88[pared_izquierda_v6]+27
	pop de			;34a7   ; De y: perspectiva_y[pared_izquierda_v6]+7
	call linea		;34a8   ; linea(v7B88[pared_izquierda_v6]+27, perspectiva_y[pared_izquierda_v6]+7, perspectiva_x[pared_izquierda_v6]+27, perspectiva_y[pared_izquierda_v6]+7, 7)
	pop bc			;34ab   ; Fuera de la pila: A y
	pop bc			;34ac   ; Fuera de la pila: Color
	ld hl,00007h		;34ad
	push hl			;34b0   ; Color: 7
	ld hl,(03170h)		;34b1   ; pared_izquierda_v6
	add hl,hl			;34b4
	ld de,07b96h		;34b5   ; perspectiva_y
	add hl,de			;34b8
	ld de,00098h		;34b9
	ld a,e			;34bc
	sub (hl)			;34bd
	ld e,a			;34be
	inc hl			;34bf
	ld a,d			;34c0
	sbc a,(hl)			;34c1
	ld d,a			;34c2
	push de			;34c3   ; A y: 152-perspectiva_y[pared_izquierda_v6]
	ld hl,(03170h)		;34c4   ; pared_izquierda_v6
	add hl,hl			;34c7
	ld de,07b8ah		;34c8   ; perspectiva_x
	add hl,de			;34cb
	ld e,(hl)			;34cc
	inc hl			;34cd
	ld d,(hl)			;34ce
	ld hl,0001bh		;34cf
	add hl,de			;34d2
	ld c,l			;34d3   ; A x: perspectiva_x[pared_izquierda_v6]+27
	ld b,h			;34d4
	ld hl,(03170h)		;34d5   ; pared_izquierda_v6
	add hl,hl			;34d8
	ld de,07b96h		;34d9   ; perspectiva_y
	add hl,de			;34dc
	ld de,00098h		;34dd
	ld a,e			;34e0
	sub (hl)			;34e1
	ld e,a			;34e2
	inc hl			;34e3
	ld a,d			;34e4
	sbc a,(hl)			;34e5
	ld d,a			;34e6
	push de			;34e7
	ld hl,(03170h)		;34e8   ; pared_izquierda_v6
	add hl,hl			;34eb
	ld de,07b88h		;34ec
	add hl,de			;34ef
	ld e,(hl)			;34f0
	inc hl			;34f1
	ld d,(hl)			;34f2
	ld hl,0001bh		;34f3
	add hl,de			;34f6   ; De x: v7B88[pared_izquierda_v6]+27
	pop de			;34f7   ; De y: 152-perspectiva_y[pared_izquierda_v6]
	call linea		;34f8   ; r4 = linea(v7B88[pared_izquierda_v6]+27, 152-perspectiva_y[pared_izquierda_v6], perspectiva_x[pared_izquierda_v6]+27, 152-perspectiva_y[pared_izquierda_v6], 7)
	pop bc			;34fb   ; Fuera de la pila: A y
	pop bc			;34fc   ; Fuera de la pila: Color
	ret			;34fd
hueco_derecho:
	ld (03172h),hl		;34fe   ; pared_izquierda_v7 = HL
	ex de,hl			;3501
	ld hl,00005h		;3502
	call compara_con_signo		;3505
	ret c			;3508   ; if (5 < HL) vuelve
	ld hl,00007h		;3509
	push hl			;350c   ; Color: 7
	ld hl,(03172h)		;350d   ; pared_izquierda_v7
	add hl,hl			;3510
	ld de,07b96h		;3511   ; perspectiva_y
	add hl,de			;3514
	ld e,(hl)			;3515
	inc hl			;3516
	ld d,(hl)			;3517
	ld hl,00007h		;3518
	add hl,de			;351b
	push hl			;351c   ; A y: perspectiva_y[pared_izquierda_v7]+7
	ld hl,(03172h)		;351d   ; pared_izquierda_v7
	add hl,hl			;3520
	ld de,07b8ah		;3521   ; perspectiva_x
	add hl,de			;3524
	ld de,001e4h		;3525
	ld a,e			;3528
	sub (hl)			;3529
	ld c,a			;352a   ; A x: 484-perspectiva_x[pared_izquierda_v7]
	inc hl			;352b
	ld a,d			;352c
	sbc a,(hl)			;352d
	ld b,a			;352e
	ld hl,(03172h)		;352f   ; pared_izquierda_v7
	add hl,hl			;3532
	ld de,07b96h		;3533   ; perspectiva_y
	add hl,de			;3536
	ld e,(hl)			;3537
	inc hl			;3538
	ld d,(hl)			;3539
	ld hl,00007h		;353a
	add hl,de			;353d
	push hl			;353e
	ld hl,(03172h)		;353f   ; pared_izquierda_v7
	add hl,hl			;3542
	ld de,07b88h		;3543
	add hl,de			;3546
	ld de,001e4h		;3547
	ld a,e			;354a
	sub (hl)			;354b
	ld e,a			;354c   ; De x: 484-v7B88[pared_izquierda_v7]
	inc hl			;354d
	ld a,d			;354e
	sbc a,(hl)			;354f
	ld d,a			;3550
	ex de,hl			;3551
	pop de			;3552   ; De y: perspectiva_y[pared_izquierda_v7]+7
	call linea		;3553   ; linea(484-v7B88[pared_izquierda_v7], perspectiva_y[pared_izquierda_v7]+7, 484-perspectiva_x[pared_izquierda_v7], perspectiva_y[pared_izquierda_v7]+7, 7)
	pop bc			;3556   ; Fuera de la pila: A y
	pop bc			;3557   ; Fuera de la pila: Color
	ld hl,00007h		;3558
	push hl			;355b   ; Color: 7
	ld hl,(03172h)		;355c   ; pared_izquierda_v7
	add hl,hl			;355f
	ld de,07b96h		;3560   ; perspectiva_y
	add hl,de			;3563
	ld de,00098h		;3564
	ld a,e			;3567
	sub (hl)			;3568
	ld e,a			;3569
	inc hl			;356a
	ld a,d			;356b
	sbc a,(hl)			;356c
	ld d,a			;356d
	push de			;356e   ; A y: 152-perspectiva_y[pared_izquierda_v7]
	ld hl,(03172h)		;356f   ; pared_izquierda_v7
	add hl,hl			;3572
	ld de,07b8ah		;3573   ; perspectiva_x
	add hl,de			;3576
	ld de,001e4h		;3577
	ld a,e			;357a
	sub (hl)			;357b
	ld c,a			;357c   ; A x: 484-perspectiva_x[pared_izquierda_v7]
	inc hl			;357d
	ld a,d			;357e
	sbc a,(hl)			;357f
	ld b,a			;3580
	ld hl,(03172h)		;3581   ; pared_izquierda_v7
	add hl,hl			;3584
	ld de,07b96h		;3585   ; perspectiva_y
	add hl,de			;3588
	ld de,00098h		;3589
	ld a,e			;358c
	sub (hl)			;358d
	ld e,a			;358e
	inc hl			;358f
	ld a,d			;3590
	sbc a,(hl)			;3591
	ld d,a			;3592
	push de			;3593
	ld hl,(03172h)		;3594   ; pared_izquierda_v7
	add hl,hl			;3597
	ld de,07b88h		;3598
	add hl,de			;359b
	ld de,001e4h		;359c
	ld a,e			;359f
	sub (hl)			;35a0
	ld e,a			;35a1   ; De x: 484-v7B88[pared_izquierda_v7]
	inc hl			;35a2
	ld a,d			;35a3
	sbc a,(hl)			;35a4
	ld d,a			;35a5
	ex de,hl			;35a6
	pop de			;35a7   ; De y: 152-perspectiva_y[pared_izquierda_v7]
	call linea		;35a8   ; r6 = linea(484-v7B88[pared_izquierda_v7], 152-perspectiva_y[pared_izquierda_v7], 484-perspectiva_x[pared_izquierda_v7], 152-perspectiva_y[pared_izquierda_v7], 7)
	pop bc			;35ab   ; Fuera de la pila: A y
	pop bc			;35ac   ; Fuera de la pila: Color
	ret			;35ad
escalera_a:
	ld (03174h),hl		;35ae   ; pared_izquierda_v8 = HL
	ex de,hl			;35b1
	ld hl,00005h		;35b2
	call compara_con_signo		;35b5
	ret c			;35b8   ; if (5 < HL) vuelve; DE = HL
	ld bc,00007h		;35b9   ; Tercer parametro de pinta_figura: 7
	ld hl,(03174h)		;35bc   ; Segundo parametro de pinta_figura: pared_izquierda_v8
	ex de,hl			;35bf
	ld hl,0001ah		;35c0   ; Primer parametro de pinta_figura: 26
	call pinta_figura		;35c3   ; r1 = pinta_figura(26, pared_izquierda_v8, 7)
	ld bc,00007h		;35c6
	ld hl,(03174h)		;35c9   ; pared_izquierda_v8
	ex de,hl			;35cc
	ld hl,0001ch		;35cd
	jp pinta_figura		;35d0   ; vuelve con pinta_figura(28, pared_izquierda_v8, 7)
escalera_b:
	ld (03176h),hl		;35d3   ; pared_izquierda_v9 = HL
	ex de,hl			;35d6
	ld hl,00005h		;35d7
	call compara_con_signo		;35da
	ret c			;35dd   ; if (5 < HL) vuelve; DE = HL
	ld bc,00007h		;35de   ; Tercer parametro de pinta_figura: 7
	ld hl,(03176h)		;35e1   ; Segundo parametro de pinta_figura: pared_izquierda_v9
	ex de,hl			;35e4
	ld hl,0001bh		;35e5   ; Primer parametro de pinta_figura: 27
	call pinta_figura		;35e8   ; r1 = pinta_figura(27, pared_izquierda_v9, 7)
	ld bc,00007h		;35eb
	ld hl,(03176h)		;35ee   ; pared_izquierda_v9
	ex de,hl			;35f1
	ld hl,0001ch		;35f2
	jp pinta_figura		;35f5   ; vuelve con pinta_figura(28, pared_izquierda_v9, 7)
escalera_c:
	ld (03178h),hl		;35f8   ; pared_izquierda_v10 = HL
	ex de,hl			;35fb
	ld hl,00005h		;35fc
	call compara_con_signo		;35ff
	ret c			;3602   ; if (5 < HL) vuelve; DE = HL
	ld bc,00007h		;3603   ; Tercer parametro de pinta_figura: 7
	ld hl,(03178h)		;3606   ; Segundo parametro de pinta_figura: pared_izquierda_v10
	ex de,hl			;3609
	ld hl,0001bh		;360a   ; Primer parametro de pinta_figura: 27
	call pinta_figura		;360d   ; r1 = pinta_figura(27, pared_izquierda_v10, 7)
	ld bc,00007h		;3610
	ld hl,(03178h)		;3613   ; pared_izquierda_v10
	ex de,hl			;3616
	ld hl,0001dh		;3617
	jp pinta_figura		;361a   ; vuelve con pinta_figura(29, pared_izquierda_v10, 7)
escalera_d:
	ld (0317ah),hl		;361d   ; pared_izquierda_v11 = HL
	ex de,hl			;3620
	ld hl,00005h		;3621
	call compara_con_signo		;3624
	ret c			;3627   ; if (5 < HL) vuelve; DE = HL
	ld bc,00007h		;3628   ; Tercer parametro de pinta_figura: 7
	ld hl,(0317ah)		;362b   ; Segundo parametro de pinta_figura: pared_izquierda_v11
	ex de,hl			;362e
	ld hl,0001ah		;362f   ; Primer parametro de pinta_figura: 26
	call pinta_figura		;3632   ; r1 = pinta_figura(26, pared_izquierda_v11, 7)
	ld bc,00007h		;3635
	ld hl,(0317ah)		;3638   ; pared_izquierda_v11
	ex de,hl			;363b
	ld hl,0001dh		;363c
	jp pinta_figura		;363f   ; vuelve con pinta_figura(29, pared_izquierda_v11, 7)
campo_de_fuerza:
	ld (03180h),hl		;3642   ; pared_izquierda_v14 = HL
	ex de,hl			;3645
	ld hl,00005h		;3646
	call compara_con_signo		;3649
	ret c			;364c   ; if (5 < HL) vuelve
	ld hl,(03180h)		;364d   ; pared_izquierda_v14
	add hl,hl			;3650
	ld de,07b96h		;3651   ; perspectiva_y
	add hl,de			;3654
	ld de,00098h		;3655
	ld a,e			;3658
	sub (hl)			;3659
	ld c,a			;365a
	inc hl			;365b
	ld a,d			;365c
	sbc a,(hl)			;365d
	ld b,a			;365e
	ld hl,(03180h)		;365f   ; pared_izquierda_v14
	add hl,hl			;3662
	ld de,07b96h		;3663   ; perspectiva_y
	add hl,de			;3666
	ld e,(hl)			;3667
	inc hl			;3668
	ld d,(hl)			;3669
	ld hl,00007h		;366a
	add hl,de			;366d
	ld a,l			;366e
	sub c			;366f
	ld l,a			;3670
	ld a,h			;3671
	sbc a,b			;3672
	ld h,a			;3673
	ld (0317ch),hl		;3674   ; pared_izquierda_v12 = (ho(perspectiva_y[pared_izquierda_v14]+7-(152-perspectiva_y[pared_izquierda_v14])):(char)(perspectiva_y[pared_izquierda_v14]+7)-(152-perspectiva_y[pared_izquierda_v14*2]))
	ld de,00004h		;3677
	call divide		;367a
	inc h			;367d
	dec h			;367e
	jp p,campo_de_fuerza_3695		;367f   ; if (((ho(perspectiva_y[pared_izquierda_v14]+7-(152-perspectiva_y[pared_izquierda_v14])):(char)(perspectiva_y[pared_izquierda_v14]+7)-(152-perspectiva_y[pared_izquierda_v14*2]))/4) >= 0) a 0x3695
	ld hl,(0317ch)		;3682   ; pared_izquierda_v12
	ld de,00004h		;3685
	call divide		;3688
	ld a,l			;368b
	cpl			;368c
	ld l,a			;368d
	ld a,h			;368e
	cpl			;368f
	ld h,a			;3690
	inc hl			;3691
	jp campo_de_fuerza_369E		;3692   ; HL = (pared_izquierda_v12/4^-1)+1; DE = pared_izquierda_v12%4; a 0x369E
campo_de_fuerza_3695:
	ld hl,(0317ch)		;3695   ; pared_izquierda_v12
	ld de,00004h		;3698
	call divide		;369b   ; HL = pared_izquierda_v12/4; DE = pared_izquierda_v12%4
campo_de_fuerza_369E:
	ld (0317ch),hl		;369e   ; pared_izquierda_v12 = HL
	ld hl,00001h		;36a1
	ld (0317eh),hl		;36a4   ; pared_izquierda_v13 = 1
campo_de_fuerza_36A7:
	ld hl,(0317eh)		;36a7   ; pared_izquierda_v13
	ex de,hl			;36aa
	ld hl,00003h		;36ab
	call compara_con_signo		;36ae
	ret c			;36b1   ; if (3 < pared_izquierda_v13) vuelve
	ld hl,00002h		;36b2
	push hl			;36b5   ; Color: 2
	ld hl,(03180h)		;36b6   ; pared_izquierda_v14
	ld de,00002h		;36b9
	call divide		;36bc
	push hl			;36bf
	ld hl,(0317ch)		;36c0   ; pared_izquierda_v12
	ex de,hl			;36c3
	ld hl,(0317eh)		;36c4   ; pared_izquierda_v13
	call multiplica		;36c7
	ld c,l			;36ca
	ld b,h			;36cb
	ld hl,(03180h)		;36cc   ; pared_izquierda_v14
	add hl,hl			;36cf
	ld de,07b96h		;36d0   ; perspectiva_y
	add hl,de			;36d3
	ld e,(hl)			;36d4
	inc hl			;36d5
	ld d,(hl)			;36d6
	ld hl,00007h		;36d7
	add hl,de			;36da
	add hl,bc			;36db
	pop de			;36dc
	add hl,de			;36dd
	push hl			;36de   ; A y: perspectiva_y[pared_izquierda_v14]+pared_izquierda_v12*pared_izquierda_v13+pared_izquierda_v14/2+7
	ld hl,(03180h)		;36df   ; pared_izquierda_v14
	add hl,hl			;36e2
	ld de,07b8ah		;36e3   ; perspectiva_x
	add hl,de			;36e6
	ld de,001e4h		;36e7
	ld a,e			;36ea
	sub (hl)			;36eb
	ld e,a			;36ec
	inc hl			;36ed
	ld a,d			;36ee
	sbc a,(hl)			;36ef
	ld d,a			;36f0
	push de			;36f1
	ld hl,(03180h)		;36f2   ; pared_izquierda_v14
	ld de,00002h		;36f5
	call divide		;36f8
	push hl			;36fb
	ld hl,(0317ch)		;36fc   ; pared_izquierda_v12
	ex de,hl			;36ff
	ld hl,(0317eh)		;3700   ; pared_izquierda_v13
	call multiplica		;3703
	ld c,l			;3706
	ld b,h			;3707
	ld hl,(03180h)		;3708   ; pared_izquierda_v14
	add hl,hl			;370b
	ld de,07b96h		;370c   ; perspectiva_y
	add hl,de			;370f
	ld e,(hl)			;3710
	inc hl			;3711
	ld d,(hl)			;3712
	ld hl,00007h		;3713
	add hl,de			;3716
	add hl,bc			;3717
	pop de			;3718
	add hl,de			;3719
	push hl			;371a
	ld hl,(03180h)		;371b   ; pared_izquierda_v14
	add hl,hl			;371e
	ld de,07b8ah		;371f   ; perspectiva_x
	add hl,de			;3722
	ld e,(hl)			;3723
	inc hl			;3724
	ld d,(hl)			;3725
	ld hl,0001bh		;3726
	add hl,de			;3729   ; De x: perspectiva_x[pared_izquierda_v14]+27
	pop de			;372a   ; De y: perspectiva_y[pared_izquierda_v14]+pared_izquierda_v12*pared_izquierda_v13+pared_izquierda_v14/2+7
	pop bc			;372b   ; A x: 484-perspectiva_x[pared_izquierda_v14]
	call linea		;372c   ; r1 = linea(perspectiva_x[pared_izquierda_v14]+27, perspectiva_y[pared_izquierda_v14]+pared_izquierda_v12*pared_izquierda_v13+pared_izquierda_v14/2+7, 484-perspectiva_x[pared_izquierda_v14], perspectiva_y[pared_izquierda_v14]+p...
	pop bc			;372f   ; Fuera de la pila: A y
	pop bc			;3730   ; Fuera de la pila: Color
	ld hl,(0317eh)		;3731   ; pared_izquierda_v13
	inc hl			;3734
	ld (0317eh),hl		;3735   ; pared_izquierda_v13++
	jp campo_de_fuerza_36A7		;3738   ; a 0x36A7
puerta_izquierda:
	ld (03186h),hl		;373b   ; pared_izquierda_v17 = HL
	ex de,hl			;373e
	ld hl,00005h		;373f
	call compara_con_signo		;3742
	ret c			;3745   ; if (5 < HL) vuelve; DE = HL
	ld hl,(03186h)		;3746   ; Primer parametro de pared_izquierda: pared_izquierda_v17
	call pared_izquierda		;3749   ; pared_izquierda(pared_izquierda_v17, DE)
	ld hl,(03186h)		;374c   ; pared_izquierda_v17
	add hl,hl			;374f
	ld de,07b8ah		;3750   ; perspectiva_x
	add hl,de			;3753
	ld c,(hl)			;3754
	inc hl			;3755
	ld b,(hl)			;3756
	ld hl,(03186h)		;3757   ; pared_izquierda_v17
	add hl,hl			;375a
	ld de,07b88h		;375b
	add hl,de			;375e
	ld e,(hl)			;375f
	inc hl			;3760
	ld d,(hl)			;3761
	ld a,e			;3762
	sub c			;3763
	ld l,a			;3764
	ld a,d			;3765
	sbc a,b			;3766
	ld h,a			;3767
	ld (03184h),hl		;3768   ; pared_izquierda_v16 = v7B88[pared_izquierda_v17]-perspectiva_x[pared_izquierda_v17]
	ld hl,(03186h)		;376b   ; pared_izquierda_v17
	add hl,hl			;376e
	ld de,07b96h		;376f   ; perspectiva_y
	add hl,de			;3772
	ld c,(hl)			;3773
	inc hl			;3774
	ld b,(hl)			;3775
	ld hl,(03186h)		;3776   ; pared_izquierda_v17
	add hl,hl			;3779
	ld de,07b94h		;377a
	add hl,de			;377d
	ld e,(hl)			;377e
	inc hl			;377f
	ld d,(hl)			;3780
	ld a,e			;3781
	sub c			;3782
	ld l,a			;3783
	ld a,d			;3784
	sbc a,b			;3785
	ld h,a			;3786
	ld (03182h),hl		;3787   ; pared_izquierda_v15 = v7B94[pared_izquierda_v17]-perspectiva_y[pared_izquierda_v17]
	ld hl,(03184h)		;378a   ; pared_izquierda_v16
	ld de,00009h		;378d
	call divide		;3790
	inc h			;3793
	dec h			;3794
	jp p,campo_de_fuerza_37AB		;3795   ; if ((pared_izquierda_v16/9) >= 0) a 0x37AB
	ld hl,(03184h)		;3798   ; pared_izquierda_v16
	ld de,00009h		;379b
	call divide		;379e
	ld a,l			;37a1
	cpl			;37a2
	ld l,a			;37a3
	ld a,h			;37a4
	cpl			;37a5
	ld h,a			;37a6
	inc hl			;37a7
	jp campo_de_fuerza_37B4		;37a8   ; HL = (pared_izquierda_v16/9^-1)+1; a 0x37B4
campo_de_fuerza_37AB:
	ld hl,(03184h)		;37ab   ; pared_izquierda_v16
	ld de,00009h		;37ae
	call divide		;37b1   ; HL = pared_izquierda_v16/9
campo_de_fuerza_37B4:
	ld (03184h),hl		;37b4   ; pared_izquierda_v16 = HL
	ld hl,(03182h)		;37b7   ; pared_izquierda_v15
	ld de,00005h		;37ba
	call divide		;37bd
	inc h			;37c0
	dec h			;37c1
	jp p,campo_de_fuerza_37D8		;37c2   ; if ((pared_izquierda_v15/5) >= 0) a 0x37D8
	ld hl,(03182h)		;37c5   ; pared_izquierda_v15
	ld de,00005h		;37c8
	call divide		;37cb
	ld a,l			;37ce
	cpl			;37cf
	ld l,a			;37d0
	ld a,h			;37d1
	cpl			;37d2
	ld h,a			;37d3
	inc hl			;37d4
	jp campo_de_fuerza_37E1		;37d5   ; HL = (pared_izquierda_v15/5^-1)+1; a 0x37E1
campo_de_fuerza_37D8:
	ld hl,(03182h)		;37d8   ; pared_izquierda_v15
	ld de,00005h		;37db
	call divide		;37de   ; HL = pared_izquierda_v15/5
campo_de_fuerza_37E1:
	ld (03182h),hl		;37e1   ; pared_izquierda_v15 = HL
	ld hl,00007h		;37e4
	push hl			;37e7   ; Color: 7
	ld hl,(03186h)		;37e8   ; pared_izquierda_v17
	add hl,hl			;37eb
	ld de,07b96h		;37ec   ; perspectiva_y
	add hl,de			;37ef
	ld e,(hl)			;37f0
	inc hl			;37f1
	ld d,(hl)			;37f2
	ld hl,00007h		;37f3
	add hl,de			;37f6
	ex de,hl			;37f7
	ld hl,(03182h)		;37f8   ; pared_izquierda_v15
	ld a,e			;37fb
	sub l			;37fc
	ld l,a			;37fd
	ld a,d			;37fe
	sbc a,h			;37ff
	ld h,a			;3800
	push hl			;3801   ; A y: perspectiva_y[pared_izquierda_v17]+7-pared_izquierda_v15
	ld hl,(03186h)		;3802   ; pared_izquierda_v17
	add hl,hl			;3805
	ld de,07b88h		;3806
	add hl,de			;3809
	ld c,(hl)			;380a
	inc hl			;380b
	ld b,(hl)			;380c
	ld hl,(03184h)		;380d   ; pared_izquierda_v16
	ld de,0001bh		;3810
	add hl,de			;3813
	ex de,hl			;3814
	ld hl,(03184h)		;3815   ; pared_izquierda_v16
	add hl,de			;3818
	add hl,bc			;3819
	push hl			;381a
	ld bc,00098h		;381b
	ld hl,(03182h)		;381e   ; pared_izquierda_v15
	ld a,c			;3821
	sub l			;3822
	ld c,a			;3823
	ld a,b			;3824
	sbc a,h			;3825
	ld b,a			;3826
	ld hl,(03186h)		;3827   ; pared_izquierda_v17
	add hl,hl			;382a
	ld de,07b94h		;382b
	add hl,de			;382e
	ld a,c			;382f
	sub (hl)			;3830
	ld e,a			;3831
	inc hl			;3832
	ld a,b			;3833
	sbc a,(hl)			;3834
	ld d,a			;3835
	dec de			;3836
	push de			;3837
	ld hl,(03186h)		;3838   ; pared_izquierda_v17
	add hl,hl			;383b
	ld de,07b88h		;383c
	add hl,de			;383f
	ld c,(hl)			;3840
	inc hl			;3841
	ld b,(hl)			;3842
	ld hl,(03184h)		;3843   ; pared_izquierda_v16
	ld de,0001bh		;3846
	add hl,de			;3849
	ex de,hl			;384a
	ld hl,(03184h)		;384b   ; pared_izquierda_v16
	add hl,de			;384e
	add hl,bc			;384f   ; De x: pared_izquierda_v16+pared_izquierda_v16+v7B88[pared_izquierda_v17]+27
	pop de			;3850   ; De y: (ho(152-pared_izquierda_v15-v7B94[pared_izquierda_v17]):(152-pared_izquierda_v15)-v7B94[pared_izquierda_v17*2])-1
	pop bc			;3851   ; A x: pared_izquierda_v16+pared_izquierda_v16+v7B88[pared_izquierda_v17]+27
	call linea		;3852   ; linea(pared_izquierda_v16+pared_izquierda_v16+v7B88[pared_izquierda_v17]+27, (ho(152-pared_izquierda_v15-v7B94[pared_izquierda_v17]):(152-pared_izquierda_v15)-v7B94[pared_izquierda_v17*2])-1, pared_izquierda_v16+pared_izquierd...
	pop bc			;3855   ; Fuera de la pila: A y
	pop bc			;3856   ; Fuera de la pila: Color
	ld hl,(03186h)		;3857   ; pared_izquierda_v17
	add hl,hl			;385a
	ld de,07b96h		;385b   ; perspectiva_y
	add hl,de			;385e
	ld e,(hl)			;385f
	inc hl			;3860
	ld d,(hl)			;3861
	ld hl,00007h		;3862
	add hl,de			;3865
	ex de,hl			;3866
	ld hl,(03182h)		;3867   ; pared_izquierda_v15
	add hl,de			;386a
	push hl			;386b
	ld hl,(03186h)		;386c   ; pared_izquierda_v17
	add hl,hl			;386f
	ld de,07b88h		;3870
	add hl,de			;3873
	ld c,(hl)			;3874
	inc hl			;3875
	ld b,(hl)			;3876
	ld hl,(03184h)		;3877   ; pared_izquierda_v16
	add hl,hl			;387a
	ld e,l			;387b
	ld d,h			;387c
	add hl,hl			;387d
	add hl,de			;387e
	ld de,0001bh		;387f
	add hl,de			;3882
	add hl,bc			;3883   ; A x: pared_izquierda_v16*6+v7B88[pared_izquierda_v17]+27
	pop de			;3884   ; A y: pared_izquierda_v15+perspectiva_y[pared_izquierda_v17]+7
	ld bc,00007h		;3885   ; Color: 7
	call linea_desde_la_ultima		;3888   ; linea_desde_la_ultima(pared_izquierda_v16*6+v7B88[pared_izquierda_v17]+27, pared_izquierda_v15+perspectiva_y[pared_izquierda_v17]+7, 7)
	ld hl,(03186h)		;388b   ; pared_izquierda_v17
	add hl,hl			;388e
	ld de,07b96h		;388f   ; perspectiva_y
	add hl,de			;3892
	ld de,00098h		;3893
	ld a,e			;3896
	sub (hl)			;3897
	ld e,a			;3898
	inc hl			;3899
	ld a,d			;389a
	sbc a,(hl)			;389b
	ld d,a			;389c
	ld hl,(03182h)		;389d   ; pared_izquierda_v15
	add hl,de			;38a0
	ex de,hl			;38a1
	ld hl,(03182h)		;38a2   ; pared_izquierda_v15
	add hl,de			;38a5
	ex de,hl			;38a6
	ld hl,(03186h)		;38a7   ; pared_izquierda_v17
	ld a,l			;38aa
	dec a			;38ab
	or h			;38ac
	jp nz,campo_de_fuerza_38B6		;38ad   ; DE = pared_izquierda_v15+(pared_izquierda_v15+(152-perspectiva_y[pared_izquierda_v17])); if (pared_izquierda_v17 != 1) a 0x38B6
	ld hl,00001h		;38b0
	jp campo_de_fuerza_38B9		;38b3   ; HL = 1; a 0x38B9
campo_de_fuerza_38B6:
	ld hl,00000h		;38b6   ; HL = 0
campo_de_fuerza_38B9:
	add hl,hl			;38b9
	ld a,e			;38ba
	sub l			;38bb
	ld l,a			;38bc
	ld a,d			;38bd
	sbc a,h			;38be
	ld h,a			;38bf
	push hl			;38c0
	ld hl,(03186h)		;38c1   ; pared_izquierda_v17
	add hl,hl			;38c4
	ld de,07b88h		;38c5
	add hl,de			;38c8
	ld c,(hl)			;38c9
	inc hl			;38ca
	ld b,(hl)			;38cb
	ld hl,(03184h)		;38cc   ; pared_izquierda_v16
	add hl,hl			;38cf
	ld e,l			;38d0
	ld d,h			;38d1
	add hl,hl			;38d2
	add hl,de			;38d3
	ld de,0001bh		;38d4
	add hl,de			;38d7
	add hl,bc			;38d8
	pop de			;38d9
	ld bc,00007h		;38da
	jp linea_desde_la_ultima		;38dd   ; vuelve con linea_desde_la_ultima(pared_izquierda_v16*6+v7B88[pared_izquierda_v17]+27, DE-HL*2, 7)
puerta_derecha:
	ld (0318ch),hl		;38e0   ; pared_izquierda_v20 = HL
	ex de,hl			;38e3
	ld hl,00005h		;38e4
	call compara_con_signo		;38e7
	ret c			;38ea   ; if (5 < HL) vuelve; DE = HL
	ld hl,(0318ch)		;38eb   ; Primer parametro de pared_derecha: pared_izquierda_v20
	call pared_derecha		;38ee   ; pared_derecha(pared_izquierda_v20, DE)
	ld hl,(0318ch)		;38f1   ; pared_izquierda_v20
	add hl,hl			;38f4
	ld de,07b8ah		;38f5   ; perspectiva_x
	add hl,de			;38f8
	ld c,(hl)			;38f9
	inc hl			;38fa
	ld b,(hl)			;38fb
	ld hl,(0318ch)		;38fc   ; pared_izquierda_v20
	add hl,hl			;38ff
	ld de,07b88h		;3900
	add hl,de			;3903
	ld e,(hl)			;3904
	inc hl			;3905
	ld d,(hl)			;3906
	ld a,e			;3907
	sub c			;3908
	ld l,a			;3909
	ld a,d			;390a
	sbc a,b			;390b
	ld h,a			;390c
	ld (0318ah),hl		;390d   ; pared_izquierda_v19 = v7B88[pared_izquierda_v20]-perspectiva_x[pared_izquierda_v20]
	ld hl,(0318ch)		;3910   ; pared_izquierda_v20
	add hl,hl			;3913
	ld de,07b96h		;3914   ; perspectiva_y
	add hl,de			;3917
	ld c,(hl)			;3918
	inc hl			;3919
	ld b,(hl)			;391a
	ld hl,(0318ch)		;391b   ; pared_izquierda_v20
	add hl,hl			;391e
	ld de,07b94h		;391f
	add hl,de			;3922
	ld e,(hl)			;3923
	inc hl			;3924
	ld d,(hl)			;3925
	ld a,e			;3926
	sub c			;3927
	ld l,a			;3928
	ld a,d			;3929
	sbc a,b			;392a
	ld h,a			;392b
	ld (03188h),hl		;392c   ; pared_izquierda_v18 = v7B94[pared_izquierda_v20]-perspectiva_y[pared_izquierda_v20]
	ld hl,(0318ah)		;392f   ; pared_izquierda_v19
	ld de,00009h		;3932
	call divide		;3935
	inc h			;3938
	dec h			;3939
	jp p,campo_de_fuerza_3950		;393a   ; if ((pared_izquierda_v19/9) >= 0) a 0x3950
	ld hl,(0318ah)		;393d   ; pared_izquierda_v19
	ld de,00009h		;3940
	call divide		;3943
	ld a,l			;3946
	cpl			;3947
	ld l,a			;3948
	ld a,h			;3949
	cpl			;394a
	ld h,a			;394b
	inc hl			;394c
	jp campo_de_fuerza_3959		;394d   ; HL = (pared_izquierda_v19/9^-1)+1; a 0x3959
campo_de_fuerza_3950:
	ld hl,(0318ah)		;3950   ; pared_izquierda_v19
	ld de,00009h		;3953
	call divide		;3956   ; HL = pared_izquierda_v19/9
campo_de_fuerza_3959:
	ld (0318ah),hl		;3959   ; pared_izquierda_v19 = HL
	ld hl,(03188h)		;395c   ; pared_izquierda_v18
	ld de,00005h		;395f
	call divide		;3962
	inc h			;3965
	dec h			;3966
	jp p,campo_de_fuerza_397D		;3967   ; if ((pared_izquierda_v18/5) >= 0) a 0x397D
	ld hl,(03188h)		;396a   ; pared_izquierda_v18
	ld de,00005h		;396d
	call divide		;3970
	ld a,l			;3973
	cpl			;3974
	ld l,a			;3975
	ld a,h			;3976
	cpl			;3977
	ld h,a			;3978
	inc hl			;3979
	jp campo_de_fuerza_3986		;397a   ; HL = (pared_izquierda_v18/5^-1)+1; a 0x3986
campo_de_fuerza_397D:
	ld hl,(03188h)		;397d   ; pared_izquierda_v18
	ld de,00005h		;3980
	call divide		;3983   ; HL = pared_izquierda_v18/5
campo_de_fuerza_3986:
	ld (03188h),hl		;3986   ; pared_izquierda_v18 = HL
	ld hl,00007h		;3989
	push hl			;398c   ; Color: 7
	ld hl,(0318ch)		;398d   ; pared_izquierda_v20
	add hl,hl			;3990
	ld de,07b96h		;3991   ; perspectiva_y
	add hl,de			;3994
	ld e,(hl)			;3995
	inc hl			;3996
	ld d,(hl)			;3997
	ld hl,00007h		;3998
	add hl,de			;399b
	ex de,hl			;399c
	ld hl,(03188h)		;399d   ; pared_izquierda_v18
	ld a,e			;39a0
	sub l			;39a1
	ld l,a			;39a2
	ld a,d			;39a3
	sbc a,h			;39a4
	ld h,a			;39a5
	push hl			;39a6   ; A y: perspectiva_y[pared_izquierda_v20]+7-pared_izquierda_v18
	ld hl,(0318ch)		;39a7   ; pared_izquierda_v20
	add hl,hl			;39aa
	ld de,07b88h		;39ab
	add hl,de			;39ae
	ld c,(hl)			;39af
	inc hl			;39b0
	ld b,(hl)			;39b1
	ld hl,(0318ah)		;39b2   ; pared_izquierda_v19
	ex de,hl			;39b5
	ld hl,(0318ah)		;39b6   ; pared_izquierda_v19
	add hl,de			;39b9
	add hl,bc			;39ba
	ld de,001e4h		;39bb
	ld a,e			;39be
	sub l			;39bf
	ld l,a			;39c0
	ld a,d			;39c1
	sbc a,h			;39c2
	ld h,a			;39c3
	push hl			;39c4
	ld bc,00098h		;39c5
	ld hl,(03188h)		;39c8   ; pared_izquierda_v18
	ld a,c			;39cb
	sub l			;39cc
	ld c,a			;39cd
	ld a,b			;39ce
	sbc a,h			;39cf
	ld b,a			;39d0
	ld hl,(0318ch)		;39d1   ; pared_izquierda_v20
	add hl,hl			;39d4
	ld de,07b94h		;39d5
	add hl,de			;39d8
	ld a,c			;39d9
	sub (hl)			;39da
	ld e,a			;39db
	inc hl			;39dc
	ld a,b			;39dd
	sbc a,(hl)			;39de
	ld d,a			;39df
	dec de			;39e0
	push de			;39e1
	ld hl,(0318ch)		;39e2   ; pared_izquierda_v20
	add hl,hl			;39e5
	ld de,07b88h		;39e6
	add hl,de			;39e9
	ld c,(hl)			;39ea
	inc hl			;39eb
	ld b,(hl)			;39ec
	ld hl,(0318ah)		;39ed   ; pared_izquierda_v19
	ex de,hl			;39f0
	ld hl,(0318ah)		;39f1   ; pared_izquierda_v19
	add hl,de			;39f4
	add hl,bc			;39f5
	ld de,001e4h		;39f6
	ld a,e			;39f9
	sub l			;39fa
	ld l,a			;39fb   ; De x: 484-(pared_izquierda_v19*2+v7B88[pared_izquierda_v20])
	ld a,d			;39fc
	sbc a,h			;39fd
	ld h,a			;39fe
	pop de			;39ff   ; De y: (ho(152-pared_izquierda_v18-v7B94[pared_izquierda_v20]):(152-pared_izquierda_v18)-v7B94[pared_izquierda_v20*2])-1
	pop bc			;3a00   ; A x: 484-(pared_izquierda_v19*2+v7B88[pared_izquierda_v20])
	call linea		;3a01   ; linea(484-(pared_izquierda_v19*2+v7B88[pared_izquierda_v20]), (ho(152-pared_izquierda_v18-v7B94[pared_izquierda_v20]):(152-pared_izquierda_v18)-v7B94[pared_izquierda_v20*2])-1, 484-(pared_izquierda_v19*2+v7B88[pared_izquierda_...
	pop bc			;3a04   ; Fuera de la pila: A y
	pop bc			;3a05   ; Fuera de la pila: Color
	ld hl,(0318ch)		;3a06   ; pared_izquierda_v20
	add hl,hl			;3a09
	ld de,07b96h		;3a0a   ; perspectiva_y
	add hl,de			;3a0d
	ld e,(hl)			;3a0e
	inc hl			;3a0f
	ld d,(hl)			;3a10
	ld hl,00007h		;3a11
	add hl,de			;3a14
	ex de,hl			;3a15
	ld hl,(03188h)		;3a16   ; pared_izquierda_v18
	add hl,de			;3a19
	push hl			;3a1a
	ld hl,(0318ch)		;3a1b   ; pared_izquierda_v20
	add hl,hl			;3a1e
	ld de,07b88h		;3a1f
	add hl,de			;3a22
	ld c,(hl)			;3a23
	inc hl			;3a24
	ld b,(hl)			;3a25
	ld hl,(0318ah)		;3a26   ; pared_izquierda_v19
	add hl,hl			;3a29
	ld e,l			;3a2a
	ld d,h			;3a2b
	add hl,hl			;3a2c
	add hl,de			;3a2d
	add hl,bc			;3a2e
	ld de,001e4h		;3a2f
	ld a,e			;3a32
	sub l			;3a33
	ld l,a			;3a34   ; A x: 484-(pared_izquierda_v19*6+v7B88[pared_izquierda_v20])
	ld a,d			;3a35
	sbc a,h			;3a36
	ld h,a			;3a37
	pop de			;3a38   ; A y: pared_izquierda_v18+perspectiva_y[pared_izquierda_v20]+7
	ld bc,00007h		;3a39   ; Color: 7
	call linea_desde_la_ultima		;3a3c   ; linea_desde_la_ultima(484-(pared_izquierda_v19*6+v7B88[pared_izquierda_v20]), pared_izquierda_v18+perspectiva_y[pared_izquierda_v20]+7, 7)
	ld hl,(0318ch)		;3a3f   ; pared_izquierda_v20
	add hl,hl			;3a42
	ld de,07b96h		;3a43   ; perspectiva_y
	add hl,de			;3a46
	ld de,00098h		;3a47
	ld a,e			;3a4a
	sub (hl)			;3a4b
	ld e,a			;3a4c
	inc hl			;3a4d
	ld a,d			;3a4e
	sbc a,(hl)			;3a4f
	ld d,a			;3a50
	ld hl,(03188h)		;3a51   ; pared_izquierda_v18
	add hl,de			;3a54
	ex de,hl			;3a55
	ld hl,(03188h)		;3a56   ; pared_izquierda_v18
	add hl,de			;3a59
	ex de,hl			;3a5a
	ld hl,(0318ch)		;3a5b   ; pared_izquierda_v20
	ld a,l			;3a5e
	dec a			;3a5f
	or h			;3a60
	jp nz,campo_de_fuerza_3A6A		;3a61   ; DE = pared_izquierda_v18+(pared_izquierda_v18+(152-perspectiva_y[pared_izquierda_v20])); if (pared_izquierda_v20 != 1) a 0x3A6A
	ld hl,00001h		;3a64
	jp campo_de_fuerza_3A6D		;3a67   ; HL = 1; a 0x3A6D
campo_de_fuerza_3A6A:
	ld hl,00000h		;3a6a   ; HL = 0
campo_de_fuerza_3A6D:
	add hl,hl			;3a6d
	ld a,e			;3a6e
	sub l			;3a6f
	ld l,a			;3a70
	ld a,d			;3a71
	sbc a,h			;3a72
	ld h,a			;3a73
	push hl			;3a74
	ld hl,(0318ch)		;3a75   ; pared_izquierda_v20
	add hl,hl			;3a78
	ld de,07b88h		;3a79
	add hl,de			;3a7c
	ld c,(hl)			;3a7d
	inc hl			;3a7e
	ld b,(hl)			;3a7f
	ld hl,(0318ah)		;3a80   ; pared_izquierda_v19
	add hl,hl			;3a83
	ld e,l			;3a84
	ld d,h			;3a85
	add hl,hl			;3a86
	add hl,de			;3a87
	add hl,bc			;3a88
	ld de,001e4h		;3a89
	ld a,e			;3a8c
	sub l			;3a8d
	ld l,a			;3a8e
	ld a,d			;3a8f
	sbc a,h			;3a90
	ld h,a			;3a91
	pop de			;3a92
	ld bc,00007h		;3a93
	jp linea_desde_la_ultima		;3a96   ; vuelve con linea_desde_la_ultima(484-(pared_izquierda_v19*6+v7B88[pared_izquierda_v20]), DE-HL*2, 7)
puerta_de_frente:
	ld (03190h),hl		;3a99   ; pared_izquierda_v22 = HL
	ld bc,00000h		;3a9c
	ld hl,00000h		;3a9f
	ld (0318eh),hl		;3aa2   ; pared_izquierda_v21 = 0
	ld hl,(03190h)		;3aa5   ; pared_izquierda_v22
	ld a,l			;3aa8
	or h			;3aa9
	jp z,puerta_de_frente_3AB3		;3aaa   ; BC = 0; if (pared_izquierda_v22 == 0) a 0x3AB3
	ld bc,00007h		;3aad
	jp puerta_de_frente_3AB9		;3ab0   ; BC = 7; a 0x3AB9
puerta_de_frente_3AB3:
	ld hl,00008h		;3ab3
	ld (0318eh),hl		;3ab6   ; pared_izquierda_v21 = 8
puerta_de_frente_3AB9:
	ld hl,(03190h)		;3ab9   ; pared_izquierda_v22
	ld de,00005h		;3abc
	call compara_con_signo		;3abf
	ret nc			;3ac2   ; if (pared_izquierda_v22 >= 5) vuelve; DE = 5
	push bc			;3ac3   ; Tercer parametro de pared_de_frente: BC
	ld hl,(03190h)		;3ac4   ; Primer parametro de pared_de_frente: pared_izquierda_v22
	call pared_de_frente		;3ac7   ; pared_de_frente(pared_izquierda_v22, DE, BC)
	pop bc			;3aca   ; Fuera de la pila: un parametro
	push bc			;3acb   ; Color: BC
	ld hl,(03190h)		;3acc   ; pared_izquierda_v22
	add hl,hl			;3acf
	ld de,07b96h		;3ad0   ; perspectiva_y
	add hl,de			;3ad3
	ld de,00098h		;3ad4
	ld a,e			;3ad7
	sub (hl)			;3ad8
	ld e,a			;3ad9
	inc hl			;3ada
	ld a,d			;3adb
	sbc a,(hl)			;3adc
	ld d,a			;3add
	ld hl,(0318eh)		;3ade   ; pared_izquierda_v21
	ld a,e			;3ae1
	sub l			;3ae2
	ld l,a			;3ae3
	ld a,d			;3ae4
	sbc a,h			;3ae5
	ld h,a			;3ae6
	push hl			;3ae7   ; A y: (ho(152-perspectiva_y[pared_izquierda_v22]-pared_izquierda_v21):(152-perspectiva_y[pared_izquierda_v22*2])-pared_izquierda_v21)
	ld hl,(03190h)		;3ae8   ; pared_izquierda_v22
	add hl,hl			;3aeb
	ld de,07b8ch		;3aec
	add hl,de			;3aef
	ld e,(hl)			;3af0
	inc hl			;3af1
	ld d,(hl)			;3af2
	ld hl,0001bh		;3af3
	add hl,de			;3af6
	ld c,l			;3af7   ; A x: perspectiva_x+2[pared_izquierda_v22]+27
	ld b,h			;3af8
	ld hl,(03190h)		;3af9   ; pared_izquierda_v22
	add hl,hl			;3afc
	ld de,07b96h		;3afd   ; perspectiva_y
	add hl,de			;3b00
	ld de,00098h		;3b01
	ld a,e			;3b04
	sub (hl)			;3b05
	ld e,a			;3b06
	inc hl			;3b07
	ld a,d			;3b08
	sbc a,(hl)			;3b09
	ld d,a			;3b0a
	ld hl,(0318eh)		;3b0b   ; pared_izquierda_v21
	ld a,e			;3b0e
	sub l			;3b0f
	ld l,a			;3b10
	ld a,d			;3b11
	sbc a,h			;3b12
	ld h,a			;3b13
	push hl			;3b14
	ld hl,(03190h)		;3b15   ; pared_izquierda_v22
	add hl,hl			;3b18
	ld de,07b8ch		;3b19
	add hl,de			;3b1c
	ld de,001e4h		;3b1d
	ld a,e			;3b20
	sub (hl)			;3b21
	ld e,a			;3b22   ; De x: 484-perspectiva_x+2[pared_izquierda_v22]
	inc hl			;3b23
	ld a,d			;3b24
	sbc a,(hl)			;3b25
	ld d,a			;3b26
	ex de,hl			;3b27
	pop de			;3b28   ; De y: (ho(152-perspectiva_y[pared_izquierda_v22]-pared_izquierda_v21):(152-perspectiva_y[pared_izquierda_v22*2])-pared_izquierda_v21)
	call linea		;3b29   ; linea(484-perspectiva_x+2[pared_izquierda_v22], (ho(152-perspectiva_y[pared_izquierda_v22]-pared_izquierda_v21):(152-perspectiva_y[pared_izquierda_v22*2])-pared_izquierda_v21), perspectiva_x+2[pared_izquierda_v22]+27, (ho(152-...
	pop bc			;3b2c   ; Fuera de la pila: A y
	pop bc			;3b2d   ; Fuera de la pila: Color
	ld bc,00007h		;3b2e   ; Color: 7
	ld hl,(03190h)		;3b31   ; pared_izquierda_v22
	add hl,hl			;3b34
	ld de,07b98h		;3b35
	add hl,de			;3b38
	ld e,(hl)			;3b39
	inc hl			;3b3a
	ld d,(hl)			;3b3b
	ld hl,00007h		;3b3c
	add hl,de			;3b3f
	push hl			;3b40
	ld hl,(03190h)		;3b41   ; pared_izquierda_v22
	add hl,hl			;3b44
	ld de,07b8ch		;3b45
	add hl,de			;3b48
	ld e,(hl)			;3b49
	inc hl			;3b4a
	ld d,(hl)			;3b4b
	ld hl,0001bh		;3b4c
	add hl,de			;3b4f   ; A x: perspectiva_x+2[pared_izquierda_v22]+27
	pop de			;3b50   ; A y: perspectiva_y+2[pared_izquierda_v22]+7
	call linea_desde_la_ultima		;3b51   ; linea_desde_la_ultima(perspectiva_x+2[pared_izquierda_v22]+27, perspectiva_y+2[pared_izquierda_v22]+7, 7)
	ld bc,00007h		;3b54   ; Color: 7
	ld hl,(03190h)		;3b57   ; pared_izquierda_v22
	add hl,hl			;3b5a
	ld de,07b98h		;3b5b
	add hl,de			;3b5e
	ld e,(hl)			;3b5f
	inc hl			;3b60
	ld d,(hl)			;3b61
	ld hl,00007h		;3b62
	add hl,de			;3b65
	push hl			;3b66
	ld hl,(03190h)		;3b67   ; pared_izquierda_v22
	add hl,hl			;3b6a
	ld de,07b8ch		;3b6b
	add hl,de			;3b6e
	ld de,001e4h		;3b6f
	ld a,e			;3b72
	sub (hl)			;3b73
	ld e,a			;3b74   ; A x: 484-perspectiva_x+2[pared_izquierda_v22]
	inc hl			;3b75
	ld a,d			;3b76
	sbc a,(hl)			;3b77
	ld d,a			;3b78
	ex de,hl			;3b79
	pop de			;3b7a   ; A y: perspectiva_y+2[pared_izquierda_v22]+7
	call linea_desde_la_ultima		;3b7b   ; linea_desde_la_ultima(484-perspectiva_x+2[pared_izquierda_v22], perspectiva_y+2[pared_izquierda_v22]+7, 7)
	ld bc,00007h		;3b7e
	ld hl,(03190h)		;3b81   ; pared_izquierda_v22
	add hl,hl			;3b84
	ld de,07b96h		;3b85   ; perspectiva_y
	add hl,de			;3b88
	ld de,00098h		;3b89
	ld a,e			;3b8c
	sub (hl)			;3b8d
	ld e,a			;3b8e
	inc hl			;3b8f
	ld a,d			;3b90
	sbc a,(hl)			;3b91
	ld d,a			;3b92
	ld hl,(0318eh)		;3b93   ; pared_izquierda_v21
	ld a,e			;3b96
	sub l			;3b97
	ld l,a			;3b98
	ld a,d			;3b99
	sbc a,h			;3b9a
	ld h,a			;3b9b
	push hl			;3b9c
	ld hl,(03190h)		;3b9d   ; pared_izquierda_v22
	add hl,hl			;3ba0
	ld de,07b8ch		;3ba1
	add hl,de			;3ba4
	ld de,001e4h		;3ba5
	ld a,e			;3ba8
	sub (hl)			;3ba9
	ld e,a			;3baa
	inc hl			;3bab
	ld a,d			;3bac
	sbc a,(hl)			;3bad
	ld d,a			;3bae
	ex de,hl			;3baf
	pop de			;3bb0
	jp linea_desde_la_ultima		;3bb1   ; vuelve con linea_desde_la_ultima(484-perspectiva_x+2[pared_izquierda_v22], (ho(152-perspectiva_y[pared_izquierda_v22]-pared_izquierda_v21):(152-perspectiva_y[pared_izquierda_v22*2])-pared_izquierda_v21), 7)
esquina_izquierda:
	ld (03192h),hl		;3bb4   ; pared_izquierda_v23 = HL
	ex de,hl			;3bb7
	ld hl,00005h		;3bb8
	call compara_con_signo		;3bbb
	ret c			;3bbe   ; if (5 < HL) vuelve
	ld hl,00007h		;3bbf
	push hl			;3bc2   ; Color: 7
	ld hl,(03192h)		;3bc3   ; pared_izquierda_v23
	add hl,hl			;3bc6
	ld de,07b96h		;3bc7   ; perspectiva_y
	add hl,de			;3bca
	ld de,00098h		;3bcb
	ld a,e			;3bce
	sub (hl)			;3bcf
	ld e,a			;3bd0
	inc hl			;3bd1
	ld a,d			;3bd2
	sbc a,(hl)			;3bd3
	ld d,a			;3bd4
	push de			;3bd5   ; A y: 152-perspectiva_y[pared_izquierda_v23]
	ld hl,(03192h)		;3bd6   ; pared_izquierda_v23
	add hl,hl			;3bd9
	ld de,07b8ah		;3bda   ; perspectiva_x
	add hl,de			;3bdd
	ld e,(hl)			;3bde
	inc hl			;3bdf
	ld d,(hl)			;3be0
	ld hl,0001bh		;3be1
	add hl,de			;3be4
	ld c,l			;3be5   ; A x: perspectiva_x[pared_izquierda_v23]+27
	ld b,h			;3be6
	ld hl,(03192h)		;3be7   ; pared_izquierda_v23
	add hl,hl			;3bea
	ld de,07b96h		;3beb   ; perspectiva_y
	add hl,de			;3bee
	ld e,(hl)			;3bef
	inc hl			;3bf0
	ld d,(hl)			;3bf1
	ld hl,00007h		;3bf2
	add hl,de			;3bf5
	push hl			;3bf6
	ld hl,(03192h)		;3bf7   ; pared_izquierda_v23
	add hl,hl			;3bfa
	ld de,07b8ah		;3bfb   ; perspectiva_x
	add hl,de			;3bfe
	ld e,(hl)			;3bff
	inc hl			;3c00
	ld d,(hl)			;3c01
	ld hl,0001bh		;3c02
	add hl,de			;3c05   ; De x: perspectiva_x[pared_izquierda_v23]+27
	pop de			;3c06   ; De y: perspectiva_y[pared_izquierda_v23]+7
	call linea		;3c07   ; r1 = linea(perspectiva_x[pared_izquierda_v23]+27, perspectiva_y[pared_izquierda_v23]+7, perspectiva_x[pared_izquierda_v23]+27, 152-perspectiva_y[pared_izquierda_v23], 7)
	pop bc			;3c0a   ; Fuera de la pila: A y
	pop bc			;3c0b   ; Fuera de la pila: Color
	ret			;3c0c
esquina_derecha:
	ld (03194h),hl		;3c0d   ; pared_izquierda_v24 = HL
	ex de,hl			;3c10
	ld hl,00005h		;3c11
	call compara_con_signo		;3c14
	ret c			;3c17   ; if (5 < HL) vuelve
	ld hl,00007h		;3c18
	push hl			;3c1b   ; Color: 7
	ld hl,(03194h)		;3c1c   ; pared_izquierda_v24
	add hl,hl			;3c1f
	ld de,07b96h		;3c20   ; perspectiva_y
	add hl,de			;3c23
	ld de,00098h		;3c24
	ld a,e			;3c27
	sub (hl)			;3c28
	ld e,a			;3c29
	inc hl			;3c2a
	ld a,d			;3c2b
	sbc a,(hl)			;3c2c
	ld d,a			;3c2d
	push de			;3c2e   ; A y: 152-perspectiva_y[pared_izquierda_v24]
	ld hl,(03194h)		;3c2f   ; pared_izquierda_v24
	add hl,hl			;3c32
	ld de,07b8ah		;3c33   ; perspectiva_x
	add hl,de			;3c36
	ld de,001e4h		;3c37
	ld a,e			;3c3a
	sub (hl)			;3c3b
	ld c,a			;3c3c   ; A x: 484-perspectiva_x[pared_izquierda_v24]
	inc hl			;3c3d
	ld a,d			;3c3e
	sbc a,(hl)			;3c3f
	ld b,a			;3c40
	ld hl,(03194h)		;3c41   ; pared_izquierda_v24
	add hl,hl			;3c44
	ld de,07b96h		;3c45   ; perspectiva_y
	add hl,de			;3c48
	ld e,(hl)			;3c49
	inc hl			;3c4a
	ld d,(hl)			;3c4b
	ld hl,00007h		;3c4c
	add hl,de			;3c4f
	push hl			;3c50
	ld hl,(03194h)		;3c51   ; pared_izquierda_v24
	add hl,hl			;3c54
	ld de,07b8ah		;3c55   ; perspectiva_x
	add hl,de			;3c58
	ld de,001e4h		;3c59
	ld a,e			;3c5c
	sub (hl)			;3c5d
	ld e,a			;3c5e   ; De x: 484-perspectiva_x[pared_izquierda_v24]
	inc hl			;3c5f
	ld a,d			;3c60
	sbc a,(hl)			;3c61
	ld d,a			;3c62
	ex de,hl			;3c63
	pop de			;3c64   ; De y: perspectiva_y[pared_izquierda_v24]+7
	call linea		;3c65   ; r1 = linea(484-perspectiva_x[pared_izquierda_v24], perspectiva_y[pared_izquierda_v24]+7, 484-perspectiva_x[pared_izquierda_v24], 152-perspectiva_y[pared_izquierda_v24], 7)
	pop bc			;3c68   ; Fuera de la pila: A y
	pop bc			;3c69   ; Fuera de la pila: Color
	ret			;3c6a
monstruo_a_la_vista:
	push hl			;3c6b
	ex de,hl			;3c6c
	ld (03196h),hl		;3c6d   ; pared_izquierda_v25 = DE
	pop hl			;3c70
	ld de,00005h		;3c71
	call compara_con_signo		;3c74
	ret nc			;3c77   ; if (HL >= 5) vuelve
	push hl			;3c78
	ld hl,(03196h)		;3c79   ; pared_izquierda_v25
	add hl,hl			;3c7c
	ld de,07be2h		;3c7d   ; nombres_de_mazmorra
	add hl,de			;3c80
	ld e,(hl)			;3c81   ; Texto: nombres_de_mazmorra[pared_izquierda_v25]
	inc hl			;3c82
	ld d,(hl)			;3c83
	ex de,hl			;3c84
	ld de,00007h		;3c85   ; Color: 7
	call pon_texto		;3c88   ; pon_texto(nombres_de_mazmorra[pared_izquierda_v25], 7)
	ld hl,03c9ch		;3c8b   ; Mensaje: ""
	call dice		;3c8e   ; r3 = dice("")
	pop de			;3c91
	inc de			;3c92
	ld hl,(03196h)		;3c93   ; pared_izquierda_v25
	ld bc,00007h		;3c96
	jp pinta_figura		;3c99   ; vuelve con pinta_figura(pared_izquierda_v25, (char)(HL+1), 7)

; ----------------------------------------------------------------------
; DATOS vacio_3C9C: Un texto vacio: solo pasa de linea
;   0x3c9c..0x3c9d  (1 bytes)
DATA_vacio_3C9C:
	defb 000h	; 3c9c

; ======================================================================
; CODIGO 0x3c9d..0x3cae  (17 bytes)
; ======================================================================


ataud_a_la_vista:
	push hl			;3c9d
	ld hl,03caeh		;3c9e   ; Mensaje: txt_3CAE
	call dice		;3ca1   ; r1 = dice(txt_3CAE)
	pop de			;3ca4
	ld hl,00019h		;3ca5
	ld bc,00007h		;3ca8
	jp pinta_figura		;3cab   ; vuelve con pinta_figura(25, (char)HL, 7)

; ----------------------------------------------------------------------
; DATOS txt_3CAE: "フルイ ヒツギガ アル"
;   0x3cae..0x3cbc  (14 bytes)
DATA_txt_3CAE:
	defb 0cch,0d9h,0b2h,020h,0cbh,0c2h,0b7h,0deh,0b6h,0deh,020h,0b1h,0d9h,000h	; 3cae  ... ...... ...

; ======================================================================
; CODIGO 0x3cbc..0x3ccd  (17 bytes)
; ======================================================================


cofre_a_la_vista:
	push hl			;3cbc
	ld hl,03ccdh		;3cbd   ; Mensaje: txt_3CCD
	call dice		;3cc0   ; r1 = dice(txt_3CCD)
	pop de			;3cc3
	ld hl,0000bh		;3cc4
	ld bc,00007h		;3cc7
	jp pinta_figura		;3cca   ; vuelve con pinta_figura(11, (char)HL, 7)

; ----------------------------------------------------------------------
; DATOS txt_3CCD: "タカラバコガ アル"
;   0x3ccd..0x3cd9  (12 bytes)
DATA_txt_3CCD:
	defb 0c0h,0b6h,0d7h,0cah,0deh,0bah,0b6h,0deh,020h,0b1h,0d9h,000h	; 3ccd  ........ ...

; ======================================================================
; CODIGO 0x3cd9..0x3cfe  (37 bytes)
; ======================================================================


dice_monstruo:		; El 11, que se ve como un cofre, se delata aqui: es un mimico
	ld a,l			;3cd9
	sub 00bh		;3cda
	or h			;3cdc
	jp z,dice_monstruo_3CF5		;3cdd   ; if (HL == 11) a 0x3CF5
	add hl,hl			;3ce0
	ld de,07be2h		;3ce1   ; nombres_de_mazmorra
	add hl,de			;3ce4
	ld e,(hl)			;3ce5   ; Texto: nombres_de_mazmorra[HL]
	inc hl			;3ce6
	ld d,(hl)			;3ce7
	ex de,hl			;3ce8
	ld de,00007h		;3ce9   ; Color: 7
	call pon_texto		;3cec   ; r1 = pon_texto(nombres_de_mazmorra[HL], 7)
	ld hl,03cfeh		;3cef   ; ""
	jp dice		;3cf2   ; vuelve con dice("")
dice_monstruo_3CF5:
	ld de,00007h		;3cf5
	ld hl,03cffh		;3cf8   ; "ミミック"
	jp pon_texto		;3cfb   ; vuelve con pon_texto(txt_3CFF, 7)

; ----------------------------------------------------------------------
; DATOS vacio_3CFE: Un texto vacio: solo pasa de linea
;   0x3cfe..0x3cff  (1 bytes)
DATA_vacio_3CFE:
	defb 000h	; 3cfe

; ----------------------------------------------------------------------
; DATOS txt_3CFF: "ミミック"
;   0x3cff..0x3d04  (5 bytes)
DATA_txt_3CFF:
	defb 0d0h,0d0h,0afh,0b8h,000h	; 3cff

; ======================================================================
; CODIGO 0x3d04..0x3db0  (172 bytes)
; ======================================================================


delante_x:
	ld de,00000h		;3d04
	ld hl,(004dch)		;3d07   ; rumbo
	ld a,l			;3d0a
	sub 002h		;3d0b
	or h			;3d0d
	jp nz,delante_x_3D17		;3d0e   ; HL = rumbo; DE = 0; if (HL != 2) a 0x3D17
	ld de,00001h		;3d11
	jp delante_x_3D23		;3d14   ; DE = 1; a 0x3D23
delante_x_3D17:
	ld hl,(004dch)		;3d17   ; rumbo
	ld a,l			;3d1a
	dec a			;3d1b
	or h			;3d1c
	jp nz,delante_x_3D23		;3d1d   ; HL = rumbo; if (HL != 1) a 0x3D23
	ld de,0ffffh		;3d20   ; DE = -1
delante_x_3D23:
	ex de,hl			;3d23
	ret			;3d24   ; vuelve con DE
delante_y:
	ld de,00000h		;3d25
	ld hl,(004dch)		;3d28   ; rumbo
	ld a,l			;3d2b
	sub 003h		;3d2c
	or h			;3d2e
	jp nz,delante_y_3D38		;3d2f   ; HL = rumbo; DE = 0; if (HL != 3) a 0x3D38
	ld de,0ffffh		;3d32
	jp delante_y_3D45		;3d35   ; DE = -1; a 0x3D45
delante_y_3D38:
	ld hl,(004dch)		;3d38   ; rumbo
	ld a,l			;3d3b
	sub 004h		;3d3c
	or h			;3d3e
	jp nz,delante_y_3D45		;3d3f   ; HL = rumbo; if (HL != 4) a 0x3D45
	ld de,00001h		;3d42   ; DE = 1
delante_y_3D45:
	ex de,hl			;3d45
	ret			;3d46   ; vuelve con DE
pinta_rumbo:
	ld de,00013h		;3d47   ; Renglon: 19
	ld hl,0000bh		;3d4a   ; Columna: 11
	call adorno_izquierdo		;3d4d   ; adorno_izquierdo(11, 19)
	ld hl,(004dch)		;3d50   ; rumbo
	ld a,l			;3d53
	sub 003h		;3d54
	or h			;3d56
	jp z,pinta_rumbo_3D71		;3d57   ; HL = rumbo; if (HL == 3) a 0x3D71
	ld a,l			;3d5a
	sub 004h		;3d5b
	or h			;3d5d
	jp z,pinta_rumbo_3D7D		;3d5e   ; if (HL == 4) a 0x3D7D
	ld a,l			;3d61
	sub 002h		;3d62
	or h			;3d64
	jp z,pinta_rumbo_3D89		;3d65   ; if (HL == 2) a 0x3D89
	ld a,l			;3d68
	dec a			;3d69
	or h			;3d6a
	jp z,pinta_rumbo_3D95		;3d6b   ; if (HL == 1) a 0x3D95
	jp pinta_rumbo_3D9E		;3d6e   ; a 0x3D9E
pinta_rumbo_3D71:
	ld de,00007h		;3d71   ; Color: 7
	ld hl,03db0h		;3d74   ; Texto: txt_3DB0
	call pon_texto		;3d77   ; r2 = pon_texto(txt_3DB0, 7)
	jp pinta_rumbo_3D9E		;3d7a   ; a 0x3D9E
pinta_rumbo_3D7D:
	ld de,00007h		;3d7d   ; Color: 7
	ld hl,03db8h		;3d80   ; Texto: txt_3DB8
	call pon_texto		;3d83   ; r3 = pon_texto(txt_3DB8, 7)
	jp pinta_rumbo_3D9E		;3d86   ; a 0x3D9E
pinta_rumbo_3D89:
	ld de,00007h		;3d89   ; Color: 7
	ld hl,03dc0h		;3d8c   ; Texto: txt_3DC0
	call pon_texto		;3d8f   ; r4 = pon_texto(txt_3DC0, 7)
	jp pinta_rumbo_3D9E		;3d92   ; a 0x3D9E
pinta_rumbo_3D95:
	ld de,00007h		;3d95   ; Color: 7
	ld hl,03dc8h		;3d98   ; Texto: txt_3DC8
	call pon_texto		;3d9b   ; pon_texto(txt_3DC8, 7)
pinta_rumbo_3D9E:
	ld de,00013h		;3d9e   ; Renglon: 19
	ld hl,00013h		;3da1   ; Columna: 19
	call adorno_derecho		;3da4   ; r6 = adorno_derecho(19, 19)
	ld de,00018h		;3da7
	ld hl,00001h		;3daa
	jp situa		;3dad   ; vuelve con situa(1, 24)

; ----------------------------------------------------------------------
; DATOS txt_3DB0: " North "
;   0x3db0..0x3db8  (8 bytes)
DATA_txt_3DB0:
	defb 020h,04eh,06fh,072h,074h,068h,020h,000h	; 3db0   North .

; ----------------------------------------------------------------------
; DATOS txt_3DB8: " South "
;   0x3db8..0x3dc0  (8 bytes)
DATA_txt_3DB8:
	defb 020h,053h,06fh,075h,074h,068h,020h,000h	; 3db8   South .

; ----------------------------------------------------------------------
; DATOS txt_3DC0: " East  "
;   0x3dc0..0x3dc8  (8 bytes)
DATA_txt_3DC0:
	defb 020h,045h,061h,073h,074h,020h,020h,000h	; 3dc0   East  .

; ----------------------------------------------------------------------
; DATOS txt_3DC8: " West  "
;   0x3dc8..0x3dd0  (8 bytes)
DATA_txt_3DC8:
	defb 020h,057h,065h,073h,074h,020h,020h,000h	; 3dc8   West  .

; ======================================================================
; CODIGO 0x3dd0..0x4237  (1127 bytes)
; ======================================================================


pinta_monstruo:
	ld (0319ah),hl		;3dd0   ; pared_izquierda_v27 = HL
	ld l,c			;3dd3
	ld h,b			;3dd4
	ld (03198h),hl		;3dd5   ; pared_izquierda_v26 = BC
	push de			;3dd8
	ex de,hl			;3dd9
	add hl,hl			;3dda
	add hl,hl			;3ddb
	add hl,hl			;3ddc
	ld e,l			;3ddd
	ld d,h			;3dde
	add hl,hl			;3ddf
	ld c,l			;3de0
	ld b,h			;3de1
	add hl,hl			;3de2
	add hl,hl			;3de3
	add hl,de			;3de4
	add hl,bc			;3de5
	ld de,004e0h		;3de6
	add hl,de			;3de9
	ex de,hl			;3dea
	ld hl,(03198h)		;3deb   ; pared_izquierda_v26
	add hl,hl			;3dee
	add hl,hl			;3def
	add hl,hl			;3df0
	add hl,de			;3df1
	ld e,(hl)			;3df2
	inc hl			;3df3
	ld d,(hl)			;3df4
	push de			;3df5
	ld a,e			;3df6
	sub 003h		;3df7
	or d			;3df9
	jp z,pinta_monstruo_3E0A		;3dfa   ; s0 = DE; s1 = laberintob[pared_izquierda_v26*8+DE*88]; DE = laberintob[pared_izquierda_v26*8+DE*88]; if (DE == 3) a 0x3E0A
	ld a,e			;3dfd
	sub 002h		;3dfe
	or d			;3e00
	jp z,pinta_monstruo_3E0A		;3e01   ; if (DE == 2) a 0x3E0A
	ld a,e			;3e04
	dec a			;3e05
	or d			;3e06
	jp nz,pinta_monstruo_3E10		;3e07   ; if (DE != 1) a 0x3E10
pinta_monstruo_3E0A:
	ld hl,(0319ah)		;3e0a   ; Primer parametro de pared_de_frente: pared_izquierda_v27
	call pared_de_frente		;3e0d   ; pared_de_frente(pared_izquierda_v27, DE)
pinta_monstruo_3E10:
	pop de			;3e10
	push de			;3e11
	ld a,e			;3e12
	sub 006h		;3e13
	or d			;3e15
	jp nz,pinta_monstruo_3E27		;3e16   ; DE = s1; if (DE != 6) a 0x3E27
	ld bc,00007h		;3e19   ; Tercer parametro de pinta_figura: 7
	ld hl,(0319ah)		;3e1c   ; pared_izquierda_v27
	inc hl			;3e1f   ; Segundo parametro de pinta_figura: (char)(pared_izquierda_v27+1)
	ex de,hl			;3e20
	ld hl,0001bh		;3e21   ; Primer parametro de pinta_figura: 27
	call pinta_figura		;3e24   ; pinta_figura(27, (char)(pared_izquierda_v27+1), 7)
pinta_monstruo_3E27:
	pop de			;3e27
	ld a,e			;3e28
	sub 007h		;3e29
	or d			;3e2b
	jp nz,pinta_monstruo_3E3D		;3e2c   ; DE = s1; if (DE != 7) a 0x3E3D
	ld bc,00007h		;3e2f   ; Tercer parametro de pinta_figura: 7
	ld hl,(0319ah)		;3e32   ; pared_izquierda_v27
	inc hl			;3e35   ; Segundo parametro de pinta_figura: (char)(pared_izquierda_v27+1)
	ex de,hl			;3e36
	ld hl,0001ah		;3e37   ; Primer parametro de pinta_figura: 26
	call pinta_figura		;3e3a   ; pinta_figura(26, (char)(pared_izquierda_v27+1), 7)
pinta_monstruo_3E3D:
	pop hl			;3e3d
	add hl,hl			;3e3e
	add hl,hl			;3e3f
	add hl,hl			;3e40
	ld e,l			;3e41
	ld d,h			;3e42
	add hl,hl			;3e43
	ld c,l			;3e44
	ld b,h			;3e45
	add hl,hl			;3e46
	add hl,hl			;3e47
	add hl,de			;3e48
	add hl,bc			;3e49
	ld de,004e0h		;3e4a
	add hl,de			;3e4d
	ex de,hl			;3e4e
	ld hl,(03198h)		;3e4f   ; pared_izquierda_v26
	add hl,hl			;3e52
	add hl,hl			;3e53
	add hl,hl			;3e54
	add hl,de			;3e55
	inc hl			;3e56
	inc hl			;3e57
	ld e,(hl)			;3e58
	inc hl			;3e59
	ld d,(hl)			;3e5a
	ld hl,(0319ah)		;3e5b   ; pared_izquierda_v27
	jp monstruo_a_la_vista		;3e5e   ; -> monstruo_a_la_vista
pinta_casilla_del_fondo:
	ld (031a0h),hl		;3e61   ; pared_izquierda_v30 = HL
	ex de,hl			;3e64
	ld (0319eh),hl		;3e65   ; pared_izquierda_v29 = DE
	ld l,c			;3e68
	ld h,b			;3e69
	ld (0319ch),hl		;3e6a   ; pared_izquierda_v28 = BC
	ld hl,(0319eh)		;3e6d   ; pared_izquierda_v29
	add hl,hl			;3e70
	add hl,hl			;3e71
	add hl,hl			;3e72
	ld e,l			;3e73
	ld d,h			;3e74
	add hl,hl			;3e75
	ld c,l			;3e76
	ld b,h			;3e77
	add hl,hl			;3e78
	add hl,hl			;3e79
	add hl,de			;3e7a
	add hl,bc			;3e7b
	ld de,004e0h		;3e7c
	add hl,de			;3e7f
	ex de,hl			;3e80
	ld hl,(0319ch)		;3e81   ; pared_izquierda_v28
	add hl,hl			;3e84
	add hl,hl			;3e85
	add hl,hl			;3e86
	add hl,de			;3e87
	inc hl			;3e88
	inc hl			;3e89
	ld a,(hl)			;3e8a
	inc hl			;3e8b
	and (hl)			;3e8c
	inc a			;3e8d
	jp z,pinta_casilla_del_fondo_3EA3		;3e8e   ; DE = 1248+pared_izquierda_v29*88; if (laberinto+2b[pared_izquierda_v28*8+pared_izquierda_v29*88] == -1) a 0x3EA3
	ld hl,(0319ch)		;3e91   ; pared_izquierda_v28
	ld c,l			;3e94   ; Tercer parametro de pinta_monstruo: pared_izquierda_v28
	ld b,h			;3e95
	ld hl,(0319eh)		;3e96   ; Segundo parametro de pinta_monstruo: pared_izquierda_v29
	ex de,hl			;3e99
	ld hl,(031a0h)		;3e9a   ; Primer parametro de pinta_monstruo: pared_izquierda_v30
	call pinta_monstruo		;3e9d   ; r1 = pinta_monstruo(pared_izquierda_v30, pared_izquierda_v29, pared_izquierda_v28)
	jp pinta_casilla_del_fondo_3F55		;3ea0   ; a 0x3F55
pinta_casilla_del_fondo_3EA3:
	ld hl,(0319eh)		;3ea3   ; pared_izquierda_v29
	add hl,hl			;3ea6
	add hl,hl			;3ea7
	add hl,hl			;3ea8
	ld e,l			;3ea9
	ld d,h			;3eaa
	add hl,hl			;3eab
	ld c,l			;3eac
	ld b,h			;3ead
	add hl,hl			;3eae
	add hl,hl			;3eaf
	add hl,de			;3eb0
	add hl,bc			;3eb1
	ld de,004e0h		;3eb2
	add hl,de			;3eb5
	ex de,hl			;3eb6
	ld hl,(0319ch)		;3eb7   ; pared_izquierda_v28
	add hl,hl			;3eba
	add hl,hl			;3ebb
	add hl,hl			;3ebc
	add hl,de			;3ebd
	ld e,(hl)			;3ebe
	inc hl			;3ebf
	ld d,(hl)			;3ec0
	ld a,e			;3ec1
	sub 002h		;3ec2
	or d			;3ec4
	jp z,pinta_casilla_del_fondo_3EED		;3ec5   ; DE = laberintob[pared_izquierda_v28*8+pared_izquierda_v29*88]; if (DE == 2) a 0x3EED
	ld a,e			;3ec8
	dec a			;3ec9
	or d			;3eca
	jp z,pinta_casilla_del_fondo_3EED		;3ecb   ; if (DE == 1) a 0x3EED
	ld a,e			;3ece
	sub 003h		;3ecf
	or d			;3ed1
	jp z,pinta_casilla_del_fondo_3EF6		;3ed2   ; if (DE == 3) a 0x3EF6
	ld a,e			;3ed5
	sub 008h		;3ed6
	or d			;3ed8
	jp z,pinta_casilla_del_fondo_3EFF		;3ed9   ; if (DE == 8) a 0x3EFF
	ld a,e			;3edc
	sub 006h		;3edd
	or d			;3edf
	jp z,pinta_casilla_del_fondo_3F08		;3ee0   ; if (DE == 6) a 0x3F08
	ld a,e			;3ee3
	sub 007h		;3ee4
	or d			;3ee6
	jp z,pinta_casilla_del_fondo_3F30		;3ee7   ; if (DE == 7) a 0x3F30
	jp pinta_casilla_del_fondo_3F55		;3eea   ; a 0x3F55
pinta_casilla_del_fondo_3EED:
	ld hl,(031a0h)		;3eed   ; Primer parametro de pared_de_frente: pared_izquierda_v30
	call pared_de_frente		;3ef0   ; r2 = pared_de_frente(pared_izquierda_v30, DE)
	jp pinta_casilla_del_fondo_3F55		;3ef3   ; a 0x3F55
pinta_casilla_del_fondo_3EF6:
	ld hl,(031a0h)		;3ef6   ; Primer parametro de puerta_de_frente: pared_izquierda_v30
	call puerta_de_frente		;3ef9   ; r3 = puerta_de_frente(pared_izquierda_v30)
	jp pinta_casilla_del_fondo_3F55		;3efc   ; a 0x3F55
pinta_casilla_del_fondo_3EFF:
	ld hl,(031a0h)		;3eff   ; Primer parametro de campo_de_fuerza: pared_izquierda_v30
	call campo_de_fuerza		;3f02   ; r4 = campo_de_fuerza(pared_izquierda_v30, DE)
	jp pinta_casilla_del_fondo_3F55		;3f05   ; a 0x3F55
pinta_casilla_del_fondo_3F08:
	ld hl,(004dch)		;3f08   ; rumbo
	ld a,l			;3f0b
	sub 003h		;3f0c
	or h			;3f0e
	jp z,pinta_casilla_del_fondo_3F1C		;3f0f   ; if (rumbo == 3) a 0x3F1C
	ld hl,(004dch)		;3f12   ; rumbo
	ld a,l			;3f15
	sub 004h		;3f16
	or h			;3f18
	jp nz,pinta_casilla_del_fondo_3F26		;3f19   ; if (rumbo != 4) a 0x3F26
pinta_casilla_del_fondo_3F1C:
	ld hl,(031a0h)		;3f1c   ; pared_izquierda_v30
	inc hl			;3f1f   ; Primer parametro de escalera_b: pared_izquierda_v30+1
	call escalera_b		;3f20   ; r5 = escalera_b(pared_izquierda_v30+1, DE)
	jp pinta_casilla_del_fondo_3F55		;3f23   ; a 0x3F55
pinta_casilla_del_fondo_3F26:
	ld hl,(031a0h)		;3f26   ; pared_izquierda_v30
	inc hl			;3f29   ; Primer parametro de escalera_c: pared_izquierda_v30+1
	call escalera_c		;3f2a   ; r6 = escalera_c(pared_izquierda_v30+1, DE)
	jp pinta_casilla_del_fondo_3F55		;3f2d   ; a 0x3F55
pinta_casilla_del_fondo_3F30:
	ld hl,(004dch)		;3f30   ; rumbo
	ld a,l			;3f33
	sub 003h		;3f34
	or h			;3f36
	jp z,pinta_casilla_del_fondo_3F44		;3f37   ; if (rumbo == 3) a 0x3F44
	ld hl,(004dch)		;3f3a   ; rumbo
	ld a,l			;3f3d
	sub 004h		;3f3e
	or h			;3f40
	jp nz,pinta_casilla_del_fondo_3F4E		;3f41   ; if (rumbo != 4) a 0x3F4E
pinta_casilla_del_fondo_3F44:
	ld hl,(031a0h)		;3f44   ; pared_izquierda_v30
	inc hl			;3f47   ; Primer parametro de escalera_a: pared_izquierda_v30+1
	call escalera_a		;3f48   ; r7 = escalera_a(pared_izquierda_v30+1, DE)
	jp pinta_casilla_del_fondo_3F55		;3f4b   ; a 0x3F55
pinta_casilla_del_fondo_3F4E:
	ld hl,(031a0h)		;3f4e   ; pared_izquierda_v30
	inc hl			;3f51   ; Primer parametro de escalera_d: pared_izquierda_v30+1
	call escalera_d		;3f52   ; escalera_d(pared_izquierda_v30+1, DE)
pinta_casilla_del_fondo_3F55:
	ld hl,(0319eh)		;3f55   ; pared_izquierda_v29
	add hl,hl			;3f58
	add hl,hl			;3f59
	add hl,hl			;3f5a
	ld e,l			;3f5b
	ld d,h			;3f5c
	add hl,hl			;3f5d
	ld c,l			;3f5e
	ld b,h			;3f5f
	add hl,hl			;3f60
	add hl,hl			;3f61
	add hl,de			;3f62
	add hl,bc			;3f63
	ld de,004e0h		;3f64
	add hl,de			;3f67
	ex de,hl			;3f68
	ld hl,(0319ch)		;3f69   ; pared_izquierda_v28
	add hl,hl			;3f6c
	add hl,hl			;3f6d
	add hl,hl			;3f6e
	add hl,de			;3f6f
	inc hl			;3f70
	inc hl			;3f71
	inc hl			;3f72
	inc hl			;3f73
	ld a,(hl)			;3f74
	sub 005h		;3f75
	inc hl			;3f77
	or (hl)			;3f78
	jp nz,pinta_casilla_del_fondo_3F83		;3f79   ; if (v04E4b[pared_izquierda_v28*8+pared_izquierda_v29*88] != 5) a 0x3F83
	ld hl,(031a0h)		;3f7c   ; pared_izquierda_v30
	inc hl			;3f7f
	jp ataud_a_la_vista		;3f80   ; vuelve con ataud_a_la_vista(pared_izquierda_v30+1)
pinta_casilla_del_fondo_3F83:
	ld hl,(0319eh)		;3f83   ; pared_izquierda_v29
	add hl,hl			;3f86
	add hl,hl			;3f87
	add hl,hl			;3f88
	ld e,l			;3f89
	ld d,h			;3f8a
	add hl,hl			;3f8b
	ld c,l			;3f8c
	ld b,h			;3f8d
	add hl,hl			;3f8e
	add hl,hl			;3f8f
	add hl,de			;3f90
	add hl,bc			;3f91
	ld de,004e0h		;3f92
	add hl,de			;3f95
	ex de,hl			;3f96
	ld hl,(0319ch)		;3f97   ; pared_izquierda_v28
	add hl,hl			;3f9a
	add hl,hl			;3f9b
	add hl,hl			;3f9c
	add hl,de			;3f9d
	inc hl			;3f9e
	inc hl			;3f9f
	inc hl			;3fa0
	inc hl			;3fa1
	ld a,(hl)			;3fa2
	sub 004h		;3fa3
	inc hl			;3fa5
	or (hl)			;3fa6
	ret nz			;3fa7   ; if (v04E4b[pared_izquierda_v28*8+pared_izquierda_v29*88] != 4) vuelve
	ld hl,(031a0h)		;3fa8   ; pared_izquierda_v30
	inc hl			;3fab
	jp cofre_a_la_vista		;3fac   ; vuelve con cofre_a_la_vista(pared_izquierda_v30+1)
lado_derecho:
	ld a,e			;3faf
	sub 002h		;3fb0
	or d			;3fb2
	jp z,pared_derecha		;3fb3   ; if (DE == 2) vuelve con pared_derecha(HL, DE)
	ld a,e			;3fb6
	dec a			;3fb7
	or d			;3fb8
	jp z,pared_derecha		;3fb9   ; if (DE == 1) vuelve con pared_derecha(HL, DE)
	ld a,e			;3fbc
	sub 003h		;3fbd
	or d			;3fbf
	jp z,puerta_derecha		;3fc0   ; if (DE == 3) -> puerta_derecha
	jp hueco_derecho		;3fc3   ; -> hueco_derecho
lado_izquierdo:
	ld a,e			;3fc6
	sub 002h		;3fc7
	or d			;3fc9
	jp z,pared_izquierda		;3fca   ; if (DE == 2) vuelve con pared_izquierda(HL, DE)
	ld a,e			;3fcd
	dec a			;3fce
	or d			;3fcf
	jp z,pared_izquierda		;3fd0   ; if (DE == 1) vuelve con pared_izquierda(HL, DE)
	ld a,e			;3fd3
	sub 003h		;3fd4
	or d			;3fd6
	jp z,puerta_izquierda		;3fd7   ; if (DE == 3) -> puerta_izquierda
	jp hueco_izquierdo		;3fda   ; -> hueco_izquierdo
no_se_puede_pasar:
	ld (031a4h),hl		;3fdd   ; pared_izquierda_v32 = HL
	ex de,hl			;3fe0
	ld (031a2h),hl		;3fe1   ; pared_izquierda_v31 = DE
	ld hl,(031a4h)		;3fe4   ; pared_izquierda_v32
	ex de,hl			;3fe7
	ld hl,(004c8h)		;3fe8   ; px
	add hl,de			;3feb
	add hl,hl			;3fec
	add hl,hl			;3fed
	add hl,hl			;3fee
	ld e,l			;3fef
	ld d,h			;3ff0
	add hl,hl			;3ff1
	ld c,l			;3ff2
	ld b,h			;3ff3
	add hl,hl			;3ff4
	add hl,hl			;3ff5
	add hl,de			;3ff6
	add hl,bc			;3ff7
	ld de,004e0h		;3ff8
	add hl,de			;3ffb
	ld c,l			;3ffc
	ld b,h			;3ffd
	ld hl,(031a2h)		;3ffe   ; pared_izquierda_v31
	ex de,hl			;4001
	ld hl,(004cah)		;4002   ; py
	add hl,de			;4005
	add hl,hl			;4006
	add hl,hl			;4007
	add hl,hl			;4008
	add hl,bc			;4009
	ld e,(hl)			;400a
	inc hl			;400b
	ld d,(hl)			;400c
	ld a,e			;400d
	dec a			;400e
	or d			;400f
	jp z,no_se_puede_pasar_4021		;4010   ; DE = laberintob[(py+pared_izquierda_v31)*8+(px+pared_izquierda_v32)*88]; if (DE == 1) a 0x4021
	ld a,e			;4013
	sub 002h		;4014
	or d			;4016
	jp z,no_se_puede_pasar_4021		;4017   ; if (DE == 2) a 0x4021
	ld a,e			;401a
	sub 008h		;401b
	or d			;401d
	jp nz,no_se_puede_pasar_4025		;401e   ; if (DE != 8) a 0x4025
no_se_puede_pasar_4021:
	ld hl,00001h		;4021
	ret			;4024   ; vuelve con 1
no_se_puede_pasar_4025:
	ld a,e			;4025
	sub 003h		;4026
	or d			;4028
	jp nz,no_se_puede_pasar_4053		;4029   ; if (DE != 3) a 0x4053
	ld hl,(004c8h)		;402c   ; px
	add hl,hl			;402f
	add hl,hl			;4030
	add hl,hl			;4031
	ld e,l			;4032
	ld d,h			;4033
	add hl,hl			;4034
	ld c,l			;4035
	ld b,h			;4036
	add hl,hl			;4037
	add hl,hl			;4038
	add hl,de			;4039
	add hl,bc			;403a
	ld de,004e0h		;403b
	add hl,de			;403e
	ex de,hl			;403f
	ld hl,(004cah)		;4040   ; py
	add hl,hl			;4043
	add hl,hl			;4044
	add hl,hl			;4045
	add hl,de			;4046
	ld a,(hl)			;4047
	sub 003h		;4048
	inc hl			;404a
	or (hl)			;404b
	jp nz,no_se_puede_pasar_4053		;404c   ; DE = 1248+px*88; if (laberintob[py*8+px*88] != 3) a 0x4053
	ld hl,00001h		;404f
	ret			;4052   ; vuelve con 1
no_se_puede_pasar_4053:
	ld hl,(031a4h)		;4053   ; pared_izquierda_v32
	ex de,hl			;4056
	ld hl,(004c8h)		;4057   ; px
	add hl,de			;405a
	add hl,hl			;405b
	add hl,hl			;405c
	add hl,hl			;405d
	ld e,l			;405e
	ld d,h			;405f
	add hl,hl			;4060
	ld c,l			;4061
	ld b,h			;4062
	add hl,hl			;4063
	add hl,hl			;4064
	add hl,de			;4065
	add hl,bc			;4066
	ld de,004e0h		;4067
	add hl,de			;406a
	ld c,l			;406b
	ld b,h			;406c
	ld hl,(031a2h)		;406d   ; pared_izquierda_v31
	ex de,hl			;4070
	ld hl,(004cah)		;4071   ; py
	add hl,de			;4074
	add hl,hl			;4075
	add hl,hl			;4076
	add hl,hl			;4077
	add hl,bc			;4078
	inc hl			;4079
	inc hl			;407a
	ld a,(hl)			;407b
	inc hl			;407c
	and (hl)			;407d
	inc a			;407e
	jp nz,no_se_puede_pasar_4086		;407f   ; if (laberinto+2b[(py+pared_izquierda_v31)*8+(px+pared_izquierda_v32)*88] != -1) a 0x4086
	ld hl,00000h		;4082
	ret			;4085   ; vuelve con 0
no_se_puede_pasar_4086:
	ld hl,00001h		;4086
	ret			;4089   ; vuelve con 1
monstruo_que_tapa:
	ld (031a8h),hl		;408a   ; pared_izquierda_v34 = HL
	ex de,hl			;408d
	ld (031a6h),hl		;408e   ; pared_izquierda_v33 = DE
	ld hl,(031a8h)		;4091   ; pared_izquierda_v34
	add hl,hl			;4094
	add hl,hl			;4095
	add hl,hl			;4096
	ld e,l			;4097
	ld d,h			;4098
	add hl,hl			;4099
	ld c,l			;409a
	ld b,h			;409b
	add hl,hl			;409c
	add hl,hl			;409d
	add hl,de			;409e
	add hl,bc			;409f
	ld de,004e0h		;40a0
	add hl,de			;40a3
	ex de,hl			;40a4
	ld hl,(031a6h)		;40a5   ; pared_izquierda_v33
	add hl,hl			;40a8
	add hl,hl			;40a9
	add hl,hl			;40aa
	add hl,de			;40ab
	inc hl			;40ac
	inc hl			;40ad
	ld a,(hl)			;40ae
	inc hl			;40af
	and (hl)			;40b0
	inc a			;40b1
	jp z,monstruo_que_tapa_4124		;40b2   ; if (laberinto+2b[pared_izquierda_v33*8+pared_izquierda_v34*88] == -1) a 0x4124
	ld hl,(031a8h)		;40b5   ; pared_izquierda_v34
	add hl,hl			;40b8
	add hl,hl			;40b9
	add hl,hl			;40ba
	ld e,l			;40bb
	ld d,h			;40bc
	add hl,hl			;40bd
	ld c,l			;40be
	ld b,h			;40bf
	add hl,hl			;40c0
	add hl,hl			;40c1
	add hl,de			;40c2
	add hl,bc			;40c3
	ld de,004e0h		;40c4
	add hl,de			;40c7
	ex de,hl			;40c8
	ld hl,(031a6h)		;40c9   ; pared_izquierda_v33
	add hl,hl			;40cc
	add hl,hl			;40cd
	add hl,hl			;40ce
	add hl,de			;40cf
	inc hl			;40d0
	inc hl			;40d1
	ld a,(hl)			;40d2
	sub 014h		;40d3
	inc hl			;40d5
	or (hl)			;40d6
	jp z,monstruo_que_tapa_4124		;40d7   ; if (laberinto+2b[pared_izquierda_v33*8+pared_izquierda_v34*88] == 20) a 0x4124
	ld hl,(031a8h)		;40da   ; pared_izquierda_v34
	add hl,hl			;40dd
	add hl,hl			;40de
	add hl,hl			;40df
	ld e,l			;40e0
	ld d,h			;40e1
	add hl,hl			;40e2
	ld c,l			;40e3
	ld b,h			;40e4
	add hl,hl			;40e5
	add hl,hl			;40e6
	add hl,de			;40e7
	add hl,bc			;40e8
	ld de,004e0h		;40e9
	add hl,de			;40ec
	ex de,hl			;40ed
	ld hl,(031a6h)		;40ee   ; pared_izquierda_v33
	add hl,hl			;40f1
	add hl,hl			;40f2
	add hl,hl			;40f3
	add hl,de			;40f4
	inc hl			;40f5
	inc hl			;40f6
	ld a,(hl)			;40f7
	sub 00bh		;40f8
	inc hl			;40fa
	or (hl)			;40fb
	jp z,monstruo_que_tapa_4124		;40fc   ; if (laberinto+2b[pared_izquierda_v33*8+pared_izquierda_v34*88] == 11) a 0x4124
	ld hl,(031a8h)		;40ff   ; pared_izquierda_v34
	add hl,hl			;4102
	add hl,hl			;4103
	add hl,hl			;4104
	ld e,l			;4105
	ld d,h			;4106
	add hl,hl			;4107
	ld c,l			;4108
	ld b,h			;4109
	add hl,hl			;410a
	add hl,hl			;410b
	add hl,de			;410c
	add hl,bc			;410d
	ld de,004e0h		;410e
	add hl,de			;4111
	ex de,hl			;4112
	ld hl,(031a6h)		;4113   ; pared_izquierda_v33
	add hl,hl			;4116
	add hl,hl			;4117
	add hl,hl			;4118
	add hl,de			;4119
	inc hl			;411a
	inc hl			;411b
	ld a,(hl)			;411c
	sub 009h		;411d
	inc hl			;411f
	or (hl)			;4120
	jp nz,monstruo_que_tapa_4128		;4121   ; if (laberinto+2b[pared_izquierda_v33*8+pared_izquierda_v34*88] != 9) a 0x4128
monstruo_que_tapa_4124:
	ld hl,00000h		;4124
	ret			;4127   ; vuelve con 0
monstruo_que_tapa_4128:
	ld hl,00001h		;4128
	ret			;412b   ; vuelve con 1
tapa_la_vista:
	ld (031ach),hl		;412c   ; pared_izquierda_v36 = HL
	ex de,hl			;412f
	ld (031aah),hl		;4130   ; pared_izquierda_v35 = DE
	ld hl,(031ach)		;4133   ; pared_izquierda_v36
	ex de,hl			;4136
	ld hl,(004c8h)		;4137   ; px
	add hl,de			;413a
	add hl,hl			;413b
	add hl,hl			;413c
	add hl,hl			;413d
	ld e,l			;413e
	ld d,h			;413f
	add hl,hl			;4140
	ld c,l			;4141
	ld b,h			;4142
	add hl,hl			;4143
	add hl,hl			;4144
	add hl,de			;4145
	add hl,bc			;4146
	ld de,004e0h		;4147
	add hl,de			;414a
	ld c,l			;414b
	ld b,h			;414c
	ld hl,(031aah)		;414d   ; pared_izquierda_v35
	ex de,hl			;4150
	ld hl,(004cah)		;4151   ; py
	add hl,de			;4154
	add hl,hl			;4155
	add hl,hl			;4156
	add hl,hl			;4157
	add hl,bc			;4158
	ld e,(hl)			;4159
	inc hl			;415a
	ld d,(hl)			;415b
	ld a,e			;415c
	dec a			;415d
	or d			;415e
	jp z,tapa_la_vista_4170		;415f   ; DE = laberintob[(py+pared_izquierda_v35)*8+(px+pared_izquierda_v36)*88]; if (DE == 1) a 0x4170
	ld a,e			;4162
	sub 002h		;4163
	or d			;4165
	jp z,tapa_la_vista_4170		;4166   ; if (DE == 2) a 0x4170
	ld a,e			;4169
	sub 003h		;416a
	or d			;416c
	jp nz,tapa_la_vista_4174		;416d   ; if (DE != 3) a 0x4174
tapa_la_vista_4170:
	ld hl,00001h		;4170
	ret			;4173   ; vuelve con 1
tapa_la_vista_4174:
	ld hl,(031aah)		;4174   ; pared_izquierda_v35
	ex de,hl			;4177
	ld hl,(004cah)		;4178   ; py
	add hl,de			;417b
	push hl			;417c
	ld hl,(031ach)		;417d   ; pared_izquierda_v36
	ex de,hl			;4180
	ld hl,(004c8h)		;4181   ; px
	add hl,de			;4184
	pop de			;4185
	jp monstruo_que_tapa		;4186   ; vuelve con monstruo_que_tapa(px+pared_izquierda_v36, py+pared_izquierda_v35)
hasta_donde_se_ve:		; Cinco casillas como mucho
	ld (031b2h),hl		;4189   ; pared_izquierda_v39 = HL
	ex de,hl			;418c
	ld (031b0h),hl		;418d   ; pared_izquierda_v38 = DE
	ld hl,00001h		;4190
	ld (031aeh),hl		;4193   ; pared_izquierda_v37 = 1; DE = HL
hasta_donde_se_ve_4196:
	ld hl,(031b0h)		;4196   ; Segundo parametro de tapa_la_vista: pared_izquierda_v38
	ex de,hl			;4199
	ld hl,(031b2h)		;419a   ; Primer parametro de tapa_la_vista: pared_izquierda_v39
	call tapa_la_vista		;419d   ; r1 = tapa_la_vista(pared_izquierda_v39, pared_izquierda_v38)
	ld a,l			;41a0
	or h			;41a1
	jp nz,hasta_donde_se_ve_41CB		;41a2   ; if (r1 != 0) a 0x41CB
	ld hl,(031aeh)		;41a5   ; pared_izquierda_v37
	inc hl			;41a8
	ld (031aeh),hl		;41a9   ; pared_izquierda_v37++
	ld hl,(031b2h)		;41ac   ; Primer parametro de signo: pared_izquierda_v39
	call signo		;41af   ; r2 = signo(pared_izquierda_v39, DE)
	ex de,hl			;41b2
	ld hl,(031b2h)		;41b3   ; pared_izquierda_v39
	add hl,de			;41b6
	ld (031b2h),hl		;41b7   ; pared_izquierda_v39 += r2
	ld hl,(031b0h)		;41ba   ; Primer parametro de signo: pared_izquierda_v38
	call signo		;41bd   ; r3 = signo(pared_izquierda_v38, r2)
	ex de,hl			;41c0
	ld hl,(031b0h)		;41c1   ; pared_izquierda_v38
	add hl,de			;41c4
	ld (031b0h),hl		;41c5   ; pared_izquierda_v38 += r3
	jp hasta_donde_se_ve_4196		;41c8   ; DE = r3; a 0x4196
hasta_donde_se_ve_41CB:
	ld hl,(031aeh)		;41cb   ; pared_izquierda_v37
	ex de,hl			;41ce
	ld hl,00005h		;41cf
	call compara_con_signo		;41d2
	jp nc,hasta_donde_se_ve_41DE		;41d5   ; if (5 >= pared_izquierda_v37) a 0x41DE
	ld hl,00005h		;41d8
	ld (031aeh),hl		;41db   ; pared_izquierda_v37 = 5
hasta_donde_se_ve_41DE:
	ld hl,(031aeh)		;41de   ; pared_izquierda_v37
	ret			;41e1   ; vuelve con pared_izquierda_v37
es_pared:
	or a			;41e2
	jp z,es_pared_41F5		;41e3   ; if (!A) a 0x41F5
	cp 007h		;41e6
	jp z,es_pared_41F5		;41e8   ; if (A == 7) a 0x41F5
	cp 006h		;41eb
	jp z,es_pared_41F5		;41ed   ; if (A == 6) a 0x41F5
	cp 008h		;41f0
	jp nz,es_pared_41F7		;41f2   ; if (A != 8) a 0x41F7
es_pared_41F5:
	xor a			;41f5
	ret			;41f6   ; vuelve con 0
es_pared_41F7:
	ld a,001h		;41f7
	ret			;41f9   ; vuelve con 1
pinta_nivel:
	ld de,00000h		;41fa   ; Renglon: 0
	ld hl,0000ah		;41fd   ; Columna: 10
	call adorno_izquierdo		;4200   ; adorno_izquierdo(10, 0)
	ld de,00007h		;4203   ; Color: 7
	ld hl,04237h		;4206   ; Texto: txt_4237
	call pon_texto		;4209   ; pon_texto(txt_4237, 7)
	ld de,00000h		;420c   ; Renglon: 0
	ld hl,00015h		;420f   ; Columna: 21
	call adorno_derecho		;4212   ; adorno_derecho(21, 0)
	ld de,00000h		;4215   ; Renglon: 0
	ld hl,00012h		;4218   ; Columna: 18
	call situa		;421b   ; situa(18, 0)
	ld hl,00007h		;421e
	push hl			;4221   ; Color: 7
	ld c,020h		;4222   ; Relleno: 32
	ld de,00002h		;4224   ; Cifras: 2
	ld hl,(004dah)		;4227   ; Numero: nivel_mazmorra
	call pon_numero		;422a   ; r5 = pon_numero(nivel_mazmorra, 2, 32, 7)
	pop bc			;422d   ; Fuera de la pila: Color
	ld de,00018h		;422e
	ld hl,00001h		;4231
	jp situa		;4234   ; vuelve con situa(1, 24)

; ----------------------------------------------------------------------
; DATOS txt_4237: " Level    "
;   0x4237..0x4242  (11 bytes)
DATA_txt_4237:
	defb 020h,04ch,065h,076h,065h,06ch,020h,020h,020h,020h,000h	; 4237   Level    .

; ======================================================================
; CODIGO 0x4242..0x4899  (1623 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La planta de cada piso sale de la semilla del personaje, la columna y la fila de la entrada y el nivel: siempre la misma para el mismo personaje.
; ----------------------------------------------------------------------
siembra_del_piso:		; semilla + 5 * x + 3 * y + 17 * nivel: el piso sale igual cada vez que se entra
	ld hl,(004dah)		;4242   ; nivel_mazmorra
	ld e,l			;4245
	ld d,h			;4246
	add hl,hl			;4247
	add hl,hl			;4248
	add hl,hl			;4249
	add hl,hl			;424a
	add hl,de			;424b
	push hl			;424c
	ld hl,(00180h)		;424d   ; y
	ld e,l			;4250
	ld d,h			;4251
	add hl,hl			;4252
	add hl,de			;4253
	push hl			;4254
	ld hl,(0017eh)		;4255   ; x
	ld e,l			;4258
	ld d,h			;4259
	add hl,hl			;425a
	add hl,hl			;425b
	add hl,de			;425c
	pop de			;425d
	add hl,de			;425e
	pop de			;425f
	add hl,de			;4260
	ex de,hl			;4261
	ld hl,(0017ch)		;4262   ; semilla
	add hl,de			;4265
	jp siembra		;4266   ; vuelve con siembra(semilla+(x*5+y*3+nivel_mazmorra*17))

; ----------------------------------------------------------------------
; Cinco clases por cada dos pisos: (nivel - 1)/2 x 5 + 0..4, y de cada clase uno a la vez. Vida: clase + azar(1, nivel x nivel + 1) + 10.
; ----------------------------------------------------------------------
nace_monstruo:
	ld hl,00000h		;4269
	ld (031b4h),hl		;426c   ; pared_izquierda_v40 = 0
nace_monstruo_426F:
	ld de,000f2h		;426f   ; Hasta: 242
	ld hl,00000h		;4272   ; Desde: 0
	call azar		;4275   ; azar(0, 242)
	ld de,00009h		;4278
	call divide		;427b
	inc de			;427e
	ex de,hl			;427f
	ld (031bah),hl		;4280   ; pared_izquierda_v43 = r1%9+1
	ld de,000f2h		;4283   ; Hasta: 242
	ld hl,00000h		;4286   ; Desde: 0
	call azar		;4289   ; azar(0, 242)
	ld de,00009h		;428c
	call divide		;428f
	inc de			;4292
	ex de,hl			;4293
	ld (031b8h),hl		;4294   ; pared_izquierda_v42 = r2%9+1
	ld hl,(031bah)		;4297   ; pared_izquierda_v43
	add hl,hl			;429a
	add hl,hl			;429b
	add hl,hl			;429c
	ld e,l			;429d
	ld d,h			;429e
	add hl,hl			;429f
	ld c,l			;42a0
	ld b,h			;42a1
	add hl,hl			;42a2
	add hl,hl			;42a3
	add hl,de			;42a4
	add hl,bc			;42a5
	ld de,004e0h		;42a6
	add hl,de			;42a9
	ex de,hl			;42aa
	ld hl,(031b8h)		;42ab   ; pared_izquierda_v42
	add hl,hl			;42ae
	add hl,hl			;42af
	add hl,hl			;42b0
	add hl,de			;42b1
	inc hl			;42b2
	inc hl			;42b3
	ld a,(hl)			;42b4
	inc hl			;42b5
	and (hl)			;42b6
	inc a			;42b7
	jp nz,nace_monstruo_4350		;42b8   ; DE = 1248+pared_izquierda_v43*88; if (laberinto+2b[pared_izquierda_v42*8+pared_izquierda_v43*88] != -1) a 0x4350
	ld hl,(031bah)		;42bb   ; pared_izquierda_v43
	add hl,hl			;42be
	add hl,hl			;42bf
	add hl,hl			;42c0
	ld e,l			;42c1
	ld d,h			;42c2
	add hl,hl			;42c3
	ld c,l			;42c4
	ld b,h			;42c5
	add hl,hl			;42c6
	add hl,hl			;42c7
	add hl,de			;42c8
	add hl,bc			;42c9
	ld de,004e0h		;42ca
	add hl,de			;42cd
	ex de,hl			;42ce
	ld hl,(031b8h)		;42cf   ; pared_izquierda_v42
	add hl,hl			;42d2
	add hl,hl			;42d3
	add hl,hl			;42d4
	add hl,de			;42d5
	ld a,(hl)			;42d6
	dec a			;42d7
	inc hl			;42d8
	or (hl)			;42d9
	jp z,nace_monstruo_4350		;42da   ; DE = 1248+pared_izquierda_v43*88; if (laberintob[pared_izquierda_v42*8+pared_izquierda_v43*88] == 1) a 0x4350
	ld hl,(031bah)		;42dd   ; pared_izquierda_v43
	add hl,hl			;42e0
	add hl,hl			;42e1
	add hl,hl			;42e2
	ld e,l			;42e3
	ld d,h			;42e4
	add hl,hl			;42e5
	ld c,l			;42e6
	ld b,h			;42e7
	add hl,hl			;42e8
	add hl,hl			;42e9
	add hl,de			;42ea
	add hl,bc			;42eb
	ld de,004e0h		;42ec
	add hl,de			;42ef
	ex de,hl			;42f0
	ld hl,(031b8h)		;42f1   ; pared_izquierda_v42
	add hl,hl			;42f4
	add hl,hl			;42f5
	add hl,hl			;42f6
	add hl,de			;42f7
	ld a,(hl)			;42f8
	sub 002h		;42f9
	inc hl			;42fb
	or (hl)			;42fc
	jp z,nace_monstruo_4350		;42fd   ; DE = 1248+pared_izquierda_v43*88; if (laberintob[pared_izquierda_v42*8+pared_izquierda_v43*88] == 2) a 0x4350
	ld hl,(031bah)		;4300   ; pared_izquierda_v43
	add hl,hl			;4303
	add hl,hl			;4304
	add hl,hl			;4305
	ld e,l			;4306
	ld d,h			;4307
	add hl,hl			;4308
	ld c,l			;4309
	ld b,h			;430a
	add hl,hl			;430b
	add hl,hl			;430c
	add hl,de			;430d
	add hl,bc			;430e
	ld de,004e0h		;430f
	add hl,de			;4312
	ex de,hl			;4313
	ld hl,(031b8h)		;4314   ; pared_izquierda_v42
	add hl,hl			;4317
	add hl,hl			;4318
	add hl,hl			;4319
	add hl,de			;431a
	ld a,(hl)			;431b
	sub 008h		;431c
	inc hl			;431e
	or (hl)			;431f
	jp z,nace_monstruo_4350		;4320   ; DE = 1248+pared_izquierda_v43*88; if (laberintob[pared_izquierda_v42*8+pared_izquierda_v43*88] == 8) a 0x4350
	ld hl,(031bah)		;4323   ; pared_izquierda_v43
	add hl,hl			;4326
	add hl,hl			;4327
	add hl,hl			;4328
	ld e,l			;4329
	ld d,h			;432a
	add hl,hl			;432b
	ld c,l			;432c
	ld b,h			;432d
	add hl,hl			;432e
	add hl,hl			;432f
	add hl,de			;4330
	add hl,bc			;4331
	ld de,004e0h		;4332
	add hl,de			;4335
	ex de,hl			;4336
	ld hl,(031b8h)		;4337   ; pared_izquierda_v42
	add hl,hl			;433a
	add hl,hl			;433b
	add hl,hl			;433c
	add hl,de			;433d
	inc hl			;433e
	inc hl			;433f
	inc hl			;4340
	inc hl			;4341
	ld a,(hl)			;4342
	sub 004h		;4343
	inc hl			;4345
	or (hl)			;4346
	jp z,nace_monstruo_4350		;4347   ; DE = 1248+pared_izquierda_v43*88; if (v04E4b[pared_izquierda_v42*8+pared_izquierda_v43*88] == 4) a 0x4350
	ld hl,00001h		;434a
	jp nace_monstruo_4353		;434d   ; HL = 1; a 0x4353
nace_monstruo_4350:
	ld hl,00000h		;4350   ; HL = 0
nace_monstruo_4353:
	ld a,l			;4353
	or h			;4354
	jp nz,nace_monstruo_4369		;4355   ; if (HL != 0) a 0x4369
	ld hl,(031b4h)		;4358   ; pared_izquierda_v40
	inc hl			;435b
	ld (031b4h),hl		;435c   ; pared_izquierda_v40++
	ex de,hl			;435f
	ld hl,001f4h		;4360
	call compara_con_signo		;4363
	jp nc,nace_monstruo_426F		;4366   ; if (500 >= pared_izquierda_v40+1) a 0x426F
nace_monstruo_4369:
	ld hl,(031b4h)		;4369   ; pared_izquierda_v40
	ld de,001f4h		;436c
	call compara_con_signo		;436f
	ret nc			;4372   ; if (pared_izquierda_v40 >= 500) vuelve; DE = 500
	ld hl,(004c8h)		;4373   ; px
	ex de,hl			;4376
	ld hl,(031bah)		;4377   ; pared_izquierda_v43
	call compara_con_signo		;437a
	jp nz,nace_monstruo_438B		;437d   ; DE = px; if (pared_izquierda_v43 != DE) a 0x438B
	ld hl,(004cah)		;4380   ; py
	ex de,hl			;4383
	ld hl,(031b8h)		;4384   ; pared_izquierda_v42
	call compara_con_signo		;4387
	ret z			;438a   ; if (pared_izquierda_v42 == py) vuelve
nace_monstruo_438B:
	ld de,00031h		;438b   ; Hasta: 49
	ld hl,00000h		;438e   ; Desde: 0
	call azar		;4391   ; r3 = azar(0, 49)
	ld de,0000ah		;4394
	call divide		;4397
	ld (031b4h),hl		;439a   ; pared_izquierda_v40 = r3/10
	ld de,008a8h		;439d   ; ya_nacidos
	add hl,de			;43a0
	ld a,(hl)			;43a1
	or a			;43a2
	jp nz,nace_monstruo_438B		;43a3   ; if (ya_nacidos[r3/10]) a 0x438B
	ld hl,(031b4h)		;43a6   ; pared_izquierda_v40
	ld de,008a8h		;43a9   ; ya_nacidos
	add hl,de			;43ac
	ld (hl),001h		;43ad   ; ya_nacidos[pared_izquierda_v40] = 1
	ld hl,(004dah)		;43af   ; nivel_mazmorra
	dec hl			;43b2
	ld de,00002h		;43b3
	call divide		;43b6
	ld e,l			;43b9
	ld d,h			;43ba
	add hl,hl			;43bb
	add hl,hl			;43bc
	add hl,de			;43bd
	ex de,hl			;43be
	ld hl,(031b4h)		;43bf   ; pared_izquierda_v40
	add hl,de			;43c2
	ld (031b6h),hl		;43c3   ; pared_izquierda_v41 = pared_izquierda_v40+(nivel_mazmorra-1)/2*5
	push hl			;43c6
	ld hl,(031bah)		;43c7   ; pared_izquierda_v43
	add hl,hl			;43ca
	add hl,hl			;43cb
	add hl,hl			;43cc
	ld e,l			;43cd
	ld d,h			;43ce
	add hl,hl			;43cf
	ld c,l			;43d0
	ld b,h			;43d1
	add hl,hl			;43d2
	add hl,hl			;43d3
	add hl,de			;43d4
	add hl,bc			;43d5
	ld de,004e0h		;43d6
	add hl,de			;43d9
	ex de,hl			;43da
	ld hl,(031b8h)		;43db   ; pared_izquierda_v42
	add hl,hl			;43de
	add hl,hl			;43df
	add hl,hl			;43e0
	add hl,de			;43e1
	inc hl			;43e2
	inc hl			;43e3
	pop de			;43e4
	ld (hl),e			;43e5
	inc hl			;43e6
	ld (hl),d			;43e7   ; laberinto+2b[pared_izquierda_v42*8+pared_izquierda_v43*88] = pared_izquierda_v40+(nivel_mazmorra-1)/2*5
	ld hl,(004dah)		;43e8   ; nivel_mazmorra
	ex de,hl			;43eb
	ld hl,(004dah)		;43ec   ; nivel_mazmorra
	call multiplica		;43ef
	inc hl			;43f2   ; Hasta: nivel_mazmorra*nivel_mazmorra+1
	ex de,hl			;43f3
	ld hl,00001h		;43f4   ; Desde: 1
	call azar		;43f7   ; r4 = azar(1, nivel_mazmorra*nivel_mazmorra+1)
	ld de,0000ah		;43fa
	add hl,de			;43fd
	ex de,hl			;43fe
	ld hl,(031b6h)		;43ff   ; pared_izquierda_v41
	add hl,de			;4402
	push hl			;4403
	ld hl,(031bah)		;4404   ; pared_izquierda_v43
	add hl,hl			;4407
	add hl,hl			;4408
	add hl,hl			;4409
	ld e,l			;440a
	ld d,h			;440b
	add hl,hl			;440c
	ld c,l			;440d
	ld b,h			;440e
	add hl,hl			;440f
	add hl,hl			;4410
	add hl,de			;4411
	add hl,bc			;4412
	ld de,004e0h		;4413
	add hl,de			;4416
	ex de,hl			;4417
	ld hl,(031b8h)		;4418   ; pared_izquierda_v42
	add hl,hl			;441b
	add hl,hl			;441c
	add hl,hl			;441d
	add hl,de			;441e
	ld de,00006h		;441f
	add hl,de			;4422
	pop de			;4423
	ld (hl),e			;4424
	inc hl			;4425
	ld (hl),d			;4426   ; v04E6b[pared_izquierda_v42*8+pared_izquierda_v43*88] = pared_izquierda_v41+r4+10
	ret			;4427

; ----------------------------------------------------------------------
; 11 x 11 casillas. Los pilares y el borde son paredes; entre ellos, cada hueco es pared, puerta secreta, puerta o pasillo.
; Despues, 2 x nivel + 1 remiendos: pared, o campo de fuerza 95 de cada 255. Los cofres y los ataudes salen con el reloj: esos si cambian.
; ----------------------------------------------------------------------
hace_el_piso:
	call pinta_nivel		;4428   ; pinta_nivel()
	call siembra_del_piso		;442b   ; siembra_del_piso()
	ld bc,00000h		;442e   ; BC = 0
hace_el_piso_4431:
	ld hl,0000ah		;4431
	call compara_bc_con_signo		;4434
	jp c,hace_el_piso_44ED		;4437   ; if (10 < BC) a 0x44ED
	ld hl,00000h		;443a
	ld (031c0h),hl		;443d   ; pared_izquierda_v46 = 0
hace_el_piso_4440:
	ld hl,(031c0h)		;4440   ; pared_izquierda_v46
	ex de,hl			;4443
	ld hl,0000ah		;4444
	call compara_con_signo		;4447
	jp c,hace_el_piso_44E9		;444a   ; DE = pared_izquierda_v46; if (10 < DE) a 0x44E9
	push bc			;444d
	ld l,c			;444e
	ld h,b			;444f
	add hl,hl			;4450
	add hl,hl			;4451
	add hl,hl			;4452
	ld e,l			;4453
	ld d,h			;4454
	add hl,hl			;4455
	ld c,l			;4456
	ld b,h			;4457
	add hl,hl			;4458
	add hl,hl			;4459
	add hl,de			;445a
	add hl,bc			;445b
	ld de,004e0h		;445c
	add hl,de			;445f
	ex de,hl			;4460
	ld hl,(031c0h)		;4461   ; pared_izquierda_v46
	add hl,hl			;4464
	add hl,hl			;4465
	add hl,hl			;4466
	add hl,de			;4467
	ld de,00000h		;4468
	ld (hl),e			;446b
	inc hl			;446c
	ld (hl),d			;446d   ; laberintob[pared_izquierda_v46*8+BC*88] = 0
	pop bc			;446e
	push bc			;446f
	ld l,c			;4470
	ld h,b			;4471
	add hl,hl			;4472
	add hl,hl			;4473
	add hl,hl			;4474
	ld e,l			;4475
	ld d,h			;4476
	add hl,hl			;4477
	ld c,l			;4478
	ld b,h			;4479
	add hl,hl			;447a
	add hl,hl			;447b
	add hl,de			;447c
	add hl,bc			;447d
	ld de,004e0h		;447e
	add hl,de			;4481
	ex de,hl			;4482
	ld hl,(031c0h)		;4483   ; pared_izquierda_v46
	add hl,hl			;4486
	add hl,hl			;4487
	add hl,hl			;4488
	add hl,de			;4489
	inc hl			;448a
	inc hl			;448b
	inc hl			;448c
	inc hl			;448d
	ld de,00000h		;448e
	ld (hl),e			;4491
	inc hl			;4492
	ld (hl),d			;4493   ; v04E4b[pared_izquierda_v46*8+BC*88] = 0
	pop bc			;4494
	push bc			;4495
	ld l,c			;4496
	ld h,b			;4497
	add hl,hl			;4498
	add hl,hl			;4499
	add hl,hl			;449a
	ld e,l			;449b
	ld d,h			;449c
	add hl,hl			;449d
	ld c,l			;449e
	ld b,h			;449f
	add hl,hl			;44a0
	add hl,hl			;44a1
	add hl,de			;44a2
	add hl,bc			;44a3
	ld de,004e0h		;44a4
	add hl,de			;44a7
	ex de,hl			;44a8
	ld hl,(031c0h)		;44a9   ; pared_izquierda_v46
	add hl,hl			;44ac
	add hl,hl			;44ad
	add hl,hl			;44ae
	add hl,de			;44af
	inc hl			;44b0
	inc hl			;44b1
	ld de,0ffffh		;44b2
	ld (hl),e			;44b5
	inc hl			;44b6
	ld (hl),d			;44b7   ; laberinto+2b[pared_izquierda_v46*8+BC*88] = -1
	pop bc			;44b8
	push bc			;44b9
	ld l,c			;44ba
	ld h,b			;44bb
	add hl,hl			;44bc
	add hl,hl			;44bd
	add hl,hl			;44be
	ld e,l			;44bf
	ld d,h			;44c0
	add hl,hl			;44c1
	ld c,l			;44c2
	ld b,h			;44c3
	add hl,hl			;44c4
	add hl,hl			;44c5
	add hl,de			;44c6
	add hl,bc			;44c7
	ld de,004e0h		;44c8
	add hl,de			;44cb
	ex de,hl			;44cc
	ld hl,(031c0h)		;44cd   ; pared_izquierda_v46
	add hl,hl			;44d0
	add hl,hl			;44d1
	add hl,hl			;44d2
	add hl,de			;44d3
	ld de,00006h		;44d4
	add hl,de			;44d7
	ld de,00000h		;44d8
	ld (hl),e			;44db
	inc hl			;44dc
	ld (hl),d			;44dd   ; v04E6b[pared_izquierda_v46*8+BC*88] = 0
	ld hl,(031c0h)		;44de   ; pared_izquierda_v46
	inc hl			;44e1
	ld (031c0h),hl		;44e2   ; pared_izquierda_v46++
	pop bc			;44e5
	jp hace_el_piso_4440		;44e6   ; DE = 0; a 0x4440
hace_el_piso_44E9:
	inc bc			;44e9
	jp hace_el_piso_4431		;44ea   ; BC = BC+1; a 0x4431
hace_el_piso_44ED:
	ld bc,00000h		;44ed   ; BC = 0
hace_el_piso_44F0:
	ld hl,0000ah		;44f0
	call compara_bc_con_signo		;44f3
	jp c,hace_el_piso_4553		;44f6   ; if (10 < BC) a 0x4553
	push bc			;44f9
	ld l,c			;44fa
	ld h,b			;44fb
	add hl,hl			;44fc
	add hl,hl			;44fd
	add hl,hl			;44fe
	ld e,l			;44ff
	ld d,h			;4500
	add hl,hl			;4501
	ld c,l			;4502
	ld b,h			;4503
	add hl,hl			;4504
	add hl,hl			;4505
	add hl,de			;4506
	add hl,bc			;4507
	ld de,004e0h		;4508
	add hl,de			;450b
	ld de,00001h		;450c
	ld (hl),e			;450f
	inc hl			;4510
	ld (hl),d			;4511   ; laberinto[BC*44] = 1
	pop bc			;4512
	push bc			;4513
	ld l,c			;4514
	ld h,b			;4515
	add hl,hl			;4516
	add hl,hl			;4517
	add hl,hl			;4518
	ld de,004e0h		;4519
	add hl,de			;451c
	ld de,00001h		;451d
	ld (hl),e			;4520
	inc hl			;4521
	ld (hl),d			;4522   ; laberinto[BC*4] = 1
	ld l,c			;4523
	ld h,b			;4524
	add hl,hl			;4525
	add hl,hl			;4526
	add hl,hl			;4527
	ld de,00850h		;4528   ; pide_disco_del_juego_v23
	add hl,de			;452b
	ld de,00001h		;452c
	ld (hl),e			;452f
	inc hl			;4530
	ld (hl),d			;4531   ; pide_disco_del_juego_v23[BC*4] = 1
	ld l,c			;4532
	ld h,b			;4533
	add hl,hl			;4534
	add hl,hl			;4535
	add hl,hl			;4536
	ld e,l			;4537
	ld d,h			;4538
	add hl,hl			;4539
	ld c,l			;453a
	ld b,h			;453b
	add hl,hl			;453c
	add hl,hl			;453d
	add hl,de			;453e
	add hl,bc			;453f
	ld de,004e0h		;4540
	add hl,de			;4543
	ld de,00050h		;4544
	add hl,de			;4547
	ld de,00001h		;4548
	ld (hl),e			;454b
	inc hl			;454c
	ld (hl),d			;454d   ; v0530[BC*44] = 1
	pop bc			;454e
	inc bc			;454f
	jp hace_el_piso_44F0		;4550   ; BC = BC+1; a 0x44F0
hace_el_piso_4553:
	ld de,00002h		;4553   ; DE = 2
hace_el_piso_4556:
	ld hl,00008h		;4556
	call compara_con_signo		;4559
	jp c,hace_el_piso_45D8		;455c   ; HL = 8; if (8 < DE) a 0x45D8
	push de			;455f
	ex de,hl			;4560
	add hl,hl			;4561
	add hl,hl			;4562
	add hl,hl			;4563
	ld e,l			;4564
	ld d,h			;4565
	add hl,hl			;4566
	ld c,l			;4567
	ld b,h			;4568
	add hl,hl			;4569
	add hl,hl			;456a
	add hl,de			;456b
	add hl,bc			;456c
	ld de,004e0h		;456d
	add hl,de			;4570
	ld de,00010h		;4571
	add hl,de			;4574
	ld de,00001h		;4575
	ld (hl),e			;4578
	inc hl			;4579
	ld (hl),d			;457a   ; pide_disco_del_juego_v13+2[DE*44] = 1
	pop de			;457b
	push de			;457c
	ex de,hl			;457d
	add hl,hl			;457e
	add hl,hl			;457f
	add hl,hl			;4580
	ld e,l			;4581
	ld d,h			;4582
	add hl,hl			;4583
	ld c,l			;4584
	ld b,h			;4585
	add hl,hl			;4586
	add hl,hl			;4587
	add hl,de			;4588
	add hl,bc			;4589
	ld de,004e0h		;458a
	add hl,de			;458d
	ld de,00020h		;458e
	add hl,de			;4591
	ld de,00001h		;4592
	ld (hl),e			;4595
	inc hl			;4596
	ld (hl),d			;4597   ; v0500[DE*44] = 1
	pop de			;4598
	push de			;4599
	ex de,hl			;459a
	add hl,hl			;459b
	add hl,hl			;459c
	add hl,hl			;459d
	ld e,l			;459e
	ld d,h			;459f
	add hl,hl			;45a0
	ld c,l			;45a1
	ld b,h			;45a2
	add hl,hl			;45a3
	add hl,hl			;45a4
	add hl,de			;45a5
	add hl,bc			;45a6
	ld de,004e0h		;45a7
	add hl,de			;45aa
	ld de,00030h		;45ab
	add hl,de			;45ae
	ld de,00001h		;45af
	ld (hl),e			;45b2
	inc hl			;45b3
	ld (hl),d			;45b4   ; v0510[DE*44] = 1
	pop de			;45b5
	push de			;45b6
	ex de,hl			;45b7
	add hl,hl			;45b8
	add hl,hl			;45b9
	add hl,hl			;45ba
	ld e,l			;45bb
	ld d,h			;45bc
	add hl,hl			;45bd
	ld c,l			;45be
	ld b,h			;45bf
	add hl,hl			;45c0
	add hl,hl			;45c1
	add hl,de			;45c2
	add hl,bc			;45c3
	ld de,004e0h		;45c4
	add hl,de			;45c7
	ld de,00040h		;45c8
	add hl,de			;45cb
	ld de,00001h		;45cc
	ld (hl),e			;45cf
	inc hl			;45d0
	ld (hl),d			;45d1   ; v0520[DE*44] = 1
	pop de			;45d2
	inc de			;45d3
	inc de			;45d4
	jp hace_el_piso_4556		;45d5   ; DE = DE+2; a 0x4556
hace_el_piso_45D8:
	ld bc,00002h		;45d8   ; BC = 2
hace_el_piso_45DB:
	ld hl,00008h		;45db
	call compara_bc_con_signo		;45de
	jp c,hace_el_piso_4647		;45e1   ; if (8 < BC) a 0x4647
	ld hl,00001h		;45e4
	ld (031c0h),hl		;45e7   ; pared_izquierda_v46 = 1
hace_el_piso_45EA:
	ld hl,(031c0h)		;45ea   ; pared_izquierda_v46
	ex de,hl			;45ed
	ld hl,00009h		;45ee
	call compara_con_signo		;45f1
	jp c,hace_el_piso_4642		;45f4   ; DE = pared_izquierda_v46; if (9 < DE) a 0x4642
	push bc			;45f7
	ld de,00005h		;45f8   ; Hasta: 5
	ld hl,00001h		;45fb   ; Desde: 1
	call azar		;45fe   ; r3 = azar(1, 5)
	dec hl			;4601
	ld (031beh),hl		;4602   ; pared_izquierda_v45 = r3-1
	ld a,l			;4605
	sub 004h		;4606
	or h			;4608
	jp nz,hace_el_piso_4612		;4609   ; s0 = BC; if (r3-1 != 4) a 0x4612
	ld hl,00002h		;460c
	ld (031beh),hl		;460f   ; pared_izquierda_v45 = 2
hace_el_piso_4612:
	pop bc			;4612
	push bc			;4613
	ld hl,(031beh)		;4614   ; pared_izquierda_v45
	push hl			;4617
	ld l,c			;4618
	ld h,b			;4619
	add hl,hl			;461a
	add hl,hl			;461b
	add hl,hl			;461c
	ld e,l			;461d
	ld d,h			;461e
	add hl,hl			;461f
	ld c,l			;4620
	ld b,h			;4621
	add hl,hl			;4622
	add hl,hl			;4623
	add hl,de			;4624
	add hl,bc			;4625
	ld de,004e0h		;4626
	add hl,de			;4629
	ex de,hl			;462a
	ld hl,(031c0h)		;462b   ; pared_izquierda_v46
	add hl,hl			;462e
	add hl,hl			;462f
	add hl,hl			;4630
	add hl,de			;4631
	pop de			;4632
	ld (hl),e			;4633
	inc hl			;4634
	ld (hl),d			;4635   ; laberintob[pared_izquierda_v46*8+s0*88] = pared_izquierda_v45
	ld hl,(031c0h)		;4636   ; pared_izquierda_v46
	inc hl			;4639
	inc hl			;463a
	ld (031c0h),hl		;463b   ; pared_izquierda_v46 += 2
	pop bc			;463e
	jp hace_el_piso_45EA		;463f   ; DE = pared_izquierda_v45; BC = s0; a 0x45EA
hace_el_piso_4642:
	inc bc			;4642
	inc bc			;4643
	jp hace_el_piso_45DB		;4644   ; BC = BC+2; a 0x45DB
hace_el_piso_4647:
	ld hl,(004dah)		;4647   ; nivel_mazmorra
	add hl,hl			;464a
	ld de,00000h		;464b   ; HL = nivel_mazmorra*2; DE = 0
hace_el_piso_464E:
	call compara_con_signo		;464e
	jp c,hace_el_piso_4703		;4651   ; if (HL < DE) a 0x4703
	push hl			;4654
	push de			;4655
	ld de,000ffh		;4656   ; Hasta: 255
	ld hl,00001h		;4659   ; Desde: 1
	call azar		;465c   ; r4 = azar(1, 255)
	ex de,hl			;465f
	ld hl,000a0h		;4660
	call compara_con_signo		;4663
	jp nc,hace_el_piso_4672		;4666   ; s0 = HL; s1 = DE; if (160 >= r4) a 0x4672
	ld hl,00008h		;4669
	ld (031bch),hl		;466c   ; pared_izquierda_v44 = 8
	jp hace_el_piso_4678		;466f   ; a 0x4678
hace_el_piso_4672:
	ld hl,00001h		;4672
	ld (031bch),hl		;4675   ; pared_izquierda_v44 = 1
hace_el_piso_4678:
	ld de,00010h		;4678   ; Hasta: 16
	ld hl,00001h		;467b   ; Desde: 1
	call azar		;467e   ; azar(1, 16)
	dec hl			;4681
	ld (031c2h),hl		;4682   ; pared_izquierda_v47 = r5-1
	ld hl,(004dah)		;4685   ; nivel_mazmorra
	ld a,l			;4688
	and 001h		;4689
	jp z,hace_el_piso_46C7		;468b   ; if (!(nivel_mazmorra&1)) a 0x46C7
	ld hl,(031bch)		;468e   ; pared_izquierda_v44
	push hl			;4691
	ld hl,(031c2h)		;4692   ; pared_izquierda_v47
	add hl,hl			;4695
	ld de,07ba2h		;4696   ; secretas_a
	add hl,de			;4699
	ld a,(hl)			;469a
	inc hl			;469b
	ld h,(hl)			;469c
	ld l,a			;469d
	add hl,hl			;469e
	add hl,hl			;469f
	add hl,hl			;46a0
	ld e,l			;46a1
	ld d,h			;46a2
	add hl,hl			;46a3
	ld c,l			;46a4
	ld b,h			;46a5
	add hl,hl			;46a6
	add hl,hl			;46a7
	add hl,de			;46a8
	add hl,bc			;46a9
	ld de,004e0h		;46aa
	add hl,de			;46ad
	ld c,l			;46ae
	ld b,h			;46af
	ld hl,(031c2h)		;46b0   ; pared_izquierda_v47
	add hl,hl			;46b3
	ld de,07bc2h		;46b4   ; secretas_b
	add hl,de			;46b7
	ld a,(hl)			;46b8
	inc hl			;46b9
	ld h,(hl)			;46ba
	ld l,a			;46bb
	add hl,hl			;46bc
	add hl,hl			;46bd
	add hl,hl			;46be
	add hl,bc			;46bf
	pop de			;46c0
	ld (hl),e			;46c1
	inc hl			;46c2
	ld (hl),d			;46c3   ; laberintob[secretas_b[pared_izquierda_v47]*8+secretas_a[pared_izquierda_v47]*88] = pared_izquierda_v44
	jp hace_el_piso_46FD		;46c4   ; a 0x46FD
hace_el_piso_46C7:
	ld hl,(031bch)		;46c7   ; pared_izquierda_v44
	push hl			;46ca
	ld hl,(031c2h)		;46cb   ; pared_izquierda_v47
	add hl,hl			;46ce
	ld de,07bc2h		;46cf   ; secretas_b
	add hl,de			;46d2
	ld a,(hl)			;46d3
	inc hl			;46d4
	ld h,(hl)			;46d5
	ld l,a			;46d6
	add hl,hl			;46d7
	add hl,hl			;46d8
	add hl,hl			;46d9
	ld e,l			;46da
	ld d,h			;46db
	add hl,hl			;46dc
	ld c,l			;46dd
	ld b,h			;46de
	add hl,hl			;46df
	add hl,hl			;46e0
	add hl,de			;46e1
	add hl,bc			;46e2
	ld de,004e0h		;46e3
	add hl,de			;46e6
	ld c,l			;46e7
	ld b,h			;46e8
	ld hl,(031c2h)		;46e9   ; pared_izquierda_v47
	add hl,hl			;46ec
	ld de,07ba2h		;46ed   ; secretas_a
	add hl,de			;46f0
	ld a,(hl)			;46f1
	inc hl			;46f2
	ld h,(hl)			;46f3
	ld l,a			;46f4
	add hl,hl			;46f5
	add hl,hl			;46f6
	add hl,hl			;46f7
	add hl,bc			;46f8
	pop de			;46f9
	ld (hl),e			;46fa
	inc hl			;46fb
	ld (hl),d			;46fc   ; laberintob[secretas_a[pared_izquierda_v47]*8+secretas_b[pared_izquierda_v47]*88] = pared_izquierda_v44
hace_el_piso_46FD:
	pop de			;46fd
	inc de			;46fe
	pop hl			;46ff
	jp hace_el_piso_464E		;4700   ; HL = s0; DE = s1+1; a 0x464E
hace_el_piso_4703:
	call numero_del_reloj		;4703   ; r6 = numero_del_reloj()
	ld de,006f1h		;4706   ; pide_disco_del_juego_v18
	add hl,de			;4709   ; Semilla: pide_disco_del_juego_v18+r6
	call siembra		;470a   ; siembra(pide_disco_del_juego_v18+r6)
	ld de,00000h		;470d   ; DE = 0
hace_el_piso_4710:
	ld hl,(004dah)		;4710   ; nivel_mazmorra
	call compara_con_signo		;4713
	jp c,hace_el_piso_47E8		;4716   ; if (nivel_mazmorra < DE) a 0x47E8
	push de			;4719
	ld de,00064h		;471a   ; Hasta: 100
	ld hl,00001h		;471d   ; Desde: 1
	call azar		;4720   ; azar(1, 100)
	ld a,l			;4723
	and 001h		;4724
	ld l,a			;4726
	ld h,000h		;4727
	inc hl			;4729
	inc hl			;472a
	inc hl			;472b
	inc hl			;472c
	ld (031bch),hl		;472d   ; pared_izquierda_v44 = ((char)r8&1)+4
	ld de,00063h		;4730   ; Hasta: 99
	ld hl,0000ah		;4733   ; Desde: 10
	call azar		;4736   ; azar(10, 99)
	ld de,0000ah		;4739
	call divide		;473c
	ld (031c2h),hl		;473f   ; pared_izquierda_v47 = r9/10
	ld de,00063h		;4742   ; Hasta: 99
	ld hl,0000ah		;4745   ; Desde: 10
	call azar		;4748   ; azar(10, 99)
	ld de,0000ah		;474b
	call divide		;474e
	ld (031c0h),hl		;4751   ; pared_izquierda_v46 = r10/10
	ld hl,(031c2h)		;4754   ; pared_izquierda_v47
	add hl,hl			;4757
	add hl,hl			;4758
	add hl,hl			;4759
	ld e,l			;475a
	ld d,h			;475b
	add hl,hl			;475c
	ld c,l			;475d
	ld b,h			;475e
	add hl,hl			;475f
	add hl,hl			;4760
	add hl,de			;4761
	add hl,bc			;4762
	ld de,004e0h		;4763
	add hl,de			;4766
	ex de,hl			;4767
	ld hl,(031c0h)		;4768   ; pared_izquierda_v46
	add hl,hl			;476b
	add hl,hl			;476c
	add hl,hl			;476d
	add hl,de			;476e
	ld a,(hl)			;476f
	dec a			;4770
	inc hl			;4771
	or (hl)			;4772
	jp z,hace_el_piso_47E3		;4773   ; s0 = DE; if (laberintob[pared_izquierda_v46*8+pared_izquierda_v47*88] == 1) a 0x47E3
	ld hl,(031c2h)		;4776   ; pared_izquierda_v47
	add hl,hl			;4779
	add hl,hl			;477a
	add hl,hl			;477b
	ld e,l			;477c
	ld d,h			;477d
	add hl,hl			;477e
	ld c,l			;477f
	ld b,h			;4780
	add hl,hl			;4781
	add hl,hl			;4782
	add hl,de			;4783
	add hl,bc			;4784
	ld de,004e0h		;4785
	add hl,de			;4788
	ex de,hl			;4789
	ld hl,(031c0h)		;478a   ; pared_izquierda_v46
	add hl,hl			;478d
	add hl,hl			;478e
	add hl,hl			;478f
	add hl,de			;4790
	ld a,(hl)			;4791
	sub 002h		;4792
	inc hl			;4794
	or (hl)			;4795
	jp z,hace_el_piso_47E3		;4796   ; if (laberintob[pared_izquierda_v46*8+pared_izquierda_v47*88] == 2) a 0x47E3
	ld hl,(031c2h)		;4799   ; pared_izquierda_v47
	add hl,hl			;479c
	add hl,hl			;479d
	add hl,hl			;479e
	ld e,l			;479f
	ld d,h			;47a0
	add hl,hl			;47a1
	ld c,l			;47a2
	ld b,h			;47a3
	add hl,hl			;47a4
	add hl,hl			;47a5
	add hl,de			;47a6
	add hl,bc			;47a7
	ld de,004e0h		;47a8
	add hl,de			;47ab
	ex de,hl			;47ac
	ld hl,(031c0h)		;47ad   ; pared_izquierda_v46
	add hl,hl			;47b0
	add hl,hl			;47b1
	add hl,hl			;47b2
	add hl,de			;47b3
	ld a,(hl)			;47b4
	sub 008h		;47b5
	inc hl			;47b7
	or (hl)			;47b8
	jp z,hace_el_piso_47E3		;47b9   ; if (laberintob[pared_izquierda_v46*8+pared_izquierda_v47*88] == 8) a 0x47E3
	ld hl,(031bch)		;47bc   ; pared_izquierda_v44
	push hl			;47bf
	ld hl,(031c2h)		;47c0   ; pared_izquierda_v47
	add hl,hl			;47c3
	add hl,hl			;47c4
	add hl,hl			;47c5
	ld e,l			;47c6
	ld d,h			;47c7
	add hl,hl			;47c8
	ld c,l			;47c9
	ld b,h			;47ca
	add hl,hl			;47cb
	add hl,hl			;47cc
	add hl,de			;47cd
	add hl,bc			;47ce
	ld de,004e0h		;47cf
	add hl,de			;47d2
	ex de,hl			;47d3
	ld hl,(031c0h)		;47d4   ; pared_izquierda_v46
	add hl,hl			;47d7
	add hl,hl			;47d8
	add hl,hl			;47d9
	add hl,de			;47da
	inc hl			;47db
	inc hl			;47dc
	inc hl			;47dd
	inc hl			;47de
	pop de			;47df
	ld (hl),e			;47e0
	inc hl			;47e1
	ld (hl),d			;47e2   ; v04E4b[pared_izquierda_v46*8+pared_izquierda_v47*88] = pared_izquierda_v44
hace_el_piso_47E3:
	pop de			;47e3
	inc de			;47e4
	jp hace_el_piso_4710		;47e5   ; DE = s0+1; a 0x4710
hace_el_piso_47E8:
	ld hl,00000h		;47e8
	ld (00548h),hl		;47eb   ; pide_disco_del_juego_v15 = 0
	ld hl,(004dah)		;47ee   ; nivel_mazmorra
	ld a,l			;47f1
	and 001h		;47f2
	jp z,hace_el_piso_4806		;47f4   ; if (!(nivel_mazmorra&1)) a 0x4806
	ld hl,00007h		;47f7
	ld (00760h),hl		;47fa   ; pide_disco_del_juego_v21 = 7
	ld hl,00006h		;47fd
	ld (00620h),hl		;4800   ; pide_disco_del_juego_v17 = 6
	jp hace_el_piso_4812		;4803   ; a 0x4812
hace_el_piso_4806:
	ld hl,00006h		;4806
	ld (00760h),hl		;4809   ; pide_disco_del_juego_v21 = 6
	ld hl,00007h		;480c
	ld (00620h),hl		;480f   ; pide_disco_del_juego_v17 = 7
hace_el_piso_4812:
	ld hl,(004dah)		;4812   ; nivel_mazmorra
	ld a,l			;4815
	sub 00ah		;4816
	or h			;4818
	jp nz,hace_el_piso_4822		;4819   ; if (nivel_mazmorra != 10) a 0x4822
	ld hl,00000h		;481c
	ld (00760h),hl		;481f   ; pide_disco_del_juego_v21 = 0
hace_el_piso_4822:
	ld hl,(004dah)		;4822   ; nivel_mazmorra
	ld a,l			;4825
	dec a			;4826
	or h			;4827
	jp nz,hace_el_piso_4837		;4828   ; if (nivel_mazmorra != 1) a 0x4837
	ld hl,00007h		;482b
	ld (00540h),hl		;482e   ; pide_disco_del_juego_v14 = 7
	ld hl,00000h		;4831
	ld (00760h),hl		;4834   ; pide_disco_del_juego_v21 = 0
hace_el_piso_4837:
	ld bc,00000h		;4837   ; BC = 0
hace_el_piso_483A:
	ld l,c			;483a
	ld h,b			;483b
	ld de,00005h		;483c
	call compara_con_signo		;483f
	jp nc,hace_el_piso_484F		;4842   ; if (BC >= 5) a 0x484F
	ld hl,008a8h		;4845   ; ya_nacidos
	add hl,bc			;4848
	ld (hl),000h		;4849   ; ya_nacidos[BC] = 0
	inc bc			;484b
	jp hace_el_piso_483A		;484c   ; BC = BC+1; a 0x483A
hace_el_piso_484F:
	call nace_monstruo		;484f   ; nace_monstruo()
	call nace_monstruo		;4852   ; r12 = nace_monstruo()
	jp nace_monstruo		;4855   ; vuelve con nace_monstruo()
media_vuelta:
	ld hl,04899h		;4858   ; Mensaje: txt_4899
	call dice		;485b   ; dice(txt_4899)
	ld hl,(004dch)		;485e   ; rumbo
	ld a,l			;4861
	sub 003h		;4862
	or h			;4864
	jp z,hace_el_piso_487D		;4865   ; HL = rumbo; if (HL == 3) a 0x487D
	ld a,l			;4868
	sub 004h		;4869
	or h			;486b
	jp z,hace_el_piso_4884		;486c   ; if (HL == 4) a 0x4884
	ld a,l			;486f
	sub 002h		;4870
	or h			;4872
	jp z,hace_el_piso_488B		;4873   ; if (HL == 2) a 0x488B
	ld a,l			;4876
	dec a			;4877
	or h			;4878
	jp z,hace_el_piso_4892		;4879   ; if (HL == 1) a 0x4892
	ret			;487c
hace_el_piso_487D:
	ld hl,00004h		;487d
	ld (004dch),hl		;4880   ; rumbo = 4
	ret			;4883
hace_el_piso_4884:
	ld hl,00003h		;4884
	ld (004dch),hl		;4887   ; rumbo = 3
	ret			;488a
hace_el_piso_488B:
	ld hl,00001h		;488b
	ld (004dch),hl		;488e   ; rumbo = 1
	ret			;4891
hace_el_piso_4892:
	ld hl,00002h		;4892
	ld (004dch),hl		;4895   ; rumbo = 2
	ret			;4898

; ----------------------------------------------------------------------
; DATOS txt_4899: "Turn around"
;   0x4899..0x48a5  (12 bytes)
DATA_txt_4899:
	defb 054h,075h,072h,06eh,020h,061h,072h,06fh,075h,06eh,064h,000h	; 4899  Turn around.

; ======================================================================
; CODIGO 0x48a5..0x48e6  (65 bytes)
; ======================================================================


gira_izquierda:
	ld hl,048e6h		;48a5   ; Mensaje: txt_48E6
	call dice		;48a8   ; dice(txt_48E6)
	ld hl,(004dch)		;48ab   ; rumbo
	ld a,l			;48ae
	sub 003h		;48af
	or h			;48b1
	jp z,gira_izquierda_48CA		;48b2   ; HL = rumbo; if (HL == 3) a 0x48CA
	ld a,l			;48b5
	sub 004h		;48b6
	or h			;48b8
	jp z,gira_izquierda_48D1		;48b9   ; if (HL == 4) a 0x48D1
	ld a,l			;48bc
	sub 002h		;48bd
	or h			;48bf
	jp z,gira_izquierda_48D8		;48c0   ; if (HL == 2) a 0x48D8
	ld a,l			;48c3
	dec a			;48c4
	or h			;48c5
	jp z,gira_izquierda_48DF		;48c6   ; if (HL == 1) a 0x48DF
	ret			;48c9
gira_izquierda_48CA:
	ld hl,00001h		;48ca
	ld (004dch),hl		;48cd   ; rumbo = 1
	ret			;48d0
gira_izquierda_48D1:
	ld hl,00002h		;48d1
	ld (004dch),hl		;48d4   ; rumbo = 2
	ret			;48d7
gira_izquierda_48D8:
	ld hl,00003h		;48d8
	ld (004dch),hl		;48db   ; rumbo = 3
	ret			;48de
gira_izquierda_48DF:
	ld hl,00004h		;48df
	ld (004dch),hl		;48e2   ; rumbo = 4
	ret			;48e5

; ----------------------------------------------------------------------
; DATOS txt_48E6: "Turn left"
;   0x48e6..0x48f0  (10 bytes)
DATA_txt_48E6:
	defb 054h,075h,072h,06eh,020h,06ch,065h,066h,074h,000h	; 48e6  Turn left.

; ======================================================================
; CODIGO 0x48f0..0x4931  (65 bytes)
; ======================================================================


gira_derecha:
	ld hl,04931h		;48f0   ; Mensaje: txt_4931
	call dice		;48f3   ; dice(txt_4931)
	ld hl,(004dch)		;48f6   ; rumbo
	ld a,l			;48f9
	sub 003h		;48fa
	or h			;48fc
	jp z,gira_derecha_4915		;48fd   ; HL = rumbo; if (HL == 3) a 0x4915
	ld a,l			;4900
	sub 004h		;4901
	or h			;4903
	jp z,gira_derecha_491C		;4904   ; if (HL == 4) a 0x491C
	ld a,l			;4907
	sub 002h		;4908
	or h			;490a
	jp z,gira_derecha_4923		;490b   ; if (HL == 2) a 0x4923
	ld a,l			;490e
	dec a			;490f
	or h			;4910
	jp z,gira_derecha_492A		;4911   ; if (HL == 1) a 0x492A
	ret			;4914
gira_derecha_4915:
	ld hl,00002h		;4915
	ld (004dch),hl		;4918   ; rumbo = 2
	ret			;491b
gira_derecha_491C:
	ld hl,00001h		;491c
	ld (004dch),hl		;491f   ; rumbo = 1
	ret			;4922
gira_derecha_4923:
	ld hl,00004h		;4923
	ld (004dch),hl		;4926   ; rumbo = 4
	ret			;4929
gira_derecha_492A:
	ld hl,00003h		;492a
	ld (004dch),hl		;492d   ; rumbo = 3
	ret			;4930

; ----------------------------------------------------------------------
; DATOS txt_4931: "Turn right"
;   0x4931..0x493c  (11 bytes)
DATA_txt_4931:
	defb 054h,075h,072h,06eh,020h,072h,069h,067h,068h,074h,000h	; 4931  Turn right.

; ======================================================================
; CODIGO 0x493c..0x4988  (76 bytes)
; ======================================================================


adelante:
	call delante_x		;493c   ; delante_x()
	ld (031c6h),hl		;493f   ; pared_izquierda_v49 = r1
	call delante_y		;4942   ; delante_y()
	ld (031c4h),hl		;4945   ; pared_izquierda_v48 = r2
	ld de,00007h		;4948   ; Color: 7
	ld hl,04988h		;494b   ; Texto: txt_4988
	call pon_texto		;494e   ; pon_texto(txt_4988, 7)
	ld hl,(031c4h)		;4951   ; Segundo parametro de no_se_puede_pasar: pared_izquierda_v48
	ex de,hl			;4954
	ld hl,(031c6h)		;4955   ; Primer parametro de no_se_puede_pasar: pared_izquierda_v49
	call no_se_puede_pasar		;4958   ; r4 = no_se_puede_pasar(pared_izquierda_v49, pared_izquierda_v48)
	ld a,l			;495b
	or h			;495c
	jp nz,adelante_497C		;495d   ; if (r4 != 0) a 0x497C
	ld hl,(031c6h)		;4960   ; pared_izquierda_v49
	ex de,hl			;4963
	ld hl,(004c8h)		;4964   ; px
	add hl,de			;4967
	ld (004c8h),hl		;4968   ; px += pared_izquierda_v49
	ld hl,(031c4h)		;496b   ; pared_izquierda_v48
	ex de,hl			;496e
	ld hl,(004cah)		;496f   ; py
	add hl,de			;4972
	ld (004cah),hl		;4973   ; py += pared_izquierda_v48
	ld hl,04990h		;4976   ; ""
	jp dice		;4979   ; vuelve con dice("")
adelante_497C:
	ld hl,00000h		;497c   ; Ruido: 0
	call suena		;497f   ; r5 = suena(0)
	ld hl,04991h		;4982   ; " - ススメナイ!"
	jp dice		;4985   ; vuelve con dice(txt_4991)

; ----------------------------------------------------------------------
; DATOS txt_4988: "Forward"
;   0x4988..0x4990  (8 bytes)
DATA_txt_4988:
	defb 046h,06fh,072h,077h,061h,072h,064h,000h	; 4988  Forward.

; ----------------------------------------------------------------------
; DATOS vacio_4990: Un texto vacio: solo pasa de linea
;   0x4990..0x4991  (1 bytes)
DATA_vacio_4990:
	defb 000h	; 4990

; ----------------------------------------------------------------------
; DATOS txt_4991: " - ススメナイ!"
;   0x4991..0x499b  (10 bytes)
DATA_txt_4991:
	defb 020h,02dh,020h,0bdh,0bdh,0d2h,0c5h,0b2h,021h,000h	; 4991   - .....!.

; ======================================================================
; CODIGO 0x499b..0x4f8c  (1521 bytes)
; ======================================================================


mueve_jugador:
	cp 004h		;499b
	jp z,media_vuelta		;499d   ; if (A == 4) -> media_vuelta
	cp 003h		;49a0
	jp z,adelante		;49a2   ; if (A == 3) vuelve con adelante()
	cp 001h		;49a5
	jp z,gira_izquierda		;49a7   ; if (A == 1) vuelve con gira_izquierda()
	cp 002h		;49aa
	jp z,gira_derecha		;49ac   ; if (A == 2) vuelve con gira_derecha()
	ret			;49af
pinta_vista:
	ld hl,00000h		;49b0
	ld (031e6h),hl		;49b3   ; pared_izquierda_v68 = 0
	ld hl,00000h		;49b6
	ld (031e4h),hl		;49b9   ; pared_izquierda_v67 = 0
	ld hl,00000h		;49bc
	ld (031e2h),hl		;49bf   ; pared_izquierda_v66 = 0
	ld hl,00000h		;49c2
	ld (031e0h),hl		;49c5   ; pared_izquierda_v65 = 0
	ld hl,(004ceh)		;49c8   ; estado_en_pantalla
	ld a,l			;49cb
	or h			;49cc
	jp z,pinta_vista_49D9		;49cd   ; if (estado_en_pantalla == 0) a 0x49D9
	call pinta_nivel		;49d0   ; pinta_nivel()
	ld hl,00000h		;49d3
	ld (004ceh),hl		;49d6   ; estado_en_pantalla = 0
pinta_vista_49D9:
	ld a,064h		;49d9
	ld (031cch),a		;49db   ; pared_izquierda_v54 = 100
	ld (031cdh),a		;49de   ; pared_izquierda_v55 = 100
	ld (031c8h),a		;49e1   ; pared_izquierda_v50 = 100
	ld (031c9h),a		;49e4   ; pared_izquierda_v51 = 100
	call delante_x		;49e7   ; delante_x()
	ld (031dah),hl		;49ea   ; pared_izquierda_v62 = r2
	call delante_y		;49ed   ; delante_y()
	ld (031d8h),hl		;49f0   ; pared_izquierda_v61 = r3
	ld hl,(004dch)		;49f3   ; rumbo
	ld a,l			;49f6
	sub 003h		;49f7
	or h			;49f9
	jp z,pinta_vista_4A14		;49fa   ; HL = rumbo; if (HL == 3) a 0x4A14
	ld a,l			;49fd
	sub 004h		;49fe
	or h			;4a00
	jp z,pinta_vista_4A23		;4a01   ; if (HL == 4) a 0x4A23
	ld a,l			;4a04
	sub 002h		;4a05
	or h			;4a07
	jp z,pinta_vista_4A32		;4a08   ; if (HL == 2) a 0x4A32
	ld a,l			;4a0b
	dec a			;4a0c
	or h			;4a0d
	jp z,pinta_vista_4A41		;4a0e   ; if (HL == 1) a 0x4A41
	jp pinta_vista_4A4D		;4a11   ; a 0x4A4D
pinta_vista_4A14:
	ld hl,0ffffh		;4a14
	ld (031e6h),hl		;4a17   ; pared_izquierda_v68 = -1
	ld hl,00001h		;4a1a
	ld (031e4h),hl		;4a1d   ; pared_izquierda_v67 = 1
	jp pinta_vista_4A4D		;4a20   ; a 0x4A4D
pinta_vista_4A23:
	ld hl,00001h		;4a23
	ld (031e6h),hl		;4a26   ; pared_izquierda_v68 = 1
	ld hl,0ffffh		;4a29
	ld (031e4h),hl		;4a2c   ; pared_izquierda_v67 = -1
	jp pinta_vista_4A4D		;4a2f   ; a 0x4A4D
pinta_vista_4A32:
	ld hl,0ffffh		;4a32
	ld (031e2h),hl		;4a35   ; pared_izquierda_v66 = -1
	ld hl,00001h		;4a38
	ld (031e0h),hl		;4a3b   ; pared_izquierda_v65 = 1
	jp pinta_vista_4A4D		;4a3e   ; a 0x4A4D
pinta_vista_4A41:
	ld hl,00001h		;4a41
	ld (031e2h),hl		;4a44   ; pared_izquierda_v66 = 1
	ld hl,0ffffh		;4a47
	ld (031e0h),hl		;4a4a   ; pared_izquierda_v65 = -1
pinta_vista_4A4D:
	ld hl,00000h		;4a4d
	push hl			;4a50   ; Color: 0
	ld hl,00097h		;4a51
	push hl			;4a54   ; A y: 151
	ld bc,001e3h		;4a55   ; A x: 483
	ld de,00008h		;4a58   ; De y: 8
	ld hl,0001ch		;4a5b   ; De x: 28
	call rellena		;4a5e   ; rellena(28, 8, 483, 151, 0)
	pop bc			;4a61   ; Fuera de la pila: A y
	pop bc			;4a62   ; Fuera de la pila: Color
	call pinta_rumbo		;4a63   ; pinta_rumbo()
	ld hl,(004c8h)		;4a66   ; px
	add hl,hl			;4a69
	add hl,hl			;4a6a
	add hl,hl			;4a6b
	ld e,l			;4a6c
	ld d,h			;4a6d
	add hl,hl			;4a6e
	ld c,l			;4a6f
	ld b,h			;4a70
	add hl,hl			;4a71
	add hl,hl			;4a72
	add hl,de			;4a73
	add hl,bc			;4a74
	ld de,004e0h		;4a75
	add hl,de			;4a78
	ex de,hl			;4a79
	ld hl,(004cah)		;4a7a   ; py
	add hl,hl			;4a7d
	add hl,hl			;4a7e
	add hl,hl			;4a7f
	add hl,de			;4a80
	ld a,(hl)			;4a81
	sub 003h		;4a82
	inc hl			;4a84
	or (hl)			;4a85
	jp nz,pinta_vista_4A8F		;4a86   ; if (laberintob[py*8+px*88] != 3) a 0x4A8F
	ld hl,00001h		;4a89
	jp pinta_vista_4A92		;4a8c   ; HL = 1; a 0x4A92
pinta_vista_4A8F:
	ld hl,00000h		;4a8f   ; HL = 0
pinta_vista_4A92:
	ld (031ceh),hl		;4a92   ; pared_izquierda_v56 = HL
	ld hl,(004c8h)		;4a95   ; px
	add hl,hl			;4a98
	add hl,hl			;4a99
	add hl,hl			;4a9a
	ld e,l			;4a9b
	ld d,h			;4a9c
	add hl,hl			;4a9d
	ld c,l			;4a9e
	ld b,h			;4a9f
	add hl,hl			;4aa0
	add hl,hl			;4aa1
	add hl,de			;4aa2
	add hl,bc			;4aa3
	ld de,004e0h		;4aa4
	add hl,de			;4aa7
	ex de,hl			;4aa8
	ld hl,(004cah)		;4aa9   ; py
	add hl,hl			;4aac
	add hl,hl			;4aad
	add hl,hl			;4aae
	add hl,de			;4aaf
	ld a,(hl)			;4ab0
	sub 002h		;4ab1
	inc hl			;4ab3
	or (hl)			;4ab4
	jp z,pinta_vista_4ADA		;4ab5   ; DE = 1248+px*88; if (laberintob[py*8+px*88] == 2) a 0x4ADA
	ld hl,(004c8h)		;4ab8   ; px
	add hl,hl			;4abb
	add hl,hl			;4abc
	add hl,hl			;4abd
	ld e,l			;4abe
	ld d,h			;4abf
	add hl,hl			;4ac0
	ld c,l			;4ac1
	ld b,h			;4ac2
	add hl,hl			;4ac3
	add hl,hl			;4ac4
	add hl,de			;4ac5
	add hl,bc			;4ac6
	ld de,004e0h		;4ac7
	add hl,de			;4aca
	ex de,hl			;4acb
	ld hl,(004cah)		;4acc   ; py
	add hl,hl			;4acf
	add hl,hl			;4ad0
	add hl,hl			;4ad1
	add hl,de			;4ad2
	ld a,(hl)			;4ad3
	dec a			;4ad4
	inc hl			;4ad5
	or (hl)			;4ad6
	jp nz,pinta_vista_4AE0		;4ad7   ; DE = 1248+px*88; if (laberintob[py*8+px*88] != 1) a 0x4AE0
pinta_vista_4ADA:
	ld hl,00001h		;4ada
	jp pinta_vista_4AE3		;4add   ; HL = 1; a 0x4AE3
pinta_vista_4AE0:
	ld hl,00000h		;4ae0   ; HL = 0
pinta_vista_4AE3:
	push hl			;4ae3
	ld hl,(031d8h)		;4ae4   ; Segundo parametro de hasta_donde_se_ve: pared_izquierda_v61
	ex de,hl			;4ae7
	ld hl,(031dah)		;4ae8   ; Primer parametro de hasta_donde_se_ve: pared_izquierda_v62
	call hasta_donde_se_ve		;4aeb   ; hasta_donde_se_ve(pared_izquierda_v62, pared_izquierda_v61)
	ld (031d4h),hl		;4aee   ; pared_izquierda_v59 = r6
	pop hl			;4af1
	ld a,l			;4af2
	or h			;4af3
	jp z,pinta_vista_4AFD		;4af4   ; if (HL == 0) a 0x4AFD
	ld hl,00000h		;4af7
	jp pared_de_frente		;4afa   ; vuelve con pared_de_frente(0, DE)
pinta_vista_4AFD:
	ld hl,(031d4h)		;4afd   ; pared_izquierda_v59
	ld (031d6h),hl		;4b00   ; pared_izquierda_v60 = pared_izquierda_v59
	ld hl,(031dah)		;4b03   ; Primer parametro de signo: pared_izquierda_v62
	call signo		;4b06   ; r7 = signo(pared_izquierda_v62, DE)
	ex de,hl			;4b09
	ld hl,(031d6h)		;4b0a   ; pared_izquierda_v60
	call multiplica		;4b0d
	ld (031deh),hl		;4b10   ; pared_izquierda_v64 = r7*pared_izquierda_v60
	ld (031d2h),hl		;4b13   ; pared_izquierda_v58 = r7*pared_izquierda_v60
	ld hl,(031d8h)		;4b16   ; Primer parametro de signo: pared_izquierda_v61
	call signo		;4b19   ; r8 = signo(pared_izquierda_v61, r7)
	ex de,hl			;4b1c
	ld hl,(031d6h)		;4b1d   ; pared_izquierda_v60
	call multiplica		;4b20
	ld (031dch),hl		;4b23   ; pared_izquierda_v63 = r8*pared_izquierda_v60
	ld (031d0h),hl		;4b26   ; pared_izquierda_v57 = r8*pared_izquierda_v60
	ld hl,(031ceh)		;4b29   ; pared_izquierda_v56
	ld a,l			;4b2c
	or h			;4b2d
	jp z,pinta_vista_4BC3		;4b2e   ; DE = r8; if (pared_izquierda_v56 == 0) a 0x4BC3
	ld hl,(031dah)		;4b31   ; pared_izquierda_v62
	ex de,hl			;4b34
	ld hl,(004c8h)		;4b35   ; px
	add hl,de			;4b38
	add hl,hl			;4b39
	add hl,hl			;4b3a
	add hl,hl			;4b3b
	ld e,l			;4b3c
	ld d,h			;4b3d
	add hl,hl			;4b3e
	ld c,l			;4b3f
	ld b,h			;4b40
	add hl,hl			;4b41
	add hl,hl			;4b42
	add hl,de			;4b43
	add hl,bc			;4b44
	ld de,004e0h		;4b45
	add hl,de			;4b48
	ld c,l			;4b49
	ld b,h			;4b4a
	ld hl,(031d8h)		;4b4b   ; pared_izquierda_v61
	ex de,hl			;4b4e
	ld hl,(004cah)		;4b4f   ; py
	add hl,de			;4b52
	add hl,hl			;4b53
	add hl,hl			;4b54
	add hl,hl			;4b55
	add hl,bc			;4b56
	ld a,(hl)			;4b57
	dec a			;4b58
	inc hl			;4b59
	or (hl)			;4b5a
	jp z,pinta_vista_4BBA		;4b5b   ; DE = pared_izquierda_v61; if (laberintob[(py+DE)*8+(px+pared_izquierda_v62)*88] == 1) a 0x4BBA
	ld hl,(031dah)		;4b5e   ; pared_izquierda_v62
	ex de,hl			;4b61
	ld hl,(004c8h)		;4b62   ; px
	add hl,de			;4b65
	add hl,hl			;4b66
	add hl,hl			;4b67
	add hl,hl			;4b68
	ld e,l			;4b69
	ld d,h			;4b6a
	add hl,hl			;4b6b
	ld c,l			;4b6c
	ld b,h			;4b6d
	add hl,hl			;4b6e
	add hl,hl			;4b6f
	add hl,de			;4b70
	add hl,bc			;4b71
	ld de,004e0h		;4b72
	add hl,de			;4b75
	ld c,l			;4b76
	ld b,h			;4b77
	ld hl,(031d8h)		;4b78   ; pared_izquierda_v61
	ex de,hl			;4b7b
	ld hl,(004cah)		;4b7c   ; py
	add hl,de			;4b7f
	add hl,hl			;4b80
	add hl,hl			;4b81
	add hl,hl			;4b82
	add hl,bc			;4b83
	ld a,(hl)			;4b84
	sub 003h		;4b85
	inc hl			;4b87
	or (hl)			;4b88
	jp z,pinta_vista_4BBA		;4b89   ; DE = pared_izquierda_v61; if (laberintob[(py+DE)*8+(px+pared_izquierda_v62)*88] == 3) a 0x4BBA
	ld hl,(031dah)		;4b8c   ; pared_izquierda_v62
	ex de,hl			;4b8f
	ld hl,(004c8h)		;4b90   ; px
	add hl,de			;4b93
	add hl,hl			;4b94
	add hl,hl			;4b95
	add hl,hl			;4b96
	ld e,l			;4b97
	ld d,h			;4b98
	add hl,hl			;4b99
	ld c,l			;4b9a
	ld b,h			;4b9b
	add hl,hl			;4b9c
	add hl,hl			;4b9d
	add hl,de			;4b9e
	add hl,bc			;4b9f
	ld de,004e0h		;4ba0
	add hl,de			;4ba3
	ld c,l			;4ba4
	ld b,h			;4ba5
	ld hl,(031d8h)		;4ba6   ; pared_izquierda_v61
	ex de,hl			;4ba9
	ld hl,(004cah)		;4baa   ; py
	add hl,de			;4bad
	add hl,hl			;4bae
	add hl,hl			;4baf
	add hl,hl			;4bb0
	add hl,bc			;4bb1
	ld a,(hl)			;4bb2
	sub 002h		;4bb3
	inc hl			;4bb5
	or (hl)			;4bb6
	jp nz,pinta_vista_4BC3		;4bb7   ; DE = pared_izquierda_v61; if (laberintob[(py+DE)*8+(px+pared_izquierda_v62)*88] != 2) a 0x4BC3
pinta_vista_4BBA:
	ld hl,00000h		;4bba   ; Primer parametro de pared_de_frente: 0
	call pared_de_frente		;4bbd   ; r9 = pared_de_frente(0, DE)
	jp pinta_vista_4E4B		;4bc0   ; a 0x4E4B
pinta_vista_4BC3:
	ld hl,(031ceh)		;4bc3   ; pared_izquierda_v56
	ld a,l			;4bc6
	or h			;4bc7
	jp z,pinta_vista_4BD1		;4bc8   ; if (pared_izquierda_v56 == 0) a 0x4BD1
	ld hl,00000h		;4bcb   ; Primer parametro de puerta_de_frente: 0
	call puerta_de_frente		;4bce   ; puerta_de_frente(0)
pinta_vista_4BD1:
	ld hl,(031d6h)		;4bd1   ; pared_izquierda_v60
	ld a,l			;4bd4
	or h			;4bd5
	jp z,pinta_vista_4D1F		;4bd6   ; if (pared_izquierda_v60 == 0) a 0x4D1F
	ld hl,(031dah)		;4bd9   ; pared_izquierda_v62
	ex de,hl			;4bdc
	ld hl,(031deh)		;4bdd   ; pared_izquierda_v64
	ld a,l			;4be0
	sub e			;4be1
	ld l,a			;4be2
	ld a,h			;4be3
	sbc a,d			;4be4
	ld h,a			;4be5
	ld (031deh),hl		;4be6   ; pared_izquierda_v64 -= pared_izquierda_v62
	ld hl,(031d8h)		;4be9   ; pared_izquierda_v61
	ex de,hl			;4bec
	ld hl,(031dch)		;4bed   ; pared_izquierda_v63
	ld a,l			;4bf0
	sub e			;4bf1
	ld l,a			;4bf2
	ld a,h			;4bf3
	sbc a,d			;4bf4
	ld h,a			;4bf5
	ld (031dch),hl		;4bf6   ; pared_izquierda_v63 -= pared_izquierda_v61
	ld hl,(031ceh)		;4bf9   ; pared_izquierda_v56
	ld a,l			;4bfc
	or h			;4bfd
	jp z,pinta_vista_4C0E		;4bfe   ; DE = pared_izquierda_v61; if (pared_izquierda_v56 == 0) a 0x4C0E
	ld hl,(031d6h)		;4c01   ; pared_izquierda_v60
	ex de,hl			;4c04
	ld hl,00001h		;4c05
	call compara_con_signo		;4c08
	jp nc,pinta_vista_4CE6		;4c0b   ; DE = pared_izquierda_v60; if (1 >= DE) a 0x4CE6
pinta_vista_4C0E:
	ld hl,(031deh)		;4c0e   ; pared_izquierda_v64
	ex de,hl			;4c11
	ld hl,(004c8h)		;4c12   ; px
	add hl,de			;4c15
	ex de,hl			;4c16
	ld hl,(031e6h)		;4c17   ; pared_izquierda_v68
	add hl,de			;4c1a
	add hl,hl			;4c1b
	add hl,hl			;4c1c
	add hl,hl			;4c1d
	ld e,l			;4c1e
	ld d,h			;4c1f
	add hl,hl			;4c20
	ld c,l			;4c21
	ld b,h			;4c22
	add hl,hl			;4c23
	add hl,hl			;4c24
	add hl,de			;4c25
	add hl,bc			;4c26
	ld de,004e0h		;4c27
	add hl,de			;4c2a
	ld c,l			;4c2b
	ld b,h			;4c2c
	ld hl,(031dch)		;4c2d   ; pared_izquierda_v63
	ex de,hl			;4c30
	ld hl,(004cah)		;4c31   ; py
	add hl,de			;4c34
	ex de,hl			;4c35
	ld hl,(031e2h)		;4c36   ; pared_izquierda_v66
	add hl,de			;4c39
	add hl,hl			;4c3a
	add hl,hl			;4c3b
	add hl,hl			;4c3c
	add hl,bc			;4c3d
	ld a,(hl)			;4c3e
	ld (031cbh),a		;4c3f   ; pared_izquierda_v53 = laberinto[(pared_izquierda_v66+(py+pared_izquierda_v63))*8+(pared_izquierda_v68+(px+pared_izquierda_v64))*88]
	ld hl,(031deh)		;4c42   ; pared_izquierda_v64
	ex de,hl			;4c45
	ld hl,(004c8h)		;4c46   ; px
	add hl,de			;4c49
	ex de,hl			;4c4a
	ld hl,(031e4h)		;4c4b   ; pared_izquierda_v67
	add hl,de			;4c4e
	add hl,hl			;4c4f
	add hl,hl			;4c50
	add hl,hl			;4c51
	ld e,l			;4c52
	ld d,h			;4c53
	add hl,hl			;4c54
	ld c,l			;4c55
	ld b,h			;4c56
	add hl,hl			;4c57
	add hl,hl			;4c58
	add hl,de			;4c59
	add hl,bc			;4c5a
	ld de,004e0h		;4c5b
	add hl,de			;4c5e
	ld c,l			;4c5f
	ld b,h			;4c60
	ld hl,(031dch)		;4c61   ; pared_izquierda_v63
	ex de,hl			;4c64
	ld hl,(004cah)		;4c65   ; py
	add hl,de			;4c68
	ex de,hl			;4c69
	ld hl,(031e0h)		;4c6a   ; pared_izquierda_v65
	add hl,de			;4c6d
	add hl,hl			;4c6e
	add hl,hl			;4c6f
	add hl,hl			;4c70
	add hl,bc			;4c71
	ld a,(hl)			;4c72
	ld (031cah),a		;4c73   ; pared_izquierda_v52 = laberinto[(pared_izquierda_v65+(py+pared_izquierda_v63))*8+(pared_izquierda_v67+(px+pared_izquierda_v64))*88]
	ld a,(031cbh)		;4c76   ; pared_izquierda_v53
	ld e,a			;4c79   ; Segundo parametro de lado_izquierdo: pared_izquierda_v53
	ld d,000h		;4c7a
	ld hl,(031d6h)		;4c7c   ; Primer parametro de lado_izquierdo: pared_izquierda_v60
	call lado_izquierdo		;4c7f   ; lado_izquierdo(pared_izquierda_v60, pared_izquierda_v53)
	ld a,(031cah)		;4c82   ; pared_izquierda_v52
	ld e,a			;4c85   ; Segundo parametro de lado_derecho: pared_izquierda_v52
	ld d,000h		;4c86
	ld hl,(031d6h)		;4c88   ; Primer parametro de lado_derecho: pared_izquierda_v60
	call lado_derecho		;4c8b   ; lado_derecho(pared_izquierda_v60, pared_izquierda_v52)
	ld a,(031cbh)		;4c8e   ; Primer parametro de es_pared: pared_izquierda_v53
	call es_pared		;4c91   ; es_pared(pared_izquierda_v53)
	ld (031cbh),a		;4c94   ; pared_izquierda_v53 = r13
	ld a,(031cah)		;4c97   ; Primer parametro de es_pared: pared_izquierda_v52
	call es_pared		;4c9a   ; es_pared(pared_izquierda_v52)
	ld (031cah),a		;4c9d   ; pared_izquierda_v52 = r14
	ld hl,(031d4h)		;4ca0   ; pared_izquierda_v59
	ex de,hl			;4ca3
	ld hl,(031d6h)		;4ca4   ; pared_izquierda_v60
	call compara_con_signo		;4ca7
	jp nz,pinta_vista_4CB9		;4caa   ; DE = pared_izquierda_v59; if (pared_izquierda_v60 != DE) a 0x4CB9
	ld a,(031cbh)		;4cad   ; pared_izquierda_v53
	ld (031c9h),a		;4cb0   ; pared_izquierda_v51 = pared_izquierda_v53
	ld a,(031cah)		;4cb3   ; pared_izquierda_v52
	ld (031c8h),a		;4cb6   ; pared_izquierda_v50 = pared_izquierda_v52
pinta_vista_4CB9:
	ld hl,(031d4h)		;4cb9   ; pared_izquierda_v59
	ex de,hl			;4cbc
	ld hl,(031d6h)		;4cbd   ; pared_izquierda_v60
	call compara_con_signo		;4cc0
	jp z,pinta_vista_4CE6		;4cc3   ; DE = pared_izquierda_v59; if (pared_izquierda_v60 == DE) a 0x4CE6
	ld a,(031cdh)		;4cc6   ; pared_izquierda_v55
	ld hl,031cbh		;4cc9   ; pared_izquierda_v53
	cp (hl)			;4ccc
	jp z,pinta_vista_4CD6		;4ccd   ; if (pared_izquierda_v55 == pared_izquierda_v53) a 0x4CD6
	ld hl,(031d6h)		;4cd0   ; Primer parametro de esquina_izquierda: pared_izquierda_v60
	call esquina_izquierda		;4cd3   ; esquina_izquierda(pared_izquierda_v60, DE)
pinta_vista_4CD6:
	ld a,(031cch)		;4cd6   ; pared_izquierda_v54
	ld hl,031cah		;4cd9   ; pared_izquierda_v52
	cp (hl)			;4cdc
	jp z,pinta_vista_4CE6		;4cdd   ; if (pared_izquierda_v54 == pared_izquierda_v52) a 0x4CE6
	ld hl,(031d6h)		;4ce0   ; Primer parametro de esquina_derecha: pared_izquierda_v60
	call esquina_derecha		;4ce3   ; esquina_derecha(pared_izquierda_v60, DE)
pinta_vista_4CE6:
	ld hl,(031dch)		;4ce6   ; pared_izquierda_v63
	ex de,hl			;4ce9
	ld hl,(004cah)		;4cea   ; py
	add hl,de			;4ced
	ex de,hl			;4cee
	ld hl,(031d8h)		;4cef   ; pared_izquierda_v61
	add hl,de			;4cf2
	ld c,l			;4cf3   ; Tercer parametro de pinta_casilla_del_fondo: pared_izquierda_v61+(py+pared_izquierda_v63)
	ld b,h			;4cf4
	ld hl,(031deh)		;4cf5   ; pared_izquierda_v64
	ex de,hl			;4cf8
	ld hl,(004c8h)		;4cf9   ; px
	add hl,de			;4cfc
	ex de,hl			;4cfd
	ld hl,(031dah)		;4cfe   ; pared_izquierda_v62
	add hl,de			;4d01   ; Segundo parametro de pinta_casilla_del_fondo: pared_izquierda_v62+(px+pared_izquierda_v64)
	ex de,hl			;4d02
	ld hl,(031d6h)		;4d03   ; Primer parametro de pinta_casilla_del_fondo: pared_izquierda_v60
	call pinta_casilla_del_fondo		;4d06   ; r17 = pinta_casilla_del_fondo(pared_izquierda_v60, pared_izquierda_v62+(px+pared_izquierda_v64), pared_izquierda_v61+(py+pared_izquierda_v63))
	ld a,(031cbh)		;4d09   ; pared_izquierda_v53
	ld (031cdh),a		;4d0c   ; pared_izquierda_v55 = pared_izquierda_v53
	ld a,(031cah)		;4d0f   ; pared_izquierda_v52
	ld (031cch),a		;4d12   ; pared_izquierda_v54 = pared_izquierda_v52
	ld hl,(031d6h)		;4d15   ; pared_izquierda_v60
	dec hl			;4d18
	ld (031d6h),hl		;4d19   ; pared_izquierda_v60--
	jp pinta_vista_4BD1		;4d1c   ; a 0x4BD1
pinta_vista_4D1F:
	ld hl,(031ceh)		;4d1f   ; pared_izquierda_v56
	ld a,l			;4d22
	or h			;4d23
	jp nz,pinta_vista_4D36		;4d24   ; if (pared_izquierda_v56 != 0) a 0x4D36
	ld hl,(004cah)		;4d27   ; py
	ld c,l			;4d2a   ; Tercer parametro de pinta_casilla_del_fondo: py
	ld b,h			;4d2b
	ld hl,(004c8h)		;4d2c   ; Segundo parametro de pinta_casilla_del_fondo: px
	ex de,hl			;4d2f
	ld hl,00000h		;4d30   ; Primer parametro de pinta_casilla_del_fondo: 0
	call pinta_casilla_del_fondo		;4d33   ; pinta_casilla_del_fondo(0, px, py)
pinta_vista_4D36:
	ld hl,(031d0h)		;4d36   ; pared_izquierda_v57
	ex de,hl			;4d39
	ld hl,(004cah)		;4d3a   ; py
	add hl,de			;4d3d
	push hl			;4d3e
	ld hl,(031d2h)		;4d3f   ; pared_izquierda_v58
	ex de,hl			;4d42
	ld hl,(004c8h)		;4d43   ; px
	add hl,de			;4d46   ; Primer parametro de monstruo_que_tapa: px+pared_izquierda_v58
	pop de			;4d47   ; Segundo parametro de monstruo_que_tapa: py+pared_izquierda_v57
	call monstruo_que_tapa		;4d48   ; r19 = monstruo_que_tapa(px+pared_izquierda_v58, py+pared_izquierda_v57)
	ld a,l			;4d4b
	or h			;4d4c
	jp z,pinta_vista_4E2F		;4d4d   ; if (r19 == 0) a 0x4E2F
	ld hl,(031d2h)		;4d50   ; pared_izquierda_v58
	ex de,hl			;4d53
	ld hl,(004c8h)		;4d54   ; px
	add hl,de			;4d57
	add hl,hl			;4d58
	add hl,hl			;4d59
	add hl,hl			;4d5a
	ld e,l			;4d5b
	ld d,h			;4d5c
	add hl,hl			;4d5d
	ld c,l			;4d5e
	ld b,h			;4d5f
	add hl,hl			;4d60
	add hl,hl			;4d61
	add hl,de			;4d62
	add hl,bc			;4d63
	ld de,004e0h		;4d64
	add hl,de			;4d67
	ld c,l			;4d68
	ld b,h			;4d69
	ld hl,(031d0h)		;4d6a   ; pared_izquierda_v57
	ex de,hl			;4d6d
	ld hl,(004cah)		;4d6e   ; py
	add hl,de			;4d71
	add hl,hl			;4d72
	add hl,hl			;4d73
	add hl,hl			;4d74
	add hl,bc			;4d75
	ld a,(hl)			;4d76
	sub 003h		;4d77
	inc hl			;4d79
	or (hl)			;4d7a
	jp z,pinta_vista_4E2F		;4d7b   ; DE = pared_izquierda_v57; if (laberintob[(py+DE)*8+(px+pared_izquierda_v58)*88] == 3) a 0x4E2F
	ld hl,(031d4h)		;4d7e   ; pared_izquierda_v59
	ld de,00005h		;4d81
	call compara_con_signo		;4d84
	jp nc,pinta_vista_4E2F		;4d87   ; DE = 5; if (pared_izquierda_v59 >= 5) a 0x4E2F
	ld hl,(031e6h)		;4d8a   ; pared_izquierda_v68
	ex de,hl			;4d8d
	ld hl,(004c8h)		;4d8e   ; px
	add hl,de			;4d91
	ex de,hl			;4d92
	ld hl,(031d2h)		;4d93   ; pared_izquierda_v58
	add hl,de			;4d96
	add hl,hl			;4d97
	add hl,hl			;4d98
	add hl,hl			;4d99
	ld e,l			;4d9a
	ld d,h			;4d9b
	add hl,hl			;4d9c
	ld c,l			;4d9d
	ld b,h			;4d9e
	add hl,hl			;4d9f
	add hl,hl			;4da0
	add hl,de			;4da1
	add hl,bc			;4da2
	ld de,004e0h		;4da3
	add hl,de			;4da6
	ld c,l			;4da7
	ld b,h			;4da8
	ld hl,(031e2h)		;4da9   ; pared_izquierda_v66
	ex de,hl			;4dac
	ld hl,(004cah)		;4dad   ; py
	add hl,de			;4db0
	ex de,hl			;4db1
	ld hl,(031d0h)		;4db2   ; pared_izquierda_v57
	add hl,de			;4db5
	add hl,hl			;4db6
	add hl,hl			;4db7
	add hl,hl			;4db8
	add hl,bc			;4db9
	ld a,(hl)			;4dba
	ld (031cbh),a		;4dbb   ; pared_izquierda_v53 = laberinto[(pared_izquierda_v57+(py+pared_izquierda_v66))*8+(pared_izquierda_v58+(px+pared_izquierda_v68))*88]
	ld hl,(031e4h)		;4dbe   ; pared_izquierda_v67
	ex de,hl			;4dc1
	ld hl,(004c8h)		;4dc2   ; px
	add hl,de			;4dc5
	ex de,hl			;4dc6
	ld hl,(031d2h)		;4dc7   ; pared_izquierda_v58
	add hl,de			;4dca
	add hl,hl			;4dcb
	add hl,hl			;4dcc
	add hl,hl			;4dcd
	ld e,l			;4dce
	ld d,h			;4dcf
	add hl,hl			;4dd0
	ld c,l			;4dd1
	ld b,h			;4dd2
	add hl,hl			;4dd3
	add hl,hl			;4dd4
	add hl,de			;4dd5
	add hl,bc			;4dd6
	ld de,004e0h		;4dd7
	add hl,de			;4dda
	ld c,l			;4ddb
	ld b,h			;4ddc
	ld hl,(031e0h)		;4ddd   ; pared_izquierda_v65
	ex de,hl			;4de0
	ld hl,(004cah)		;4de1   ; py
	add hl,de			;4de4
	ex de,hl			;4de5
	ld hl,(031d0h)		;4de6   ; pared_izquierda_v57
	add hl,de			;4de9
	add hl,hl			;4dea
	add hl,hl			;4deb
	add hl,hl			;4dec
	add hl,bc			;4ded
	ld a,(hl)			;4dee
	ld (031cah),a		;4def   ; pared_izquierda_v52 = laberinto[(pared_izquierda_v57+(py+pared_izquierda_v65))*8+(pared_izquierda_v58+(px+pared_izquierda_v67))*88]
	ld a,(031cbh)		;4df2   ; pared_izquierda_v53
	ld e,a			;4df5   ; Segundo parametro de lado_izquierdo: pared_izquierda_v53
	ld d,000h		;4df6
	ld hl,(031d4h)		;4df8   ; pared_izquierda_v59
	inc hl			;4dfb   ; Primer parametro de lado_izquierdo: pared_izquierda_v59+1
	call lado_izquierdo		;4dfc   ; lado_izquierdo(pared_izquierda_v59+1, pared_izquierda_v53)
	ld a,(031cah)		;4dff   ; pared_izquierda_v52
	ld e,a			;4e02   ; Segundo parametro de lado_derecho: pared_izquierda_v52
	ld d,000h		;4e03
	ld hl,(031d4h)		;4e05   ; pared_izquierda_v59
	inc hl			;4e08   ; Primer parametro de lado_derecho: pared_izquierda_v59+1
	call lado_derecho		;4e09   ; lado_derecho(pared_izquierda_v59+1, pared_izquierda_v52)
	ld a,(031cbh)		;4e0c   ; Primer parametro de es_pared: pared_izquierda_v53
	call es_pared		;4e0f   ; r22 = es_pared(pared_izquierda_v53)
	or a			;4e12
	jp nz,pinta_vista_4E1C		;4e13   ; if (r22) a 0x4E1C
	ld hl,(031d4h)		;4e16   ; Primer parametro de esquina_izquierda: pared_izquierda_v59
	call esquina_izquierda		;4e19   ; esquina_izquierda(pared_izquierda_v59, DE)
pinta_vista_4E1C:
	ld a,(031cah)		;4e1c   ; Primer parametro de es_pared: pared_izquierda_v52
	call es_pared		;4e1f   ; r24 = es_pared(pared_izquierda_v52)
	or a			;4e22
	jp nz,pinta_vista_4E4B		;4e23   ; if (r24) a 0x4E4B
	ld hl,(031d4h)		;4e26   ; Primer parametro de esquina_derecha: pared_izquierda_v59
	call esquina_derecha		;4e29   ; r25 = esquina_derecha(pared_izquierda_v59, DE)
	jp pinta_vista_4E4B		;4e2c   ; a 0x4E4B
pinta_vista_4E2F:
	ld a,(031c9h)		;4e2f   ; pared_izquierda_v51
	cp 001h		;4e32
	jp nz,pinta_vista_4E3D		;4e34   ; if (pared_izquierda_v51 != 1) a 0x4E3D
	ld hl,(031d4h)		;4e37   ; Primer parametro de esquina_izquierda: pared_izquierda_v59
	call esquina_izquierda		;4e3a   ; esquina_izquierda(pared_izquierda_v59, DE)
pinta_vista_4E3D:
	ld a,(031c8h)		;4e3d   ; pared_izquierda_v50
	cp 001h		;4e40
	jp nz,pinta_vista_4E4B		;4e42   ; if (pared_izquierda_v50 != 1) a 0x4E4B
	ld hl,(031d4h)		;4e45   ; Primer parametro de esquina_derecha: pared_izquierda_v59
	call esquina_derecha		;4e48   ; esquina_derecha(pared_izquierda_v59, DE)
pinta_vista_4E4B:
	ld hl,(031ceh)		;4e4b   ; pared_izquierda_v56
	ld a,l			;4e4e
	or h			;4e4f
	ret z			;4e50   ; if (pared_izquierda_v56 == 0) vuelve
	ld hl,(004c8h)		;4e51   ; px
	add hl,hl			;4e54
	add hl,hl			;4e55
	add hl,hl			;4e56
	ld e,l			;4e57
	ld d,h			;4e58
	add hl,hl			;4e59
	ld c,l			;4e5a
	ld b,h			;4e5b
	add hl,hl			;4e5c
	add hl,hl			;4e5d
	add hl,de			;4e5e
	add hl,bc			;4e5f
	ld de,004e0h		;4e60
	add hl,de			;4e63
	ex de,hl			;4e64
	ld hl,(004cah)		;4e65   ; py
	add hl,hl			;4e68
	add hl,hl			;4e69
	add hl,hl			;4e6a
	add hl,de			;4e6b
	inc hl			;4e6c
	inc hl			;4e6d
	inc hl			;4e6e
	inc hl			;4e6f
	ld a,(hl)			;4e70
	sub 005h		;4e71
	inc hl			;4e73
	or (hl)			;4e74
	jp nz,pinta_vista_4E7E		;4e75   ; if (v04E4b[py*8+px*88] != 5) a 0x4E7E
	ld hl,00001h		;4e78
	jp ataud_a_la_vista		;4e7b   ; vuelve con ataud_a_la_vista(1)
pinta_vista_4E7E:
	ld hl,(004c8h)		;4e7e   ; px
	add hl,hl			;4e81
	add hl,hl			;4e82
	add hl,hl			;4e83
	ld e,l			;4e84
	ld d,h			;4e85
	add hl,hl			;4e86
	ld c,l			;4e87
	ld b,h			;4e88
	add hl,hl			;4e89
	add hl,hl			;4e8a
	add hl,de			;4e8b
	add hl,bc			;4e8c
	ld de,004e0h		;4e8d
	add hl,de			;4e90
	ex de,hl			;4e91
	ld hl,(004cah)		;4e92   ; py
	add hl,hl			;4e95
	add hl,hl			;4e96
	add hl,hl			;4e97
	add hl,de			;4e98
	inc hl			;4e99
	inc hl			;4e9a
	inc hl			;4e9b
	inc hl			;4e9c
	ld a,(hl)			;4e9d
	sub 004h		;4e9e
	inc hl			;4ea0
	or (hl)			;4ea1
	ret nz			;4ea2   ; if (v04E4b[py*8+px*88] != 4) vuelve
	ld hl,00001h		;4ea3
	jp cofre_a_la_vista		;4ea6   ; vuelve con cofre_a_la_vista(1)
sube_un_piso:
	ld hl,(004dah)		;4ea9   ; nivel_mazmorra
	dec hl			;4eac
	ld (004dah),hl		;4ead   ; nivel_mazmorra--
	ld de,00007h		;4eb0   ; Color: 7
	ld hl,04f8ch		;4eb3   ; Texto: txt_4F8C
	call pon_texto		;4eb6   ; pon_texto(txt_4F8C, 7)
	ld hl,00007h		;4eb9
	push hl			;4ebc   ; Color: 7
	ld c,020h		;4ebd   ; Relleno: 32
	ld de,00002h		;4ebf   ; Cifras: 2
	ld hl,(004dah)		;4ec2   ; Numero: nivel_mazmorra
	call pon_numero		;4ec5   ; pon_numero(nivel_mazmorra, 2, 32, 7)
	pop bc			;4ec8   ; Fuera de la pila: Color
	ld hl,04f93h		;4ec9   ; Mensaje: txt_4F93
	call dice		;4ecc   ; dice(txt_4F93)
	ld hl,(004dah)		;4ecf   ; nivel_mazmorra
	ld a,l			;4ed2
	or h			;4ed3
	jp nz,pinta_vista_4F65		;4ed4   ; if (nivel_mazmorra != 0) a 0x4F65
	ld hl,(004deh)		;4ed7   ; vida_ganada
	ex de,hl			;4eda
	ld hl,(00160h)		;4edb   ; vida
	add hl,de			;4ede
	ex de,hl			;4edf
	ld hl,0270fh		;4ee0   ; pide_disco_del_juego_v25
	call compara_con_signo		;4ee3
	jp nc,pinta_vista_4EF8		;4ee6   ; if (pide_disco_del_juego_v25 >= vida+vida_ganada) a 0x4EF8
	ld de,0270fh		;4ee9   ; pide_disco_del_juego_v25
	ld hl,(00160h)		;4eec   ; vida
	ld a,e			;4eef
	sub l			;4ef0
	ld l,a			;4ef1
	ld a,d			;4ef2
	sbc a,h			;4ef3
	ld h,a			;4ef4
	ld (004deh),hl		;4ef5   ; vida_ganada = pide_disco_del_juego_v25-vida
pinta_vista_4EF8:
	ld hl,(004deh)		;4ef8   ; vida_ganada
	ld a,l			;4efb
	or h			;4efc
	jp z,pinta_vista_4F2D		;4efd   ; if (vida_ganada == 0) a 0x4F2D
	ld hl,00007h		;4f00
	push hl			;4f03   ; Color: 7
	ld c,020h		;4f04   ; Relleno: 32
	ld de,00004h		;4f06   ; Cifras: 4
	ld hl,(004deh)		;4f09   ; Numero: vida_ganada
	call pon_numero		;4f0c   ; pon_numero(vida_ganada, 4, 32, 7)
	pop bc			;4f0f   ; Fuera de la pila: Color
	ld de,00007h		;4f10   ; Color: 7
	ld hl,04f9bh		;4f13   ; Texto: txt_4F9B
	call pon_texto		;4f16   ; pon_texto(txt_4F9B, 7)
	ld hl,04fa4h		;4f19   ; Mensaje: txt_4FA4
	call dice		;4f1c   ; dice(txt_4FA4)
	ld hl,(004deh)		;4f1f   ; vida_ganada
	ex de,hl			;4f22
	ld hl,(00160h)		;4f23   ; vida
	add hl,de			;4f26
	ld (00160h),hl		;4f27   ; vida += vida_ganada
	call pinta_vida		;4f2a   ; pinta_vida()
pinta_vista_4F2D:
	ld hl,00000h		;4f2d
	ld (0048eh),hl		;4f30   ; sitio = 0
	call barra_de_arriba		;4f33   ; barra_de_arriba()
	call barra_de_abajo		;4f36   ; barra_de_abajo()
	call acaba_musica		;4f39   ; acaba_musica()
	ld hl,(004c6h)		;4f3c   ; Que: bufer_musica
	call free		;4f3f   ; free(bufer_musica, DE?)
	call guarda_estado		;4f42   ; guarda_estado()
	call paleta_normal		;4f45   ; paleta_normal()
pinta_vista_4F48:
	ld hl,00000h		;4f48
	push hl			;4f4b   ; Cuarto parametro de execl: 0
	ld hl,04fb4h		;4f4c   ; txt_4FB4
	push hl			;4f4f   ; Tercer parametro de execl: txt_4FB4
	ld hl,(0047eh)		;4f50   ; arg_ficha
	push hl			;4f53   ; Segundo parametro de execl: arg_ficha
	ld hl,04fach		;4f54   ; "out.com"
	push hl			;4f57   ; Primer parametro de execl: txt_4FAC
	call execl		;4f58   ; execl(txt_4FAC, arg_ficha, txt_4FB4, 0)
	pop bc			;4f5b   ; Fuera de la pila: un parametro
	pop bc			;4f5c   ; Fuera de la pila: un parametro
	pop bc			;4f5d   ; Fuera de la pila: un parametro
	pop bc			;4f5e   ; Fuera de la pila: un parametro
	call pide_disco_del_juego		;4f5f   ; r42 = pide_disco_del_juego()
	jp pinta_vista_4F48		;4f62   ; a 0x4F48
pinta_vista_4F65:
	call hace_el_piso		;4f65   ; r43 = hace_el_piso()
	ld hl,(004c8h)		;4f68   ; px
	add hl,hl			;4f6b
	add hl,hl			;4f6c
	add hl,hl			;4f6d
	ld e,l			;4f6e
	ld d,h			;4f6f
	add hl,hl			;4f70
	ld c,l			;4f71
	ld b,h			;4f72
	add hl,hl			;4f73
	add hl,hl			;4f74
	add hl,de			;4f75
	add hl,bc			;4f76
	ld de,004e0h		;4f77
	add hl,de			;4f7a
	ex de,hl			;4f7b
	ld hl,(004cah)		;4f7c   ; py
	add hl,hl			;4f7f
	add hl,hl			;4f80
	add hl,hl			;4f81
	add hl,de			;4f82
	inc hl			;4f83
	inc hl			;4f84
	ld de,0ffffh		;4f85
	ld (hl),e			;4f88
	inc hl			;4f89
	ld (hl),d			;4f8a   ; laberinto+2b[py*8+px*88] = -1
	ret			;4f8b

; ----------------------------------------------------------------------
; DATOS txt_4F8C: "level "
;   0x4f8c..0x4f93  (7 bytes)
DATA_txt_4F8C:
	defb 06ch,065h,076h,065h,06ch,020h,000h	; 4f8c

; ----------------------------------------------------------------------
; DATOS txt_4F93: "ニ ノボッタ"
;   0x4f93..0x4f9b  (8 bytes)
DATA_txt_4F93:
	defb 0c6h,020h,0c9h,0ceh,0deh,0afh,0c0h,000h	; 4f93  . ......

; ----------------------------------------------------------------------
; DATOS txt_4F9B: "ヒットポイント"
;   0x4f9b..0x4fa4  (9 bytes)
DATA_txt_4F9B:
	defb 0cbh,0afh,0c4h,0ceh,0dfh,0b2h,0ddh,0c4h,000h	; 4f9b  .........

; ----------------------------------------------------------------------
; DATOS txt_4FA4: "ヲカイフクシタ"
;   0x4fa4..0x4fac  (8 bytes)
DATA_txt_4FA4:
	defb 0a6h,0b6h,0b2h,0cch,0b8h,0bch,0c0h,000h	; 4fa4  ........

; ----------------------------------------------------------------------
; DATOS txt_4FAC: "out.com"
;   0x4fac..0x4fb4  (8 bytes)
DATA_txt_4FAC:
	defb 06fh,075h,074h,02eh,063h,06fh,06dh,000h	; 4fac  out.com.

; ----------------------------------------------------------------------
; DATOS txt_4FB4: "O"
;   0x4fb4..0x4fb6  (2 bytes)
DATA_txt_4FB4:
	defb 04fh,000h	; 4fb4

; ======================================================================
; CODIGO 0x4fb6..0x4fdf  (41 bytes)
; ======================================================================


baja_un_piso:
	ld hl,(004dah)		;4fb6   ; nivel_mazmorra
	inc hl			;4fb9
	ld (004dah),hl		;4fba   ; nivel_mazmorra++
	ld de,00007h		;4fbd   ; Color: 7
	ld hl,04fdfh		;4fc0   ; Texto: txt_4FDF
	call pon_texto		;4fc3   ; pon_texto(txt_4FDF, 7)
	ld hl,00007h		;4fc6
	push hl			;4fc9   ; Color: 7
	ld c,020h		;4fca   ; Relleno: 32
	ld de,00002h		;4fcc   ; Cifras: 2
	ld hl,(004dah)		;4fcf   ; Numero: nivel_mazmorra
	call pon_numero		;4fd2   ; pon_numero(nivel_mazmorra, 2, 32, 7)
	pop bc			;4fd5   ; Fuera de la pila: Color
	ld hl,04fe6h		;4fd6   ; Mensaje: txt_4FE6
	call dice		;4fd9   ; r3 = dice(txt_4FE6)
	jp hace_el_piso		;4fdc   ; vuelve con hace_el_piso()

; ----------------------------------------------------------------------
; DATOS txt_4FDF: "level "
;   0x4fdf..0x4fe6  (7 bytes)
DATA_txt_4FDF:
	defb 06ch,065h,076h,065h,06ch,020h,000h	; 4fdf

; ----------------------------------------------------------------------
; DATOS txt_4FE6: "ニ オリタ"
;   0x4fe6..0x4fec  (6 bytes)
DATA_txt_4FE6:
	defb 0c6h,020h,0b5h,0d8h,0c0h,000h	; 4fe6

; ======================================================================
; CODIGO 0x4fec..0x52be  (722 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Acierta si azar(1,255) pasa de 56 + 8 x armadura + aguante/2. Quita nivel + clase x clase; por encima de 255, azar(clase + 1, 255).
; El 2 roba un arma, el 9 deshace la armadura, el 16 se come la mitad de la comida.
; OJO: el 21 divide la inteligencia por la mitad dos veces seguidas y suma 5.
; ----------------------------------------------------------------------
ataca_monstruo:
	ld (031f2h),hl		;4fec   ; pared_izquierda_v74 = HL
	ex de,hl			;4fef
	ld (031f0h),hl		;4ff0   ; pared_izquierda_v73 = DE
	ld hl,00001h		;4ff3
	ld (031e8h),hl		;4ff6   ; pared_izquierda_v69 = 1
	ld hl,(004c8h)		;4ff9   ; px
	add hl,hl			;4ffc
	add hl,hl			;4ffd
	add hl,hl			;4ffe
	ld e,l			;4fff
	ld d,h			;5000
	add hl,hl			;5001
	ld c,l			;5002
	ld b,h			;5003
	add hl,hl			;5004
	add hl,hl			;5005
	add hl,de			;5006
	add hl,bc			;5007
	ld de,004e0h		;5008
	add hl,de			;500b
	ex de,hl			;500c
	ld hl,(004cah)		;500d   ; py
	add hl,hl			;5010
	add hl,hl			;5011
	add hl,hl			;5012
	add hl,de			;5013
	ld a,(hl)			;5014
	sub 008h		;5015
	inc hl			;5017
	or (hl)			;5018
	ret z			;5019   ; if (laberintob[py*8+px*88] == 8) vuelve; DE = 1248+px*88
	ld hl,(031f2h)		;501a   ; pared_izquierda_v74
	ex de,hl			;501d
	ld hl,(004c8h)		;501e   ; px
	ld a,l			;5021
	sub e			;5022
	ld l,a			;5023
	ld a,h			;5024
	sbc a,d			;5025
	ld h,a			;5026
	add hl,hl			;5027
	add hl,hl			;5028
	add hl,hl			;5029
	ld e,l			;502a
	ld d,h			;502b
	add hl,hl			;502c
	ld c,l			;502d
	ld b,h			;502e
	add hl,hl			;502f
	add hl,hl			;5030
	add hl,de			;5031
	add hl,bc			;5032
	ld de,004e0h		;5033
	add hl,de			;5036
	ld c,l			;5037
	ld b,h			;5038
	ld hl,(031f0h)		;5039   ; pared_izquierda_v73
	ex de,hl			;503c
	ld hl,(004cah)		;503d   ; py
	ld a,l			;5040
	sub e			;5041
	ld l,a			;5042
	ld a,h			;5043
	sbc a,d			;5044
	ld h,a			;5045
	add hl,hl			;5046
	add hl,hl			;5047
	add hl,hl			;5048
	add hl,bc			;5049
	ld a,(hl)			;504a
	sub 003h		;504b
	inc hl			;504d
	or (hl)			;504e
	jp nz,ataca_monstruo_50B4		;504f   ; DE = pared_izquierda_v73; if (laberintob[(py-DE)*8+(px-pared_izquierda_v74)*88] != 3) a 0x50B4
	ld hl,(004c8h)		;5052   ; px
	add hl,hl			;5055
	add hl,hl			;5056
	add hl,hl			;5057
	ld e,l			;5058
	ld d,h			;5059
	add hl,hl			;505a
	ld c,l			;505b
	ld b,h			;505c
	add hl,hl			;505d
	add hl,hl			;505e
	add hl,de			;505f
	add hl,bc			;5060
	ld de,004e0h		;5061
	add hl,de			;5064
	ex de,hl			;5065
	ld hl,(004cah)		;5066   ; py
	add hl,hl			;5069
	add hl,hl			;506a
	add hl,hl			;506b
	add hl,de			;506c
	ld a,(hl)			;506d
	sub 003h		;506e
	inc hl			;5070
	or (hl)			;5071
	ret z			;5072   ; if (laberintob[py*8+px*88] == 3) vuelve
	ld hl,(004c8h)		;5073   ; px
	add hl,hl			;5076
	add hl,hl			;5077
	add hl,hl			;5078
	ld e,l			;5079
	ld d,h			;507a
	add hl,hl			;507b
	ld c,l			;507c
	ld b,h			;507d
	add hl,hl			;507e
	add hl,hl			;507f
	add hl,de			;5080
	add hl,bc			;5081
	ld de,004e0h		;5082
	add hl,de			;5085
	ex de,hl			;5086
	ld hl,(004cah)		;5087   ; py
	add hl,hl			;508a
	add hl,hl			;508b
	add hl,hl			;508c
	add hl,de			;508d
	ld a,(hl)			;508e
	dec a			;508f
	inc hl			;5090
	or (hl)			;5091
	ret z			;5092   ; if (laberintob[py*8+px*88] == 1) vuelve
	ld hl,(004c8h)		;5093   ; px
	add hl,hl			;5096
	add hl,hl			;5097
	add hl,hl			;5098
	ld e,l			;5099
	ld d,h			;509a
	add hl,hl			;509b
	ld c,l			;509c
	ld b,h			;509d
	add hl,hl			;509e
	add hl,hl			;509f
	add hl,de			;50a0
	add hl,bc			;50a1
	ld de,004e0h		;50a2
	add hl,de			;50a5
	ex de,hl			;50a6
	ld hl,(004cah)		;50a7   ; py
	add hl,hl			;50aa
	add hl,hl			;50ab
	add hl,hl			;50ac
	add hl,de			;50ad
	ld a,(hl)			;50ae
	sub 002h		;50af
	inc hl			;50b1
	or (hl)			;50b2
	ret z			;50b3   ; if (laberintob[py*8+px*88] == 2) vuelve; DE = 1248+px*88
ataca_monstruo_50B4:
	ld hl,(031f2h)		;50b4   ; pared_izquierda_v74
	ex de,hl			;50b7
	ld hl,(004c8h)		;50b8   ; px
	ld a,l			;50bb
	sub e			;50bc
	ld l,a			;50bd
	ld a,h			;50be
	sbc a,d			;50bf
	ld h,a			;50c0
	add hl,hl			;50c1
	add hl,hl			;50c2
	add hl,hl			;50c3
	ld e,l			;50c4
	ld d,h			;50c5
	add hl,hl			;50c6
	ld c,l			;50c7
	ld b,h			;50c8
	add hl,hl			;50c9
	add hl,hl			;50ca
	add hl,de			;50cb
	add hl,bc			;50cc
	ld de,004e0h		;50cd
	add hl,de			;50d0
	ld c,l			;50d1
	ld b,h			;50d2
	ld hl,(031f0h)		;50d3   ; pared_izquierda_v73
	ex de,hl			;50d6
	ld hl,(004cah)		;50d7   ; py
	ld a,l			;50da
	sub e			;50db
	ld l,a			;50dc
	ld a,h			;50dd
	sbc a,d			;50de
	ld h,a			;50df
	add hl,hl			;50e0
	add hl,hl			;50e1
	add hl,hl			;50e2
	add hl,bc			;50e3
	inc hl			;50e4
	inc hl			;50e5
	ld a,(hl)			;50e6
	inc hl			;50e7
	ld h,(hl)			;50e8
	ld l,a			;50e9   ; Primer parametro de dice_monstruo: laberinto+2b[(py-pared_izquierda_v73)*8+(px-pared_izquierda_v74)*88]
	ld (031eeh),hl		;50ea   ; pared_izquierda_v72 = laberinto+2b[(py-pared_izquierda_v73)*8+(px-pared_izquierda_v74)*88]
	call dice_monstruo		;50ed   ; dice_monstruo(laberinto+2b[(py-pared_izquierda_v73)*8+(px-pared_izquierda_v74)*88])
	ld hl,052beh		;50f0   ; Mensaje: txt_52BE
	call dice		;50f3   ; dice(txt_52BE)
	ld hl,00003h		;50f6   ; Ruido: 3
	call suena		;50f9   ; suena(3)
	ld hl,(00166h)		;50fc   ; aguante
	ld de,00002h		;50ff
	call divide		;5102
	ex de,hl			;5105
	ld hl,(00178h)		;5106   ; armadura
	add hl,hl			;5109
	add hl,hl			;510a
	add hl,hl			;510b
	add hl,de			;510c
	ld de,00038h		;510d
	add hl,de			;5110
	ld (031ech),hl		;5111   ; pared_izquierda_v71 = armadura*8+aguante/2+56
	ld de,000ffh		;5114   ; Hasta: 255
	ld hl,00001h		;5117   ; Desde: 1
	call azar		;511a   ; r4 = azar(1, 255)
	ex de,hl			;511d
	ld hl,(031ech)		;511e   ; pared_izquierda_v71
	call compara_con_signo		;5121
	jp c,ataca_monstruo_5136		;5124   ; if (pared_izquierda_v71 < r4) a 0x5136
	ld hl,052c7h		;5127   ; Mensaje: txt_52C7
	call dice		;512a   ; r5 = dice(txt_52C7)
	ld hl,00000h		;512d
	ld (031e8h),hl		;5130   ; pared_izquierda_v69 = 0
	jp ataca_monstruo_5271		;5133   ; a 0x5271
ataca_monstruo_5136:
	ld de,000ffh		;5136   ; Hasta: 255
	ld hl,00001h		;5139   ; Desde: 1
	call azar		;513c   ; azar(1, 255)
	ld (031ech),hl		;513f   ; pared_izquierda_v71 = r6
	ld hl,(031eeh)		;5142   ; pared_izquierda_v72
	ex de,hl			;5145
	ld hl,(031eeh)		;5146   ; pared_izquierda_v72
	call multiplica		;5149
	ex de,hl			;514c
	ld hl,(004dah)		;514d   ; nivel_mazmorra
	add hl,de			;5150
	ld (031eah),hl		;5151   ; pared_izquierda_v70 = nivel_mazmorra+pared_izquierda_v72*pared_izquierda_v72
	ex de,hl			;5154
	ld hl,000ffh		;5155
	call compara_con_signo		;5158
	jp nc,ataca_monstruo_516B		;515b   ; if (255 >= nivel_mazmorra+pared_izquierda_v72*pared_izquierda_v72) a 0x516B
	ld de,000ffh		;515e   ; Hasta: 255
	ld hl,(031eeh)		;5161   ; pared_izquierda_v72
	inc hl			;5164   ; Desde: pared_izquierda_v72+1
	call azar		;5165   ; azar(pared_izquierda_v72+1, 255)
	ld (031eah),hl		;5168   ; pared_izquierda_v70 = r7
ataca_monstruo_516B:
	ld hl,(031eeh)		;516b   ; pared_izquierda_v72
	ld a,l			;516e
	sub 009h		;516f
	or h			;5171
	jp nz,ataca_monstruo_51A3		;5172   ; if (pared_izquierda_v72 != 9) a 0x51A3
	ld hl,(00178h)		;5175   ; armadura
	ld a,l			;5178
	or h			;5179
	jp z,ataca_monstruo_51A3		;517a   ; if (armadura == 0) a 0x51A3
	ld hl,052ceh		;517d   ; Mensaje: txt_52CE
	call dice		;5180   ; dice(txt_52CE)
	ld hl,(00178h)		;5183   ; armadura
	add hl,hl			;5186
	ld de,0019eh		;5187
	add hl,de			;518a
	ld a,(hl)			;518b
	sub 001h		;518c
	ld (hl),a			;518e
	inc hl			;518f
	ld a,(hl)			;5190
	sbc a,000h		;5191
	ld (hl),a			;5193   ; armaduras[armadura]--
	ld hl,00000h		;5194
	ld (00178h),hl		;5197   ; armadura = 0
	ld hl,00000h		;519a
	ld (031e8h),hl		;519d   ; pared_izquierda_v69 = 0
	jp ataca_monstruo_5200		;51a0   ; a 0x5200
ataca_monstruo_51A3:
	ld hl,(031eeh)		;51a3   ; pared_izquierda_v72
	ld a,l			;51a6
	sub 010h		;51a7
	or h			;51a9
	jp nz,ataca_monstruo_51CB		;51aa   ; if (pared_izquierda_v72 != 16) a 0x51CB
	ld hl,052ddh		;51ad   ; Mensaje: txt_52DD
	call dice		;51b0   ; dice(txt_52DD)
	ld hl,(00172h)		;51b3   ; comida
	ld de,00002h		;51b6
	call divide		;51b9
	ld (00172h),hl		;51bc   ; comida = comida/2
	call pinta_comida		;51bf   ; r10 = pinta_comida()
	ld hl,00000h		;51c2
	ld (031e8h),hl		;51c5   ; pared_izquierda_v69 = 0
	jp ataca_monstruo_5200		;51c8   ; a 0x5200
ataca_monstruo_51CB:
	ld hl,(031eeh)		;51cb   ; pared_izquierda_v72
	ld a,l			;51ce
	sub 015h		;51cf
	or h			;51d1
	jp nz,ataca_monstruo_5200		;51d2   ; if (pared_izquierda_v72 != 21) a 0x5200
	ld hl,(031ech)		;51d5   ; pared_izquierda_v71
	ld de,00080h		;51d8
	call compara_con_signo		;51db
	jp nc,ataca_monstruo_5200		;51de   ; if (pared_izquierda_v71 >= 128) a 0x5200
	ld hl,052f2h		;51e1   ; Mensaje: txt_52F2
	call dice		;51e4   ; dice(txt_52F2)
	ld hl,(0016ch)		;51e7   ; inteligencia
	ld de,00002h		;51ea
	call divide		;51ed
	ld (0016ch),hl		;51f0   ; inteligencia = inteligencia/2
	ld de,00005h		;51f3
	add hl,de			;51f6
	ld (0016ch),hl		;51f7   ; inteligencia = inteligencia/2+5
	ld hl,00000h		;51fa
	ld (031e8h),hl		;51fd   ; pared_izquierda_v69 = 0
ataca_monstruo_5200:
	ld hl,(031eeh)		;5200   ; pared_izquierda_v72
	ld a,l			;5203
	sub 002h		;5204
	or h			;5206
	jp nz,ataca_monstruo_5271		;5207   ; if (pared_izquierda_v72 != 2) a 0x5271
	ld bc,00001h		;520a   ; BC = 1
ataca_monstruo_520D:
	ld hl,0000fh		;520d
	call compara_bc_con_signo		;5210
	jp c,ataca_monstruo_5271		;5213   ; if (15 < BC) a 0x5271
	ld l,c			;5216
	ld h,b			;5217
	add hl,hl			;5218
	ld de,001aah		;5219
	add hl,de			;521c
	ld a,(hl)			;521d
	inc hl			;521e
	or (hl)			;521f
	jp z,ataca_monstruo_526D		;5220   ; if (armas[BC] == 0) a 0x526D
	ld hl,(00174h)		;5223   ; arma
	call compara_bc_con_signo		;5226
	jp z,ataca_monstruo_526D		;5229   ; if (arma == BC) a 0x526D
	push bc			;522c   ; Segundo parametro: BC
	ld de,00007h		;522d   ; Color: 7
	ld hl,052fdh		;5230   ; Texto: txt_52FD
	call pon_texto		;5233   ; pon_texto(txt_52FD, 7)
	ld hl,05301h		;5236   ; Mensaje: txt_5301
	call dice		;5239   ; dice(txt_5301, BC)
	pop bc			;523c   ; Fuera de la pila: un parametro
	push bc			;523d
	ld l,c			;523e
	ld h,b			;523f
	add hl,hl			;5240
	ld de,06d62h		;5241   ; "<82>mをmゃmーmおm。mヲmーmクmソmトmノmメmリmたmにmうで"
	add hl,de			;5244
	ld e,(hl)			;5245   ; Texto: nombres_de_armas[BC]
	inc hl			;5246
	ld d,(hl)			;5247
	ex de,hl			;5248
	ld de,00007h		;5249   ; Color: 7
	call pon_texto		;524c   ; pon_texto(nombres_de_armas[BC], 7)
	ld hl,05304h		;524f   ; Mensaje: ""
	call dice		;5252   ; dice("")
	ld hl,05305h		;5255   ; Mensaje: txt_5305
	call dice		;5258   ; dice(txt_5305)
	pop hl			;525b
	add hl,hl			;525c
	ld de,001aah		;525d
	add hl,de			;5260
	ld a,(hl)			;5261
	sub 001h		;5262
	ld (hl),a			;5264
	inc hl			;5265
	ld a,(hl)			;5266
	sbc a,000h		;5267
	ld (hl),a			;5269   ; armas[BC]--
	ld bc,00010h		;526a   ; BC = 16
ataca_monstruo_526D:
	inc bc			;526d
	jp ataca_monstruo_520D		;526e   ; BC = BC+1; a 0x520D
ataca_monstruo_5271:
	ld hl,(031e8h)		;5271   ; pared_izquierda_v69
	ld a,l			;5274
	or h			;5275
	ret z			;5276   ; if (pared_izquierda_v69 == 0) vuelve
	ld hl,00002h		;5277   ; Ruido: 2
	call suena		;527a   ; suena(2)
	ld hl,0530dh		;527d   ; Mensaje: txt_530D
	call dice		;5280   ; dice(txt_530D)
	ld hl,00007h		;5283
	push hl			;5286   ; Color: 7
	ld c,020h		;5287   ; Relleno: 32
	ld de,00003h		;5289   ; Cifras: 3
	ld hl,(031eah)		;528c   ; Numero: pared_izquierda_v70
	call pon_numero		;528f   ; pon_numero(pared_izquierda_v70, 3, 32, 7)
	pop bc			;5292   ; Fuera de la pila: Color
	ld de,00007h		;5293   ; Color: 7
	ld hl,05313h		;5296   ; Texto: txt_5313
	call pon_texto_vuelto		;5299   ; pon_texto_vuelto(txt_5313, 7)
	ld de,00007h		;529c   ; Color: 7
	ld hl,05316h		;529f   ; Texto: txt_5316
	call pon_texto		;52a2   ; pon_texto(txt_5316, 7)
	ld hl,0531dh		;52a5   ; Mensaje: txt_531D
	call dice		;52a8   ; dice(txt_531D)
	ld hl,(031eah)		;52ab   ; pared_izquierda_v70
	ex de,hl			;52ae
	ld hl,(00160h)		;52af   ; vida
	ld a,l			;52b2
	sub e			;52b3
	ld l,a			;52b4
	ld a,h			;52b5
	sbc a,d			;52b6
	ld h,a			;52b7
	ld (00160h),hl		;52b8   ; vida -= pared_izquierda_v70
	jp pinta_vida		;52bb   ; vuelve con pinta_vida()

; ----------------------------------------------------------------------
; DATOS txt_52BE: "ノ コウゲキ!"
;   0x52be..0x52c7  (9 bytes)
DATA_txt_52BE:
	defb 0c9h,020h,0bah,0b3h,0b9h,0deh,0b7h,021h,000h	; 52be  . .....!.

; ----------------------------------------------------------------------
; DATOS txt_52C7: "ハズレタ!"
;   0x52c7..0x52ce  (7 bytes)
DATA_txt_52C7:
	defb 0cah,0bdh,0deh,0dah,0c0h,021h,000h	; 52c7

; ----------------------------------------------------------------------
; DATOS txt_52CE: "ボウグ ガ コワレタ!"
;   0x52ce..0x52dd  (15 bytes)
DATA_txt_52CE:
	defb 0ceh,0deh,0b3h,0b8h,0deh,020h,0b6h,0deh,020h,0bah,0dch,0dah,0c0h,021h,000h	; 52ce  ..... .. ....!.

; ----------------------------------------------------------------------
; DATOS txt_52DD: "グレムリンガ ナニカヲ ヌスンダ!"
;   0x52dd..0x52f2  (21 bytes)
DATA_txt_52DD:
	defb 0b8h,0deh,0dah,0d1h,0d8h,0ddh,0b6h,0deh,020h,0c5h,0c6h,0b6h,0a6h,020h,0c7h,0bdh	; 52dd  ........ .... ..
	defb 0ddh,0c0h,0deh,021h,000h	; 52ed

; ----------------------------------------------------------------------
; DATOS txt_52F2: "シンリ コウゲキ!"
;   0x52f2..0x52fd  (11 bytes)
DATA_txt_52F2:
	defb 0bch,0ddh,0d8h,020h,0bah,0b3h,0b9h,0deh,0b7h,021h,000h	; 52f2  ... .....!.

; ----------------------------------------------------------------------
; DATOS txt_52FD: "シーフ"
;   0x52fd..0x5301  (4 bytes)
DATA_txt_52FD:
	defb 0bch,0b0h,0cch,000h	; 52fd

; ----------------------------------------------------------------------
; DATOS txt_5301: "ガ"
;   0x5301..0x5304  (3 bytes)
DATA_txt_5301:
	defb 0b6h,0deh,000h	; 5301

; ----------------------------------------------------------------------
; DATOS vacio_5304: Un texto vacio: solo pasa de linea
;   0x5304..0x5305  (1 bytes)
DATA_vacio_5304:
	defb 000h	; 5304

; ----------------------------------------------------------------------
; DATOS txt_5305: "ヲ ヌスンダ"
;   0x5305..0x530d  (8 bytes)
DATA_txt_5305:
	defb 0a6h,020h,0c7h,0bdh,0ddh,0c0h,0deh,000h	; 5305  . ......

; ----------------------------------------------------------------------
; DATOS txt_530D: "アタッタ!"
;   0x530d..0x5313  (6 bytes)
DATA_txt_530D:
	defb 0b1h,0c0h,0afh,0c0h,021h,000h	; 530d

; ----------------------------------------------------------------------
; DATOS txt_5313: "ノ "
;   0x5313..0x5316  (3 bytes)
DATA_txt_5313:
	defb 0c9h,020h,000h	; 5313

; ----------------------------------------------------------------------
; DATOS txt_5316: "ダメージ"
;   0x5316..0x531d  (7 bytes)
DATA_txt_5316:
	defb 0c0h,0deh,0d2h,0b0h,0bch,0deh,000h	; 5316

; ----------------------------------------------------------------------
; DATOS txt_531D: "ヲ ウケタ"
;   0x531d..0x5323  (6 bytes)
DATA_txt_531D:
	defb 0a6h,020h,0b3h,0b9h,0c0h,000h	; 531d

; ======================================================================
; CODIGO 0x5323..0x5643  (800 bytes)
; ======================================================================


mueve_monstruo:
	ld (031f8h),hl		;5323   ; pared_izquierda_v77 = HL
	ex de,hl			;5326
	ld (031f6h),hl		;5327   ; pared_izquierda_v76 = DE
	ld l,c			;532a
	ld h,b			;532b
	ld (031f4h),hl		;532c   ; pared_izquierda_v75 = BC
	ex de,hl			;532f
	ld hl,(031f8h)		;5330   ; pared_izquierda_v77
	add hl,de			;5333
	add hl,hl			;5334
	add hl,hl			;5335
	add hl,hl			;5336
	ld e,l			;5337
	ld d,h			;5338
	add hl,hl			;5339
	ld c,l			;533a
	ld b,h			;533b
	add hl,hl			;533c
	add hl,hl			;533d
	add hl,de			;533e
	add hl,bc			;533f
	ld de,004e0h		;5340
	add hl,de			;5343
	ld c,l			;5344
	ld b,h			;5345
	call pila_4		;5346
	ex de,hl			;5349
	ld hl,(031f6h)		;534a   ; pared_izquierda_v76
	add hl,de			;534d
	add hl,hl			;534e
	add hl,hl			;534f
	add hl,hl			;5350
	add hl,bc			;5351
	ld e,(hl)			;5352
	inc hl			;5353
	ld d,(hl)			;5354
	ld a,e			;5355
	dec a			;5356
	or d			;5357
	jp z,mueve_monstruo_543F		;5358   ; DE = laberintob[(pared_izquierda_v76+arg4)*8+(pared_izquierda_v77+BC)*88]; if (DE == 1) a 0x543F
	ld a,e			;535b
	sub 002h		;535c
	or d			;535e
	jp z,mueve_monstruo_543F		;535f   ; if (DE == 2) a 0x543F
	ld a,e			;5362
	sub 008h		;5363
	or d			;5365
	jp z,mueve_monstruo_543F		;5366   ; if (DE == 8) a 0x543F
	ld hl,(031f4h)		;5369   ; pared_izquierda_v75
	ex de,hl			;536c
	ld hl,(031f8h)		;536d   ; pared_izquierda_v77
	add hl,de			;5370
	add hl,hl			;5371
	add hl,hl			;5372
	add hl,hl			;5373
	ld e,l			;5374
	ld d,h			;5375
	add hl,hl			;5376
	ld c,l			;5377
	ld b,h			;5378
	add hl,hl			;5379
	add hl,hl			;537a
	add hl,de			;537b
	add hl,bc			;537c
	ld de,004e0h		;537d
	add hl,de			;5380
	ld c,l			;5381
	ld b,h			;5382
	call pila_4		;5383
	ex de,hl			;5386
	ld hl,(031f6h)		;5387   ; pared_izquierda_v76
	add hl,de			;538a
	add hl,hl			;538b
	add hl,hl			;538c
	add hl,hl			;538d
	add hl,bc			;538e
	inc hl			;538f
	inc hl			;5390
	ld a,(hl)			;5391
	inc hl			;5392
	and (hl)			;5393
	inc a			;5394
	jp nz,mueve_monstruo_543F		;5395   ; if (laberinto+2b[(pared_izquierda_v76+arg4)*8+(pared_izquierda_v77+pared_izquierda_v75)*88] != -1) a 0x543F
	ld hl,(031f8h)		;5398   ; pared_izquierda_v77
	add hl,hl			;539b
	add hl,hl			;539c
	add hl,hl			;539d
	ld e,l			;539e
	ld d,h			;539f
	add hl,hl			;53a0
	ld c,l			;53a1
	ld b,h			;53a2
	add hl,hl			;53a3
	add hl,hl			;53a4
	add hl,de			;53a5
	add hl,bc			;53a6
	ld de,004e0h		;53a7
	add hl,de			;53aa
	ex de,hl			;53ab
	ld hl,(031f6h)		;53ac   ; pared_izquierda_v76
	add hl,hl			;53af
	add hl,hl			;53b0
	add hl,hl			;53b1
	add hl,de			;53b2
	inc hl			;53b3
	inc hl			;53b4
	ld e,(hl)			;53b5
	inc hl			;53b6
	ld d,(hl)			;53b7
	push de			;53b8
	ld hl,(031f4h)		;53b9   ; pared_izquierda_v75
	ex de,hl			;53bc
	ld hl,(031f8h)		;53bd   ; pared_izquierda_v77
	add hl,de			;53c0
	add hl,hl			;53c1
	add hl,hl			;53c2
	add hl,hl			;53c3
	ld e,l			;53c4
	ld d,h			;53c5
	add hl,hl			;53c6
	ld c,l			;53c7
	ld b,h			;53c8
	add hl,hl			;53c9
	add hl,hl			;53ca
	add hl,de			;53cb
	add hl,bc			;53cc
	ld de,004e0h		;53cd
	add hl,de			;53d0
	ld c,l			;53d1
	ld b,h			;53d2
	call pila_6		;53d3
	ex de,hl			;53d6
	ld hl,(031f6h)		;53d7   ; pared_izquierda_v76
	add hl,de			;53da
	add hl,hl			;53db
	add hl,hl			;53dc
	add hl,hl			;53dd
	add hl,bc			;53de
	inc hl			;53df
	inc hl			;53e0
	pop de			;53e1
	ld (hl),e			;53e2
	inc hl			;53e3
	ld (hl),d			;53e4   ; laberinto+2b[(pared_izquierda_v76+arg4)*8+(pared_izquierda_v77+pared_izquierda_v75)*88] = laberinto+2b[pared_izquierda_v76*8+pared_izquierda_v77*88]
	ld hl,(031f8h)		;53e5   ; pared_izquierda_v77
	add hl,hl			;53e8
	add hl,hl			;53e9
	add hl,hl			;53ea
	ld e,l			;53eb
	ld d,h			;53ec
	add hl,hl			;53ed
	ld c,l			;53ee
	ld b,h			;53ef
	add hl,hl			;53f0
	add hl,hl			;53f1
	add hl,de			;53f2
	add hl,bc			;53f3
	ld de,004e0h		;53f4
	add hl,de			;53f7
	ex de,hl			;53f8
	ld hl,(031f6h)		;53f9   ; pared_izquierda_v76
	add hl,hl			;53fc
	add hl,hl			;53fd
	add hl,hl			;53fe
	add hl,de			;53ff
	inc hl			;5400
	inc hl			;5401
	ld de,0ffffh		;5402
	ld (hl),e			;5405
	inc hl			;5406
	ld (hl),d			;5407   ; laberinto+2b[pared_izquierda_v76*8+pared_izquierda_v77*88] = -1
	ld hl,(031f4h)		;5408   ; pared_izquierda_v75
	ex de,hl			;540b
	ld hl,(031f8h)		;540c   ; pared_izquierda_v77
	add hl,de			;540f
	add hl,hl			;5410
	add hl,hl			;5411
	add hl,hl			;5412
	ld e,l			;5413
	ld d,h			;5414
	add hl,hl			;5415
	ld c,l			;5416
	ld b,h			;5417
	add hl,hl			;5418
	add hl,hl			;5419
	add hl,de			;541a
	add hl,bc			;541b
	ld de,004e0h		;541c
	add hl,de			;541f
	ld c,l			;5420
	ld b,h			;5421
	call pila_4		;5422
	ex de,hl			;5425
	ld hl,(031f6h)		;5426   ; pared_izquierda_v76
	add hl,de			;5429
	add hl,hl			;542a
	add hl,hl			;542b
	add hl,hl			;542c
	add hl,bc			;542d
	inc hl			;542e
	inc hl			;542f
	inc hl			;5430
	inc hl			;5431
	ld a,(hl)			;5432
	add a,0e8h		;5433
	ld (hl),a			;5435
	inc hl			;5436
	ld a,(hl)			;5437
	adc a,003h		;5438
	ld (hl),a			;543a   ; v04E4b[(pared_izquierda_v76+arg4)*8+(pared_izquierda_v77+pared_izquierda_v75)*88] += 1000
	ld hl,00001h		;543b
	ret			;543e   ; vuelve con 1
mueve_monstruo_543F:
	ld hl,00000h		;543f
	ret			;5442   ; vuelve con 0
turno_de_los_monstruos:
	ld hl,00000h		;5443
	ld (031fah),hl		;5446   ; pared_izquierda_v78 = 0
	ld hl,00001h		;5449
	ld (03200h),hl		;544c   ; pared_izquierda_v81 = 1
turno_de_los_monstruos_544F:
	ld hl,(03200h)		;544f   ; pared_izquierda_v81
	ex de,hl			;5452
	ld hl,00009h		;5453
	call compara_con_signo		;5456
	jp c,turno_de_los_monstruos_559D		;5459   ; DE = pared_izquierda_v81; if (9 < DE) a 0x559D
	ld hl,00001h		;545c
	ld (031feh),hl		;545f   ; pared_izquierda_v80 = 1
turno_de_los_monstruos_5462:
	ld hl,(031feh)		;5462   ; pared_izquierda_v80
	ex de,hl			;5465
	ld hl,00009h		;5466
	call compara_con_signo		;5469
	jp c,turno_de_los_monstruos_5593		;546c   ; DE = pared_izquierda_v80; if (9 < DE) a 0x5593
	ld hl,(03200h)		;546f   ; pared_izquierda_v81
	add hl,hl			;5472
	add hl,hl			;5473
	add hl,hl			;5474
	ld e,l			;5475
	ld d,h			;5476
	add hl,hl			;5477
	ld c,l			;5478
	ld b,h			;5479
	add hl,hl			;547a
	add hl,hl			;547b
	add hl,de			;547c
	add hl,bc			;547d
	ld de,004e0h		;547e
	add hl,de			;5481
	ex de,hl			;5482
	ld hl,(031feh)		;5483   ; pared_izquierda_v80
	add hl,hl			;5486
	add hl,hl			;5487
	add hl,hl			;5488
	add hl,de			;5489
	inc hl			;548a
	inc hl			;548b
	ld a,(hl)			;548c
	inc hl			;548d
	and (hl)			;548e
	inc a			;548f
	jp z,turno_de_los_monstruos_556F		;5490   ; DE = 1248+pared_izquierda_v81*88; if (laberinto+2b[pared_izquierda_v80*8+pared_izquierda_v81*88] == -1) a 0x556F
	ld hl,(03200h)		;5493   ; pared_izquierda_v81
	add hl,hl			;5496
	add hl,hl			;5497
	add hl,hl			;5498
	ld e,l			;5499
	ld d,h			;549a
	add hl,hl			;549b
	ld c,l			;549c
	ld b,h			;549d
	add hl,hl			;549e
	add hl,hl			;549f
	add hl,de			;54a0
	add hl,bc			;54a1
	ld de,004e0h		;54a2
	add hl,de			;54a5
	ex de,hl			;54a6
	ld hl,(031feh)		;54a7   ; pared_izquierda_v80
	add hl,hl			;54aa
	add hl,hl			;54ab
	add hl,hl			;54ac
	add hl,de			;54ad
	inc hl			;54ae
	inc hl			;54af
	inc hl			;54b0
	inc hl			;54b1
	ld e,(hl)			;54b2
	inc hl			;54b3
	ld d,(hl)			;54b4
	ex de,hl			;54b5
	ld de,003e7h		;54b6
	call compara_con_signo		;54b9
	jp nc,turno_de_los_monstruos_556F		;54bc   ; DE = 999; if (v04E4b[pared_izquierda_v80*8+pared_izquierda_v81*88] >= 999) a 0x556F
	ld hl,(03200h)		;54bf   ; pared_izquierda_v81
	ex de,hl			;54c2
	ld hl,(004c8h)		;54c3   ; px
	ld a,l			;54c6
	sub e			;54c7
	ld l,a			;54c8
	ld a,h			;54c9
	sbc a,d			;54ca
	ld h,a			;54cb
	ld c,l			;54cc
	ld b,h			;54cd
	ld hl,(031feh)		;54ce   ; pared_izquierda_v80
	ex de,hl			;54d1
	ld hl,(004cah)		;54d2   ; py
	ld a,l			;54d5
	sub e			;54d6
	ld l,a			;54d7
	ld a,h			;54d8
	sbc a,d			;54d9
	ld h,a			;54da
	ld (031fch),hl		;54db   ; pared_izquierda_v79 = py-pared_izquierda_v80
	inc b			;54de
	dec b			;54df
	jp p,turno_de_los_monstruos_54ED		;54e0   ; BC = px-pared_izquierda_v81; if (ho(px-pared_izquierda_v81) >= 0) a 0x54ED
	ld a,c			;54e3
	cpl			;54e4
	ld e,a			;54e5
	ld a,b			;54e6
	cpl			;54e7
	ld d,a			;54e8
	inc de			;54e9
	jp turno_de_los_monstruos_54EF		;54ea   ; DE = (BC^-1)+1; a 0x54EF
turno_de_los_monstruos_54ED:
	ld e,c			;54ed
	ld d,b			;54ee   ; DE = BC
turno_de_los_monstruos_54EF:
	ld hl,(031fch)		;54ef   ; pared_izquierda_v79
	inc h			;54f2
	dec h			;54f3
	jp p,turno_de_los_monstruos_5504		;54f4   ; if (pared_izquierda_v79 >= 0) a 0x5504
	ld hl,(031fch)		;54f7   ; pared_izquierda_v79
	ld a,l			;54fa
	cpl			;54fb
	ld l,a			;54fc
	ld a,h			;54fd
	cpl			;54fe
	ld h,a			;54ff
	inc hl			;5500
	jp turno_de_los_monstruos_5507		;5501   ; HL = (pared_izquierda_v79^-1)+1; a 0x5507
turno_de_los_monstruos_5504:
	ld hl,(031fch)		;5504   ; HL = pared_izquierda_v79
turno_de_los_monstruos_5507:
	add hl,de			;5507
	ld a,l			;5508
	dec a			;5509
	or h			;550a
	jp nz,turno_de_los_monstruos_551A		;550b   ; HL = HL+DE; if (HL != 1) a 0x551A
	ld hl,(031fch)		;550e   ; Segundo parametro de ataca_monstruo: pared_izquierda_v79
	ex de,hl			;5511
	ld l,c			;5512   ; Primer parametro de ataca_monstruo: BC
	ld h,b			;5513
	call ataca_monstruo		;5514   ; r1 = ataca_monstruo(BC, pared_izquierda_v79)
	jp turno_de_los_monstruos_556F		;5517   ; a 0x556F
turno_de_los_monstruos_551A:
	ld de,00007h		;551a
	call compara_con_signo		;551d
	jp nc,turno_de_los_monstruos_556F		;5520   ; DE = 7; if (HL >= 7) a 0x556F
	ld l,c			;5523   ; Primer parametro de signo: BC
	ld h,b			;5524
	call signo		;5525   ; r2 = signo(BC, DE)
	push hl			;5528
	ld hl,(031fch)		;5529   ; Primer parametro de signo: pared_izquierda_v79
	call signo		;552c   ; signo(pared_izquierda_v79, DE?)
	ld (031fch),hl		;552f   ; pared_izquierda_v79 = r3
	pop bc			;5532
	ld a,c			;5533
	or b			;5534
	jp z,turno_de_los_monstruos_554A		;5535   ; BC = r2; if (BC == 0) a 0x554A
	ld hl,00000h		;5538
	push hl			;553b   ; Cuarto parametro de mueve_monstruo: 0
	ld hl,(031feh)		;553c   ; Segundo parametro de mueve_monstruo: pared_izquierda_v80
	ex de,hl			;553f
	ld hl,(03200h)		;5540   ; Primer parametro de mueve_monstruo: pared_izquierda_v81
	call mueve_monstruo		;5543   ; mueve_monstruo(pared_izquierda_v81, pared_izquierda_v80, BC, 0)
	pop bc			;5546   ; Fuera de la pila: un parametro
	ld (031fah),hl		;5547   ; pared_izquierda_v78 = r4
turno_de_los_monstruos_554A:
	ld hl,(031fah)		;554a   ; pared_izquierda_v78
	ld a,l			;554d
	or h			;554e
	jp nz,turno_de_los_monstruos_556F		;554f   ; if (pared_izquierda_v78 != 0) a 0x556F
	ld hl,(031fch)		;5552   ; pared_izquierda_v79
	ld a,l			;5555
	or h			;5556
	jp z,turno_de_los_monstruos_556F		;5557   ; if (pared_izquierda_v79 == 0) a 0x556F
	ld hl,(031fch)		;555a   ; pared_izquierda_v79
	push hl			;555d   ; Cuarto parametro de mueve_monstruo: pared_izquierda_v79
	ld bc,00000h		;555e   ; Tercer parametro de mueve_monstruo: 0
	ld hl,(031feh)		;5561   ; Segundo parametro de mueve_monstruo: pared_izquierda_v80
	ex de,hl			;5564
	ld hl,(03200h)		;5565   ; Primer parametro de mueve_monstruo: pared_izquierda_v81
	call mueve_monstruo		;5568   ; mueve_monstruo(pared_izquierda_v81, pared_izquierda_v80, 0, pared_izquierda_v79)
	pop bc			;556b   ; Fuera de la pila: un parametro
	ld (031fah),hl		;556c   ; pared_izquierda_v78 = r5
turno_de_los_monstruos_556F:
	ld hl,(00160h)		;556f   ; vida
	ex de,hl			;5572
	ld hl,00000h		;5573
	call compara_con_signo		;5576
	jp nc,turno_de_los_monstruos_5593		;5579   ; DE = vida; if (0 >= DE) a 0x5593
	ld hl,(00172h)		;557c   ; comida
	ex de,hl			;557f
	ld hl,00000h		;5580
	call compara_con_signo		;5583
	jp nc,turno_de_los_monstruos_5593		;5586   ; DE = comida; if (0 >= DE) a 0x5593
	ld hl,(031feh)		;5589   ; pared_izquierda_v80
	inc hl			;558c
	ld (031feh),hl		;558d   ; pared_izquierda_v80++
	jp turno_de_los_monstruos_5462		;5590   ; a 0x5462
turno_de_los_monstruos_5593:
	ld hl,(03200h)		;5593   ; pared_izquierda_v81
	inc hl			;5596
	ld (03200h),hl		;5597   ; pared_izquierda_v81++
	jp turno_de_los_monstruos_544F		;559a   ; a 0x544F
turno_de_los_monstruos_559D:
	ld hl,00001h		;559d
	ld (03200h),hl		;55a0   ; pared_izquierda_v81 = 1
turno_de_los_monstruos_55A3:
	ld hl,(03200h)		;55a3   ; pared_izquierda_v81
	ex de,hl			;55a6
	ld hl,00009h		;55a7
	call compara_con_signo		;55aa
	ret c			;55ad   ; if (9 < pared_izquierda_v81) vuelve; DE = pared_izquierda_v81
	ld hl,00001h		;55ae
	ld (031feh),hl		;55b1   ; pared_izquierda_v80 = 1
turno_de_los_monstruos_55B4:
	ld hl,(031feh)		;55b4   ; pared_izquierda_v80
	ex de,hl			;55b7
	ld hl,00009h		;55b8
	call compara_con_signo		;55bb
	jp c,turno_de_los_monstruos_561E		;55be   ; DE = pared_izquierda_v80; if (9 < DE) a 0x561E
	ld hl,(03200h)		;55c1   ; pared_izquierda_v81
	add hl,hl			;55c4
	add hl,hl			;55c5
	add hl,hl			;55c6
	ld e,l			;55c7
	ld d,h			;55c8
	add hl,hl			;55c9
	ld c,l			;55ca
	ld b,h			;55cb
	add hl,hl			;55cc
	add hl,hl			;55cd
	add hl,de			;55ce
	add hl,bc			;55cf
	ld de,004e0h		;55d0
	add hl,de			;55d3
	ex de,hl			;55d4
	ld hl,(031feh)		;55d5   ; pared_izquierda_v80
	add hl,hl			;55d8
	add hl,hl			;55d9
	add hl,hl			;55da
	add hl,de			;55db
	inc hl			;55dc
	inc hl			;55dd
	inc hl			;55de
	inc hl			;55df
	ld e,(hl)			;55e0
	inc hl			;55e1
	ld d,(hl)			;55e2
	ld hl,003e7h		;55e3
	call compara_con_signo		;55e6
	jp nc,turno_de_los_monstruos_5614		;55e9   ; DE = v04E4b[pared_izquierda_v80*8+pared_izquierda_v81*88]; if (999 >= DE) a 0x5614
	ld hl,(03200h)		;55ec   ; pared_izquierda_v81
	add hl,hl			;55ef
	add hl,hl			;55f0
	add hl,hl			;55f1
	ld e,l			;55f2
	ld d,h			;55f3
	add hl,hl			;55f4
	ld c,l			;55f5
	ld b,h			;55f6
	add hl,hl			;55f7
	add hl,hl			;55f8
	add hl,de			;55f9
	add hl,bc			;55fa
	ld de,004e0h		;55fb
	add hl,de			;55fe
	ex de,hl			;55ff
	ld hl,(031feh)		;5600   ; pared_izquierda_v80
	add hl,hl			;5603
	add hl,hl			;5604
	add hl,hl			;5605
	add hl,de			;5606
	inc hl			;5607
	inc hl			;5608
	inc hl			;5609
	inc hl			;560a
	ld a,(hl)			;560b
	sub 0e8h		;560c
	ld (hl),a			;560e
	inc hl			;560f
	ld a,(hl)			;5610
	sbc a,003h		;5611
	ld (hl),a			;5613   ; v04E4b[pared_izquierda_v80*8+pared_izquierda_v81*88] -= 1000; DE = 1248+pared_izquierda_v81*88
turno_de_los_monstruos_5614:
	ld hl,(031feh)		;5614   ; pared_izquierda_v80
	inc hl			;5617
	ld (031feh),hl		;5618   ; pared_izquierda_v80++
	jp turno_de_los_monstruos_55B4		;561b   ; a 0x55B4
turno_de_los_monstruos_561E:
	ld hl,(03200h)		;561e   ; pared_izquierda_v81
	inc hl			;5621
	ld (03200h),hl		;5622   ; pared_izquierda_v81++
	jp turno_de_los_monstruos_55A3		;5625   ; a 0x55A3
empieza_mazmorra:
	ld hl,00001h		;5628
	ld (004cah),hl		;562b   ; py = 1
	ld (004c8h),hl		;562e   ; px = 1
	ld (004dah),hl		;5631   ; nivel_mazmorra = 1
	ld hl,00004h		;5634
	ld (004dch),hl		;5637   ; rumbo = 4
	ld hl,00000h		;563a
	ld (004deh),hl		;563d   ; vida_ganada = 0
	jp hace_el_piso		;5640   ; vuelve con hace_el_piso()

; ----------------------------------------------------------------------
; DATOS mira_mision_v1: Variable de mira_mision
;   0x5643..0x5645  (2 bytes)
DATA_mira_mision_v1:
	defb 000h,000h	; 5643

; ----------------------------------------------------------------------
; DATOS mira_mision_v2: Variable de mira_mision
;   0x5645..0x5647  (2 bytes)
DATA_mira_mision_v2:
	defb 000h,000h	; 5645

; ----------------------------------------------------------------------
; DATOS mira_mision_v3: Variable de mira_mision
;   0x5647..0x5649  (2 bytes)
DATA_mira_mision_v3:
	defb 000h,000h	; 5647

; ----------------------------------------------------------------------
; DATOS mira_mision_v4: Variable de mira_mision
;   0x5649..0x564b  (2 bytes)
DATA_mira_mision_v4:
	defb 000h,000h	; 5649

; ----------------------------------------------------------------------
; DATOS mira_mision_v5: Variable de mira_mision
;   0x564b..0x564d  (2 bytes)
DATA_mira_mision_v5:
	defb 000h,000h	; 564b

; ----------------------------------------------------------------------
; DATOS mira_mision_v6: Variable de mira_mision
;   0x564d..0x564f  (2 bytes)
DATA_mira_mision_v6:
	defb 000h,000h	; 564d

; ----------------------------------------------------------------------
; DATOS mira_mision_v7: Variable de mira_mision
;   0x564f..0x5651  (2 bytes)
DATA_mira_mision_v7:
	defb 000h,000h	; 564f

; ----------------------------------------------------------------------
; DATOS mira_mision_v8: Variable de mira_mision
;   0x5651..0x5653  (2 bytes)
DATA_mira_mision_v8:
	defb 000h,000h	; 5651

; ----------------------------------------------------------------------
; DATOS mira_mision_v9: Variable de mira_mision
;   0x5653..0x5655  (2 bytes)
DATA_mira_mision_v9:
	defb 000h,000h	; 5653

; ----------------------------------------------------------------------
; DATOS mira_mision_v10: Variable de mira_mision
;   0x5655..0x5657  (2 bytes)
DATA_mira_mision_v10:
	defb 000h,000h	; 5655

; ----------------------------------------------------------------------
; DATOS mira_mision_v11: Variable de mira_mision
;   0x5657..0x5659  (2 bytes)
DATA_mira_mision_v11:
	defb 000h,000h	; 5657

; ----------------------------------------------------------------------
; DATOS mira_mision_v12: Variable de mira_mision
;   0x5659..0x565b  (2 bytes)
DATA_mira_mision_v12:
	defb 000h,000h	; 5659

; ----------------------------------------------------------------------
; DATOS mira_mision_v13: Variable de mira_mision
;   0x565b..0x565d  (2 bytes)
DATA_mira_mision_v13:
	defb 000h,000h	; 565b

; ----------------------------------------------------------------------
; DATOS mira_mision_v14: Variable de mira_mision
;   0x565d..0x565f  (2 bytes)
DATA_mira_mision_v14:
	defb 000h,000h	; 565d

; ----------------------------------------------------------------------
; DATOS mira_mision_v15: Variable de mira_mision
;   0x565f..0x5661  (2 bytes)
DATA_mira_mision_v15:
	defb 000h,000h	; 565f

; ----------------------------------------------------------------------
; DATOS mira_mision_v16: Variable de mira_mision
;   0x5661..0x5663  (2 bytes)
DATA_mira_mision_v16:
	defb 000h,000h	; 5661

; ----------------------------------------------------------------------
; DATOS mira_mision_v17: Variable de mira_mision
;   0x5663..0x5665  (2 bytes)
DATA_mira_mision_v17:
	defb 000h,000h	; 5663

; ----------------------------------------------------------------------
; DATOS mira_mision_v18: Variable de mira_mision
;   0x5665..0x5667  (2 bytes)
DATA_mira_mision_v18:
	defb 000h,000h	; 5665

; ----------------------------------------------------------------------
; DATOS mira_mision_v19: Variable de mira_mision
;   0x5667..0x5669  (2 bytes)
DATA_mira_mision_v19:
	defb 000h,000h	; 5667

; ----------------------------------------------------------------------
; DATOS mira_mision_v20: Variable de mira_mision
;   0x5669..0x566b  (2 bytes)
DATA_mira_mision_v20:
	defb 000h,000h	; 5669

; ----------------------------------------------------------------------
; DATOS mira_mision_v21: Variable de mira_mision
;   0x566b..0x566d  (2 bytes)
DATA_mira_mision_v21:
	defb 000h,000h	; 566b

; ----------------------------------------------------------------------
; DATOS mira_mision_v22: Variable de mira_mision
;   0x566d..0x566f  (2 bytes)
DATA_mira_mision_v22:
	defb 000h,000h	; 566d

; ----------------------------------------------------------------------
; DATOS mira_mision_v23: Variable de mira_mision
;   0x566f..0x5671  (2 bytes)
DATA_mira_mision_v23:
	defb 000h,000h	; 566f

; ----------------------------------------------------------------------
; DATOS mira_mision_v24: Variable de mira_mision
;   0x5671..0x5673  (2 bytes)
DATA_mira_mision_v24:
	defb 000h,000h	; 5671

; ----------------------------------------------------------------------
; DATOS mira_mision_v25: Variable de mira_mision
;   0x5673..0x5675  (2 bytes)
DATA_mira_mision_v25:
	defb 000h,000h	; 5673

; ======================================================================
; CODIGO 0x5675..0x5aca  (1109 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; 9 cubo gelatinoso, 14 carrion creeper, 19 lich y 24 balron: los cuatro que piden los reyes pares.
; ----------------------------------------------------------------------
mira_mision:		; Si el vencido es el que pidio algun rey
	ld a,l			;5675
	sub 009h		;5676
	or h			;5678
	jp z,mira_mision_5694		;5679   ; if (HL == 9) a 0x5694
	ld a,l			;567c
	sub 00eh		;567d
	or h			;567f
	jp z,mira_mision_569A		;5680   ; if (HL == 14) a 0x569A
	ld a,l			;5683
	sub 013h		;5684
	or h			;5686
	jp z,mira_mision_56A0		;5687   ; if (HL == 19) a 0x56A0
	ld a,l			;568a
	sub 018h		;568b
	or h			;568d
	jp z,mira_mision_56A6		;568e   ; if (HL == 24) a 0x56A6
	jp mira_mision_56AC		;5691   ; a 0x56AC
mira_mision_5694:
	ld de,00002h		;5694
	jp mira_mision_56AF		;5697   ; DE = 2; a 0x56AF
mira_mision_569A:
	ld de,00004h		;569a
	jp mira_mision_56AF		;569d   ; DE = 4; a 0x56AF
mira_mision_56A0:
	ld de,00006h		;56a0
	jp mira_mision_56AF		;56a3   ; DE = 6; a 0x56AF
mira_mision_56A6:
	ld de,00008h		;56a6
	jp mira_mision_56AF		;56a9   ; DE = 8; a 0x56AF
mira_mision_56AC:
	ld de,00000h		;56ac   ; DE = 0
mira_mision_56AF:
	ld a,e			;56af
	or d			;56b0
	ret z			;56b1   ; if (DE == 0) vuelve
	ld hl,00008h		;56b2
	ld a,l			;56b5
	sub e			;56b6
	ld l,a			;56b7
	ld a,h			;56b8
	sbc a,d			;56b9
	ld h,a			;56ba
	jp cumple_mision		;56bb   ; vuelve con cumple_mision(8-DE)
a_que_distancia:
	ld (0564dh),hl		;56be   ; mira_mision_v6 = HL
	ld hl,00000h		;56c1
	ld (0564bh),hl		;56c4   ; mira_mision_v5 = 0
	call delante_x		;56c7   ; delante_x()
	ld (05649h),hl		;56ca   ; mira_mision_v4 = r1
	call delante_y		;56cd   ; delante_y()
	ld (05647h),hl		;56d0   ; mira_mision_v3 = r2
a_que_distancia_56D3:
	ld hl,(0564bh)		;56d3   ; mira_mision_v5
	inc hl			;56d6
	ld (0564bh),hl		;56d7   ; mira_mision_v5++
	ld hl,(05649h)		;56da   ; mira_mision_v4
	ex de,hl			;56dd
	ld hl,(0564bh)		;56de   ; mira_mision_v5
	call multiplica		;56e1
	push hl			;56e4
	ld hl,(05647h)		;56e5   ; mira_mision_v3
	ex de,hl			;56e8
	ld hl,(0564bh)		;56e9   ; mira_mision_v5
	call multiplica		;56ec
	ld (05645h),hl		;56ef   ; mira_mision_v2 = mira_mision_v3*mira_mision_v5
	pop de			;56f2
	push de			;56f3
	ld hl,(004c8h)		;56f4   ; px
	add hl,de			;56f7
	add hl,hl			;56f8
	add hl,hl			;56f9
	add hl,hl			;56fa
	ld e,l			;56fb
	ld d,h			;56fc
	add hl,hl			;56fd
	ld c,l			;56fe
	ld b,h			;56ff
	add hl,hl			;5700
	add hl,hl			;5701
	add hl,de			;5702
	add hl,bc			;5703
	ld de,004e0h		;5704
	add hl,de			;5707
	ld c,l			;5708
	ld b,h			;5709
	ld hl,(05645h)		;570a   ; mira_mision_v2
	ex de,hl			;570d
	ld hl,(004cah)		;570e   ; py
	add hl,de			;5711
	add hl,hl			;5712
	add hl,hl			;5713
	add hl,hl			;5714
	add hl,bc			;5715
	ld a,(hl)			;5716
	inc hl			;5717
	ld h,(hl)			;5718
	ld l,a			;5719
	ld (05643h),hl		;571a   ; mira_mision_v1 = laberintob[(py+mira_mision_v2)*8+(px+mira_mision_v4*mira_mision_v5)*88]
	pop de			;571d
	ld hl,(004c8h)		;571e   ; px
	add hl,de			;5721
	add hl,hl			;5722
	add hl,hl			;5723
	add hl,hl			;5724
	ld e,l			;5725
	ld d,h			;5726
	add hl,hl			;5727
	ld c,l			;5728
	ld b,h			;5729
	add hl,hl			;572a
	add hl,hl			;572b
	add hl,de			;572c
	add hl,bc			;572d
	ld de,004e0h		;572e
	add hl,de			;5731
	ld c,l			;5732
	ld b,h			;5733
	ld hl,(05645h)		;5734   ; mira_mision_v2
	ex de,hl			;5737
	ld hl,(004cah)		;5738   ; py
	add hl,de			;573b
	add hl,hl			;573c
	add hl,hl			;573d
	add hl,hl			;573e
	add hl,bc			;573f
	inc hl			;5740
	inc hl			;5741
	ld c,(hl)			;5742
	inc hl			;5743
	ld b,(hl)			;5744
	ld hl,(0564dh)		;5745   ; mira_mision_v6
	ex de,hl			;5748
	ld hl,(0564bh)		;5749   ; mira_mision_v5
	call compara_con_signo		;574c
	jp nc,a_que_distancia_577F		;574f   ; DE = mira_mision_v6; BC = laberinto+2b[(py+mira_mision_v2)*8+(px+mira_mision_v4*mira_mision_v5)*88]; if (mira_mision_v5 >= DE) a 0x577F
	ld a,c			;5752
	and b			;5753
	inc a			;5754
	jp nz,a_que_distancia_577F		;5755   ; if (BC != -1) a 0x577F
	ld hl,(05643h)		;5758   ; mira_mision_v1
	ld a,l			;575b
	dec a			;575c
	or h			;575d
	jp z,a_que_distancia_577F		;575e   ; if (mira_mision_v1 == 1) a 0x577F
	ld hl,(05643h)		;5761   ; mira_mision_v1
	ld a,l			;5764
	sub 002h		;5765
	or h			;5767
	jp z,a_que_distancia_577F		;5768   ; if (mira_mision_v1 == 2) a 0x577F
	ld hl,(05643h)		;576b   ; mira_mision_v1
	ld a,l			;576e
	sub 008h		;576f
	or h			;5771
	jp z,a_que_distancia_577F		;5772   ; if (mira_mision_v1 == 8) a 0x577F
	ld hl,(05643h)		;5775   ; mira_mision_v1
	ld a,l			;5778
	sub 003h		;5779
	or h			;577b
	jp nz,a_que_distancia_56D3		;577c   ; if (mira_mision_v1 != 3) a 0x56D3
a_que_distancia_577F:
	ld a,c			;577f
	and b			;5780
	inc a			;5781
	jp z,a_que_distancia_57A2		;5782   ; if (BC == -1) a 0x57A2
	ld hl,(05643h)		;5785   ; mira_mision_v1
	ld a,l			;5788
	dec a			;5789
	or h			;578a
	jp z,a_que_distancia_57A2		;578b   ; if (mira_mision_v1 == 1) a 0x57A2
	ld hl,(05643h)		;578e   ; mira_mision_v1
	ld a,l			;5791
	sub 002h		;5792
	or h			;5794
	jp z,a_que_distancia_57A2		;5795   ; if (mira_mision_v1 == 2) a 0x57A2
	ld hl,(05643h)		;5798   ; mira_mision_v1
	ld a,l			;579b
	sub 008h		;579c
	or h			;579e
	jp nz,a_que_distancia_57A6		;579f   ; if (mira_mision_v1 != 8) a 0x57A6
a_que_distancia_57A2:
	ld hl,00000h		;57a2
	ret			;57a5   ; vuelve con 0
a_que_distancia_57A6:
	ld hl,(0564bh)		;57a6   ; mira_mision_v5
	ret			;57a9   ; vuelve con mira_mision_v5

; ----------------------------------------------------------------------
; Experiencia azar(2, nivel x nivel + 10), y al salir se recibe en vida el doble de lo ganado. Dinero azar(2, 3 x nivel + clase + 10).
; El que cae deja sitio: nace otro en el acto.
; ----------------------------------------------------------------------
golpea:
	ld (05655h),hl		;57aa   ; mira_mision_v10 = HL
	ex de,hl			;57ad
	ld (05653h),hl		;57ae   ; mira_mision_v9 = DE
	ld l,c			;57b1
	ld h,b			;57b2
	ld (05651h),hl		;57b3   ; mira_mision_v8 = BC
	ld hl,00001h		;57b6
	ld (0564fh),hl		;57b9   ; mira_mision_v7 = 1
	ld hl,(004c8h)		;57bc   ; px
	add hl,hl			;57bf
	add hl,hl			;57c0
	add hl,hl			;57c1
	ld e,l			;57c2
	ld d,h			;57c3
	add hl,hl			;57c4
	ld c,l			;57c5
	ld b,h			;57c6
	add hl,hl			;57c7
	add hl,hl			;57c8
	add hl,de			;57c9
	add hl,bc			;57ca
	ld de,004e0h		;57cb
	add hl,de			;57ce
	ex de,hl			;57cf
	ld hl,(004cah)		;57d0   ; py
	add hl,hl			;57d3
	add hl,hl			;57d4
	add hl,hl			;57d5
	add hl,de			;57d6
	ld a,(hl)			;57d7
	sub 003h		;57d8
	inc hl			;57da
	or (hl)			;57db
	jp nz,golpea_5855		;57dc   ; if (laberintob[py*8+px*88] != 3) a 0x5855
	call pila_4		;57df
	add hl,hl			;57e2
	add hl,hl			;57e3
	add hl,hl			;57e4
	ld e,l			;57e5
	ld d,h			;57e6
	add hl,hl			;57e7
	ld c,l			;57e8
	ld b,h			;57e9
	add hl,hl			;57ea
	add hl,hl			;57eb
	add hl,de			;57ec
	add hl,bc			;57ed
	ld de,004e0h		;57ee
	add hl,de			;57f1
	ld c,l			;57f2
	ld b,h			;57f3
	call pila_6		;57f4
	add hl,hl			;57f7
	add hl,hl			;57f8
	add hl,hl			;57f9
	add hl,bc			;57fa
	ld a,(hl)			;57fb
	inc hl			;57fc
	or (hl)			;57fd
	jp z,golpea_5849		;57fe   ; if (laberintob[arg5*8+arg4*88] == 0) a 0x5849
	call pila_4		;5801
	add hl,hl			;5804
	add hl,hl			;5805
	add hl,hl			;5806
	ld e,l			;5807
	ld d,h			;5808
	add hl,hl			;5809
	ld c,l			;580a
	ld b,h			;580b
	add hl,hl			;580c
	add hl,hl			;580d
	add hl,de			;580e
	add hl,bc			;580f
	ld de,004e0h		;5810
	add hl,de			;5813
	ld c,l			;5814
	ld b,h			;5815
	call pila_6		;5816
	add hl,hl			;5819
	add hl,hl			;581a
	add hl,hl			;581b
	add hl,bc			;581c
	ld a,(hl)			;581d
	sub 007h		;581e
	inc hl			;5820
	or (hl)			;5821
	jp z,golpea_5849		;5822   ; if (laberintob[arg5*8+arg4*88] == 7) a 0x5849
	call pila_4		;5825
	add hl,hl			;5828
	add hl,hl			;5829
	add hl,hl			;582a
	ld e,l			;582b
	ld d,h			;582c
	add hl,hl			;582d
	ld c,l			;582e
	ld b,h			;582f
	add hl,hl			;5830
	add hl,hl			;5831
	add hl,de			;5832
	add hl,bc			;5833
	ld de,004e0h		;5834
	add hl,de			;5837
	ld c,l			;5838
	ld b,h			;5839
	call pila_6		;583a
	add hl,hl			;583d
	add hl,hl			;583e
	add hl,hl			;583f
	add hl,bc			;5840
	ld a,(hl)			;5841
	sub 006h		;5842
	inc hl			;5844
	or (hl)			;5845
	jp nz,golpea_584F		;5846   ; if (laberintob[arg5*8+arg4*88] != 6) a 0x584F
golpea_5849:
	ld hl,00001h		;5849
	jp golpea_5852		;584c   ; HL = 1; a 0x5852
golpea_584F:
	ld hl,00000h		;584f   ; HL = 0
golpea_5852:
	ld (0564fh),hl		;5852   ; mira_mision_v7 = HL
golpea_5855:
	ld de,00064h		;5855   ; Hasta: 100
	ld hl,00001h		;5858   ; Desde: 1
	call azar		;585b   ; r1 = azar(1, 100)
	ex de,hl			;585e
	ld hl,(05653h)		;585f   ; mira_mision_v9
	call compara_con_signo		;5862
	jp c,golpea_5AC4		;5865   ; if (mira_mision_v9 < r1) a 0x5AC4
	ld hl,(004c8h)		;5868   ; px
	add hl,hl			;586b
	add hl,hl			;586c
	add hl,hl			;586d
	ld e,l			;586e
	ld d,h			;586f
	add hl,hl			;5870
	ld c,l			;5871
	ld b,h			;5872
	add hl,hl			;5873
	add hl,hl			;5874
	add hl,de			;5875
	add hl,bc			;5876
	ld de,004e0h		;5877
	add hl,de			;587a
	ex de,hl			;587b
	ld hl,(004cah)		;587c   ; py
	add hl,hl			;587f
	add hl,hl			;5880
	add hl,hl			;5881
	add hl,de			;5882
	ld a,(hl)			;5883
	dec a			;5884
	inc hl			;5885
	or (hl)			;5886
	jp z,golpea_5AC4		;5887   ; if (laberintob[py*8+px*88] == 1) a 0x5AC4
	ld hl,(004c8h)		;588a   ; px
	add hl,hl			;588d
	add hl,hl			;588e
	add hl,hl			;588f
	ld e,l			;5890
	ld d,h			;5891
	add hl,hl			;5892
	ld c,l			;5893
	ld b,h			;5894
	add hl,hl			;5895
	add hl,hl			;5896
	add hl,de			;5897
	add hl,bc			;5898
	ld de,004e0h		;5899
	add hl,de			;589c
	ex de,hl			;589d
	ld hl,(004cah)		;589e   ; py
	add hl,hl			;58a1
	add hl,hl			;58a2
	add hl,hl			;58a3
	add hl,de			;58a4
	ld a,(hl)			;58a5
	sub 002h		;58a6
	inc hl			;58a8
	or (hl)			;58a9
	jp z,golpea_5AC4		;58aa   ; if (laberintob[py*8+px*88] == 2) a 0x5AC4
	ld hl,(004c8h)		;58ad   ; px
	add hl,hl			;58b0
	add hl,hl			;58b1
	add hl,hl			;58b2
	ld e,l			;58b3
	ld d,h			;58b4
	add hl,hl			;58b5
	ld c,l			;58b6
	ld b,h			;58b7
	add hl,hl			;58b8
	add hl,hl			;58b9
	add hl,de			;58ba
	add hl,bc			;58bb
	ld de,004e0h		;58bc
	add hl,de			;58bf
	ex de,hl			;58c0
	ld hl,(004cah)		;58c1   ; py
	add hl,hl			;58c4
	add hl,hl			;58c5
	add hl,hl			;58c6
	add hl,de			;58c7
	ld a,(hl)			;58c8
	sub 008h		;58c9
	inc hl			;58cb
	or (hl)			;58cc
	jp z,golpea_5AC4		;58cd   ; if (laberintob[py*8+px*88] == 8) a 0x5AC4
	ld hl,(0564fh)		;58d0   ; mira_mision_v7
	ld a,l			;58d3
	or h			;58d4
	jp z,golpea_5AC4		;58d5   ; if (mira_mision_v7 == 0) a 0x5AC4
	ld hl,(05655h)		;58d8   ; Ruido: mira_mision_v10
	call suena		;58db   ; suena(mira_mision_v10)
	ld hl,(05651h)		;58de   ; mira_mision_v8
	ld a,l			;58e1
	cp 010h		;58e2
	jp nz,golpea_58ED		;58e4   ; HL = mira_mision_v8; if (mira_mision_v8 != 16) a 0x58ED
	ld a,h			;58e7
	cp 027h		;58e8
	jp z,golpea_58F6		;58ea   ; if (hi(HL) == 39''') a 0x58F6
golpea_58ED:
	ld de,00007h		;58ed   ; Color: 7
	ld hl,05acah		;58f0   ; Texto: txt_5ACA
	call pon_texto_vuelto		;58f3   ; pon_texto_vuelto(txt_5ACA, 7)
golpea_58F6:
	call pila_4		;58f6
	add hl,hl			;58f9
	add hl,hl			;58fa
	add hl,hl			;58fb
	ld e,l			;58fc
	ld d,h			;58fd
	add hl,hl			;58fe
	ld c,l			;58ff
	ld b,h			;5900
	add hl,hl			;5901
	add hl,hl			;5902
	add hl,de			;5903
	add hl,bc			;5904
	ld de,004e0h		;5905
	add hl,de			;5908
	ld c,l			;5909
	ld b,h			;590a
	call pila_6		;590b
	add hl,hl			;590e
	add hl,hl			;590f
	add hl,hl			;5910
	add hl,bc			;5911
	ld de,00006h		;5912
	add hl,de			;5915
	ld e,(hl)			;5916
	inc hl			;5917
	ld d,(hl)			;5918
	ld hl,(05651h)		;5919   ; mira_mision_v8
	call compara_con_signo		;591c
	jp c,golpea_5A69		;591f   ; if (mira_mision_v8 < v04E6b[arg5*8+arg4*88]) a 0x5A69
	call pila_4		;5922
	add hl,hl			;5925
	add hl,hl			;5926
	add hl,hl			;5927
	ld e,l			;5928
	ld d,h			;5929
	add hl,hl			;592a
	ld c,l			;592b
	ld b,h			;592c
	add hl,hl			;592d
	add hl,hl			;592e
	add hl,de			;592f
	add hl,bc			;5930
	ld de,004e0h		;5931
	add hl,de			;5934
	ld c,l			;5935
	ld b,h			;5936
	call pila_6		;5937
	add hl,hl			;593a
	add hl,hl			;593b
	add hl,hl			;593c
	add hl,bc			;593d
	inc hl			;593e
	inc hl			;593f
	ld e,(hl)			;5940   ; Primer parametro de dice_monstruo: laberinto+2b[arg5*8+arg4*88]
	inc hl			;5941
	ld d,(hl)			;5942
	ex de,hl			;5943
	call dice_monstruo		;5944   ; dice_monstruo(laberinto+2b[arg5*8+arg4*88])
	ld hl,(05651h)		;5947   ; mira_mision_v8
	ld a,l			;594a
	cp 010h		;594b
	jp nz,golpea_595F		;594d   ; HL = mira_mision_v8; if (mira_mision_v8 != 16) a 0x595F
	ld a,h			;5950
	cp 027h		;5951
	jp nz,golpea_595F		;5953   ; if (hi(HL) != 39''') a 0x595F
	ld hl,05ad1h		;5956   ; Mensaje: txt_5AD1
	call dice		;5959   ; r5 = dice(txt_5AD1)
	jp golpea_5965		;595c   ; a 0x5965
golpea_595F:
	ld hl,05adah		;595f   ; Mensaje: txt_5ADA
	call dice		;5962   ; dice(txt_5ADA)
golpea_5965:
	call pila_4		;5965
	add hl,hl			;5968
	add hl,hl			;5969
	add hl,hl			;596a
	ld e,l			;596b
	ld d,h			;596c
	add hl,hl			;596d
	ld c,l			;596e
	ld b,h			;596f
	add hl,hl			;5970
	add hl,hl			;5971
	add hl,de			;5972
	add hl,bc			;5973
	ld de,004e0h		;5974
	add hl,de			;5977
	ld c,l			;5978
	ld b,h			;5979
	call pila_6		;597a
	add hl,hl			;597d
	add hl,hl			;597e
	add hl,hl			;597f
	add hl,bc			;5980
	inc hl			;5981
	inc hl			;5982
	ld e,(hl)			;5983   ; Primer parametro de mira_mision: laberinto+2b[arg5*8+arg4*88]
	inc hl			;5984
	ld d,(hl)			;5985
	ex de,hl			;5986
	call mira_mision		;5987   ; mira_mision(laberinto+2b[arg5*8+arg4*88])
	call pila_4		;598a
	add hl,hl			;598d
	add hl,hl			;598e
	add hl,hl			;598f
	ld e,l			;5990
	ld d,h			;5991
	add hl,hl			;5992
	ld c,l			;5993
	ld b,h			;5994
	add hl,hl			;5995
	add hl,hl			;5996
	add hl,de			;5997
	add hl,bc			;5998
	ld de,004e0h		;5999
	add hl,de			;599c
	ld c,l			;599d
	ld b,h			;599e
	call pila_6		;599f
	add hl,hl			;59a2
	add hl,hl			;59a3
	add hl,hl			;59a4
	add hl,bc			;59a5
	inc hl			;59a6
	inc hl			;59a7
	ld c,(hl)			;59a8
	inc hl			;59a9
	ld b,(hl)			;59aa
	ld hl,(004dah)		;59ab   ; nivel_mazmorra
	ld e,l			;59ae
	ld d,h			;59af
	add hl,hl			;59b0
	add hl,de			;59b1
	ld de,0000ah		;59b2
	add hl,de			;59b5
	add hl,bc			;59b6   ; Hasta: nivel_mazmorra*3+laberinto+2b[arg5*8+arg4*88]+10
	ex de,hl			;59b7
	ld hl,00002h		;59b8   ; Desde: 2
	call azar		;59bb   ; r8 = azar(2, nivel_mazmorra*3+laberinto+2b[arg5*8+arg4*88]+10)
	ld de,00000h		;59be   ; Segundo parametro de cobra_botin: 0
	call cobra_botin		;59c1   ; cobra_botin(r8, 0)
	call pila_4		;59c4
	add hl,hl			;59c7
	add hl,hl			;59c8
	add hl,hl			;59c9
	ld e,l			;59ca
	ld d,h			;59cb
	add hl,hl			;59cc
	ld c,l			;59cd
	ld b,h			;59ce
	add hl,hl			;59cf
	add hl,hl			;59d0
	add hl,de			;59d1
	add hl,bc			;59d2
	ld de,004e0h		;59d3
	add hl,de			;59d6
	ld c,l			;59d7
	ld b,h			;59d8
	call pila_6		;59d9
	add hl,hl			;59dc
	add hl,hl			;59dd
	add hl,hl			;59de
	add hl,bc			;59df
	inc hl			;59e0
	inc hl			;59e1
	ld e,(hl)			;59e2
	inc hl			;59e3
	ld d,(hl)			;59e4
	ex de,hl			;59e5
	ld de,00005h		;59e6
	call divide		;59e9
	ld hl,008a8h		;59ec   ; ya_nacidos
	add hl,de			;59ef
	ld (hl),000h		;59f0   ; ya_nacidos[laberinto+2b[arg5*8+arg4*88]%5] = 0
	call pila_4		;59f2
	add hl,hl			;59f5
	add hl,hl			;59f6
	add hl,hl			;59f7
	ld e,l			;59f8
	ld d,h			;59f9
	add hl,hl			;59fa
	ld c,l			;59fb
	ld b,h			;59fc
	add hl,hl			;59fd
	add hl,hl			;59fe
	add hl,de			;59ff
	add hl,bc			;5a00
	ld de,004e0h		;5a01
	add hl,de			;5a04
	ld c,l			;5a05
	ld b,h			;5a06
	call pila_6		;5a07
	add hl,hl			;5a0a
	add hl,hl			;5a0b
	add hl,hl			;5a0c
	add hl,bc			;5a0d
	inc hl			;5a0e
	inc hl			;5a0f
	ld de,0ffffh		;5a10
	ld (hl),e			;5a13
	inc hl			;5a14
	ld (hl),d			;5a15   ; laberinto+2b[arg5*8+arg4*88] = -1
	call pila_4		;5a16
	add hl,hl			;5a19
	add hl,hl			;5a1a
	add hl,hl			;5a1b
	ld e,l			;5a1c
	ld d,h			;5a1d
	add hl,hl			;5a1e
	ld c,l			;5a1f
	ld b,h			;5a20
	add hl,hl			;5a21
	add hl,hl			;5a22
	add hl,de			;5a23
	add hl,bc			;5a24
	ld de,004e0h		;5a25
	add hl,de			;5a28
	ld c,l			;5a29
	ld b,h			;5a2a
	call pila_6		;5a2b
	add hl,hl			;5a2e
	add hl,hl			;5a2f
	add hl,hl			;5a30
	add hl,bc			;5a31
	ld de,00006h		;5a32
	add hl,de			;5a35
	ld de,00000h		;5a36
	ld (hl),e			;5a39
	inc hl			;5a3a
	ld (hl),d			;5a3b   ; v04E6b[arg5*8+arg4*88] = 0
	ld hl,(004dah)		;5a3c   ; nivel_mazmorra
	ex de,hl			;5a3f
	ld hl,(004dah)		;5a40   ; nivel_mazmorra
	call multiplica		;5a43
	ld de,0000ah		;5a46
	add hl,de			;5a49   ; Hasta: nivel_mazmorra*nivel_mazmorra+10
	ex de,hl			;5a4a
	ld hl,00002h		;5a4b   ; Desde: 2
	call azar		;5a4e   ; azar(2, nivel_mazmorra*nivel_mazmorra+10)
	ex de,hl			;5a51
	ld hl,(00170h)		;5a52   ; experiencia
	add hl,de			;5a55
	ld (00170h),hl		;5a56   ; experiencia += r10
	ex de,hl			;5a59
	add hl,hl			;5a5a
	ex de,hl			;5a5b
	ld hl,(004deh)		;5a5c   ; vida_ganada
	add hl,de			;5a5f
	ld (004deh),hl		;5a60   ; vida_ganada += r10*2
	call pinta_experiencia		;5a63   ; r11 = pinta_experiencia()
	jp nace_monstruo		;5a66   ; vuelve con nace_monstruo()
golpea_5A69:
	ld hl,05ae3h		;5a69   ; Mensaje: ""
	call dice		;5a6c   ; dice("")
	ld hl,00007h		;5a6f
	push hl			;5a72   ; Color: 7
	ld c,020h		;5a73   ; Relleno: 32
	ld de,00003h		;5a75   ; Cifras: 3
	ld hl,(05651h)		;5a78   ; Numero: mira_mision_v8
	call pon_numero		;5a7b   ; pon_numero(mira_mision_v8, 3, 32, 7)
	pop bc			;5a7e   ; Fuera de la pila: Color
	ld de,00007h		;5a7f   ; Color: 7
	ld hl,05ae4h		;5a82   ; Texto: txt_5AE4
	call pon_texto_vuelto		;5a85   ; pon_texto_vuelto(txt_5AE4, 7)
	ld de,00007h		;5a88   ; Color: 7
	ld hl,05ae7h		;5a8b   ; Texto: txt_5AE7
	call pon_texto		;5a8e   ; pon_texto(txt_5AE7, 7)
	ld hl,05aeeh		;5a91   ; Mensaje: txt_5AEE
	call dice		;5a94   ; dice(txt_5AEE)
	ld hl,(05651h)		;5a97   ; mira_mision_v8
	push hl			;5a9a
	call pila_6		;5a9b
	add hl,hl			;5a9e
	add hl,hl			;5a9f
	add hl,hl			;5aa0
	ld e,l			;5aa1
	ld d,h			;5aa2
	add hl,hl			;5aa3
	ld c,l			;5aa4
	ld b,h			;5aa5
	add hl,hl			;5aa6
	add hl,hl			;5aa7
	add hl,de			;5aa8
	add hl,bc			;5aa9
	ld de,004e0h		;5aaa
	add hl,de			;5aad
	ld c,l			;5aae
	ld b,h			;5aaf
	call pila_8		;5ab0
	add hl,hl			;5ab3
	add hl,hl			;5ab4
	add hl,hl			;5ab5
	add hl,bc			;5ab6
	ld de,00006h		;5ab7
	add hl,de			;5aba
	pop de			;5abb
	ld a,(hl)			;5abc
	sub e			;5abd
	ld (hl),a			;5abe
	inc hl			;5abf
	ld a,(hl)			;5ac0
	sbc a,d			;5ac1
	ld (hl),a			;5ac2   ; v04E6b[arg5*8+arg4*88] -= mira_mision_v8
	ret			;5ac3
golpea_5AC4:
	ld hl,05af5h		;5ac4   ; "ハズシタ!"
	jp dice		;5ac7   ; vuelve con dice(txt_5AF5)

; ----------------------------------------------------------------------
; DATOS txt_5ACA: "アタッタ! "
;   0x5aca..0x5ad1  (7 bytes)
DATA_txt_5ACA:
	defb 0b1h,0c0h,0afh,0c0h,021h,020h,000h	; 5aca

; ----------------------------------------------------------------------
; DATOS txt_5AD1: "ヲ ハカイシタ!"
;   0x5ad1..0x5ada  (9 bytes)
DATA_txt_5AD1:
	defb 0a6h,020h,0cah,0b6h,0b2h,0bch,0c0h,021h,000h	; 5ad1  . .....!.

; ----------------------------------------------------------------------
; DATOS txt_5ADA: "ヲ ヤッツケタ!"
;   0x5ada..0x5ae3  (9 bytes)
DATA_txt_5ADA:
	defb 0a6h,020h,0d4h,0afh,0c2h,0b9h,0c0h,021h,000h	; 5ada  . .....!.

; ----------------------------------------------------------------------
; DATOS vacio_5AE3: Un texto vacio: solo pasa de linea
;   0x5ae3..0x5ae4  (1 bytes)
DATA_vacio_5AE3:
	defb 000h	; 5ae3

; ----------------------------------------------------------------------
; DATOS txt_5AE4: "ノ "
;   0x5ae4..0x5ae7  (3 bytes)
DATA_txt_5AE4:
	defb 0c9h,020h,000h	; 5ae4

; ----------------------------------------------------------------------
; DATOS txt_5AE7: "ダメージ"
;   0x5ae7..0x5aee  (7 bytes)
DATA_txt_5AE7:
	defb 0c0h,0deh,0d2h,0b0h,0bch,0deh,000h	; 5ae7

; ----------------------------------------------------------------------
; DATOS txt_5AEE: "ヲ アタエタ"
;   0x5aee..0x5af5  (7 bytes)
DATA_txt_5AEE:
	defb 0a6h,020h,0b1h,0c0h,0b4h,0c0h,000h	; 5aee

; ----------------------------------------------------------------------
; DATOS txt_5AF5: "ハズシタ!"
;   0x5af5..0x5afc  (7 bytes)
DATA_txt_5AF5:
	defb 0cah,0bdh,0deh,0bch,0c0h,021h,000h	; 5af5

; ======================================================================
; CODIGO 0x5afc..0x5b76  (122 bytes)
; ======================================================================


ataca:
	ld hl,05b76h		;5afc   ; Mensaje: ""
	call dice		;5aff   ; dice("")
	ld hl,00007h		;5b02   ; Ruido: 7
	call suena		;5b05   ; suena(7)
	ld hl,(00174h)		;5b08   ; arma
	add hl,hl			;5b0b
	ld de,06d42h		;5b0c   ; alcance_de_armas
	add hl,de			;5b0f
	ld e,(hl)			;5b10   ; Primer parametro de a_que_distancia: alcance_de_armas[arma]
	inc hl			;5b11
	ld d,(hl)			;5b12
	ex de,hl			;5b13
	call a_que_distancia		;5b14   ; r3 = a_que_distancia(alcance_de_armas[arma])
	ld (05657h),hl		;5b17   ; mira_mision_v11 = r3
	ld a,l			;5b1a
	or h			;5b1b
	jp nz,ataca_5B25		;5b1c   ; if (r3 != 0) a 0x5B25
	ld hl,05b77h		;5b1f   ; "コウゲキ デキナイ"
	jp dice		;5b22   ; vuelve con dice(txt_5B77)
ataca_5B25:
	ld hl,(00164h)		;5b25   ; agilidad
	ld de,00032h		;5b28
	add hl,de			;5b2b
	ld (0565bh),hl		;5b2c   ; mira_mision_v13 = agilidad+50
	ld hl,(00174h)		;5b2f   ; arma
	add hl,hl			;5b32
	add hl,hl			;5b33
	add hl,hl			;5b34
	ex de,hl			;5b35
	ld hl,(00162h)		;5b36   ; fuerza
	add hl,de			;5b39   ; Hasta: fuerza+arma*8
	ex de,hl			;5b3a
	ld hl,00002h		;5b3b   ; Desde: 2
	call azar		;5b3e   ; azar(2, fuerza+arma*8)
	ld (05659h),hl		;5b41   ; mira_mision_v12 = r4
	call delante_y		;5b44   ; r5 = delante_y()
	ex de,hl			;5b47
	ld hl,(05657h)		;5b48   ; mira_mision_v11
	call multiplica		;5b4b
	ex de,hl			;5b4e
	ld hl,(004cah)		;5b4f   ; py
	add hl,de			;5b52
	push hl			;5b53   ; Quinto parametro de golpea: py+r5*mira_mision_v11
	call delante_x		;5b54   ; r6 = delante_x()
	ex de,hl			;5b57
	ld hl,(05657h)		;5b58   ; mira_mision_v11
	call multiplica		;5b5b
	ex de,hl			;5b5e
	ld hl,(004c8h)		;5b5f   ; px
	add hl,de			;5b62
	push hl			;5b63   ; Cuarto parametro de golpea: px+r6*mira_mision_v11
	ld hl,(05659h)		;5b64   ; mira_mision_v12
	ld c,l			;5b67   ; Tercer parametro de golpea: mira_mision_v12
	ld b,h			;5b68
	ld hl,(0565bh)		;5b69   ; Segundo parametro de golpea: mira_mision_v13
	ex de,hl			;5b6c
	ld hl,00002h		;5b6d   ; Primer parametro de golpea: 2
	call golpea		;5b70   ; r7 = golpea(2, mira_mision_v13, mira_mision_v12, px+r6*mira_mision_v11, py+r5*mira_mision_v11)
	pop bc			;5b73   ; Fuera de la pila: un parametro
	pop bc			;5b74   ; Fuera de la pila: un parametro
	ret			;5b75

; ----------------------------------------------------------------------
; DATOS vacio_5B76: Un texto vacio: solo pasa de linea
;   0x5b76..0x5b77  (1 bytes)
DATA_vacio_5B76:
	defb 000h	; 5b76

; ----------------------------------------------------------------------
; DATOS txt_5B77: "コウゲキ デキナイ"
;   0x5b77..0x5b83  (12 bytes)
DATA_txt_5B77:
	defb 0bah,0b3h,0b9h,0deh,0b7h,020h,0c3h,0deh,0b7h,0c5h,0b2h,000h	; 5b77  ..... ......

; ======================================================================
; CODIGO 0x5b83..0x5c3e  (187 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Con la I: si delante hay una puerta secreta pasa a ser puerta.
; ----------------------------------------------------------------------
busca_puerta_secreta:		; La orden I, mirando a una pared: si es de las falsas, sale la puerta
	call delante_x		;5b83   ; delante_x()
	ld (0565fh),hl		;5b86   ; mira_mision_v15 = r1
	call delante_y		;5b89   ; delante_y()
	ld (0565dh),hl		;5b8c   ; mira_mision_v14 = r2
	ld hl,(0565fh)		;5b8f   ; mira_mision_v15
	ex de,hl			;5b92
	ld hl,(004c8h)		;5b93   ; px
	add hl,de			;5b96
	add hl,hl			;5b97
	add hl,hl			;5b98
	add hl,hl			;5b99
	ld e,l			;5b9a
	ld d,h			;5b9b
	add hl,hl			;5b9c
	ld c,l			;5b9d
	ld b,h			;5b9e
	add hl,hl			;5b9f
	add hl,hl			;5ba0
	add hl,de			;5ba1
	add hl,bc			;5ba2
	ld de,004e0h		;5ba3
	add hl,de			;5ba6
	ld c,l			;5ba7
	ld b,h			;5ba8
	ld hl,(0565dh)		;5ba9   ; mira_mision_v14
	ex de,hl			;5bac
	ld hl,(004cah)		;5bad   ; py
	add hl,de			;5bb0
	add hl,hl			;5bb1
	add hl,hl			;5bb2
	add hl,hl			;5bb3
	add hl,bc			;5bb4
	ld e,(hl)			;5bb5
	inc hl			;5bb6
	ld d,(hl)			;5bb7
	push de			;5bb8
	ld de,00007h		;5bb9   ; Color: 7
	ld hl,05c3eh		;5bbc   ; Texto: txt_5C3E
	call pon_texto_vuelto		;5bbf   ; pon_texto_vuelto(txt_5C3E, 7)
	pop de			;5bc2
	ld a,e			;5bc3
	sub 002h		;5bc4
	or d			;5bc6
	jp nz,busca_puerta_secreta_5C38		;5bc7   ; if (laberintob[(py+mira_mision_v14)*8+(px+mira_mision_v15)*88] != 2) a 0x5C38
	ld hl,(004c8h)		;5bca   ; px
	add hl,hl			;5bcd
	add hl,hl			;5bce
	add hl,hl			;5bcf
	ld e,l			;5bd0
	ld d,h			;5bd1
	add hl,hl			;5bd2
	ld c,l			;5bd3
	ld b,h			;5bd4
	add hl,hl			;5bd5
	add hl,hl			;5bd6
	add hl,de			;5bd7
	add hl,bc			;5bd8
	ld de,004e0h		;5bd9
	add hl,de			;5bdc
	ex de,hl			;5bdd
	ld hl,(004cah)		;5bde   ; py
	add hl,hl			;5be1
	add hl,hl			;5be2
	add hl,hl			;5be3
	add hl,de			;5be4
	ld a,(hl)			;5be5
	sub 003h		;5be6
	inc hl			;5be8
	or (hl)			;5be9
	jp z,busca_puerta_secreta_5C38		;5bea   ; if (laberintob[py*8+px*88] == 3) a 0x5C38
	ld hl,05c45h		;5bed   ; Mensaje: txt_5C45
	call dice		;5bf0   ; dice(txt_5C45)
	ld de,00007h		;5bf3   ; Color: 7
	ld hl,05c48h		;5bf6   ; Texto: txt_5C48
	call pon_texto_vuelto		;5bf9   ; pon_texto_vuelto(txt_5C48, 7)
	ld de,00007h		;5bfc   ; Color: 7
	ld hl,05c4ch		;5bff   ; Texto: txt_5C4C
	call pon_texto		;5c02   ; pon_texto(txt_5C4C, 7)
	ld hl,05c50h		;5c05   ; Mensaje: txt_5C50
	call dice		;5c08   ; r7 = dice(txt_5C50)
	ld hl,(0565fh)		;5c0b   ; mira_mision_v15
	ex de,hl			;5c0e
	ld hl,(004c8h)		;5c0f   ; px
	add hl,de			;5c12
	add hl,hl			;5c13
	add hl,hl			;5c14
	add hl,hl			;5c15
	ld e,l			;5c16
	ld d,h			;5c17
	add hl,hl			;5c18
	ld c,l			;5c19
	ld b,h			;5c1a
	add hl,hl			;5c1b
	add hl,hl			;5c1c
	add hl,de			;5c1d
	add hl,bc			;5c1e
	ld de,004e0h		;5c1f
	add hl,de			;5c22
	ld c,l			;5c23
	ld b,h			;5c24
	ld hl,(0565dh)		;5c25   ; mira_mision_v14
	ex de,hl			;5c28
	ld hl,(004cah)		;5c29   ; py
	add hl,de			;5c2c
	add hl,hl			;5c2d
	add hl,hl			;5c2e
	add hl,hl			;5c2f
	add hl,bc			;5c30
	ld de,00003h		;5c31
	ld (hl),e			;5c34
	inc hl			;5c35
	ld (hl),d			;5c36   ; laberintob[(py+mira_mision_v14)*8+(px+mira_mision_v15)*88] = 3
	ret			;5c37
busca_puerta_secreta_5C38:
	ld hl,05c5ah		;5c38   ; "テモ ナニモ ナイ"
	jp dice		;5c3b   ; vuelve con dice(txt_5C5A)

; ----------------------------------------------------------------------
; DATOS txt_5C3E: "サガシテミ"
;   0x5c3e..0x5c45  (7 bytes)
DATA_txt_5C3E:
	defb 0bbh,0b6h,0deh,0bch,0c3h,0d0h,000h	; 5c3e

; ----------------------------------------------------------------------
; DATOS txt_5C45: "タラ"
;   0x5c45..0x5c48  (3 bytes)
DATA_txt_5C45:
	defb 0c0h,0d7h,000h	; 5c45

; ----------------------------------------------------------------------
; DATOS txt_5C48: "カクシ"
;   0x5c48..0x5c4c  (4 bytes)
DATA_txt_5C48:
	defb 0b6h,0b8h,0bch,000h	; 5c48

; ----------------------------------------------------------------------
; DATOS txt_5C4C: "ドア"
;   0x5c4c..0x5c50  (4 bytes)
DATA_txt_5C4C:
	defb 0c4h,0deh,0b1h,000h	; 5c4c

; ----------------------------------------------------------------------
; DATOS txt_5C50: "ガ ミツカッタ!"
;   0x5c50..0x5c5a  (10 bytes)
DATA_txt_5C50:
	defb 0b6h,0deh,020h,0d0h,0c2h,0b6h,0afh,0c0h,021h,000h	; 5c50  .. .....!.

; ----------------------------------------------------------------------
; DATOS txt_5C5A: "テモ ナニモ ナイ"
;   0x5c5a..0x5c64  (10 bytes)
DATA_txt_5C5A:
	defb 0c3h,0d3h,020h,0c5h,0c6h,0d3h,020h,0c5h,0b2h,000h	; 5c5a  .. ... ...

; ======================================================================
; CODIGO 0x5c64..0x5e3d  (473 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Lo que puede haber dentro de un ataud: un monstruo del piso.
; ----------------------------------------------------------------------
sale_monstruo:
	ld (05669h),hl		;5c64   ; mira_mision_v20 = HL
	ex de,hl			;5c67
	ld (05667h),hl		;5c68   ; mira_mision_v19 = DE
	ld hl,00000h		;5c6b
	ld (05661h),hl		;5c6e   ; mira_mision_v16 = 0
	ld hl,(05669h)		;5c71   ; mira_mision_v20
	add hl,hl			;5c74
	add hl,hl			;5c75
	add hl,hl			;5c76
	ld e,l			;5c77
	ld d,h			;5c78
	add hl,hl			;5c79
	ld c,l			;5c7a
	ld b,h			;5c7b
	add hl,hl			;5c7c
	add hl,hl			;5c7d
	add hl,de			;5c7e
	add hl,bc			;5c7f
	ld de,004e0h		;5c80
	add hl,de			;5c83
	ex de,hl			;5c84
	ld hl,(05667h)		;5c85   ; mira_mision_v19
	add hl,hl			;5c88
	add hl,hl			;5c89
	add hl,hl			;5c8a
	add hl,de			;5c8b
	ld a,(hl)			;5c8c
	inc hl			;5c8d
	ld h,(hl)			;5c8e
	ld l,a			;5c8f
	ld (05665h),hl		;5c90   ; mira_mision_v18 = laberintob[mira_mision_v19*8+mira_mision_v20*88]
	ld a,l			;5c93
	or h			;5c94
	jp z,sale_monstruo_5CAA		;5c95   ; if (laberintob[mira_mision_v19*8+mira_mision_v20*88] == 0) a 0x5CAA
	ld hl,(05665h)		;5c98   ; mira_mision_v18
	ld a,l			;5c9b
	sub 007h		;5c9c
	or h			;5c9e
	jp z,sale_monstruo_5CAA		;5c9f   ; if (mira_mision_v18 == 7) a 0x5CAA
	ld hl,(05665h)		;5ca2   ; mira_mision_v18
	ld a,l			;5ca5
	sub 006h		;5ca6
	or h			;5ca8
	ret nz			;5ca9   ; if (mira_mision_v18 != 6) vuelve
sale_monstruo_5CAA:
	ld hl,(05669h)		;5caa   ; mira_mision_v20
	add hl,hl			;5cad
	add hl,hl			;5cae
	add hl,hl			;5caf
	ld e,l			;5cb0
	ld d,h			;5cb1
	add hl,hl			;5cb2
	ld c,l			;5cb3
	ld b,h			;5cb4
	add hl,hl			;5cb5
	add hl,hl			;5cb6
	add hl,de			;5cb7
	add hl,bc			;5cb8
	ld de,004e0h		;5cb9
	add hl,de			;5cbc
	ex de,hl			;5cbd
	ld hl,(05667h)		;5cbe   ; mira_mision_v19
	add hl,hl			;5cc1
	add hl,hl			;5cc2
	add hl,hl			;5cc3
	add hl,de			;5cc4
	inc hl			;5cc5
	inc hl			;5cc6
	ld a,(hl)			;5cc7
	inc hl			;5cc8
	and (hl)			;5cc9
	inc a			;5cca
	ret nz			;5ccb   ; if (laberinto+2b[mira_mision_v19*8+mira_mision_v20*88] != -1) vuelve
sale_monstruo_5CCC:
	ld de,00031h		;5ccc   ; Hasta: 49
	ld hl,00000h		;5ccf   ; Desde: 0
	call azar		;5cd2   ; r1 = azar(0, 49)
	ld de,0000ah		;5cd5
	call divide		;5cd8
	ld (05665h),hl		;5cdb   ; mira_mision_v18 = r1/10
	ld de,008a8h		;5cde   ; ya_nacidos
	add hl,de			;5ce1
	ld a,(hl)			;5ce2
	or a			;5ce3
	jp z,sale_monstruo_5CF7		;5ce4   ; if (!ya_nacidos[r1/10]) a 0x5CF7
	ld hl,(05661h)		;5ce7   ; mira_mision_v16
	inc hl			;5cea
	ld (05661h),hl		;5ceb   ; mira_mision_v16++
	ld de,00032h		;5cee
	call compara_con_signo		;5cf1
	jp c,sale_monstruo_5CCC		;5cf4   ; if (mira_mision_v16+1 < 50) a 0x5CCC
sale_monstruo_5CF7:
	ld hl,(05665h)		;5cf7   ; mira_mision_v18
	ld de,008a8h		;5cfa   ; ya_nacidos
	add hl,de			;5cfd
	ld (hl),001h		;5cfe   ; ya_nacidos[mira_mision_v18] = 1
	ld hl,(004dah)		;5d00   ; nivel_mazmorra
	dec hl			;5d03
	ld de,00002h		;5d04
	call divide		;5d07
	ld e,l			;5d0a
	ld d,h			;5d0b
	add hl,hl			;5d0c
	add hl,hl			;5d0d
	add hl,de			;5d0e
	ex de,hl			;5d0f
	ld hl,(05665h)		;5d10   ; mira_mision_v18
	add hl,de			;5d13
	ld (05663h),hl		;5d14   ; mira_mision_v17 = mira_mision_v18+(nivel_mazmorra-1)/2*5
	push hl			;5d17
	ld hl,(05669h)		;5d18   ; mira_mision_v20
	add hl,hl			;5d1b
	add hl,hl			;5d1c
	add hl,hl			;5d1d
	ld e,l			;5d1e
	ld d,h			;5d1f
	add hl,hl			;5d20
	ld c,l			;5d21
	ld b,h			;5d22
	add hl,hl			;5d23
	add hl,hl			;5d24
	add hl,de			;5d25
	add hl,bc			;5d26
	ld de,004e0h		;5d27
	add hl,de			;5d2a
	ex de,hl			;5d2b
	ld hl,(05667h)		;5d2c   ; mira_mision_v19
	add hl,hl			;5d2f
	add hl,hl			;5d30
	add hl,hl			;5d31
	add hl,de			;5d32
	inc hl			;5d33
	inc hl			;5d34
	pop de			;5d35
	ld (hl),e			;5d36
	inc hl			;5d37
	ld (hl),d			;5d38   ; laberinto+2b[mira_mision_v19*8+mira_mision_v20*88] = mira_mision_v18+(nivel_mazmorra-1)/2*5
	ld hl,(004dah)		;5d39   ; nivel_mazmorra
	ex de,hl			;5d3c
	ld hl,(004dah)		;5d3d   ; nivel_mazmorra
	call multiplica		;5d40
	inc hl			;5d43   ; Hasta: nivel_mazmorra*nivel_mazmorra+1
	ex de,hl			;5d44
	ld hl,00001h		;5d45   ; Desde: 1
	call azar		;5d48   ; r2 = azar(1, nivel_mazmorra*nivel_mazmorra+1)
	ld de,0000ah		;5d4b
	add hl,de			;5d4e
	ex de,hl			;5d4f
	ld hl,(05663h)		;5d50   ; mira_mision_v17
	add hl,de			;5d53
	push hl			;5d54
	ld hl,(05669h)		;5d55   ; mira_mision_v20
	add hl,hl			;5d58
	add hl,hl			;5d59
	add hl,hl			;5d5a
	ld e,l			;5d5b
	ld d,h			;5d5c
	add hl,hl			;5d5d
	ld c,l			;5d5e
	ld b,h			;5d5f
	add hl,hl			;5d60
	add hl,hl			;5d61
	add hl,de			;5d62
	add hl,bc			;5d63
	ld de,004e0h		;5d64
	add hl,de			;5d67
	ex de,hl			;5d68
	ld hl,(05667h)		;5d69   ; mira_mision_v19
	add hl,hl			;5d6c
	add hl,hl			;5d6d
	add hl,hl			;5d6e
	add hl,de			;5d6f
	ld de,00006h		;5d70
	add hl,de			;5d73
	pop de			;5d74
	ld (hl),e			;5d75
	inc hl			;5d76
	ld (hl),d			;5d77   ; v04E6b[mira_mision_v19*8+mira_mision_v20*88] = mira_mision_v17+r2+10
	ret			;5d78

; ----------------------------------------------------------------------
; Sin agilidad para la trampa (azar(1,75)) se pierde de vida el nivel; al ladron no le pasa. Dentro, azar(3, nivel x nivel + 9).
; ----------------------------------------------------------------------
abre_cofre:
	ld (0566bh),hl		;5d79   ; mira_mision_v21 = HL
	ld de,00007h		;5d7c   ; Color: 7
	ld hl,05e3dh		;5d7f   ; Texto: txt_5E3D
	call pon_texto_vuelto		;5d82   ; pon_texto_vuelto(txt_5E3D, 7)
	ld hl,(004c8h)		;5d85   ; px
	add hl,hl			;5d88
	add hl,hl			;5d89
	add hl,hl			;5d8a
	ld e,l			;5d8b
	ld d,h			;5d8c
	add hl,hl			;5d8d
	ld c,l			;5d8e
	ld b,h			;5d8f
	add hl,hl			;5d90
	add hl,hl			;5d91
	add hl,de			;5d92
	add hl,bc			;5d93
	ld de,004e0h		;5d94
	add hl,de			;5d97
	ex de,hl			;5d98
	ld hl,(004cah)		;5d99   ; py
	add hl,hl			;5d9c
	add hl,hl			;5d9d
	add hl,hl			;5d9e
	add hl,de			;5d9f
	inc hl			;5da0
	inc hl			;5da1
	inc hl			;5da2
	inc hl			;5da3
	ld a,(hl)			;5da4
	sub 004h		;5da5
	inc hl			;5da7
	or (hl)			;5da8
	jp z,sale_monstruo_5DB8		;5da9   ; if (v04E4b[py*8+px*88] == 4) a 0x5DB8
	ld hl,05e45h		;5dac   ; Mensaje: txt_5E45
	call dice		;5daf   ; r4 = dice(txt_5E45)
	ld hl,00001h		;5db2
	jp suena		;5db5   ; vuelve con suena(1)
sale_monstruo_5DB8:
	ld hl,05e50h		;5db8   ; Mensaje: ""
	call dice		;5dbb   ; dice("")
	ld hl,(0566bh)		;5dbe   ; mira_mision_v21
	ex de,hl			;5dc1
	ld hl,(00164h)		;5dc2   ; agilidad
	call compara_con_signo		;5dc5
	jp nc,sale_monstruo_5DFD		;5dc8   ; if (agilidad >= mira_mision_v21) a 0x5DFD
	ld hl,(0015ch)		;5dcb   ; oficio
	ld a,l			;5dce
	sub 003h		;5dcf
	or h			;5dd1
	jp z,sale_monstruo_5DFD		;5dd2   ; if (oficio == 3) a 0x5DFD
	ld de,00007h		;5dd5   ; Color: 7
	ld hl,05e51h		;5dd8   ; Texto: txt_5E51
	call pon_texto_vuelto		;5ddb   ; pon_texto_vuelto(txt_5E51, 7)
	ld hl,00002h		;5dde   ; Ruido: 2
	call suena		;5de1   ; suena(2)
	ld hl,05e5bh		;5de4   ; Mensaje: ""
	call dice		;5de7   ; dice("")
	ld hl,(004dah)		;5dea   ; nivel_mazmorra
	ex de,hl			;5ded
	ld hl,(00160h)		;5dee   ; vida
	ld a,l			;5df1
	sub e			;5df2
	ld l,a			;5df3
	ld a,h			;5df4
	sbc a,d			;5df5
	ld h,a			;5df6
	ld (00160h),hl		;5df7   ; vida -= nivel_mazmorra
	jp pinta_vida		;5dfa   ; vuelve con pinta_vida()
sale_monstruo_5DFD:
	ld hl,(004c8h)		;5dfd   ; px
	add hl,hl			;5e00
	add hl,hl			;5e01
	add hl,hl			;5e02
	ld e,l			;5e03
	ld d,h			;5e04
	add hl,hl			;5e05
	ld c,l			;5e06
	ld b,h			;5e07
	add hl,hl			;5e08
	add hl,hl			;5e09
	add hl,de			;5e0a
	add hl,bc			;5e0b
	ld de,004e0h		;5e0c
	add hl,de			;5e0f
	ex de,hl			;5e10
	ld hl,(004cah)		;5e11   ; py
	add hl,hl			;5e14
	add hl,hl			;5e15
	add hl,hl			;5e16
	add hl,de			;5e17
	inc hl			;5e18
	inc hl			;5e19
	inc hl			;5e1a
	inc hl			;5e1b
	ld de,00000h		;5e1c
	ld (hl),e			;5e1f
	inc hl			;5e20
	ld (hl),d			;5e21   ; v04E4b[py*8+px*88] = 0
	ld hl,(004dah)		;5e22   ; nivel_mazmorra
	ex de,hl			;5e25
	ld hl,(004dah)		;5e26   ; nivel_mazmorra
	call multiplica		;5e29
	ld de,00009h		;5e2c
	add hl,de			;5e2f   ; Hasta: nivel_mazmorra*nivel_mazmorra+9
	ex de,hl			;5e30
	ld hl,00003h		;5e31   ; Desde: 3
	call azar		;5e34   ; r9 = azar(3, nivel_mazmorra*nivel_mazmorra+9)
	ld de,00000h		;5e37
	jp cobra_botin		;5e3a   ; vuelve con cobra_botin(r9, 0)

; ----------------------------------------------------------------------
; DATOS txt_5E3D: ":タカラバコ"
;   0x5e3d..0x5e45  (8 bytes)
DATA_txt_5E3D:
	defb 03ah,0c0h,0b6h,0d7h,0cah,0deh,0bah,000h	; 5e3d  :.......

; ----------------------------------------------------------------------
; DATOS txt_5E45: " - ココニハナイ!"
;   0x5e45..0x5e50  (11 bytes)
DATA_txt_5E45:
	defb 020h,02dh,020h,0bah,0bah,0c6h,0cah,0c5h,0b2h,021h,000h	; 5e45   - ......!.

; ----------------------------------------------------------------------
; DATOS vacio_5E50: Un texto vacio: solo pasa de linea
;   0x5e50..0x5e51  (1 bytes)
DATA_vacio_5E50:
	defb 000h	; 5e50

; ----------------------------------------------------------------------
; DATOS txt_5E51: "ワナニ カカッタ!"
;   0x5e51..0x5e5b  (10 bytes)
DATA_txt_5E51:
	defb 0dch,0c5h,0c6h,020h,0b6h,0b6h,0afh,0c0h,021h,000h	; 5e51  ... ....!.

; ----------------------------------------------------------------------
; DATOS vacio_5E5B: Un texto vacio: solo pasa de linea
;   0x5e5b..0x5e5c  (1 bytes)
DATA_vacio_5E5B:
	defb 000h	; 5e5b

; ======================================================================
; CODIGO 0x5e5c..0x5ea2  (70 bytes)
; ======================================================================


desactiva_y_abre:		; Los hechizos de abrir y de desarmar: sin trampa
	ld hl,05ea2h		;5e5c   ; Mensaje: txt_5EA2
	call dice		;5e5f   ; dice(txt_5EA2)
	ld hl,(004c8h)		;5e62   ; px
	add hl,hl			;5e65
	add hl,hl			;5e66
	add hl,hl			;5e67
	ld e,l			;5e68
	ld d,h			;5e69
	add hl,hl			;5e6a
	ld c,l			;5e6b
	ld b,h			;5e6c
	add hl,hl			;5e6d
	add hl,hl			;5e6e
	add hl,de			;5e6f
	add hl,bc			;5e70
	ld de,004e0h		;5e71
	add hl,de			;5e74
	ex de,hl			;5e75
	ld hl,(004cah)		;5e76   ; py
	add hl,hl			;5e79
	add hl,hl			;5e7a
	add hl,hl			;5e7b
	add hl,de			;5e7c
	inc hl			;5e7d
	inc hl			;5e7e
	inc hl			;5e7f
	inc hl			;5e80
	ld de,00000h		;5e81
	ld (hl),e			;5e84
	inc hl			;5e85
	ld (hl),d			;5e86   ; v04E4b[py*8+px*88] = 0
	ld hl,(004dah)		;5e87   ; nivel_mazmorra
	ex de,hl			;5e8a
	ld hl,(004dah)		;5e8b   ; nivel_mazmorra
	call multiplica		;5e8e
	ld de,00009h		;5e91
	add hl,de			;5e94   ; Hasta: nivel_mazmorra*nivel_mazmorra+9
	ex de,hl			;5e95
	ld hl,00003h		;5e96   ; Desde: 3
	call azar		;5e99   ; r2 = azar(3, nivel_mazmorra*nivel_mazmorra+9)
	ld de,00000h		;5e9c
	jp cobra_botin		;5e9f   ; vuelve con cobra_botin(r2, 0)

; ----------------------------------------------------------------------
; DATOS txt_5EA2: "ヒライタ!"
;   0x5ea2..0x5ea8  (6 bytes)
DATA_txt_5EA2:
	defb 0cbh,0d7h,0b2h,0c0h,021h,000h	; 5ea2

; ======================================================================
; CODIGO 0x5ea8..0x6329  (1153 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Open y Unlock, el ataud y el cofre de debajo sin trampa; Magic Missile, a cinco casillas; las escaleras solo donde la columna o la fila son impares; Blink, a otra casilla; Create y Destroy, un campo de fuerza delante; Kill, 10.000.
; ----------------------------------------------------------------------
lanza_hechizo:
	ld (05673h),hl		;5ea8   ; mira_mision_v25 = HL
	ld hl,00000h		;5eab
	ld (05671h),hl		;5eae   ; mira_mision_v24 = 0
	ld a,e			;5eb1
	or d			;5eb2
	jp z,lanza_hechizo_5EC5		;5eb3   ; if (DE == 0) a 0x5EC5
	ld hl,(05673h)		;5eb6   ; mira_mision_v25
	add hl,hl			;5eb9
	ld de,0702bh		;5eba   ; "ApTp_pjpsp{pをpあp　pェpウp"POTENTIS-LAUDIS!""
	add hl,de			;5ebd
	ld e,(hl)			;5ebe   ; Mensaje: palabras_de_hechizos[mira_mision_v25]
	inc hl			;5ebf
	ld d,(hl)			;5ec0
	ex de,hl			;5ec1
	call dice		;5ec2   ; dice(palabras_de_hechizos[mira_mision_v25])
lanza_hechizo_5EC5:
	ld hl,(05673h)		;5ec5   ; mira_mision_v25
	ld a,l			;5ec8
	dec a			;5ec9
	or h			;5eca
	jp z,lanza_hechizo_5F09		;5ecb   ; HL = mira_mision_v25; if (HL == 1) a 0x5F09
	ld a,l			;5ece
	sub 002h		;5ecf
	or h			;5ed1
	jp z,lanza_hechizo_5F48		;5ed2   ; if (HL == 2) a 0x5F48
	ld a,l			;5ed5
	sub 003h		;5ed6
	or h			;5ed8
	jp z,lanza_hechizo_5F87		;5ed9   ; if (HL == 3) a 0x5F87
	ld a,l			;5edc
	sub 005h		;5edd
	or h			;5edf
	jp z,lanza_hechizo_5FD1		;5ee0   ; if (HL == 5) a 0x5FD1
	ld a,l			;5ee3
	sub 006h		;5ee4
	or h			;5ee6
	jp z,lanza_hechizo_604C		;5ee7   ; if (HL == 6) a 0x604C
	ld a,l			;5eea
	sub 007h		;5eeb
	or h			;5eed
	jp z,lanza_hechizo_60B4		;5eee   ; if (HL == 7) a 0x60B4
	ld a,l			;5ef1
	sub 008h		;5ef2
	or h			;5ef4
	jp z,lanza_hechizo_6187		;5ef5   ; if (HL == 8) a 0x6187
	ld a,l			;5ef8
	sub 009h		;5ef9
	or h			;5efb
	jp z,lanza_hechizo_623A		;5efc   ; if (HL == 9) a 0x623A
	ld a,l			;5eff
	sub 00ah		;5f00
	or h			;5f02
	jp z,lanza_hechizo_62A6		;5f03   ; if (HL == 10) a 0x62A6
	jp lanza_hechizo_62FF		;5f06   ; a 0x62FF
lanza_hechizo_5F09:
	ld hl,(004c8h)		;5f09   ; px
	add hl,hl			;5f0c
	add hl,hl			;5f0d
	add hl,hl			;5f0e
	ld e,l			;5f0f
	ld d,h			;5f10
	add hl,hl			;5f11
	ld c,l			;5f12
	ld b,h			;5f13
	add hl,hl			;5f14
	add hl,hl			;5f15
	add hl,de			;5f16
	add hl,bc			;5f17
	ld de,004e0h		;5f18
	add hl,de			;5f1b
	ex de,hl			;5f1c
	ld hl,(004cah)		;5f1d   ; py
	add hl,hl			;5f20
	add hl,hl			;5f21
	add hl,hl			;5f22
	add hl,de			;5f23
	inc hl			;5f24
	inc hl			;5f25
	inc hl			;5f26
	inc hl			;5f27
	ld a,(hl)			;5f28
	sub 005h		;5f29
	inc hl			;5f2b
	or (hl)			;5f2c
	jp nz,lanza_hechizo_5F3F		;5f2d   ; if (v04E4b[py*8+px*88] != 5) a 0x5F3F
	ld de,00007h		;5f30   ; Color: 7
	ld hl,06329h		;5f33   ; Texto: txt_6329
	call pon_texto_vuelto		;5f36   ; pon_texto_vuelto(txt_6329, 7)
	call desactiva_y_abre		;5f39   ; r3 = desactiva_y_abre()
	jp lanza_hechizo_62FF		;5f3c   ; a 0x62FF
lanza_hechizo_5F3F:
	ld hl,00001h		;5f3f
	ld (05671h),hl		;5f42   ; mira_mision_v24 = 1
	jp lanza_hechizo_62FF		;5f45   ; a 0x62FF
lanza_hechizo_5F48:
	ld hl,(004c8h)		;5f48   ; px
	add hl,hl			;5f4b
	add hl,hl			;5f4c
	add hl,hl			;5f4d
	ld e,l			;5f4e
	ld d,h			;5f4f
	add hl,hl			;5f50
	ld c,l			;5f51
	ld b,h			;5f52
	add hl,hl			;5f53
	add hl,hl			;5f54
	add hl,de			;5f55
	add hl,bc			;5f56
	ld de,004e0h		;5f57
	add hl,de			;5f5a
	ex de,hl			;5f5b
	ld hl,(004cah)		;5f5c   ; py
	add hl,hl			;5f5f
	add hl,hl			;5f60
	add hl,hl			;5f61
	add hl,de			;5f62
	inc hl			;5f63
	inc hl			;5f64
	inc hl			;5f65
	inc hl			;5f66
	ld a,(hl)			;5f67
	sub 004h		;5f68
	inc hl			;5f6a
	or (hl)			;5f6b
	jp nz,lanza_hechizo_5F7E		;5f6c   ; if (v04E4b[py*8+px*88] != 4) a 0x5F7E
	ld de,00007h		;5f6f   ; Color: 7
	ld hl,06332h		;5f72   ; Texto: txt_6332
	call pon_texto_vuelto		;5f75   ; pon_texto_vuelto(txt_6332, 7)
	call desactiva_y_abre		;5f78   ; r5 = desactiva_y_abre()
	jp lanza_hechizo_62FF		;5f7b   ; a 0x62FF
lanza_hechizo_5F7E:
	ld hl,00001h		;5f7e
	ld (05671h),hl		;5f81   ; mira_mision_v24 = 1
	jp lanza_hechizo_62FF		;5f84   ; a 0x62FF
lanza_hechizo_5F87:
	ld hl,00005h		;5f87   ; Primer parametro de a_que_distancia: 5
	call a_que_distancia		;5f8a   ; r6 = a_que_distancia(5)
	ld (0566fh),hl		;5f8d   ; mira_mision_v23 = r6
	ld a,l			;5f90
	or h			;5f91
	jp z,lanza_hechizo_5FC8		;5f92   ; if (r6 == 0) a 0x5FC8
	call delante_y		;5f95   ; r7 = delante_y()
	ex de,hl			;5f98
	ld hl,(0566fh)		;5f99   ; mira_mision_v23
	call multiplica		;5f9c
	ex de,hl			;5f9f
	ld hl,(004cah)		;5fa0   ; py
	add hl,de			;5fa3
	push hl			;5fa4   ; Quinto parametro de golpea: py+r7*mira_mision_v23
	call delante_x		;5fa5   ; r8 = delante_x()
	ex de,hl			;5fa8
	ld hl,(0566fh)		;5fa9   ; Primer parametro de dano_del_hechizo: r8*mira_mision_v23
	call multiplica		;5fac
	ex de,hl			;5faf
	ld hl,(004c8h)		;5fb0   ; px
	add hl,de			;5fb3
	push hl			;5fb4   ; Cuarto parametro de golpea: px+r8*mira_mision_v23
	call dano_del_hechizo		;5fb5   ; r9 = dano_del_hechizo(r8*mira_mision_v23)
	ld c,l			;5fb8   ; Tercer parametro de golpea: r9
	ld b,h			;5fb9
	ld de,00065h		;5fba   ; Segundo parametro de golpea: 101
	ld hl,00005h		;5fbd   ; Primer parametro de golpea: 5
	call golpea		;5fc0   ; r10 = golpea(5, 101, r9, px+r8*mira_mision_v23, py+r7*mira_mision_v23)
	pop bc			;5fc3   ; Fuera de la pila: un parametro
	pop bc			;5fc4   ; Fuera de la pila: un parametro
	jp lanza_hechizo_62FF		;5fc5   ; a 0x62FF
lanza_hechizo_5FC8:
	ld hl,00001h		;5fc8
	ld (05671h),hl		;5fcb   ; mira_mision_v24 = 1
	jp lanza_hechizo_62FF		;5fce   ; a 0x62FF
lanza_hechizo_5FD1:
	ld hl,(004dah)		;5fd1   ; nivel_mazmorra
	ld a,l			;5fd4
	sub 00ah		;5fd5
	or h			;5fd7
	jp z,lanza_hechizo_5FFE		;5fd8   ; if (nivel_mazmorra == 10) a 0x5FFE
	ld hl,(004c8h)		;5fdb   ; px
	add hl,hl			;5fde
	add hl,hl			;5fdf
	add hl,hl			;5fe0
	ld e,l			;5fe1
	ld d,h			;5fe2
	add hl,hl			;5fe3
	ld c,l			;5fe4
	ld b,h			;5fe5
	add hl,hl			;5fe6
	add hl,hl			;5fe7
	add hl,de			;5fe8
	add hl,bc			;5fe9
	ld de,004e0h		;5fea
	add hl,de			;5fed
	ex de,hl			;5fee
	ld hl,(004cah)		;5fef   ; py
	add hl,hl			;5ff2
	add hl,hl			;5ff3
	add hl,hl			;5ff4
	add hl,de			;5ff5
	ld a,(hl)			;5ff6
	sub 008h		;5ff7
	inc hl			;5ff9
	or (hl)			;5ffa
	jp nz,lanza_hechizo_6007		;5ffb   ; if (laberintob[py*8+px*88] != 8) a 0x6007
lanza_hechizo_5FFE:
	ld hl,00001h		;5ffe
	ld (05671h),hl		;6001   ; mira_mision_v24 = 1
	jp lanza_hechizo_62FF		;6004   ; a 0x62FF
lanza_hechizo_6007:
	ld hl,(004c8h)		;6007   ; px
	ld a,l			;600a
	and 001h		;600b
	jp nz,lanza_hechizo_6019		;600d   ; if ((px&1)) a 0x6019
	ld hl,(004cah)		;6010   ; py
	ld a,l			;6013
	and 001h		;6014
	jp z,lanza_hechizo_6043		;6016   ; if (!(py&1)) a 0x6043
lanza_hechizo_6019:
	ld hl,(004c8h)		;6019   ; px
	add hl,hl			;601c
	add hl,hl			;601d
	add hl,hl			;601e
	ld e,l			;601f
	ld d,h			;6020
	add hl,hl			;6021
	ld c,l			;6022
	ld b,h			;6023
	add hl,hl			;6024
	add hl,hl			;6025
	add hl,de			;6026
	add hl,bc			;6027
	ld de,004e0h		;6028
	add hl,de			;602b
	ex de,hl			;602c
	ld hl,(004cah)		;602d   ; py
	add hl,hl			;6030
	add hl,hl			;6031
	add hl,hl			;6032
	add hl,de			;6033
	ld de,00006h		;6034
	ld (hl),e			;6037
	inc hl			;6038
	ld (hl),d			;6039   ; laberintob[py*8+px*88] = 6
	ld hl,06339h		;603a   ; Mensaje: txt_6339
	call dice		;603d   ; r11 = dice(txt_6339)
	jp lanza_hechizo_62FF		;6040   ; a 0x62FF
lanza_hechizo_6043:
	ld hl,00001h		;6043
	ld (05671h),hl		;6046   ; mira_mision_v24 = 1
	jp lanza_hechizo_62FF		;6049   ; a 0x62FF
lanza_hechizo_604C:
	ld hl,(004c8h)		;604c   ; px
	ld a,l			;604f
	and 001h		;6050
	jp nz,lanza_hechizo_605E		;6052   ; if ((px&1)) a 0x605E
	ld hl,(004cah)		;6055   ; py
	ld a,l			;6058
	and 001h		;6059
	jp z,lanza_hechizo_60AB		;605b   ; if (!(py&1)) a 0x60AB
lanza_hechizo_605E:
	ld hl,(004c8h)		;605e   ; px
	add hl,hl			;6061
	add hl,hl			;6062
	add hl,hl			;6063
	ld e,l			;6064
	ld d,h			;6065
	add hl,hl			;6066
	ld c,l			;6067
	ld b,h			;6068
	add hl,hl			;6069
	add hl,hl			;606a
	add hl,de			;606b
	add hl,bc			;606c
	ld de,004e0h		;606d
	add hl,de			;6070
	ex de,hl			;6071
	ld hl,(004cah)		;6072   ; py
	add hl,hl			;6075
	add hl,hl			;6076
	add hl,hl			;6077
	add hl,de			;6078
	ld a,(hl)			;6079
	sub 008h		;607a
	inc hl			;607c
	or (hl)			;607d
	jp z,lanza_hechizo_60AB		;607e   ; if (laberintob[py*8+px*88] == 8) a 0x60AB
	ld hl,(004c8h)		;6081   ; px
	add hl,hl			;6084
	add hl,hl			;6085
	add hl,hl			;6086
	ld e,l			;6087
	ld d,h			;6088
	add hl,hl			;6089
	ld c,l			;608a
	ld b,h			;608b
	add hl,hl			;608c
	add hl,hl			;608d
	add hl,de			;608e
	add hl,bc			;608f
	ld de,004e0h		;6090
	add hl,de			;6093
	ex de,hl			;6094
	ld hl,(004cah)		;6095   ; py
	add hl,hl			;6098
	add hl,hl			;6099
	add hl,hl			;609a
	add hl,de			;609b
	ld de,00007h		;609c
	ld (hl),e			;609f
	inc hl			;60a0
	ld (hl),d			;60a1   ; laberintob[py*8+px*88] = 7
	ld hl,06347h		;60a2   ; Mensaje: txt_6347
	call dice		;60a5   ; r12 = dice(txt_6347)
	jp lanza_hechizo_62FF		;60a8   ; a 0x62FF
lanza_hechizo_60AB:
	ld hl,00001h		;60ab
	ld (05671h),hl		;60ae   ; mira_mision_v24 = 1
	jp lanza_hechizo_62FF		;60b1   ; a 0x62FF
lanza_hechizo_60B4:
	ld de,00009h		;60b4   ; Hasta: 9
	ld hl,00001h		;60b7   ; Desde: 1
	call azar		;60ba   ; azar(1, 9)
	ld (0566fh),hl		;60bd   ; mira_mision_v23 = r13
	ld de,00009h		;60c0   ; Hasta: 9
	ld hl,00001h		;60c3   ; Desde: 1
	call azar		;60c6   ; azar(1, 9)
	ld (0566dh),hl		;60c9   ; mira_mision_v22 = r14
	ld hl,(004c8h)		;60cc   ; px
	ex de,hl			;60cf
	ld hl,(0566fh)		;60d0   ; mira_mision_v23
	call compara_con_signo		;60d3
	jp nz,lanza_hechizo_60E6		;60d6   ; DE = px; if (mira_mision_v23 != DE) a 0x60E6
	ld hl,(004cah)		;60d9   ; py
	ex de,hl			;60dc
	ld hl,(0566dh)		;60dd   ; mira_mision_v22
	call compara_con_signo		;60e0
	jp z,lanza_hechizo_60B4		;60e3   ; if (mira_mision_v22 == py) a 0x60B4
lanza_hechizo_60E6:
	ld hl,(0566fh)		;60e6   ; mira_mision_v23
	add hl,hl			;60e9
	add hl,hl			;60ea
	add hl,hl			;60eb
	ld e,l			;60ec
	ld d,h			;60ed
	add hl,hl			;60ee
	ld c,l			;60ef
	ld b,h			;60f0
	add hl,hl			;60f1
	add hl,hl			;60f2
	add hl,de			;60f3
	add hl,bc			;60f4
	ld de,004e0h		;60f5
	add hl,de			;60f8
	ex de,hl			;60f9
	ld hl,(0566dh)		;60fa   ; mira_mision_v22
	add hl,hl			;60fd
	add hl,hl			;60fe
	add hl,hl			;60ff
	add hl,de			;6100
	ld a,(hl)			;6101
	sub 008h		;6102
	inc hl			;6104
	or (hl)			;6105
	jp z,lanza_hechizo_60B4		;6106   ; if (laberintob[mira_mision_v22*8+mira_mision_v23*88] == 8) a 0x60B4
	ld hl,(0566fh)		;6109   ; mira_mision_v23
	add hl,hl			;610c
	add hl,hl			;610d
	add hl,hl			;610e
	ld e,l			;610f
	ld d,h			;6110
	add hl,hl			;6111
	ld c,l			;6112
	ld b,h			;6113
	add hl,hl			;6114
	add hl,hl			;6115
	add hl,de			;6116
	add hl,bc			;6117
	ld de,004e0h		;6118
	add hl,de			;611b
	ex de,hl			;611c
	ld hl,(0566dh)		;611d   ; mira_mision_v22
	add hl,hl			;6120
	add hl,hl			;6121
	add hl,hl			;6122
	add hl,de			;6123
	ld a,(hl)			;6124
	dec a			;6125
	inc hl			;6126
	or (hl)			;6127
	jp z,lanza_hechizo_60B4		;6128   ; if (laberintob[mira_mision_v22*8+mira_mision_v23*88] == 1) a 0x60B4
	ld hl,(0566fh)		;612b   ; mira_mision_v23
	add hl,hl			;612e
	add hl,hl			;612f
	add hl,hl			;6130
	ld e,l			;6131
	ld d,h			;6132
	add hl,hl			;6133
	ld c,l			;6134
	ld b,h			;6135
	add hl,hl			;6136
	add hl,hl			;6137
	add hl,de			;6138
	add hl,bc			;6139
	ld de,004e0h		;613a
	add hl,de			;613d
	ex de,hl			;613e
	ld hl,(0566dh)		;613f   ; mira_mision_v22
	add hl,hl			;6142
	add hl,hl			;6143
	add hl,hl			;6144
	add hl,de			;6145
	ld a,(hl)			;6146
	sub 002h		;6147
	inc hl			;6149
	or (hl)			;614a
	jp z,lanza_hechizo_60B4		;614b   ; if (laberintob[mira_mision_v22*8+mira_mision_v23*88] == 2) a 0x60B4
	ld hl,(0566fh)		;614e   ; mira_mision_v23
	add hl,hl			;6151
	add hl,hl			;6152
	add hl,hl			;6153
	ld e,l			;6154
	ld d,h			;6155
	add hl,hl			;6156
	ld c,l			;6157
	ld b,h			;6158
	add hl,hl			;6159
	add hl,hl			;615a
	add hl,de			;615b
	add hl,bc			;615c
	ld de,004e0h		;615d
	add hl,de			;6160
	ex de,hl			;6161
	ld hl,(0566dh)		;6162   ; mira_mision_v22
	add hl,hl			;6165
	add hl,hl			;6166
	add hl,hl			;6167
	add hl,de			;6168
	inc hl			;6169
	inc hl			;616a
	ld a,(hl)			;616b
	inc hl			;616c
	and (hl)			;616d
	inc a			;616e
	jp nz,lanza_hechizo_60B4		;616f   ; if (laberinto+2b[mira_mision_v22*8+mira_mision_v23*88] != -1) a 0x60B4
	ld hl,(0566fh)		;6172   ; mira_mision_v23
	ld (004c8h),hl		;6175   ; px = mira_mision_v23
	ld hl,(0566dh)		;6178   ; mira_mision_v22
	ld (004cah),hl		;617b   ; py = mira_mision_v22
	ld hl,06355h		;617e   ; Mensaje: txt_6355
	call dice		;6181   ; r15 = dice(txt_6355)
	jp lanza_hechizo_62FF		;6184   ; a 0x62FF
lanza_hechizo_6187:
	call delante_x		;6187   ; delante_x()
	ex de,hl			;618a
	ld hl,(004c8h)		;618b   ; px
	add hl,de			;618e
	ld (0566fh),hl		;618f   ; mira_mision_v23 = px+r16
	call delante_y		;6192   ; delante_y()
	ex de,hl			;6195
	ld hl,(004cah)		;6196   ; py
	add hl,de			;6199
	ld (0566dh),hl		;619a   ; mira_mision_v22 = py+r17
	ld hl,(0566fh)		;619d   ; mira_mision_v23
	add hl,hl			;61a0
	add hl,hl			;61a1
	add hl,hl			;61a2
	ld e,l			;61a3
	ld d,h			;61a4
	add hl,hl			;61a5
	ld c,l			;61a6
	ld b,h			;61a7
	add hl,hl			;61a8
	add hl,hl			;61a9
	add hl,de			;61aa
	add hl,bc			;61ab
	ld de,004e0h		;61ac
	add hl,de			;61af
	ex de,hl			;61b0
	ld hl,(0566dh)		;61b1   ; mira_mision_v22
	add hl,hl			;61b4
	add hl,hl			;61b5
	add hl,hl			;61b6
	add hl,de			;61b7
	ld a,(hl)			;61b8
	inc hl			;61b9
	or (hl)			;61ba
	jp nz,lanza_hechizo_6231		;61bb   ; if (laberintob[mira_mision_v22*8+mira_mision_v23*88] != 0) a 0x6231
	ld hl,(0566fh)		;61be   ; mira_mision_v23
	add hl,hl			;61c1
	add hl,hl			;61c2
	add hl,hl			;61c3
	ld e,l			;61c4
	ld d,h			;61c5
	add hl,hl			;61c6
	ld c,l			;61c7
	ld b,h			;61c8
	add hl,hl			;61c9
	add hl,hl			;61ca
	add hl,de			;61cb
	add hl,bc			;61cc
	ld de,004e0h		;61cd
	add hl,de			;61d0
	ex de,hl			;61d1
	ld hl,(0566dh)		;61d2   ; mira_mision_v22
	add hl,hl			;61d5
	add hl,hl			;61d6
	add hl,hl			;61d7
	add hl,de			;61d8
	inc hl			;61d9
	inc hl			;61da
	ld a,(hl)			;61db
	inc hl			;61dc
	and (hl)			;61dd
	inc a			;61de
	jp nz,lanza_hechizo_6231		;61df   ; if (laberinto+2b[mira_mision_v22*8+mira_mision_v23*88] != -1) a 0x6231
	ld hl,(0566fh)		;61e2   ; mira_mision_v23
	add hl,hl			;61e5
	add hl,hl			;61e6
	add hl,hl			;61e7
	ld e,l			;61e8
	ld d,h			;61e9
	add hl,hl			;61ea
	ld c,l			;61eb
	ld b,h			;61ec
	add hl,hl			;61ed
	add hl,hl			;61ee
	add hl,de			;61ef
	add hl,bc			;61f0
	ld de,004e0h		;61f1
	add hl,de			;61f4
	ex de,hl			;61f5
	ld hl,(0566dh)		;61f6   ; mira_mision_v22
	add hl,hl			;61f9
	add hl,hl			;61fa
	add hl,hl			;61fb
	add hl,de			;61fc
	inc hl			;61fd
	inc hl			;61fe
	inc hl			;61ff
	inc hl			;6200
	ld a,(hl)			;6201
	inc hl			;6202
	or (hl)			;6203
	jp nz,lanza_hechizo_6231		;6204   ; if (v04E4b[mira_mision_v22*8+mira_mision_v23*88] != 0) a 0x6231
	ld hl,(0566fh)		;6207   ; mira_mision_v23
	add hl,hl			;620a
	add hl,hl			;620b
	add hl,hl			;620c
	ld e,l			;620d
	ld d,h			;620e
	add hl,hl			;620f
	ld c,l			;6210
	ld b,h			;6211
	add hl,hl			;6212
	add hl,hl			;6213
	add hl,de			;6214
	add hl,bc			;6215
	ld de,004e0h		;6216
	add hl,de			;6219
	ex de,hl			;621a
	ld hl,(0566dh)		;621b   ; mira_mision_v22
	add hl,hl			;621e
	add hl,hl			;621f
	add hl,hl			;6220
	add hl,de			;6221
	ld de,00008h		;6222
	ld (hl),e			;6225
	inc hl			;6226
	ld (hl),d			;6227   ; laberintob[mira_mision_v22*8+mira_mision_v23*88] = 8
	ld hl,0635dh		;6228   ; Mensaje: txt_635D
	call dice		;622b   ; r18 = dice(txt_635D)
	jp lanza_hechizo_62FF		;622e   ; a 0x62FF
lanza_hechizo_6231:
	ld hl,00001h		;6231
	ld (05671h),hl		;6234   ; mira_mision_v24 = 1
	jp lanza_hechizo_62FF		;6237   ; a 0x62FF
lanza_hechizo_623A:
	call delante_x		;623a   ; delante_x()
	ex de,hl			;623d
	ld hl,(004c8h)		;623e   ; px
	add hl,de			;6241
	ld (0566fh),hl		;6242   ; mira_mision_v23 = px+r19
	call delante_y		;6245   ; delante_y()
	ex de,hl			;6248
	ld hl,(004cah)		;6249   ; py
	add hl,de			;624c
	ld (0566dh),hl		;624d   ; mira_mision_v22 = py+r20
	ld hl,(0566fh)		;6250   ; mira_mision_v23
	add hl,hl			;6253
	add hl,hl			;6254
	add hl,hl			;6255
	ld e,l			;6256
	ld d,h			;6257
	add hl,hl			;6258
	ld c,l			;6259
	ld b,h			;625a
	add hl,hl			;625b
	add hl,hl			;625c
	add hl,de			;625d
	add hl,bc			;625e
	ld de,004e0h		;625f
	add hl,de			;6262
	ex de,hl			;6263
	ld hl,(0566dh)		;6264   ; mira_mision_v22
	add hl,hl			;6267
	add hl,hl			;6268
	add hl,hl			;6269
	add hl,de			;626a
	ld a,(hl)			;626b
	sub 008h		;626c
	inc hl			;626e
	or (hl)			;626f
	jp nz,lanza_hechizo_629D		;6270   ; if (laberintob[mira_mision_v22*8+mira_mision_v23*88] != 8) a 0x629D
	ld hl,(0566fh)		;6273   ; mira_mision_v23
	add hl,hl			;6276
	add hl,hl			;6277
	add hl,hl			;6278
	ld e,l			;6279
	ld d,h			;627a
	add hl,hl			;627b
	ld c,l			;627c
	ld b,h			;627d
	add hl,hl			;627e
	add hl,hl			;627f
	add hl,de			;6280
	add hl,bc			;6281
	ld de,004e0h		;6282
	add hl,de			;6285
	ex de,hl			;6286
	ld hl,(0566dh)		;6287   ; mira_mision_v22
	add hl,hl			;628a
	add hl,hl			;628b
	add hl,hl			;628c
	add hl,de			;628d
	ld de,00000h		;628e
	ld (hl),e			;6291
	inc hl			;6292
	ld (hl),d			;6293   ; laberintob[mira_mision_v22*8+mira_mision_v23*88] = 0
	ld hl,0636fh		;6294   ; Mensaje: txt_636F
	call dice		;6297   ; r21 = dice(txt_636F)
	jp lanza_hechizo_62FF		;629a   ; a 0x62FF
lanza_hechizo_629D:
	ld hl,00001h		;629d
	ld (05671h),hl		;62a0   ; mira_mision_v24 = 1
	jp lanza_hechizo_62FF		;62a3   ; a 0x62FF
lanza_hechizo_62A6:
	call delante_x		;62a6   ; delante_x()
	ex de,hl			;62a9
	ld hl,(004c8h)		;62aa   ; px
	add hl,de			;62ad
	ld (0566fh),hl		;62ae   ; mira_mision_v23 = px+r22
	call delante_y		;62b1   ; delante_y()
	ex de,hl			;62b4
	ld hl,(004cah)		;62b5   ; py
	add hl,de			;62b8
	ld (0566dh),hl		;62b9   ; mira_mision_v22 = py+r23
	ld hl,(0566fh)		;62bc   ; mira_mision_v23
	add hl,hl			;62bf
	add hl,hl			;62c0
	add hl,hl			;62c1
	ld e,l			;62c2
	ld d,h			;62c3
	add hl,hl			;62c4
	ld c,l			;62c5
	ld b,h			;62c6
	add hl,hl			;62c7
	add hl,hl			;62c8
	add hl,de			;62c9
	add hl,bc			;62ca
	ld de,004e0h		;62cb
	add hl,de			;62ce
	ex de,hl			;62cf
	ld hl,(0566dh)		;62d0   ; mira_mision_v22
	add hl,hl			;62d3
	add hl,hl			;62d4
	add hl,hl			;62d5
	add hl,de			;62d6
	inc hl			;62d7
	inc hl			;62d8
	ld a,(hl)			;62d9
	inc hl			;62da
	and (hl)			;62db
	inc a			;62dc
	jp z,lanza_hechizo_62F9		;62dd   ; if (laberinto+2b[mira_mision_v22*8+mira_mision_v23*88] == -1) a 0x62F9
	ld hl,(0566dh)		;62e0   ; mira_mision_v22
	push hl			;62e3   ; Quinto parametro de golpea: mira_mision_v22
	ld hl,(0566fh)		;62e4   ; mira_mision_v23
	push hl			;62e7   ; Cuarto parametro de golpea: mira_mision_v23
	ld bc,02710h		;62e8   ; Tercer parametro de golpea: pide_disco_del_juego_v26
	ld de,00065h		;62eb   ; Segundo parametro de golpea: 101
	ld hl,00005h		;62ee   ; Primer parametro de golpea: 5
	call golpea		;62f1   ; r24 = golpea(5, 101, pide_disco_del_juego_v26, mira_mision_v23, mira_mision_v22)
	pop bc			;62f4   ; Fuera de la pila: un parametro
	pop bc			;62f5   ; Fuera de la pila: un parametro
	jp lanza_hechizo_62FF		;62f6   ; a 0x62FF
lanza_hechizo_62F9:
	ld hl,00001h		;62f9
	ld (05671h),hl		;62fc   ; mira_mision_v24 = 1
lanza_hechizo_62FF:
	ld hl,(05671h)		;62ff   ; mira_mision_v24
	ld a,l			;6302
	or h			;6303
	jp z,lanza_hechizo_6313		;6304   ; if (mira_mision_v24 == 0) a 0x6313
	ld hl,00006h		;6307   ; Ruido: 6
	call suena		;630a   ; r25 = suena(6)
	ld hl,0637fh		;630d   ; "シッパイ!"
	jp dice		;6310   ; vuelve con dice(txt_637F)
lanza_hechizo_6313:
	ld hl,(05673h)		;6313   ; mira_mision_v25
	ld a,l			;6316
	sub 00ah		;6317
	or h			;6319
	ret z			;631a   ; if (mira_mision_v25 == 10) vuelve
	ld hl,(05673h)		;631b   ; mira_mision_v25
	ld a,l			;631e
	sub 003h		;631f
	or h			;6321
	ret z			;6322   ; if (mira_mision_v25 == 3) vuelve
	ld hl,00005h		;6323
	jp suena		;6326   ; vuelve con suena(5)

; ----------------------------------------------------------------------
; DATOS txt_6329: "フルイ ヒツギ"
;   0x6329..0x6332  (9 bytes)
DATA_txt_6329:
	defb 0cch,0d9h,0b2h,020h,0cbh,0c2h,0b7h,0deh,000h	; 6329  ... .....

; ----------------------------------------------------------------------
; DATOS txt_6332: "タカラバコ"
;   0x6332..0x6339  (7 bytes)
DATA_txt_6332:
	defb 0c0h,0b6h,0d7h,0cah,0deh,0bah,000h	; 6332

; ----------------------------------------------------------------------
; DATOS txt_6339: "ハシゴガ アラワレタ!"
;   0x6339..0x6347  (14 bytes)
DATA_txt_6339:
	defb 0cah,0bch,0bah,0deh,0b6h,0deh,020h,0b1h,0d7h,0dch,0dah,0c0h,021h,000h	; 6339  ...... .....!.

; ----------------------------------------------------------------------
; DATOS txt_6347: "ハシゴガ アラワレタ!"
;   0x6347..0x6355  (14 bytes)
DATA_txt_6347:
	defb 0cah,0bch,0bah,0deh,0b6h,0deh,020h,0b1h,0d7h,0dch,0dah,0c0h,021h,000h	; 6347  ...... .....!.

; ----------------------------------------------------------------------
; DATOS txt_6355: "イドウシタ!"
;   0x6355..0x635d  (8 bytes)
DATA_txt_6355:
	defb 0b2h,0c4h,0deh,0b3h,0bch,0c0h,021h,000h	; 6355  ......!.

; ----------------------------------------------------------------------
; DATOS txt_635D: "マホウノ カベガ アラワレタ!"
;   0x635d..0x636f  (18 bytes)
DATA_txt_635D:
	defb 0cfh,0ceh,0b3h,0c9h,020h,0b6h,0cdh,0deh,0b6h,0deh,020h,0b1h,0d7h,0dch,0dah,0c0h	; 635d  .... ..... .....
	defb 021h,000h	; 636d

; ----------------------------------------------------------------------
; DATOS txt_636F: "マホウノ カベガ キエタ!"
;   0x636f..0x637f  (16 bytes)
DATA_txt_636F:
	defb 0cfh,0ceh,0b3h,0c9h,020h,0b6h,0cdh,0deh,0b6h,0deh,020h,0b7h,0b4h,0c0h,021h,000h	; 636f  .... ..... ...!.

; ----------------------------------------------------------------------
; DATOS txt_637F: "シッパイ!"
;   0x637f..0x6386  (7 bytes)
DATA_txt_637F:
	defb 0bch,0afh,0cah,0dfh,0b2h,021h,000h	; 637f

; ======================================================================
; CODIGO 0x6386..0x63a6  (32 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Lanza uno al azar del 1 al 10; si toca el 4, que no tiene uso, el siguiente.
; ----------------------------------------------------------------------
reza:		; Uno de los diez hechizos al azar, menos el proyectil magico
	ld hl,00001h		;6386
	ld hl,(0702bh)		;6389   ; Mensaje: palabras_de_hechizos
	call dice		;638c   ; dice(palabras_de_hechizos)
	ld de,0000ah		;638f   ; Hasta: 10
	ld hl,00001h		;6392   ; Desde: 1
	call azar		;6395   ; r2 = azar(1, 10)
	ld a,l			;6398
	sub 004h		;6399
	or h			;639b
	jp nz,reza_63A0		;639c   ; HL = r2; if (HL != 4) a 0x63A0
	inc hl			;639f   ; HL = HL+1
reza_63A0:
	ld de,00000h		;63a0
	jp lanza_hechizo		;63a3   ; vuelve con lanza_hechizo(HL, 0)

; ----------------------------------------------------------------------
; DATOS cobra_botin_v1: Variable de cobra_botin
;   0x63a6..0x63a8  (2 bytes)
DATA_cobra_botin_v1:
	defb 000h,000h	; 63a6

; ----------------------------------------------------------------------
; DATOS cobra_botin_v2: Variable de cobra_botin
;   0x63a8..0x63aa  (2 bytes)
DATA_cobra_botin_v2:
	defb 000h,000h	; 63a8

; ----------------------------------------------------------------------
; DATOS cobra_botin_v3: Variable de cobra_botin
;   0x63aa..0x63ac  (2 bytes)
DATA_cobra_botin_v3:
	defb 000h,000h	; 63aa

; ----------------------------------------------------------------------
; DATOS cobra_botin_v4: Variable de cobra_botin
;   0x63ac..0x63ae  (2 bytes)
DATA_cobra_botin_v4:
	defb 000h,000h	; 63ac

; ----------------------------------------------------------------------
; DATOS cobra_botin_v5: Variable de cobra_botin
;   0x63ae..0x63b0  (2 bytes)
DATA_cobra_botin_v5:
	defb 000h,000h	; 63ae

; ======================================================================
; CODIGO 0x63b0..0x64db  (299 bytes)
; ======================================================================


cobra_botin:		; HL peniques, dichos en oro, plata y cobre
	ld (063ach),hl		;63b0   ; cobra_botin_v4 = HL
	push de			;63b3
	ld hl,00000h		;63b4
	ld (063a6h),hl		;63b7   ; cobra_botin_v1 = 0
	ld hl,(063ach)		;63ba   ; cobra_botin_v4
	ex de,hl			;63bd
	ld hl,(0016eh)		;63be   ; dinero
	add hl,de			;63c1
	ex de,hl			;63c2
	ld hl,0270fh		;63c3   ; pide_disco_del_juego_v25
	call compara_con_signo		;63c6
	jp nc,cobra_botin_63DB		;63c9   ; s0 = DE; if (pide_disco_del_juego_v25 >= dinero+cobra_botin_v4) a 0x63DB
	ld de,0270fh		;63cc   ; pide_disco_del_juego_v25
	ld hl,(0016eh)		;63cf   ; dinero
	ld a,e			;63d2
	sub l			;63d3
	ld l,a			;63d4
	ld a,d			;63d5
	sbc a,h			;63d6
	ld h,a			;63d7
	ld (063ach),hl		;63d8   ; cobra_botin_v4 = pide_disco_del_juego_v25-dinero
cobra_botin_63DB:
	pop de			;63db
	ld a,e			;63dc
	or d			;63dd
	jp nz,cobra_botin_63EA		;63de   ; DE = s0; if (DE != 0) a 0x63EA
	ld de,00008h		;63e1
	ld hl,00001h		;63e4
	ld (063a6h),hl		;63e7   ; cobra_botin_v1 = 1; DE = 8
cobra_botin_63EA:
	ld hl,(063ach)		;63ea   ; cobra_botin_v4
	ld a,l			;63ed
	or h			;63ee
	ret z			;63ef   ; if (cobra_botin_v4 == 0) vuelve
	push de			;63f0
	ld hl,(063ach)		;63f1   ; cobra_botin_v4
	ld de,0000ah		;63f4
	call divide		;63f7
	ex de,hl			;63fa
	ld (063aah),hl		;63fb   ; cobra_botin_v3 = cobra_botin_v4%10
	ld hl,(063ach)		;63fe   ; cobra_botin_v4
	ld de,00064h		;6401
	call divide		;6404
	ld hl,(063aah)		;6407   ; cobra_botin_v3
	ld a,e			;640a
	sub l			;640b
	ld l,a			;640c
	ld a,d			;640d
	sbc a,h			;640e
	ld h,a			;640f
	ld de,0000ah		;6410
	call divide		;6413
	ld (063a8h),hl		;6416   ; cobra_botin_v2 = (cobra_botin_v4%100-cobra_botin_v3)/10
	ld hl,(063ach)		;6419   ; cobra_botin_v4
	ld de,003e8h		;641c
	call divide		;641f
	ld c,l			;6422
	ld b,h			;6423
	pop de			;6424
	push bc			;6425
	ld hl,(063a6h)		;6426   ; cobra_botin_v1
	ld a,l			;6429
	or h			;642a
	jp z,cobra_botin_6434		;642b   ; s0 = cobra_botin_v4/1000; if (cobra_botin_v1 == 0) a 0x6434
	ld hl,00001h		;642e
	jp cobra_botin_6446		;6431   ; a 0x6446
cobra_botin_6434:
	ld hl,00006h		;6434
	call compara_con_signo		;6437
	jp nc,cobra_botin_6443		;643a   ; if (6 >= DE) a 0x6443
	ld hl,00000h		;643d
	jp cobra_botin_6446		;6440   ; a 0x6446
cobra_botin_6443:
	ld hl,00001h		;6443
cobra_botin_6446:
	ld hl,(063aah)		;6446   ; cobra_botin_v3
	ld a,l			;6449
	or h			;644a
	jp z,cobra_botin_6467		;644b   ; if (cobra_botin_v3 == 0) a 0x6467
	ld hl,00007h		;644e
	push hl			;6451   ; Color: 7
	ld c,020h		;6452   ; Relleno: 32
	ld de,00001h		;6454   ; Cifras: 1
	ld hl,(063aah)		;6457   ; Numero: cobra_botin_v3
	call pon_numero		;645a   ; pon_numero(cobra_botin_v3, 1, 32, 7)
	pop bc			;645d   ; Fuera de la pila: Color
	ld de,00007h		;645e   ; Color: 7
	ld hl,064dbh		;6461   ; Texto: txt_64DB
	call pon_texto		;6464   ; pon_texto(txt_64DB, 7)
cobra_botin_6467:
	ld hl,(063a8h)		;6467   ; cobra_botin_v2
	ld a,l			;646a
	or h			;646b
	jp z,cobra_botin_6488		;646c   ; if (cobra_botin_v2 == 0) a 0x6488
	ld hl,00007h		;646f
	push hl			;6472   ; Color: 7
	ld c,020h		;6473   ; Relleno: 32
	ld de,00002h		;6475   ; Cifras: 2
	ld hl,(063a8h)		;6478   ; Numero: cobra_botin_v2
	call pon_numero		;647b   ; pon_numero(cobra_botin_v2, 2, 32, 7)
	pop bc			;647e   ; Fuera de la pila: Color
	ld de,00007h		;647f   ; Color: 7
	ld hl,064e3h		;6482   ; Texto: txt_64E3
	call pon_texto		;6485   ; pon_texto(txt_64E3, 7, s0)
cobra_botin_6488:
	pop bc			;6488   ; Fuera de la pila: un parametro
	ld a,c			;6489
	or b			;648a
	jp z,cobra_botin_64A6		;648b   ; BC = s0; if (BC == 0) a 0x64A6
	ld hl,00007h		;648e
	push hl			;6491   ; Color: 7
	ld l,c			;6492   ; Numero: BC
	ld h,b			;6493
	ld de,00002h		;6494   ; Cifras: 2
	ld c,020h		;6497   ; Relleno: 32
	call pon_numero		;6499   ; pon_numero(BC, 2, 32, 7)
	pop bc			;649c   ; Fuera de la pila: Color
	ld de,00007h		;649d   ; Color: 7
	ld hl,064ebh		;64a0   ; Texto: txt_64EB
	call pon_texto		;64a3   ; pon_texto(txt_64EB, 7)
cobra_botin_64A6:
	ld hl,064f2h		;64a6   ; Mensaje: ""
	call dice		;64a9   ; dice("")
	ld de,00007h		;64ac   ; Color: 7
	ld hl,064f3h		;64af   ; Texto: txt_64F3
	call pon_texto_vuelto		;64b2   ; pon_texto_vuelto(txt_64F3, 7)
	ld de,00007h		;64b5   ; Color: 7
	ld hl,064feh		;64b8   ; Texto: txt_64FE
	call pon_texto		;64bb   ; pon_texto(txt_64FE, 7)
	ld de,00007h		;64be   ; Color: 7
	ld hl,06502h		;64c1   ; Texto: txt_6502
	call pon_texto_vuelto		;64c4   ; pon_texto_vuelto(txt_6502, 7)
	ld hl,0650ah		;64c7   ; Mensaje: ""
	call dice		;64ca   ; r11 = dice("")
	ld hl,(063ach)		;64cd   ; cobra_botin_v4
	ex de,hl			;64d0
	ld hl,(0016eh)		;64d1   ; dinero
	add hl,de			;64d4
	ld (0016eh),hl		;64d5   ; dinero += cobra_botin_v4
	jp pinta_dinero		;64d8   ; -> pinta_dinero

; ----------------------------------------------------------------------
; DATOS txt_64DB: "copper "
;   0x64db..0x64e3  (8 bytes)
DATA_txt_64DB:
	defb 063h,06fh,070h,070h,065h,072h,020h,000h	; 64db  copper .

; ----------------------------------------------------------------------
; DATOS txt_64E3: "silver "
;   0x64e3..0x64eb  (8 bytes)
DATA_txt_64E3:
	defb 073h,069h,06ch,076h,065h,072h,020h,000h	; 64e3  silver .

; ----------------------------------------------------------------------
; DATOS txt_64EB: " gold!"
;   0x64eb..0x64f2  (7 bytes)
DATA_txt_64EB:
	defb 020h,067h,06fh,06ch,064h,021h,000h	; 64eb

; ----------------------------------------------------------------------
; DATOS vacio_64F2: Un texto vacio: solo pasa de linea
;   0x64f2..0x64f3  (1 bytes)
DATA_vacio_64F2:
	defb 000h	; 64f2

; ----------------------------------------------------------------------
; DATOS txt_64F3: "        ノ "
;   0x64f3..0x64fe  (11 bytes)
DATA_txt_64F3:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,0c9h,020h,000h	; 64f3          . .

; ----------------------------------------------------------------------
; DATOS txt_64FE: "コイン"
;   0x64fe..0x6502  (4 bytes)
DATA_txt_64FE:
	defb 0bah,0b2h,0ddh,000h	; 64fe

; ----------------------------------------------------------------------
; DATOS txt_6502: "ヲ ミツケタ!"
;   0x6502..0x650a  (8 bytes)
DATA_txt_6502:
	defb 0a6h,020h,0d0h,0c2h,0b9h,0c0h,021h,000h	; 6502  . ....!.

; ----------------------------------------------------------------------
; DATOS vacio_650A: Un texto vacio: solo pasa de linea
;   0x650a..0x650b  (1 bytes)
DATA_vacio_650A:
	defb 000h	; 650a

; ======================================================================
; CODIGO 0x650b..0x6550  (69 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Solo cuenta el monstruo si el rey ya lo ha encargado.
; ----------------------------------------------------------------------
cumple_mision:
	ld (063aeh),hl		;650b   ; cobra_botin_v5 = HL
	ld de,00008h		;650e
	ld hl,(063aeh)		;6511   ; cobra_botin_v5
	ld a,e			;6514
	sub l			;6515
	ld l,a			;6516
	ld a,d			;6517
	sbc a,h			;6518
	ld h,a			;6519
	add hl,hl			;651a
	ld de,00184h		;651b
	add hl,de			;651e
	ld a,(hl)			;651f
	inc hl			;6520
	and (hl)			;6521
	inc a			;6522
	ret nz			;6523   ; if (misiones[8-cobra_botin_v5] != -1) vuelve
	ld de,00008h		;6524
	ld hl,(063aeh)		;6527   ; cobra_botin_v5
	ld a,e			;652a
	sub l			;652b
	ld l,a			;652c
	ld a,d			;652d
	sbc a,h			;652e
	ld h,a			;652f
	add hl,hl			;6530
	ld de,00184h		;6531
	add hl,de			;6534
	ld de,00001h		;6535
	ld (hl),e			;6538
	inc hl			;6539
	ld (hl),d			;653a   ; misiones[8-cobra_botin_v5] = 1
	ld de,00007h		;653b   ; Color: 7
	ld hl,06550h		;653e   ; Texto: txt_6550
	call pon_texto_vuelto		;6541   ; pon_texto_vuelto(txt_6550, 7)
	ld hl,00005h		;6544   ; Ruido: 5
	call suena		;6547   ; r2 = suena(5)
	ld hl,06563h		;654a   ; ""
	jp dice		;654d   ; vuelve con dice("")

; ----------------------------------------------------------------------
; DATOS txt_6550: "コレデ 1ツ ヤクメヲ ハタシタ!"
;   0x6550..0x6563  (19 bytes)
DATA_txt_6550:
	defb 0bah,0dah,0c3h,0deh,020h,031h,0c2h,020h,0d4h,0b8h,0d2h,0a6h,020h,0cah,0c0h,0bch	; 6550  .... 1. .... ...
	defb 0c0h,021h,000h	; 6560

; ----------------------------------------------------------------------
; DATOS vacio_6563: Un texto vacio: solo pasa de linea
;   0x6563..0x6564  (1 bytes)
DATA_vacio_6563:
	defb 000h	; 6563

; ======================================================================
; CODIGO 0x6564..0x65b6  (82 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; azar(1, inteligencia), por 2 con la varita (9), por 1,5 con el amuleto (8) y por 3 con el baston (10) o el triangulo (11).
; ----------------------------------------------------------------------
dano_del_hechizo:
	ld hl,(0016ch)		;6564   ; Hasta: inteligencia
	ex de,hl			;6567
	ld hl,00001h		;6568   ; Desde: 1
	call azar		;656b   ; r1 = azar(1, inteligencia)
	ex de,hl			;656e
	ld hl,(00174h)		;656f   ; arma
	ld a,l			;6572
	sub 009h		;6573
	or h			;6575
	jp nz,dano_del_hechizo_657F		;6576   ; HL = arma; DE = r1; if (HL != 9) a 0x657F
	ex de,hl			;6579
	add hl,hl			;657a
	ex de,hl			;657b
	jp dano_del_hechizo_65B4		;657c   ; DE = DE*2; a 0x65B4
dano_del_hechizo_657F:
	ld hl,(00174h)		;657f   ; arma
	ld a,l			;6582
	sub 008h		;6583
	or h			;6585
	jp nz,dano_del_hechizo_659A		;6586   ; HL = arma; if (HL != 8) a 0x659A
	ex de,hl			;6589
	ld e,l			;658a
	ld d,h			;658b
	add hl,hl			;658c
	add hl,de			;658d
	ex de,hl			;658e
	ex de,hl			;658f
	ld de,00002h		;6590
	call divide		;6593
	ex de,hl			;6596
	jp dano_del_hechizo_65B4		;6597   ; HL = DE*3%2; DE = DE*3/2; a 0x65B4
dano_del_hechizo_659A:
	ld hl,(00174h)		;659a   ; arma
	ld a,l			;659d
	sub 00ah		;659e
	or h			;65a0
	jp z,dano_del_hechizo_65AE		;65a1   ; HL = arma; if (HL == 10) a 0x65AE
	ld hl,(00174h)		;65a4   ; arma
	ld a,l			;65a7
	sub 00bh		;65a8
	or h			;65aa
	jp nz,dano_del_hechizo_65B4		;65ab   ; HL = arma; if (HL != 11) a 0x65B4
dano_del_hechizo_65AE:
	ex de,hl			;65ae
	ld e,l			;65af
	ld d,h			;65b0
	add hl,hl			;65b1
	add hl,de			;65b2
	ex de,hl			;65b3   ; HL = DE; DE = DE*3
dano_del_hechizo_65B4:
	ex de,hl			;65b4
	ret			;65b5   ; vuelve con DE

; ----------------------------------------------------------------------
; DATOS apunta_trozo_v1: Variable de apunta_trozo
;   0x65b6..0x65b8  (2 bytes)
DATA_apunta_trozo_v1:
	defb 000h,000h	; 65b6

; ----------------------------------------------------------------------
; DATOS apunta_trozo_v2: Variable de apunta_trozo
;   0x65b8..0x65ba  (2 bytes)
DATA_apunta_trozo_v2:
	defb 000h,000h	; 65b8

; ----------------------------------------------------------------------
; DATOS apunta_trozo_v3: Variable de apunta_trozo
;   0x65ba..0x65bc  (2 bytes)
DATA_apunta_trozo_v3:
	defb 000h,000h	; 65ba

; ----------------------------------------------------------------------
; DATOS apunta_trozo_v4: Variable de apunta_trozo
;   0x65bc..0x65be  (2 bytes)
DATA_apunta_trozo_v4:
	defb 000h,000h	; 65bc

; ----------------------------------------------------------------------
; DATOS apunta_trozo_v5: Variable de apunta_trozo
;   0x65be..0x65c0  (2 bytes)
DATA_apunta_trozo_v5:
	defb 000h,000h	; 65be

; ======================================================================
; CODIGO 0x65c0..0x6860  (672 bytes)
; ======================================================================


apunta_trozo:
	ld (065bch),hl		;65c0   ; apunta_trozo_v4 = HL
	ld hl,(065bah)		;65c3   ; apunta_trozo_v3
	add hl,de			;65c6
	ld (065bah),hl		;65c7   ; apunta_trozo_v3 += DE
apunta_trozo_65CA:
	dec de			;65ca
	ld a,e			;65cb
	and d			;65cc
	inc a			;65cd
	ret z			;65ce   ; if (DE-1 == -1) vuelve; DE = DE-1
	ld hl,(065bch)		;65cf   ; apunta_trozo_v4
	ld a,(hl)			;65d2
	inc hl			;65d3
	ld (065bch),hl		;65d4   ; apunta_trozo_v4++
	ld hl,(065b8h)		;65d7   ; apunta_trozo_v2
	ld (hl),a			;65da   ; *apunta_trozo_v2 = *apunta_trozo_v4
	inc hl			;65db
	ld (065b8h),hl		;65dc   ; apunta_trozo_v2++
	jp apunta_trozo_65CA		;65df   ; a 0x65CA
recupera_trozo:
	ld (065beh),hl		;65e2   ; apunta_trozo_v5 = HL
	ld hl,(065bah)		;65e5   ; apunta_trozo_v3
	add hl,de			;65e8
	ld (065bah),hl		;65e9   ; apunta_trozo_v3 += DE
recupera_trozo_65EC:
	dec de			;65ec
	ld a,e			;65ed
	and d			;65ee
	inc a			;65ef
	ret z			;65f0   ; if (DE-1 == -1) vuelve; DE = DE-1
	ld hl,(065b8h)		;65f1   ; apunta_trozo_v2
	ld a,(hl)			;65f4
	inc hl			;65f5
	ld (065b8h),hl		;65f6   ; apunta_trozo_v2++
	ld hl,(065beh)		;65f9   ; apunta_trozo_v5
	ld (hl),a			;65fc   ; *apunta_trozo_v5 = *apunta_trozo_v2
	inc hl			;65fd
	ld (065beh),hl		;65fe   ; apunta_trozo_v5++
	jp recupera_trozo_65EC		;6601   ; a 0x65EC
guarda_estado:
	ld hl,00000h		;6604
	ld (065bah),hl		;6607   ; apunta_trozo_v3 = 0
	ld hl,00398h		;660a   ; Cuantos bytes: 920
	call alloc		;660d   ; alloc(920)
	ld (065b6h),hl		;6610   ; apunta_trozo_v1 = r1
	ld (065b8h),hl		;6613   ; apunta_trozo_v2 = r1
	ld de,00028h		;6616   ; Cuantos bytes: 40
	ld hl,0049eh		;6619   ; Que: comprados
	call apunta_trozo		;661c   ; apunta_trozo(comprados, 40)
	ld de,00002h		;661f   ; Cuantos bytes: 2
	ld hl,028bfh		;6622   ; Que: regalo_de_la_princesa_bis
	call apunta_trozo		;6625   ; apunta_trozo(regalo_de_la_princesa_bis, 2)
	ld de,00002h		;6628   ; Cuantos bytes: 2
	ld hl,00482h		;662b   ; Que: pasos_de_hambre
	call apunta_trozo		;662e   ; apunta_trozo(pasos_de_hambre, 2)
	ld de,00002h		;6631   ; Cuantos bytes: 2
	ld hl,00484h		;6634   ; Que: monstruos
	call apunta_trozo		;6637   ; apunta_trozo(monstruos, 2)
	ld de,00002h		;663a   ; Cuantos bytes: 2
	ld hl,00486h		;663d   ; Que: vehiculos
	call apunta_trozo		;6640   ; apunta_trozo(vehiculos, 2)
	ld de,00002h		;6643   ; Cuantos bytes: 2
	ld hl,00488h		;6646   ; Que: pide_disco_del_juego_v1
	call apunta_trozo		;6649   ; apunta_trozo(pide_disco_del_juego_v1, 2)
	ld de,00002h		;664c   ; Cuantos bytes: 2
	ld hl,0048ah		;664f   ; Que: pide_disco_del_juego_v2
	call apunta_trozo		;6652   ; apunta_trozo(pide_disco_del_juego_v2, 2)
	ld de,00002h		;6655   ; Cuantos bytes: 2
	ld hl,0048ch		;6658   ; Que: pide_disco_del_juego_v3
	call apunta_trozo		;665b   ; apunta_trozo(pide_disco_del_juego_v3, 2)
	ld de,00002h		;665e   ; Cuantos bytes: 2
	ld hl,0048eh		;6661   ; Que: sitio
	call apunta_trozo		;6664   ; apunta_trozo(sitio, 2)
	ld de,00002h		;6667   ; Cuantos bytes: 2
	ld hl,00490h		;666a   ; Que: sitio_de_antes
	call apunta_trozo		;666d   ; apunta_trozo(sitio_de_antes, 2)
	ld de,00002h		;6670   ; Cuantos bytes: 2
	ld hl,00492h		;6673   ; Que: pide_disco_del_juego_v4
	call apunta_trozo		;6676   ; apunta_trozo(pide_disco_del_juego_v4, 2)
	ld de,00002h		;6679   ; Cuantos bytes: 2
	ld hl,00494h		;667c   ; Que: pide_disco_del_juego_v5
	call apunta_trozo		;667f   ; apunta_trozo(pide_disco_del_juego_v5, 2)
	ld de,00002h		;6682   ; Cuantos bytes: 2
	ld hl,00496h		;6685   ; Que: es_lord_british
	call apunta_trozo		;6688   ; apunta_trozo(es_lord_british, 2)
	ld de,00002h		;668b   ; Cuantos bytes: 2
	ld hl,00498h		;668e   ; Que: pide_disco_del_juego_v6
	call apunta_trozo		;6691   ; apunta_trozo(pide_disco_del_juego_v6, 2)
	ld de,00002h		;6694   ; Cuantos bytes: 2
	ld hl,0049ah		;6697   ; Que: ultima_cosa
	call apunta_trozo		;669a   ; apunta_trozo(ultima_cosa, 2)
	ld de,00002h		;669d   ; Cuantos bytes: 2
	ld hl,0049ch		;66a0   ; Que: pasos
	call apunta_trozo		;66a3   ; apunta_trozo(pasos, 2)
	ld de,00002h		;66a6   ; Cuantos bytes: 2
	ld hl,004c8h		;66a9   ; Que: px
	call apunta_trozo		;66ac   ; apunta_trozo(px, 2)
	ld de,00002h		;66af   ; Cuantos bytes: 2
	ld hl,004cah		;66b2   ; Que: py
	call apunta_trozo		;66b5   ; apunta_trozo(py, 2)
	ld de,00002h		;66b8   ; Cuantos bytes: 2
	ld hl,004cch		;66bb   ; Que: pide_disco_del_juego_v7
	call apunta_trozo		;66be   ; apunta_trozo(pide_disco_del_juego_v7, 2)
	ld de,00002h		;66c1   ; Cuantos bytes: 2
	ld hl,004ceh		;66c4   ; Que: estado_en_pantalla
	call apunta_trozo		;66c7   ; apunta_trozo(estado_en_pantalla, 2)
	ld de,00002h		;66ca   ; Cuantos bytes: 2
	ld hl,004d0h		;66cd   ; Que: pide_disco_del_juego_v8
	call apunta_trozo		;66d0   ; apunta_trozo(pide_disco_del_juego_v8, 2)
	ld de,00002h		;66d3   ; Cuantos bytes: 2
	ld hl,004d2h		;66d6   ; Que: pide_disco_del_juego_v9
	call apunta_trozo		;66d9   ; apunta_trozo(pide_disco_del_juego_v9, 2)
	ld de,00002h		;66dc   ; Cuantos bytes: 2
	ld hl,004d4h		;66df   ; Que: pide_disco_del_juego_v10
	call apunta_trozo		;66e2   ; apunta_trozo(pide_disco_del_juego_v10, 2)
	ld de,00002h		;66e5   ; Cuantos bytes: 2
	ld hl,004d6h		;66e8   ; Que: pide_disco_del_juego_v11
	call apunta_trozo		;66eb   ; apunta_trozo(pide_disco_del_juego_v11, 2)
	ld de,00002h		;66ee   ; Cuantos bytes: 2
	ld hl,004d8h		;66f1   ; Que: pide_disco_del_juego_v12
	call apunta_trozo		;66f4   ; apunta_trozo(pide_disco_del_juego_v12, 2)
	ld de,000b4h		;66f7   ; Cuantos bytes: 180
	ld hl,0014ah		;66fa   ; Que: nombre
	call apunta_trozo		;66fd   ; apunta_trozo(nombre, 180)
	ld de,00280h		;6700   ; Cuantos bytes: 640
	ld hl,001feh		;6703   ; Que: cosas
	call apunta_trozo		;6706   ; apunta_trozo(cosas, 640)
	ld de,00398h		;6709   ; Cuantos bytes: 920
	ld hl,(065b6h)		;670c   ; De donde: apunta_trozo_v1
	call copia_a_vram		;670f   ; r29 = copia_a_vram(apunta_trozo_v1, 920, BC?)
	ld hl,(065b6h)		;6712   ; apunta_trozo_v1
	jp free		;6715   ; vuelve con free(apunta_trozo_v1, DE?)
recupera_estado:
	ld hl,00000h		;6718
	ld (065bah),hl		;671b   ; apunta_trozo_v3 = 0
	ld hl,00398h		;671e   ; Cuantos bytes: 920
	call alloc		;6721   ; alloc(920)
	ld (065b6h),hl		;6724   ; apunta_trozo_v1 = r1
	ld de,00398h		;6727   ; Cuantos bytes: 920
	ld hl,(065b6h)		;672a   ; A donde: apunta_trozo_v1
	call copia_de_vram		;672d   ; copia_de_vram(apunta_trozo_v1, 920, BC?)
	ld hl,(065b6h)		;6730   ; apunta_trozo_v1
	ld (065b8h),hl		;6733   ; apunta_trozo_v2 = apunta_trozo_v1
	ld de,00028h		;6736   ; Cuantos bytes: 40
	ld hl,0049eh		;6739   ; A donde: comprados
	call recupera_trozo		;673c   ; recupera_trozo(comprados, 40)
	ld de,00002h		;673f   ; Cuantos bytes: 2
	ld hl,028bfh		;6742   ; A donde: regalo_de_la_princesa_bis
	call recupera_trozo		;6745   ; recupera_trozo(regalo_de_la_princesa_bis, 2)
	ld de,00002h		;6748   ; Cuantos bytes: 2
	ld hl,00482h		;674b   ; A donde: pasos_de_hambre
	call recupera_trozo		;674e   ; recupera_trozo(pasos_de_hambre, 2)
	ld de,00002h		;6751   ; Cuantos bytes: 2
	ld hl,00484h		;6754   ; A donde: monstruos
	call recupera_trozo		;6757   ; recupera_trozo(monstruos, 2)
	ld de,00002h		;675a   ; Cuantos bytes: 2
	ld hl,00486h		;675d   ; A donde: vehiculos
	call recupera_trozo		;6760   ; recupera_trozo(vehiculos, 2)
	ld de,00002h		;6763   ; Cuantos bytes: 2
	ld hl,00488h		;6766   ; A donde: pide_disco_del_juego_v1
	call recupera_trozo		;6769   ; recupera_trozo(pide_disco_del_juego_v1, 2)
	ld de,00002h		;676c   ; Cuantos bytes: 2
	ld hl,0048ah		;676f   ; A donde: pide_disco_del_juego_v2
	call recupera_trozo		;6772   ; recupera_trozo(pide_disco_del_juego_v2, 2)
	ld de,00002h		;6775   ; Cuantos bytes: 2
	ld hl,0048ch		;6778   ; A donde: pide_disco_del_juego_v3
	call recupera_trozo		;677b   ; recupera_trozo(pide_disco_del_juego_v3, 2)
	ld de,00002h		;677e   ; Cuantos bytes: 2
	ld hl,0048eh		;6781   ; A donde: sitio
	call recupera_trozo		;6784   ; recupera_trozo(sitio, 2)
	ld de,00002h		;6787   ; Cuantos bytes: 2
	ld hl,00490h		;678a   ; A donde: sitio_de_antes
	call recupera_trozo		;678d   ; recupera_trozo(sitio_de_antes, 2)
	ld de,00002h		;6790   ; Cuantos bytes: 2
	ld hl,00492h		;6793   ; A donde: pide_disco_del_juego_v4
	call recupera_trozo		;6796   ; recupera_trozo(pide_disco_del_juego_v4, 2)
	ld de,00002h		;6799   ; Cuantos bytes: 2
	ld hl,00494h		;679c   ; A donde: pide_disco_del_juego_v5
	call recupera_trozo		;679f   ; recupera_trozo(pide_disco_del_juego_v5, 2)
	ld de,00002h		;67a2   ; Cuantos bytes: 2
	ld hl,00496h		;67a5   ; A donde: es_lord_british
	call recupera_trozo		;67a8   ; recupera_trozo(es_lord_british, 2)
	ld de,00002h		;67ab   ; Cuantos bytes: 2
	ld hl,00498h		;67ae   ; A donde: pide_disco_del_juego_v6
	call recupera_trozo		;67b1   ; recupera_trozo(pide_disco_del_juego_v6, 2)
	ld de,00002h		;67b4   ; Cuantos bytes: 2
	ld hl,0049ah		;67b7   ; A donde: ultima_cosa
	call recupera_trozo		;67ba   ; recupera_trozo(ultima_cosa, 2)
	ld de,00002h		;67bd   ; Cuantos bytes: 2
	ld hl,0049ch		;67c0   ; A donde: pasos
	call recupera_trozo		;67c3   ; recupera_trozo(pasos, 2)
	ld de,00002h		;67c6   ; Cuantos bytes: 2
	ld hl,004c8h		;67c9   ; A donde: px
	call recupera_trozo		;67cc   ; recupera_trozo(px, 2)
	ld de,00002h		;67cf   ; Cuantos bytes: 2
	ld hl,004cah		;67d2   ; A donde: py
	call recupera_trozo		;67d5   ; recupera_trozo(py, 2)
	ld de,00002h		;67d8   ; Cuantos bytes: 2
	ld hl,004cch		;67db   ; A donde: pide_disco_del_juego_v7
	call recupera_trozo		;67de   ; recupera_trozo(pide_disco_del_juego_v7, 2)
	ld de,00002h		;67e1   ; Cuantos bytes: 2
	ld hl,004ceh		;67e4   ; A donde: estado_en_pantalla
	call recupera_trozo		;67e7   ; recupera_trozo(estado_en_pantalla, 2)
	ld de,00002h		;67ea   ; Cuantos bytes: 2
	ld hl,004d0h		;67ed   ; A donde: pide_disco_del_juego_v8
	call recupera_trozo		;67f0   ; recupera_trozo(pide_disco_del_juego_v8, 2)
	ld de,00002h		;67f3   ; Cuantos bytes: 2
	ld hl,004d2h		;67f6   ; A donde: pide_disco_del_juego_v9
	call recupera_trozo		;67f9   ; recupera_trozo(pide_disco_del_juego_v9, 2)
	ld de,00002h		;67fc   ; Cuantos bytes: 2
	ld hl,004d4h		;67ff   ; A donde: pide_disco_del_juego_v10
	call recupera_trozo		;6802   ; recupera_trozo(pide_disco_del_juego_v10, 2)
	ld de,00002h		;6805   ; Cuantos bytes: 2
	ld hl,004d6h		;6808   ; A donde: pide_disco_del_juego_v11
	call recupera_trozo		;680b   ; recupera_trozo(pide_disco_del_juego_v11, 2)
	ld de,00002h		;680e   ; Cuantos bytes: 2
	ld hl,004d8h		;6811   ; A donde: pide_disco_del_juego_v12
	call recupera_trozo		;6814   ; recupera_trozo(pide_disco_del_juego_v12, 2)
	ld de,000b4h		;6817   ; Cuantos bytes: 180
	ld hl,0014ah		;681a   ; A donde: nombre
	call recupera_trozo		;681d   ; recupera_trozo(nombre, 180)
	ld de,00280h		;6820   ; Cuantos bytes: 640
	ld hl,001feh		;6823   ; A donde: cosas
	call recupera_trozo		;6826   ; r29 = recupera_trozo(cosas, 640)
	ld hl,(065b6h)		;6829   ; apunta_trozo_v1
	jp free		;682c   ; vuelve con free(apunta_trozo_v1, DE?)
espera_tecla:
	push hl			;682f
	call lee_tecla		;6830   ; r1 = lee_tecla((char)HL)
	push af			;6833
	or a			;6834
	jp nz,espera_tecla_6841		;6835   ; s0 = HL; s1 = r1; if (r1) a 0x6841
	ld hl,00003h		;6838   ; Cuanto: 3
	call espera		;683b   ; r2 = espera(3)
	jp espera_tecla_6847		;683e   ; a 0x6847
espera_tecla_6841:
	ld hl,00001h		;6841   ; Cuanto: 1
	call espera		;6844   ; espera(1)
espera_tecla_6847:
	pop af			;6847
	pop hl			;6848
	or a			;6849
	jp z,espera_tecla		;684a   ; HL = s0; A = hi(s1); if (!hi(s1)) a 0x682F
	ret			;684d   ; vuelve con A
dice:		; Una linea de los mensajes, que se desplazan
	ld de,00007h		;684e   ; Color: 7
	call pon_texto_vuelto		;6851   ; pon_texto_vuelto(HL, 7)
	call sube_mensajes		;6854   ; r2 = sube_mensajes()
	ld de,00018h		;6857
	ld hl,00001h		;685a
	jp situa		;685d   ; vuelve con situa(1, 24)

; ----------------------------------------------------------------------
; DATOS es_vocal_v1: Variable de es_vocal
;   0x6860..0x6862  (2 bytes)
DATA_es_vocal_v1:
	defb 000h,000h	; 6860

; ----------------------------------------------------------------------
; DATOS es_vocal_v2: Variable de es_vocal
;   0x6862..0x6864  (2 bytes)
DATA_es_vocal_v2:
	defb 000h,000h	; 6862

; ======================================================================
; CODIGO 0x6864..0x6902  (158 bytes)
; ======================================================================


es_vocal:
	call toupper		;6864   ; r1 = toupper(A)
	cp 041h		;6867
	jp z,es_vocal_6880		;6869   ; A = r1; if (r1 == 65'A') a 0x6880
	cp 045h		;686c
	jp z,es_vocal_6880		;686e   ; if (A == 69'E') a 0x6880
	cp 049h		;6871
	jp z,es_vocal_6880		;6873   ; if (A == 73'I') a 0x6880
	cp 04fh		;6876
	jp z,es_vocal_6880		;6878   ; if (A == 79'O') a 0x6880
	cp 055h		;687b
	jp nz,es_vocal_6884		;687d   ; if (A != 85'U') a 0x6884
es_vocal_6880:
	ld hl,00001h		;6880
	ret			;6883
es_vocal_6884:
	ld hl,00000h		;6884
	ret			;6887

; ----------------------------------------------------------------------
; Experiencia / 1.000 + 1: el nivel es solo eso.
; ----------------------------------------------------------------------
nivel:		; La experiencia entre mil, mas uno
	ld hl,(00170h)		;6888   ; experiencia
	ld de,003e8h		;688b
	call divide		;688e
	inc hl			;6891
	ret			;6892   ; vuelve con experiencia/1000+1
continente:		; 0 a 3: el cuarto del mapa en que cae (HL, DE)
	ld (06862h),hl		;6893   ; es_vocal_v2 = HL
	ex de,hl			;6896
	ld (06860h),hl		;6897   ; es_vocal_v1 = DE
	ld hl,(06862h)		;689a   ; es_vocal_v2
	ex de,hl			;689d
	ld hl,00053h		;689e
	call compara_con_signo		;68a1
	jp nc,continente_68AD		;68a4   ; DE = es_vocal_v2; if (83 >= DE) a 0x68AD
	ld bc,00001h		;68a7
	jp continente_68B0		;68aa   ; BC = 1; a 0x68B0
continente_68AD:
	ld bc,00000h		;68ad   ; BC = 0
continente_68B0:
	ld hl,(06860h)		;68b0   ; es_vocal_v1
	ex de,hl			;68b3
	ld hl,0004dh		;68b4
	call compara_con_signo		;68b7
	jp nc,continente_68C3		;68ba   ; if (77 >= es_vocal_v1) a 0x68C3
	ld hl,00001h		;68bd
	jp continente_68C6		;68c0   ; HL = 1; a 0x68C6
continente_68C3:
	ld hl,00000h		;68c3   ; HL = 0
continente_68C6:
	add hl,hl			;68c6
	add hl,bc			;68c7
	ret			;68c8
lee_orden:
	ld hl,00007h		;68c9   ; Color del cursor: 7
	call lee_tecla		;68cc   ; r1 = lee_tecla(7)
	call toupper		;68cf   ; r2 = toupper(r1)
	push af			;68d2
	or a			;68d3
	jp nz,lee_orden_68E0		;68d4   ; s0 = r2; if (r2) a 0x68E0
	ld hl,00003h		;68d7   ; Cuanto: 3
	call espera		;68da   ; r3 = espera(3)
	jp lee_orden_68E6		;68dd   ; HL = r3; a 0x68E6
lee_orden_68E0:
	ld hl,00001h		;68e0   ; Cuanto: 1
	call espera		;68e3   ; r4 = espera(1); HL = r4
lee_orden_68E6:
	pop af			;68e6
	ret			;68e7   ; vuelve con HL
espera_orden_un_rato:
	ld hl,00000h		;68e8   ; HL = 0
espera_orden_un_rato_68EB:
	push hl			;68eb
	call lee_orden		;68ec   ; r1 = lee_orden()
	ld c,a			;68ef
	pop hl			;68f0
	inc hl			;68f1
	inc c			;68f2
	dec c			;68f3
	jp nz,espera_orden_un_rato_6900		;68f4   ; HL = HL+1; C = (char)r1; if ((char)r1) a 0x6900
	ld de,005dch		;68f7   ; pide_disco_del_juego_v16
	call compara_con_signo		;68fa
	jp c,espera_orden_un_rato_68EB		;68fd   ; if (HL < pide_disco_del_juego_v16) a 0x68EB
espera_orden_un_rato_6900:
	ld a,c			;6900
	ret			;6901

; ----------------------------------------------------------------------
; DATOS marco_de_preparar_v1: Variable de marco_de_preparar
;   0x6902..0x6903  (1 bytes)
DATA_marco_de_preparar_v1:
	defb 000h	; 6902

; ----------------------------------------------------------------------
; DATOS marco_de_preparar_v2: Variable de marco_de_preparar
;   0x6903..0x6905  (2 bytes)
DATA_marco_de_preparar_v2:
	defb 000h,000h	; 6903

; ----------------------------------------------------------------------
; DATOS marco_de_preparar_v3: Variable de marco_de_preparar
;   0x6905..0x6907  (2 bytes)
DATA_marco_de_preparar_v3:
	defb 000h,000h	; 6905

; ----------------------------------------------------------------------
; DATOS marco_de_preparar_v4: Variable de marco_de_preparar
;   0x6907..0x6909  (2 bytes)
DATA_marco_de_preparar_v4:
	defb 000h,000h	; 6907

; ======================================================================
; CODIGO 0x6909..0x6940  (55 bytes)
; ======================================================================


marco_de_preparar:
	call barra_de_arriba		;6909   ; barra_de_arriba()
	call barra_de_abajo		;690c   ; barra_de_abajo()
	ld hl,00000h		;690f
	push hl			;6912   ; Color: 0
	ld hl,00097h		;6913
	push hl			;6916   ; A y: 151
	ld bc,001e3h		;6917   ; A x: 483
	ld de,00008h		;691a   ; De y: 8
	ld hl,0001ch		;691d   ; De x: 28
	call rellena		;6920   ; rellena(28, 8, 483, 151, 0)
	pop bc			;6923   ; Fuera de la pila: A y
	pop bc			;6924   ; Fuera de la pila: Color
	ld de,00000h		;6925   ; Renglon: 0
	ld hl,0000ah		;6928   ; Columna: 10
	call adorno_izquierdo		;692b   ; adorno_izquierdo(10, 0)
	ld de,00007h		;692e   ; Color: 7
	ld hl,06940h		;6931   ; Texto: txt_6940
	call pon_texto_vuelto		;6934   ; r5 = pon_texto_vuelto(txt_6940, 7)
	ld de,00000h		;6937
	ld hl,00015h		;693a
	jp adorno_derecho		;693d   ; vuelve con adorno_derecho(21, 0)

; ----------------------------------------------------------------------
; DATOS txt_6940: " ジュンビスル "
;   0x6940..0x694b  (11 bytes)
DATA_txt_6940:
	defb 020h,0bch,0deh,0adh,0ddh,0cbh,0deh,0bdh,0d9h,020h,000h	; 6940   ........ .

; ======================================================================
; CODIGO 0x694b..0x6aa6  (347 bytes)
; ======================================================================


vuelve_al_marco:
	ld hl,00001h		;694b
	push hl			;694e   ; Color: 1
	ld hl,00006h		;694f
	push hl			;6952   ; A y: 6
	ld bc,0015fh		;6953   ; A x: 351
	ld de,00000h		;6956   ; De y: 0
	ld hl,000a0h		;6959   ; De x: 160
	call rellena		;695c   ; rellena(160, 0, 351, 6, 1)
	pop bc			;695f   ; Fuera de la pila: A y
	pop bc			;6960   ; Fuera de la pila: Color
	ld hl,00007h		;6961
	push hl			;6964   ; Color: 7
	ld hl,00007h		;6965
	push hl			;6968   ; A y: 7
	ld bc,0015fh		;6969   ; A x: 351
	ld de,00007h		;696c   ; De y: 7
	ld hl,000a0h		;696f   ; De x: 160
	call linea		;6972   ; r2 = linea(160, 7, 351, 7, 7)
	pop bc			;6975   ; Fuera de la pila: A y
	pop bc			;6976   ; Fuera de la pila: Color
	ld hl,00001h		;6977
	ld (004ceh),hl		;697a   ; estado_en_pantalla = 1
	ret			;697d
elige_de_la_lista:
	ld (06907h),hl		;697e   ; marco_de_preparar_v4 = HL
	ex de,hl			;6981
	ld (06905h),hl		;6982   ; marco_de_preparar_v3 = DE
	push bc			;6985   ; Primer parametro de marco_de_preparar: BC
	ld hl,00000h		;6986
	ld (06903h),hl		;6989   ; marco_de_preparar_v2 = 0
	ld a,061h		;698c
	ld (06902h),a		;698e   ; marco_de_preparar_v1 = 97
	call marco_de_preparar		;6991   ; marco_de_preparar(BC)
	pop bc			;6994   ; Fuera de la pila: un parametro
	push bc			;6995   ; s0 = BC
elige_de_la_lista_6996:
	call pila_6		;6996
	call compara_bc_con_signo		;6999
	jp c,elige_de_la_lista_69B8		;699c   ; DE = ?; if (arg4 < BC) a 0x69B8
	ld l,c			;699f
	ld h,b			;69a0
	add hl,hl			;69a1
	ex de,hl			;69a2
	ld hl,(06907h)		;69a3   ; marco_de_preparar_v4
	add hl,de			;69a6
	ld a,(hl)			;69a7
	inc hl			;69a8
	or (hl)			;69a9
	jp z,elige_de_la_lista_69B4		;69aa   ; if (*(int*)(marco_de_preparar_v4+BC*2) == 0) a 0x69B4
	ld hl,(06903h)		;69ad   ; marco_de_preparar_v2
	inc hl			;69b0
	ld (06903h),hl		;69b1   ; marco_de_preparar_v2++
elige_de_la_lista_69B4:
	inc bc			;69b4
	jp elige_de_la_lista_6996		;69b5   ; BC = BC+1; a 0x6996
elige_de_la_lista_69B8:
	ld hl,(06903h)		;69b8   ; marco_de_preparar_v2
	ld de,00002h		;69bb
	call divide		;69be
	ld de,0000ah		;69c1
	ld a,e			;69c4
	sub l			;69c5
	ld l,a			;69c6
	ld a,d			;69c7
	sbc a,h			;69c8
	ld h,a			;69c9
	ld (06903h),hl		;69ca   ; marco_de_preparar_v2 = 10-marco_de_preparar_v2/2
	pop bc			;69cd
	push bc			;69ce   ; BC = s0
elige_de_la_lista_69CF:
	call pila_6		;69cf
	call compara_bc_con_signo		;69d2
	jp c,elige_de_la_lista_6A2A		;69d5   ; DE = ?; if (arg4 < BC) a 0x6A2A
	ld l,c			;69d8
	ld h,b			;69d9
	add hl,hl			;69da
	ex de,hl			;69db
	ld hl,(06907h)		;69dc   ; marco_de_preparar_v4
	add hl,de			;69df
	ld a,(hl)			;69e0
	inc hl			;69e1
	or (hl)			;69e2
	jp z,elige_de_la_lista_6A1F		;69e3   ; DE = BC*2; if (*(int*)(marco_de_preparar_v4+DE) == 0) a 0x6A1F
	push bc			;69e6   ; Tercer parametro: BC
	ld hl,(06903h)		;69e7   ; Renglon: marco_de_preparar_v2
	ex de,hl			;69ea
	ld hl,0000ah		;69eb   ; Columna: 10
	call situa		;69ee   ; r2 = situa(10, marco_de_preparar_v2)
	ld de,00007h		;69f1   ; Color: 7
	ld a,(06902h)		;69f4   ; marco_de_preparar_v1
	call pon_letra		;69f7   ; pon_letra(r2, 7)
	ld de,00007h		;69fa   ; Color: 7
	ld hl,06aa6h		;69fd   ; Texto: txt_6AA6
	call pon_texto		;6a00   ; pon_texto(txt_6AA6, 7, BC)
	pop bc			;6a03   ; Fuera de la pila: un parametro
	push bc			;6a04
	ld l,c			;6a05
	ld h,b			;6a06
	add hl,hl			;6a07
	ex de,hl			;6a08
	ld hl,(06905h)		;6a09   ; marco_de_preparar_v3
	add hl,de			;6a0c
	ld e,(hl)			;6a0d   ; Texto: *(int*)(marco_de_preparar_v3+BC*2)
	inc hl			;6a0e
	ld d,(hl)			;6a0f
	ex de,hl			;6a10
	ld de,00007h		;6a11   ; Color: 7
	call pon_texto		;6a14   ; pon_texto(*(int*)(marco_de_preparar_v3+BC*2), 7)
	ld hl,(06903h)		;6a17   ; marco_de_preparar_v2
	inc hl			;6a1a
	ld (06903h),hl		;6a1b   ; marco_de_preparar_v2++
	pop bc			;6a1e
elige_de_la_lista_6A1F:
	ld a,(06902h)		;6a1f   ; marco_de_preparar_v1
	inc a			;6a22
	ld (06902h),a		;6a23   ; marco_de_preparar_v1 = marco_de_preparar_v1+1
	inc bc			;6a26
	jp elige_de_la_lista_69CF		;6a27   ; BC = BC+1; a 0x69CF
elige_de_la_lista_6A2A:
	ld de,00018h		;6a2a   ; Renglon: 24
	ld hl,00008h		;6a2d   ; Columna: 8
	call situa		;6a30   ; situa(8, 24)
	ld hl,00007h		;6a33   ; Color del cursor: 7
	call espera_tecla		;6a36   ; r7 = espera_tecla(7)
	call tolower		;6a39   ; tolower(r7)
	ld (06902h),a		;6a3c   ; marco_de_preparar_v1 = r8
	pop bc			;6a3f
	ld hl,00061h		;6a40
	add hl,bc			;6a43
	ld a,(06902h)		;6a44   ; marco_de_preparar_v1
	sub l			;6a47
	ld (06902h),a		;6a48   ; marco_de_preparar_v1 = marco_de_preparar_v1-(char)(s0+97)
	ld hl,06902h		;6a4b   ; marco_de_preparar_v1
	ld l,(hl)			;6a4e
	ld h,000h		;6a4f
	call compara_bc_con_signo		;6a51
	jp c,elige_de_la_lista_6A66		;6a54   ; if (marco_de_preparar_v1 < s0) a 0x6A66
	call pila_4		;6a57
	ld a,(06902h)		;6a5a   ; marco_de_preparar_v1
	ld e,a			;6a5d
	ld d,000h		;6a5e
	call compara_con_signo		;6a60
	jp nc,elige_de_la_lista_6A6C		;6a63   ; DE = marco_de_preparar_v1; if (arg4 >= DE) a 0x6A6C
elige_de_la_lista_6A66:
	call pila_6		;6a66
	jp elige_de_la_lista_6A8A		;6a69   ; HL = arg5; DE = ?; a 0x6A8A
elige_de_la_lista_6A6C:
	ld hl,06902h		;6a6c   ; marco_de_preparar_v1
	ld l,(hl)			;6a6f
	ld h,000h		;6a70
	add hl,hl			;6a72
	ex de,hl			;6a73
	ld hl,(06907h)		;6a74   ; marco_de_preparar_v4
	add hl,de			;6a77
	ld a,(hl)			;6a78
	inc hl			;6a79
	or (hl)			;6a7a
	jp z,elige_de_la_lista_6A87		;6a7b   ; DE = marco_de_preparar_v1*2; if (*(int*)(marco_de_preparar_v4+DE) == 0) a 0x6A87
	ld hl,06902h		;6a7e   ; marco_de_preparar_v1
	ld l,(hl)			;6a81
	ld h,000h		;6a82
	jp elige_de_la_lista_6A8A		;6a84   ; HL = marco_de_preparar_v1; a 0x6A8A
elige_de_la_lista_6A87:
	call pila_6		;6a87   ; HL = arg5; DE = ?
elige_de_la_lista_6A8A:
	push hl			;6a8a
	add hl,hl			;6a8b
	ex de,hl			;6a8c
	ld hl,(06905h)		;6a8d   ; marco_de_preparar_v3
	add hl,de			;6a90
	ld e,(hl)			;6a91   ; Texto: *(int*)(marco_de_preparar_v3+HL*2)
	inc hl			;6a92
	ld d,(hl)			;6a93
	ex de,hl			;6a94
	ld de,00007h		;6a95   ; Color: 7
	call pon_texto		;6a98   ; pon_texto(*(int*)(marco_de_preparar_v3+HL*2), 7)
	ld hl,06aa9h		;6a9b   ; Mensaje: ""
	call dice		;6a9e   ; dice("")
	call vuelve_al_marco		;6aa1   ; r11 = vuelve_al_marco()
	pop hl			;6aa4
	ret			;6aa5   ; vuelve con HL

; ----------------------------------------------------------------------
; DATOS txt_6AA6: ") "
;   0x6aa6..0x6aa9  (3 bytes)
DATA_txt_6AA6:
	defb 029h,020h,000h	; 6aa6

; ----------------------------------------------------------------------
; DATOS vacio_6AA9: Un texto vacio: solo pasa de linea
;   0x6aa9..0x6aaa  (1 bytes)
DATA_vacio_6AA9:
	defb 000h	; 6aa9

; ======================================================================
; CODIGO 0x6aaa..0x6acd  (35 bytes)
; ======================================================================


prepara_arma:
	ld de,00007h		;6aaa   ; Color: 7
	ld hl,06acdh		;6aad   ; Texto: txt_6ACD
	call pon_texto_vuelto		;6ab0   ; pon_texto_vuelto(txt_6ACD, 7)
	ld hl,(00174h)		;6ab3   ; arma
	push hl			;6ab6   ; La de ahora: arma
	ld hl,0000fh		;6ab7
	push hl			;6aba   ; Hasta: 15
	ld bc,00000h		;6abb   ; Desde: 0
	ld de,06d62h		;6abe   ; Nombres: nombres_de_armas
	ld hl,001aah		;6ac1   ; Cantidades: 426
	call elige_de_la_lista		;6ac4   ; r2 = elige_de_la_lista(426, nombres_de_armas, 0, 15, arma)
	pop bc			;6ac7   ; Fuera de la pila: Hasta
	pop bc			;6ac8   ; Fuera de la pila: La de ahora
	ld (00174h),hl		;6ac9   ; arma = r2
	ret			;6acc

; ----------------------------------------------------------------------
; DATOS txt_6ACD: " ブキ : "
;   0x6acd..0x6ad5  (8 bytes)
DATA_txt_6ACD:
	defb 020h,0cch,0deh,0b7h,020h,03ah,020h,000h	; 6acd   ... : .

; ======================================================================
; CODIGO 0x6ad5..0x6af8  (35 bytes)
; ======================================================================


prepara_armadura:
	ld de,00007h		;6ad5   ; Color: 7
	ld hl,06af8h		;6ad8   ; Texto: txt_6AF8
	call pon_texto_vuelto		;6adb   ; pon_texto_vuelto(txt_6AF8, 7)
	ld hl,(00178h)		;6ade   ; armadura
	push hl			;6ae1   ; La de ahora: armadura
	ld hl,00005h		;6ae2
	push hl			;6ae5   ; Hasta: 5
	ld bc,00000h		;6ae6   ; Desde: 0
	ld de,06ecdh		;6ae9   ; Nombres: nombres_de_armaduras
	ld hl,0019eh		;6aec   ; Cantidades: 414
	call elige_de_la_lista		;6aef   ; r2 = elige_de_la_lista(414, nombres_de_armaduras, 0, 5, armadura)
	pop bc			;6af2   ; Fuera de la pila: Hasta
	pop bc			;6af3   ; Fuera de la pila: La de ahora
	ld (00178h),hl		;6af4   ; armadura = r2
	ret			;6af7

; ----------------------------------------------------------------------
; DATOS txt_6AF8: "ボウグ: "
;   0x6af8..0x6b00  (8 bytes)
DATA_txt_6AF8:
	defb 0ceh,0deh,0b3h,0b8h,0deh,03ah,020h,000h	; 6af8  .....: .

; ======================================================================
; CODIGO 0x6b00..0x6b23  (35 bytes)
; ======================================================================


prepara_hechizo:
	ld de,00007h		;6b00   ; Color: 7
	ld hl,06b23h		;6b03   ; Texto: txt_6B23
	call pon_texto_vuelto		;6b06   ; pon_texto_vuelto(txt_6B23, 7)
	ld hl,(00176h)		;6b09   ; hechizo
	push hl			;6b0c   ; La de ahora: hechizo
	ld hl,0000ah		;6b0d
	push hl			;6b10   ; Hasta: 10
	ld bc,00000h		;6b11   ; Desde: 0
	ld de,06e60h		;6b14   ; Nombres: nombres_de_hechizos
	ld hl,001cah		;6b17   ; Cantidades: 458
	call elige_de_la_lista		;6b1a   ; r2 = elige_de_la_lista(458, nombres_de_hechizos, 0, 10, hechizo)
	pop bc			;6b1d   ; Fuera de la pila: Hasta
	pop bc			;6b1e   ; Fuera de la pila: La de ahora
	ld (00176h),hl		;6b1f   ; hechizo = r2
	ret			;6b22

; ----------------------------------------------------------------------
; DATOS txt_6B23: " マホウ : "
;   0x6b23..0x6b2b  (8 bytes)
DATA_txt_6B23:
	defb 020h,0cfh,0ceh,0b3h,020h,03ah,020h,000h	; 6b23   ... : .

; ======================================================================
; CODIGO 0x6b2b..0x6b73  (72 bytes)
; ======================================================================


orden_preparar:
	ld hl,06b73h		;6b2b   ; Mensaje: txt_6B73
	call dice		;6b2e   ; dice(txt_6B73)
	ld de,00007h		;6b31   ; Color: 7
	ld hl,06b7ch		;6b34   ; Texto: txt_6B7C
	call pon_texto_vuelto		;6b37   ; pon_texto_vuelto(txt_6B7C, 7)
	call espera_orden_un_rato		;6b3a   ; r3 = espera_orden_un_rato()
	push af			;6b3d
	ld hl,00000h		;6b3e
	push hl			;6b41   ; Color: 0
	ld hl,000c7h		;6b42
	push hl			;6b45   ; A y: 199
	ld bc,0014fh		;6b46   ; A x: 335
	ld de,000c0h		;6b49   ; De y: 192
	ld hl,00010h		;6b4c   ; De x: 16
	call rellena		;6b4f   ; rellena(16, 192, 335, 199, 0)
	pop bc			;6b52   ; Fuera de la pila: A y
	pop bc			;6b53   ; Fuera de la pila: Color
	ld de,00018h		;6b54   ; Renglon: 24
	ld hl,00001h		;6b57   ; Columna: 1
	call situa		;6b5a   ; situa(1, 24)
	pop af			;6b5d
	cp 057h		;6b5e
	jp z,prepara_arma		;6b60   ; A = (char)r3; if ((char)r3 == 87'W') vuelve con prepara_arma()
	cp 041h		;6b63
	jp z,prepara_armadura		;6b65   ; if (A == 65'A') vuelve con prepara_armadura()
	cp 053h		;6b68
	jp z,prepara_hechizo		;6b6a   ; if (A == 83'S') vuelve con prepara_hechizo()
	ld hl,06b90h		;6b6d   ; "ナニモ ジュンビ シナイ"
	jp dice		;6b70   ; vuelve con dice(txt_6B90)

; ----------------------------------------------------------------------
; DATOS txt_6B73: "ジュンビスル"
;   0x6b73..0x6b7c  (9 bytes)
DATA_txt_6B73:
	defb 0bch,0deh,0adh,0ddh,0cbh,0deh,0bdh,0d9h,000h	; 6b73  .........

; ----------------------------------------------------------------------
; DATOS txt_6B7C: "W)ブキ A)ボウグ S)マホウ"
;   0x6b7c..0x6b90  (20 bytes)
DATA_txt_6B7C:
	defb 057h,029h,0cch,0deh,0b7h,020h,041h,029h,0ceh,0deh,0b3h,0b8h,0deh,020h,053h,029h	; 6b7c  W)... A)..... S)
	defb 0cfh,0ceh,0b3h,000h	; 6b8c

; ----------------------------------------------------------------------
; DATOS txt_6B90: "ナニモ ジュンビ シナイ"
;   0x6b90..0x6b9f  (15 bytes)
DATA_txt_6B90:
	defb 0c5h,0c6h,0d3h,020h,0bch,0deh,0adh,0ddh,0cbh,0deh,020h,0bch,0c5h,0b2h,000h	; 6b90  ... ...... ....

; ======================================================================
; CODIGO 0x6b9f..0x6d07  (360 bytes)
; ======================================================================


pinta_vida:
	ld de,00015h		;6b9f   ; Renglon: 21
	ld hl,0001bh		;6ba2   ; Columna: 27
	call situa		;6ba5   ; situa(27, 21)
	ld hl,(00160h)		;6ba8   ; vida
	ld de,00064h		;6bab
	call compara_con_signo		;6bae
	jp nc,pinta_vida_6BC8		;6bb1   ; DE = 100; if (vida >= 100) a 0x6BC8
	ld bc,00002h		;6bb4
	ld hl,(00160h)		;6bb7   ; vida
	inc h			;6bba
	dec h			;6bbb
	jp p,pinta_vida_6BDE		;6bbc   ; BC = 2; if (vida >= 0) a 0x6BDE
	ld hl,00000h		;6bbf
	ld (00160h),hl		;6bc2   ; vida = 0
	jp pinta_vida_6BDE		;6bc5   ; a 0x6BDE
pinta_vida_6BC8:
	ld bc,00007h		;6bc8
	ld hl,(00160h)		;6bcb   ; vida
	ex de,hl			;6bce
	ld hl,0270fh		;6bcf   ; pide_disco_del_juego_v25
	call compara_con_signo		;6bd2
	jp nc,pinta_vida_6BDE		;6bd5   ; BC = 7; if (pide_disco_del_juego_v25 >= vida) a 0x6BDE
	ld hl,0270fh		;6bd8   ; pide_disco_del_juego_v25
	ld (00160h),hl		;6bdb   ; vida = pide_disco_del_juego_v25
pinta_vida_6BDE:
	push bc			;6bde   ; Color: BC
	ld c,020h		;6bdf   ; Relleno: 32
	ld de,00004h		;6be1   ; Cifras: 4
	ld hl,(00160h)		;6be4   ; Numero: vida
	call pon_numero		;6be7   ; r2 = pon_numero(vida, 4, 32, BC)
	pop bc			;6bea   ; Fuera de la pila: Color
	ld de,00018h		;6beb
	ld hl,00001h		;6bee
	jp situa		;6bf1   ; vuelve con situa(1, 24)
pinta_comida:
	ld de,00016h		;6bf4   ; Renglon: 22
	ld hl,0001bh		;6bf7   ; Columna: 27
	call situa		;6bfa   ; situa(27, 22)
	ld hl,(00172h)		;6bfd   ; comida
	ld de,00064h		;6c00
	call compara_con_signo		;6c03
	jp nc,pinta_comida_6C1D		;6c06   ; DE = 100; if (comida >= 100) a 0x6C1D
	ld bc,00002h		;6c09
	ld hl,(00172h)		;6c0c   ; comida
	inc h			;6c0f
	dec h			;6c10
	jp p,pinta_comida_6C33		;6c11   ; BC = 2; if (comida >= 0) a 0x6C33
	ld hl,00000h		;6c14
	ld (00172h),hl		;6c17   ; comida = 0
	jp pinta_comida_6C33		;6c1a   ; a 0x6C33
pinta_comida_6C1D:
	ld bc,00007h		;6c1d
	ld hl,(00172h)		;6c20   ; comida
	ex de,hl			;6c23
	ld hl,0270fh		;6c24   ; pide_disco_del_juego_v25
	call compara_con_signo		;6c27
	jp nc,pinta_comida_6C33		;6c2a   ; BC = 7; if (pide_disco_del_juego_v25 >= comida) a 0x6C33
	ld hl,0270fh		;6c2d   ; pide_disco_del_juego_v25
	ld (00172h),hl		;6c30   ; comida = pide_disco_del_juego_v25
pinta_comida_6C33:
	push bc			;6c33   ; Color: BC
	ld c,020h		;6c34   ; Relleno: 32
	ld de,00004h		;6c36   ; Cifras: 4
	ld hl,(00172h)		;6c39   ; Numero: comida
	call pon_numero		;6c3c   ; r2 = pon_numero(comida, 4, 32, BC)
	pop bc			;6c3f   ; Fuera de la pila: Color
	ld de,00018h		;6c40
	ld hl,00001h		;6c43
	jp situa		;6c46   ; vuelve con situa(1, 24)
pinta_experiencia:
	ld de,00017h		;6c49   ; Renglon: 23
	ld hl,0001bh		;6c4c   ; Columna: 27
	call situa		;6c4f   ; situa(27, 23)
	ld hl,(00170h)		;6c52   ; experiencia
	ex de,hl			;6c55
	ld hl,0270fh		;6c56   ; pide_disco_del_juego_v25
	call compara_con_signo		;6c59
	jp nc,pinta_experiencia_ya		;6c5c   ; if (pide_disco_del_juego_v25 >= experiencia) a 0x6C65
	ld hl,0270fh		;6c5f   ; pide_disco_del_juego_v25
	ld (00170h),hl		;6c62   ; experiencia = pide_disco_del_juego_v25
pinta_experiencia_ya:
	ld hl,00007h		;6c65
	push hl			;6c68   ; Color: 7
	ld c,020h		;6c69   ; Relleno: 32
	ld de,00004h		;6c6b   ; Cifras: 4
	ld hl,(00170h)		;6c6e   ; Numero: experiencia
	call pon_numero		;6c71   ; r2 = pon_numero(experiencia, 4, 32, 7)
	pop bc			;6c74   ; Fuera de la pila: Color
	ld de,00018h		;6c75
	ld hl,00001h		;6c78
	jp situa		;6c7b   ; vuelve con situa(1, 24)
pinta_dinero:
	ld de,00018h		;6c7e   ; Renglon: 24
	ld hl,0001bh		;6c81   ; Columna: 27
	call situa		;6c84   ; situa(27, 24)
	ld hl,(0016eh)		;6c87   ; dinero
	ex de,hl			;6c8a
	ld hl,0270fh		;6c8b   ; pide_disco_del_juego_v25
	call compara_con_signo		;6c8e
	jp nc,pinta_dinero_ya		;6c91   ; if (pide_disco_del_juego_v25 >= dinero) a 0x6C9A
	ld hl,0270fh		;6c94   ; pide_disco_del_juego_v25
	ld (0016eh),hl		;6c97   ; dinero = pide_disco_del_juego_v25
pinta_dinero_ya:
	ld hl,00007h		;6c9a
	push hl			;6c9d   ; Color: 7
	ld c,020h		;6c9e   ; Relleno: 32
	ld de,00004h		;6ca0   ; Cifras: 4
	ld hl,(0016eh)		;6ca3   ; Numero: dinero
	call pon_numero		;6ca6   ; r4 = pon_numero(dinero, 4, 32, 7)
	pop bc			;6ca9   ; Fuera de la pila: Color
	ld de,00018h		;6caa
	ld hl,00001h		;6cad
	jp situa		;6cb0   ; vuelve con situa(1, 24)
pinta_marcador:
	ld de,00015h		;6cb3   ; Renglon: 21
	ld hl,00016h		;6cb6   ; Columna: 22
	call situa		;6cb9   ; situa(22, 21)
	ld de,00007h		;6cbc   ; Color: 7
	ld hl,06d07h		;6cbf   ; Texto: txt_6D07
	call pon_texto		;6cc2   ; pon_texto(txt_6D07, 7)
	ld de,00016h		;6cc5   ; Renglon: 22
	ld hl,00016h		;6cc8   ; Columna: 22
	call situa		;6ccb   ; situa(22, 22)
	ld de,00007h		;6cce   ; Color: 7
	ld hl,06d0dh		;6cd1   ; Texto: txt_6D0D
	call pon_texto		;6cd4   ; pon_texto(txt_6D0D, 7)
	ld de,00017h		;6cd7   ; Renglon: 23
	ld hl,00016h		;6cda   ; Columna: 22
	call situa		;6cdd   ; situa(22, 23)
	ld de,00007h		;6ce0   ; Color: 7
	ld hl,06d13h		;6ce3   ; Texto: txt_6D13
	call pon_texto		;6ce6   ; pon_texto(txt_6D13, 7)
	ld de,00018h		;6ce9   ; Renglon: 24
	ld hl,00016h		;6cec   ; Columna: 22
	call situa		;6cef   ; situa(22, 24)
	ld de,00007h		;6cf2   ; Color: 7
	ld hl,06d19h		;6cf5   ; Texto: txt_6D19
	call pon_texto		;6cf8   ; pon_texto(txt_6D19, 7)
	call pinta_vida		;6cfb   ; pinta_vida()
	call pinta_comida		;6cfe   ; pinta_comida()
	call pinta_experiencia		;6d01   ; r11 = pinta_experiencia()
	jp pinta_dinero		;6d04   ; -> pinta_dinero

; ----------------------------------------------------------------------
; DATOS txt_6D07: "Hits:"
;   0x6d07..0x6d0d  (6 bytes)
DATA_txt_6D07:
	defb 048h,069h,074h,073h,03ah,000h	; 6d07

; ----------------------------------------------------------------------
; DATOS txt_6D0D: "Food:"
;   0x6d0d..0x6d13  (6 bytes)
DATA_txt_6D0D:
	defb 046h,06fh,06fh,064h,03ah,000h	; 6d0d

; ----------------------------------------------------------------------
; DATOS txt_6D13: "Exp.:"
;   0x6d13..0x6d19  (6 bytes)
DATA_txt_6D13:
	defb 045h,078h,070h,02eh,03ah,000h	; 6d13

; ----------------------------------------------------------------------
; DATOS txt_6D19: "Coin:"
;   0x6d19..0x6d1f  (6 bytes)
DATA_txt_6D19:
	defb 043h,06fh,069h,06eh,03ah,000h	; 6d19

; ----------------------------------------------------------------------
; DATOS signo_v1: Variable de signo
;   0x6d1f..0x6d21  (2 bytes)
DATA_signo_v1:
	defb 000h,000h	; 6d1f

; ======================================================================
; CODIGO 0x6d21..0x6d42  (33 bytes)
; ======================================================================


signo:
	ld (06d1fh),hl		;6d21   ; signo_v1 = HL
	inc h			;6d24
	dec h			;6d25
	jp p,signo_6D2D		;6d26   ; if (HL >= 0) a 0x6D2D
	ld hl,0ffffh		;6d29
	ret			;6d2c   ; vuelve con -1
signo_6D2D:
	ld hl,(06d1fh)		;6d2d   ; signo_v1
	ex de,hl			;6d30
	ld hl,00000h		;6d31
	call compara_con_signo		;6d34
	jp nc,signo_6D3E		;6d37   ; if (0 >= signo_v1) a 0x6D3E
	ld hl,00001h		;6d3a
	ret			;6d3d   ; vuelve con 1
signo_6D3E:
	ld hl,00000h		;6d3e
	ret			;6d41   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS alcance_de_armas: A cuantas casillas llega cada arma; 0, con esa no se
;   ataca
;   0x6d42..0x6d62  (32 bytes)
DATA_alcance_de_armas:
	defw 00001h,00001h,00001h,00001h,00000h,00001h,00001h,00003h	; 6d42
	defw 00000h,00000h,00000h,00001h,00003h,00001h,00003h,00003h	; 6d52

; ----------------------------------------------------------------------
; DATOS nombres_de_armas
;   0x6d62..0x6d82  (32 bytes)
DATA_nombres_de_armas:
	defw 06d82h,06d86h,06d8ch,06d90h,06d95h,06da1h,06da6h,06db0h	; 6d62
	defw 06db8h,06dbfh,06dc4h,06dc9h,06dd2h,06dd8h,06de0h,06de6h	; 6d72

; ----------------------------------------------------------------------
; DATOS txt_6D82: "うで"
;   0x6d82..0x6d86  (4 bytes)
DATA_txt_6D82:
	defb 093h,0e3h,0deh,000h	; 6d82

; ----------------------------------------------------------------------
; DATOS txt_6D86: "ダガー"
;   0x6d86..0x6d8c  (6 bytes)
DATA_txt_6D86:
	defb 0c0h,0deh,0b6h,0deh,0b0h,000h	; 6d86

; ----------------------------------------------------------------------
; DATOS txt_6D8C: "メイス"
;   0x6d8c..0x6d90  (4 bytes)
DATA_txt_6D8C:
	defb 0d2h,0b2h,0bdh,000h	; 6d8c

; ----------------------------------------------------------------------
; DATOS txt_6D90: "アックス"
;   0x6d90..0x6d95  (5 bytes)
DATA_txt_6D90:
	defb 0b1h,0afh,0b8h,0bdh,000h	; 6d90

; ----------------------------------------------------------------------
; DATOS txt_6D95: "ロープ&スパイクス"
;   0x6d95..0x6da1  (12 bytes)
DATA_txt_6D95:
	defb 0dbh,0b0h,0cch,0dfh,026h,0bdh,0cah,0dfh,0b2h,0b8h,0bdh,000h	; 6d95  ....&.......

; ----------------------------------------------------------------------
; DATOS txt_6DA1: "ソード"
;   0x6da1..0x6da6  (5 bytes)
DATA_txt_6DA1:
	defb 0bfh,0b0h,0c4h,0deh,000h	; 6da1

; ----------------------------------------------------------------------
; DATOS txt_6DA6: "グレートソード"
;   0x6da6..0x6db0  (10 bytes)
DATA_txt_6DA6:
	defb 0b8h,0deh,0dah,0b0h,0c4h,0bfh,0b0h,0c4h,0deh,000h	; 6da6  ..........

; ----------------------------------------------------------------------
; DATOS txt_6DB0: "ボウ&アロー"
;   0x6db0..0x6db8  (8 bytes)
DATA_txt_6DB0:
	defb 0ceh,0deh,0b3h,026h,0b1h,0dbh,0b0h,000h	; 6db0  ...&....

; ----------------------------------------------------------------------
; DATOS txt_6DB8: "アミュレット"
;   0x6db8..0x6dbf  (7 bytes)
DATA_txt_6DB8:
	defb 0b1h,0d0h,0adh,0dah,0afh,0c4h,000h	; 6db8

; ----------------------------------------------------------------------
; DATOS txt_6DBF: "ワンド"
;   0x6dbf..0x6dc4  (5 bytes)
DATA_txt_6DBF:
	defb 0dch,0ddh,0c4h,0deh,000h	; 6dbf

; ----------------------------------------------------------------------
; DATOS txt_6DC4: "スタッフ"
;   0x6dc4..0x6dc9  (5 bytes)
DATA_txt_6DC4:
	defb 0bdh,0c0h,0afh,0cch,000h	; 6dc4

; ----------------------------------------------------------------------
; DATOS txt_6DC9: "トライアングル"
;   0x6dc9..0x6dd2  (9 bytes)
DATA_txt_6DC9:
	defb 0c4h,0d7h,0b2h,0b1h,0ddh,0b8h,0deh,0d9h,000h	; 6dc9  .........

; ----------------------------------------------------------------------
; DATOS txt_6DD2: "ピストル"
;   0x6dd2..0x6dd8  (6 bytes)
DATA_txt_6DD2:
	defb 0cbh,0dfh,0bdh,0c4h,0d9h,000h	; 6dd2

; ----------------------------------------------------------------------
; DATOS txt_6DD8: "ライトソード"
;   0x6dd8..0x6de0  (8 bytes)
DATA_txt_6DD8:
	defb 0d7h,0b2h,0c4h,0bfh,0b0h,0c4h,0deh,000h	; 6dd8  ........

; ----------------------------------------------------------------------
; DATOS txt_6DE0: "フェザー"
;   0x6de0..0x6de6  (6 bytes)
DATA_txt_6DE0:
	defb 0cch,0aah,0bbh,0deh,0b0h,000h	; 6de0

; ----------------------------------------------------------------------
; DATOS txt_6DE6: "ブラスター"
;   0x6de6..0x6ded  (7 bytes)
DATA_txt_6DE6:
	defb 0cch,0deh,0d7h,0bdh,0c0h,0b0h,000h	; 6de6

; ----------------------------------------------------------------------
; DATOS nombres_de_razas
;   0x6ded..0x6df5  (8 bytes)
DATA_nombres_de_razas:
	defw 06df5h,06dfbh,06dffh,06e05h	; 6ded  -> DATA_txt_6DF5 DATA_txt_6DFB DATA_txt_6DFF DATA_txt_6E05

; ----------------------------------------------------------------------
; DATOS txt_6DF5: "にんげん"
;   0x6df5..0x6dfb  (6 bytes)
DATA_txt_6DF5:
	defb 0e6h,0fdh,099h,0deh,0fdh,000h	; 6df5

; ----------------------------------------------------------------------
; DATOS txt_6DFB: "エルフ"
;   0x6dfb..0x6dff  (4 bytes)
DATA_txt_6DFB:
	defb 0b4h,0d9h,0cch,000h	; 6dfb

; ----------------------------------------------------------------------
; DATOS txt_6DFF: "ドワーフ"
;   0x6dff..0x6e05  (6 bytes)
DATA_txt_6DFF:
	defb 0c4h,0deh,0dch,0b0h,0cch,000h	; 6dff

; ----------------------------------------------------------------------
; DATOS txt_6E05: "ホビット"
;   0x6e05..0x6e0b  (6 bytes)
DATA_txt_6E05:
	defb 0ceh,0cbh,0deh,0afh,0c4h,000h	; 6e05

; ----------------------------------------------------------------------
; DATOS nombres_de_oficios
;   0x6e0b..0x6e13  (8 bytes)
DATA_nombres_de_oficios:
	defw 06e13h,06e17h,06e1ch,06e23h	; 6e0b  -> DATA_txt_6E13 DATA_txt_6E17 DATA_txt_6E1C DATA_txt_6E23

; ----------------------------------------------------------------------
; DATOS txt_6E13: "せんし"
;   0x6e13..0x6e17  (4 bytes)
DATA_txt_6E13:
	defb 09eh,0fdh,09ch,000h	; 6e13

; ----------------------------------------------------------------------
; DATOS txt_6E17: "そうりょ"
;   0x6e17..0x6e1c  (5 bytes)
DATA_txt_6E17:
	defb 09fh,093h,0f8h,08eh,000h	; 6e17

; ----------------------------------------------------------------------
; DATOS txt_6E1C: "まじゅつし"
;   0x6e1c..0x6e23  (7 bytes)
DATA_txt_6E1C:
	defb 0efh,09ch,0deh,08dh,0e2h,09ch,000h	; 6e1c

; ----------------------------------------------------------------------
; DATOS txt_6E23: "とうぞく"
;   0x6e23..0x6e29  (6 bytes)
DATA_txt_6E23:
	defb 0e4h,093h,09fh,0deh,098h,000h	; 6e23

; ----------------------------------------------------------------------
; DATOS nombres_de_atributos
;   0x6e29..0x6e37  (14 bytes)
DATA_nombres_de_atributos:
	defw 06e37h,06e41h,06e45h,06e4bh,06e51h,06e56h,06e5bh	; 6e29

; ----------------------------------------------------------------------
; DATOS txt_6E37: "ヒットポイント:"
;   0x6e37..0x6e41  (10 bytes)
DATA_txt_6E37:
	defb 0cbh,0afh,0c4h,0ceh,0dfh,0b2h,0ddh,0c4h,03ah,000h	; 6e37  ........:.

; ----------------------------------------------------------------------
; DATOS txt_6E41: "つよさ"
;   0x6e41..0x6e45  (4 bytes)
DATA_txt_6E41:
	defb 0e2h,0f6h,09bh,000h	; 6e41

; ----------------------------------------------------------------------
; DATOS txt_6E45: "すばやさ"
;   0x6e45..0x6e4b  (6 bytes)
DATA_txt_6E45:
	defb 09dh,0eah,0deh,0f4h,09bh,000h	; 6e45

; ----------------------------------------------------------------------
; DATOS txt_6E4B: "たいりょく"
;   0x6e4b..0x6e51  (6 bytes)
DATA_txt_6E4B:
	defb 0e0h,092h,0f8h,08eh,098h,000h	; 6e4b

; ----------------------------------------------------------------------
; DATOS txt_6E51: "みりょく"
;   0x6e51..0x6e56  (5 bytes)
DATA_txt_6E51:
	defb 0f0h,0f8h,08eh,098h,000h	; 6e51

; ----------------------------------------------------------------------
; DATOS txt_6E56: "かしこさ"
;   0x6e56..0x6e5b  (5 bytes)
DATA_txt_6E56:
	defb 096h,09ch,09ah,09bh,000h	; 6e56

; ----------------------------------------------------------------------
; DATOS txt_6E5B: "ちりょく"
;   0x6e5b..0x6e60  (5 bytes)
DATA_txt_6E5B:
	defb 0e1h,0f8h,08eh,098h,000h	; 6e5b

; ----------------------------------------------------------------------
; DATOS nombres_de_hechizos
;   0x6e60..0x6e76  (22 bytes)
DATA_nombres_de_hechizos:
	defw 06e76h,06e7dh,06e82h,06e89h,06e97h,06e9dh,06ea9h,06eb3h	; 6e60
	defw 06eb9h,06ec0h,06ec8h	; 6e70  -> DATA_txt_6EB9 DATA_txt_6EC0 DATA_txt_6EC8

; ----------------------------------------------------------------------
; DATOS txt_6E76: "Prayer"
;   0x6e76..0x6e7d  (7 bytes)
DATA_txt_6E76:
	defb 050h,072h,061h,079h,065h,072h,000h	; 6e76

; ----------------------------------------------------------------------
; DATOS txt_6E7D: "Open"
;   0x6e7d..0x6e82  (5 bytes)
DATA_txt_6E7D:
	defb 04fh,070h,065h,06eh,000h	; 6e7d

; ----------------------------------------------------------------------
; DATOS txt_6E82: "Unlock"
;   0x6e82..0x6e89  (7 bytes)
DATA_txt_6E82:
	defb 055h,06eh,06ch,06fh,063h,06bh,000h	; 6e82

; ----------------------------------------------------------------------
; DATOS txt_6E89: "Magic Missile"
;   0x6e89..0x6e97  (14 bytes)
DATA_txt_6E89:
	defb 04dh,061h,067h,069h,063h,020h,04dh,069h,073h,073h,069h,06ch,065h,000h	; 6e89  Magic Missile.

; ----------------------------------------------------------------------
; DATOS txt_6E97: "Steal"
;   0x6e97..0x6e9d  (6 bytes)
DATA_txt_6E97:
	defb 053h,074h,065h,061h,06ch,000h	; 6e97

; ----------------------------------------------------------------------
; DATOS txt_6E9D: "Ladder Down"
;   0x6e9d..0x6ea9  (12 bytes)
DATA_txt_6E9D:
	defb 04ch,061h,064h,064h,065h,072h,020h,044h,06fh,077h,06eh,000h	; 6e9d  Ladder Down.

; ----------------------------------------------------------------------
; DATOS txt_6EA9: "Ladder Up"
;   0x6ea9..0x6eb3  (10 bytes)
DATA_txt_6EA9:
	defb 04ch,061h,064h,064h,065h,072h,020h,055h,070h,000h	; 6ea9  Ladder Up.

; ----------------------------------------------------------------------
; DATOS txt_6EB3: "Blink"
;   0x6eb3..0x6eb9  (6 bytes)
DATA_txt_6EB3:
	defb 042h,06ch,069h,06eh,06bh,000h	; 6eb3

; ----------------------------------------------------------------------
; DATOS txt_6EB9: "Create"
;   0x6eb9..0x6ec0  (7 bytes)
DATA_txt_6EB9:
	defb 043h,072h,065h,061h,074h,065h,000h	; 6eb9

; ----------------------------------------------------------------------
; DATOS txt_6EC0: "Destroy"
;   0x6ec0..0x6ec8  (8 bytes)
DATA_txt_6EC0:
	defb 044h,065h,073h,074h,072h,06fh,079h,000h	; 6ec0  Destroy.

; ----------------------------------------------------------------------
; DATOS txt_6EC8: "Kill"
;   0x6ec8..0x6ecd  (5 bytes)
DATA_txt_6EC8:
	defb 04bh,069h,06ch,06ch,000h	; 6ec8

; ----------------------------------------------------------------------
; DATOS nombres_de_armaduras
;   0x6ecd..0x6ed9  (12 bytes)
DATA_nombres_de_armaduras:
	defw 06ed9h,06eddh,06ee2h,06ee7h,06eedh,06ef4h	; 6ecd

; ----------------------------------------------------------------------
; DATOS txt_6ED9: "はだ"
;   0x6ed9..0x6edd  (4 bytes)
DATA_txt_6ED9:
	defb 0eah,0e0h,0deh,000h	; 6ed9

; ----------------------------------------------------------------------
; DATOS txt_6EDD: "レザー"
;   0x6edd..0x6ee2  (5 bytes)
DATA_txt_6EDD:
	defb 0dah,0bbh,0deh,0b0h,000h	; 6edd

; ----------------------------------------------------------------------
; DATOS txt_6EE2: "チェーン"
;   0x6ee2..0x6ee7  (5 bytes)
DATA_txt_6EE2:
	defb 0c1h,0aah,0b0h,0ddh,000h	; 6ee2

; ----------------------------------------------------------------------
; DATOS txt_6EE7: "プレート"
;   0x6ee7..0x6eed  (6 bytes)
DATA_txt_6EE7:
	defb 0cch,0dfh,0dah,0b0h,0c4h,000h	; 6ee7

; ----------------------------------------------------------------------
; DATOS txt_6EED: "うちゅうふく"
;   0x6eed..0x6ef4  (7 bytes)
DATA_txt_6EED:
	defb 093h,0e1h,08dh,093h,0ech,098h,000h	; 6eed

; ----------------------------------------------------------------------
; DATOS txt_6EF4: "リフレクトスーツ"
;   0x6ef4..0x6efd  (9 bytes)
DATA_txt_6EF4:
	defb 0d8h,0cch,0dah,0b8h,0c4h,0bdh,0b0h,0c2h,000h	; 6ef4  .........

; ----------------------------------------------------------------------
; DATOS nombres_de_transportes
;   0x6efd..0x6f0d  (16 bytes)
DATA_nombres_de_transportes:
	defw 06f0dh,06f10h,06f13h,06f17h,06f1ch,06f23h,06f29h,06f2eh	; 6efd

; ----------------------------------------------------------------------
; DATOS txt_6F0D: "あし"
;   0x6f0d..0x6f10  (3 bytes)
DATA_txt_6F0D:
	defb 091h,09ch,000h	; 6f0d

; ----------------------------------------------------------------------
; DATOS txt_6F10: "うま"
;   0x6f10..0x6f13  (3 bytes)
DATA_txt_6F10:
	defb 093h,0efh,000h	; 6f10

; ----------------------------------------------------------------------
; DATOS txt_6F13: "カート"
;   0x6f13..0x6f17  (4 bytes)
DATA_txt_6F13:
	defb 0b6h,0b0h,0c4h,000h	; 6f13

; ----------------------------------------------------------------------
; DATOS txt_6F17: "いかだ"
;   0x6f17..0x6f1c  (5 bytes)
DATA_txt_6F17:
	defb 092h,096h,0e0h,0deh,000h	; 6f17

; ----------------------------------------------------------------------
; DATOS txt_6F1C: "フリゲート"
;   0x6f1c..0x6f23  (7 bytes)
DATA_txt_6F1C:
	defb 0cch,0d8h,0b9h,0deh,0b0h,0c4h,000h	; 6f1c

; ----------------------------------------------------------------------
; DATOS txt_6F23: "エアーカー"
;   0x6f23..0x6f29  (6 bytes)
DATA_txt_6F23:
	defb 0b4h,0b1h,0b0h,0b6h,0b0h,000h	; 6f23

; ----------------------------------------------------------------------
; DATOS txt_6F29: "シャトル"
;   0x6f29..0x6f2e  (5 bytes)
DATA_txt_6F29:
	defb 0bch,0ach,0c4h,0d9h,000h	; 6f29

; ----------------------------------------------------------------------
; DATOS txt_6F2E: "タイムマシン"
;   0x6f2e..0x6f35  (7 bytes)
DATA_txt_6F2E:
	defb 0c0h,0b2h,0d1h,0cfh,0bch,0ddh,000h	; 6f2e

; ----------------------------------------------------------------------
; DATOS nombres_de_gemas
;   0x6f35..0x6f3d  (8 bytes)
DATA_nombres_de_gemas:
	defw 06f3dh,06f44h,06f4dh,06f54h	; 6f35  -> DATA_txt_6F3D DATA_txt_6F44 DATA_txt_6F4D DATA_txt_6F54

; ----------------------------------------------------------------------
; DATOS txt_6F3D: "あかの いし"
;   0x6f3d..0x6f44  (7 bytes)
DATA_txt_6F3D:
	defb 091h,096h,0e9h,020h,092h,09ch,000h	; 6f3d

; ----------------------------------------------------------------------
; DATOS txt_6F44: "みどりの いし"
;   0x6f44..0x6f4d  (9 bytes)
DATA_txt_6F44:
	defb 0f0h,0e4h,0deh,0f8h,0e9h,020h,092h,09ch,000h	; 6f44  ..... ...

; ----------------------------------------------------------------------
; DATOS txt_6F4D: "あおの いし"
;   0x6f4d..0x6f54  (7 bytes)
DATA_txt_6F4D:
	defb 091h,095h,0e9h,020h,092h,09ch,000h	; 6f4d

; ----------------------------------------------------------------------
; DATOS txt_6F54: "しろの いし"
;   0x6f54..0x6f5b  (7 bytes)
DATA_txt_6F54:
	defb 09ch,0fbh,0e9h,020h,092h,09ch,000h	; 6f54

; ----------------------------------------------------------------------
; DATOS ficheros_de_personajes
;   0x6f5b..0x6f63  (8 bytes)
DATA_ficheros_de_personajes:
	defw 06f63h,06f6eh,06f79h,06f84h	; 6f5b  -> DATA_txt_6F63 DATA_txt_6F6E DATA_txt_6F79 DATA_txt_6F84

; ----------------------------------------------------------------------
; DATOS txt_6F63: "player1.u1"
;   0x6f63..0x6f6e  (11 bytes)
DATA_txt_6F63:
	defb 070h,06ch,061h,079h,065h,072h,031h,02eh,075h,031h,000h	; 6f63  player1.u1.

; ----------------------------------------------------------------------
; DATOS txt_6F6E: "player2.u1"
;   0x6f6e..0x6f79  (11 bytes)
DATA_txt_6F6E:
	defb 070h,06ch,061h,079h,065h,072h,032h,02eh,075h,031h,000h	; 6f6e  player2.u1.

; ----------------------------------------------------------------------
; DATOS txt_6F79: "player3.u1"
;   0x6f79..0x6f84  (11 bytes)
DATA_txt_6F79:
	defb 070h,06ch,061h,079h,065h,072h,033h,02eh,075h,031h,000h	; 6f79  player3.u1.

; ----------------------------------------------------------------------
; DATOS txt_6F84: "player4.u1"
;   0x6f84..0x6f8f  (11 bytes)
DATA_txt_6F84:
	defb 070h,06ch,061h,079h,065h,072h,034h,02eh,075h,031h,000h	; 6f84  player4.u1.

; ----------------------------------------------------------------------
; DATOS nombres_de_monstruos: De los quince que andan por el mundo
;   0x6f8f..0x6fad  (30 bytes)
DATA_nombres_de_monstruos:
	defw 06fadh,06fb6h,06fc4h,06fcfh,06fd6h,06fdbh,06fe0h,06febh	; 6f8f
	defw 06ff3h,06ffch,07000h,07004h,07008h,07010h,0701bh	; 6f9f

; ----------------------------------------------------------------------
; DATOS txt_6FAD: "ネスクリーチャー"
;   0x6fad..0x6fb6  (9 bytes)
DATA_txt_6FAD:
	defb 0c8h,0bdh,0b8h,0d8h,0b0h,0c1h,0ach,0b0h,000h	; 6fad  .........

; ----------------------------------------------------------------------
; DATOS txt_6FB6: "ジャイアントスクイッド"
;   0x6fb6..0x6fc4  (14 bytes)
DATA_txt_6FB6:
	defb 0bch,0deh,0ach,0b2h,0b1h,0ddh,0c4h,0bdh,0b8h,0b2h,0afh,0c4h,0deh,000h	; 6fb6  ..............

; ----------------------------------------------------------------------
; DATOS txt_6FC4: "ドラゴンタートル"
;   0x6fc4..0x6fcf  (11 bytes)
DATA_txt_6FC4:
	defb 0c4h,0deh,0d7h,0bah,0deh,0ddh,0c0h,0b0h,0c4h,0d9h,000h	; 6fc4  ...........

; ----------------------------------------------------------------------
; DATOS txt_6FCF: "パイレーツ"
;   0x6fcf..0x6fd6  (7 bytes)
DATA_txt_6FCF:
	defb 0cah,0dfh,0b2h,0dah,0b0h,0c2h,000h	; 6fcf

; ----------------------------------------------------------------------
; DATOS txt_6FD6: "フード"
;   0x6fd6..0x6fdb  (5 bytes)
DATA_txt_6FD6:
	defb 0cch,0b0h,0c4h,0deh,000h	; 6fd6

; ----------------------------------------------------------------------
; DATOS txt_6FDB: "ベアー"
;   0x6fdb..0x6fe0  (5 bytes)
DATA_txt_6FDB:
	defb 0cdh,0deh,0b1h,0b0h,000h	; 6fdb

; ----------------------------------------------------------------------
; DATOS txt_6FE0: "ヒドゥンアーチャー"
;   0x6fe0..0x6feb  (11 bytes)
DATA_txt_6FE0:
	defb 0cbh,0c4h,0deh,0a9h,0ddh,0b1h,0b0h,0c1h,0ach,0b0h,000h	; 6fe0  ...........

; ----------------------------------------------------------------------
; DATOS txt_6FEB: "ダークナイト"
;   0x6feb..0x6ff3  (8 bytes)
DATA_txt_6FEB:
	defb 0c0h,0deh,0b0h,0b8h,0c5h,0b2h,0c4h,000h	; 6feb  ........

; ----------------------------------------------------------------------
; DATOS txt_6FF3: "イドルトレント"
;   0x6ff3..0x6ffc  (9 bytes)
DATA_txt_6FF3:
	defb 0b2h,0c4h,0deh,0d9h,0c4h,0dah,0ddh,0c4h,000h	; 6ff3  .........

; ----------------------------------------------------------------------
; DATOS txt_6FFC: "シーフ"
;   0x6ffc..0x7000  (4 bytes)
DATA_txt_6FFC:
	defb 0bch,0b0h,0cch,000h	; 6ffc

; ----------------------------------------------------------------------
; DATOS txt_7000: "オーク"
;   0x7000..0x7004  (4 bytes)
DATA_txt_7000:
	defb 0b5h,0b0h,0b8h,000h	; 7000

; ----------------------------------------------------------------------
; DATOS txt_7004: "ナイト"
;   0x7004..0x7008  (4 bytes)
DATA_txt_7004:
	defb 0c5h,0b2h,0c4h,000h	; 7004

; ----------------------------------------------------------------------
; DATOS txt_7008: "ネクロマンサー"
;   0x7008..0x7010  (8 bytes)
DATA_txt_7008:
	defb 0c8h,0b8h,0dbh,0cfh,0ddh,0bbh,0b0h,000h	; 7008  ........

; ----------------------------------------------------------------------
; DATOS txt_7010: "イビルレンジャー"
;   0x7010..0x701b  (11 bytes)
DATA_txt_7010:
	defb 0b2h,0cbh,0deh,0d9h,0dah,0ddh,0bch,0deh,0ach,0b0h,000h	; 7010  ...........

; ----------------------------------------------------------------------
; DATOS txt_701B: "ワンダーリングウォーロック"
;   0x701b..0x702b  (16 bytes)
DATA_txt_701B:
	defb 0dch,0ddh,0c0h,0deh,0b0h,0d8h,0ddh,0b8h,0deh,0b3h,0abh,0b0h,0dbh,0afh,0b8h,000h	; 701b  ................

; ----------------------------------------------------------------------
; DATOS palabras_de_hechizos: Lo que se dice al lanzar cada uno
;   0x702b..0x7041  (22 bytes)
DATA_palabras_de_hechizos:
	defw 07041h,07054h,0705fh,0706ah,07073h,0707bh,07086h,07091h	; 702b
	defw 070a0h,070aah,070b3h	; 703b  -> DATA_txt_70A0 DATA_txt_70AA DATA_txt_70B3

; ----------------------------------------------------------------------
; DATOS txt_7041: ""POTENTIS-LAUDIS!""
;   0x7041..0x7054  (19 bytes)
DATA_txt_7041:
	defb 022h,050h,04fh,054h,045h,04eh,054h,049h,053h,02dh,04ch,041h,055h,044h,049h,053h	; 7041  "POTENTIS-LAUDIS
	defb 021h,022h,000h	; 7051

; ----------------------------------------------------------------------
; DATOS txt_7054: ""APERTUS!""
;   0x7054..0x705f  (11 bytes)
DATA_txt_7054:
	defb 022h,041h,050h,045h,052h,054h,055h,053h,021h,022h,000h	; 7054  "APERTUS!".

; ----------------------------------------------------------------------
; DATOS txt_705F: ""PECUNIA!""
;   0x705f..0x706a  (11 bytes)
DATA_txt_705F:
	defb 022h,050h,045h,043h,055h,04eh,049h,041h,021h,022h,000h	; 705f  "PECUNIA!".

; ----------------------------------------------------------------------
; DATOS txt_706A: ""VASTO!""
;   0x706a..0x7073  (9 bytes)
DATA_txt_706A:
	defb 022h,056h,041h,053h,054h,04fh,021h,022h,000h	; 706a  "VASTO!".

; ----------------------------------------------------------------------
; DATOS txt_7073: ""NUDO!""
;   0x7073..0x707b  (8 bytes)
DATA_txt_7073:
	defb 022h,04eh,055h,044h,04fh,021h,022h,000h	; 7073  "NUDO!".

; ----------------------------------------------------------------------
; DATOS txt_707B: ""INFERUS!""
;   0x707b..0x7086  (11 bytes)
DATA_txt_707B:
	defb 022h,049h,04eh,046h,045h,052h,055h,053h,021h,022h,000h	; 707b  "INFERUS!".

; ----------------------------------------------------------------------
; DATOS txt_7086: ""ASCENDO!""
;   0x7086..0x7091  (11 bytes)
DATA_txt_7086:
	defb 022h,041h,053h,043h,045h,04eh,044h,04fh,021h,022h,000h	; 7086  "ASCENDO!".

; ----------------------------------------------------------------------
; DATOS txt_7091: ""DUCIS-EDUCO!""
;   0x7091..0x70a0  (15 bytes)
DATA_txt_7091:
	defb 022h,044h,055h,043h,049h,053h,02dh,045h,044h,055h,043h,04fh,021h,022h,000h	; 7091  "DUCIS-EDUCO!".

; ----------------------------------------------------------------------
; DATOS txt_70A0: ""STRUXI!""
;   0x70a0..0x70aa  (10 bytes)
DATA_txt_70A0:
	defb 022h,053h,054h,052h,055h,058h,049h,021h,022h,000h	; 70a0  "STRUXI!".

; ----------------------------------------------------------------------
; DATOS txt_70AA: ""DELIO!""
;   0x70aa..0x70b3  (9 bytes)
DATA_txt_70AA:
	defb 022h,044h,045h,04ch,049h,04fh,021h,022h,000h	; 70aa  "DELIO!".

; ----------------------------------------------------------------------
; DATOS txt_70B3: ""INTERFICIO!""
;   0x70b3..0x70c1  (14 bytes)
DATA_txt_70B3:
	defb 022h,049h,04eh,054h,045h,052h,046h,049h,043h,049h,04fh,021h,022h,000h	; 70b3  "INTERFICIO!".

; ----------------------------------------------------------------------
; DATOS nombres_de_sitios: Los 84 pueblos, castillos, monumentos y mazmorras,
;   contando desde el 1
;   0x70c1..0x716b  (170 bytes)
DATA_nombres_de_sitios:
	defw 0716bh,0716dh,07175h,0717ah,0717fh,07184h,0718bh,0718fh	; 70c1
	defw 07194h,07199h,071a0h,071a6h,071ach,071b1h,071b6h,071bch	; 70d1
	defw 071c1h,071cbh,071d2h,071dfh,071e5h,071eeh,071fah,07201h	; 70e1
	defw 07208h,0720dh,07214h,0721ch,07222h,0722ah,07234h,07240h	; 70f1
	defw 07247h,07254h,07261h,0726fh,07279h,07282h,0728ah,0729bh	; 7101
	defw 072ach,072b4h,072bfh,072c9h,072d3h,072deh,072ech,072ffh	; 7111
	defw 07311h,07324h,07330h,07338h,0733fh,07352h,0735fh,0736ch	; 7121
	defw 07372h,07387h,07399h,073a6h,073b4h,073c2h,073d7h,073e9h	; 7131
	defw 073f3h,07407h,0741ch,07428h,07436h,07442h,0744dh,07458h	; 7141
	defw 07467h,07472h,07481h,0748fh,0749ch,074aah,074b8h,074bdh	; 7151
	defw 074cdh,074deh,074eeh,074feh,07511h	; 7161

; ----------------------------------------------------------------------
; DATOS txt_716B: "?"
;   0x716b..0x716d  (2 bytes)
DATA_txt_716B:
	defb 03fh,000h	; 716b

; ----------------------------------------------------------------------
; DATOS txt_716D: "Britian"
;   0x716d..0x7175  (8 bytes)
DATA_txt_716D:
	defb 042h,072h,069h,074h,069h,061h,06eh,000h	; 716d  Britian.

; ----------------------------------------------------------------------
; DATOS txt_7175: "Moon"
;   0x7175..0x717a  (5 bytes)
DATA_txt_7175:
	defb 04dh,06fh,06fh,06eh,000h	; 7175

; ----------------------------------------------------------------------
; DATOS txt_717A: "Fawn"
;   0x717a..0x717f  (5 bytes)
DATA_txt_717A:
	defb 046h,061h,077h,06eh,000h	; 717a

; ----------------------------------------------------------------------
; DATOS txt_717F: "Paws"
;   0x717f..0x7184  (5 bytes)
DATA_txt_717F:
	defb 050h,061h,077h,073h,000h	; 717f

; ----------------------------------------------------------------------
; DATOS txt_7184: "Montor"
;   0x7184..0x718b  (7 bytes)
DATA_txt_7184:
	defb 04dh,06fh,06eh,074h,06fh,072h,000h	; 7184

; ----------------------------------------------------------------------
; DATOS txt_718B: "Yew"
;   0x718b..0x718f  (4 bytes)
DATA_txt_718B:
	defb 059h,065h,077h,000h	; 718b

; ----------------------------------------------------------------------
; DATOS txt_718F: "Tune"
;   0x718f..0x7194  (5 bytes)
DATA_txt_718F:
	defb 054h,075h,06eh,065h,000h	; 718f

; ----------------------------------------------------------------------
; DATOS txt_7194: "Grey"
;   0x7194..0x7199  (5 bytes)
DATA_txt_7194:
	defb 047h,072h,065h,079h,000h	; 7194

; ----------------------------------------------------------------------
; DATOS txt_7199: "Arnold"
;   0x7199..0x71a0  (7 bytes)
DATA_txt_7199:
	defb 041h,072h,06eh,06fh,06ch,064h,000h	; 7199

; ----------------------------------------------------------------------
; DATOS txt_71A0: "Linda"
;   0x71a0..0x71a6  (6 bytes)
DATA_txt_71A0:
	defb 04ch,069h,06eh,064h,061h,000h	; 71a0

; ----------------------------------------------------------------------
; DATOS txt_71A6: "Helen"
;   0x71a6..0x71ac  (6 bytes)
DATA_txt_71A6:
	defb 048h,065h,06ch,065h,06eh,000h	; 71a6

; ----------------------------------------------------------------------
; DATOS txt_71AC: "Owen"
;   0x71ac..0x71b1  (5 bytes)
DATA_txt_71AC:
	defb 04fh,077h,065h,06eh,000h	; 71ac

; ----------------------------------------------------------------------
; DATOS txt_71B1: "John"
;   0x71b1..0x71b6  (5 bytes)
DATA_txt_71B1:
	defb 04ah,06fh,068h,06eh,000h	; 71b1

; ----------------------------------------------------------------------
; DATOS txt_71B6: "Gerry"
;   0x71b6..0x71bc  (6 bytes)
DATA_txt_71B6:
	defb 047h,065h,072h,072h,079h,000h	; 71b6

; ----------------------------------------------------------------------
; DATOS txt_71BC: "Wolf"
;   0x71bc..0x71c1  (5 bytes)
DATA_txt_71BC:
	defb 057h,06fh,06ch,066h,000h	; 71bc

; ----------------------------------------------------------------------
; DATOS txt_71C1: "The Snake"
;   0x71c1..0x71cb  (10 bytes)
DATA_txt_71C1:
	defb 054h,068h,065h,020h,053h,06eh,061h,06bh,065h,000h	; 71c1  The Snake.

; ----------------------------------------------------------------------
; DATOS txt_71CB: "Nassau"
;   0x71cb..0x71d2  (7 bytes)
DATA_txt_71CB:
	defb 04eh,061h,073h,073h,061h,075h,000h	; 71cb

; ----------------------------------------------------------------------
; DATOS txt_71D2: "Clear Lagoon"
;   0x71d2..0x71df  (13 bytes)
DATA_txt_71D2:
	defb 043h,06ch,065h,061h,072h,020h,04ch,061h,067h,06fh,06fh,06eh,000h	; 71d2  Clear Lagoon.

; ----------------------------------------------------------------------
; DATOS txt_71DF: "Stout"
;   0x71df..0x71e5  (6 bytes)
DATA_txt_71DF:
	defb 053h,074h,06fh,075h,074h,000h	; 71df

; ----------------------------------------------------------------------
; DATOS txt_71E5: "Gauntlet"
;   0x71e5..0x71ee  (9 bytes)
DATA_txt_71E5:
	defb 047h,061h,075h,06eh,074h,06ch,065h,074h,000h	; 71e5  Gauntlet.

; ----------------------------------------------------------------------
; DATOS txt_71EE: "Imagination"
;   0x71ee..0x71fa  (12 bytes)
DATA_txt_71EE:
	defb 049h,06dh,061h,067h,069h,06eh,061h,074h,069h,06fh,06eh,000h	; 71ee  Imagination.

; ----------------------------------------------------------------------
; DATOS txt_71FA: "Ponder"
;   0x71fa..0x7201  (7 bytes)
DATA_txt_71FA:
	defb 050h,06fh,06eh,064h,065h,072h,000h	; 71fa

; ----------------------------------------------------------------------
; DATOS txt_7201: "Wealth"
;   0x7201..0x7208  (7 bytes)
DATA_txt_7201:
	defb 057h,065h,061h,06ch,074h,068h,000h	; 7201

; ----------------------------------------------------------------------
; DATOS txt_7208: "Poor"
;   0x7208..0x720d  (5 bytes)
DATA_txt_7208:
	defb 050h,06fh,06fh,072h,000h	; 7208

; ----------------------------------------------------------------------
; DATOS txt_720D: "Gorlab"
;   0x720d..0x7214  (7 bytes)
DATA_txt_720D:
	defb 047h,06fh,072h,06ch,061h,062h,000h	; 720d

; ----------------------------------------------------------------------
; DATOS txt_7214: "Dextron"
;   0x7214..0x721c  (8 bytes)
DATA_txt_7214:
	defb 044h,065h,078h,074h,072h,06fh,06eh,000h	; 7214  Dextron.

; ----------------------------------------------------------------------
; DATOS txt_721C: "Magic"
;   0x721c..0x7222  (6 bytes)
DATA_txt_721C:
	defb 04dh,061h,067h,069h,063h,000h	; 721c

; ----------------------------------------------------------------------
; DATOS txt_7222: "Wheeler"
;   0x7222..0x722a  (8 bytes)
DATA_txt_7222:
	defb 057h,068h,065h,065h,06ch,065h,072h,000h	; 7222  Wheeler.

; ----------------------------------------------------------------------
; DATOS txt_722A: "Bulldozer"
;   0x722a..0x7234  (10 bytes)
DATA_txt_722A:
	defb 042h,075h,06ch,06ch,064h,06fh,07ah,065h,072h,000h	; 722a  Bulldozer.

; ----------------------------------------------------------------------
; DATOS txt_7234: "The Brother"
;   0x7234..0x7240  (12 bytes)
DATA_txt_7234:
	defb 054h,068h,065h,020h,042h,072h,06fh,074h,068h,065h,072h,000h	; 7234  The Brother.

; ----------------------------------------------------------------------
; DATOS txt_7240: "Turtle"
;   0x7240..0x7247  (7 bytes)
DATA_txt_7240:
	defb 054h,075h,072h,074h,06ch,065h,000h	; 7240

; ----------------------------------------------------------------------
; DATOS txt_7247: "Lost Friends"
;   0x7247..0x7254  (13 bytes)
DATA_txt_7247:
	defb 04ch,06fh,073h,074h,020h,046h,072h,069h,065h,06eh,064h,073h,000h	; 7247  Lost Friends.

; ----------------------------------------------------------------------
; DATOS txt_7254: "Lord British"
;   0x7254..0x7261  (13 bytes)
DATA_txt_7254:
	defb 04ch,06fh,072h,064h,020h,042h,072h,069h,074h,069h,073h,068h,000h	; 7254  Lord British.

; ----------------------------------------------------------------------
; DATOS txt_7261: "the Lost King"
;   0x7261..0x726f  (14 bytes)
DATA_txt_7261:
	defb 074h,068h,065h,020h,04ch,06fh,073h,074h,020h,04bh,069h,06eh,067h,000h	; 7261  the Lost King.

; ----------------------------------------------------------------------
; DATOS txt_726F: "Barataria"
;   0x726f..0x7279  (10 bytes)
DATA_txt_726F:
	defb 042h,061h,072h,061h,074h,061h,072h,069h,061h,000h	; 726f  Barataria.

; ----------------------------------------------------------------------
; DATOS txt_7279: "Rondorin"
;   0x7279..0x7282  (9 bytes)
DATA_txt_7279:
	defb 052h,06fh,06eh,064h,06fh,072h,069h,06eh,000h	; 7279  Rondorin.

; ----------------------------------------------------------------------
; DATOS txt_7282: "Olympus"
;   0x7282..0x728a  (8 bytes)
DATA_txt_7282:
	defb 04fh,06ch,079h,06dh,070h,075h,073h,000h	; 7282  Olympus.

; ----------------------------------------------------------------------
; DATOS txt_728A: "The Black Dragon"
;   0x728a..0x729b  (17 bytes)
DATA_txt_728A:
	defb 054h,068h,065h,020h,042h,06ch,061h,063h,06bh,020h,044h,072h,061h,067h,06fh,06eh	; 728a  The Black Dragon
	defb 000h	; 729a

; ----------------------------------------------------------------------
; DATOS txt_729B: "The White Dragon"
;   0x729b..0x72ac  (17 bytes)
DATA_txt_729B:
	defb 054h,068h,065h,020h,057h,068h,069h,074h,065h,020h,044h,072h,061h,067h,06fh,06eh	; 729b  The White Dragon
	defb 000h	; 72ab

; ----------------------------------------------------------------------
; DATOS txt_72AC: "Shamino"
;   0x72ac..0x72b4  (8 bytes)
DATA_txt_72AC:
	defb 053h,068h,061h,06dh,069h,06eh,06fh,000h	; 72ac  Shamino.

; ----------------------------------------------------------------------
; DATOS txt_72B4: "Protection"
;   0x72b4..0x72bf  (11 bytes)
DATA_txt_72B4:
	defb 050h,072h,06fh,074h,065h,063h,074h,069h,06fh,06eh,000h	; 72b4  Protection.

; ----------------------------------------------------------------------
; DATOS txt_72BF: "Knowledge"
;   0x72bf..0x72c9  (10 bytes)
DATA_txt_72BF:
	defb 04bh,06eh,06fh,077h,06ch,065h,064h,067h,065h,000h	; 72bf  Knowledge.

; ----------------------------------------------------------------------
; DATOS txt_72C9: "Argonauts"
;   0x72c9..0x72d3  (10 bytes)
DATA_txt_72C9:
	defb 041h,072h,067h,06fh,06eh,061h,075h,074h,073h,000h	; 72c9  Argonauts.

; ----------------------------------------------------------------------
; DATOS txt_72D3: "Ozymandias"
;   0x72d3..0x72de  (11 bytes)
DATA_txt_72D3:
	defb 04fh,07ah,079h,06dh,061h,06eh,064h,069h,061h,073h,000h	; 72d3  Ozymandias.

; ----------------------------------------------------------------------
; DATOS txt_72DE: "The Sign Post"
;   0x72de..0x72ec  (14 bytes)
DATA_txt_72DE:
	defb 054h,068h,065h,020h,053h,069h,067h,06eh,020h,050h,06fh,073h,074h,000h	; 72de  The Sign Post.

; ----------------------------------------------------------------------
; DATOS txt_72EC: "Southern Sign Post"
;   0x72ec..0x72ff  (19 bytes)
DATA_txt_72EC:
	defb 053h,06fh,075h,074h,068h,065h,072h,06eh,020h,053h,069h,067h,06eh,020h,050h,06fh	; 72ec  Southern Sign Po
	defb 073h,074h,000h	; 72fc

; ----------------------------------------------------------------------
; DATOS txt_72FF: "Eastern Sign Post"
;   0x72ff..0x7311  (18 bytes)
DATA_txt_72FF:
	defb 045h,061h,073h,074h,065h,072h,06eh,020h,053h,069h,067h,06eh,020h,050h,06fh,073h	; 72ff  Eastern Sign Pos
	defb 074h,000h	; 730f

; ----------------------------------------------------------------------
; DATOS txt_7311: "Grave of Lost Soul"
;   0x7311..0x7324  (19 bytes)
DATA_txt_7311:
	defb 047h,072h,061h,076h,065h,020h,06fh,066h,020h,04ch,06fh,073h,074h,020h,053h,06fh	; 7311  Grave of Lost So
	defb 075h,06ch,000h	; 7321

; ----------------------------------------------------------------------
; DATOS txt_7324: "Unholy Hole"
;   0x7324..0x7330  (12 bytes)
DATA_txt_7324:
	defb 055h,06eh,068h,06fh,06ch,079h,020h,048h,06fh,06ch,065h,000h	; 7324  Unholy Hole.

; ----------------------------------------------------------------------
; DATOS txt_7330: "Perinia"
;   0x7330..0x7338  (8 bytes)
DATA_txt_7330:
	defb 050h,065h,072h,069h,06eh,069h,061h,000h	; 7330  Perinia.

; ----------------------------------------------------------------------
; DATOS txt_7338: "Montor"
;   0x7338..0x733f  (7 bytes)
DATA_txt_7338:
	defb 04dh,06fh,06eh,074h,06fh,072h,000h	; 7338

; ----------------------------------------------------------------------
; DATOS txt_733F: "Mines of Mt. Drash"
;   0x733f..0x7352  (19 bytes)
DATA_txt_733F:
	defb 04dh,069h,06eh,065h,073h,020h,06fh,066h,020h,04dh,074h,02eh,020h,044h,072h,061h	; 733f  Mines of Mt. Dra
	defb 073h,068h,000h	; 734f

; ----------------------------------------------------------------------
; DATOS txt_7352: "Gate to Hell"
;   0x7352..0x735f  (13 bytes)
DATA_txt_7352:
	defb 047h,061h,074h,065h,020h,074h,06fh,020h,048h,065h,06ch,06ch,000h	; 7352  Gate to Hell.

; ----------------------------------------------------------------------
; DATOS txt_735F: "Lost Caverns"
;   0x735f..0x736c  (13 bytes)
DATA_txt_735F:
	defb 04ch,06fh,073h,074h,020h,043h,061h,076h,065h,072h,06eh,073h,000h	; 735f  Lost Caverns.

; ----------------------------------------------------------------------
; DATOS txt_736C: "Doubt"
;   0x736c..0x7372  (6 bytes)
DATA_txt_736C:
	defb 044h,06fh,075h,062h,074h,000h	; 736c

; ----------------------------------------------------------------------
; DATOS txt_7372: "Mines of Mt.Drash II"
;   0x7372..0x7387  (21 bytes)
DATA_txt_7372:
	defb 04dh,069h,06eh,065h,073h,020h,06fh,066h,020h,04dh,074h,02eh,044h,072h,061h,073h	; 7372  Mines of Mt.Dras
	defb 068h,020h,049h,049h,000h	; 7382

; ----------------------------------------------------------------------
; DATOS txt_7387: "Death's Awakening"
;   0x7387..0x7399  (18 bytes)
DATA_txt_7387:
	defb 044h,065h,061h,074h,068h,027h,073h,020h,041h,077h,061h,06bh,065h,06eh,069h,06eh	; 7387  Death's Awakenin
	defb 067h,000h	; 7397

; ----------------------------------------------------------------------
; DATOS txt_7399: "Savage Place"
;   0x7399..0x73a6  (13 bytes)
DATA_txt_7399:
	defb 053h,061h,076h,061h,067h,065h,020h,050h,06ch,061h,063h,065h,000h	; 7399  Savage Place.

; ----------------------------------------------------------------------
; DATOS txt_73A6: "Scorpion Hole"
;   0x73a6..0x73b4  (14 bytes)
DATA_txt_73A6:
	defb 053h,063h,06fh,072h,070h,069h,06fh,06eh,020h,048h,06fh,06ch,065h,000h	; 73a6  Scorpion Hole.

; ----------------------------------------------------------------------
; DATOS txt_73B4: "Advari's Hole"
;   0x73b4..0x73c2  (14 bytes)
DATA_txt_73B4:
	defb 041h,064h,076h,061h,072h,069h,027h,073h,020h,048h,06fh,06ch,065h,000h	; 73b4  Advari's Hole.

; ----------------------------------------------------------------------
; DATOS txt_73C2: "Dead Warrior's Fight"
;   0x73c2..0x73d7  (21 bytes)
DATA_txt_73C2:
	defb 044h,065h,061h,064h,020h,057h,061h,072h,072h,069h,06fh,072h,027h,073h,020h,046h	; 73c2  Dead Warrior's F
	defb 069h,067h,068h,074h,000h	; 73d2

; ----------------------------------------------------------------------
; DATOS txt_73D7: "Horror of Harpies"
;   0x73d7..0x73e9  (18 bytes)
DATA_txt_73D7:
	defb 048h,06fh,072h,072h,06fh,072h,020h,06fh,066h,020h,048h,061h,072h,070h,069h,065h	; 73d7  Horror of Harpie
	defb 073h,000h	; 73e7

; ----------------------------------------------------------------------
; DATOS txt_73E9: "Labyrinth"
;   0x73e9..0x73f3  (10 bytes)
DATA_txt_73E9:
	defb 04ch,061h,062h,079h,072h,069h,06eh,074h,068h,000h	; 73e9  Labyrinth.

; ----------------------------------------------------------------------
; DATOS txt_73F3: "Where Hercules Died"
;   0x73f3..0x7407  (20 bytes)
DATA_txt_73F3:
	defb 057h,068h,065h,072h,065h,020h,048h,065h,072h,063h,075h,06ch,065h,073h,020h,044h	; 73f3  Where Hercules D
	defb 069h,065h,064h,000h	; 7403

; ----------------------------------------------------------------------
; DATOS txt_7407: "Horror of Harpies II"
;   0x7407..0x741c  (21 bytes)
DATA_txt_7407:
	defb 048h,06fh,072h,072h,06fh,072h,020h,06fh,066h,020h,048h,061h,072h,070h,069h,065h	; 7407  Horror of Harpie
	defb 073h,020h,049h,049h,000h	; 7417

; ----------------------------------------------------------------------
; DATOS txt_741C: "Gorgon Hole"
;   0x741c..0x7428  (12 bytes)
DATA_txt_741C:
	defb 047h,06fh,072h,067h,06fh,06eh,020h,048h,06fh,06ch,065h,000h	; 741c  Gorgon Hole.

; ----------------------------------------------------------------------
; DATOS txt_7428: "Tramp of Doom"
;   0x7428..0x7436  (14 bytes)
DATA_txt_7428:
	defb 054h,072h,061h,06dh,070h,020h,06fh,066h,020h,044h,06fh,06fh,06dh,000h	; 7428  Tramp of Doom.

; ----------------------------------------------------------------------
; DATOS txt_7436: "Viper's Pit"
;   0x7436..0x7442  (12 bytes)
DATA_txt_7436:
	defb 056h,069h,070h,065h,072h,027h,073h,020h,050h,069h,074h,000h	; 7436  Viper's Pit.

; ----------------------------------------------------------------------
; DATOS txt_7442: "Long Death"
;   0x7442..0x744d  (11 bytes)
DATA_txt_7442:
	defb 04ch,06fh,06eh,067h,020h,044h,065h,061h,074h,068h,000h	; 7442  Long Death.

; ----------------------------------------------------------------------
; DATOS txt_744D: "The End..."
;   0x744d..0x7458  (11 bytes)
DATA_txt_744D:
	defb 054h,068h,065h,020h,045h,06eh,064h,02eh,02eh,02eh,000h	; 744d  The End....

; ----------------------------------------------------------------------
; DATOS txt_7458: "Viper's Pit II"
;   0x7458..0x7467  (15 bytes)
DATA_txt_7458:
	defb 056h,069h,070h,065h,072h,027h,073h,020h,050h,069h,074h,020h,049h,049h,000h	; 7458  Viper's Pit II.

; ----------------------------------------------------------------------
; DATOS txt_7467: "Slow Death"
;   0x7467..0x7472  (11 bytes)
DATA_txt_7467:
	defb 053h,06ch,06fh,077h,020h,044h,065h,061h,074h,068h,000h	; 7467  Slow Death.

; ----------------------------------------------------------------------
; DATOS txt_7472: "Guild of Death"
;   0x7472..0x7481  (15 bytes)
DATA_txt_7472:
	defb 047h,075h,069h,06ch,064h,020h,06fh,066h,020h,044h,065h,061h,074h,068h,000h	; 7472  Guild of Death.

; ----------------------------------------------------------------------
; DATOS txt_7481: "Metal Twister"
;   0x7481..0x748f  (14 bytes)
DATA_txt_7481:
	defb 04dh,065h,074h,061h,06ch,020h,054h,077h,069h,073h,074h,065h,072h,000h	; 7481  Metal Twister.

; ----------------------------------------------------------------------
; DATOS txt_748F: "Troll's Hole"
;   0x748f..0x749c  (13 bytes)
DATA_txt_748F:
	defb 054h,072h,06fh,06ch,06ch,027h,073h,020h,048h,06fh,06ch,065h,000h	; 748f  Troll's Hole.

; ----------------------------------------------------------------------
; DATOS txt_749C: "Skull Smasher"
;   0x749c..0x74aa  (14 bytes)
DATA_txt_749C:
	defb 053h,06bh,075h,06ch,06ch,020h,053h,06dh,061h,073h,068h,065h,072h,000h	; 749c  Skull Smasher.

; ----------------------------------------------------------------------
; DATOS txt_74AA: "Spine Breaker"
;   0x74aa..0x74b8  (14 bytes)
DATA_txt_74AA:
	defb 053h,070h,069h,06eh,065h,020h,042h,072h,065h,061h,06bh,065h,072h,000h	; 74aa  Spine Breaker.

; ----------------------------------------------------------------------
; DATOS txt_74B8: "Doom"
;   0x74b8..0x74bd  (5 bytes)
DATA_txt_74B8:
	defb 044h,06fh,06fh,06dh,000h	; 74b8

; ----------------------------------------------------------------------
; DATOS txt_74BD: "Dead Cat's Life"
;   0x74bd..0x74cd  (16 bytes)
DATA_txt_74BD:
	defb 044h,065h,061h,064h,020h,043h,061h,074h,027h,073h,020h,04ch,069h,066h,065h,000h	; 74bd  Dead Cat's Life.

; ----------------------------------------------------------------------
; DATOS txt_74CD: "Morbid Adventure"
;   0x74cd..0x74de  (17 bytes)
DATA_txt_74CD:
	defb 04dh,06fh,072h,062h,069h,064h,020h,041h,064h,076h,065h,06eh,074h,075h,072h,065h	; 74cd  Morbid Adventure
	defb 000h	; 74dd

; ----------------------------------------------------------------------
; DATOS txt_74DE: "Free Death Hole"
;   0x74de..0x74ee  (16 bytes)
DATA_txt_74DE:
	defb 046h,072h,065h,065h,020h,044h,065h,061h,074h,068h,020h,048h,06fh,06ch,065h,000h	; 74de  Free Death Hole.

; ----------------------------------------------------------------------
; DATOS txt_74EE: "Dead Man's Walk"
;   0x74ee..0x74fe  (16 bytes)
DATA_txt_74EE:
	defb 044h,065h,061h,064h,020h,04dh,061h,06eh,027h,073h,020h,057h,061h,06ch,06bh,000h	; 74ee  Dead Man's Walk.

; ----------------------------------------------------------------------
; DATOS txt_74FE: "Dead Cat's Life II"
;   0x74fe..0x7511  (19 bytes)
DATA_txt_74FE:
	defb 044h,065h,061h,064h,020h,043h,061h,074h,027h,073h,020h,04ch,069h,066h,065h,020h	; 74fe  Dead Cat's Life 
	defb 049h,049h,000h	; 750e

; ----------------------------------------------------------------------
; DATOS txt_7511: "Hole to Hades"
;   0x7511..0x751f  (14 bytes)
DATA_txt_7511:
	defb 048h,06fh,06ch,065h,020h,074h,06fh,020h,048h,061h,064h,065h,073h,000h	; 7511  Hole to Hades.

; ----------------------------------------------------------------------
; DATOS nombres_de_continentes
;   0x751f..0x7527  (8 bytes)
DATA_nombres_de_continentes:
	defw 07527h,07535h,0753bh,0754ah	; 751f  -> DATA_txt_7527 DATA_txt_7535 DATA_txt_753B DATA_txt_754A

; ----------------------------------------------------------------------
; DATOS txt_7527: "ロード ブリティッシュ"
;   0x7527..0x7535  (14 bytes)
DATA_txt_7527:
	defb 0dbh,0b0h,0c4h,0deh,020h,0cch,0deh,0d8h,0c3h,0a8h,0afh,0bch,0adh,000h	; 7527  .... .........

; ----------------------------------------------------------------------
; DATOS txt_7535: "りょうしゅ"
;   0x7535..0x753b  (6 bytes)
DATA_txt_7535:
	defb 0f8h,08eh,093h,09ch,08dh,000h	; 7535

; ----------------------------------------------------------------------
; DATOS txt_753B: "だれも しらない あんこく"
;   0x753b..0x754a  (15 bytes)
DATA_txt_753B:
	defb 0e0h,0deh,0fah,0f3h,020h,09ch,0f7h,0e5h,092h,020h,091h,0fdh,09ah,098h,000h	; 753b  .... .... .....

; ----------------------------------------------------------------------
; DATOS txt_754A: "きょうい と ぜつぼう"
;   0x754a..0x7558  (14 bytes)
DATA_txt_754A:
	defb 097h,08eh,093h,092h,020h,0e4h,020h,09eh,0deh,0e2h,0eeh,0deh,093h,000h	; 754a  .... . .......

; ----------------------------------------------------------------------
; DATOS nombres_de_princesas
;   0x7558..0x7568  (16 bytes)
DATA_nombres_de_princesas:
	defw 07568h,07572h,0757ch,07586h,07590h,0759ah,075a4h,075aeh	; 7558

; ----------------------------------------------------------------------
; DATOS txt_7568: "    Julia"
;   0x7568..0x7572  (10 bytes)
DATA_txt_7568:
	defb 020h,020h,020h,020h,04ah,075h,06ch,069h,061h,000h	; 7568      Julia.

; ----------------------------------------------------------------------
; DATOS txt_7572: "Cassandra"
;   0x7572..0x757c  (10 bytes)
DATA_txt_7572:
	defb 043h,061h,073h,073h,061h,06eh,064h,072h,061h,000h	; 7572  Cassandra.

; ----------------------------------------------------------------------
; DATOS txt_757C: "   Marsha"
;   0x757c..0x7586  (10 bytes)
DATA_txt_757C:
	defb 020h,020h,020h,04dh,061h,072h,073h,068h,061h,000h	; 757c     Marsha.

; ----------------------------------------------------------------------
; DATOS txt_7586: "    Donna"
;   0x7586..0x7590  (10 bytes)
DATA_txt_7586:
	defb 020h,020h,020h,020h,044h,06fh,06eh,06eh,061h,000h	; 7586      Donna.

; ----------------------------------------------------------------------
; DATOS txt_7590: "  Kristen"
;   0x7590..0x759a  (10 bytes)
DATA_txt_7590:
	defb 020h,020h,04bh,072h,069h,073h,074h,065h,06eh,000h	; 7590    Kristen.

; ----------------------------------------------------------------------
; DATOS txt_759A: "     Beth"
;   0x759a..0x75a4  (10 bytes)
DATA_txt_759A:
	defb 020h,020h,020h,020h,020h,042h,065h,074h,068h,000h	; 759a       Beth.

; ----------------------------------------------------------------------
; DATOS txt_75A4: "     Lori"
;   0x75a4..0x75ae  (10 bytes)
DATA_txt_75A4:
	defb 020h,020h,020h,020h,020h,04ch,06fh,072h,069h,000h	; 75a4       Lori.

; ----------------------------------------------------------------------
; DATOS txt_75AE: "   Dianne"
;   0x75ae..0x75b8  (10 bytes)
DATA_txt_75AE:
	defb 020h,020h,020h,044h,069h,061h,06eh,06eh,065h,000h	; 75ae     Dianne.

; ----------------------------------------------------------------------
; DATOS gente_de_los_planos: Los quince habitantes de cada uno de los diez
;   planos: dibujo, columna, fila y vida
;   0x75b8..0x7a68  (1200 bytes)
DATA_gente_de_los_planos:
	defw 00014h,00021h,00004h,007d0h	; 75b8  -> 0x0014 0x0021 0x0004 DATA_pide_disco_del_juego_v22
	defw 00016h,00023h,0000ch,00001h	; 75c0
	defw 00011h,00001h,00006h,001f4h	; 75c8  -> 0x0011 0x0001 0x0006 DATA_cuantos_guardados
	defw 00011h,00011h,00006h,001f4h	; 75d0  -> 0x0011 0x0011 0x0006 DATA_cuantos_guardados
	defw 00011h,00011h,0000bh,001f4h	; 75d8  -> 0x0011 0x0011 0x000b DATA_cuantos_guardados
	defw 00011h,00019h,00007h,001f4h	; 75e0  -> 0x0011 0x0019 0x0007 DATA_cuantos_guardados
	defw 00011h,00019h,0000ch,001f4h	; 75e8  -> 0x0011 0x0019 0x000c DATA_cuantos_guardados
	defw 00011h,00024h,00009h,001f4h	; 75f0  -> 0x0011 0x0024 0x0009 DATA_cuantos_guardados
	defw 00013h,00023h,00006h,00001h	; 75f8
	defw 0ffffh,00000h,00000h,00000h	; 7600
	defw 0ffffh,00000h,00000h,00000h	; 7608
	defw 0ffffh,00000h,00000h,00000h	; 7610
	defw 0ffffh,00000h,00000h,00000h	; 7618
	defw 0ffffh,00000h,00000h,00000h	; 7620
	defw 0ffffh,00000h,00000h,00000h	; 7628
	defw 00014h,00019h,00004h,007d0h	; 7630  -> 0x0014 0x0019 0x0004 DATA_pide_disco_del_juego_v22
	defw 00016h,0001fh,00002h,00001h	; 7638
	defw 00011h,0001ch,0000ch,001f4h	; 7640  -> 0x0011 0x001c 0x000c DATA_cuantos_guardados
	defw 00011h,00022h,0000ch,001f4h	; 7648  -> 0x0011 0x0022 0x000c DATA_cuantos_guardados
	defw 00011h,00000h,00008h,001f4h	; 7650  -> 0x0011 0x0000 0x0008 DATA_cuantos_guardados
	defw 00011h,0000bh,00003h,001f4h	; 7658  -> 0x0011 0x000b 0x0003 DATA_cuantos_guardados
	defw 00011h,00016h,00001h,001f4h	; 7660  -> 0x0011 0x0016 0x0001 DATA_cuantos_guardados
	defw 00011h,0001ch,00001h,001f4h	; 7668  -> 0x0011 0x001c 0x0001 DATA_cuantos_guardados
	defw 00011h,00021h,00005h,001f4h	; 7670  -> 0x0011 0x0021 0x0005 DATA_cuantos_guardados
	defw 00013h,00016h,0000eh,00001h	; 7678
	defw 0ffffh,00000h,00000h,00000h	; 7680
	defw 0ffffh,00000h,00000h,00000h	; 7688
	defw 0ffffh,00000h,00000h,00000h	; 7690
	defw 0ffffh,00000h,00000h,00000h	; 7698
	defw 0ffffh,00000h,00000h,00000h	; 76a0
	defw 00013h,0000fh,00005h,00001h	; 76a8
	defw 00032h,00022h,00006h,00001h	; 76b0
	defw 00011h,00002h,00009h,001f4h	; 76b8  -> 0x0011 0x0002 0x0009 DATA_cuantos_guardados
	defw 00011h,00010h,00010h,001f4h	; 76c0  -> 0x0011 0x0010 0x0010 DATA_cuantos_guardados
	defw 00011h,00012h,00002h,001f4h	; 76c8  -> 0x0011 0x0012 0x0002 DATA_cuantos_guardados
	defw 00011h,00014h,00008h,001f4h	; 76d0  -> 0x0011 0x0014 0x0008 DATA_cuantos_guardados
	defw 00011h,00015h,00010h,001f4h	; 76d8  -> 0x0011 0x0015 0x0010 DATA_cuantos_guardados
	defw 00011h,00024h,00008h,001f4h	; 76e0  -> 0x0011 0x0024 0x0008 DATA_cuantos_guardados
	defw 00015h,00006h,00003h,00001h	; 76e8
	defw 00015h,00006h,0000eh,00001h	; 76f0
	defw 00015h,0000dh,0000eh,00001h	; 76f8
	defw 00015h,00019h,00003h,00001h	; 7700
	defw 00015h,00019h,0000ch,00001h	; 7708
	defw 00015h,00020h,00003h,00001h	; 7710
	defw 0ffffh,00000h,00000h,00000h	; 7718
	defw 00013h,0000fh,00009h,00001h	; 7720
	defw 00032h,0001bh,00003h,00001h	; 7728
	defw 00011h,00001h,0000ah,001f4h	; 7730  -> 0x0011 0x0001 0x000a DATA_cuantos_guardados
	defw 00011h,00009h,00008h,001f4h	; 7738  -> 0x0011 0x0009 0x0008 DATA_cuantos_guardados
	defw 00011h,00010h,00001h,001f4h	; 7740  -> 0x0011 0x0010 0x0001 DATA_cuantos_guardados
	defw 00011h,00015h,00010h,001f4h	; 7748  -> 0x0011 0x0015 0x0010 DATA_cuantos_guardados
	defw 00011h,00024h,00007h,001f4h	; 7750  -> 0x0011 0x0024 0x0007 DATA_cuantos_guardados
	defw 00015h,00004h,00010h,00001h	; 7758
	defw 00015h,00005h,00003h,00001h	; 7760
	defw 00015h,0000ch,00003h,00001h	; 7768
	defw 00015h,0001eh,00001h,00001h	; 7770
	defw 00015h,00022h,0000ch,00001h	; 7778
	defw 0ffffh,00000h,00000h,00000h	; 7780
	defw 0ffffh,00000h,00000h,00000h	; 7788
	defw 0ffffh,00000h,00000h,00000h	; 7790
	defw 00013h,00011h,00003h,00001h	; 7798
	defw 00032h,00015h,00005h,00001h	; 77a0
	defw 00011h,0000ah,0000ah,001f4h	; 77a8  -> 0x0011 0x000a 0x000a DATA_cuantos_guardados
	defw 00011h,0000fh,0000fh,001f4h	; 77b0  -> 0x0011 0x000f 0x000f DATA_cuantos_guardados
	defw 00011h,00016h,0000fh,001f4h	; 77b8  -> 0x0011 0x0016 0x000f DATA_cuantos_guardados
	defw 00011h,00017h,00009h,001f4h	; 77c0  -> 0x0011 0x0017 0x0009 DATA_cuantos_guardados
	defw 00015h,00003h,0000ch,00001h	; 77c8
	defw 00015h,00006h,00003h,00001h	; 77d0
	defw 00015h,00013h,00001h,00001h	; 77d8
	defw 00015h,00022h,00001h,00001h	; 77e0
	defw 0ffffh,00000h,00000h,00000h	; 77e8
	defw 0ffffh,00000h,00000h,00000h	; 77f0
	defw 0ffffh,00000h,00000h,00000h	; 77f8
	defw 0ffffh,00000h,00000h,00000h	; 7800
	defw 0ffffh,00000h,00000h,00000h	; 7808
	defw 00013h,00013h,0000ch,00001h	; 7810
	defw 00032h,00018h,00003h,00001h	; 7818
	defw 00011h,00001h,00007h,001f4h	; 7820  -> 0x0011 0x0001 0x0007 DATA_cuantos_guardados
	defw 00011h,00001h,0000bh,001f4h	; 7828  -> 0x0011 0x0001 0x000b DATA_cuantos_guardados
	defw 00011h,00008h,00010h,001f4h	; 7830  -> 0x0011 0x0008 0x0010 DATA_cuantos_guardados
	defw 00011h,0000eh,00007h,001f4h	; 7838  -> 0x0011 0x000e 0x0007 DATA_cuantos_guardados
	defw 00011h,0001dh,00010h,001f4h	; 7840  -> 0x0011 0x001d 0x0010 DATA_cuantos_guardados
	defw 00011h,00024h,0000bh,001f4h	; 7848  -> 0x0011 0x0024 0x000b DATA_cuantos_guardados
	defw 00015h,00004h,00001h,00001h	; 7850
	defw 00015h,0000ch,00001h,00001h	; 7858
	defw 00015h,00011h,00001h,00001h	; 7860
	defw 00015h,00016h,00001h,00001h	; 7868
	defw 00015h,0001ch,00001h,00001h	; 7870
	defw 00015h,00022h,00001h,00001h	; 7878
	defw 0ffffh,00000h,00000h,00000h	; 7880
	defw 00011h,00011h,00002h,001f4h	; 7888  -> 0x0011 0x0011 0x0002 DATA_cuantos_guardados
	defw 00011h,00011h,0000fh,001f4h	; 7890  -> 0x0011 0x0011 0x000f DATA_cuantos_guardados
	defw 00011h,00014h,00002h,001f4h	; 7898  -> 0x0011 0x0014 0x0002 DATA_cuantos_guardados
	defw 00011h,00014h,0000fh,001f4h	; 78a0  -> 0x0011 0x0014 0x000f DATA_cuantos_guardados
	defw 00015h,0000ch,00008h,00001h	; 78a8
	defw 00015h,00019h,00008h,00001h	; 78b0
	defw 0ffffh,00000h,00000h,00000h	; 78b8
	defw 0ffffh,00000h,00000h,00000h	; 78c0
	defw 0ffffh,00000h,00000h,00000h	; 78c8
	defw 0ffffh,00000h,00000h,00000h	; 78d0
	defw 0ffffh,00000h,00000h,00000h	; 78d8
	defw 0ffffh,00000h,00000h,00000h	; 78e0
	defw 0ffffh,00000h,00000h,00000h	; 78e8
	defw 0ffffh,00000h,00000h,00000h	; 78f0
	defw 0ffffh,00000h,00000h,00000h	; 78f8
	defw 00032h,00014h,00004h,00001h	; 7900
	defw 00011h,00001h,00001h,001f4h	; 7908  -> 0x0011 0x0001 0x0001 DATA_cuantos_guardados
	defw 00011h,00001h,00010h,001f4h	; 7910  -> 0x0011 0x0001 0x0010 DATA_cuantos_guardados
	defw 00011h,00008h,00009h,001f4h	; 7918  -> 0x0011 0x0008 0x0009 DATA_cuantos_guardados
	defw 00011h,00010h,0000fh,001f4h	; 7920  -> 0x0011 0x0010 0x000f DATA_cuantos_guardados
	defw 00011h,00012h,0000ah,001f4h	; 7928  -> 0x0011 0x0012 0x000a DATA_cuantos_guardados
	defw 00011h,00015h,0000fh,001f4h	; 7930  -> 0x0011 0x0015 0x000f DATA_cuantos_guardados
	defw 00011h,0001dh,00009h,001f4h	; 7938  -> 0x0011 0x001d 0x0009 DATA_cuantos_guardados
	defw 00011h,00024h,00001h,001f4h	; 7940  -> 0x0011 0x0024 0x0001 DATA_cuantos_guardados
	defw 00011h,00024h,00010h,001f4h	; 7948  -> 0x0011 0x0024 0x0010 DATA_cuantos_guardados
	defw 00015h,00008h,00004h,00001h	; 7950
	defw 00015h,00009h,0000dh,00001h	; 7958
	defw 00015h,00012h,00002h,00001h	; 7960
	defw 00015h,0001ch,0000dh,00001h	; 7968
	defw 00015h,0001dh,00004h,00001h	; 7970
	defw 00013h,0001fh,0000eh,00001h	; 7978
	defw 00032h,0001bh,00006h,00001h	; 7980
	defw 00011h,00004h,0000bh,001f4h	; 7988  -> 0x0011 0x0004 0x000b DATA_cuantos_guardados
	defw 00011h,00011h,0000eh,001f4h	; 7990  -> 0x0011 0x0011 0x000e DATA_cuantos_guardados
	defw 00011h,00014h,0000eh,001f4h	; 7998  -> 0x0011 0x0014 0x000e DATA_cuantos_guardados
	defw 00015h,00007h,00004h,00001h	; 79a0
	defw 00015h,00012h,00004h,00001h	; 79a8
	defw 00015h,0001dh,00003h,00001h	; 79b0
	defw 0ffffh,00000h,00000h,00000h	; 79b8
	defw 0ffffh,00000h,00000h,00000h	; 79c0
	defw 0ffffh,00000h,00000h,00000h	; 79c8
	defw 0ffffh,00000h,00000h,00000h	; 79d0
	defw 0ffffh,00000h,00000h,00000h	; 79d8
	defw 0ffffh,00000h,00000h,00000h	; 79e0
	defw 0ffffh,00000h,00000h,00000h	; 79e8
	defw 00013h,00013h,0000ah,00005h	; 79f0
	defw 00011h,00006h,0000ch,001f4h	; 79f8  -> 0x0011 0x0006 0x000c DATA_cuantos_guardados
	defw 00011h,00006h,0000fh,001f4h	; 7a00  -> 0x0011 0x0006 0x000f DATA_cuantos_guardados
	defw 00011h,00007h,00007h,001f4h	; 7a08  -> 0x0011 0x0007 0x0007 DATA_cuantos_guardados
	defw 00011h,00009h,00005h,001f4h	; 7a10  -> 0x0011 0x0009 0x0005 DATA_cuantos_guardados
	defw 00011h,0001ch,00011h,001f4h	; 7a18  -> 0x0011 0x001c 0x0011 DATA_cuantos_guardados
	defw 00011h,00025h,00008h,001f4h	; 7a20  -> 0x0011 0x0025 0x0008 DATA_cuantos_guardados
	defw 00015h,00001h,0000dh,00001h	; 7a28
	defw 00015h,00004h,00001h,00001h	; 7a30
	defw 00015h,00010h,00001h,00001h	; 7a38
	defw 00015h,00018h,00001h,00001h	; 7a40
	defw 00015h,00021h,00010h,00001h	; 7a48
	defw 00015h,00022h,00001h,00001h	; 7a50
	defw 0ffffh,00000h,00000h,00000h	; 7a58
	defw 0ffffh,00000h,00000h,00000h	; 7a60

; ----------------------------------------------------------------------
; DATOS dano_y_botin: El juego la lee con el numero del monstruo, de 0 a 14, y
;   solo tiene seis datos: del septimo en adelante coge los de la tabla de
;   detras
;   0x7a68..0x7a74  (12 bytes)
DATA_dano_y_botin:
	defw 0000ah,00005h,00004h,00003h,00002h,00001h	; 7a68

; ----------------------------------------------------------------------
; DATOS vida_de_monstruos: La vida con que nacen, entre diez
;   0x7a74..0x7a92  (30 bytes)
DATA_vida_de_monstruos:
	defw 00004h,00006h,00008h,0000ah,00001h,00002h,00004h,00006h	; 7a74
	defw 00008h,00002h,00004h,00006h,00008h,00009h,0000ah	; 7a84

; ----------------------------------------------------------------------
; DATOS suelta_8201: Del 2 al 10, de tres en tres: ninguna instruccion la
;   nombra
;   0x7a92..0x7ac4  (50 bytes)
DATA_suelta_8201:
	defw 00002h,00002h,00003h,00003h,00003h,00004h,00004h,00004h	; 7a92
	defw 00005h,00005h,00005h,00006h,00006h,00006h,00007h,00007h	; 7aa2
	defw 00007h,00008h,00008h,00008h,00009h,00009h,00009h,0000ah	; 7ab2
	defw 0000ah	; 7ac2

; ----------------------------------------------------------------------
; DATOS alcanzan_al_jugador: De cada cien veces, cuantas se mueve un monstruo,
;   segun el transporte del jugador
;   0x7ac4..0x7ad4  (16 bytes)
DATA_alcanzan_al_jugador:
	defw 00064h,00032h,00021h,00064h,00032h,00019h,0000ah,0000ah	; 7ac4

; ----------------------------------------------------------------------
; DATOS pasos_por_racion: Cuantos turnos dura una racion de mas, segun el
;   transporte
;   0x7ad4..0x7ae4  (16 bytes)
DATA_pasos_por_racion:
	defw 00002h,00003h,00003h,00004h,00005h,00006h,0000bh,00000h	; 7ad4

; ----------------------------------------------------------------------
; DATOS premio_del_monumento: Que atributo sube cada monumento; 0, ninguno; 6,
;   inteligencia
;   0x7ae4..0x7af4  (16 bytes)
DATA_premio_del_monumento:
	defw 00002h,00006h,00000h,00005h,00003h,00004h,00000h,00003h	; 7ae4

; ----------------------------------------------------------------------
; DATOS mensajes_de_paso
;   0x7af4..0x7b02  (14 bytes)
DATA_mensajes_de_paso:
	defw 07b02h,07b0eh,07b1ah,07b2fh,07b44h,07b57h,07b61h	; 7af4

; ----------------------------------------------------------------------
; DATOS txt_7B02: "うみには はいれない!"
;   0x7b02..0x7b0e  (12 bytes)
DATA_txt_7B02:
	defb 093h,0f0h,0e6h,0eah,020h,0eah,092h,0fah,0e5h,092h,021h,000h	; 7b02  .... .....!.

; ----------------------------------------------------------------------
; DATOS txt_7B0E: "やまには はいれない!"
;   0x7b0e..0x7b1a  (12 bytes)
DATA_txt_7B0E:
	defb 0f4h,0efh,0e6h,0eah,020h,0eah,092h,0fah,0e5h,092h,021h,000h	; 7b0e  .... .....!.

; ----------------------------------------------------------------------
; DATOS txt_7B1A: "エアーカーは もりを つうかできない!"
;   0x7b1a..0x7b2f  (21 bytes)
DATA_txt_7B1A:
	defb 0b4h,0b1h,0b0h,0b6h,0b0h,0eah,020h,0f3h,0f8h,086h,020h,0e2h,093h,096h,0e3h,0deh	; 7b1a  ...... ... .....
	defb 097h,0e5h,092h,021h,000h	; 7b2a

; ----------------------------------------------------------------------
; DATOS txt_7B2F: "フリゲートは すいじょう せんよう!"
;   0x7b2f..0x7b44  (21 bytes)
DATA_txt_7B2F:
	defb 0cch,0d8h,0b9h,0deh,0b0h,0c4h,0eah,020h,09dh,092h,09ch,0deh,08eh,093h,020h,09eh	; 7b2f  ....... ...... .
	defb 0fdh,0f6h,093h,021h,000h	; 7b3f

; ----------------------------------------------------------------------
; DATOS txt_7B44: "いかだは すいじょう せんよう!"
;   0x7b44..0x7b57  (19 bytes)
DATA_txt_7B44:
	defb 092h,096h,0e0h,0deh,0eah,020h,09dh,092h,09ch,0deh,08eh,093h,020h,09eh,0fdh,0f6h	; 7b44  ..... ...... ...
	defb 093h,021h,000h	; 7b54

; ----------------------------------------------------------------------
; DATOS txt_7B57: "に ぶつかった!"
;   0x7b57..0x7b61  (10 bytes)
DATA_txt_7B57:
	defb 0e6h,020h,0ech,0deh,0e2h,096h,08fh,0e0h,021h,000h	; 7b57  . ......!.

; ----------------------------------------------------------------------
; DATOS txt_7B61: "うごけない!"
;   0x7b61..0x7b69  (8 bytes)
DATA_txt_7B61:
	defb 093h,09ah,0deh,099h,0e5h,092h,021h,000h	; 7b61  ......!.

; ----------------------------------------------------------------------
; DATOS nombres_de_rumbos
;   0x7b69..0x7b73  (10 bytes)
DATA_nombres_de_rumbos:
	defw 07b73h,07b74h,07b79h,07b7eh,07b84h	; 7b69

; ----------------------------------------------------------------------
; DATOS puntos_de_relleno_v1: Variable de puntos_de_relleno
;   0x7b73..0x7b74  (1 bytes)
DATA_puntos_de_relleno_v1:
	defb 000h	; 7b73

; ----------------------------------------------------------------------
; DATOS txt_7B74: "West"
;   0x7b74..0x7b79  (5 bytes)
DATA_txt_7B74:
	defb 057h,065h,073h,074h,000h	; 7b74

; ----------------------------------------------------------------------
; DATOS txt_7B79: "East"
;   0x7b79..0x7b7e  (5 bytes)
DATA_txt_7B79:
	defb 045h,061h,073h,074h,000h	; 7b79

; ----------------------------------------------------------------------
; DATOS txt_7B7E: "North"
;   0x7b7e..0x7b84  (6 bytes)
DATA_txt_7B7E:
	defb 04eh,06fh,072h,074h,068h,000h	; 7b7e

; ----------------------------------------------------------------------
; DATOS txt_7B84: "South"
;   0x7b84..0x7b8a  (6 bytes)
DATA_txt_7B84:
	defb 053h,06fh,075h,074h,068h,000h	; 7b84

; ----------------------------------------------------------------------
; DATOS perspectiva_x: Donde caen las esquinas del pasillo, a cada distancia
;   0x7b8a..0x7b96  (12 bytes)
DATA_perspectiva_x:
	defw 00000h,00072h,000abh,000c8h,000d6h,000e4h	; 7b8a

; ----------------------------------------------------------------------
; DATOS perspectiva_y
;   0x7b96..0x7ba2  (12 bytes)
DATA_perspectiva_y:
	defw 00000h,00024h,00036h,0003fh,00044h,00048h	; 7b96

; ----------------------------------------------------------------------
; DATOS secretas_a: Las dieciseis casillas donde pueden ir las paredes con
;   puerta secreta o los campos de fuerza
;   0x7ba2..0x7bc2  (32 bytes)
DATA_secretas_a:
	defw 00004h,00008h,00005h,00002h,00008h,00001h,00005h,00004h	; 7ba2
	defw 00006h,00001h,00003h,00007h,00003h,00009h,00002h,00006h	; 7bb2

; ----------------------------------------------------------------------
; DATOS secretas_b
;   0x7bc2..0x7be2  (32 bytes)
DATA_secretas_b:
	defw 00001h,00001h,00002h,00003h,00003h,00004h,00004h,00005h	; 7bc2
	defw 00005h,00006h,00006h,00006h,00008h,00008h,00009h,00009h	; 7bd2

; ----------------------------------------------------------------------
; DATOS nombres_de_mazmorra: Los veinticinco de las mazmorras
;   0x7be2..0x7c14  (50 bytes)
DATA_nombres_de_mazmorra:
	defw 07c14h,07c1bh,07c21h,07c25h,07c30h,07c35h,07c3dh,07c44h	; 7be2
	defw 07c48h,07c50h,07c5eh,07c63h,07c6ah,07c73h,07c7ah,07c85h	; 7bf2
	defw 07c8ch,07c93h,07ca0h,07ca4h,07ca8h,07cb6h,07cc2h,07cc7h	; 7c02
	defw 07ccdh	; 7c12  -> DATA_txt_7CCD

; ----------------------------------------------------------------------
; DATOS txt_7C14: "レンジャー"
;   0x7c14..0x7c1b  (7 bytes)
DATA_txt_7C14:
	defb 0dah,0ddh,0bch,0deh,0ach,0b0h,000h	; 7c14

; ----------------------------------------------------------------------
; DATOS txt_7C1B: "スケルトン"
;   0x7c1b..0x7c21  (6 bytes)
DATA_txt_7C1B:
	defb 0bdh,0b9h,0d9h,0c4h,0ddh,000h	; 7c1b

; ----------------------------------------------------------------------
; DATOS txt_7C21: "シーフ"
;   0x7c21..0x7c25  (4 bytes)
DATA_txt_7C21:
	defb 0bch,0b0h,0cch,000h	; 7c21

; ----------------------------------------------------------------------
; DATOS txt_7C25: "ジャイアントラット"
;   0x7c25..0x7c30  (11 bytes)
DATA_txt_7C25:
	defb 0bch,0deh,0ach,0b2h,0b1h,0ddh,0c4h,0d7h,0afh,0c4h,000h	; 7c25  ...........

; ----------------------------------------------------------------------
; DATOS txt_7C30: "バット"
;   0x7c30..0x7c35  (5 bytes)
DATA_txt_7C30:
	defb 0cah,0deh,0afh,0c4h,000h	; 7c30

; ----------------------------------------------------------------------
; DATOS txt_7C35: "スパイダー"
;   0x7c35..0x7c3d  (8 bytes)
DATA_txt_7C35:
	defb 0bdh,0cah,0dfh,0b2h,0c0h,0deh,0b0h,000h	; 7c35  ........

; ----------------------------------------------------------------------
; DATOS txt_7C3D: "バーパー"
;   0x7c3d..0x7c44  (7 bytes)
DATA_txt_7C3D:
	defb 0cah,0deh,0b0h,0cah,0dfh,0b0h,000h	; 7c3d

; ----------------------------------------------------------------------
; DATOS txt_7C44: "オーク"
;   0x7c44..0x7c48  (4 bytes)
DATA_txt_7C44:
	defb 0b5h,0b0h,0b8h,000h	; 7c44

; ----------------------------------------------------------------------
; DATOS txt_7C48: "サイクロポス"
;   0x7c48..0x7c50  (8 bytes)
DATA_txt_7C48:
	defb 0bbh,0b2h,0b8h,0dbh,0ceh,0dfh,0bdh,000h	; 7c48  ........

; ----------------------------------------------------------------------
; DATOS txt_7C50: "ジェラティナスキューブ"
;   0x7c50..0x7c5e  (14 bytes)
DATA_txt_7C50:
	defb 0bch,0deh,0aah,0d7h,0c3h,0a8h,0c5h,0bdh,0b7h,0adh,0b0h,0cch,0deh,000h	; 7c50  ..............

; ----------------------------------------------------------------------
; DATOS txt_7C5E: "エティン"
;   0x7c5e..0x7c63  (5 bytes)
DATA_txt_7C5E:
	defb 0b4h,0c3h,0a8h,0ddh,000h	; 7c5e

; ----------------------------------------------------------------------
; DATOS txt_7C63: "たからばこ"
;   0x7c63..0x7c6a  (7 bytes)
DATA_txt_7C63:
	defb 0e0h,096h,0f7h,0eah,0deh,09ah,000h	; 7c63

; ----------------------------------------------------------------------
; DATOS txt_7C6A: "リザードマン"
;   0x7c6a..0x7c73  (9 bytes)
DATA_txt_7C6A:
	defb 0d8h,0bbh,0deh,0b0h,0c4h,0deh,0cfh,0ddh,000h	; 7c6a  .........

; ----------------------------------------------------------------------
; DATOS txt_7C73: "ミノタウロス"
;   0x7c73..0x7c7a  (7 bytes)
DATA_txt_7C73:
	defb 0d0h,0c9h,0c0h,0b3h,0dbh,0bdh,000h	; 7c73

; ----------------------------------------------------------------------
; DATOS txt_7C7A: "キャリオンクーパー"
;   0x7c7a..0x7c85  (11 bytes)
DATA_txt_7C7A:
	defb 0b7h,0ach,0d8h,0b5h,0ddh,0b8h,0b0h,0cah,0dfh,0b0h,000h	; 7c7a  ...........

; ----------------------------------------------------------------------
; DATOS txt_7C85: "タングラー"
;   0x7c85..0x7c8c  (7 bytes)
DATA_txt_7C85:
	defb 0c0h,0ddh,0b8h,0deh,0d7h,0b0h,000h	; 7c85

; ----------------------------------------------------------------------
; DATOS txt_7C8C: "グレムリン"
;   0x7c8c..0x7c93  (7 bytes)
DATA_txt_7C8C:
	defb 0b8h,0deh,0dah,0d1h,0d8h,0ddh,000h	; 7c8c

; ----------------------------------------------------------------------
; DATOS txt_7C93: "ワンダリングアイズ"
;   0x7c93..0x7ca0  (13 bytes)
DATA_txt_7C93:
	defb 0dch,0ddh,0c0h,0deh,0d8h,0ddh,0b8h,0deh,0b1h,0b2h,0bdh,0deh,000h	; 7c93  .............

; ----------------------------------------------------------------------
; DATOS txt_7CA0: "レイス"
;   0x7ca0..0x7ca4  (4 bytes)
DATA_txt_7CA0:
	defb 0dah,0b2h,0bdh,000h	; 7ca0

; ----------------------------------------------------------------------
; DATOS txt_7CA4: "リッチ"
;   0x7ca4..0x7ca8  (4 bytes)
DATA_txt_7CA4:
	defb 0d8h,0afh,0c1h,000h	; 7ca4

; ----------------------------------------------------------------------
; DATOS txt_7CA8: "インビジブルシーカー"
;   0x7ca8..0x7cb6  (14 bytes)
DATA_txt_7CA8:
	defb 0b2h,0ddh,0cbh,0deh,0bch,0deh,0cch,0deh,0d9h,0bch,0b0h,0b6h,0b0h,000h	; 7ca8  ..............

; ----------------------------------------------------------------------
; DATOS txt_7CB6: "マインドウィッパー"
;   0x7cb6..0x7cc2  (12 bytes)
DATA_txt_7CB6:
	defb 0cfh,0b2h,0ddh,0c4h,0deh,0b3h,0a8h,0afh,0cah,0dfh,0b0h,000h	; 7cb6  ............

; ----------------------------------------------------------------------
; DATOS txt_7CC2: "ゾーン"
;   0x7cc2..0x7cc7  (5 bytes)
DATA_txt_7CC2:
	defb 0bfh,0deh,0b0h,0ddh,000h	; 7cc2

; ----------------------------------------------------------------------
; DATOS txt_7CC7: "デーモン"
;   0x7cc7..0x7ccd  (6 bytes)
DATA_txt_7CC7:
	defb 0c3h,0deh,0b0h,0d3h,0ddh,000h	; 7cc7

; ----------------------------------------------------------------------
; DATOS txt_7CCD: "バルロン"
;   0x7ccd..0x7cd3  (6 bytes)
DATA_txt_7CCD:
	defb 0cah,0deh,0d9h,0dbh,0ddh,000h	; 7ccd

; ----------------------------------------------------------------------
; DATOS puntos_de_relleno_v2: Variable de puntos_de_relleno
;   0x7cd3..0x7cd5  (2 bytes)
DATA_puntos_de_relleno_v2:
	defb 000h,000h	; 7cd3

; ----------------------------------------------------------------------
; DATOS puntos_de_relleno_v3: Variable de puntos_de_relleno
;   0x7cd5..0x7cd7  (2 bytes)
DATA_puntos_de_relleno_v3:
	defb 000h,000h	; 7cd5

; ----------------------------------------------------------------------
; DATOS puntos_de_relleno_v4: Variable de puntos_de_relleno
;   0x7cd7..0x7cd9  (2 bytes)
DATA_puntos_de_relleno_v4:
	defb 000h,000h	; 7cd7

; ----------------------------------------------------------------------
; DATOS puntos_de_relleno_v5: Variable de puntos_de_relleno
;   0x7cd9..0x7cdb  (2 bytes)
DATA_puntos_de_relleno_v5:
	defb 000h,000h	; 7cd9

; ======================================================================
; CODIGO 0x7cdb..0x7d26  (75 bytes)
; ======================================================================


puntos_de_relleno:
	xor a			;7cdb
	sub l			;7cdc
	ld a,000h		;7cdd
	sbc a,h			;7cdf
	ret nc			;7ce0   ; if (HL == 0) vuelve
	push de			;7ce1
	push hl			;7ce2
	ld a,02eh		;7ce3
	call pon_letra		;7ce5   ; r1 = pon_letra(HL, (char)DE)
	pop hl			;7ce8
	dec hl			;7ce9
	pop de			;7cea
	jp puntos_de_relleno		;7ceb   ; HL = HL-1; a 0x7CDB
pagina_siguiente:
	ld de,00013h		;7cee   ; Renglon: 19
	ld hl,0000ch		;7cf1   ; Columna: 12
	call adorno_izquierdo		;7cf4   ; adorno_izquierdo(12, 19)
	ld de,00007h		;7cf7   ; Color: 7
	ld hl,07d26h		;7cfa   ; Texto: txt_7D26
	call pon_texto		;7cfd   ; pon_texto(txt_7D26, 7)
	ld de,00013h		;7d00   ; Renglon: 19
	ld hl,00013h		;7d03   ; Columna: 19
	call adorno_derecho		;7d06   ; adorno_derecho(19, 19)
	call espera_espacio		;7d09   ; espera_espacio()
	call barra_de_abajo		;7d0c   ; barra_de_abajo()
	ld hl,00000h		;7d0f
	push hl			;7d12   ; Color: 0
	ld hl,00097h		;7d13
	push hl			;7d16   ; A y: 151
	ld bc,001dfh		;7d17   ; A x: 479
	ld de,00028h		;7d1a   ; De y: 40
	ld hl,00020h		;7d1d   ; De x: 32
	call rellena		;7d20   ; r6 = rellena(32, 40, 479, 151, 0)
	pop bc			;7d23   ; Fuera de la pila: A y
	pop bc			;7d24   ; Fuera de la pila: Color
	ret			;7d25

; ----------------------------------------------------------------------
; DATOS txt_7D26: " More "
;   0x7d26..0x7d2d  (7 bytes)
DATA_txt_7D26:
	defb 020h,04dh,06fh,072h,065h,020h,000h	; 7d26

; ======================================================================
; CODIGO 0x7d2d..0x8043  (790 bytes)
; ======================================================================


lista_de_cosas:
	ld (07cd9h),hl		;7d2d   ; puntos_de_relleno_v5 = HL
	ex de,hl			;7d30
	ld (07cd7h),hl		;7d31   ; puntos_de_relleno_v4 = DE
lista_de_cosas_7D34:
	call pila_4		;7d34
	ld a,l			;7d37
	sub c			;7d38
	ld a,h			;7d39
	sbc a,b			;7d3a
	ret c			;7d3b   ; if (arg4 < BCu) vuelve; DE = ?
	ld l,c			;7d3c
	ld h,b			;7d3d
	add hl,hl			;7d3e
	ex de,hl			;7d3f
	ld hl,(07cd9h)		;7d40   ; puntos_de_relleno_v5
	add hl,de			;7d43
	ld a,(hl)			;7d44
	inc hl			;7d45
	or (hl)			;7d46
	jp z,lista_de_cosas_7DDB		;7d47   ; if (*(int*)(puntos_de_relleno_v5+BC*2) == 0) a 0x7DDB
	push bc			;7d4a
	ld hl,(07cd3h)		;7d4b   ; puntos_de_relleno_v2
	ld a,00ch		;7d4e
	sub l			;7d50
	ld a,000h		;7d51
	sbc a,h			;7d53
	jp nc,lista_de_cosas_7D60		;7d54   ; s0 = BC; if (puntos_de_relleno_v2 <= 12) a 0x7D60
	call pagina_siguiente		;7d57   ; pagina_siguiente()
	ld hl,00000h		;7d5a
	ld (07cd3h),hl		;7d5d   ; puntos_de_relleno_v2 = 0
lista_de_cosas_7D60:
	ld hl,(07cd3h)		;7d60   ; puntos_de_relleno_v2
	ld de,00005h		;7d63
	add hl,de			;7d66   ; Renglon: (char)(puntos_de_relleno_v2+5)
	ex de,hl			;7d67
	ld hl,00006h		;7d68   ; Columna: 6
	call situa		;7d6b   ; situa(6, (char)(puntos_de_relleno_v2+5))
	ld hl,(07cd3h)		;7d6e   ; puntos_de_relleno_v2
	inc hl			;7d71
	ld (07cd3h),hl		;7d72   ; puntos_de_relleno_v2++
	pop bc			;7d75
	push bc			;7d76
	call pila_8		;7d77
	call compara_bc_con_signo		;7d7a
	jp nz,lista_de_cosas_7D86		;7d7d   ; DE = ?; BC = s0; if (arg5 != BC) a 0x7D86
	ld hl,00002h		;7d80
	jp lista_de_cosas_7D89		;7d83   ; HL = 2; a 0x7D89
lista_de_cosas_7D86:
	ld hl,00007h		;7d86   ; HL = 7
lista_de_cosas_7D89:
	ld (07cd5h),hl		;7d89   ; puntos_de_relleno_v3 = HL
	push hl			;7d8c
	ld l,c			;7d8d
	ld h,b			;7d8e
	add hl,hl			;7d8f
	ex de,hl			;7d90
	ld hl,(07cd7h)		;7d91   ; puntos_de_relleno_v4
	add hl,de			;7d94
	ld e,(hl)			;7d95   ; Texto: *(int*)(puntos_de_relleno_v4+BC*2)
	inc hl			;7d96
	ld d,(hl)			;7d97
	ex de,hl			;7d98
	pop de			;7d99   ; Color: (char)HL
	call pon_texto		;7d9a   ; pon_texto(*(int*)(puntos_de_relleno_v4+BC*2), (char)HL, s0)
	pop bc			;7d9d   ; Fuera de la pila: un parametro
	push bc			;7d9e   ; Tercer parametro de puntos_de_relleno: s0
	ld hl,(07cd5h)		;7d9f   ; puntos_de_relleno_v3
	push hl			;7da2
	ld l,c			;7da3
	ld h,b			;7da4
	add hl,hl			;7da5
	ex de,hl			;7da6
	ld hl,(07cd7h)		;7da7   ; puntos_de_relleno_v4
	add hl,de			;7daa
	ld e,(hl)			;7dab   ; Primer parametro de strlen: *(int*)(puntos_de_relleno_v4+s0*2)
	inc hl			;7dac
	ld d,(hl)			;7dad
	ex de,hl			;7dae
	call strlen		;7daf   ; r4 = strlen(*(int*)(puntos_de_relleno_v4+s0*2))
	ld de,00010h		;7db2
	ld a,e			;7db5
	sub l			;7db6
	ld l,a			;7db7   ; Primer parametro de puntos_de_relleno: 16-r4
	ld a,d			;7db8
	sbc a,h			;7db9
	ld h,a			;7dba
	pop de			;7dbb   ; Segundo parametro de puntos_de_relleno: puntos_de_relleno_v3
	call puntos_de_relleno		;7dbc   ; puntos_de_relleno(16-r4, puntos_de_relleno_v3, s0)
	pop bc			;7dbf   ; Fuera de la pila: un parametro
	push bc			;7dc0   ; Quinto parametro: s0
	ld hl,(07cd5h)		;7dc1   ; puntos_de_relleno_v3
	push hl			;7dc4   ; Color: puntos_de_relleno_v3
	ld l,c			;7dc5
	ld h,b			;7dc6
	add hl,hl			;7dc7
	ex de,hl			;7dc8
	ld hl,(07cd9h)		;7dc9   ; puntos_de_relleno_v5
	add hl,de			;7dcc
	ld e,(hl)			;7dcd   ; Numero: *(int*)(puntos_de_relleno_v5+s0*2)
	inc hl			;7dce
	ld d,(hl)			;7dcf
	ex de,hl			;7dd0
	ld de,00004h		;7dd1   ; Cifras: 4
	ld c,02eh		;7dd4   ; Relleno: 46
	call pon_numero		;7dd6   ; pon_numero(*(int*)(puntos_de_relleno_v5+s0*2), 4, 46, puntos_de_relleno_v3, s0)
	pop bc			;7dd9   ; Fuera de la pila: Color
	pop bc			;7dda   ; BC = s0
lista_de_cosas_7DDB:
	inc bc			;7ddb
	jp lista_de_cosas_7D34		;7ddc   ; BC = BC+1; a 0x7D34
orden_estado:
	ld hl,00000h		;7ddf
	ld (07cd3h),hl		;7de2   ; puntos_de_relleno_v2 = 0
	ld hl,(0048eh)		;7de5   ; sitio
	ld a,l			;7de8
	sub 003h		;7de9
	or h			;7deb
	call z,barra_de_arriba		;7dec   ; if (sitio == 3) barra_de_arriba()
	call barra_de_abajo		;7def   ; barra_de_abajo()
	ld de,00007h		;7df2   ; Color: 7
	ld hl,08043h		;7df5   ; Texto: txt_8043
	call pon_texto		;7df8   ; pon_texto(txt_8043, 7)
	ld hl,08049h		;7dfb   ; Mensaje: ""
	call dice		;7dfe   ; dice("")
	ld hl,00000h		;7e01
	push hl			;7e04   ; Color: 0
	ld hl,00097h		;7e05
	push hl			;7e08   ; A y: 151
	ld bc,001e3h		;7e09   ; A x: 483
	ld de,00008h		;7e0c   ; De y: 8
	ld hl,0001ch		;7e0f   ; De x: 28
	call rellena		;7e12   ; rellena(28, 8, 483, 151, 0)
	pop bc			;7e15   ; Fuera de la pila: A y
	pop bc			;7e16   ; Fuera de la pila: Color
	ld de,00000h		;7e17   ; Renglon: 0
	ld hl,00008h		;7e1a   ; Columna: 8
	call adorno_izquierdo		;7e1d   ; adorno_izquierdo(8, 0)
	ld de,00007h		;7e20   ; Color: 7
	ld hl,0804ah		;7e23   ; Texto: txt_804A
	call pon_texto_vuelto		;7e26   ; pon_texto_vuelto(txt_804A, 7)
	ld de,00000h		;7e29   ; Renglon: 0
	ld hl,00017h		;7e2c   ; Columna: 23
	call adorno_derecho		;7e2f   ; adorno_derecho(23, 0)
	ld de,00002h		;7e32   ; Renglon: 2
	ld hl,00002h		;7e35   ; Columna: 2
	call situa		;7e38   ; situa(2, 2)
	ld de,00007h		;7e3b   ; Color: 7
	ld hl,08059h		;7e3e   ; Texto: txt_8059
	call pon_texto		;7e41   ; pon_texto(txt_8059, 7)
	ld de,00007h		;7e44   ; Color: 7
	ld hl,0014ah		;7e47   ; Texto: nombre
	call pon_texto		;7e4a   ; pon_texto(nombre, 7)
	ld de,00003h		;7e4d   ; Renglon: 3
	ld hl,00002h		;7e50   ; Columna: 2
	call situa		;7e53   ; situa(2, 3)
	ld de,00007h		;7e56   ; Color: 7
	ld hl,08062h		;7e59   ; Texto: txt_8062
	call pon_texto		;7e5c   ; pon_texto(txt_8062, 7)
	ld hl,00007h		;7e5f
	push hl			;7e62   ; Color: 7
	call nivel		;7e63   ; r14 = nivel()
	ld de,00001h		;7e66   ; Cifras: 1
	ld c,020h		;7e69   ; Relleno: 32
	call pon_numero		;7e6b   ; pon_numero(r14, 1, 32, 7)
	pop bc			;7e6e   ; Fuera de la pila: Color
	ld de,00007h		;7e6f
	ld hl,(0015eh)		;7e72   ; sexo
	ld a,l			;7e75
	or h			;7e76
	jp nz,orden_estado_7E80		;7e77   ; E = 7; if (sexo != 0) a 0x7E80
	ld hl,08069h		;7e7a   ; " オトコ "
	jp orden_estado_7E83		;7e7d   ; HL = txt_8069; a 0x7E83
orden_estado_7E80:
	ld hl,0806fh		;7e80   ; HL = txt_806F
orden_estado_7E83:
	call pon_texto_vuelto		;7e83   ; pon_texto_vuelto(HL, (char)DE)
	ld hl,(0015ah)		;7e86   ; raza
	add hl,hl			;7e89
	ld de,06dedh		;7e8a   ; nombres_de_razas
	add hl,de			;7e8d
	ld e,(hl)			;7e8e   ; Texto: nombres_de_razas[raza]
	inc hl			;7e8f
	ld d,(hl)			;7e90
	ex de,hl			;7e91
	ld de,00007h		;7e92   ; Color: 7
	call pon_texto		;7e95   ; r17 = pon_texto(nombres_de_razas[raza], 7)
	ld de,00007h		;7e98   ; Color: 7
	ld a,020h		;7e9b
	call pon_letra		;7e9d   ; pon_letra(r17, 7)
	ld hl,(0015ch)		;7ea0   ; oficio
	add hl,hl			;7ea3
	ld de,06e0bh		;7ea4   ; nombres_de_oficios
	add hl,de			;7ea7
	ld e,(hl)			;7ea8   ; Texto: nombres_de_oficios[oficio]
	inc hl			;7ea9
	ld d,(hl)			;7eaa
	ex de,hl			;7eab
	ld de,00007h		;7eac   ; Color: 7
	call pon_texto		;7eaf   ; pon_texto(nombres_de_oficios[oficio], 7)
	ld hl,0ffffh		;7eb2
	push hl			;7eb5   ; La que se lleva: -1
	ld hl,00006h		;7eb6
	push hl			;7eb9   ; Hasta: 6
	ld bc,00000h		;7eba   ; Desde: 0
	ld de,06e29h		;7ebd   ; Nombres: nombres_de_atributos
	ld hl,00160h		;7ec0   ; Cantidades: 352
	call lista_de_cosas		;7ec3   ; lista_de_cosas(352, nombres_de_atributos, 0, 6, -1)
	pop bc			;7ec6   ; Fuera de la pila: Hasta
	pop bc			;7ec7   ; Fuera de la pila: La que se lleva
	ld hl,(0016eh)		;7ec8   ; dinero
	ld de,0000ah		;7ecb
	call divide		;7ece
	ld a,e			;7ed1
	or d			;7ed2
	jp z,orden_estado_7F0B		;7ed3   ; if (dinero%10 == 0) a 0x7F0B
	ld hl,(07cd3h)		;7ed6   ; puntos_de_relleno_v2
	ld de,00005h		;7ed9
	add hl,de			;7edc   ; Renglon: (char)(puntos_de_relleno_v2+5)
	ex de,hl			;7edd
	ld hl,00006h		;7ede   ; Columna: 6
	call situa		;7ee1   ; situa(6, (char)(puntos_de_relleno_v2+5))
	ld de,00007h		;7ee4   ; Color: 7
	ld hl,08075h		;7ee7   ; Texto: txt_8075
	call pon_texto		;7eea   ; pon_texto(txt_8075, 7)
	ld hl,00007h		;7eed
	push hl			;7ef0   ; Color: 7
	ld hl,(0016eh)		;7ef1   ; dinero
	ld de,0000ah		;7ef4   ; Numero: dinero%10
	call divide		;7ef7
	ex de,hl			;7efa
	ld de,00004h		;7efb   ; Cifras: 4
	ld c,02eh		;7efe   ; Relleno: 46
	call pon_numero		;7f00   ; pon_numero(dinero%10, 4, 46, 7)
	pop bc			;7f03   ; Fuera de la pila: Color
	ld hl,(07cd3h)		;7f04   ; puntos_de_relleno_v2
	inc hl			;7f07
	ld (07cd3h),hl		;7f08   ; puntos_de_relleno_v2++
orden_estado_7F0B:
	ld hl,(0016eh)		;7f0b   ; dinero
	ld de,00064h		;7f0e
	call divide		;7f11
	ld hl,00009h		;7f14
	call compara_con_signo		;7f17
	jp nc,orden_estado_7F58		;7f1a   ; DE = dinero%100; if (9 >= DE) a 0x7F58
	ld hl,(07cd3h)		;7f1d   ; puntos_de_relleno_v2
	ld de,00005h		;7f20
	add hl,de			;7f23   ; Renglon: (char)(puntos_de_relleno_v2+5)
	ex de,hl			;7f24
	ld hl,00006h		;7f25   ; Columna: 6
	call situa		;7f28   ; situa(6, (char)(puntos_de_relleno_v2+5))
	ld de,00007h		;7f2b   ; Color: 7
	ld hl,08086h		;7f2e   ; Texto: txt_8086
	call pon_texto		;7f31   ; pon_texto(txt_8086, 7)
	ld hl,00007h		;7f34
	push hl			;7f37   ; Color: 7
	ld hl,(0016eh)		;7f38   ; dinero
	ld de,00064h		;7f3b   ; Numero: dinero%100/10
	call divide		;7f3e
	ex de,hl			;7f41
	ld de,0000ah		;7f42
	call divide		;7f45
	ld de,00004h		;7f48   ; Cifras: 4
	ld c,02eh		;7f4b   ; Relleno: 46
	call pon_numero		;7f4d   ; pon_numero(dinero%100/10, 4, 46, 7)
	pop bc			;7f50   ; Fuera de la pila: Color
	ld hl,(07cd3h)		;7f51   ; puntos_de_relleno_v2
	inc hl			;7f54
	ld (07cd3h),hl		;7f55   ; puntos_de_relleno_v2++
orden_estado_7F58:
	ld hl,(0016eh)		;7f58   ; dinero
	ex de,hl			;7f5b
	ld hl,00063h		;7f5c
	call compara_con_signo		;7f5f
	jp nc,orden_estado_7F99		;7f62   ; if (99 >= dinero) a 0x7F99
	ld hl,(07cd3h)		;7f65   ; puntos_de_relleno_v2
	ld de,00005h		;7f68
	add hl,de			;7f6b   ; Renglon: (char)(puntos_de_relleno_v2+5)
	ex de,hl			;7f6c
	ld hl,00006h		;7f6d   ; Columna: 6
	call situa		;7f70   ; situa(6, (char)(puntos_de_relleno_v2+5))
	ld de,00007h		;7f73   ; Color: 7
	ld hl,08097h		;7f76   ; Texto: txt_8097
	call pon_texto		;7f79   ; pon_texto(txt_8097, 7)
	ld hl,00007h		;7f7c
	push hl			;7f7f   ; Color: 7
	ld hl,(0016eh)		;7f80   ; Numero: dinero/100
	ld de,00064h		;7f83
	call divide		;7f86
	ld de,00004h		;7f89   ; Cifras: 4
	ld c,02eh		;7f8c   ; Relleno: 46
	call pon_numero		;7f8e   ; pon_numero(dinero/100, 4, 46, 7)
	pop bc			;7f91   ; Fuera de la pila: Color
	ld hl,(07cd3h)		;7f92   ; puntos_de_relleno_v2
	inc hl			;7f95
	ld (07cd3h),hl		;7f96   ; puntos_de_relleno_v2++
orden_estado_7F99:
	ld hl,(001f0h)		;7f99   ; naves_derribadas
	ld a,l			;7f9c
	or h			;7f9d
	jp z,orden_estado_7FCF		;7f9e   ; if (naves_derribadas == 0) a 0x7FCF
	ld hl,(07cd3h)		;7fa1   ; puntos_de_relleno_v2
	ld de,00005h		;7fa4
	add hl,de			;7fa7   ; Renglon: (char)(puntos_de_relleno_v2+5)
	ex de,hl			;7fa8
	ld hl,00006h		;7fa9   ; Columna: 6
	call situa		;7fac   ; situa(6, (char)(puntos_de_relleno_v2+5))
	ld de,00007h		;7faf   ; Color: 7
	ld hl,080a8h		;7fb2   ; Texto: txt_80A8
	call pon_texto_vuelto		;7fb5   ; pon_texto_vuelto(txt_80A8, 7)
	ld hl,00007h		;7fb8
	push hl			;7fbb   ; Color: 7
	ld c,02eh		;7fbc   ; Relleno: 46
	ld de,00004h		;7fbe   ; Cifras: 4
	ld hl,(001f0h)		;7fc1   ; Numero: naves_derribadas
	call pon_numero		;7fc4   ; pon_numero(naves_derribadas, 4, 46, 7)
	pop bc			;7fc7   ; Fuera de la pila: Color
	ld hl,(07cd3h)		;7fc8   ; puntos_de_relleno_v2
	inc hl			;7fcb
	ld (07cd3h),hl		;7fcc   ; puntos_de_relleno_v2++
orden_estado_7FCF:
	ld hl,(00178h)		;7fcf   ; armadura
	push hl			;7fd2   ; La que se lleva: armadura
	ld hl,00005h		;7fd3
	push hl			;7fd6   ; Hasta: 5
	ld bc,00001h		;7fd7   ; Desde: 1
	ld de,06ecdh		;7fda   ; Nombres: nombres_de_armaduras
	ld hl,0019eh		;7fdd   ; Cantidades: 414
	call lista_de_cosas		;7fe0   ; lista_de_cosas(414, nombres_de_armaduras, 1, 5, armadura)
	pop bc			;7fe3   ; Fuera de la pila: Hasta
	pop bc			;7fe4   ; Fuera de la pila: La que se lleva
	ld hl,(00174h)		;7fe5   ; arma
	push hl			;7fe8   ; La que se lleva: arma
	ld hl,0000fh		;7fe9
	push hl			;7fec   ; Hasta: 15
	ld bc,00001h		;7fed   ; Desde: 1
	ld de,06d62h		;7ff0   ; Nombres: nombres_de_armas
	ld hl,001aah		;7ff3   ; Cantidades: 426
	call lista_de_cosas		;7ff6   ; lista_de_cosas(426, nombres_de_armas, 1, 15, arma)
	pop bc			;7ff9   ; Fuera de la pila: Hasta
	pop bc			;7ffa   ; Fuera de la pila: La que se lleva
	ld hl,(00176h)		;7ffb   ; hechizo
	push hl			;7ffe   ; La que se lleva: hechizo
	ld hl,0000ah		;7fff
	push hl			;8002   ; Hasta: 10
	ld bc,00001h		;8003   ; Desde: 1
	ld de,06e60h		;8006   ; Nombres: nombres_de_hechizos
	ld hl,001cah		;8009   ; Cantidades: 458
	call lista_de_cosas		;800c   ; lista_de_cosas(458, nombres_de_hechizos, 1, 10, hechizo)
	pop bc			;800f   ; Fuera de la pila: Hasta
	pop bc			;8010   ; Fuera de la pila: La que se lleva
	ld hl,(0017ah)		;8011   ; transporte
	push hl			;8014   ; La que se lleva: transporte
	ld hl,00007h		;8015
	push hl			;8018   ; Hasta: 7
	ld bc,00001h		;8019   ; Desde: 1
	ld de,06efdh		;801c   ; Nombres: nombres_de_transportes
	ld hl,001e0h		;801f   ; Cantidades: 480
	call lista_de_cosas		;8022   ; lista_de_cosas(480, nombres_de_transportes, 1, 7, transporte)
	pop bc			;8025   ; Fuera de la pila: Hasta
	pop bc			;8026   ; Fuera de la pila: La que se lleva
	ld hl,0ffffh		;8027
	push hl			;802a   ; La que se lleva: -1
	ld hl,00003h		;802b
	push hl			;802e   ; Hasta: 3
	ld bc,00000h		;802f   ; Desde: 0
	ld de,06f35h		;8032   ; Nombres: nombres_de_gemas
	ld hl,00196h		;8035   ; Cantidades: 406
	call lista_de_cosas		;8038   ; lista_de_cosas(406, nombres_de_gemas, 0, 3, -1)
	pop bc			;803b   ; Fuera de la pila: Hasta
	pop bc			;803c   ; Fuera de la pila: La que se lleva
	call espera_espacio		;803d   ; r38 = espera_espacio()
	jp barra_de_arriba		;8040   ; vuelve con barra_de_arriba()

; ----------------------------------------------------------------------
; DATOS txt_8043: "ステータス"
;   0x8043..0x8049  (6 bytes)
DATA_txt_8043:
	defb 0bdh,0c3h,0b0h,0c0h,0bdh,000h	; 8043

; ----------------------------------------------------------------------
; DATOS vacio_8049: Un texto vacio: solo pasa de linea
;   0x8049..0x804a  (1 bytes)
DATA_vacio_8049:
	defb 000h	; 8049

; ----------------------------------------------------------------------
; DATOS txt_804A: " ショジヒン  イチラン "
;   0x804a..0x8059  (15 bytes)
DATA_txt_804A:
	defb 020h,0bch,0aeh,0bch,0deh,0cbh,0ddh,020h,020h,0b2h,0c1h,0d7h,0ddh,020h,000h	; 804a   ......  .... .

; ----------------------------------------------------------------------
; DATOS txt_8059: "プレーヤー: "
;   0x8059..0x8062  (9 bytes)
DATA_txt_8059:
	defb 0cch,0dfh,0dah,0b0h,0d4h,0b0h,03ah,020h,000h	; 8059  ......: .

; ----------------------------------------------------------------------
; DATOS txt_8062: "レベル: "
;   0x8062..0x8069  (7 bytes)
DATA_txt_8062:
	defb 0dah,0cdh,0deh,0d9h,03ah,020h,000h	; 8062

; ----------------------------------------------------------------------
; DATOS txt_8069: " オトコ "
;   0x8069..0x806f  (6 bytes)
DATA_txt_8069:
	defb 020h,0b5h,0c4h,0bah,020h,000h	; 8069

; ----------------------------------------------------------------------
; DATOS txt_806F: " オンナ "
;   0x806f..0x8075  (6 bytes)
DATA_txt_806F:
	defb 020h,0b5h,0ddh,0c5h,020h,000h	; 806f

; ----------------------------------------------------------------------
; DATOS txt_8075: "Copper pence...."
;   0x8075..0x8086  (17 bytes)
DATA_txt_8075:
	defb 043h,06fh,070h,070h,065h,072h,020h,070h,065h,06eh,063h,065h,02eh,02eh,02eh,02eh	; 8075  Copper pence....
	defb 000h	; 8085

; ----------------------------------------------------------------------
; DATOS txt_8086: "Silver picses..."
;   0x8086..0x8097  (17 bytes)
DATA_txt_8086:
	defb 053h,069h,06ch,076h,065h,072h,020h,070h,069h,063h,073h,065h,073h,02eh,02eh,02eh	; 8086  Silver picses...
	defb 000h	; 8096

; ----------------------------------------------------------------------
; DATOS txt_8097: "Gold crowns....."
;   0x8097..0x80a8  (17 bytes)
DATA_txt_8097:
	defb 047h,06fh,06ch,064h,020h,063h,072h,06fh,077h,06eh,073h,02eh,02eh,02eh,02eh,02eh	; 8097  Gold crowns.....
	defb 000h	; 80a7

; ----------------------------------------------------------------------
; DATOS txt_80A8: "ゲキツイシタ ウチュウセン.."
;   0x80a8..0x80b9  (17 bytes)
DATA_txt_80A8:
	defb 0b9h,0deh,0b7h,0c2h,0b2h,0bch,0c0h,020h,0b3h,0c1h,0adh,0b3h,0beh,0ddh,02eh,02eh	; 80a8  ....... ........
	defb 000h	; 80b8

; ======================================================================
; CODIGO 0x80b9..0x8103  (74 bytes)
; ======================================================================


espera_espacio:
	ld de,00018h		;80b9   ; Renglon: 24
	ld hl,00001h		;80bc   ; Columna: 1
	call situa		;80bf   ; situa(1, 24)
	ld de,00007h		;80c2   ; Color: 7
	ld hl,08103h		;80c5   ; Texto: txt_8103
	call pon_texto		;80c8   ; pon_texto(txt_8103, 7)
	ld de,00007h		;80cb   ; Color: 7
	ld hl,0810ch		;80ce   ; Texto: txt_810C
	call pon_texto_vuelto		;80d1   ; pon_texto_vuelto(txt_810C, 7)
espera_espacio_80D4:
	ld hl,00007h		;80d4   ; Color del cursor: 7
	call espera_tecla		;80d7   ; r4 = espera_tecla(7)
	cp 00dh		;80da
	jp z,espera_espacio_80E4		;80dc   ; A = r4; if (r4 == 13) a 0x80E4
	cp 020h		;80df
	jp nz,espera_espacio_80D4		;80e1   ; if (A != 32) a 0x80D4
espera_espacio_80E4:
	ld hl,00000h		;80e4
	push hl			;80e7   ; Color: 0
	ld hl,000c7h		;80e8
	push hl			;80eb   ; A y: 199
	ld bc,0013fh		;80ec   ; A x: 319
	ld de,000c0h		;80ef   ; De y: 192
	ld hl,00000h		;80f2   ; De x: 0
	call rellena		;80f5   ; r5 = rellena(0, 192, 319, 199, 0)
	pop bc			;80f8   ; Fuera de la pila: A y
	pop bc			;80f9   ; Fuera de la pila: Color
	ld de,00018h		;80fa
	ld hl,00001h		;80fd
	jp situa		;8100   ; vuelve con situa(1, 24)

; ----------------------------------------------------------------------
; DATOS txt_8103: "スペースキー "
;   0x8103..0x810c  (9 bytes)
DATA_txt_8103:
	defb 0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,020h,000h	; 8103  ....... .

; ----------------------------------------------------------------------
; DATOS txt_810C: "ヲ オシテクダサイ:"
;   0x810c..0x8118  (12 bytes)
DATA_txt_810C:
	defb 0a6h,020h,0b5h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,03ah,000h	; 810c  . ........:.

; ======================================================================
; CODIGO 0x8118..0x81e4  (204 bytes)
; ======================================================================


barra_de_abajo:
	ld hl,00007h		;8118
	push hl			;811b   ; Color: 7
	ld hl,00098h		;811c
	push hl			;811f   ; A y: 152
	ld bc,0013fh		;8120   ; A x: 319
	ld de,00098h		;8123   ; De y: 152
	ld hl,000aah		;8126   ; De x: 170
	call linea		;8129   ; linea(170, 152, 319, 152, 7)
	pop bc			;812c   ; Fuera de la pila: A y
	pop bc			;812d   ; Fuera de la pila: Color
	ld hl,00001h		;812e
	push hl			;8131   ; Color: 1
	ld hl,0009eh		;8132
	push hl			;8135   ; A y: 158
	ld bc,0013fh		;8136   ; A x: 319
	ld de,00099h		;8139   ; De y: 153
	ld hl,000aah		;813c   ; De x: 170
	call rellena		;813f   ; rellena(170, 153, 319, 158, 1)
	pop bc			;8142   ; Fuera de la pila: A y
	pop bc			;8143   ; Fuera de la pila: Color
	ld hl,00007h		;8144
	push hl			;8147   ; Color: 7
	ld hl,0009fh		;8148
	push hl			;814b   ; A y: 159
	ld bc,0013fh		;814c   ; A x: 319
	ld de,0009fh		;814f   ; De y: 159
	ld hl,000aah		;8152   ; De x: 170
	call linea		;8155   ; r3 = linea(170, 159, 319, 159, 7)
	pop bc			;8158   ; Fuera de la pila: A y
	pop bc			;8159   ; Fuera de la pila: Color
	ret			;815a
barra_de_arriba:
	ld hl,00001h		;815b
	push hl			;815e   ; Color: 1
	ld hl,00006h		;815f
	push hl			;8162   ; A y: 6
	ld bc,0017fh		;8163   ; A x: 383
	ld de,00000h		;8166   ; De y: 0
	ld hl,00080h		;8169   ; De x: 128
	call rellena		;816c   ; rellena(128, 0, 383, 6, 1)
	pop bc			;816f   ; Fuera de la pila: A y
	pop bc			;8170   ; Fuera de la pila: Color
	ld hl,00007h		;8171
	push hl			;8174   ; Color: 7
	ld hl,00007h		;8175
	push hl			;8178   ; A y: 7
	ld bc,0017fh		;8179   ; A x: 383
	ld de,00007h		;817c   ; De y: 7
	ld hl,00080h		;817f   ; De x: 128
	call linea		;8182   ; r2 = linea(128, 7, 383, 7, 7)
	pop bc			;8185   ; Fuera de la pila: A y
	pop bc			;8186   ; Fuera de la pila: Color
	ret			;8187
vram_pon_byte:
	di			;8188   ; di
	push af			;8189
	push hl			;818a
	ld a,h			;818b
	and 0c0h		;818c
	rlca			;818e
	rlca			;818f
	or 004h		;8190
	out (099h),a		;8192   ; out(099h, rlca(rlca(hi(HL)&192))|4)
	ld a,08eh		;8194
	out (099h),a		;8196   ; out(099h, 142)
	pop hl			;8198
	ld a,l			;8199
	out (099h),a		;819a   ; out(099h, (char)HL)
	ld a,h			;819c
	and 03fh		;819d
	or 040h		;819f
	out (099h),a		;81a1   ; out(099h, (hi(HL)&63)|64)
	nop			;81a3
	ld a,e			;81a4
	out (098h),a		;81a5   ; out(098h, E)
	ei			;81a7   ; ei
	pop af			;81a8
	ret			;81a9
copia_a_vram:
	di			;81aa   ; di
	push af			;81ab
	call vram_direccion		;81ac   ; r1 = vram_direccion(HL)
	or 040h		;81af
	out (099h),a		;81b1   ; out(099h, (char)r1|64); s0 = A; HL = r1
copia_a_vram_81B3:
	ld a,(hl)			;81b3
	out (098h),a		;81b4   ; out(098h, *HL)
	inc hl			;81b6
	dec de			;81b7
	ld a,e			;81b8
	or d			;81b9
	jr nz,copia_a_vram_81B3		;81ba   ; HL = HL+1; DE = DE-1; if (DE != 0) a 0x81B3
	pop af			;81bc
	ei			;81bd   ; ei
	ret			;81be
copia_de_vram:
	di			;81bf   ; di
	push af			;81c0
	call vram_direccion		;81c1   ; r1 = vram_direccion(HL)
	out (099h),a		;81c4   ; out(099h, (char)r1)
	nop			;81c6
	nop			;81c7
	nop			;81c8   ; s0 = A; HL = r1
copia_de_vram_81C9:
	in a,(098h)		;81c9
	ld (hl),a			;81cb   ; *HL = in(098h)
	inc hl			;81cc
	dec de			;81cd
	ld a,e			;81ce
	or d			;81cf
	jr nz,copia_de_vram_81C9		;81d0   ; HL = HL+1; DE = DE-1; if (DE != 0) a 0x81C9
	pop af			;81d2
	ei			;81d3   ; ei
	ret			;81d4
vram_direccion:
	ld a,007h		;81d5
	out (099h),a		;81d7   ; out(099h, 7)
	ld a,08eh		;81d9
	out (099h),a		;81db   ; out(099h, 142)
	ld a,000h		;81dd
	out (099h),a		;81df   ; out(099h, 0)
	ld a,010h		;81e1
	ret			;81e3   ; vuelve con HL

; ----------------------------------------------------------------------
; DATOS pinta_figura_v1: Datos de pinta_figura
;   0x81e4..0x8221  (61 bytes)
DATA_pinta_figura_v1:
	defb 07eh,0bah,088h,046h,088h,028h,097h,0d8h,097h,0bah,088h,07fh,07eh,0bah,000h,046h	; 81e4  ~..F.(......~..F
	defb 000h,028h,0f1h,0d8h,0f1h,0bah,000h,07fh,07eh,0ech,088h,0ech,000h,07eh,014h,088h	; 81f4  .(......~....~..
	defb 014h,000h,07eh,0ech,09ch,014h,09ch,07eh,0ech,0b5h,014h,0b5h,07eh,0ech,0d3h,014h	; 8204  ..~....~....~...
	defb 0d3h,07eh,0ech,0f1h,014h,0f1h,07fh,07eh,000h,088h,000h,000h,07fh	; 8214  .~.....~.....

; ----------------------------------------------------------------------
; DATOS pinta_figura_v2: Datos de pinta_figura
;   0x8221..0x8225  (4 bytes)
DATA_pinta_figura_v2:
	defb 088h,070h,060h,058h	; 8221

; ----------------------------------------------------------------------
; DATOS pinta_figura_v3: Datos de pinta_figura
;   0x8225..0x8229  (4 bytes)
DATA_pinta_figura_v3:
	defb 0e4h,081h,0f0h,081h	; 8225

; ----------------------------------------------------------------------
; DATOS pinta_figura_v4: Datos de pinta_figura
;   0x8229..0x823d  (20 bytes)
DATA_pinta_figura_v4:
	defb 0fch,081h,01bh,082h,0e7h,000h,040h,000h,0cfh,000h,030h,000h,0b7h,000h,020h,000h	; 8229  ......@...0... .
	defb 09fh,000h,010h,000h	; 8239

; ----------------------------------------------------------------------
; DATOS pinta_figura_v5: Variable de pinta_figura
;   0x823d..0x823f  (2 bytes)
DATA_pinta_figura_v5:
	defb 000h,000h	; 823d

; ----------------------------------------------------------------------
; DATOS pinta_figura_v6: Variable de pinta_figura
;   0x823f..0x8240  (1 bytes)
DATA_pinta_figura_v6:
	defb 000h	; 823f

; ----------------------------------------------------------------------
; DATOS pinta_figura_v7: Variable de pinta_figura
;   0x8240..0x8241  (1 bytes)
DATA_pinta_figura_v7:
	defb 000h	; 8240

; ----------------------------------------------------------------------
; DATOS pinta_figura_v8: Datos de pinta_figura
;   0x8241..0x8245  (4 bytes)
DATA_pinta_figura_v8:
	defb 000h,000h,0d2h,001h	; 8241

; ----------------------------------------------------------------------
; DATOS pinta_figura_v9: Variable de pinta_figura
;   0x8245..0x8247  (2 bytes)
DATA_pinta_figura_v9:
	defb 000h,000h	; 8245

; ----------------------------------------------------------------------
; DATOS pinta_figura_v10: Variable de pinta_figura
;   0x8247..0x8249  (2 bytes)
DATA_pinta_figura_v10:
	defb 000h,000h	; 8247

; ----------------------------------------------------------------------
; DATOS pinta_figura_v11: Datos de pinta_figura
;   0x8249..0x824f  (6 bytes)
DATA_pinta_figura_v11:
	defb 000h,000h,001h,000h,000h,098h	; 8249

; ----------------------------------------------------------------------
; DATOS pinta_figura_v12: Variable de pinta_figura
;   0x824f..0x8251  (2 bytes)
DATA_pinta_figura_v12:
	defb 000h,000h	; 824f

; ----------------------------------------------------------------------
; DATOS pinta_figura_v13: Variable de pinta_figura
;   0x8251..0x8253  (2 bytes)
DATA_pinta_figura_v13:
	defb 000h,000h	; 8251

; ----------------------------------------------------------------------
; DATOS pinta_figura_v14: Datos de pinta_figura
;   0x8253..0x825d  (10 bytes)
DATA_pinta_figura_v14:
	defb 000h,000h,0d2h,001h,001h,000h,001h,000h,000h,090h	; 8253  ..........

; ======================================================================
; CODIGO 0x825d..0x83ca  (365 bytes)
; ======================================================================


pinta_figura:		; El dibujo L a la distancia E: los que son mapas de puntos, encogidos; los demas, a lineas
	push ix		;825d
	push af			;825f
	ld a,e			;8260
	and a			;8261
	jr nz,pinta_figura_8265		;8262   ; s0 = ix; s1 = A; L = L; C = C; A = E; if (E) a 0x8265
	inc a			;8264   ; A = A+1
pinta_figura_8265:
	cp 005h		;8265
	jr c,pinta_figura_826B		;8267   ; if (A < 5) a 0x826B
	ld a,004h		;8269   ; A = 4
pinta_figura_826B:
	ld (0823fh),a		;826b   ; pinta_figura_v6 = A
	ld a,c			;826e
	ld (08240h),a		;826f   ; pinta_figura_v7 = (char)BC
	ld a,l			;8272
	cp 01ah		;8273
	jr nc,pinta_figura_82BF		;8275   ; A = (char)HL; if ((char)HL >= 26) a 0x82BF
	ld a,(0823fh)		;8277   ; pinta_figura_v6
	neg		;827a
	add a,005h		;827c
	ld (0823fh),a		;827e   ; pinta_figura_v6 = neg(pinta_figura_v6)+5
	ld a,l			;8281
	ld d,l			;8282
	and 0f8h		;8283
	ld l,a			;8285
	ld h,000h		;8286
	add hl,hl			;8288
	add hl,hl			;8289
	ld bc,00150h		;828a
	add hl,bc			;828d
	ld (08251h),hl		;828e   ; pinta_figura_v13 = 336+((char)HL&248)*4
	ld a,d			;8291
	and 007h		;8292
	ld l,a			;8294
	add a,a			;8295
	add a,l			;8296
	ld l,a			;8297
	ld h,000h		;8298
	add hl,hl			;829a
	add hl,hl			;829b
	add hl,hl			;829c
	add hl,hl			;829d
	ld (0823dh),hl		;829e   ; pinta_figura_v5 = (((char)HL&7<<1)+((char)HL&7))*16
	ld a,(0823fh)		;82a1   ; Primer parametro de mide_la_figura: pinta_figura_v6
	ld c,a			;82a4
	call mide_la_figura		;82a5   ; mide_la_figura(pinta_figura_v6)
	ld b,020h		;82a8   ; BC = (32:(char)BC?)
pinta_figura_82AA:
	push bc			;82aa   ; Cuarto parametro de repite_orden: BC
	call pinta_columna		;82ab   ; pinta_columna((char)BC)
	ld hl,(08251h)		;82ae   ; pinta_figura_v13
	inc hl			;82b1   ; Primer parametro de repite_orden: pinta_figura_v13+1
	ld (08251h),hl		;82b2   ; pinta_figura_v13++
	call repite_orden		;82b5   ; repite_orden(pinta_figura_v13+1, DE?, (char)BC?, BC)
	pop bc			;82b8   ; Fuera de la pila: un parametro
	djnz pinta_figura_82AA		;82b9   ; si --B, a a 0x82AA
	pop af			;82bb
	pop ix		;82bc
	ret			;82be
pinta_figura_82BF:
	sub 01ah		;82bf
	add a,a			;82c1
	ld e,a			;82c2
	ld d,000h		;82c3
	ld hl,08225h		;82c5   ; pinta_figura_v3
	add hl,de			;82c8
	ld e,(hl)			;82c9
	inc hl			;82ca
	ld d,(hl)			;82cb
	ex de,hl			;82cc
	push hl			;82cd
	pop ix		;82ce   ; DE = v8226+(A-26<<1)
pinta_figura_82D0:
	ld a,(ix+000h)		;82d0
	cp 07fh		;82d3
	jr z,pinta_figura_82F5		;82d5   ; A = (ix+000h); if ((ix+000h) == 127) a 0x82F5
	cp 07eh		;82d7
	jr z,pinta_figura_82E7		;82d9   ; if (A == 126'~') a 0x82E7
	call punto_de_la_figura		;82db   ; r4 = punto_de_la_figura(DE)
	push ix		;82de
	call linea_desde_la_ultima		;82e0   ; r5 = linea_desde_la_ultima(r4, DE?, (char)BC?)
	pop ix		;82e3
	jr pinta_figura_82D0		;82e5   ; a 0x82D0
pinta_figura_82E7:
	inc ix		;82e7
	call punto_de_la_figura		;82e9   ; r6 = punto_de_la_figura(DE)
	push ix		;82ec
	call punto		;82ee   ; r7 = punto(r6, DE?, (char)BC?)
	pop ix		;82f1
	jr pinta_figura_82D0		;82f3   ; a 0x82D0
pinta_figura_82F5:
	pop af			;82f5
	pop ix		;82f6
	ret			;82f8
punto_de_la_figura:
	ld hl,00100h		;82f9
	ld c,(ix+000h)		;82fc
	ld a,(0823fh)		;82ff   ; pinta_figura_v6
	ld b,a			;8302
	dec b			;8303
	jr z,punto_de_la_figura_830A		;8304   ; HL = &arranque; BC = (pinta_figura_v6-1:(ix+000h)); if (pinta_figura_v6 == 1) a 0x830A
punto_de_la_figura_8306:
	sra c		;8306
	djnz punto_de_la_figura_8306		;8308   ; BC = (hi(BC):sra((char)BC)); si --B, a a 0x8306
punto_de_la_figura_830A:
	bit 7,c		;830a   ; bit 7,c
	jr z,punto_de_la_figura_8312		;830c   ; if (z?) a 0x8312
	ld b,0ffh		;830e
	jr punto_de_la_figura_8314		;8310   ; BC = (255:(char)BC); a 0x8314
punto_de_la_figura_8312:
	ld b,000h		;8312   ; BC = (char)BC
punto_de_la_figura_8314:
	add hl,bc			;8314
	ex de,hl			;8315
	inc ix		;8316
	ld hl,08221h		;8318   ; pinta_figura_v2
	ld a,(0823fh)		;831b   ; pinta_figura_v6
	dec a			;831e
	ld c,a			;831f
	ld b,000h		;8320
	add hl,bc			;8322
	ld a,(0823fh)		;8323   ; pinta_figura_v6
	ld b,a			;8326
	ld a,(ix+000h)		;8327
	dec b			;832a
	jr z,punto_de_la_figura_8331		;832b   ; HL = pinta_figura_v2+(pinta_figura_v6-1); DE = HL+BC; BC = (pinta_figura_v6-1:pinta_figura_v6-1); A = (ix+000h); if (pinta_figura_v6 == 1) a 0x8331
punto_de_la_figura_832D:
	sra a		;832d
	djnz punto_de_la_figura_832D		;832f   ; A = sra(A); si --B, a a 0x832D
punto_de_la_figura_8331:
	add a,(hl)			;8331
	ld l,a			;8332
	ld h,000h		;8333
	ex de,hl			;8335
	ld a,(08240h)		;8336   ; pinta_figura_v7
	ld c,a			;8339
	ld b,000h		;833a
	inc ix		;833c
	ret			;833e   ; vuelve con DE
pinta_columna:
	ld hl,00000h		;833f
	ld (08253h),hl		;8342   ; pinta_figura_v14 = 0
	ld hl,(0823dh)		;8345   ; pinta_figura_v5
	ld (0824fh),hl		;8348   ; pinta_figura_v12 = pinta_figura_v5
	ld b,030h		;834b   ; BC = (48:C)
pinta_columna_834D:
	push bc			;834d
	ld b,c			;834e   ; s0 = BC
pinta_columna_834F:
	ld hl,0824fh		;834f   ; Primer parametro de orden_vdp: pinta_figura_v12
	call orden_vdp		;8352   ; orden_vdp(pinta_figura_v12)
	ld hl,(08253h)		;8355   ; pinta_figura_v14
	inc hl			;8358
	ld (08253h),hl		;8359   ; pinta_figura_v14++
	djnz pinta_columna_834F		;835c   ; si --B, a a 0x834F
	ld hl,(0824fh)		;835e   ; pinta_figura_v12
	inc hl			;8361
	ld (0824fh),hl		;8362   ; pinta_figura_v12++
	pop bc			;8365
	djnz pinta_columna_834D		;8366   ; BC = s0; si --B, a a 0x834D
	ret			;8368
repite_orden:
	push hl			;8369
	push de			;836a
	ld b,c			;836b   ; s0 = HL; s1 = DE
repite_orden_836C:
	ld hl,08241h		;836c   ; Primer parametro de orden_vdp: pinta_figura_v8
	call orden_vdp		;836f   ; orden_vdp(pinta_figura_v8)
	ld hl,(08247h)		;8372   ; pinta_figura_v10
	inc hl			;8375
	ld (08247h),hl		;8376   ; pinta_figura_v10++
	djnz repite_orden_836C		;8379   ; si --B, a a 0x836C
	pop de			;837b
	pop hl			;837c
	ret			;837d
mide_la_figura:
	push bc			;837e
	push de			;837f
	push hl			;8380
	push af			;8381
	add a,a			;8382
	add a,a			;8383
	ld hl,08229h		;8384   ; pinta_figura_v4
	ld e,a			;8387
	ld d,000h		;8388
	add hl,de			;838a
	ld de,08245h		;838b   ; pinta_figura_v9
	ld bc,00004h		;838e
	ldir		;8391   ; copia(pinta_figura_v9 <- pinta_figura_v4+(A<<1<<1), 4)
	pop af			;8393
	ld c,a			;8394
	add a,a			;8395
	add a,c			;8396
	ld l,a			;8397
	ld h,000h		;8398
	add hl,hl			;839a
	add hl,hl			;839b
	add hl,hl			;839c
	add hl,hl			;839d
	ld (08249h),hl		;839e   ; pinta_figura_v11 = ((A<<1)+A)*16
	pop hl			;83a1
	pop de			;83a2
	pop bc			;83a3
	ret			;83a4
sube_mensajes:
	push af			;83a5
	push hl			;83a6
	push de			;83a7
	push bc			;83a8
	ld hl,083cah		;83a9   ; Primer parametro de orden_vdp: pon_numero_v1
	call orden_vdp		;83ac   ; orden_vdp(pon_numero_v1)
	ld hl,00000h		;83af
	push hl			;83b2
	ld hl,000c7h		;83b3
	push hl			;83b6
	ld bc,0014fh		;83b7   ; A x: 335
	ld de,000c0h		;83ba   ; De y: 192
	ld hl,00000h		;83bd   ; De x: 0
	call rellena		;83c0   ; rellena(0, 192, 335)
	pop hl			;83c3
	pop hl			;83c4
	pop bc			;83c5
	pop de			;83c6
	pop hl			;83c7
	pop af			;83c8
	ret			;83c9

; ----------------------------------------------------------------------
; DATOS pon_numero_v1: Datos de pon_numero
;   0x83ca..0x83d8  (14 bytes)
DATA_pon_numero_v1:
	defb 000h,000h,0b0h,000h,000h,000h,0a8h,000h,050h,001h,018h,000h,000h,0d0h	; 83ca  ........P.....

; ======================================================================
; CODIGO 0x83d8..0x843a  (98 bytes)
; ======================================================================


pon_numero:		; HL con E cifras; C es lo que se pone en vez de los ceros de delante, y el color va en la pila
	ld ix,08443h		;83d8   ; ""
	push hl			;83dc
	ld hl,00004h		;83dd
	add hl,sp			;83e0
	ld a,(hl)			;83e1
	ld (08442h),a		;83e2   ; pon_texto_vuelto_v2 = s2
	pop hl			;83e5
	push af			;83e6
	push ix		;83e7
	push iy		;83e9
	ld a,e			;83eb
	dec a			;83ec
	ld b,a			;83ed
	jr z,pon_numero_841E		;83ee   ; s0 = s2; s1 = ix; s2 = iy; BC = (E-1:C); A = E-1; if (E == 1) a 0x841E
	dec a			;83f0
	add a,a			;83f1
	ld iy,0843ah		;83f2   ; pon_texto_vuelto_v1
	ld e,a			;83f6
	ld d,000h		;83f7
	add iy,de		;83f9   ; add iy,de
pon_numero_83FB:
	ld d,(iy+001h)		;83fb
	ld e,(iy+000h)		;83fe
	xor a			;8401   ; DE = ((iy+001h):(iy+000h)); A = 0
pon_numero_8402:
	sbc hl,de		;8402
	jr c,pon_numero_8409		;8404   ; HL = HL-DE; if (HL < DEu) a 0x8409
	inc a			;8406
	jr pon_numero_8402		;8407   ; A = A+1; a 0x8402
pon_numero_8409:
	add hl,de			;8409
	or a			;840a
	jr nz,pon_numero_8410		;840b   ; HL = HL+DE; if (A) a 0x8410
	ld a,c			;840d
	jr pon_numero_8413		;840e   ; A = (char)BC; a 0x8413
pon_numero_8410:
	ld c,030h		;8410
	add a,c			;8412   ; BC = (hi(BC):48); A = A+48
pon_numero_8413:
	ld (ix+000h),a		;8413   ; (ix+000h) = A
	inc ix		;8416
	dec iy		;8418
	dec iy		;841a
	djnz pon_numero_83FB		;841c   ; si --B, a a 0x83FB
pon_numero_841E:
	ld a,l			;841e
	add a,030h		;841f
	ld (ix+000h),a		;8421   ; (ix+000h) = (char)HL+48
	ld (ix+001h),000h		;8424   ; (ix+001h) = 0
	inc ix		;8428
	ld a,(08442h)		;842a   ; pon_texto_vuelto_v2
	ld e,a			;842d   ; Color: pon_texto_vuelto_v2
	ld hl,08443h		;842e   ; Texto: ""
	call pon_texto		;8431   ; r1 = pon_texto("", pon_texto_vuelto_v2)
	pop iy		;8434
	pop ix		;8436
	pop af			;8438
	ret			;8439

; ----------------------------------------------------------------------
; DATOS pon_texto_vuelto_v1: Datos de pon_texto_vuelto
;   0x843a..0x8442  (8 bytes)
DATA_pon_texto_vuelto_v1:
	defb 00ah,000h,064h,000h,0e8h,003h,010h,027h	; 843a  ..d....'

; ----------------------------------------------------------------------
; DATOS pon_texto_vuelto_v2: Variable de pon_texto_vuelto
;   0x8442..0x8443  (1 bytes)
DATA_pon_texto_vuelto_v2:
	defb 000h	; 8442

; ----------------------------------------------------------------------
; DATOS vacio_8443: Un texto vacio: solo pasa de linea
;   0x8443..0x8444  (1 bytes)
DATA_vacio_8443:
	defb 000h	; 8443

; ----------------------------------------------------------------------
; DATOS pon_texto_vuelto_v3: Datos de pon_texto_vuelto
;   0x8444..0x8449  (5 bytes)
DATA_pon_texto_vuelto_v3:
	defb 000h,000h,000h,000h,000h	; 8444

; ======================================================================
; CODIGO 0x8449..0x8569  (288 bytes)
; ======================================================================


pon_texto_vuelto:		; El texto HL con hiragana y katakana cambiados
	push af			;8449
	push bc			;844a
	push ix		;844b
	push iy		;844d
	call elige_color		;844f   ; r1 = elige_color(HL, E); s0 = A; s1 = BC; s2 = ix; s3 = iy; HL = r1
pon_texto_vuelto_8452:
	ld a,(hl)			;8452
	or a			;8453
	jr z,pon_texto_vuelto_847D		;8454   ; A = *HL; if (!*HL) a 0x847D
	cp 086h		;8456
	jr c,pon_texto_vuelto_8470		;8458   ; if (A < 134) a 0x8470
	cp 0deh		;845a
	jr nc,pon_texto_vuelto_8470		;845c   ; if (A >= 222) a 0x8470
	cp 090h		;845e
	jr z,pon_texto_vuelto_8470		;8460   ; if (A == 144) a 0x8470
	cp 0b0h		;8462
	jr z,pon_texto_vuelto_8470		;8464   ; if (A == 176) a 0x8470
	cp 0a0h		;8466
	jr c,pon_texto_vuelto_846E		;8468   ; if (A < 160) a 0x846E
	cp 0a6h		;846a
	jr c,pon_texto_vuelto_8470		;846c   ; if (A < 166) a 0x8470
pon_texto_vuelto_846E:
	xor 020h		;846e   ; A = A^32
pon_texto_vuelto_8470:
	push hl			;8470
	call dibuja_letra		;8471   ; dibuja_letra(A)
	ld hl,08569h		;8474   ; adorno_izquierdo_v1
	inc (hl)			;8477   ; adorno_izquierdo_v1 = adorno_izquierdo_v1+1
	pop hl			;8478
	inc hl			;8479
	jp pon_texto_vuelto_8452		;847a   ; HL = HL+1; a 0x8452
pon_texto_vuelto_847D:
	pop iy		;847d
	pop ix		;847f
	pop bc			;8481
	pop af			;8482
	ret			;8483
pon_texto:		; El texto HL, del color DE, donde este el cursor
	push af			;8484
	push bc			;8485
	push ix		;8486
	push iy		;8488
	call elige_color		;848a   ; r1 = elige_color(HL, E); s0 = A; s1 = BC; s2 = ix; s3 = iy; HL = r1
pon_texto_848D:
	ld a,(hl)			;848d
	or a			;848e
	jp z,pon_texto_849F		;848f   ; A = *HL; if (!*HL) a 0x849F
	push hl			;8492
	call dibuja_letra		;8493   ; dibuja_letra(A)
	ld hl,08569h		;8496   ; adorno_izquierdo_v1
	inc (hl)			;8499   ; adorno_izquierdo_v1 = adorno_izquierdo_v1+1
	pop hl			;849a
	inc hl			;849b
	jp pon_texto_848D		;849c   ; HL = HL+1; a 0x848D
pon_texto_849F:
	pop iy		;849f
	pop ix		;84a1
	pop bc			;84a3
	pop af			;84a4
	ret			;84a5   ; vuelve con HL
pon_letra:
	push hl			;84a6
	push bc			;84a7
	push ix		;84a8
	push iy		;84aa
	push af			;84ac
	call elige_color		;84ad   ; elige_color(HL, E)
	pop af			;84b0   ; Primer parametro de dibuja_letra: A
	call dibuja_letra		;84b1   ; dibuja_letra(A)
	ld hl,08569h		;84b4   ; adorno_izquierdo_v1
	inc (hl)			;84b7   ; adorno_izquierdo_v1 = adorno_izquierdo_v1+1
	pop iy		;84b8
	pop ix		;84ba
	pop bc			;84bc
	pop hl			;84bd
	ret			;84be
pon_letra_quieta:
	push hl			;84bf
	push bc			;84c0
	push ix		;84c1
	push iy		;84c3
	push af			;84c5
	call elige_color		;84c6   ; elige_color(HL, E)
	pop af			;84c9   ; Primer parametro de dibuja_letra: A
	call dibuja_letra		;84ca   ; r2 = dibuja_letra(A)
	pop iy		;84cd
	pop ix		;84cf
	pop bc			;84d1
	pop hl			;84d2
	ret			;84d3
dibuja_letra:		; Lee sus 16 bytes de la VRAM 0x1D400 y la pinta punto a punto
	cp 008h		;84d4
	jp z,atras		;84d6   ; if (A == 8) -> atras
	ld h,000h		;84d9
	ld l,a			;84db
	add hl,hl			;84dc
	add hl,hl			;84dd
	add hl,hl			;84de
	add hl,hl			;84df
	ld de,0d400h		;84e0
	add hl,de			;84e3
	di			;84e4   ; di
	ld a,h			;84e5
	and 0c0h		;84e6
	rlca			;84e8
	rlca			;84e9
	out (099h),a		;84ea   ; out(099h, rlca(rlca(hi(0xD400+A*16)&192)))
	ld a,08eh		;84ec
	out (099h),a		;84ee   ; out(099h, 142)
	ld a,l			;84f0
	out (099h),a		;84f1   ; out(099h, (char)(0xD400+A*16))
	ld a,h			;84f3
	and 03fh		;84f4
	out (099h),a		;84f6   ; out(099h, hi(0xD400+A*16)&63)
	ld hl,08579h		;84f8   ; adorno_izquierdo_v9
	ld b,010h		;84fb   ; HL = adorno_izquierdo_v9; BC = (16:(char)BC)
dibuja_letra_84FD:
	in a,(098h)		;84fd
	ld (hl),a			;84ff   ; *HL = in(098h)
	inc hl			;8500
	djnz dibuja_letra_84FD		;8501   ; HL = HL+1; si --B, a a 0x84FD
	ei			;8503   ; ei
	ld de,08579h		;8504   ; adorno_izquierdo_v9
	ld hl,0858dh		;8507   ; adorno_izquierdo_v10
	ld c,010h		;850a   ; HL = adorno_izquierdo_v10; DE = adorno_izquierdo_v9; C = 16
dibuja_letra_850C:
	ld a,(de)			;850c
	ld b,008h		;850d   ; BC = (8:(char)BC); A = *DE
dibuja_letra_850F:
	rlca			;850f
	jr nc,dibuja_letra_851A		;8510   ; A = rlca(A); if (nc?) a 0x851A
	push af			;8512
	ld a,(08578h)		;8513   ; adorno_izquierdo_v8
	ld (hl),a			;8516   ; *HL = adorno_izquierdo_v8
	pop af			;8517
	jr dibuja_letra_851C		;8518   ; a 0x851C
dibuja_letra_851A:
	ld (hl),000h		;851a   ; *HL = 0
dibuja_letra_851C:
	inc hl			;851c
	djnz dibuja_letra_850F		;851d   ; HL = HL+1; si --B, a a 0x850F
	inc de			;851f
	dec c			;8520
	jr nz,dibuja_letra_850C		;8521   ; DE = DE+1; C = (char)BC-1; if ((char)BC != 1) a 0x850C
	ld a,(0856ah)		;8523   ; adorno_izquierdo_v2
	ld h,000h		;8526
	ld l,a			;8528
	add hl,hl			;8529
	add hl,hl			;852a
	add hl,hl			;852b
	ld (0856eh),hl		;852c   ; adorno_izquierdo_v5 = adorno_izquierdo_v2*8
	ld a,(08569h)		;852f   ; adorno_izquierdo_v1
	ld h,000h		;8532
	ld l,a			;8534
	add hl,hl			;8535
	add hl,hl			;8536
	add hl,hl			;8537
	add hl,hl			;8538
	ld (0856ch),hl		;8539   ; adorno_izquierdo_v4 = adorno_izquierdo_v1*16
	ld a,(0856bh)		;853c   ; adorno_izquierdo_v3
	or 0b0h		;853f
	ld (08575h),a		;8541   ; adorno_izquierdo_v7 = adorno_izquierdo_v3|176
	ld a,000h		;8544
	ld (08574h),a		;8546   ; adorno_izquierdo_v6 = 0
	ld hl,0856ch		;8549   ; adorno_izquierdo_v4
	ld de,0858dh		;854c   ; adorno_izquierdo_v10
	call pon_rectangulo		;854f   ; r1 = pon_rectangulo()
	ret			;8552
elige_color:
	ld a,e			;8553
	ld (08578h),a		;8554   ; adorno_izquierdo_v8 = E
	ret			;8557   ; vuelve con HL
atras:
	ld hl,08569h		;8558   ; adorno_izquierdo_v1
	dec (hl)			;855b   ; adorno_izquierdo_v1 = adorno_izquierdo_v1-1
	dec (hl)			;855c   ; adorno_izquierdo_v1 = adorno_izquierdo_v1-1
	ret			;855d   ; vuelve con adorno_izquierdo_v1
situa:		; El cursor en la columna HL y el renglon DE
	push af			;855e
	ld a,l			;855f
	ld (08569h),a		;8560   ; adorno_izquierdo_v1 = (char)HL
	ld a,e			;8563
	ld (0856ah),a		;8564   ; adorno_izquierdo_v2 = E
	pop af			;8567
	ret			;8568   ; vuelve con HL

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v1: Variable de adorno_izquierdo
;   0x8569..0x856a  (1 bytes)
DATA_adorno_izquierdo_v1:
	defb 000h	; 8569

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v2: Variable de adorno_izquierdo
;   0x856a..0x856b  (1 bytes)
DATA_adorno_izquierdo_v2:
	defb 000h	; 856a

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v3: Variable de adorno_izquierdo
;   0x856b..0x856c  (1 bytes)
DATA_adorno_izquierdo_v3:
	defb 000h	; 856b

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v4: Variable de adorno_izquierdo
;   0x856c..0x856e  (2 bytes)
DATA_adorno_izquierdo_v4:
	defb 000h,000h	; 856c

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v5: Datos de adorno_izquierdo
;   0x856e..0x8574  (6 bytes)
DATA_adorno_izquierdo_v5:
	defb 000h,000h,010h,000h,008h,000h	; 856e

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v6: Variable de adorno_izquierdo
;   0x8574..0x8575  (1 bytes)
DATA_adorno_izquierdo_v6:
	defb 000h	; 8574

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v7: Variable de adorno_izquierdo
;   0x8575..0x8578  (3 bytes)
DATA_adorno_izquierdo_v7:
	defb 000h,000h,000h	; 8575

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v8: Variable de adorno_izquierdo
;   0x8578..0x8579  (1 bytes)
DATA_adorno_izquierdo_v8:
	defb 000h	; 8578

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v9: Datos de adorno_izquierdo
;   0x8579..0x858d  (20 bytes)
DATA_adorno_izquierdo_v9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8579  ................
	defb 010h,000h,008h,000h	; 8589

; ----------------------------------------------------------------------
; DATOS adorno_izquierdo_v10: Datos de adorno_izquierdo
;   0x858d..0x860d  (128 bytes)
DATA_adorno_izquierdo_v10:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 858d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 859d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85ed  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85fd  ................

; ======================================================================
; CODIGO 0x860d..0x8641  (52 bytes)
; ======================================================================


adorno_izquierdo:
	push af			;860d
	push bc			;860e
	push hl			;860f
	ld a,00eh		;8610
	jr pon_adorno		;8612   ; s0 = A; s1 = BC; s2 = HL; -> pon_adorno
adorno_derecho:
	push af			;8614
	push bc			;8615
	push hl			;8616
	ld a,010h		;8617
pon_adorno:
	call situa		;8619   ; situa(HL, E)
	ld hl,08641h		;861c   ; Texto: linea_v1
	ld (hl),a			;861f   ; linea_v1 = (char)r1
	ld b,h			;8620
	ld c,l			;8621
	ld e,007h		;8622   ; Color: 7
	call pon_texto		;8624   ; pon_texto(linea_v1, 7)
	ld hl,08569h		;8627   ; adorno_izquierdo_v1
	dec (hl)			;862a   ; adorno_izquierdo_v1 = adorno_izquierdo_v1-1
	ld hl,0856bh		;862b   ; adorno_izquierdo_v3
	ld (hl),002h		;862e   ; adorno_izquierdo_v3 = 2
	ld h,b			;8630
	ld l,c			;8631
	inc (hl)			;8632   ; *BC? = *BC?+1
	ld e,001h		;8633   ; Color: 1
	call pon_texto		;8635   ; pon_texto(BC?, 1)
	ld hl,0856bh		;8638   ; adorno_izquierdo_v3
	ld (hl),000h		;863b   ; adorno_izquierdo_v3 = 0
	pop hl			;863d
	pop bc			;863e
	pop af			;863f
	ret			;8640

; ----------------------------------------------------------------------
; DATOS linea_v1: Variable de linea
;   0x8641..0x8643  (2 bytes)
DATA_linea_v1:
	defb 000h,000h	; 8641

; ======================================================================
; CODIGO 0x8643..0x8866  (547 bytes)
; ======================================================================


linea:		; De (HL, DE) a (BC, pila), del color de la pila
	ld (08866h),hl		;8643   ; paleta_de_mazmorra_v1 = HL
	ld (08868h),de		;8646   ; paleta_de_mazmorra_v2 = DE
	ld (0886ah),bc		;864a   ; paleta_de_mazmorra_v3 = BC
	ld (0886eh),bc		;864e   ; paleta_de_mazmorra_v5 = BC
	ld hl,00002h		;8652
	add hl,sp			;8655
	ld e,(hl)			;8656
	inc hl			;8657
	ld d,(hl)			;8658
	ld (0886ch),de		;8659   ; paleta_de_mazmorra_v4 = s2
	ld (08870h),de		;865d   ; paleta_de_mazmorra_v6 = s2
	inc hl			;8661
	push af			;8662
	ld a,(hl)			;8663
	ld (08872h),a		;8664   ; paleta_de_mazmorra_v7 = s4
linea_calcula:
	xor a			;8667
	ld hl,(08866h)		;8668   ; paleta_de_mazmorra_v1
	ex de,hl			;866b
	ld hl,(0886ah)		;866c   ; paleta_de_mazmorra_v3
	push hl			;866f
	or a			;8670
	sbc hl,de		;8671
	pop hl			;8673
	ld b,000h		;8674
	jr nc,linea_867B		;8676   ; s0 = A; HL = paleta_de_mazmorra_v3; DE = paleta_de_mazmorra_v1; BC = (char)BC; A = 0; if (HL >= DEu) a 0x867B
	ld b,004h		;8678
	ex de,hl			;867a   ; HL = DE; DE = HL; BC = (4:(char)BC)
linea_867B:
	or a			;867b
	sbc hl,de		;867c
	ex de,hl			;867e
	push de			;867f
	ld hl,(08868h)		;8680   ; paleta_de_mazmorra_v2
	ex de,hl			;8683
	ld hl,(0886ch)		;8684   ; paleta_de_mazmorra_v4
	push hl			;8687
	or a			;8688
	sbc hl,de		;8689
	pop hl			;868b
	ld c,000h		;868c
	jr nc,linea_8693		;868e   ; s1 = HL-DE; HL = paleta_de_mazmorra_v4; DE = paleta_de_mazmorra_v2; BC = (hi(BC):0); if (HL >= DEu) a 0x8693
	ld c,008h		;8690
	ex de,hl			;8692   ; HL = DE; DE = HL; BC = (hi(BC):8)
linea_8693:
	or a			;8693
	sbc hl,de		;8694
	pop de			;8696
	push hl			;8697
	or a			;8698
	sbc hl,de		;8699
	pop hl			;869b
	push af			;869c
	jr nc,linea_86A0		;869d   ; s1 = A; HL = HL-DE; DE = s1; if (HL >= DEu) a 0x86A0
	ex de,hl			;869f   ; HL = DE; DE = HL
linea_86A0:
	ld (08877h),hl		;86a0   ; paleta_de_mazmorra_v10 = HL
	ld (08879h),de		;86a3   ; paleta_de_mazmorra_v11 = DE
	pop af			;86a7
	ccf			;86a8
	rla			;86a9
	or b			;86aa
	or c			;86ab
	push af			;86ac
	di			;86ad   ; di
	call espera_vdp		;86ae   ; espera_vdp()
	ld c,099h		;86b1
	ld a,024h		;86b3
	out (c),a		;86b5   ; out(153, 36)
	ld a,091h		;86b7
	out (c),a		;86b9   ; out(153, 145)
	ld c,09bh		;86bb
	ld hl,(08866h)		;86bd   ; paleta_de_mazmorra_v1
	out (c),l		;86c0   ; out(155, paleta_de_mazmorra_v1)
	out (c),h		;86c2   ; out(155, hi(paleta_de_mazmorra_v1))
	ld hl,(08868h)		;86c4   ; paleta_de_mazmorra_v2
	out (c),l		;86c7   ; out(155, paleta_de_mazmorra_v2)
	out (c),h		;86c9   ; out(155, hi(paleta_de_mazmorra_v2))
	ld hl,(08879h)		;86cb   ; paleta_de_mazmorra_v11
	ex de,hl			;86ce
	ld hl,(08877h)		;86cf   ; paleta_de_mazmorra_v10
	out (c),l		;86d2   ; out(155, paleta_de_mazmorra_v10)
	out (c),h		;86d4   ; out(155, hi(paleta_de_mazmorra_v10))
	out (c),e		;86d6   ; out(155, paleta_de_mazmorra_v11)
	out (c),d		;86d8   ; out(155, hi(paleta_de_mazmorra_v11))
	ld a,(08872h)		;86da   ; paleta_de_mazmorra_v7
	out (c),a		;86dd   ; out(155, paleta_de_mazmorra_v7)
	pop af			;86df
	out (c),a		;86e0   ; out(155, (rla(hi(s1))|hi(BC))|(char)BC)
	ld a,(0856bh)		;86e2   ; adorno_izquierdo_v3
	or 070h		;86e5
	out (c),a		;86e7   ; out(155, adorno_izquierdo_v3|112)
	ld a,08fh		;86e9
	out (c),a		;86eb   ; out(155, 143)
	ei			;86ed   ; ei
	pop af			;86ee
	ret			;86ef
linea_desde_la_ultima:
	push af			;86f0
	ld a,c			;86f1
	ld (08872h),a		;86f2   ; paleta_de_mazmorra_v7 = C
	push hl			;86f5
	ld hl,(0886eh)		;86f6   ; paleta_de_mazmorra_v5
	ld (08866h),hl		;86f9   ; paleta_de_mazmorra_v1 = paleta_de_mazmorra_v5
	ld hl,(08870h)		;86fc   ; paleta_de_mazmorra_v6
	ld (08868h),hl		;86ff   ; paleta_de_mazmorra_v2 = paleta_de_mazmorra_v6
	pop hl			;8702
	ld (0886eh),hl		;8703   ; paleta_de_mazmorra_v5 = HL
	ld (0886ah),hl		;8706   ; paleta_de_mazmorra_v3 = HL
	ld (08870h),de		;8709   ; paleta_de_mazmorra_v6 = DE
	ld (0886ch),de		;870d   ; paleta_de_mazmorra_v4 = DE
	jp linea_calcula		;8711   ; s0 = A; -> linea_calcula
rellena:		; El rectangulo de (HL, DE) a (BC, pila), del color de la pila
	ld (08866h),hl		;8714   ; paleta_de_mazmorra_v1 = HL
	ld (08868h),de		;8717   ; paleta_de_mazmorra_v2 = DE
	ld (0886ah),bc		;871b   ; paleta_de_mazmorra_v3 = BC
	ld hl,00002h		;871f
	add hl,sp			;8722
	ld e,(hl)			;8723
	inc hl			;8724
	ld d,(hl)			;8725
	ld (0886ch),de		;8726   ; paleta_de_mazmorra_v4 = s2
	inc hl			;872a
	push af			;872b
	ld a,(hl)			;872c
	ld (08872h),a		;872d   ; paleta_de_mazmorra_v7 = s4
	ld hl,(08866h)		;8730   ; paleta_de_mazmorra_v1
	ex de,hl			;8733
	ld hl,(0886ah)		;8734   ; paleta_de_mazmorra_v3
	push hl			;8737
	or a			;8738
	sbc hl,de		;8739
	pop hl			;873b
	jr nc,rellena_873F		;873c   ; s0 = A; HL = paleta_de_mazmorra_v3; DE = paleta_de_mazmorra_v1; A = s4; if (HL >= DEu) a 0x873F
	ex de,hl			;873e   ; HL = DE; DE = HL
rellena_873F:
	ld (08866h),de		;873f   ; paleta_de_mazmorra_v1 = DE
	ld (0886ah),hl		;8743   ; paleta_de_mazmorra_v3 = HL
	or a			;8746
	sbc hl,de		;8747
	inc hl			;8749
	ld (08873h),hl		;874a   ; paleta_de_mazmorra_v8 = HL-DE+1
	ex de,hl			;874d
	push de			;874e
	ld hl,(08868h)		;874f   ; paleta_de_mazmorra_v2
	ex de,hl			;8752
	ld hl,(0886ch)		;8753   ; paleta_de_mazmorra_v4
	push hl			;8756
	or a			;8757
	sbc hl,de		;8758
	pop hl			;875a
	jr nc,rellena_875E		;875b   ; s1 = HL-DE+1; HL = paleta_de_mazmorra_v4; DE = paleta_de_mazmorra_v2; if (HL >= DEu) a 0x875E
	ex de,hl			;875d   ; HL = DE; DE = HL
rellena_875E:
	ld (08868h),de		;875e   ; paleta_de_mazmorra_v2 = DE
	ld (0886ch),hl		;8762   ; paleta_de_mazmorra_v4 = HL
	or a			;8765
	sbc hl,de		;8766
	inc hl			;8768
	ld (08875h),hl		;8769   ; paleta_de_mazmorra_v9 = HL-DE+1
	pop de			;876c
	di			;876d   ; di
	call espera_vdp		;876e   ; espera_vdp()
	ld c,099h		;8771
	ld a,024h		;8773
	out (c),a		;8775   ; out(153, 36)
	ld a,091h		;8777
	out (c),a		;8779   ; out(153, 145)
	ld c,09bh		;877b
	ld hl,(08866h)		;877d   ; paleta_de_mazmorra_v1
	out (c),l		;8780   ; out(155, paleta_de_mazmorra_v1)
	out (c),h		;8782   ; out(155, hi(paleta_de_mazmorra_v1))
	ld hl,(08868h)		;8784   ; paleta_de_mazmorra_v2
	out (c),l		;8787   ; out(155, paleta_de_mazmorra_v2)
	out (c),h		;8789   ; out(155, hi(paleta_de_mazmorra_v2))
	ld hl,(08875h)		;878b   ; paleta_de_mazmorra_v9
	ex de,hl			;878e
	ld hl,(08873h)		;878f   ; paleta_de_mazmorra_v8
	out (c),l		;8792   ; out(155, paleta_de_mazmorra_v8)
	out (c),h		;8794   ; out(155, hi(paleta_de_mazmorra_v8))
	out (c),e		;8796   ; out(155, paleta_de_mazmorra_v9)
	out (c),d		;8798   ; out(155, hi(paleta_de_mazmorra_v9))
	ld a,(08872h)		;879a   ; paleta_de_mazmorra_v7
	out (c),a		;879d   ; out(155, paleta_de_mazmorra_v7)
	xor a			;879f
	out (c),a		;87a0   ; out(155, 0)
	ld a,(0856bh)		;87a2   ; adorno_izquierdo_v3
	or 080h		;87a5
	out (c),a		;87a7   ; out(155, adorno_izquierdo_v3|128)
	pop af			;87a9
	ei			;87aa   ; ei
	ret			;87ab
punto:
	push af			;87ac
	ld (0886eh),hl		;87ad   ; paleta_de_mazmorra_v5 = HL
	ld (08870h),de		;87b0   ; paleta_de_mazmorra_v6 = DE
	ld a,c			;87b4
	ld (08872h),a		;87b5   ; paleta_de_mazmorra_v7 = C
	di			;87b8   ; di
	call espera_vdp		;87b9   ; espera_vdp()
	ld c,099h		;87bc
	ld a,024h		;87be
	out (c),a		;87c0   ; out(153, 36)
	ld a,091h		;87c2
	out (c),a		;87c4   ; out(153, 145)
	ld c,09bh		;87c6
	ld hl,(0886eh)		;87c8   ; paleta_de_mazmorra_v5
	out (c),l		;87cb   ; out(155, paleta_de_mazmorra_v5)
	out (c),h		;87cd   ; out(155, hi(paleta_de_mazmorra_v5))
	ld hl,(08870h)		;87cf   ; paleta_de_mazmorra_v6
	out (c),l		;87d2   ; out(155, paleta_de_mazmorra_v6)
	out (c),h		;87d4   ; out(155, hi(paleta_de_mazmorra_v6))
	ld c,099h		;87d6
	ld a,02ch		;87d8
	out (c),a		;87da   ; out(153, 44)
	ld a,091h		;87dc
	out (c),a		;87de   ; out(153, 145)
	ld c,09bh		;87e0
	ld a,(08872h)		;87e2   ; paleta_de_mazmorra_v7
	out (c),a		;87e5   ; out(155, paleta_de_mazmorra_v7)
	xor a			;87e7
	out (c),a		;87e8   ; out(155, 0)
	ld a,(0856bh)		;87ea   ; adorno_izquierdo_v3
	or 050h		;87ed
	out (c),a		;87ef   ; out(155, adorno_izquierdo_v3|80)
	ei			;87f1   ; ei
	pop af			;87f2
	ret			;87f3
punto_encima:
	push af			;87f4
	ld a,(0856bh)		;87f5   ; adorno_izquierdo_v3
	push af			;87f8
	ld a,003h		;87f9
	ld (0856bh),a		;87fb   ; adorno_izquierdo_v3 = 3
	call punto		;87fe   ; punto(HL, DE, C)
	pop af			;8801
	ld (0856bh),a		;8802   ; adorno_izquierdo_v3 = adorno_izquierdo_v3
	pop af			;8805
	ret			;8806
lee_punto:
	push af			;8807
	push bc			;8808
	di			;8809   ; di
	call espera_vdp		;880a   ; espera_vdp()
	ld c,099h		;880d
	ld a,020h		;880f
	out (c),a		;8811   ; out(153, 32)
	ld a,091h		;8813
	out (c),a		;8815   ; out(153, 145)
	ld c,09bh		;8817
	out (c),l		;8819   ; out(155, (char)r1)
	out (c),h		;881b   ; out(155, hi(r1))
	out (c),e		;881d   ; out(155, (char)DE?)
	out (c),d		;881f   ; out(155, hi(DE?))
	ld c,099h		;8821
	xor a			;8823
	out (c),a		;8824   ; out(153, 0)
	ld a,0adh		;8826
	out (c),a		;8828   ; out(153, 173)
	ld a,040h		;882a
	out (c),a		;882c   ; out(153, 64)
	ld a,0aeh		;882e
	out (c),a		;8830   ; out(153, 174)
	call espera_vdp		;8832   ; espera_vdp()
	ld a,007h		;8835   ; Primer parametro de vdp_estado_bis: 7
	call vdp_estado_bis		;8837   ; vdp_estado_bis(7)
	ld h,000h		;883a
	ld l,a			;883c
	xor a			;883d   ; Primer parametro de vdp_estado_bis: 0
	call vdp_estado_bis		;883e   ; vdp_estado_bis(0)
	ei			;8841   ; ei
	pop bc			;8842
	pop af			;8843
	ret			;8844
espera_vdp:
	ld a,002h		;8845
	out (099h),a		;8847   ; out(099h, 2)
	ld a,08fh		;8849
	out (099h),a		;884b   ; out(099h, 143)
	in a,(099h)		;884d
	and 001h		;884f
	jr nz,espera_vdp		;8851   ; if ((in(099h)&1)) a 0x8845
	xor a			;8853
	out (099h),a		;8854   ; out(099h, 0)
	ld a,08fh		;8856
	out (099h),a		;8858   ; out(099h, 143)
	in a,(099h)		;885a
	ret			;885c   ; vuelve con HL
vdp_estado_bis:
	out (099h),a		;885d   ; out(099h, A)
	ld a,08fh		;885f
	out (099h),a		;8861   ; out(099h, 143)
	in a,(099h)		;8863
	ret			;8865   ; vuelve con in(099h)

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v1: Variable de paleta_de_mazmorra
;   0x8866..0x8868  (2 bytes)
DATA_paleta_de_mazmorra_v1:
	defb 000h,000h	; 8866

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v2: Variable de paleta_de_mazmorra
;   0x8868..0x886a  (2 bytes)
DATA_paleta_de_mazmorra_v2:
	defb 000h,000h	; 8868

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v3: Variable de paleta_de_mazmorra
;   0x886a..0x886c  (2 bytes)
DATA_paleta_de_mazmorra_v3:
	defb 000h,000h	; 886a

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v4: Variable de paleta_de_mazmorra
;   0x886c..0x886e  (2 bytes)
DATA_paleta_de_mazmorra_v4:
	defb 000h,000h	; 886c

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v5: Variable de paleta_de_mazmorra
;   0x886e..0x8870  (2 bytes)
DATA_paleta_de_mazmorra_v5:
	defb 000h,000h	; 886e

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v6: Variable de paleta_de_mazmorra
;   0x8870..0x8872  (2 bytes)
DATA_paleta_de_mazmorra_v6:
	defb 000h,000h	; 8870

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v7: Variable de paleta_de_mazmorra
;   0x8872..0x8873  (1 bytes)
DATA_paleta_de_mazmorra_v7:
	defb 000h	; 8872

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v8: Variable de paleta_de_mazmorra
;   0x8873..0x8875  (2 bytes)
DATA_paleta_de_mazmorra_v8:
	defb 002h,000h	; 8873

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v9: Variable de paleta_de_mazmorra
;   0x8875..0x8877  (2 bytes)
DATA_paleta_de_mazmorra_v9:
	defb 002h,000h	; 8875

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v10: Variable de paleta_de_mazmorra
;   0x8877..0x8879  (2 bytes)
DATA_paleta_de_mazmorra_v10:
	defb 002h,000h	; 8877

; ----------------------------------------------------------------------
; DATOS paleta_de_mazmorra_v11: Variable de paleta_de_mazmorra
;   0x8879..0x887b  (2 bytes)
DATA_paleta_de_mazmorra_v11:
	defb 002h,000h	; 8879

; ======================================================================
; CODIGO 0x887b..0x88a9  (46 bytes)
; ======================================================================


paleta_de_mazmorra:
	push af			;887b
	push bc			;887c
	push de			;887d
	push hl			;887e
	ld hl,088a9h		;887f   ; Primer parametro de pon_paleta: orden_vdp_v1
	call pon_paleta		;8882   ; pon_paleta(orden_vdp_v1)
	pop hl			;8885
	pop de			;8886
	pop bc			;8887
	pop af			;8888
	ret			;8889
paleta_normal:
	push af			;888a
	push bc			;888b
	push de			;888c
	push hl			;888d
	ld hl,088c9h		;888e   ; Primer parametro de pon_paleta: orden_vdp_v2
	call pon_paleta		;8891   ; pon_paleta(orden_vdp_v2)
	pop hl			;8894
	pop de			;8895
	pop bc			;8896
	pop af			;8897
	ret			;8898
pon_paleta:
	di			;8899   ; di
	xor a			;889a
	out (099h),a		;889b   ; out(099h, 0)
	ld a,090h		;889d
	out (099h),a		;889f   ; out(099h, 144)
	ld b,020h		;88a1
	ld c,09ah		;88a3
	otir		;88a5   ; otir
	ei			;88a7   ; ei
	ret			;88a8

; ----------------------------------------------------------------------
; DATOS orden_vdp_v1: Datos de orden_vdp
;   0x88a9..0x88c9  (32 bytes)
DATA_orden_vdp_v1:
	defb 000h,000h,027h,002h,071h,001h,065h,002h,000h,005h,027h,006h,061h,006h,077h,007h	; 88a9  ..'.q.e...'.a.w.
	defb 033h,007h,031h,004h,031h,001h,073h,003h,064h,006h,000h,002h,044h,004h,000h,000h	; 88b9  3.1.1.s.d...D...

; ----------------------------------------------------------------------
; DATOS orden_vdp_v2: Datos de orden_vdp
;   0x88c9..0x88e9  (32 bytes)
DATA_orden_vdp_v2:
	defb 000h,000h,007h,000h,070h,000h,077h,000h,000h,007h,007h,007h,070h,007h,077h,007h	; 88c9  ....p.w.....p.w.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88d9  ................

; ======================================================================
; CODIGO 0x88e9..0x8a54  (363 bytes)
; ======================================================================


orden_vdp:		; Los 15 registros de una orden de copiar, desde HL
	push af			;88e9
	push bc			;88ea
	call vdp_libre		;88eb   ; vdp_libre()
	di			;88ee   ; di
	ld a,020h		;88ef
	out (099h),a		;88f1   ; out(099h, 32)
	ld a,091h		;88f3
	out (099h),a		;88f5   ; out(099h, 145)
	ld b,00ch		;88f7
	ld c,09bh		;88f9
	otir		;88fb   ; otir
	ld a,02dh		;88fd
	out (099h),a		;88ff   ; out(099h, 45)
	ld a,091h		;8901
	out (099h),a		;8903   ; out(099h, 145)
	ld b,002h		;8905
	ld c,09bh		;8907
	otir		;8909   ; otir
	ei			;890b   ; ei
	pop bc			;890c
	pop af			;890d
	ret			;890e
lee_rectangulo:
	push af			;890f
	push bc			;8910
	call vdp_libre		;8911   ; vdp_libre()
	di			;8914   ; di
	ld a,020h		;8915
	out (099h),a		;8917   ; out(099h, 32)
	ld a,091h		;8919
	out (099h),a		;891b   ; out(099h, 145)
	ld b,004h		;891d
	ld c,09bh		;891f
	otir		;8921   ; otir
	ld a,028h		;8923
	out (099h),a		;8925   ; out(099h, 40)
	ld a,091h		;8927
	out (099h),a		;8929   ; out(099h, 145)
	ld b,004h		;892b
	otir		;892d   ; otir
	ld a,007h		;892f   ; Primer parametro de vdp_estado: 7
	call vdp_estado		;8931   ; vdp_estado(7)
	ld a,02dh		;8934
	out (099h),a		;8936   ; out(099h, 45)
	ld a,091h		;8938
	out (099h),a		;893a   ; out(099h, 145)
	ld b,002h		;893c
	otir		;893e   ; otir
	ei			;8940   ; ei
	ex de,hl			;8941   ; s0 = A; s1 = BC
lee_rectangulo_8942:
	ld a,002h		;8942   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;8944   ; r3 = vdp_estado(2)
	ld e,a			;8947
	bit 7,a		;8948   ; bit 7,a
	jr z,lee_rectangulo_8953		;894a   ; E = (char)r3; if (z?) a 0x8953
	ld a,007h		;894c   ; Primer parametro de vdp_estado: 7
	call vdp_estado		;894e   ; vdp_estado(7)
	ld (hl),a			;8951   ; *r4 = (char)r4
	inc hl			;8952   ; E = (char)DE?
lee_rectangulo_8953:
	bit 0,e		;8953   ; bit 0,e
	jr nz,lee_rectangulo_8942		;8955   ; if (nz?) a 0x8942
	pop bc			;8957
	pop af			;8958
	ret			;8959
pon_rectangulo:
	push af			;895a
	push bc			;895b
	call vdp_libre		;895c   ; vdp_libre()
	di			;895f   ; di
	ld a,024h		;8960
	out (099h),a		;8962   ; out(099h, 36)
	ld a,091h		;8964
	out (099h),a		;8966   ; out(099h, 145)
	ld b,008h		;8968
	ld c,09bh		;896a
	otir		;896c   ; otir
	ld a,(de)			;896e
	out (c),a		;896f   ; out(155, *DE?)
	ld b,002h		;8971
	otir		;8973   ; otir
	ei			;8975   ; ei
	ex de,hl			;8976
	inc hl			;8977
	ld c,099h		;8978   ; s0 = A; s1 = BC
pon_rectangulo_897A:
	ld a,002h		;897a   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;897c   ; r2 = vdp_estado(2)
	bit 0,a		;897f   ; bit 0,a
	jr z,pon_rectangulo_8991		;8981   ; HL = r2; A = (char)r2; if (z?) a 0x8991
	bit 7,a		;8983   ; bit 7,a
	jr z,pon_rectangulo_897A		;8985   ; if (z?) a 0x897A
	di			;8987   ; di
	outi		;8988   ; outi
	ld a,0ach		;898a
	out (099h),a		;898c   ; out(099h, 172)
	ei			;898e   ; ei
	jr pon_rectangulo_897A		;898f   ; a 0x897A
pon_rectangulo_8991:
	pop bc			;8991
	pop af			;8992
	ret			;8993
vdp_estado:
	di			;8994   ; di
	push bc			;8995
	out (099h),a		;8996   ; out(099h, A)
	ld a,08fh		;8998
	out (099h),a		;899a   ; out(099h, 143)
	in a,(099h)		;899c
	ld b,a			;899e
	xor a			;899f
	out (099h),a		;89a0   ; out(099h, 0)
	ld a,08fh		;89a2
	out (099h),a		;89a4   ; out(099h, 143)
	ld a,b			;89a6
	pop bc			;89a7
	ei			;89a8   ; ei
	ret			;89a9   ; vuelve con HL
vdp_libre:
	push af			;89aa   ; s0 = A
vdp_libre_89AB:
	ld a,002h		;89ab   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;89ad   ; r1 = vdp_estado(2)
	and 001h		;89b0
	jr nz,vdp_libre_89AB		;89b2   ; HL = r1; if (((char)HL&1)) a 0x89AB
	pop af			;89b4
	ret			;89b5   ; vuelve con HL
vdp_paleta_0:
	push af			;89b6
	call vdp_libre		;89b7   ; vdp_libre()
	di			;89ba   ; di
	ld a,03fh		;89bb
	out (099h),a		;89bd   ; out(099h, 63)
	ld a,082h		;89bf
	out (099h),a		;89c1   ; out(099h, 130)
	ei			;89c3   ; ei
	pop af			;89c4
	ret			;89c5
nada:
	ret			;89c6
espera_cuadros:
	push af			;89c7
	push hl			;89c8
	ld a,h			;89c9
	or l			;89ca
	jr z,espera_cuadros_89E6		;89cb   ; s0 = A; s1 = HL; if (HL == 0) a 0x89E6
espera_cuadros_89CD:
	ld a,002h		;89cd   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;89cf   ; r1 = vdp_estado(2)
	bit 6,a		;89d2   ; bit 6,a
	jr z,espera_cuadros_89CD		;89d4   ; HL = r1; if (z?) a 0x89CD
	dec hl			;89d6
	ld a,h			;89d7
	or l			;89d8
	jr z,espera_cuadros_89E6		;89d9   ; if (HL-1 == 0) a 0x89E6
espera_cuadros_89DB:
	ld a,002h		;89db   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;89dd   ; vdp_estado(2)
	bit 6,a		;89e0   ; bit 6,a
	jr nz,espera_cuadros_89DB		;89e2   ; if (nz?) a 0x89DB
	jr espera_cuadros_89CD		;89e4   ; a 0x89CD
espera_cuadros_89E6:
	pop hl			;89e6
	pop af			;89e7
	ret			;89e8
vacia_teclado:
	push hl			;89e9
	ld iy,(0fcc0h)		;89ea
	ld ix,00156h		;89ee
	call 0001ch		;89f2   ; BIOS CALSLT - Executes inter-slot call | r1 = f001C()
	pop hl			;89f5
	ret			;89f6
lee_tecla:		; Una tecla, o 0: 1 derecha, 2 izquierda, 3 arriba, 4 abajo. Pinta el cursor
	push bc			;89f7
	push de			;89f8
	push ix		;89f9
	push iy		;89fb
	ld a,l			;89fd
	ld (08a54h),a		;89fe   ; azar_v1 = L
	ld e,0ffh		;8a01
	ld c,006h		;8a03
	call 00005h		;8a05   ; r1 = f0005()
	or a			;8a08
	jp z,lee_tecla_8A3D		;8a09   ; s0 = BC; s1 = DE; s2 = ix; s3 = iy; HL = r1; A = (char)r1; if (!(char)HL) a 0x8A3D
	cp 01ch		;8a0c
	jr z,lee_tecla_8A22		;8a0e   ; if (A == 28) a 0x8A22
	cp 01dh		;8a10
	jr z,lee_tecla_8A1E		;8a12   ; if (A == 29) a 0x8A1E
	cp 01eh		;8a14
	jr z,lee_tecla_8A26		;8a16   ; if (A == 30) a 0x8A26
	cp 01fh		;8a18
	jr z,lee_tecla_8A2A		;8a1a   ; if (A == 31) a 0x8A2A
	jr lee_tecla_8A2C		;8a1c   ; a 0x8A2C
lee_tecla_8A1E:
	ld a,001h		;8a1e
	jr lee_tecla_8A2C		;8a20   ; a 0x8A2C
lee_tecla_8A22:
	ld a,002h		;8a22
	jr lee_tecla_8A2C		;8a24   ; a 0x8A2C
lee_tecla_8A26:
	ld a,003h		;8a26
	jr lee_tecla_8A2C		;8a28   ; a 0x8A2C
lee_tecla_8A2A:
	ld a,004h		;8a2a
lee_tecla_8A2C:
	push af			;8a2c
	ld a,020h		;8a2d
	ld e,000h		;8a2f   ; Segundo parametro de pon_letra_quieta: 0
	call pon_letra_quieta		;8a31   ; pon_letra_quieta(HL, 0)
	pop af			;8a34
lee_tecla_8A35:
	pop iy		;8a35
	pop ix		;8a37
	pop de			;8a39
	pop bc			;8a3a
	ei			;8a3b   ; ei
	ret			;8a3c   ; vuelve con A
lee_tecla_8A3D:
	ld a,(08a54h)		;8a3d   ; azar_v1
	ld e,a			;8a40   ; Segundo parametro de pon_letra_quieta: azar_v1
	ld a,(08a55h)		;8a41   ; azar_v2
	call pon_letra_quieta		;8a44   ; pon_letra_quieta(HL, azar_v1)
	ld a,(08a55h)		;8a47   ; azar_v2
	inc a			;8a4a
	and 003h		;8a4b
	ld (08a55h),a		;8a4d   ; azar_v2 = (azar_v2+1)&3
	ld a,000h		;8a50
	jr lee_tecla_8A35		;8a52   ; A = 0; a 0x8A35

; ----------------------------------------------------------------------
; DATOS azar_v1: Variable de azar
;   0x8a54..0x8a55  (1 bytes)
DATA_azar_v1:
	defb 000h	; 8a54

; ----------------------------------------------------------------------
; DATOS azar_v2: Variable de azar
;   0x8a55..0x8a56  (1 bytes)
DATA_azar_v2:
	defb 000h	; 8a55

; ======================================================================
; CODIGO 0x8a56..0x8ab2  (92 bytes)
; ======================================================================


azar:		; Un numero de HL a DE, los dos incluidos; DE no pasa de 255
	push af			;8a56
	push bc			;8a57
	push de			;8a58
	push hl			;8a59
	ld hl,(08ab2h)		;8a5a   ; ruido_v1
	ld bc,09248h		;8a5d   ; devuelve_letra_v21
	add hl,bc			;8a60
	ld b,003h		;8a61   ; s0 = A; s1 = BC; s2 = DE; s3 = HL; HL = devuelve_letra_v21+ruido_v1; BC = 840
azar_8A63:
	ld a,l			;8a63
	rrca			;8a64
	rr h		;8a65
	rr l		;8a67
	djnz azar_8A63		;8a69   ; HL = (rr(hi(HL)):rr((char)HL)); si --B, a a 0x8A63
	ld (08ab2h),hl		;8a6b   ; ruido_v1 = HL
	ld a,h			;8a6e
	and 003h		;8a6f
	ld h,a			;8a71
	ld a,d			;8a72
	and a			;8a73
	jr z,azar_8A79		;8a74   ; HL = (hi(HL)&3:(char)HL); A = hi(DE); if (!hi(DE)) a 0x8A79
	ld de,000ffh		;8a76   ; DE = 255
azar_8A79:
	ex de,hl			;8a79
	pop bc			;8a7a
	and a			;8a7b
	sbc hl,bc		;8a7c   ; sbc hl,bc
	ex de,hl			;8a7e
	inc de			;8a7f
	or a			;8a80   ; DE = HL+1; BC = s3
azar_8A81:
	sbc hl,de		;8a81
	jr nc,azar_8A81		;8a83   ; HL = HL-DE; if (HL >= DEu) a 0x8A81
	add hl,de			;8a85
	add hl,bc			;8a86
	pop de			;8a87
	pop bc			;8a88
	pop af			;8a89
	ret			;8a8a   ; vuelve con HL+DE+BC
numero_del_reloj:
	push af			;8a8b
	push bc			;8a8c
	push de			;8a8d
	ld c,02ch		;8a8e
	call 00005h		;8a90   ; r1 = f0005()
	sla h		;8a93
	sla l		;8a95
	sla l		;8a97
	sla d		;8a99
	sla d		;8a9b
	sla d		;8a9d
	add hl,de			;8a9f
	ld a,h			;8aa0
	xor 091h		;8aa1
	and 00fh		;8aa3
	ld h,a			;8aa5
	ld a,l			;8aa6
	xor 0ebh		;8aa7
	ld l,a			;8aa9
	pop de			;8aaa
	pop bc			;8aab
	pop af			;8aac
	ret			;8aad   ; vuelve con ((hi((sla(hi(r1)):sla(sla((char)r1)))+(sla(sla(sla(hi(DE?)))):(char)DE?))^145)&15:(char)((sla(hi(r1)):sla(sla((char)r1)))+(sla(sla(sla(hi(DE?)))):(char)DE?))^235)
siembra:
	ld (08ab2h),hl		;8aae   ; ruido_v1 = HL
	ret			;8ab1

; ----------------------------------------------------------------------
; DATOS ruido_v1: Variable de ruido
;   0x8ab2..0x8ab6  (4 bytes)
DATA_ruido_v1:
	defb 000h,000h,000h,000h	; 8ab2

; ======================================================================
; CODIGO 0x8ab6..0x8ad3  (29 bytes)
; ======================================================================


ruido:		; El numero HL de los diez que salen por el altavoz de las teclas
	push af			;8ab6
	push bc			;8ab7
	push de			;8ab8
	push ix		;8ab9
	push iy		;8abb
	ld a,l			;8abd
	add a,a			;8abe
	ld l,a			;8abf
	ld h,000h		;8ac0
	ld de,08ad3h		;8ac2   ; ruidos
	add hl,de			;8ac5
	ld e,(hl)			;8ac6
	inc hl			;8ac7
	ld d,(hl)			;8ac8
	ex de,hl			;8ac9
	jp (hl)			;8aca   ; jp (hl)
ruido_fin:
	pop iy		;8acb
	pop ix		;8acd
	pop de			;8acf
	pop bc			;8ad0
	pop af			;8ad1
	ret			;8ad2

; ----------------------------------------------------------------------
; DATOS ruidos: Las diez rutinas de ruido
;   0x8ad3..0x8ae7  (20 bytes)
DATA_ruidos:
	defw 08b97h,08ae7h,08b45h,08aech,08b63h	; 8ad3
	defw 08badh,08b28h,08bb4h,08b79h,08b10h	; 8add

; ======================================================================
; CODIGO 0x8ae7..0x8be1  (250 bytes)
; ======================================================================


ruido_1:		; Cuando: orden que no vale
	ld h,01eh		;8ae7
	jp ruido_1_8B2A		;8ae9   ; a 0x8B2A
ruido_3:		; Cuando: ataca el enemigo
	ld b,064h		;8aec
	ld c,0c8h		;8aee
	jp ruido_1_8B9B		;8af0   ; a 0x8B9B
ruido_1_8AF3:
	ld c,e			;8af3
ruido_1_8AF4:
	ld b,d			;8af4
	ld a,080h		;8af5   ; Primer parametro de altavoz: 128
	call altavoz		;8af7   ; altavoz(128)
ruido_1_8AFA:
	djnz ruido_1_8AFA		;8afa   ; si --B, a a 0x8AFA
	ld a,000h		;8afc   ; Primer parametro de altavoz: 0
	ld b,d			;8afe
	call altavoz		;8aff   ; altavoz(0)
ruido_1_8B02:
	djnz ruido_1_8B02		;8b02   ; si --B, a a 0x8B02
	dec c			;8b04
	jr nz,ruido_1_8AF4		;8b05   ; if ((char)BC != 1) a 0x8AF4
	inc d			;8b07
	ld a,d			;8b08
	cp 0cfh		;8b09
	jr nz,ruido_1_8AF3		;8b0b   ; DE = (hi(DE)+1:(char)DE); if ((hi(DE)+1) != 207) a 0x8AF3
	jp ruido_fin		;8b0d   ; -> ruido_fin
ruido_9:		; Cuando: el motor de la nave
	ld h,002h		;8b10
ruido_1_8B12:
	ld d,00ah		;8b12
	ld e,00ah		;8b14
	ld a,080h		;8b16   ; Primer parametro de altavoz: 128
	call altavoz		;8b18   ; altavoz(128)
	ld b,d			;8b1b
	ld a,000h		;8b1c   ; Primer parametro de altavoz: 0
	call altavoz		;8b1e   ; r4 = altavoz(0)
	ld b,e			;8b21
	dec h			;8b22
	jr nz,ruido_1_8B12		;8b23   ; if (hi(r4) != 1) a 0x8B12
	jp ruido_fin		;8b25   ; -> ruido_fin
ruido_6:		; Cuando: no sale el hechizo
	ld h,057h		;8b28
ruido_1_8B2A:
	ld d,028h		;8b2a
	ld e,00ah		;8b2c
	ld a,080h		;8b2e   ; Primer parametro de altavoz: 128
	call altavoz		;8b30   ; altavoz(128)
	ld b,d			;8b33   ; BC = (hi(DE?):(char)BC?)
ruido_1_8B34:
	djnz ruido_1_8B34		;8b34   ; si --B, a a 0x8B34
	ld a,000h		;8b36   ; Primer parametro de altavoz: 0
	call altavoz		;8b38   ; r6 = altavoz(0)
	ld c,e			;8b3b   ; HL = r6; C = (char)DE?
ruido_1_8B3C:
	dec c			;8b3c
	jr nz,ruido_1_8B3C		;8b3d   ; C = (char)BC-1; if ((char)BC != 1) a 0x8B3C
	dec h			;8b3f
	jr nz,ruido_1_8B2A		;8b40   ; if (hi(HL) != 1) a 0x8B2A
	jp ruido_fin		;8b42   ; -> ruido_fin
ruido_2:		; Cuando: golpe
	ld h,032h		;8b45
	ld d,03ch		;8b47
ruido_1_8B49:
	ld e,00ah		;8b49
	ld a,080h		;8b4b   ; Primer parametro de altavoz: 128
	call altavoz		;8b4d   ; altavoz(128)
	ld b,d			;8b50   ; BC = (hi(DE?):(char)BC?)
ruido_1_8B51:
	djnz ruido_1_8B51		;8b51   ; si --B, a a 0x8B51
	ld a,000h		;8b53   ; Primer parametro de altavoz: 0
	call altavoz		;8b55   ; r8 = altavoz(0)
	ld c,d			;8b58   ; HL = r8; C = hi(DE?)
ruido_1_8B59:
	dec c			;8b59
	jr nz,ruido_1_8B59		;8b5a   ; C = (char)BC-1; if ((char)BC != 1) a 0x8B59
	inc d			;8b5c
	dec h			;8b5d
	jr nz,ruido_1_8B49		;8b5e   ; if (hi(HL) != 1) a 0x8B49
	jp ruido_fin		;8b60   ; -> ruido_fin
ruido_4:		; Cuando: un paso
	ld c,014h		;8b63
ruido_1_8B65:
	ld a,080h		;8b65   ; Primer parametro de altavoz: 128
	call altavoz		;8b67   ; altavoz(128)
	ld b,01eh		;8b6a   ; BC = (30:(char)BC?)
ruido_1_8B6C:
	djnz ruido_1_8B6C		;8b6c   ; si --B, a a 0x8B6C
	ld a,000h		;8b6e   ; Primer parametro de altavoz: 0
	call altavoz		;8b70   ; altavoz(0)
	dec c			;8b73
	jr nz,ruido_1_8B65		;8b74   ; if ((char)BC? != 1) a 0x8B65
	jp ruido_fin		;8b76   ; -> ruido_fin
ruido_8:		; Cuando: disparo en el espacio
	ld h,032h		;8b79
	ld d,014h		;8b7b
ruido_1_8B7D:
	ld e,00ah		;8b7d
	ld a,080h		;8b7f   ; Primer parametro de altavoz: 128
	call altavoz		;8b81   ; altavoz(128)
	ld b,d			;8b84   ; BC = (hi(DE?):(char)BC?)
ruido_1_8B85:
	djnz ruido_1_8B85		;8b85   ; si --B, a a 0x8B85
	ld a,000h		;8b87   ; Primer parametro de altavoz: 0
	call altavoz		;8b89   ; r12 = altavoz(0)
	ld c,d			;8b8c   ; HL = r12; C = hi(DE?)
ruido_1_8B8D:
	dec c			;8b8d
	jr nz,ruido_1_8B8D		;8b8e   ; C = (char)BC-1; if ((char)BC != 1) a 0x8B8D
	dec d			;8b90
	dec h			;8b91
	jr nz,ruido_1_8B7D		;8b92   ; if (hi(HL) != 1) a 0x8B7D
	jp ruido_fin		;8b94   ; -> ruido_fin
ruido_0:		; Cuando: no se puede pasar, o choque
	ld b,0ffh		;8b97
	ld c,01eh		;8b99
ruido_1_8B9B:
	ld a,080h		;8b9b   ; Primer parametro de altavoz: 128
	call altavoz		;8b9d   ; altavoz(128)
ruido_1_8BA0:
	djnz ruido_1_8BA0		;8ba0   ; si --B, a a 0x8BA0
	ld a,000h		;8ba2   ; Primer parametro de altavoz: 0
	call altavoz		;8ba4   ; altavoz(0)
	dec c			;8ba7
	jr nz,ruido_1_8B9B		;8ba8   ; if ((char)BC? != 1) a 0x8B9B
	jp ruido_fin		;8baa   ; -> ruido_fin
ruido_5:		; Cuando: sale un hechizo
	ld d,002h		;8bad
	ld e,001h		;8baf
	jp ruido_1_8AF3		;8bb1   ; DE = 513; a 0x8AF3
ruido_7:		; Cuando: golpe o tiro del jugador
	ld d,001h		;8bb4
	ld e,001h		;8bb6
	jp ruido_1_8AF3		;8bb8   ; DE = 257; a 0x8AF3
altavoz:		; El bit 7 del registro C del PPI: el chasquido de las teclas
	ld ix,00135h		;8bbb
	ld iy,(0fcc0h)		;8bbf
	call 0001ch		;8bc3   ; BIOS CALSLT - Executes inter-slot call | r1 = f001C()
	ei			;8bc6   ; ei
	ret			;8bc7   ; vuelve con r1
espera:		; HL vueltas de 2.000
	ld de,007d0h		;8bc8   ; DE = pide_disco_del_juego_v22
espera_8BCB:
	ld a,l			;8bcb
	or h			;8bcc
	ret z			;8bcd   ; if (HL == 0) vuelve con HL
	push hl			;8bce
	ld hl,00000h		;8bcf   ; s0 = HL; HL = 0
espera_8BD2:
	call compara_con_signo		;8bd2
	jp nc,espera_8BDC		;8bd5   ; if (HL >= DE) a 0x8BDC
	inc hl			;8bd8
	jp espera_8BD2		;8bd9   ; HL = HL+1; a 0x8BD2
espera_8BDC:
	pop hl			;8bdc
	dec hl			;8bdd
	jp espera_8BCB		;8bde   ; HL = s0-1; a 0x8BCB

; ----------------------------------------------------------------------
; DATOS empieza_musica_v1: Variable de empieza_musica
;   0x8be1..0x8be2  (1 bytes)
DATA_empieza_musica_v1:
	defb 000h	; 8be1

; ----------------------------------------------------------------------
; DATOS empieza_musica_v2: Variable de empieza_musica
;   0x8be2..0x8be3  (1 bytes)
DATA_empieza_musica_v2:
	defb 000h	; 8be2

; ----------------------------------------------------------------------
; DATOS empieza_musica_v3: Variable de empieza_musica
;   0x8be3..0x8be4  (1 bytes)
DATA_empieza_musica_v3:
	defb 000h	; 8be3

; ----------------------------------------------------------------------
; DATOS empieza_musica_v4: Variable de empieza_musica
;   0x8be4..0x8be5  (1 bytes)
DATA_empieza_musica_v4:
	defb 000h	; 8be4

; ======================================================================
; CODIGO 0x8be5..0x8d35  (336 bytes)
; ======================================================================


empieza_musica:		; HL: donde se carga
	push af			;8be5
	push bc			;8be6
	push de			;8be7
	push hl			;8be8
	ld (0911ah),hl		;8be9   ; devuelve_letra_v16 = HL
	ld a,h			;8bec
	or l			;8bed
	call nz,m_prepara		;8bee   ; if (HL != 0) m_prepara()
	xor a			;8bf1
	ld (08be2h),a		;8bf2   ; empieza_musica_v2 = 0
	ld (08be3h),a		;8bf5   ; empieza_musica_v3 = 0
	ld (08be4h),a		;8bf8   ; empieza_musica_v4 = 0
	pop hl			;8bfb
	pop de			;8bfc
	pop bc			;8bfd
	pop af			;8bfe
	ret			;8bff
acaba_musica:
	push af			;8c00
	push bc			;8c01
	push de			;8c02
	push hl			;8c03
	ld hl,(0911ah)		;8c04   ; devuelve_letra_v16
	ld a,h			;8c07
	or l			;8c08
	call nz,m_quita		;8c09   ; if (devuelve_letra_v16 != 0) m_quita()
	pop hl			;8c0c
	pop de			;8c0d
	pop bc			;8c0e
	pop af			;8c0f
	ret			;8c10
musica:		; La melodia A; 0 la para, 254 la quita y la pone, 255 no hace nada
	push bc			;8c11
	push de			;8c12
	push hl			;8c13
	ld b,a			;8c14
	ld hl,(0911ah)		;8c15   ; devuelve_letra_v16
	ld a,h			;8c18
	or l			;8c19
	jr z,musica_8C73		;8c1a   ; s0 = BC; s1 = DE; s2 = HL; BC = (A:(char)BC); if (devuelve_letra_v16 == 0) a 0x8C73
	ld a,b			;8c1c
	cp 0ffh		;8c1d
	jr z,musica_8C4D		;8c1f   ; A = hi(BC); if (hi(BC) == 255) a 0x8C4D
	cp 0feh		;8c21
	jr z,musica_8C54		;8c23   ; if (A == 254) a 0x8C54
	and a			;8c25
	jr z,musica_8C6B		;8c26   ; if (!A) a 0x8C6B
	cp 00ah		;8c28
	jr nc,musica_8C4D		;8c2a   ; if (A >= 10) a 0x8C4D
	ld hl,08be3h		;8c2c   ; empieza_musica_v3
	cp (hl)			;8c2f
	jr z,musica_8C4D		;8c30   ; if (A == empieza_musica_v3) a 0x8C4D
	ld (08be1h),a		;8c32   ; empieza_musica_v1 = A
	ld (08be3h),a		;8c35   ; empieza_musica_v3 = A
	ld hl,08be4h		;8c38   ; empieza_musica_v4
	cp (hl)			;8c3b
	jr z,musica_8C44		;8c3c   ; if (A == empieza_musica_v4) a 0x8C44
	ld (08be4h),a		;8c3e   ; empieza_musica_v4 = A
	call m_carga		;8c41   ; m_carga()
musica_8C44:
	ld a,(08be2h)		;8c44   ; empieza_musica_v2
	or a			;8c47
	jr nz,musica_8C4D		;8c48   ; if (empieza_musica_v2) a 0x8C4D
	call m_toca		;8c4a   ; m_toca()
musica_8C4D:
	ld a,(08be3h)		;8c4d   ; empieza_musica_v3
	pop hl			;8c50
	pop de			;8c51
	pop bc			;8c52
	ret			;8c53
musica_8C54:
	ld a,(08be2h)		;8c54   ; empieza_musica_v2
	cpl			;8c57
	ld (08be2h),a		;8c58   ; empieza_musica_v2 = empieza_musica_v2^255
	or a			;8c5b
	jr z,musica_8C63		;8c5c   ; if (!(empieza_musica_v2^255)) a 0x8C63
	call m_calla		;8c5e   ; r3 = m_calla()
	jr musica_8C4D		;8c61   ; a 0x8C4D
musica_8C63:
	ld a,(08be1h)		;8c63   ; empieza_musica_v1
	call m_toca		;8c66   ; r4 = m_toca()
	jr musica_8C4D		;8c69   ; a 0x8C4D
musica_8C6B:
	ld (08be3h),a		;8c6b   ; empieza_musica_v3 = A
	call m_calla		;8c6e   ; r5 = m_calla()
	jr musica_8C4D		;8c71   ; a 0x8C4D
musica_8C73:
	ld a,0ffh		;8c73
	ld (08be3h),a		;8c75   ; empieza_musica_v3 = 255
	jr musica_8C4D		;8c78   ; a 0x8C4D
m_prepara:
	jp m_prepara_ya		;8c7a   ; -> m_prepara_ya
m_calla:
	jp m_calla_ya		;8c7d   ; vuelve con m_calla_ya()
m_carga:
	jp m_carga_ya		;8c80   ; -> m_carga_ya
m_toca:
	jp m_toca_ya		;8c83   ; vuelve con m_toca_ya()
m_quita:
	jp m_quita_ya		;8c86   ; -> m_quita_ya
m_nada_1:
	jp m_nada_1_ya		;8c89   ; -> m_nada_1_ya
m_nada_2:
	jp m_nada_2_ya		;8c8c   ; -> m_nada_2_ya
m_prepara_ya:		; Los registros del PSG, y el gancho del cuadro (H.TIMI) a m_cuadro
	ld a,007h		;8c8f
	ld e,0b8h		;8c91
	call m_escribe_psg		;8c93   ; m_escribe_psg()
	call m_calla_ya		;8c96   ; m_calla_ya()
	ld hl,0fd9fh		;8c99
	ld de,08ddbh		;8c9c   ; La rutina m_gancho
	ld bc,00005h		;8c9f
	ldir		;8ca2   ; copia(&m_gancho <- -609, 5)
	ld a,0c3h		;8ca4
	ld hl,08dbch		;8ca6   ; La rutina m_cuadro
	di			;8ca9   ; di
	ld (0fd9fh),a		;8caa   ; [FD9F] = 195
	ld (0fda0h),hl		;8cad   ; [FDA0] = &m_cuadro
	ei			;8cb0   ; ei
	ret			;8cb1
m_calla_ya:
	di			;8cb2   ; di
	xor a			;8cb3
	ld (090d1h),a		;8cb4   ; devuelve_letra_v2 = 0
	ld c,000h		;8cb7   ; Primer parametro de m_calla_canal: 0
	call m_calla_canal		;8cb9   ; m_calla_canal(0)
	ld c,001h		;8cbc   ; Primer parametro de m_calla_canal: 1
	call m_calla_canal		;8cbe   ; m_calla_canal(1)
	ld c,002h		;8cc1   ; Primer parametro de m_calla_canal: 2
	call m_calla_canal		;8cc3   ; r3 = m_calla_canal(2)
	ei			;8cc6   ; ei
	ret			;8cc7
m_carga_ya:		; La melodia A: su nombre, de la tabla, y lee el fichero
	push af			;8cc8
	call m_calla_ya		;8cc9   ; m_calla_ya()
	pop af			;8ccc
	ld c,a			;8ccd
	ld de,08d5ah		;8cce   ; DE = txt_8D5A; C = A
m_calla_ya_8CD1:
	dec c			;8cd1
	jr z,m_calla_ya_8CDB		;8cd2   ; C = (char)BC-1; if ((char)BC == 1) a 0x8CDB
m_calla_ya_8CD4:
	ld a,(de)			;8cd4
	inc de			;8cd5
	or a			;8cd6
	jr nz,m_calla_ya_8CD4		;8cd7   ; DE = DE+1; if (*DE) a 0x8CD4
	jr m_calla_ya_8CD1		;8cd9   ; a 0x8CD1
m_calla_ya_8CDB:
	ld hl,(0911ah)		;8cdb   ; Primer parametro de m_lee_fichero: devuelve_letra_v16
	push de			;8cde
	call m_lee_fichero		;8cdf   ; r5 = m_lee_fichero(devuelve_letra_v16, DE)
	pop de			;8ce2
	and a			;8ce3
	jr nz,m_calla_ya_8CDB		;8ce4   ; if (r5) a 0x8CDB
	ret			;8ce6
m_lee_fichero:
	push hl			;8ce7
	ld hl,08d36h		;8ce8   ; "ULT?????MCP"
	ld b,008h		;8ceb   ; s0 = HL; HL = txt_8D36; BC = (8:(char)BC)
m_lee_fichero_8CED:
	ld a,(de)			;8ced
	inc de			;8cee
	or a			;8cef
	jr nz,m_lee_fichero_8CF5		;8cf0   ; DE = DE+1; A = *DE; if (*DE) a 0x8CF5
	dec de			;8cf2
	ld a,020h		;8cf3   ; DE = DE-1; A = 32
m_lee_fichero_8CF5:
	ld (hl),a			;8cf5   ; *HL = A
	inc hl			;8cf6
	djnz m_lee_fichero_8CED		;8cf7   ; HL = HL+1; si --B, a a 0x8CED
	inc hl			;8cf9
	inc hl			;8cfa
	inc hl			;8cfb
	ld (hl),000h		;8cfc   ; *(HL+3) = 0
	pop de			;8cfe
	ld c,01ah		;8cff
	call 00005h		;8d01   ; f0005()
	ld de,08d35h		;8d04   ; m_toca_ya_v1
	ld c,00fh		;8d07
	call 00005h		;8d09   ; r2 = f0005()
	or a			;8d0c
	ret nz			;8d0d   ; if ((char)r2) vuelve con (char)r2
	ld hl,00001h		;8d0e
	ld (08d43h),hl		;8d11   ; m_toca_ya_v3 = 1
	ld hl,00000h		;8d14
	ld (08d56h),hl		;8d17   ; m_toca_ya_v5 = 0
	ld (08d58h),hl		;8d1a   ; m_toca_ya_v6 = 0
	xor a			;8d1d
	ld (08d55h),a		;8d1e   ; m_toca_ya_v4 = 0
	ld hl,00719h		;8d21   ; pide_disco_del_juego_v19
	ld de,08d35h		;8d24   ; m_toca_ya_v1
	ld c,027h		;8d27
	call 00005h		;8d29   ; f0005()
	ld de,08d35h		;8d2c   ; m_toca_ya_v1
	ld c,010h		;8d2f
	call 00005h		;8d31   ; r4 = f0005()
	ret			;8d34   ; vuelve con (char)r4

; ----------------------------------------------------------------------
; DATOS m_toca_ya_v1: Variable de m_toca_ya
;   0x8d35..0x8d36  (1 bytes)
DATA_m_toca_ya_v1:
	defb 000h	; 8d35

; ----------------------------------------------------------------------
; DATOS txt_8D36: "ULT?????MCP"
;   0x8d36..0x8d42  (12 bytes)
DATA_txt_8D36:
	defb 055h,04ch,054h,03fh,03fh,03fh,03fh,03fh,04dh,043h,050h,000h	; 8d36  ULT?????MCP.

; ----------------------------------------------------------------------
; DATOS m_toca_ya_v2: Variable de m_toca_ya
;   0x8d42..0x8d43  (1 bytes)
DATA_m_toca_ya_v2:
	defb 000h	; 8d42

; ----------------------------------------------------------------------
; DATOS m_toca_ya_v3: Datos de m_toca_ya
;   0x8d43..0x8d55  (18 bytes)
DATA_m_toca_ya_v3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d43  ................
	defb 000h,000h	; 8d53

; ----------------------------------------------------------------------
; DATOS m_toca_ya_v4: Variable de m_toca_ya
;   0x8d55..0x8d56  (1 bytes)
DATA_m_toca_ya_v4:
	defb 000h	; 8d55

; ----------------------------------------------------------------------
; DATOS m_toca_ya_v5: Variable de m_toca_ya
;   0x8d56..0x8d58  (2 bytes)
DATA_m_toca_ya_v5:
	defb 000h,000h	; 8d56

; ----------------------------------------------------------------------
; DATOS m_toca_ya_v6: Variable de m_toca_ya
;   0x8d58..0x8d5a  (2 bytes)
DATA_m_toca_ya_v6:
	defb 000h,000h	; 8d58

; ----------------------------------------------------------------------
; DATOS txt_8D5A: "ULT13"
;   0x8d5a..0x8d60  (6 bytes)
DATA_txt_8D5A:
	defb 055h,04ch,054h,031h,033h,000h	; 8d5a

; ----------------------------------------------------------------------
; DATOS txt_8D60: "ULT1"
;   0x8d60..0x8d65  (5 bytes)
DATA_txt_8D60:
	defb 055h,04ch,054h,031h,000h	; 8d60

; ----------------------------------------------------------------------
; DATOS txt_8D65: "ULT23"
;   0x8d65..0x8d6b  (6 bytes)
DATA_txt_8D65:
	defb 055h,04ch,054h,032h,033h,000h	; 8d65

; ----------------------------------------------------------------------
; DATOS txt_8D6B: "ULT7"
;   0x8d6b..0x8d70  (5 bytes)
DATA_txt_8D6B:
	defb 055h,04ch,054h,037h,000h	; 8d6b

; ----------------------------------------------------------------------
; DATOS txt_8D70: "ULT6"
;   0x8d70..0x8d75  (5 bytes)
DATA_txt_8D70:
	defb 055h,04ch,054h,036h,000h	; 8d70

; ----------------------------------------------------------------------
; DATOS txt_8D75: "ULT12R"
;   0x8d75..0x8d7c  (7 bytes)
DATA_txt_8D75:
	defb 055h,04ch,054h,031h,032h,052h,000h	; 8d75

; ----------------------------------------------------------------------
; DATOS txt_8D7C: "ULT16R"
;   0x8d7c..0x8d83  (7 bytes)
DATA_txt_8D7C:
	defb 055h,04ch,054h,031h,036h,052h,000h	; 8d7c

; ----------------------------------------------------------------------
; DATOS txt_8D83: "ULT22"
;   0x8d83..0x8d89  (6 bytes)
DATA_txt_8D83:
	defb 055h,04ch,054h,032h,032h,000h	; 8d83

; ----------------------------------------------------------------------
; DATOS txt_8D89: "ULT19"
;   0x8d89..0x8d8f  (6 bytes)
DATA_txt_8D89:
	defb 055h,04ch,054h,031h,039h,000h	; 8d89

; ----------------------------------------------------------------------
; DATOS txt_8D8F: "TEST"
;   0x8d8f..0x8d94  (5 bytes)
DATA_txt_8D8F:
	defb 054h,045h,053h,054h,000h	; 8d8f

; ======================================================================
; CODIGO 0x8d94..0x9012  (638 bytes)
; ======================================================================


m_toca_ya:
	call m_calla_ya		;8d94   ; m_calla_ya()
	ld hl,(0911ah)		;8d97   ; Primer parametro de m_empieza: devuelve_letra_v16
	di			;8d9a   ; di
	ld (090d2h),hl		;8d9b   ; devuelve_letra_v3 = devuelve_letra_v16
	ld a,(090d0h)		;8d9e   ; devuelve_letra_v1
	and a			;8da1
	push af			;8da2
	call nz,m_empieza		;8da3   ; if (devuelve_letra_v1) m_empieza(devuelve_letra_v16)
	pop af			;8da6
	ld (090d1h),a		;8da7   ; devuelve_letra_v2 = devuelve_letra_v1
	ret			;8daa
m_quita_ya:		; Devuelve el gancho a como estaba
	call m_calla_ya		;8dab   ; m_calla_ya()
	ld hl,m_gancho		;8dae   ; La rutina m_gancho
	ld de,0fd9fh		;8db1
	ld bc,00005h		;8db4
	di			;8db7   ; di
	ldir		;8db8   ; copia(-609 <- &m_gancho, 5)
	ei			;8dba   ; ei
	ret			;8dbb
m_cuadro:		; A cada cuadro: un paso de cada canal, y al acabar los tres vuelve a empezar
	di			;8dbc   ; di
	ld a,0c9h		;8dbd
	ld (0fd9fh),a		;8dbf   ; [FD9F] = 201
	ld a,(090d1h)		;8dc2   ; devuelve_letra_v2
	or a			;8dc5
	jr z,m_cuadro_8DD4		;8dc6   ; if (!devuelve_letra_v2) a 0x8DD4
	call m_paso		;8dc8   ; r1 = m_paso()
	or a			;8dcb
	jr nz,m_cuadro_8DD4		;8dcc   ; if (r1) a 0x8DD4
	ld hl,(090d2h)		;8dce   ; Primer parametro de m_empieza: devuelve_letra_v3
	call m_empieza		;8dd1   ; m_empieza(devuelve_letra_v3)
m_cuadro_8DD4:
	ld a,0c3h		;8dd4
	ld (0fd9fh),a		;8dd6   ; [FD9F] = 195
	ei			;8dd9   ; ei
	ret			;8dda
m_gancho:
	rst 30h			;8ddb   ; rst 30h
	adc a,e			;8ddc
	cp a			;8ddd
	ld (hl),a			;8dde   ; *HL = ho((A:(char)HL)+(E:48))
	ret			;8ddf
m_empieza:		; Salta los 256 bytes de cabecera y busca las tres pistas, separadas por 0xFE
	ld a,001h		;8de0
	ld (090d6h),a		;8de2   ; devuelve_letra_v5 = 1
	ld (090d7h),a		;8de5   ; devuelve_letra_v6 = 1
	ld de,00100h		;8de8
	add hl,de			;8deb
	ld (090d4h),hl		;8dec   ; devuelve_letra_v4 = HL+&arranque
	ld b,003h		;8def
	ld de,00004h		;8df1
	ld iy,09114h		;8df4   ; HL = HL+&arranque; DE = 4; BC = (3:(char)BC)
m_empieza_8DF8:
	ld a,(hl)			;8df8
	add hl,de			;8df9
	cp 0feh		;8dfa
	jr nz,m_empieza_8DF8		;8dfc   ; HL = HL+DE; if (*HL != 254) a 0x8DF8
	ld (iy+000h),l		;8dfe   ; (iy+000h) = (char)HL
	inc iy		;8e01
	ld (iy+000h),h		;8e03   ; (iy+000h) = hi(HL)
	inc iy		;8e06
	djnz m_empieza_8DF8		;8e08   ; si --B, a a 0x8DF8
	ld ix,090d8h		;8e0a   ; devuelve_letra_v7
	ld hl,090fch		;8e0e   ; Primer parametro de m_canal_a_cero: devuelve_letra_v10
	ld de,(09114h)		;8e11   ; Segundo parametro de m_canal_a_cero: devuelve_letra_v13
	ld c,000h		;8e15   ; Tercer parametro de m_canal_a_cero: 0
	call m_canal_a_cero		;8e17   ; m_canal_a_cero(devuelve_letra_v10, devuelve_letra_v13, 0)
	ld ix,090e4h		;8e1a   ; devuelve_letra_v8
	ld hl,09104h		;8e1e   ; Primer parametro de m_canal_a_cero: devuelve_letra_v11
	ld de,(09116h)		;8e21   ; Segundo parametro de m_canal_a_cero: devuelve_letra_v14
	ld c,001h		;8e25   ; Tercer parametro de m_canal_a_cero: 1
	call m_canal_a_cero		;8e27   ; m_canal_a_cero(devuelve_letra_v11, devuelve_letra_v14, 1)
	ld ix,090f0h		;8e2a   ; devuelve_letra_v9
	ld hl,0910ch		;8e2e   ; devuelve_letra_v12
	ld de,(09118h)		;8e31   ; devuelve_letra_v15
	ld c,002h		;8e35   ; sigue en m_canal_a_cero
m_canal_a_cero:
	ld (ix+001h),c		;8e37   ; (ix+001h) = C
	ld (ix+004h),l		;8e3a   ; (ix+004h) = (char)HL
	ld (ix+005h),h		;8e3d   ; (ix+005h) = hi(HL)
	ld (ix+002h),e		;8e40   ; (ix+002h) = (char)DE
	ld (ix+003h),d		;8e43   ; (ix+003h) = hi(DE)
	ld (ix+006h),030h		;8e46   ; (ix+006h) = 48
	xor a			;8e4a
	ld (ix+008h),a		;8e4b   ; (ix+008h) = 0
	ld (ix+00bh),a		;8e4e   ; (ix+00bh) = 0
	ld (ix+00ah),a		;8e51   ; (ix+00ah) = 0
	ld (ix+009h),a		;8e54   ; (ix+009h) = 0
	dec a			;8e57
	ld (ix+000h),a		;8e58   ; (ix+000h) = 255
	ld a,007h		;8e5b
	ld (ix+007h),a		;8e5d   ; (ix+007h) = 7
	ret			;8e60
m_paso:
	ld hl,090d7h		;8e61   ; devuelve_letra_v6
	dec (hl)			;8e64   ; devuelve_letra_v6 = devuelve_letra_v6-1
	jr nz,m_paso_8E80		;8e65   ; HL = devuelve_letra_v6; if ((devuelve_letra_v6-1)) a 0x8E80
	ld a,(090d6h)		;8e67   ; devuelve_letra_v5
	ld (hl),a			;8e6a   ; *HL = devuelve_letra_v5
	ld ix,090d8h		;8e6b   ; devuelve_letra_v7
	call m_paso_de_canal		;8e6f   ; m_paso_de_canal()
	ld ix,090e4h		;8e72   ; devuelve_letra_v8
	call m_paso_de_canal		;8e76   ; m_paso_de_canal()
	ld ix,090f0h		;8e79   ; devuelve_letra_v9
	call m_paso_de_canal		;8e7d   ; m_paso_de_canal()
m_paso_8E80:
	ld a,(090d8h)		;8e80   ; devuelve_letra_v7
	ld hl,090e4h		;8e83   ; devuelve_letra_v8
	or (hl)			;8e86
	ld hl,090f0h		;8e87   ; devuelve_letra_v9
	or (hl)			;8e8a
	ret			;8e8b   ; vuelve con (devuelve_letra_v7|devuelve_letra_v8)|devuelve_letra_v9
m_paso_de_canal:
	ld a,(ix+000h)		;8e8c
	or a			;8e8f
	ret z			;8e90   ; if (!(ix+000h)) vuelve
	ld a,(ix+00bh)		;8e91
	or a			;8e94
	jr z,m_paso_de_canal_8EA5		;8e95   ; if (!(ix+00bh)) a 0x8EA5
	dec (ix+00ah)		;8e97   ; *(ix+00ah) = (ix+00ah)-1
	dec (ix+00bh)		;8e9a   ; *(ix+00bh) = (ix+00bh)-1
	ret nz			;8e9d   ; if (((ix+00bh)-1)) vuelve
	ld a,(ix+00ah)		;8e9e
	and a			;8ea1
	jr z,m_paso_de_canal_8EC5		;8ea2   ; if (!(ix+00ah)) a 0x8EC5
	ret			;8ea4
m_paso_de_canal_8EA5:
	ld a,(ix+00ah)		;8ea5
	or a			;8ea8
	jr z,m_paso_de_canal_8EC5		;8ea9   ; if (!(ix+00ah)) a 0x8EC5
	dec (ix+00ah)		;8eab   ; *(ix+00ah) = (ix+00ah)-1
	jr z,m_paso_de_canal_8EC5		;8eae   ; if (!((ix+00ah)-1)) a 0x8EC5
	ld a,(ix+009h)		;8eb0
	and a			;8eb3
	ret nz			;8eb4   ; if ((ix+009h)) vuelve
	ld a,(ix+001h)		;8eb5
	add a,008h		;8eb8
	push af			;8eba
	call m_lee_psg		;8ebb   ; r1 = m_lee_psg()
	ld e,a			;8ebe
	pop af			;8ebf
	dec e			;8ec0
	jp p,m_escribe_psg		;8ec1   ; if (r1 >= (signo) 1) vuelve con m_escribe_psg()
	ret			;8ec4
m_paso_de_canal_8EC5:
	ld c,(ix+001h)		;8ec5   ; Primer parametro de m_calla_canal: (ix+001h)
	ld a,(ix+009h)		;8ec8
	and a			;8ecb
	call z,m_calla_canal		;8ecc   ; if (!(ix+009h)) m_calla_canal((ix+001h))
m_paso_de_canal_8ECF:
	ld l,(ix+002h)		;8ecf
	ld h,(ix+003h)		;8ed2
	push hl			;8ed5
	pop iy		;8ed6
	ld a,(hl)			;8ed8
	ld de,00004h		;8ed9
	add hl,de			;8edc
	ld (ix+002h),l		;8edd   ; (ix+002h) = (char)(((ix+003h):(ix+002h))+4)
	ld (ix+003h),h		;8ee0   ; (ix+003h) = hi(((ix+003h):(ix+002h))+4)
	cp 06dh		;8ee3
	jr c,m_nota		;8ee5   ; HL = ((ix+003h):(ix+002h))+4; DE = 4; A = *((ix+003h):(ix+002h)); if (*((ix+003h):(ix+002h)) < 109'm') a 0x8F02
	cp 0e2h		;8ee7
	jp z,m_articulacion		;8ee9   ; if (A == 226) a 0x8F6B
	cp 0fah		;8eec
	jp z,m_ignora		;8eee   ; if (A == 250) a 0x8F7A
	cp 0fbh		;8ef1
	jp z,m_cierra_repeticion		;8ef3   ; if (A == 251) a 0x8F94
	cp 0fch		;8ef6
	jp z,m_abre_repeticion		;8ef8   ; if (A == 252) a 0x8F80
	cp 0feh		;8efb
	jp z,m_paso_de_canal_8F66		;8efd   ; if (A == 254) a 0x8F66
	jr m_paso_de_canal_8ECF		;8f00   ; a 0x8ECF
m_nota:
	ld c,(ix+001h)		;8f02
	ld b,a			;8f05
	ld a,(iy+001h)		;8f06
	ld (ix+006h),a		;8f09   ; (ix+006h) = (iy+001h)
	ld a,(iy+002h)		;8f0c
	or a			;8f0f
	jr z,m_paso_de_canal_8F52		;8f10   ; BC = (A:(ix+001h)); if (!(iy+002h)) a 0x8F52
	ld a,(ix+008h)		;8f12
	add a,b			;8f15
	sub 018h		;8f16   ; Primer parametro de m_pon_nota: ((ix+008h)+hi(BC))-24
	call m_pon_nota		;8f18   ; m_pon_nota(((ix+008h)+hi(BC))-24, (char)BC)
	ld a,007h		;8f1b
	ld b,(ix+007h)		;8f1d
	cp b			;8f20
	jr z,m_paso_de_canal_8F48		;8f21   ; BC = ((ix+007h):(char)BC?); if (7 == (ix+007h)) a 0x8F48
	ld h,(ix+006h)		;8f23
	ld l,000h		;8f26
	srl h		;8f28
	rr l		;8f2a
	srl h		;8f2c
	rr l		;8f2e
	srl h		;8f30
	rr l		;8f32
	inc b			;8f34
	dec b			;8f35
	jr z,m_paso_de_canal_8F3D		;8f36   ; HL = (srl(srl(srl((ix+006h)))):rr(rr(rr(0)))); if (!hi(BC)) a 0x8F3D
	push hl			;8f38
	pop de			;8f39   ; DE = HL
m_paso_de_canal_8F3A:
	add hl,de			;8f3a
	djnz m_paso_de_canal_8F3A		;8f3b   ; HL = HL+DE; si --B, a a 0x8F3A
m_paso_de_canal_8F3D:
	ld (ix+00bh),h		;8f3d   ; (ix+00bh) = hi(HL)
	ld a,(ix+006h)		;8f40
	ld (ix+00ah),a		;8f43   ; (ix+00ah) = (ix+006h)
	jr m_paso_de_canal_8F51		;8f46   ; a 0x8F51
m_paso_de_canal_8F48:
	ld a,(ix+006h)		;8f48
	ld (ix+00bh),a		;8f4b   ; (ix+00bh) = (ix+006h)
	ld (ix+00ah),a		;8f4e   ; (ix+00ah) = (ix+006h)
m_paso_de_canal_8F51:
	ret			;8f51
m_paso_de_canal_8F52:
	ld c,(ix+001h)		;8f52   ; Primer parametro de m_calla_canal: (ix+001h)
	ld a,(ix+009h)		;8f55
	and a			;8f58
	call z,m_calla_canal		;8f59   ; if (!(ix+009h)) m_calla_canal((ix+001h))
	ld a,(ix+006h)		;8f5c
	ld (ix+00bh),a		;8f5f   ; (ix+00bh) = (ix+006h)
	ld (ix+00ah),a		;8f62   ; (ix+00ah) = (ix+006h)
	ret			;8f65
m_paso_de_canal_8F66:
	xor a			;8f66
	ld (ix+000h),a		;8f67   ; (ix+000h) = 0
	ret			;8f6a
m_articulacion:
	ld a,(iy+003h)		;8f6b   ; A = (iy+003h)
m_paso_de_canal_8F6E:
	sub 00ah		;8f6e
	jr nc,m_paso_de_canal_8F6E		;8f70   ; A = A-10; if (A >= 10) a 0x8F6E
	add a,00ah		;8f72
	ld (ix+007h),a		;8f74   ; (ix+007h) = A+10
	jp m_paso_de_canal_8ECF		;8f77   ; a 0x8ECF
m_ignora:
	ld a,(iy+001h)		;8f7a
	jp m_paso_de_canal_8ECF		;8f7d   ; a 0x8ECF
m_abre_repeticion:
	ex de,hl			;8f80
	ld l,(ix+004h)		;8f81
	ld h,(ix+005h)		;8f84
	ld (hl),e			;8f87
	inc hl			;8f88
	ld (hl),d			;8f89   ; *(int*)((ix+005h):(ix+004h)) = HL
	inc hl			;8f8a
	ld (ix+004h),l		;8f8b   ; (ix+004h) = (char)(((ix+005h):(ix+004h))+2)
	ld (ix+005h),h		;8f8e   ; (ix+005h) = hi(((ix+005h):(ix+004h))+2)
	jp m_paso_de_canal_8ECF		;8f91   ; a 0x8ECF
m_cierra_repeticion:
	ld a,(iy+002h)		;8f94
	or a			;8f97
	jr nz,m_paso_de_canal_8F9D		;8f98   ; A = (iy+002h); if ((iy+002h)) a 0x8F9D
	ld a,(iy+001h)		;8f9a   ; A = (iy+001h)
m_paso_de_canal_8F9D:
	dec a			;8f9d
	ld (iy+002h),a		;8f9e   ; (iy+002h) = A-1
	ld l,(ix+004h)		;8fa1
	ld h,(ix+005h)		;8fa4
	dec hl			;8fa7
	ld d,(hl)			;8fa8
	dec hl			;8fa9
	ld e,(hl)			;8faa
	or a			;8fab
	jr z,m_paso_de_canal_8FB7		;8fac   ; HL = ((ix+005h):(ix+004h))-2; DE = *(int*)(((ix+005h):(ix+004h))-2); if (!(A-1)) a 0x8FB7
	ld (ix+002h),e		;8fae   ; (ix+002h) = (char)DE
	ld (ix+003h),d		;8fb1   ; (ix+003h) = hi(DE)
	jp m_paso_de_canal_8ECF		;8fb4   ; a 0x8ECF
m_paso_de_canal_8FB7:
	ld (ix+004h),l		;8fb7   ; (ix+004h) = (char)HL
	ld (ix+005h),h		;8fba   ; (ix+005h) = hi(HL)
	jp m_paso_de_canal_8ECF		;8fbd   ; a 0x8ECF
m_calla_canal:
	ld a,c			;8fc0
	add a,008h		;8fc1
	ld e,000h		;8fc3
	jr m_escribe_psg		;8fc5   ; vuelve con m_escribe_psg()
m_pon_nota:
	add a,a			;8fc7
	ld l,a			;8fc8
	ld a,(ix+009h)		;8fc9
	and a			;8fcc
	ret nz			;8fcd   ; if ((ix+009h)) vuelve; L = A<<1; C = C
	ld h,000h		;8fce
	ld de,09012h		;8fd0   ; m_notas
	add hl,de			;8fd3
	ld a,c			;8fd4
	add a,a			;8fd5
	ld e,(hl)			;8fd6
	push af			;8fd7
	push hl			;8fd8
	call m_escribe_psg		;8fd9   ; m_escribe_psg()
	pop hl			;8fdc
	pop af			;8fdd
	inc hl			;8fde
	inc a			;8fdf
	ld e,(hl)			;8fe0
	push af			;8fe1
	call m_escribe_psg		;8fe2   ; m_escribe_psg()
	pop af			;8fe5
	dec a			;8fe6
	rrca			;8fe7
	add a,008h		;8fe8
	ld e,00ch		;8fea   ; sigue en m_escribe_psg
m_escribe_psg:
	push ix		;8fec
	ld ix,00093h		;8fee
	call m_llama_bios		;8ff2   ; r1 = m_llama_bios()
	pop ix		;8ff5
	ret			;8ff7
m_lee_psg:
	push ix		;8ff8
	ld ix,00096h		;8ffa
	call m_llama_bios		;8ffe   ; r1 = m_llama_bios()
	pop ix		;9001
	ret			;9003   ; vuelve con r1
m_llama_bios:
	push iy		;9004
	ld iy,(0fcc0h)		;9006
	call 0001ch		;900a   ; BIOS CALSLT - Executes inter-slot call | r1 = f001C()
	pop iy		;900d
	ret			;900f   ; vuelve con (char)r1
m_nada_1_ya:
	ret			;9010   ; vuelve con A
m_nada_2_ya:
	ret			;9011   ; vuelve con A

; ----------------------------------------------------------------------
; DATOS m_notas: El periodo de cada nota del PSG
;   0x9012..0x90d0  (190 bytes)
DATA_m_notas:
	defw 00c9ch,00be7h,00b3ch,00a9bh,00a02h,00973h,008ebh,0086bh,007f2h,00780h,00714h,006afh	; 9012
	defw 0064eh,005f4h,0059eh,0054eh,00501h,004bah,00476h,00436h,003f9h,003c0h,0038ah,00357h	; 902a
	defw 00327h,002fah,002cfh,002a7h,00281h,0025dh,0023bh,0021bh,001fdh,001e0h,001c5h,001ach	; 9042
	defw 00194h,0017dh,00168h,00153h,00140h,0012eh,0011dh,0010dh,000feh,000f0h,000e3h,000d6h	; 905a
	defw 000cah,000beh,000b4h,000aah,000a0h,00097h,0008fh,00087h,0007fh,00078h,00071h,0006bh	; 9072
	defw 00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h,00040h,0003ch,00039h,00035h	; 908a
	defw 00032h,00030h,0002dh,0002ah,00028h,00026h,00024h,00022h,00020h,0001eh,0001ch,0001bh	; 90a2
	defw 00019h,00018h,00016h,00015h,00014h,00013h,00012h,00011h,00010h,0000fh,0000eh	; 90ba

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v1: Variable de devuelve_letra
;   0x90d0..0x90d1  (1 bytes)
DATA_devuelve_letra_v1:
	defb 0ffh	; 90d0

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v2: Variable de devuelve_letra
;   0x90d1..0x90d2  (1 bytes)
DATA_devuelve_letra_v2:
	defb 000h	; 90d1

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v3: Variable de devuelve_letra
;   0x90d2..0x90d4  (2 bytes)
DATA_devuelve_letra_v3:
	defb 000h,000h	; 90d2

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v4: Variable de devuelve_letra
;   0x90d4..0x90d6  (2 bytes)
DATA_devuelve_letra_v4:
	defb 000h,000h	; 90d4

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v5: Variable de devuelve_letra
;   0x90d6..0x90d7  (1 bytes)
DATA_devuelve_letra_v5:
	defb 000h	; 90d6

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v6: Variable de devuelve_letra
;   0x90d7..0x90d8  (1 bytes)
DATA_devuelve_letra_v6:
	defb 000h	; 90d7

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v7: Datos de devuelve_letra
;   0x90d8..0x90e4  (12 bytes)
DATA_devuelve_letra_v7:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90d8  ............

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v8: Datos de devuelve_letra
;   0x90e4..0x90f0  (12 bytes)
DATA_devuelve_letra_v8:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90e4  ............

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v9: Datos de devuelve_letra
;   0x90f0..0x90fc  (12 bytes)
DATA_devuelve_letra_v9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90f0  ............

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v10: Datos de devuelve_letra
;   0x90fc..0x9104  (8 bytes)
DATA_devuelve_letra_v10:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 90fc  ........

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v11: Datos de devuelve_letra
;   0x9104..0x910c  (8 bytes)
DATA_devuelve_letra_v11:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9104  ........

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v12: Datos de devuelve_letra
;   0x910c..0x9114  (8 bytes)
DATA_devuelve_letra_v12:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 910c  ........

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v13: Variable de devuelve_letra
;   0x9114..0x9116  (2 bytes)
DATA_devuelve_letra_v13:
	defb 000h,000h	; 9114

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v14: Variable de devuelve_letra
;   0x9116..0x9118  (2 bytes)
DATA_devuelve_letra_v14:
	defb 000h,000h	; 9116

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v15: Variable de devuelve_letra
;   0x9118..0x911a  (2 bytes)
DATA_devuelve_letra_v15:
	defb 000h,000h	; 9118

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v16: Variable de devuelve_letra
;   0x911a..0x911c  (2 bytes)
DATA_devuelve_letra_v16:
	defb 000h,000h	; 911a

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v17: Datos de devuelve_letra
;   0x911c..0x921c  (256 bytes)
DATA_devuelve_letra_v17:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 911c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 912c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 913c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 914c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 915c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 916c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 917c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 918c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 919c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 920c  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v18: Variable de devuelve_letra
;   0x921c..0x921d  (1 bytes)
DATA_devuelve_letra_v18:
	defb 000h	; 921c

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v19: Datos de devuelve_letra
;   0x921d..0x923b  (30 bytes)
DATA_devuelve_letra_v19:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 921d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 922d  ..............

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v20: Datos de devuelve_letra
;   0x923b..0x9248  (13 bytes)
DATA_devuelve_letra_v20:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 923b  .............

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v21: Datos de devuelve_letra
;   0x9248..0x9259  (17 bytes)
DATA_devuelve_letra_v21:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9248  ................
	defb 000h	; 9258

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v22: Variable de devuelve_letra
;   0x9259..0x925c  (3 bytes)
DATA_devuelve_letra_v22:
	defb 000h,000h,000h	; 9259

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v23: Variable de devuelve_letra
;   0x925c..0x925d  (1 bytes)
DATA_devuelve_letra_v23:
	defb 000h	; 925c

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v24: Variable de devuelve_letra
;   0x925d..0x925f  (2 bytes)
DATA_devuelve_letra_v24:
	defb 000h,000h	; 925d

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v25: Variable de devuelve_letra
;   0x925f..0x9261  (2 bytes)
DATA_devuelve_letra_v25:
	defb 000h,000h	; 925f

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v26: Datos de devuelve_letra
;   0x9261..0x9275  (20 bytes)
DATA_devuelve_letra_v26:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9261  ................
	defb 000h,000h,000h,000h	; 9271

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v27: Variable de devuelve_letra
;   0x9275..0x9277  (2 bytes)
DATA_devuelve_letra_v27:
	defb 000h,000h	; 9275

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v28: Datos de devuelve_letra
;   0x9277..0x9377  (256 bytes)
DATA_devuelve_letra_v28:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9277  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9287  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9297  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9307  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9317  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9327  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9337  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9347  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9357  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9367  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v29: Datos de devuelve_letra
;   0x9377..0x93f7  (128 bytes)
DATA_devuelve_letra_v29:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9377  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9387  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9397  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93e7  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v30: Variable de devuelve_letra
;   0x93f7..0x93f8  (1 bytes)
DATA_devuelve_letra_v30:
	defb 000h	; 93f7

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v31: Variable de devuelve_letra
;   0x93f8..0x93f9  (1 bytes)
DATA_devuelve_letra_v31:
	defb 000h	; 93f8

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v32: Variable de devuelve_letra
;   0x93f9..0x93fb  (2 bytes)
DATA_devuelve_letra_v32:
	defb 000h,000h	; 93f9

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v33: Datos de devuelve_letra
;   0x93fb..0x943b  (64 bytes)
DATA_devuelve_letra_v33:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 940b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 941b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 942b  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v34: Variable de devuelve_letra
;   0x943b..0x943d  (2 bytes)
DATA_devuelve_letra_v34:
	defb 000h,000h	; 943b

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v35: Variable de devuelve_letra
;   0x943d..0x943f  (2 bytes)
DATA_devuelve_letra_v35:
	defb 059h,092h	; 943d

; ======================================================================
; CODIGO 0x943f..0x9596  (343 bytes)
; ======================================================================


devuelve_letra:		; De la biblioteca de MSX-C: lee la linea de ordenes
	ld hl,(0943dh)		;943f   ; devuelve_letra_v35
	ld (hl),a			;9442   ; *devuelve_letra_v35 = A
	inc hl			;9443
	ld (0943dh),hl		;9444   ; devuelve_letra_v35++
	ret			;9447
lee_letra_de_la_linea:
	ld de,09259h		;9448   ; devuelve_letra_v22
	ld hl,(0943dh)		;944b   ; devuelve_letra_v35
	ld a,e			;944e
	sub l			;944f
	ld a,d			;9450
	sbc a,h			;9451
	jp nc,lee_letra_de_la_linea_945E		;9452   ; if (devuelve_letra_v35 <= devuelve_letra_v22) a 0x945E
	ld hl,(0943dh)		;9455   ; devuelve_letra_v35
	dec hl			;9458
	ld (0943dh),hl		;9459   ; devuelve_letra_v35--
	ld a,(hl)			;945c
	ret			;945d   ; vuelve con *(devuelve_letra_v35-1)
lee_letra_de_la_linea_945E:
	ld hl,(0943bh)		;945e   ; devuelve_letra_v34
	ld a,l			;9461
	or h			;9462
	jp nz,lee_letra_de_la_linea_947F		;9463   ; if (devuelve_letra_v34 != 0) a 0x947F
	ld e,03eh		;9466
	ld a,002h		;9468   ; Funcion de MSX-DOS: 2
	call bdos		;946a   ; bdos(2)
	ld de,000ffh		;946d   ; Segundo parametro de lee_del_teclado: 255
	ld hl,0911ch		;9470   ; Primer parametro de lee_del_teclado: devuelve_letra_v17
	ld (0943bh),hl		;9473   ; devuelve_letra_v34 = devuelve_letra_v17
	call lee_del_teclado		;9476   ; lee_del_teclado(devuelve_letra_v17, 255)
	ld de,0911ch		;9479   ; devuelve_letra_v17
	add hl,de			;947c
	ld (hl),000h		;947d   ; devuelve_letra_v17[r2] = 0
lee_letra_de_la_linea_947F:
	ld hl,(0943bh)		;947f   ; devuelve_letra_v34
	ld a,(hl)			;9482
	inc hl			;9483
	ld (0943bh),hl		;9484   ; devuelve_letra_v34++
	cp 00dh		;9487
	jp z,lee_letra_de_la_linea_947F		;9489   ; A = *devuelve_letra_v34; if (*devuelve_letra_v34 == 13) a 0x947F
	or a			;948c
	jp z,lee_letra_de_la_linea_9493		;948d   ; if (!A) a 0x9493
	cp 00ah		;9490
	ret nz			;9492   ; if (A != 10) vuelve con A
lee_letra_de_la_linea_9493:
	ld a,00ah		;9493
	ld hl,00000h		;9495
	ld (0943bh),hl		;9498   ; devuelve_letra_v34 = 0
	ret			;949b   ; vuelve con 10
salta_blancos:
	call lee_letra_de_la_linea		;949c   ; r1 = lee_letra_de_la_linea()
	cp 020h		;949f
	jp z,salta_blancos		;94a1   ; A = r1; if (r1 == 32) a 0x949C
	cp 009h		;94a4
	jp z,salta_blancos		;94a6   ; if (A == 9) a 0x949C
	ret			;94a9   ; vuelve con A
lee_palabra:
	push hl			;94aa
	ld (0925dh),hl		;94ab   ; devuelve_letra_v24 = HL
	call salta_blancos		;94ae   ; r1 = salta_blancos()
	ld l,a			;94b1
	xor a			;94b2
	ld (0925ch),a		;94b3   ; devuelve_letra_v23 = 0; s0 = HL; L = r1
lee_palabra_94B6:
	ld a,(0925ch)		;94b6   ; devuelve_letra_v23
	or a			;94b9
	jp nz,lee_palabra_94CF		;94ba   ; if (devuelve_letra_v23) a 0x94CF
	ld a,l			;94bd
	cp 020h		;94be
	jp z,lee_palabra_956F		;94c0   ; if ((char)HL == 32) a 0x956F
	ld a,l			;94c3
	cp 009h		;94c4
	jp z,lee_palabra_956F		;94c6   ; if ((char)HL == 9) a 0x956F
	ld a,l			;94c9
	cp 00ah		;94ca
	jp z,lee_palabra_956F		;94cc   ; if ((char)HL == 10) a 0x956F
lee_palabra_94CF:
	ld a,l			;94cf
	cp 022h		;94d0
	jp nz,lee_palabra_94E8		;94d2   ; if ((char)HL != 34'"') a 0x94E8
	ld a,(0925ch)		;94d5   ; devuelve_letra_v23
	or a			;94d8
	jp nz,lee_palabra_94E1		;94d9   ; if (devuelve_letra_v23) a 0x94E1
	ld a,001h		;94dc
	jp lee_palabra_94E2		;94de   ; A = 1; a 0x94E2
lee_palabra_94E1:
	xor a			;94e1   ; A = 0
lee_palabra_94E2:
	ld (0925ch),a		;94e2   ; devuelve_letra_v23 = A
	jp lee_palabra_9568		;94e5   ; a 0x9568
lee_palabra_94E8:
	ld a,l			;94e8
	cp 027h		;94e9
	jp nz,lee_palabra_9503		;94eb   ; if ((char)HL != 39''') a 0x9503
lee_palabra_94EE:
	call lee_letra_de_la_linea		;94ee   ; r2 = lee_letra_de_la_linea()
	ld l,a			;94f1
	cp 027h		;94f2
	jp z,lee_palabra_9568		;94f4   ; L = r2; if (r2 == 39''') a 0x9568
	ld a,l			;94f7
	ld hl,(0925dh)		;94f8   ; devuelve_letra_v24
	ld (hl),a			;94fb   ; *devuelve_letra_v24 = (char)HL
	inc hl			;94fc
	ld (0925dh),hl		;94fd   ; devuelve_letra_v24++
	jp lee_palabra_94EE		;9500   ; a 0x94EE
lee_palabra_9503:
	ld a,l			;9503
	cp 05ch		;9504
	jp nz,lee_palabra_9538		;9506   ; if ((char)HL != 92'\') a 0x9538
	call lee_letra_de_la_linea		;9509   ; r3 = lee_letra_de_la_linea()
	ld l,a			;950c
	cp 00ah		;950d
	jp z,lee_palabra_9568		;950f   ; L = r3; if (r3 == 10) a 0x9568
	ld a,l			;9512
	or 020h		;9513
	cp 06eh		;9515
	jp nz,lee_palabra_951F		;9517   ; if (((char)HL|32) != 110'n') a 0x951F
	ld a,00ah		;951a
	jp lee_palabra_952D		;951c   ; A = 10; a 0x952D
lee_palabra_951F:
	ld a,l			;951f
	or 020h		;9520
	cp 074h		;9522
	jp nz,lee_palabra_952C		;9524   ; if (((char)HL|32) != 116't') a 0x952C
	ld a,009h		;9527
	jp lee_palabra_952D		;9529   ; A = 9; a 0x952D
lee_palabra_952C:
	ld a,l			;952c   ; A = (char)HL
lee_palabra_952D:
	ld hl,(0925dh)		;952d   ; devuelve_letra_v24
	ld (hl),a			;9530   ; *devuelve_letra_v24 = A
	inc hl			;9531
	ld (0925dh),hl		;9532   ; devuelve_letra_v24++
	jp lee_palabra_9568		;9535   ; a 0x9568
lee_palabra_9538:
	ld a,(0925ch)		;9538   ; devuelve_letra_v23
	or a			;953b
	jp nz,lee_palabra_955F		;953c   ; if (devuelve_letra_v23) a 0x955F
	ld a,l			;953f
	cp 02ah		;9540
	jp z,lee_palabra_9551		;9542   ; if ((char)HL == 42'*') a 0x9551
	ld a,l			;9545
	cp 03fh		;9546
	jp z,lee_palabra_9551		;9548   ; if ((char)HL == 63'?') a 0x9551
	ld a,l			;954b
	cp 05bh		;954c
	jp nz,lee_palabra_955F		;954e   ; if ((char)HL != 91'[') a 0x955F
lee_palabra_9551:
	ld a,l			;9551
	or 080h		;9552
	ld hl,(0925dh)		;9554   ; devuelve_letra_v24
	ld (hl),a			;9557   ; *devuelve_letra_v24 = (char)HL|128
	inc hl			;9558
	ld (0925dh),hl		;9559   ; devuelve_letra_v24++
	jp lee_palabra_9568		;955c   ; a 0x9568
lee_palabra_955F:
	ld a,l			;955f
	ld hl,(0925dh)		;9560   ; devuelve_letra_v24
	ld (hl),a			;9563   ; *devuelve_letra_v24 = (char)HL
	inc hl			;9564
	ld (0925dh),hl		;9565   ; devuelve_letra_v24++
lee_palabra_9568:
	call lee_letra_de_la_linea		;9568   ; r4 = lee_letra_de_la_linea()
	ld l,a			;956b
	jp lee_palabra_94B6		;956c   ; L = r4; a 0x94B6
lee_palabra_956F:
	ld a,l			;956f   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;9570   ; r5 = devuelve_letra((char)HL)
	ld hl,(0925dh)		;9573   ; devuelve_letra_v24
	ld (hl),000h		;9576   ; *devuelve_letra_v24 = 0
	pop hl			;9578
	ret			;9579
sin_unidad:
	ld (0925fh),hl		;957a   ; devuelve_letra_v25 = HL
	ld a,(hl)			;957d
	or a			;957e
	jp z,sin_unidad_9592		;957f   ; if (!*HL) a 0x9592
	ld hl,(0925fh)		;9582   ; devuelve_letra_v25
	inc hl			;9585
	ld a,(hl)			;9586
	cp 03ah		;9587
	jp nz,sin_unidad_9592		;9589   ; if (*(devuelve_letra_v25+1) != 58':') a 0x9592
	ld hl,(0925fh)		;958c   ; devuelve_letra_v25
	inc hl			;958f
	inc hl			;9590
	ret			;9591   ; vuelve con devuelve_letra_v25+2
sin_unidad_9592:
	ld hl,(0925fh)		;9592   ; devuelve_letra_v25
	ret			;9595   ; vuelve con devuelve_letra_v25

; ----------------------------------------------------------------------
; DATOS _exit_v1: Variable de _exit
;   0x9596..0x9597  (1 bytes)
DATA__exit_v1:
	defb 03ch	; 9596

; ----------------------------------------------------------------------
; DATOS _exit_v2: Datos de _exit
;   0x9597..0x95a0  (9 bytes)
DATA__exit_v2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9597  .........

; ======================================================================
; CODIGO 0x95a0..0x9672  (210 bytes)
; ======================================================================


_exit:		; exit() de MSX-C, con las tuberias de la linea de ordenes
	push hl			;95a0
	call cierra_todo		;95a1   ; cierra_todo()
	ld bc,00000h		;95a4   ; s0 = HL; BC = 0
_exit_95A7:
	ld a,c			;95a7
	sub 020h		;95a8
	ld a,b			;95aa
	sbc a,000h		;95ab
	jp nc,_exit_95D3		;95ad   ; if (BC >= 32) a 0x95D3
	push bc			;95b0
	ld l,c			;95b1
	ld h,b			;95b2
	add hl,hl			;95b3
	ld de,093fbh		;95b4   ; devuelve_letra_v33
	add hl,de			;95b7
	ld a,(hl)			;95b8
	inc hl			;95b9
	or (hl)			;95ba
	jp z,_exit_95CE		;95bb   ; s1 = BC; DE = devuelve_letra_v33; if (devuelve_letra_v33[BC] == 0) a 0x95CE
	ld hl,_exit_95CE		;95be
	push hl			;95c1
	ld l,c			;95c2
	ld h,b			;95c3
	add hl,hl			;95c4
	ld de,093fbh		;95c5   ; devuelve_letra_v33
	add hl,de			;95c8
	ld e,(hl)			;95c9
	inc hl			;95ca
	ld d,(hl)			;95cb
	push de			;95cc
	ret			;95cd
_exit_95CE:
	pop bc			;95ce
	inc bc			;95cf
	jp _exit_95A7		;95d0   ; BC = s1+1; a 0x95A7
_exit_95D3:
	pop hl			;95d3
	ld a,l			;95d4
	or h			;95d5
	jp z,_exit_95E2		;95d6   ; if (s0 == 0) a 0x95E2
	ld hl,09674h		;95d9   ; Primer parametro de unlink: txt_9674
	call unlink		;95dc   ; r2 = unlink(txt_9674, DE)
	jp _exit_966E		;95df   ; a 0x966E
_exit_95E2:
	ld hl,(0943bh)		;95e2   ; HL = devuelve_letra_v34
_exit_95E5:
	ld a,(hl)			;95e5
	or a			;95e6
	jp z,_exit_95FA		;95e7   ; if (!*HL) a 0x95FA
	ld a,(hl)			;95ea
	cp 00dh		;95eb
	jp z,_exit_95FA		;95ed   ; if (*HL == 13) a 0x95FA
	ld a,(hl)			;95f0
	cp 00ah		;95f1
	jp z,_exit_95FA		;95f3   ; if (*HL == 10) a 0x95FA
	inc hl			;95f6
	jp _exit_95E5		;95f7   ; HL = HL+1; a 0x95E5
_exit_95FA:
	xor a			;95fa
	ld (hl),a			;95fb   ; *HL = 0
	ld hl,0921dh		;95fc   ; Primer parametro de sin_unidad: devuelve_letra_v19
	call sin_unidad		;95ff   ; r3 = sin_unidad(devuelve_letra_v19)
	ld a,(hl)			;9602
	cp 07ch		;9603
	jp nz,_exit_960E		;9605   ; if (*r3 != 124'|') a 0x960E
	ld hl,0921dh		;9608   ; Primer parametro de unlink: devuelve_letra_v19
	call unlink		;960b   ; unlink(devuelve_letra_v19, DE)
_exit_960E:
	ld a,(0921ch)		;960e   ; devuelve_letra_v18
	cp 03bh		;9611
	jp nz,_exit_962E		;9613   ; if (devuelve_letra_v18 != 59';') a 0x962E
	ld hl,09261h		;9616   ; Primer parametro de lee_palabra: devuelve_letra_v26
	call lee_palabra		;9619   ; lee_palabra(devuelve_letra_v26)
	ld hl,00000h		;961c
	push hl			;961f   ; Tercer parametro de execl: 0
	ld hl,(0943bh)		;9620   ; devuelve_letra_v34
	push hl			;9623   ; Segundo parametro de execl: devuelve_letra_v34
	ld hl,09261h		;9624   ; devuelve_letra_v26
	push hl			;9627   ; Primer parametro de execl: devuelve_letra_v26
	call execl		;9628   ; execl(devuelve_letra_v26, devuelve_letra_v34, 0)
	pop bc			;962b   ; Fuera de la pila: un parametro
	pop bc			;962c   ; Fuera de la pila: un parametro
	pop bc			;962d   ; Fuera de la pila: un parametro
_exit_962E:
	ld a,(0921ch)		;962e   ; devuelve_letra_v18
	cp 07ch		;9631
	jp nz,_exit_966E		;9633   ; if (devuelve_letra_v18 != 124'|') a 0x966E
	ld hl,09261h		;9636   ; Primer parametro de lee_palabra: devuelve_letra_v26
	call lee_palabra		;9639   ; lee_palabra(devuelve_letra_v26)
	ld de,09672h		;963c   ; Segundo parametro de rename: aborta_v1
	ld hl,0923bh		;963f   ; Primer parametro de rename: devuelve_letra_v20
	call rename		;9642   ; rename(devuelve_letra_v20, aborta_v1)
	ld hl,0923bh		;9645   ; Primer parametro de sin_unidad: devuelve_letra_v20
	call sin_unidad		;9648   ; sin_unidad(devuelve_letra_v20)
	inc hl			;964b
	ld (hl),000h		;964c   ; *(r9+1) = 0
	ld de,0923bh		;964e   ; De donde: devuelve_letra_v20
	ld hl,09597h		;9651   ; A donde: _exit_v2
	call strcpy		;9654   ; strcpy(_exit_v2, devuelve_letra_v20)
	ld hl,00000h		;9657
	push hl			;965a   ; Cuarto parametro de execl: 0
	ld hl,(0943bh)		;965b   ; devuelve_letra_v34
	push hl			;965e   ; Tercer parametro de execl: devuelve_letra_v34
	ld hl,09596h		;965f   ; _exit_v1
	push hl			;9662   ; Segundo parametro de execl: _exit_v1
	ld hl,09261h		;9663   ; devuelve_letra_v26
	push hl			;9666   ; Primer parametro de execl: devuelve_letra_v26
	call execl		;9667   ; execl(devuelve_letra_v26, _exit_v1, devuelve_letra_v34, 0)
	pop bc			;966a   ; Fuera de la pila: un parametro
	pop bc			;966b   ; Fuera de la pila: un parametro
	pop bc			;966c   ; Fuera de la pila: un parametro
	pop bc			;966d   ; Fuera de la pila: un parametro
_exit_966E:
	xor a			;966e
	jp bdos		;966f   ; vuelve con bdos(0)

; ----------------------------------------------------------------------
; DATOS aborta_v1: Variable de aborta
;   0x9672..0x9674  (2 bytes)
DATA_aborta_v1:
	defb 07ch,000h	; 9672

; ----------------------------------------------------------------------
; DATOS txt_9674: "a:$$$.sub"
;   0x9674..0x967e  (10 bytes)
DATA_txt_9674:
	defb 061h,03ah,024h,024h,024h,02eh,073h,075h,062h,000h	; 9674  a:$$$.sub.

; ======================================================================
; CODIGO 0x967e..0x96b9  (59 bytes)
; ======================================================================


aborta:
	ld hl,00001h		;967e
	jp _exit		;9681   ; vuelve con _exit(1)
al_acabar:
	ld (09275h),hl		;9684   ; devuelve_letra_v27 = HL
	ld bc,00000h		;9687   ; BC = 0
al_acabar_968A:
	ld a,c			;968a
	sub 020h		;968b
	ld a,b			;968d
	sbc a,000h		;968e
	jp nc,al_acabar_96B5		;9690   ; if (BC >= 32) a 0x96B5
	ld l,c			;9693
	ld h,b			;9694
	add hl,hl			;9695
	ld de,093fbh		;9696   ; devuelve_letra_v33
	add hl,de			;9699
	ld a,(hl)			;969a
	inc hl			;969b
	or (hl)			;969c
	jp nz,al_acabar_96B1		;969d   ; if (devuelve_letra_v33[BC] != 0) a 0x96B1
	ld hl,(09275h)		;96a0   ; devuelve_letra_v27
	push hl			;96a3
	ld l,c			;96a4
	ld h,b			;96a5
	add hl,hl			;96a6
	ld de,093fbh		;96a7   ; devuelve_letra_v33
	add hl,de			;96aa
	pop de			;96ab
	ld (hl),e			;96ac
	inc hl			;96ad
	ld (hl),d			;96ae   ; devuelve_letra_v33[BC] = devuelve_letra_v27
	ex de,hl			;96af
	ret			;96b0
al_acabar_96B1:
	inc bc			;96b1
	jp al_acabar_968A		;96b2   ; BC = BC+1; a 0x968A
al_acabar_96B5:
	ld hl,00000h		;96b5
	ret			;96b8

; ----------------------------------------------------------------------
; DATOS txt_96B9: "_:|out"
;   0x96b9..0x96c0  (7 bytes)
DATA_txt_96B9:
	defb 05fh,03ah,07ch,06fh,075h,074h,000h	; 96b9

; ======================================================================
; CODIGO 0x96c0..0x982f  (367 bytes)
; ======================================================================


_main:		; Prepara argc y argv, abre la entrada y la salida y llama a principal
	push hl			;96c0
	ld de,0986eh		;96c1   ; De donde: txt_986E
	ld hl,0921dh		;96c4   ; A donde: devuelve_letra_v19
	call strcpy		;96c7   ; r1 = strcpy(devuelve_letra_v19, txt_986E)
	ex de,hl			;96ca
	ld hl,0923bh		;96cb   ; A donde: devuelve_letra_v20
	call strcpy		;96ce   ; strcpy(devuelve_letra_v20, r1)
	ld bc,0abf6h		;96d1   ; Tercer parametro de freopen: free_v5
	ld de,0986ch		;96d4   ; Segundo parametro de freopen: compara_cadenas_indirecto_v3
	ld hl,0923bh		;96d7   ; Primer parametro de freopen: devuelve_letra_v20
	call freopen		;96da   ; r3 = freopen(devuelve_letra_v20, compara_cadenas_indirecto_v3, free_v5)
	ld a,l			;96dd
	or h			;96de
	jp nz,_main_96EC		;96df   ; s0 = HL; if (r3 != 0) a 0x96EC
	ld hl,09859h		;96e2   ; Primer parametro de mensaje_de_error: txt_9859
	call mensaje_de_error		;96e5   ; mensaje_de_error(txt_9859)
	xor a			;96e8   ; Funcion de MSX-DOS: 0
	call bdos		;96e9   ; bdos(0)
_main_96EC:
	ld a,077h		;96ec
	ld (093f7h),a		;96ee   ; devuelve_letra_v30 = 119
	xor a			;96f1
	ld (093f8h),a		;96f2   ; devuelve_letra_v31 = 0
	ld hl,00000h		;96f5
	ld (093f9h),hl		;96f8   ; devuelve_letra_v32 = 0
	inc hl			;96fb
	ld (093f9h),hl		;96fc   ; devuelve_letra_v32 = 1
	add hl,hl			;96ff
	ld de,09275h		;9700   ; devuelve_letra_v27
	add hl,de			;9703
	ld de,09858h		;9704   ; compara_cadenas_indirecto_v2
	ld (hl),e			;9707
	inc hl			;9708
	ld (hl),d			;9709   ; devuelve_letra_v28 = compara_cadenas_indirecto_v2
	pop hl			;970a
	ld (0943bh),hl		;970b   ; devuelve_letra_v34 = s0
_main_970E:
	call salta_blancos		;970e   ; r6 = salta_blancos()
	ld l,a			;9711
	cp 00ah		;9712
	jp z,_main_97A0		;9714   ; L = r6; if (r6 == 10) a 0x97A0
	ld a,l			;9717
	cp 03bh		;9718
	jp z,_main_97A0		;971a   ; if ((char)HL == 59';') a 0x97A0
	ld a,l			;971d
	cp 07ch		;971e
	jp z,_main_97A0		;9720   ; if ((char)HL == 124'|') a 0x97A0
	ld a,l			;9723
	cp 03ch		;9724
	jp nz,_main_9732		;9726   ; if ((char)HL != 60'<') a 0x9732
	ld hl,0921dh		;9729   ; Primer parametro de lee_palabra: devuelve_letra_v19
	call lee_palabra		;972c   ; r7 = lee_palabra(devuelve_letra_v19)
	jp _main_970E		;972f   ; a 0x970E
_main_9732:
	ld a,l			;9732
	cp 03eh		;9733
	jp nz,_main_975B		;9735   ; if ((char)HL != 62'>') a 0x975B
	call lee_letra_de_la_linea		;9738   ; r8 = lee_letra_de_la_linea()
	ld l,a			;973b
	cp 03eh		;973c
	jp nz,_main_9749		;973e   ; L = r8; if (r8 != 62'>') a 0x9749
	ld a,061h		;9741
	ld (093f7h),a		;9743   ; devuelve_letra_v30 = 97
	jp _main_9752		;9746   ; a 0x9752
_main_9749:
	ld a,l			;9749   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;974a   ; devuelve_letra((char)HL)
	ld a,077h		;974d
	ld (093f7h),a		;974f   ; devuelve_letra_v30 = 119
_main_9752:
	ld hl,0923bh		;9752   ; Primer parametro de lee_palabra: devuelve_letra_v20
	call lee_palabra		;9755   ; r10 = lee_palabra(devuelve_letra_v20)
	jp _main_970E		;9758   ; a 0x970E
_main_975B:
	ld a,l			;975b   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;975c   ; devuelve_letra((char)HL)
	ld hl,09377h		;975f   ; Primer parametro de lee_palabra: devuelve_letra_v29
	call lee_palabra		;9762   ; lee_palabra(devuelve_letra_v29)
	ld hl,(093f9h)		;9765   ; devuelve_letra_v32
	add hl,hl			;9768
	ld de,09277h		;9769   ; devuelve_letra_v28
	add hl,de			;976c
	ld c,l			;976d   ; Tercer parametro de expande_comodines: devuelve_letra_v28+devuelve_letra_v32*2
	ld b,h			;976e
	ld de,00080h		;976f
	ld hl,(093f9h)		;9772   ; devuelve_letra_v32
	ld a,e			;9775
	sub l			;9776
	ld e,a			;9777   ; Segundo parametro de expande_comodines: 128-devuelve_letra_v32
	ld a,d			;9778
	sbc a,h			;9779
	ld d,a			;977a
	ld hl,09377h		;977b   ; Primer parametro de expande_comodines: devuelve_letra_v29
	call expande_comodines		;977e   ; r13 = expande_comodines(devuelve_letra_v29, 128-devuelve_letra_v32, devuelve_letra_v28+devuelve_letra_v32*2)
	ex de,hl			;9781
	ld a,e			;9782
	and d			;9783
	inc a			;9784
	jp nz,_main_9796		;9785   ; DE = r13; if (DE != -1) a 0x9796
	push de			;9788
	ld hl,0984bh		;9789   ; Primer parametro de mensaje_de_error: txt_984B
	call mensaje_de_error		;978c   ; mensaje_de_error(txt_984B)
	ld hl,00001h		;978f   ; Primer parametro de _exit: 1
	call _exit		;9792   ; _exit(1)
	pop de			;9795
_main_9796:
	ld hl,(093f9h)		;9796   ; devuelve_letra_v32
	add hl,de			;9799
	ld (093f9h),hl		;979a   ; devuelve_letra_v32 += DE
	jp _main_970E		;979d   ; a 0x970E
_main_97A0:
	ld a,l			;97a0
	ld (0921ch),a		;97a1   ; devuelve_letra_v18 = (char)HL
	ld a,l			;97a4
	cp 07ch		;97a5
	jp nz,_main_97DA		;97a7   ; if ((char)HL != 124'|') a 0x97DA
	call lee_letra_de_la_linea		;97aa   ; r16 = lee_letra_de_la_linea()
	ld l,a			;97ad
	or 020h		;97ae
	cp 061h		;97b0
	jp c,_main_97CD		;97b2   ; L = r16; if ((r16|32) < 97'a') a 0x97CD
	ld a,l			;97b5
	or 020h		;97b6
	cp 071h		;97b8
	jp nc,_main_97CD		;97ba   ; if (((char)HL|32) >= 113'q') a 0x97CD
	ld a,l			;97bd
	ld (096b9h),a		;97be   ; txt_96B9 = (char)HL
	ld de,096b9h		;97c1   ; De donde: txt_96B9
	ld hl,0923bh		;97c4   ; A donde: devuelve_letra_v20
	call strcpy		;97c7   ; r17 = strcpy(devuelve_letra_v20, txt_96B9)
	jp _main_97DA		;97ca   ; a 0x97DA
_main_97CD:
	ld a,l			;97cd   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;97ce   ; devuelve_letra((char)HL)
	ld de,096bbh		;97d1   ; De donde: "|out"
	ld hl,0923bh		;97d4   ; A donde: devuelve_letra_v20
	call strcpy		;97d7   ; strcpy(devuelve_letra_v20, "|out")
_main_97DA:
	ld bc,0abd8h		;97da   ; Tercer parametro de freopen: free_v3
	ld de,09849h		;97dd   ; Segundo parametro de freopen: compara_cadenas_indirecto_v1
	ld hl,0921dh		;97e0   ; Primer parametro de freopen: devuelve_letra_v19
	call freopen		;97e3   ; r20 = freopen(devuelve_letra_v19, compara_cadenas_indirecto_v1, free_v3)
	ld a,l			;97e6
	or h			;97e7
	jp nz,_main_97FD		;97e8   ; if (r20 != 0) a 0x97FD
	ld hl,0983ch		;97eb   ; Primer parametro de mensaje_de_error: txt_983C
	call mensaje_de_error		;97ee   ; mensaje_de_error(txt_983C)
	ld hl,0921dh		;97f1   ; Primer parametro de mensaje_de_error: devuelve_letra_v19
	call mensaje_de_error		;97f4   ; mensaje_de_error(devuelve_letra_v19)
	ld hl,00001h		;97f7   ; Primer parametro de _exit: 1
	call _exit		;97fa   ; _exit(1)
_main_97FD:
	ld bc,0abe7h		;97fd   ; Tercer parametro de freopen: free_v4
	ld de,093f7h		;9800   ; Segundo parametro de freopen: devuelve_letra_v30
	ld hl,0923bh		;9803   ; Primer parametro de freopen: devuelve_letra_v20
	call freopen		;9806   ; r24 = freopen(devuelve_letra_v20, devuelve_letra_v30, free_v4)
	ld a,l			;9809
	or h			;980a
	jp nz,_main_9820		;980b   ; if (r24 != 0) a 0x9820
	ld hl,0982fh		;980e   ; Primer parametro de mensaje_de_error: txt_982F
	call mensaje_de_error		;9811   ; mensaje_de_error(txt_982F)
	ld hl,0923bh		;9814   ; Primer parametro de mensaje_de_error: devuelve_letra_v20
	call mensaje_de_error		;9817   ; mensaje_de_error(devuelve_letra_v20)
	ld hl,00001h		;981a   ; Primer parametro de _exit: 1
	call _exit		;981d   ; _exit(1)
_main_9820:
	ld de,09277h		;9820   ; Primer parametro de principal: devuelve_letra_v28
	ld hl,(093f9h)		;9823   ; devuelve_letra_v32
	call principal		;9826   ; r28 = principal(devuelve_letra_v28)
	ld hl,00000h		;9829
	jp _exit		;982c   ; vuelve con _exit(0)

; ----------------------------------------------------------------------
; DATOS txt_982F: "can't make: "
;   0x982f..0x983c  (13 bytes)
DATA_txt_982F:
	defb 063h,061h,06eh,027h,074h,020h,06dh,061h,06bh,065h,03ah,020h,000h	; 982f  can't make: .

; ----------------------------------------------------------------------
; DATOS txt_983C: "can't open: "
;   0x983c..0x9849  (13 bytes)
DATA_txt_983C:
	defb 063h,061h,06eh,027h,074h,020h,06fh,070h,065h,06eh,03ah,020h,000h	; 983c  can't open: .

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v1: Variable de compara_cadenas_indirecto
;   0x9849..0x984b  (2 bytes)
DATA_compara_cadenas_indirecto_v1:
	defb 072h,000h	; 9849

; ----------------------------------------------------------------------
; DATOS txt_984B: "can't expand"
;   0x984b..0x9858  (13 bytes)
DATA_txt_984B:
	defb 063h,061h,06eh,027h,074h,020h,065h,078h,070h,061h,06eh,064h,000h	; 984b  can't expand.

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v2: Variable de compara_cadenas_indirecto
;   0x9858..0x9859  (1 bytes)
DATA_compara_cadenas_indirecto_v2:
	defb 000h	; 9858

; ----------------------------------------------------------------------
; DATOS txt_9859: "can't open: stderr"
;   0x9859..0x986c  (19 bytes)
DATA_txt_9859:
	defb 063h,061h,06eh,027h,074h,020h,06fh,070h,065h,06eh,03ah,020h,073h,074h,064h,065h	; 9859  can't open: stde
	defb 072h,072h,000h	; 9869

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v3: Variable de compara_cadenas_indirecto
;   0x986c..0x986e  (2 bytes)
DATA_compara_cadenas_indirecto_v3:
	defb 077h,000h	; 986c

; ----------------------------------------------------------------------
; DATOS txt_986E: "CON:"
;   0x986e..0x9873  (5 bytes)
DATA_txt_986E:
	defb 043h,04fh,04eh,03ah,000h	; 986e

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v4: Variable de compara_cadenas_indirecto
;   0x9873..0x9875  (2 bytes)
DATA_compara_cadenas_indirecto_v4:
	defb 000h,000h	; 9873

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v5: Variable de compara_cadenas_indirecto
;   0x9875..0x9876  (1 bytes)
DATA_compara_cadenas_indirecto_v5:
	defb 000h	; 9875

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v6: Variable de compara_cadenas_indirecto
;   0x9876..0x9877  (1 bytes)
DATA_compara_cadenas_indirecto_v6:
	defb 000h	; 9876

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v7: Variable de compara_cadenas_indirecto
;   0x9877..0x9879  (2 bytes)
DATA_compara_cadenas_indirecto_v7:
	defb 000h,000h	; 9877

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v8: Datos de compara_cadenas_indirecto
;   0x9879..0x988d  (20 bytes)
DATA_compara_cadenas_indirecto_v8:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9879  ................
	defb 000h,000h,000h,000h	; 9889

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v9: Variable de compara_cadenas_indirecto
;   0x988d..0x988f  (2 bytes)
DATA_compara_cadenas_indirecto_v9:
	defb 000h,000h	; 988d

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v10: Variable de compara_cadenas_indirecto
;   0x988f..0x9891  (2 bytes)
DATA_compara_cadenas_indirecto_v10:
	defb 000h,000h	; 988f

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v11: Variable de compara_cadenas_indirecto
;   0x9891..0x9892  (1 bytes)
DATA_compara_cadenas_indirecto_v11:
	defb 000h	; 9891

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v12: Variable de compara_cadenas_indirecto
;   0x9892..0x9894  (2 bytes)
DATA_compara_cadenas_indirecto_v12:
	defb 000h,000h	; 9892

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v13: Variable de compara_cadenas_indirecto
;   0x9894..0x9896  (2 bytes)
DATA_compara_cadenas_indirecto_v13:
	defb 000h,000h	; 9894

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v14: Variable de compara_cadenas_indirecto
;   0x9896..0x9898  (2 bytes)
DATA_compara_cadenas_indirecto_v14:
	defb 000h,000h	; 9896

; ======================================================================
; CODIGO 0x9898..0x9a19  (385 bytes)
; ======================================================================


compara_cadenas_indirecto:
	ld (09873h),hl		;9898   ; compara_cadenas_indirecto_v4 = HL
	ex de,hl			;989b
	ld e,(hl)			;989c
	inc hl			;989d
	ld d,(hl)			;989e
	ld hl,(09873h)		;989f   ; compara_cadenas_indirecto_v4
	ld a,(hl)			;98a2
	inc hl			;98a3
	ld h,(hl)			;98a4
	ld l,a			;98a5
	jp strcmp		;98a6   ; -> strcmp
casa_letra:
	ld (09877h),hl		;98a9   ; compara_cadenas_indirecto_v7 = HL
	ld a,e			;98ac   ; Letra: E
	ld (09876h),a		;98ad   ; compara_cadenas_indirecto_v6 = E
	call tolower		;98b0   ; tolower(E)
	ld (09876h),a		;98b3   ; compara_cadenas_indirecto_v6 = r1
	ld hl,(09877h)		;98b6   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;98b9
	cp 0bfh		;98ba
	jp nz,casa_letra_98D7		;98bc   ; if (*compara_cadenas_indirecto_v7 != 191) a 0x98D7
	ld a,(09876h)		;98bf   ; compara_cadenas_indirecto_v6
	or a			;98c2
	jp z,casa_letra_98CE		;98c3   ; if (!compara_cadenas_indirecto_v6) a 0x98CE
	ld a,(09876h)		;98c6   ; compara_cadenas_indirecto_v6
	cp 02eh		;98c9
	jp nz,casa_letra_98D2		;98cb   ; if (compara_cadenas_indirecto_v6 != 46'.') a 0x98D2
casa_letra_98CE:
	ld hl,00000h		;98ce
	ret			;98d1   ; vuelve con 0
casa_letra_98D2:
	ld hl,(09877h)		;98d2   ; compara_cadenas_indirecto_v7
	inc hl			;98d5
	ret			;98d6   ; vuelve con compara_cadenas_indirecto_v7+1
casa_letra_98D7:
	ld hl,(09877h)		;98d7   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;98da
	cp 0dbh		;98db
	jp nz,casa_letra_995D		;98dd   ; if (*compara_cadenas_indirecto_v7 != 219) a 0x995D
	xor a			;98e0
	ld (09875h),a		;98e1   ; compara_cadenas_indirecto_v5 = 0
casa_letra_98E4:
	ld hl,(09877h)		;98e4   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;98e7
	or a			;98e8
	jp z,casa_letra_994E		;98e9   ; if (!*compara_cadenas_indirecto_v7) a 0x994E
	ld hl,(09877h)		;98ec   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;98ef   ; Letra: *compara_cadenas_indirecto_v7
	inc hl			;98f0
	ld (09877h),hl		;98f1   ; compara_cadenas_indirecto_v7++
	call tolower		;98f4   ; r2 = tolower(*compara_cadenas_indirecto_v7)
	ld e,a			;98f7
	cp 05dh		;98f8
	jp z,casa_letra_994E		;98fa   ; E = r2; if (r2 == 93']') a 0x994E
	ld hl,(09877h)		;98fd   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;9900
	cp 02dh		;9901
	jp nz,casa_letra_993F		;9903   ; if (*compara_cadenas_indirecto_v7 != 45'-') a 0x993F
	ld hl,(09877h)		;9906   ; compara_cadenas_indirecto_v7
	inc hl			;9909
	ld a,(hl)			;990a
	or a			;990b
	jp z,casa_letra_993F		;990c   ; if (!*(compara_cadenas_indirecto_v7+1)) a 0x993F
	ld hl,(09877h)		;990f   ; compara_cadenas_indirecto_v7
	inc hl			;9912
	ld a,(hl)			;9913
	cp 05dh		;9914
	jp z,casa_letra_993F		;9916   ; if (*(compara_cadenas_indirecto_v7+1) == 93']') a 0x993F
	ld a,(09876h)		;9919   ; compara_cadenas_indirecto_v6
	cp e			;991c
	jp c,casa_letra_9934		;991d   ; if (compara_cadenas_indirecto_v6 < (char)DE) a 0x9934
	ld hl,(09877h)		;9920   ; compara_cadenas_indirecto_v7
	inc hl			;9923
	ld a,(hl)			;9924   ; Letra: *(compara_cadenas_indirecto_v7+1)
	call tolower		;9925   ; r3 = tolower(*(compara_cadenas_indirecto_v7+1))
	ld hl,09876h		;9928   ; compara_cadenas_indirecto_v6
	cp (hl)			;992b
	jp c,casa_letra_9934		;992c   ; if (r3 < compara_cadenas_indirecto_v6) a 0x9934
	ld a,001h		;992f
	ld (09875h),a		;9931   ; compara_cadenas_indirecto_v5 = 1
casa_letra_9934:
	ld hl,(09877h)		;9934   ; compara_cadenas_indirecto_v7
	inc hl			;9937
	inc hl			;9938
	ld (09877h),hl		;9939   ; compara_cadenas_indirecto_v7 += 2
	jp casa_letra_98E4		;993c   ; a 0x98E4
casa_letra_993F:
	ld a,(09876h)		;993f   ; compara_cadenas_indirecto_v6
	cp e			;9942
	jp nz,casa_letra_98E4		;9943   ; if (compara_cadenas_indirecto_v6 != (char)DE) a 0x98E4
	ld a,001h		;9946
	ld (09875h),a		;9948   ; compara_cadenas_indirecto_v5 = 1
	jp casa_letra_98E4		;994b   ; a 0x98E4
casa_letra_994E:
	ld a,(09875h)		;994e   ; compara_cadenas_indirecto_v5
	or a			;9951
	jp z,casa_letra_9959		;9952   ; if (!compara_cadenas_indirecto_v5) a 0x9959
	ld hl,(09877h)		;9955   ; compara_cadenas_indirecto_v7
	ret			;9958   ; vuelve con compara_cadenas_indirecto_v7
casa_letra_9959:
	ld hl,00000h		;9959
	ret			;995c   ; vuelve con 0
casa_letra_995D:
	ld hl,(09877h)		;995d   ; compara_cadenas_indirecto_v7
	ld a,(hl)			;9960   ; Letra: *compara_cadenas_indirecto_v7
	call tolower		;9961   ; r4 = tolower(*compara_cadenas_indirecto_v7)
	ld hl,09876h		;9964   ; compara_cadenas_indirecto_v6
	cp (hl)			;9967
	jp nz,casa_letra_9970		;9968   ; if (r4 != compara_cadenas_indirecto_v6) a 0x9970
	ld hl,(09877h)		;996b   ; compara_cadenas_indirecto_v7
	inc hl			;996e
	ret			;996f   ; vuelve con compara_cadenas_indirecto_v7+1
casa_letra_9970:
	ld hl,00000h		;9970
	ret			;9973   ; vuelve con 0
casa_nombre:
	push hl			;9974
	push de			;9975
	push bc			;9976   ; s0 = HL; s1 = DE; s2 = BC
casa_nombre_9977:
	call pila_6		;9977
	ld a,(hl)			;997a
	or a			;997b
	jp z,casa_nombre_99F5		;997c   ; if (!*s0) a 0x99F5
	call pila_6		;997f
	ld a,(hl)			;9982
	cp 0aah		;9983
	jp nz,casa_nombre_99D3		;9985   ; if (*s0 != 170) a 0x99D3
	call pila_4		;9988
	pop de			;998b
	push hl			;998c   ; s2 = s1
casa_nombre_998D:
	pop hl			;998d
	push hl			;998e
	ld a,(hl)			;998f
	or a			;9990
	jp z,casa_nombre_99A4		;9991   ; if (!*s2) a 0x99A4
	pop hl			;9994
	push hl			;9995
	ld a,(hl)			;9996
	cp 02eh		;9997
	jp z,casa_nombre_99A4		;9999   ; if (*s2 == 46'.') a 0x99A4
	pop hl			;999c
	push hl			;999d
	inc hl			;999e
	pop de			;999f
	push hl			;99a0
	jp casa_nombre_998D		;99a1   ; s2 = s2+1; a 0x998D
casa_nombre_99A4:
	call pila_4		;99a4
	push hl			;99a7
	call pila_4		;99a8
	pop de			;99ab
	ld a,l			;99ac
	sub e			;99ad
	ld a,h			;99ae
	sbc a,d			;99af
	jp c,casa_nombre_99CF		;99b0   ; if (s2 < s1u) a 0x99CF
	pop hl			;99b3
	push hl			;99b4
	push hl			;99b5
	call pila_8		;99b6
	inc hl			;99b9   ; Primer parametro de casa_nombre: s0+1
	pop de			;99ba   ; Segundo parametro de casa_nombre: s2
	call casa_nombre		;99bb   ; r1 = casa_nombre(s0+1, s2, BC)
	or a			;99be
	jp z,casa_nombre_99C7		;99bf   ; if (!r1) a 0x99C7
	ld a,001h		;99c2
	jp casa_nombre_9A15		;99c4   ; A = 1; a 0x9A15
casa_nombre_99C7:
	pop hl			;99c7
	push hl			;99c8
	dec hl			;99c9
	pop de			;99ca
	push hl			;99cb
	jp casa_nombre_99A4		;99cc   ; s2 = s2-1; a 0x99A4
casa_nombre_99CF:
	xor a			;99cf
	jp casa_nombre_9A15		;99d0   ; A = 0; a 0x9A15
casa_nombre_99D3:
	call pila_4		;99d3
	ld l,(hl)			;99d6   ; Primer parametro de casa_letra: s0
	push hl			;99d7
	call pila_8		;99d8
	pop de			;99db   ; Segundo parametro de casa_letra: *s1
	call casa_letra		;99dc   ; r2 = casa_letra(s0, *s1)
	call mete_en_pila_6		;99df   ; pila[4] = r2
	ld a,l			;99e2
	or h			;99e3
	jp nz,casa_nombre_99EB		;99e4   ; s0 = r2; if (r2 != 0) a 0x99EB
	xor a			;99e7
	jp casa_nombre_9A15		;99e8   ; A = 0; a 0x9A15
casa_nombre_99EB:
	call pila_4		;99eb
	inc hl			;99ee
	call mete_en_pila_4		;99ef   ; pila[2] = s1+1
	jp casa_nombre_9977		;99f2   ; s1 = s1+1; a 0x9977
casa_nombre_99F5:
	call pila_4		;99f5
	ld a,(hl)			;99f8
	or a			;99f9
	jp z,casa_nombre_9A0F		;99fa   ; if (!*s1) a 0x9A0F
	call pila_4		;99fd
	ld a,(hl)			;9a00
	cp 02eh		;9a01
	jp nz,casa_nombre_9A14		;9a03   ; if (*s1 != 46'.') a 0x9A14
	call pila_4		;9a06
	inc hl			;9a09
	ld a,(hl)			;9a0a
	or a			;9a0b
	jp nz,casa_nombre_9A14		;9a0c   ; if (*(s1+1)) a 0x9A14
casa_nombre_9A0F:
	ld a,001h		;9a0f
	jp casa_nombre_9A15		;9a11   ; A = 1; a 0x9A15
casa_nombre_9A14:
	xor a			;9a14   ; A = 0
casa_nombre_9A15:
	pop bc			;9a15
	pop bc			;9a16
	pop bc			;9a17
	ret			;9a18   ; vuelve con A

; ----------------------------------------------------------------------
; DATOS expande_comodines_v1: Datos de expande_comodines
;   0x9a19..0x9a3f  (38 bytes)
DATA_expande_comodines_v1:
	defb 000h,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,000h,000h,000h,000h	; 9a19  .???????????....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a29  ................
	defb 000h,000h,000h,000h,000h,000h	; 9a39

; ======================================================================
; CODIGO 0x9a3f..0x9c40  (513 bytes)
; ======================================================================


expande_comodines:
	ld (09896h),hl		;9a3f   ; compara_cadenas_indirecto_v14 = HL
	ex de,hl			;9a42
	ld (09894h),hl		;9a43   ; compara_cadenas_indirecto_v13 = DE
	ld l,c			;9a46
	ld h,b			;9a47
	ld (09892h),hl		;9a48   ; compara_cadenas_indirecto_v12 = BC
	ld hl,0ff80h		;9a4b
	add hl,sp			;9a4e
	ld sp,hl			;9a4f
	ld hl,(09896h)		;9a50   ; compara_cadenas_indirecto_v14
	ld (0988fh),hl		;9a53   ; compara_cadenas_indirecto_v10 = compara_cadenas_indirecto_v14; DE = HL
expande_comodines_9A56:
	ld hl,(0988fh)		;9a56   ; compara_cadenas_indirecto_v10
	ld a,(hl)			;9a59
	or a			;9a5a
	jp z,expande_comodines_9A71		;9a5b   ; if (!*compara_cadenas_indirecto_v10) a 0x9A71
	ld hl,(0988fh)		;9a5e   ; compara_cadenas_indirecto_v10
	ld a,(hl)			;9a61
	and 080h		;9a62
	jp nz,expande_comodines_9A71		;9a64   ; if ((*compara_cadenas_indirecto_v10&128)) a 0x9A71
	ld hl,(0988fh)		;9a67   ; compara_cadenas_indirecto_v10
	inc hl			;9a6a
	ld (0988fh),hl		;9a6b   ; compara_cadenas_indirecto_v10++
	jp expande_comodines_9A56		;9a6e   ; a 0x9A56
expande_comodines_9A71:
	ld hl,(0988fh)		;9a71   ; compara_cadenas_indirecto_v10
	ld a,(hl)			;9a74
	and 080h		;9a75
	jp z,expande_comodines_9BF0		;9a77   ; if (!(*compara_cadenas_indirecto_v10&128)) a 0x9BF0
	ld hl,(09896h)		;9a7a   ; compara_cadenas_indirecto_v14
	ld a,(hl)			;9a7d
	or a			;9a7e
	jp z,expande_comodines_9AA6		;9a7f   ; if (!*compara_cadenas_indirecto_v14) a 0x9AA6
	ld hl,(09896h)		;9a82   ; compara_cadenas_indirecto_v14
	inc hl			;9a85
	ld a,(hl)			;9a86
	cp 03ah		;9a87
	jp nz,expande_comodines_9AA6		;9a89   ; if (*(compara_cadenas_indirecto_v14+1) != 58':') a 0x9AA6
	ld hl,(09896h)		;9a8c   ; compara_cadenas_indirecto_v14
	ld a,(hl)			;9a8f   ; Letra: *compara_cadenas_indirecto_v14
	call toupper		;9a90   ; r1 = toupper(*compara_cadenas_indirecto_v14)
	add a,0c0h		;9a93
	cp 011h		;9a95
	jp c,expande_comodines_9AA0		;9a97   ; A = r1-64; if ((r1-64) < 17) a 0x9AA0
	ld hl,0ffffh		;9a9a
	jp expande_comodines_9C38		;9a9d   ; HL = -1; a 0x9C38
expande_comodines_9AA0:
	ld (09a19h),a		;9aa0   ; expande_comodines_v1 = A
	jp expande_comodines_9AAA		;9aa3   ; a 0x9AAA
expande_comodines_9AA6:
	xor a			;9aa6
	ld (09a19h),a		;9aa7   ; expande_comodines_v1 = 0
expande_comodines_9AAA:
	ld hl,00000h		;9aaa
	ld (0988dh),hl		;9aad   ; compara_cadenas_indirecto_v9 = 0
	ld hl,00000h		;9ab0
	add hl,sp			;9ab3
	ex de,hl			;9ab4
	ld a,01ah		;9ab5   ; Funcion de MSX-DOS: 26
	call bdos		;9ab7   ; bdos(26)
	ld de,09a19h		;9aba   ; expande_comodines_v1
	ld a,011h		;9abd   ; Funcion de MSX-DOS: 17
	call bdos		;9abf   ; bdos(17)
	ld (09891h),a		;9ac2   ; compara_cadenas_indirecto_v11 = r3
expande_comodines_9AC5:
	ld a,(09891h)		;9ac5   ; compara_cadenas_indirecto_v11
	cp 0ffh		;9ac8
	jp z,expande_comodines_9BC2		;9aca   ; if (compara_cadenas_indirecto_v11 == 255) a 0x9BC2
	ld hl,09879h		;9acd   ; compara_cadenas_indirecto_v8
	ld (0988fh),hl		;9ad0   ; compara_cadenas_indirecto_v10 = compara_cadenas_indirecto_v8
	ld a,(09a19h)		;9ad3   ; expande_comodines_v1
	or a			;9ad6
	jp z,expande_comodines_9AED		;9ad7   ; if (!expande_comodines_v1) a 0x9AED
	ld a,(09a19h)		;9ada   ; expande_comodines_v1
	add a,040h		;9add
	ld hl,(0988fh)		;9adf   ; compara_cadenas_indirecto_v10
	ld (hl),a			;9ae2   ; *compara_cadenas_indirecto_v10 = expande_comodines_v1+64
	inc hl			;9ae3
	ld (0988fh),hl		;9ae4   ; compara_cadenas_indirecto_v10++
	ld (hl),03ah		;9ae7   ; *(compara_cadenas_indirecto_v10+1) = 58
	inc hl			;9ae9
	ld (0988fh),hl		;9aea   ; compara_cadenas_indirecto_v10 += 2
expande_comodines_9AED:
	ld bc,00000h		;9aed   ; BC = 0
expande_comodines_9AF0:
	ld l,c			;9af0
	ld h,b			;9af1
	ld de,00008h		;9af2
	call compara_con_signo		;9af5
	jp nc,expande_comodines_9B20		;9af8   ; DE = 8; if (BC >= 8) a 0x9B20
	ld hl,09891h		;9afb   ; compara_cadenas_indirecto_v11
	ld l,(hl)			;9afe
	ld h,000h		;9aff
	add hl,hl			;9b01
	add hl,hl			;9b02
	add hl,hl			;9b03
	add hl,hl			;9b04
	add hl,hl			;9b05
	ex de,hl			;9b06
	ld hl,00000h		;9b07
	add hl,sp			;9b0a
	add hl,de			;9b0b
	inc hl			;9b0c
	add hl,bc			;9b0d
	ld a,(hl)			;9b0e
	cp 020h		;9b0f
	jp z,expande_comodines_9B20		;9b11   ; A = *(&s0+compara_cadenas_indirecto_v11*32+BC+1); if (*(&s0+compara_cadenas_indirecto_v11*32+BC+1) == 32) a 0x9B20
	ld hl,(0988fh)		;9b14   ; compara_cadenas_indirecto_v10
	ld (hl),a			;9b17   ; *compara_cadenas_indirecto_v10 = A
	inc hl			;9b18
	ld (0988fh),hl		;9b19   ; compara_cadenas_indirecto_v10++
	inc bc			;9b1c
	jp expande_comodines_9AF0		;9b1d   ; BC = BC+1; a 0x9AF0
expande_comodines_9B20:
	ld hl,(0988fh)		;9b20   ; compara_cadenas_indirecto_v10
	ld (hl),02eh		;9b23   ; *compara_cadenas_indirecto_v10 = 46
	inc hl			;9b25
	ld (0988fh),hl		;9b26   ; compara_cadenas_indirecto_v10++
	ld bc,00000h		;9b29   ; BC = 0
expande_comodines_9B2C:
	ld l,c			;9b2c
	ld h,b			;9b2d
	ld de,00003h		;9b2e
	call compara_con_signo		;9b31
	jp nc,expande_comodines_9B5F		;9b34   ; DE = 3; if (BC >= 3) a 0x9B5F
	ld hl,09891h		;9b37   ; compara_cadenas_indirecto_v11
	ld l,(hl)			;9b3a
	ld h,000h		;9b3b
	add hl,hl			;9b3d
	add hl,hl			;9b3e
	add hl,hl			;9b3f
	add hl,hl			;9b40
	add hl,hl			;9b41
	ex de,hl			;9b42
	ld hl,00000h		;9b43
	add hl,sp			;9b46
	add hl,de			;9b47
	ld de,00009h		;9b48
	add hl,de			;9b4b
	add hl,bc			;9b4c
	ld a,(hl)			;9b4d
	cp 020h		;9b4e
	jp z,expande_comodines_9B5F		;9b50   ; A = *(&s0+compara_cadenas_indirecto_v11*32+BC+9); if (*(&s0+compara_cadenas_indirecto_v11*32+BC+9) == 32) a 0x9B5F
	ld hl,(0988fh)		;9b53   ; compara_cadenas_indirecto_v10
	ld (hl),a			;9b56   ; *compara_cadenas_indirecto_v10 = A
	inc hl			;9b57
	ld (0988fh),hl		;9b58   ; compara_cadenas_indirecto_v10++
	inc bc			;9b5b
	jp expande_comodines_9B2C		;9b5c   ; BC = BC+1; a 0x9B2C
expande_comodines_9B5F:
	ld hl,(0988fh)		;9b5f   ; compara_cadenas_indirecto_v10
	ld (hl),000h		;9b62   ; *compara_cadenas_indirecto_v10 = 0
	inc hl			;9b64
	ld (0988fh),hl		;9b65   ; compara_cadenas_indirecto_v10++
	ld de,09879h		;9b68   ; Segundo parametro de casa_nombre: compara_cadenas_indirecto_v8
	ld hl,(09896h)		;9b6b   ; Primer parametro de casa_nombre: compara_cadenas_indirecto_v14
	call casa_nombre		;9b6e   ; r4 = casa_nombre(compara_cadenas_indirecto_v14, compara_cadenas_indirecto_v8, BC)
	or a			;9b71
	jp z,expande_comodines_9BB7		;9b72   ; if (!r4) a 0x9BB7
	ld hl,(09894h)		;9b75   ; compara_cadenas_indirecto_v13
	ex de,hl			;9b78
	ld hl,(0988dh)		;9b79   ; compara_cadenas_indirecto_v9
	call compara_con_signo		;9b7c
	jp nc,expande_comodines_9BC2		;9b7f   ; DE = compara_cadenas_indirecto_v13; if (compara_cadenas_indirecto_v9 >= DE) a 0x9BC2
	ld hl,(0988fh)		;9b82   ; compara_cadenas_indirecto_v10
	ld de,09879h		;9b85   ; Segundo parametro de sbrk: compara_cadenas_indirecto_v8
	ld a,l			;9b88
	sub e			;9b89
	ld l,a			;9b8a   ; Primer parametro de sbrk: 26503+compara_cadenas_indirecto_v10
	ld a,h			;9b8b
	sbc a,d			;9b8c
	ld h,a			;9b8d
	call sbrk		;9b8e   ; r5 = sbrk(26503+compara_cadenas_indirecto_v10, compara_cadenas_indirecto_v8)
	ld (0988fh),hl		;9b91   ; compara_cadenas_indirecto_v10 = r5
	ld a,l			;9b94
	and h			;9b95
	inc a			;9b96
	jp z,expande_comodines_9BC2		;9b97   ; if (r5 == -1) a 0x9BC2
	ld de,09879h		;9b9a   ; De donde: compara_cadenas_indirecto_v8
	ld hl,(0988fh)		;9b9d   ; A donde: compara_cadenas_indirecto_v10
	call strcpy		;9ba0   ; strcpy(compara_cadenas_indirecto_v10, compara_cadenas_indirecto_v8)
	ld c,l			;9ba3
	ld b,h			;9ba4
	ld hl,(0988dh)		;9ba5   ; compara_cadenas_indirecto_v9
	inc hl			;9ba8
	ld (0988dh),hl		;9ba9   ; compara_cadenas_indirecto_v9++
	add hl,hl			;9bac
	dec hl			;9bad
	dec hl			;9bae
	ex de,hl			;9baf
	ld hl,(09892h)		;9bb0   ; compara_cadenas_indirecto_v12
	add hl,de			;9bb3
	ld (hl),c			;9bb4
	inc hl			;9bb5
	ld (hl),b			;9bb6   ; *(int*)(compara_cadenas_indirecto_v12+(compara_cadenas_indirecto_v9+(compara_cadenas_indirecto_v9+1))-1) = r6
expande_comodines_9BB7:
	ld a,012h		;9bb7   ; Funcion de MSX-DOS: 18
	call bdos		;9bb9   ; r7 = bdos(18)
	ld (09891h),a		;9bbc   ; compara_cadenas_indirecto_v11 = r7
	jp expande_comodines_9AC5		;9bbf   ; a 0x9AC5
expande_comodines_9BC2:
	ld a,(09891h)		;9bc2   ; compara_cadenas_indirecto_v11
	cp 0ffh		;9bc5
	jp z,expande_comodines_9BD0		;9bc7   ; if (compara_cadenas_indirecto_v11 == 255) a 0x9BD0
	ld hl,0ffffh		;9bca
	jp expande_comodines_9C38		;9bcd   ; HL = -1; a 0x9C38
expande_comodines_9BD0:
	ld hl,09898h		;9bd0   ; La rutina compara_cadenas_indirecto
	push hl			;9bd3   ; Cuarto parametro de qsort: &compara_cadenas_indirecto
	ld bc,00002h		;9bd4   ; Tercer parametro de qsort: 2
	ld hl,(0988dh)		;9bd7   ; Segundo parametro de qsort: compara_cadenas_indirecto_v9
	ex de,hl			;9bda
	ld hl,(09892h)		;9bdb   ; Primer parametro de qsort: compara_cadenas_indirecto_v12
	call qsort		;9bde   ; qsort(compara_cadenas_indirecto_v12, compara_cadenas_indirecto_v9, 2, &compara_cadenas_indirecto)
	pop bc			;9be1   ; Fuera de la pila: un parametro
	ld hl,(0988dh)		;9be2   ; compara_cadenas_indirecto_v9
	ld a,l			;9be5
	or h			;9be6
	jp z,expande_comodines_9BF0		;9be7   ; if (compara_cadenas_indirecto_v9 == 0) a 0x9BF0
	ld hl,(0988dh)		;9bea   ; compara_cadenas_indirecto_v9
	jp expande_comodines_9C38		;9bed   ; HL = compara_cadenas_indirecto_v9; a 0x9C38
expande_comodines_9BF0:
	ld hl,(09894h)		;9bf0   ; compara_cadenas_indirecto_v13
	ld de,00001h		;9bf3
	call compara_con_signo		;9bf6
	jp c,expande_comodines_9C0F		;9bf9   ; DE = 1; if (compara_cadenas_indirecto_v13 < 1) a 0x9C0F
	ld hl,(09896h)		;9bfc   ; Primer parametro de strlen: compara_cadenas_indirecto_v14
	call strlen		;9bff   ; r9 = strlen(compara_cadenas_indirecto_v14)
	inc hl			;9c02   ; Primer parametro de sbrk: r9+1
	call sbrk		;9c03   ; r10 = sbrk(r9+1, DE?)
	ld (0988fh),hl		;9c06   ; compara_cadenas_indirecto_v10 = r10
	ld a,l			;9c09
	and h			;9c0a
	inc a			;9c0b
	jp nz,expande_comodines_9C15		;9c0c   ; if (r10 != -1) a 0x9C15
expande_comodines_9C0F:
	ld hl,0ffffh		;9c0f
	jp expande_comodines_9C38		;9c12   ; HL = -1; a 0x9C38
expande_comodines_9C15:
	ld hl,(0988fh)		;9c15   ; compara_cadenas_indirecto_v10
	ex de,hl			;9c18
	ld hl,(09892h)		;9c19   ; compara_cadenas_indirecto_v12
	ld (hl),e			;9c1c
	inc hl			;9c1d
	ld (hl),d			;9c1e   ; *(int*)compara_cadenas_indirecto_v12 = compara_cadenas_indirecto_v10; DE = compara_cadenas_indirecto_v10
expande_comodines_9C1F:
	ld hl,(09896h)		;9c1f   ; compara_cadenas_indirecto_v14
	ld a,(hl)			;9c22
	inc hl			;9c23
	ld (09896h),hl		;9c24   ; compara_cadenas_indirecto_v14++
	and 07fh		;9c27
	ld hl,(0988fh)		;9c29   ; compara_cadenas_indirecto_v10
	ld (hl),a			;9c2c   ; *compara_cadenas_indirecto_v10 = *compara_cadenas_indirecto_v14&127
	inc hl			;9c2d
	ld (0988fh),hl		;9c2e   ; compara_cadenas_indirecto_v10++
	or a			;9c31
	jp nz,expande_comodines_9C1F		;9c32   ; if ((*compara_cadenas_indirecto_v14&127)) a 0x9C1F
	ld hl,00001h		;9c35   ; HL = 1
expande_comodines_9C38:
	ex de,hl			;9c38
	ld hl,00080h		;9c39
	add hl,sp			;9c3c
	ld sp,hl			;9c3d
	ex de,hl			;9c3e
	ret			;9c3f   ; vuelve con HL

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v1: Variable de mensaje_de_error
;   0x9c40..0x9c42  (2 bytes)
DATA_mensaje_de_error_v1:
	defb 000h,000h	; 9c40

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v2: Variable de mensaje_de_error
;   0x9c42..0x9c44  (2 bytes)
DATA_mensaje_de_error_v2:
	defb 000h,000h	; 9c42

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v3: Variable de mensaje_de_error
;   0x9c44..0x9c46  (2 bytes)
DATA_mensaje_de_error_v3:
	defb 000h,000h	; 9c44

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v4: Variable de mensaje_de_error
;   0x9c46..0x9c48  (2 bytes)
DATA_mensaje_de_error_v4:
	defb 000h,000h	; 9c46

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v5: Variable de mensaje_de_error
;   0x9c48..0x9c4a  (2 bytes)
DATA_mensaje_de_error_v5:
	defb 000h,000h	; 9c48

; ======================================================================
; CODIGO 0x9c4a..0x9ddf  (405 bytes)
; ======================================================================


mensaje_de_error:
	ld (09c40h),hl		;9c4a   ; mensaje_de_error_v1 = HL
mensaje_de_error_9C4D:
	ld hl,(09c40h)		;9c4d   ; mensaje_de_error_v1
	ld a,(hl)			;9c50
	or a			;9c51
	ret z			;9c52   ; if (!*mensaje_de_error_v1) vuelve
	ld hl,(09c40h)		;9c53   ; mensaje_de_error_v1
	ld e,(hl)			;9c56
	inc hl			;9c57
	ld (09c40h),hl		;9c58   ; mensaje_de_error_v1++
	ld a,002h		;9c5b   ; Funcion de MSX-DOS: 2
	call bdos		;9c5d   ; r1 = bdos(2)
	jp mensaje_de_error_9C4D		;9c60   ; a 0x9C4D
execv:
	ld (09c48h),hl		;9c63   ; mensaje_de_error_v5 = HL
	ex de,hl			;9c66
	ld (09c46h),hl		;9c67   ; mensaje_de_error_v4 = DE
	ld hl,0ffaah		;9c6a
	add hl,sp			;9c6d
	ld sp,hl			;9c6e
	ld c,000h		;9c6f   ; Con que: 0
	ld de,00021h		;9c71   ; Cuantos bytes: 33
	ld hl,0005ch		;9c74   ; Desde: 92
	call rellena_memoria		;9c77   ; rellena_memoria(92, 33, 0)
	ld hl,00000h		;9c7a
	add hl,sp			;9c7d
	ex de,hl			;9c7e
	ld hl,(09c46h)		;9c7f   ; mensaje_de_error_v4
	ld a,(hl)			;9c82
	inc hl			;9c83
	or (hl)			;9c84
	jp z,mensaje_de_error_9C92		;9c85   ; DE = &s-86; if (*(int*)mensaje_de_error_v4 == 0) a 0x9C92
	ld hl,(09c46h)		;9c88   ; mensaje_de_error_v4
	ld a,(hl)			;9c8b
	inc hl			;9c8c
	ld h,(hl)			;9c8d
	ld l,a			;9c8e
	jp mensaje_de_error_9C95		;9c8f   ; HL = *(int*)mensaje_de_error_v4; a 0x9C95
mensaje_de_error_9C92:
	ld hl,09debh		;9c92   ; HL = execl_v1
mensaje_de_error_9C95:
	call nombre_a_fcb		;9c95   ; nombre_a_fcb(HL, DE)
	ld bc,0000ch		;9c98   ; Cuantos bytes: 12
	ld de,0005ch		;9c9b   ; A donde: 92
	ld hl,00000h		;9c9e
	add hl,sp			;9ca1   ; De donde: &s0
	call copia_memoria		;9ca2   ; copia_memoria(&s0, 92, 12)
	ld hl,00000h		;9ca5
	add hl,sp			;9ca8
	ex de,hl			;9ca9
	ld hl,(09c46h)		;9caa   ; mensaje_de_error_v4
	ld a,(hl)			;9cad
	inc hl			;9cae
	or (hl)			;9caf
	jp z,mensaje_de_error_9CCA		;9cb0   ; DE = &s0; if (*(int*)mensaje_de_error_v4 == 0) a 0x9CCA
	ld hl,(09c46h)		;9cb3   ; mensaje_de_error_v4
	inc hl			;9cb6
	inc hl			;9cb7
	ld a,(hl)			;9cb8
	inc hl			;9cb9
	or (hl)			;9cba
	jp z,mensaje_de_error_9CCA		;9cbb   ; if (*(int*)(mensaje_de_error_v4+2) == 0) a 0x9CCA
	ld hl,(09c46h)		;9cbe   ; mensaje_de_error_v4
	inc hl			;9cc1
	inc hl			;9cc2
	ld a,(hl)			;9cc3
	inc hl			;9cc4
	ld h,(hl)			;9cc5
	ld l,a			;9cc6
	jp mensaje_de_error_9CCD		;9cc7   ; HL = *(int*)(mensaje_de_error_v4+2); a 0x9CCD
mensaje_de_error_9CCA:
	ld hl,09debh		;9cca   ; HL = execl_v1
mensaje_de_error_9CCD:
	call nombre_a_fcb		;9ccd   ; nombre_a_fcb(HL, DE)
	ld bc,0000ch		;9cd0   ; Cuantos bytes: 12
	ld de,0006ch		;9cd3   ; A donde: 108
	ld hl,00000h		;9cd6
	add hl,sp			;9cd9   ; De donde: &s0
	call copia_memoria		;9cda   ; copia_memoria(&s0, 108, 12)
	ld hl,00081h		;9cdd
	ld (09c44h),hl		;9ce0   ; mensaje_de_error_v3 = 129
mensaje_de_error_9CE3:
	ld hl,(09c46h)		;9ce3   ; mensaje_de_error_v4
	ld a,(hl)			;9ce6
	inc hl			;9ce7
	or (hl)			;9ce8
	jp z,mensaje_de_error_9D3E		;9ce9   ; if (*(int*)mensaje_de_error_v4 == 0) a 0x9D3E
	ld hl,(09c46h)		;9cec   ; mensaje_de_error_v4
	ld e,(hl)			;9cef
	inc hl			;9cf0
	ld d,(hl)			;9cf1
	inc hl			;9cf2
	ld (09c46h),hl		;9cf3   ; mensaje_de_error_v4 += 2
	ex de,hl			;9cf6
	ld (09c42h),hl		;9cf7   ; mensaje_de_error_v2 = *(int*)mensaje_de_error_v4
mensaje_de_error_9CFA:
	ld hl,(09c44h)		;9cfa   ; mensaje_de_error_v3
	ld a,l			;9cfd
	sub 000h		;9cfe
	ld a,h			;9d00
	sbc a,001h		;9d01
	jp nc,mensaje_de_error_9D26		;9d03   ; if (mensaje_de_error_v3 >= &arranqueu) a 0x9D26
	ld hl,(09c42h)		;9d06   ; mensaje_de_error_v2
	ld a,(hl)			;9d09   ; Letra: *mensaje_de_error_v2
	call toupper		;9d0a   ; r7 = toupper(*mensaje_de_error_v2)
	ld hl,(09c44h)		;9d0d   ; mensaje_de_error_v3
	ld (hl),a			;9d10   ; *mensaje_de_error_v3 = r7
	or a			;9d11
	jp z,mensaje_de_error_9D26		;9d12   ; if (!r7) a 0x9D26
	ld hl,(09c44h)		;9d15   ; mensaje_de_error_v3
	inc hl			;9d18
	ld (09c44h),hl		;9d19   ; mensaje_de_error_v3++
	ld hl,(09c42h)		;9d1c   ; mensaje_de_error_v2
	inc hl			;9d1f
	ld (09c42h),hl		;9d20   ; mensaje_de_error_v2++
	jp mensaje_de_error_9CFA		;9d23   ; a 0x9CFA
mensaje_de_error_9D26:
	ld hl,(09c44h)		;9d26   ; mensaje_de_error_v3
	ld a,l			;9d29
	sub 000h		;9d2a
	ld a,h			;9d2c
	sbc a,001h		;9d2d
	jp nc,mensaje_de_error_9CE3		;9d2f   ; if (mensaje_de_error_v3 >= &arranqueu) a 0x9CE3
	ld hl,(09c44h)		;9d32   ; mensaje_de_error_v3
	ld (hl),020h		;9d35   ; *mensaje_de_error_v3 = 32
	inc hl			;9d37
	ld (09c44h),hl		;9d38   ; mensaje_de_error_v3++
	jp mensaje_de_error_9CE3		;9d3b   ; a 0x9CE3
mensaje_de_error_9D3E:
	ld hl,(09c44h)		;9d3e   ; mensaje_de_error_v3
	ld (hl),000h		;9d41   ; *mensaje_de_error_v3 = 0
	ld hl,00081h		;9d43   ; Primer parametro de strlen: 129
	call strlen		;9d46   ; strlen(129)
	ld a,l			;9d49
	ld (00080h),a		;9d4a   ; v0080 = (char)r8
	ld hl,00000h		;9d4d
	add hl,sp			;9d50   ; Segundo parametro de nombre_a_fcb: &s0
	ex de,hl			;9d51
	ld hl,(09c48h)		;9d52   ; Primer parametro de nombre_a_fcb: mensaje_de_error_v5
	call nombre_a_fcb		;9d55   ; r9 = nombre_a_fcb(mensaje_de_error_v5, &s0)
	ld a,l			;9d58
	or h			;9d59
	jp nz,mensaje_de_error_9DC7		;9d5a   ; if (r9 != 0) a 0x9DC7
	ld hl,00009h		;9d5d
	add hl,sp			;9d60
	ld a,(hl)			;9d61
	cp 020h		;9d62
	jp nz,mensaje_de_error_9D72		;9d64   ; HL = &s9; if (*HL != 32) a 0x9D72
	ld a,043h		;9d67
	ld (hl),a			;9d69
	inc hl			;9d6a
	ld a,04fh		;9d6b
	ld (hl),a			;9d6d   ; *(int*)HL = v4F43
	inc hl			;9d6e
	ld a,04dh		;9d6f
	ld (hl),a			;9d71   ; *(HL+2) = 77
mensaje_de_error_9D72:
	ld hl,00000h		;9d72
	add hl,sp			;9d75
	ex de,hl			;9d76
	ld a,00fh		;9d77   ; Funcion de MSX-DOS: 15
	call bdos		;9d79   ; r10 = bdos(15)
	cp 0ffh		;9d7c
	jp z,mensaje_de_error_9DC7		;9d7e   ; if (r10 == 255) a 0x9DC7
	ld bc,0002fh		;9d81   ; Cuantos bytes: 47
	ld hl,00026h		;9d84
	add hl,sp			;9d87   ; A donde: &s38
	ex de,hl			;9d88
	ld hl,0ae9eh		;9d89   ; De donde: &ejecuta_cargado
	call copia_memoria		;9d8c   ; copia_memoria(&ejecuta_cargado, &s38, 47)
	ld hl,0ff6ah		;9d8f
	add hl,sp			;9d92
	ld a,l			;9d93
	ld hl,0002bh		;9d94
	add hl,sp			;9d97
	ld (hl),a			;9d98   ; s43 = (char)&s-150
	ld hl,0ff6ah		;9d99
	add hl,sp			;9d9c
	ld a,h			;9d9d
	ld hl,0002eh		;9d9e
	add hl,sp			;9da1
	ld (hl),a			;9da2   ; s46 = hi(&s-150)
	ld hl,00000h		;9da3
	add hl,sp			;9da6
	call mete_en_pila		;9da7   ; pila[58] = &s0
	inc a			;9daa
	nop			;9dab
	ld hl,00029h		;9dac
	add hl,sp			;9daf
	call mete_en_pila		;9db0   ; pila[72] = &s41
	ld c,d			;9db3
	nop			;9db4
	ld de,00080h		;9db5
	ld a,01ah		;9db8   ; Funcion de MSX-DOS: 26
	call bdos		;9dba   ; r12 = bdos(26)
	ld hl,mensaje_de_error_9DC7		;9dbd
	push hl			;9dc0
	ld hl,00028h		;9dc1
	add hl,sp			;9dc4
	push hl			;9dc5
	ret			;9dc6
mensaje_de_error_9DC7:
	ld hl,09ddfh		;9dc7   ; Primer parametro de mensaje_de_error: txt_9DDF
	call mensaje_de_error		;9dca   ; mensaje_de_error(txt_9DDF)
	ld hl,(09c48h)		;9dcd   ; Primer parametro de mensaje_de_error: mensaje_de_error_v5
	call mensaje_de_error		;9dd0   ; mensaje_de_error(mensaje_de_error_v5)
	ld hl,00001h		;9dd3   ; Primer parametro de _exit: 1
	call _exit		;9dd6   ; r15 = _exit(1)
	ld hl,00056h		;9dd9
	add hl,sp			;9ddc
	ld sp,hl			;9ddd
	ret			;9dde

; ----------------------------------------------------------------------
; DATOS txt_9DDF: "can't open:"
;   0x9ddf..0x9deb  (12 bytes)
DATA_txt_9DDF:
	defb 063h,061h,06eh,027h,074h,020h,06fh,070h,065h,06eh,03ah,000h	; 9ddf  can't open:.

; ----------------------------------------------------------------------
; DATOS execl_v1: Variable de execl
;   0x9deb..0x9dec  (1 bytes)
DATA_execl_v1:
	defb 000h	; 9deb

; ======================================================================
; CODIGO 0x9dec..0x9e3c  (80 bytes)
; ======================================================================


execl:		; Carga otro programa del disco y le da el mando
	ld hl,00004h		;9dec
	add hl,sp			;9def
	ld c,l			;9df0
	ld b,h			;9df1
	call pila_4		;9df2
	ld e,c			;9df5
	ld d,b			;9df6
	jp execv		;9df7   ; -> execv
cierra_todo:
	ld de,0abd8h		;9dfa   ; DE = free_v3
cierra_todo_9DFD:
	ld hl,0ac6eh		;9dfd   ; free_v6
	ld a,e			;9e00
	sub l			;9e01
	ld a,d			;9e02
	sbc a,h			;9e03
	jp nc,cierra_todo_9E1A		;9e04   ; HL = free_v6; if (DE >= free_v6u) a 0x9E1A
	push de			;9e07
	ld a,(de)			;9e08
	or a			;9e09
	jp z,cierra_todo_9E11		;9e0a   ; s0 = DE; if (!*DE) a 0x9E11
	ex de,hl			;9e0d
	call fclose		;9e0e   ; fclose(DE)
cierra_todo_9E11:
	pop de			;9e11
	ld hl,0000fh		;9e12
	add hl,de			;9e15
	ex de,hl			;9e16
	jp cierra_todo_9DFD		;9e17   ; DE = s0+15; a 0x9DFD
cierra_todo_9E1A:
	ld bc,00000h		;9e1a   ; BC = 0
cierra_todo_9E1D:
	ld a,c			;9e1d
	sub 014h		;9e1e
	ld a,b			;9e20
	sbc a,000h		;9e21
	ret nc			;9e23   ; if (BC >= 20) vuelve
	push bc			;9e24
	ld l,c			;9e25
	ld h,b			;9e26
	add hl,hl			;9e27
	ld de,0abb0h		;9e28   ; free_v2
	add hl,de			;9e2b
	ld a,(hl)			;9e2c
	inc hl			;9e2d
	or (hl)			;9e2e
	jp z,cierra_todo_9E37		;9e2f   ; s0 = BC; DE = free_v2; if (free_v2[BC] == 0) a 0x9E37
	ld l,c			;9e32   ; Primer parametro de close: BC
	ld h,b			;9e33
	call close		;9e34   ; close(BC, DE, s0)
cierra_todo_9E37:
	pop bc			;9e37   ; Fuera de la pila: un parametro
	inc bc			;9e38
	jp cierra_todo_9E1D		;9e39   ; BC = s0+1; a 0x9E1D

; ----------------------------------------------------------------------
; DATOS freopen_v1: Variable de freopen
;   0x9e3c..0x9e3e  (2 bytes)
DATA_freopen_v1:
	defb 000h,000h	; 9e3c

; ----------------------------------------------------------------------
; DATOS freopen_v2: Variable de freopen
;   0x9e3e..0x9e40  (2 bytes)
DATA_freopen_v2:
	defb 000h,000h	; 9e3e

; ----------------------------------------------------------------------
; DATOS freopen_v3: Variable de freopen
;   0x9e40..0x9e42  (2 bytes)
DATA_freopen_v3:
	defb 000h,000h	; 9e40

; ======================================================================
; CODIGO 0x9e42..0x9e71  (47 bytes)
; ======================================================================


freopen:
	ld (09e40h),hl		;9e42   ; freopen_v3 = HL
	ex de,hl			;9e45
	ld (09e3eh),hl		;9e46   ; freopen_v2 = DE
	ld l,c			;9e49
	ld h,b			;9e4a
	ld (09e3ch),hl		;9e4b   ; freopen_v1 = BC
	ld a,(hl)			;9e4e
	or a			;9e4f
	jp z,freopen_9E62		;9e50   ; DE = HL; if (!*BC) a 0x9E62
	ld hl,(09e3ch)		;9e53   ; Fichero abierto: freopen_v1
	call fclose		;9e56   ; r1 = fclose(freopen_v1)
	ld a,l			;9e59
	or h			;9e5a
	jp z,freopen_9E62		;9e5b   ; if (r1 == 0) a 0x9E62
	ld hl,00000h		;9e5e
	ret			;9e61   ; vuelve con 0
freopen_9E62:
	ld hl,(09e3ch)		;9e62   ; freopen_v1
	ld c,l			;9e65
	ld b,h			;9e66
	ld hl,(09e3eh)		;9e67   ; freopen_v2
	ex de,hl			;9e6a
	ld hl,(09e40h)		;9e6b   ; freopen_v3
	jp abre_en		;9e6e   ; vuelve con abre_en(freopen_v3, freopen_v2, freopen_v1)

; ----------------------------------------------------------------------
; DATOS fclose_v1: Variable de fclose
;   0x9e71..0x9e73  (2 bytes)
DATA_fclose_v1:
	defb 000h,000h	; 9e71

; ======================================================================
; CODIGO 0x9e73..0x9ebc  (73 bytes)
; ======================================================================


fclose:
	ld (09e71h),hl		;9e73   ; fclose_v1 = HL
	ld a,l			;9e76
	or h			;9e77
	jp nz,fclose_9E7F		;9e78   ; if (HL != 0) a 0x9E7F
	ld hl,0ffffh		;9e7b
	ret			;9e7e   ; vuelve con -1
fclose_9E7F:
	ld hl,(09e71h)		;9e7f   ; Primer parametro de fflush: fclose_v1
	call fflush		;9e82   ; r1 = fflush(fclose_v1)
	push hl			;9e85
	ld hl,(09e71h)		;9e86   ; fclose_v1
	ld de,0000eh		;9e89
	add hl,de			;9e8c
	ld a,(hl)			;9e8d
	or a			;9e8e
	jp z,fclose_9EA0		;9e8f   ; s0 = r1; if (!*(fclose_v1+14)) a 0x9EA0
	ld hl,(09e71h)		;9e92   ; fclose_v1
	ld de,00007h		;9e95
	add hl,de			;9e98
	ld e,(hl)			;9e99   ; Que: *(int*)(fclose_v1+7)
	inc hl			;9e9a   ; Segundo parametro: fclose_v1+8
	ld d,(hl)			;9e9b
	ex de,hl			;9e9c
	call free		;9e9d   ; free(*(int*)(fclose_v1+7), fclose_v1+8)
fclose_9EA0:
	pop de			;9ea0
	ld a,e			;9ea1
	or d			;9ea2
	jp nz,fclose_9EB5		;9ea3   ; DE = s0; if (DE != 0) a 0x9EB5
	ld hl,(09e71h)		;9ea6   ; fclose_v1
	ld de,0000bh		;9ea9
	add hl,de			;9eac
	ld e,(hl)			;9ead   ; Primer parametro de close: *(int*)(fclose_v1+11)
	inc hl			;9eae   ; Segundo parametro de close: fclose_v1+12
	ld d,(hl)			;9eaf
	ex de,hl			;9eb0
	call close		;9eb1   ; r3 = close(*(int*)(fclose_v1+11), fclose_v1+12)
	ex de,hl			;9eb4   ; DE = r3
fclose_9EB5:
	ld hl,(09e71h)		;9eb5   ; fclose_v1
	ld (hl),000h		;9eb8   ; *fclose_v1 = 0
	ex de,hl			;9eba
	ret			;9ebb   ; vuelve con DE

; ----------------------------------------------------------------------
; DATOS abre_en_v1: Variable de abre_en
;   0x9ebc..0x9ebe  (2 bytes)
DATA_abre_en_v1:
	defb 000h,000h	; 9ebc

; ----------------------------------------------------------------------
; DATOS abre_en_v2: Variable de abre_en
;   0x9ebe..0x9ec0  (2 bytes)
DATA_abre_en_v2:
	defb 000h,000h	; 9ebe

; ----------------------------------------------------------------------
; DATOS abre_en_v3: Variable de abre_en
;   0x9ec0..0x9ec2  (2 bytes)
DATA_abre_en_v3:
	defb 000h,000h	; 9ec0

; ----------------------------------------------------------------------
; DATOS abre_en_v4: Variable de abre_en
;   0x9ec2..0x9ec4  (2 bytes)
DATA_abre_en_v4:
	defb 000h,000h	; 9ec2

; ======================================================================
; CODIGO 0x9ec4..0xa02e  (362 bytes)
; ======================================================================


abre_en:
	ld (09ec2h),hl		;9ec4   ; abre_en_v4 = HL
	ex de,hl			;9ec7
	ld (09ec0h),hl		;9ec8   ; abre_en_v3 = DE
	ld l,c			;9ecb
	ld h,b			;9ecc
	ld (09ebeh),hl		;9ecd   ; abre_en_v2 = BC
	ld hl,(09ec0h)		;9ed0   ; abre_en_v3
	ld (09ebch),hl		;9ed3   ; abre_en_v1 = abre_en_v3
	ld a,(hl)			;9ed6
	inc hl			;9ed7
	ld (09ebch),hl		;9ed8   ; abre_en_v1 = abre_en_v3+1
	cp 072h		;9edb
	jp z,abre_en_9EED		;9edd   ; A = *abre_en_v3; if (*abre_en_v3 == 114'r') a 0x9EED
	cp 077h		;9ee0
	jp z,abre_en_9F14		;9ee2   ; if (A == 119'w') a 0x9F14
	cp 061h		;9ee5
	jp z,abre_en_9F38		;9ee7   ; if (A == 97'a') a 0x9F38
	jp abre_en_9F77		;9eea   ; a 0x9F77
abre_en_9EED:
	ld de,00000h		;9eed   ; Segundo parametro de open: 0
	ld hl,(09ec2h)		;9ef0   ; Primer parametro de open: abre_en_v4
	call open		;9ef3   ; r1 = open(abre_en_v4, 0)
	ld c,l			;9ef6
	ld b,h			;9ef7
	ld hl,(09ebeh)		;9ef8   ; abre_en_v2
	ld de,0000bh		;9efb
	add hl,de			;9efe
	ld (hl),c			;9eff
	inc hl			;9f00
	ld (hl),b			;9f01   ; *(int*)(abre_en_v2+11) = r1
	ld a,c			;9f02
	and b			;9f03
	inc a			;9f04
	jp nz,abre_en_9F0C		;9f05   ; if (r1 != -1) a 0x9F0C
	ld hl,00000h		;9f08
	ret			;9f0b   ; vuelve con 0
abre_en_9F0C:
	ld hl,(09ebeh)		;9f0c   ; abre_en_v2
	ld (hl),001h		;9f0f   ; *abre_en_v2 = 1
	jp abre_en_9F7B		;9f11   ; a 0x9F7B
abre_en_9F14:
	ld hl,(09ec2h)		;9f14   ; Primer parametro de creat: abre_en_v4
	call creat		;9f17   ; r2 = creat(abre_en_v4)
	ld c,l			;9f1a
	ld b,h			;9f1b
	ld hl,(09ebeh)		;9f1c   ; abre_en_v2
	ld de,0000bh		;9f1f
	add hl,de			;9f22
	ld (hl),c			;9f23
	inc hl			;9f24
	ld (hl),b			;9f25   ; *(int*)(abre_en_v2+11) = r2
	ld a,c			;9f26
	and b			;9f27
	inc a			;9f28
	jp nz,abre_en_9F30		;9f29   ; if (r2 != -1) a 0x9F30
	ld hl,00000h		;9f2c
	ret			;9f2f   ; vuelve con 0
abre_en_9F30:
	ld hl,(09ebeh)		;9f30   ; abre_en_v2
	ld (hl),002h		;9f33   ; *abre_en_v2 = 2
	jp abre_en_9F7B		;9f35   ; a 0x9F7B
abre_en_9F38:
	ld de,00001h		;9f38   ; Segundo parametro de open: 1
	ld hl,(09ec2h)		;9f3b   ; Primer parametro de open: abre_en_v4
	call open		;9f3e   ; r3 = open(abre_en_v4, 1)
	ld c,l			;9f41
	ld b,h			;9f42
	ld hl,(09ebeh)		;9f43   ; abre_en_v2
	ld de,0000bh		;9f46
	add hl,de			;9f49
	ld (hl),c			;9f4a
	inc hl			;9f4b
	ld (hl),b			;9f4c   ; *(int*)(abre_en_v2+11) = r3
	ld a,c			;9f4d
	and b			;9f4e
	inc a			;9f4f
	jp nz,abre_en_9F6F		;9f50   ; if (r3 != -1) a 0x9F6F
	ld hl,(09ec2h)		;9f53   ; Primer parametro de creat: abre_en_v4
	call creat		;9f56   ; r4 = creat(abre_en_v4)
	ld c,l			;9f59
	ld b,h			;9f5a
	ld hl,(09ebeh)		;9f5b   ; abre_en_v2
	ld de,0000bh		;9f5e
	add hl,de			;9f61
	ld (hl),c			;9f62
	inc hl			;9f63
	ld (hl),b			;9f64   ; *(int*)(abre_en_v2+11) = r4
	ld a,c			;9f65
	and b			;9f66
	inc a			;9f67
	jp nz,abre_en_9F6F		;9f68   ; if (r4 != -1) a 0x9F6F
	ld hl,00000h		;9f6b
	ret			;9f6e   ; vuelve con 0
abre_en_9F6F:
	ld hl,(09ebeh)		;9f6f   ; abre_en_v2
	ld (hl),002h		;9f72   ; *abre_en_v2 = 2
	jp abre_en_9F7B		;9f74   ; a 0x9F7B
abre_en_9F77:
	ld hl,00000h		;9f77
	ret			;9f7a   ; vuelve con 0
abre_en_9F7B:
	ld hl,(09ebch)		;9f7b   ; abre_en_v1
	ld a,(hl)			;9f7e
	cp 02bh		;9f7f
	jp nz,abre_en_9FA6		;9f81   ; if (*abre_en_v1 != 43'+') a 0x9FA6
	ld hl,(09ebch)		;9f84   ; abre_en_v1
	inc hl			;9f87
	ld (09ebch),hl		;9f88   ; abre_en_v1++
	ld hl,(09ebeh)		;9f8b   ; abre_en_v2
	ld a,003h		;9f8e
	or (hl)			;9f90
	ld (hl),a			;9f91   ; *abre_en_v2 = 3|*abre_en_v2
	ld hl,(09ebeh)		;9f92   ; abre_en_v2
	ld de,0000bh		;9f95
	add hl,de			;9f98
	ld e,(hl)			;9f99   ; Primer parametro de fcb_de: *(int*)(abre_en_v2+11)
	inc hl			;9f9a   ; Segundo parametro de fcb_de: abre_en_v2+12
	ld d,(hl)			;9f9b
	ex de,hl			;9f9c
	call fcb_de		;9f9d   ; fcb_de(*(int*)(abre_en_v2+11), abre_en_v2+12)
	ld de,00025h		;9fa0
	add hl,de			;9fa3
	ld (hl),003h		;9fa4   ; *(r5+37) = 3
abre_en_9FA6:
	ld hl,(09ebch)		;9fa6   ; abre_en_v1
	ld a,(hl)			;9fa9
	cp 062h		;9faa
	jp nz,abre_en_9FB6		;9fac   ; if (*abre_en_v1 != 98'b') a 0x9FB6
	ld hl,(09ebeh)		;9faf   ; abre_en_v2
	ld a,010h		;9fb2
	or (hl)			;9fb4
	ld (hl),a			;9fb5   ; *abre_en_v2 = 16|*abre_en_v2
abre_en_9FB6:
	ld hl,(09ebeh)		;9fb6   ; abre_en_v2
	ld de,0000bh		;9fb9
	add hl,de			;9fbc
	ld e,(hl)			;9fbd   ; Primer parametro de es_dispositivo: *(int*)(abre_en_v2+11)
	inc hl			;9fbe   ; Segundo parametro de es_dispositivo: abre_en_v2+12
	ld d,(hl)			;9fbf
	ex de,hl			;9fc0
	call es_dispositivo		;9fc1   ; r6 = es_dispositivo(*(int*)(abre_en_v2+11), abre_en_v2+12)
	or a			;9fc4
	jp z,abre_en_9FCE		;9fc5   ; if (!r6) a 0x9FCE
	ld bc,00000h		;9fc8
	jp abre_en_9FD1		;9fcb   ; BC = 0; a 0x9FD1
abre_en_9FCE:
	ld bc,00400h		;9fce   ; BC = 1024
abre_en_9FD1:
	ld hl,(09ebeh)		;9fd1   ; abre_en_v2
	ld de,00009h		;9fd4
	add hl,de			;9fd7
	ld (hl),c			;9fd8
	inc hl			;9fd9
	ld (hl),b			;9fda   ; *(int*)(abre_en_v2+9) = BC
	ld hl,(09ebeh)		;9fdb   ; abre_en_v2
	ld de,00007h		;9fde
	add hl,de			;9fe1
	ld de,00000h		;9fe2
	ld (hl),e			;9fe5
	inc hl			;9fe6
	ld (hl),d			;9fe7   ; *(int*)(abre_en_v2+7) = 0
	ld hl,(09ebeh)		;9fe8   ; abre_en_v2
	inc hl			;9feb
	ld (hl),e			;9fec
	inc hl			;9fed
	ld (hl),d			;9fee   ; *(int*)(abre_en_v2+1) = 0
	ld hl,(09ebeh)		;9fef   ; abre_en_v2
	ld de,0000eh		;9ff2
	add hl,de			;9ff5
	ld (hl),000h		;9ff6   ; *(abre_en_v2+14) = 0
	ld hl,(09ebeh)		;9ff8   ; abre_en_v2
	ld de,00005h		;9ffb
	add hl,de			;9ffe
	ld de,00000h		;9fff
	ld (hl),e			;a002
	inc hl			;a003
	ld (hl),d			;a004   ; *(int*)(abre_en_v2+5) = 0
	ld hl,(09ebeh)		;a005   ; abre_en_v2
	inc hl			;a008
	inc hl			;a009
	inc hl			;a00a
	ld (hl),e			;a00b
	inc hl			;a00c
	ld (hl),d			;a00d   ; *(int*)(abre_en_v2+3) = 0
	ld hl,(09ec0h)		;a00e   ; abre_en_v3
	ld a,(hl)			;a011
	cp 061h		;a012
	jp nz,abre_en_A02A		;a014   ; if (*abre_en_v3 != 97'a') a 0xA02A
	ld hl,00000h		;a017
	push hl			;a01a   ; Cuarto parametro de fseek: 0
	ld hl,00000h		;a01b
	push hl			;a01e   ; Tercer parametro de fseek: 0
	ld de,00002h		;a01f   ; Segundo parametro de fseek: 2
	ld hl,(09ebeh)		;a022   ; Primer parametro de fseek: abre_en_v2
	call fseek		;a025   ; fseek(abre_en_v2, 2, 0, 0)
	pop bc			;a028   ; Fuera de la pila: un parametro
	pop bc			;a029   ; Fuera de la pila: un parametro
abre_en_A02A:
	ld hl,(09ebeh)		;a02a   ; abre_en_v2
	ret			;a02d   ; vuelve con abre_en_v2

; ----------------------------------------------------------------------
; DATOS fseek_v1: Variable de fseek
;   0xa02e..0xa030  (2 bytes)
DATA_fseek_v1:
	defb 000h,000h	; a02e

; ----------------------------------------------------------------------
; DATOS fseek_v2: Variable de fseek
;   0xa030..0xa032  (2 bytes)
DATA_fseek_v2:
	defb 000h,000h	; a030

; ======================================================================
; CODIGO 0xa032..0xa07c  (74 bytes)
; ======================================================================


fseek:
	ld (0a030h),hl		;a032   ; fseek_v2 = HL
	ex de,hl			;a035
	ld (0a02eh),hl		;a036   ; fseek_v1 = DE
	ld hl,(0a030h)		;a039   ; Primer parametro de fflush: fseek_v2
	call fflush		;a03c   ; fflush(fseek_v2)
	ld hl,(0a030h)		;a03f   ; fseek_v2
	ld a,0f3h		;a042
	and (hl)			;a044
	ld (hl),a			;a045   ; *fseek_v2 = 243&*fseek_v2
	ld hl,00002h		;a046
	add hl,sp			;a049   ; Primer parametro de largo_mete: &s2
	call largo_mete		;a04a   ; largo_mete(&s2)
	ld hl,(0a02eh)		;a04d   ; fseek_v1
	ld a,l			;a050
	sub 002h		;a051
	or h			;a053
	jp nz,fseek_A066		;a054   ; if (fseek_v1 != 2) a 0xA066
	ld hl,(0a030h)		;a057   ; fseek_v2
	ld a,(hl)			;a05a
	and 010h		;a05b
	jp nz,fseek_A066		;a05d   ; if ((*fseek_v2&16)) a 0xA066
	ld hl,00003h		;a060
	jp fseek_A069		;a063   ; HL = 3; a 0xA069
fseek_A066:
	ld hl,(0a02eh)		;a066   ; HL = fseek_v1
fseek_A069:
	push hl			;a069
	ld hl,(0a030h)		;a06a   ; fseek_v2
	ld de,0000bh		;a06d
	add hl,de			;a070
	ld e,(hl)			;a071   ; Primer parametro de lseek: *(int*)(fseek_v2+11)
	inc hl			;a072
	ld d,(hl)			;a073
	ex de,hl			;a074
	pop de			;a075   ; Segundo parametro de lseek: HL
	call lseek		;a076   ; r3 = lseek(*(int*)(fseek_v2+11), HL)
	pop bc			;a079   ; Fuera de la pila: un parametro
	pop bc			;a07a   ; Fuera de la pila: un parametro
	ret			;a07b

; ----------------------------------------------------------------------
; DATOS fflush_v1: Variable de fflush
;   0xa07c..0xa07e  (2 bytes)
DATA_fflush_v1:
	defb 000h,000h	; a07c

; ----------------------------------------------------------------------
; DATOS fflush_v2: Variable de fflush
;   0xa07e..0xa080  (2 bytes)
DATA_fflush_v2:
	defb 000h,000h	; a07e

; ======================================================================
; CODIGO 0xa080..0xa14d  (205 bytes)
; ======================================================================


fflush:
	ld (0a07eh),hl		;a080   ; fflush_v2 = HL
	ld de,00009h		;a083
	add hl,de			;a086
	ld a,(hl)			;a087
	inc hl			;a088
	or (hl)			;a089
	jp z,fflush_A133		;a08a   ; if (*(int*)(HL+9) == 0) a 0xA133
	ld hl,(0a07eh)		;a08d   ; fflush_v2
	ld a,(hl)			;a090
	and 040h		;a091
	jp z,fflush_A0E9		;a093   ; if (!(*fflush_v2&64)) a 0xA0E9
	ld hl,(0a07eh)		;a096   ; fflush_v2
	ld a,0bfh		;a099
	and (hl)			;a09b
	ld (hl),a			;a09c   ; *fflush_v2 = 191&*fflush_v2
	ld hl,(0a07eh)		;a09d   ; fflush_v2
	ld de,00007h		;a0a0
	add hl,de			;a0a3
	ld c,(hl)			;a0a4
	inc hl			;a0a5
	ld b,(hl)			;a0a6
	ld hl,(0a07eh)		;a0a7   ; fflush_v2
	inc hl			;a0aa
	ld e,(hl)			;a0ab
	inc hl			;a0ac
	ld d,(hl)			;a0ad
	ld a,e			;a0ae
	sub c			;a0af
	ld l,a			;a0b0
	ld a,d			;a0b1
	sbc a,b			;a0b2
	ld h,a			;a0b3
	ld (0a07ch),hl		;a0b4   ; fflush_v1 = *(int*)(fflush_v2+1)-*(int*)(fflush_v2+7)
	push hl			;a0b7
	ld hl,(0a07ch)		;a0b8   ; fflush_v1
	ld c,l			;a0bb   ; Tercer parametro de write: fflush_v1
	ld b,h			;a0bc
	ld hl,(0a07eh)		;a0bd   ; fflush_v2
	ld de,00007h		;a0c0
	add hl,de			;a0c3
	ld e,(hl)			;a0c4
	inc hl			;a0c5
	ld d,(hl)			;a0c6
	push de			;a0c7
	ld hl,(0a07eh)		;a0c8   ; fflush_v2
	ld de,0000bh		;a0cb
	add hl,de			;a0ce
	ld e,(hl)			;a0cf   ; Primer parametro de write: *(int*)(fflush_v2+11)
	inc hl			;a0d0
	ld d,(hl)			;a0d1
	ex de,hl			;a0d2
	pop de			;a0d3   ; Segundo parametro de write: *(int*)(fflush_v2+7)
	call write		;a0d4   ; r1 = write(*(int*)(fflush_v2+11), *(int*)(fflush_v2+7), fflush_v1)
	pop de			;a0d7
	call compara_con_signo		;a0d8
	jp nc,fflush_A0E9		;a0db   ; if (r1 >= *(int*)(fflush_v2+1)-*(int*)(fflush_v2+7)) a 0xA0E9
	ld hl,(0a07eh)		;a0de   ; fflush_v2
	ld a,008h		;a0e1
	or (hl)			;a0e3
	ld (hl),a			;a0e4   ; *fflush_v2 = 8|*fflush_v2
	ld hl,0ffffh		;a0e5
	ret			;a0e8   ; vuelve con -1
fflush_A0E9:
	ld hl,(0a07eh)		;a0e9   ; fflush_v2
	ld a,(hl)			;a0ec
	and 020h		;a0ed
	jp z,fflush_A133		;a0ef   ; if (!(*fflush_v2&32)) a 0xA133
	ld hl,(0a07eh)		;a0f2   ; fflush_v2
	ld a,0dfh		;a0f5
	and (hl)			;a0f7
	ld (hl),a			;a0f8   ; *fflush_v2 = 223&*fflush_v2
	ld hl,(0a07eh)		;a0f9   ; fflush_v2
	inc hl			;a0fc
	inc hl			;a0fd
	inc hl			;a0fe
	ld a,(hl)			;a0ff
	inc hl			;a100
	or (hl)			;a101
	jp z,fflush_A133		;a102   ; if (*(int*)(fflush_v2+3) == 0) a 0xA133
	ld hl,(0a07eh)		;a105   ; fflush_v2
	inc hl			;a108
	inc hl			;a109
	inc hl			;a10a
	ld e,(hl)			;a10b
	inc hl			;a10c
	ld d,(hl)			;a10d
	ld a,e			;a10e
	cpl			;a10f
	ld l,a			;a110
	ld a,d			;a111
	cpl			;a112
	ld h,a			;a113
	inc hl			;a114
	ld bc,00000h		;a115
	inc h			;a118
	dec h			;a119
	jp p,fflush_A11E		;a11a   ; HL = (*(int*)(fflush_v2+3)^-1)+1; BC = 0; if (HL >= 0) a 0xA11E
	dec bc			;a11d   ; BC = BC-1
fflush_A11E:
	push bc			;a11e   ; Cuarto parametro de lseek: BC
	push hl			;a11f   ; Tercer parametro de lseek: HL
	ld hl,(0a07eh)		;a120   ; fflush_v2
	ld de,0000bh		;a123
	add hl,de			;a126
	ld e,(hl)			;a127   ; Primer parametro de lseek: *(int*)(fflush_v2+11)
	inc hl			;a128
	ld d,(hl)			;a129
	ex de,hl			;a12a
	ld de,00001h		;a12b   ; Segundo parametro de lseek: 1
	call lseek		;a12e   ; lseek(*(int*)(fflush_v2+11), 1, HL, BC)
	pop bc			;a131   ; Fuera de la pila: un parametro
	pop bc			;a132   ; Fuera de la pila: un parametro
fflush_A133:
	ld hl,(0a07eh)		;a133   ; fflush_v2
	inc hl			;a136
	inc hl			;a137
	inc hl			;a138
	ld bc,00000h		;a139
	ld (hl),c			;a13c
	inc hl			;a13d
	ld (hl),b			;a13e   ; *(int*)(fflush_v2+3) = 0
	ld hl,(0a07eh)		;a13f   ; fflush_v2
	ld de,00005h		;a142
	add hl,de			;a145
	ld (hl),c			;a146
	inc hl			;a147
	ld (hl),b			;a148   ; *(int*)(fflush_v2+5) = 0
	ld hl,00000h		;a149
	ret			;a14c   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS rename_v1: Variable de rename
;   0xa14d..0xa14f  (2 bytes)
DATA_rename_v1:
	defb 000h,000h	; a14d

; ----------------------------------------------------------------------
; DATOS rename_v2: Variable de rename
;   0xa14f..0xa151  (2 bytes)
DATA_rename_v2:
	defb 000h,000h	; a14f

; ======================================================================
; CODIGO 0xa151..0xa1cc  (123 bytes)
; ======================================================================


rename:
	ld (0a14fh),hl		;a151   ; rename_v2 = HL
	ex de,hl			;a154
	ld (0a14dh),hl		;a155   ; rename_v1 = DE
	ld hl,0ffb4h		;a158
	add hl,sp			;a15b
	ld sp,hl			;a15c
	ld hl,00026h		;a15d
	add hl,sp			;a160   ; Segundo parametro de nombre_a_fcb: &s-38
	ex de,hl			;a161
	ld hl,(0a14fh)		;a162   ; Primer parametro de nombre_a_fcb: rename_v2
	call nombre_a_fcb		;a165   ; r1 = nombre_a_fcb(rename_v2, &s-38)
	ld a,l			;a168
	or h			;a169
	jp z,rename_A173		;a16a   ; if (r1 == 0) a 0xA173
	ld hl,0ffffh		;a16d
	jp rename_A1C4		;a170   ; HL = -1; a 0xA1C4
rename_A173:
	ld hl,00000h		;a173
	add hl,sp			;a176   ; Segundo parametro de nombre_a_fcb: &s0
	ex de,hl			;a177
	ld hl,(0a14dh)		;a178   ; Primer parametro de nombre_a_fcb: rename_v1
	call nombre_a_fcb		;a17b   ; r2 = nombre_a_fcb(rename_v1, &s0)
	ld a,l			;a17e
	or h			;a17f
	jp z,rename_A189		;a180   ; if (r2 == 0) a 0xA189
	ld hl,0ffffh		;a183
	jp rename_A1C4		;a186   ; HL = -1; a 0xA1C4
rename_A189:
	ld hl,00026h		;a189
	add hl,sp			;a18c
	ld a,(hl)			;a18d
	ld hl,00000h		;a18e
	add hl,sp			;a191
	ld (hl),a			;a192   ; s0 = s38
	ld hl,00000h		;a193
	add hl,sp			;a196
	ex de,hl			;a197
	ld a,013h		;a198   ; Funcion de MSX-DOS: 19
	call bdos		;a19a   ; bdos(19)
	ld bc,0000ch		;a19d   ; Cuantos bytes: 12
	ld hl,00036h		;a1a0
	add hl,sp			;a1a3   ; A donde: &s54
	ex de,hl			;a1a4
	ld hl,00000h		;a1a5
	add hl,sp			;a1a8   ; De donde: &s0
	call copia_memoria		;a1a9   ; copia_memoria(&s0, &s54, 12)
	ld hl,00026h		;a1ac
	add hl,sp			;a1af
	ex de,hl			;a1b0
	ld a,017h		;a1b1   ; Funcion de MSX-DOS: 23
	call bdos		;a1b3   ; r5 = bdos(23)
	cp 0ffh		;a1b6
	jp nz,rename_A1C1		;a1b8   ; if (r5 != 255) a 0xA1C1
	ld hl,0ffffh		;a1bb
	jp rename_A1C4		;a1be   ; HL = -1; a 0xA1C4
rename_A1C1:
	ld hl,00000h		;a1c1   ; HL = 0
rename_A1C4:
	ex de,hl			;a1c4
	ld hl,0004ch		;a1c5
	add hl,sp			;a1c8
	ld sp,hl			;a1c9
	ex de,hl			;a1ca
	ret			;a1cb

; ----------------------------------------------------------------------
; DATOS unlink_v1: Variable de unlink
;   0xa1cc..0xa1ce  (2 bytes)
DATA_unlink_v1:
	defb 000h,000h	; a1cc

; ======================================================================
; CODIGO 0xa1ce..0xa20d  (63 bytes)
; ======================================================================


unlink:
	ld (0a1cch),hl		;a1ce   ; unlink_v1 = HL
	ld hl,0ffdah		;a1d1
	add hl,sp			;a1d4
	ld sp,hl			;a1d5
	ld hl,00000h		;a1d6
	add hl,sp			;a1d9   ; Segundo parametro de nombre_a_fcb: &s-38
	ex de,hl			;a1da
	ld hl,(0a1cch)		;a1db   ; Primer parametro de nombre_a_fcb: unlink_v1
	call nombre_a_fcb		;a1de   ; r1 = nombre_a_fcb(unlink_v1, &s-38)
	ld a,l			;a1e1
	and h			;a1e2
	inc a			;a1e3
	jp nz,unlink_A1ED		;a1e4   ; if (r1 != -1) a 0xA1ED
	ld hl,0ffffh		;a1e7
	jp unlink_A205		;a1ea   ; HL = -1; a 0xA205
unlink_A1ED:
	ld hl,00000h		;a1ed
	add hl,sp			;a1f0
	ex de,hl			;a1f1
	ld a,013h		;a1f2   ; Funcion de MSX-DOS: 19
	call bdos		;a1f4   ; r2 = bdos(19)
	cp 0ffh		;a1f7
	jp nz,unlink_A202		;a1f9   ; if (r2 != 255) a 0xA202
	ld hl,0ffffh		;a1fc
	jp unlink_A205		;a1ff   ; HL = -1; a 0xA205
unlink_A202:
	ld hl,00000h		;a202   ; HL = 0
unlink_A205:
	ex de,hl			;a205
	ld hl,00026h		;a206
	add hl,sp			;a209
	ld sp,hl			;a20a
	ex de,hl			;a20b
	ret			;a20c

; ----------------------------------------------------------------------
; DATOS lseek_v1: Variable de lseek
;   0xa20d..0xa20f  (2 bytes)
DATA_lseek_v1:
	defb 000h,000h	; a20d

; ----------------------------------------------------------------------
; DATOS lseek_v2: Variable de lseek
;   0xa20f..0xa211  (2 bytes)
DATA_lseek_v2:
	defb 000h,000h	; a20f

; ======================================================================
; CODIGO 0xa211..0xa35f  (334 bytes)
; ======================================================================


lseek:
	push hl			;a211
	ex de,hl			;a212
	ld (0a20fh),hl		;a213   ; lseek_v2 = DE
	pop hl			;a216   ; Primer parametro de fcb_de: HL
	call fcb_de		;a217   ; r1 = fcb_de(HL, HL)
	ld (0a20dh),hl		;a21a   ; lseek_v1 = r1
	ld a,l			;a21d
	or h			;a21e
	jp nz,lseek_A226		;a21f   ; if (r1 != 0) a 0xA226
	ld hl,0ffffh		;a222
	ret			;a225
lseek_A226:
	ld hl,(0a20fh)		;a226   ; lseek_v2
	ld a,l			;a229
	or h			;a22a
	jp z,lseek_A2FD		;a22b   ; HL = lseek_v2; if (HL == 0) a 0xA2FD
	ld a,l			;a22e
	sub 002h		;a22f
	or h			;a231
	jp z,lseek_A245		;a232   ; if (HL == 2) a 0xA245
	ld a,l			;a235
	sub 003h		;a236
	or h			;a238
	jp z,lseek_A245		;a239   ; if (HL == 3) a 0xA245
	ld a,l			;a23c
	dec a			;a23d
	or h			;a23e
	jp z,lseek_A2C3		;a23f   ; if (HL == 1) a 0xA2C3
	jp lseek_A2F9		;a242   ; a 0xA2F9
lseek_A245:
	ld hl,(0a20dh)		;a245   ; lseek_v1
	ld de,00024h		;a248
	add hl,de			;a24b
	ld (hl),000h		;a24c   ; *(lseek_v1+36) = 0
	ld hl,(0a20dh)		;a24e   ; lseek_v1
	ex de,hl			;a251
	ld a,010h		;a252   ; Funcion de MSX-DOS: 16
	call bdos		;a254   ; bdos(16)
	ld hl,(0a20dh)		;a257   ; lseek_v1
	ex de,hl			;a25a
	ld a,00fh		;a25b   ; Funcion de MSX-DOS: 15
	call bdos		;a25d   ; bdos(15)
	ld hl,(0a20dh)		;a260   ; lseek_v1
	ex de,hl			;a263
	ld a,023h		;a264   ; Funcion de MSX-DOS: 35
	call bdos		;a266   ; bdos(35)
	ld hl,(0a20fh)		;a269   ; lseek_v2
	ld a,l			;a26c
	sub 003h		;a26d
	or h			;a26f
	jp nz,lseek_A2C3		;a270   ; if (lseek_v2 != 3) a 0xA2C3
	ld hl,(0a20dh)		;a273   ; lseek_v1
	ld de,00021h		;a276
	add hl,de			;a279
	ld a,(hl)			;a27a
	inc hl			;a27b
	or (hl)			;a27c
	jp z,lseek_A2C3		;a27d   ; if (*(int*)(lseek_v1+33) == 0) a 0xA2C3
	ld hl,(0a20dh)		;a280   ; lseek_v1
	ld de,00021h		;a283
	add hl,de			;a286
	ld a,(hl)			;a287
	sub 001h		;a288
	ld (hl),a			;a28a
	inc hl			;a28b
	ld a,(hl)			;a28c
	sbc a,000h		;a28d
	ld (hl),a			;a28f   ; *(int*)(lseek_v1+33)--
	ld de,0ab30h		;a290   ; free_v1
	ld a,01ah		;a293   ; Funcion de MSX-DOS: 26
	call bdos		;a295   ; bdos(26)
	ld hl,(0a20dh)		;a298   ; lseek_v1
	ex de,hl			;a29b
	ld a,021h		;a29c   ; Funcion de MSX-DOS: 33
	call bdos		;a29e   ; bdos(33)
	ld bc,00000h		;a2a1   ; BC = 0
lseek_A2A4:
	ld a,c			;a2a4
	sub 080h		;a2a5
	ld a,b			;a2a7
	sbc a,000h		;a2a8
	jp nc,lseek_A2BB		;a2aa   ; if (BC >= 128) a 0xA2BB
	ld hl,0ab30h		;a2ad   ; free_v1
	add hl,bc			;a2b0
	ld a,(hl)			;a2b1
	cp 01ah		;a2b2
	jp z,lseek_A2BB		;a2b4   ; if (free_v1[BC] == 26) a 0xA2BB
	inc bc			;a2b7
	jp lseek_A2A4		;a2b8   ; BC = BC+1; a 0xA2A4
lseek_A2BB:
	ld hl,(0a20dh)		;a2bb   ; lseek_v1
	ld de,00024h		;a2be
	add hl,de			;a2c1
	ld (hl),c			;a2c2   ; *(lseek_v1+36) = (char)BC
lseek_A2C3:
	ld hl,(0a20dh)		;a2c3   ; lseek_v1
	ld de,00021h		;a2c6
	add hl,de			;a2c9
	ld e,(hl)			;a2ca
	inc hl			;a2cb
	ld d,(hl)			;a2cc
	ld bc,00000h		;a2cd
	push bc			;a2d0
	push de			;a2d1
	ld hl,00000h		;a2d2
	push hl			;a2d5
	ld hl,00080h		;a2d6
	push hl			;a2d9
	call largo_multiplica		;a2da   ; largo_multiplica()
	ld hl,(0a20dh)		;a2dd   ; lseek_v1
	ld de,00024h		;a2e0   ; Primer parametro de largo_suma: 36
	add hl,de			;a2e3
	ld l,(hl)			;a2e4
	ld h,000h		;a2e5
	ld bc,00000h		;a2e7
	push bc			;a2ea
	push hl			;a2eb
	call largo_suma		;a2ec   ; largo_suma(36)
	ld hl,00006h		;a2ef
	add hl,sp			;a2f2   ; Primer parametro de largo_suma_en: &s-6
	call largo_suma_en		;a2f3   ; r9 = largo_suma_en(&s-6, DE?)
	jp lseek_A2FD		;a2f6   ; s0 = 0; s1 = *(int*)(lseek_v1+33); s2 = 0; s3 = 128; s4 = 0; s5 = *(lseek_v1+36); a 0xA2FD
lseek_A2F9:
	ld hl,0ffffh		;a2f9
	ret			;a2fc
lseek_A2FD:
	ld hl,00002h		;a2fd
	add hl,sp			;a300   ; Primer parametro de largo_mete: &s2
	call largo_mete		;a301   ; largo_mete(&s2)
	ld hl,00000h		;a304
	push hl			;a307
	ld hl,00000h		;a308
	push hl			;a30b
	call largo_compara		;a30c   ; r11 = largo_compara(DE?)
	jp nc,lseek_A321		;a30f   ; s0 = 0; s1 = 0; if (nc?(char)r11) a 0xA321
	ld hl,00000h		;a312
	push hl			;a315
	ld hl,00000h		;a316
	push hl			;a319
	ld hl,00006h		;a31a
	add hl,sp			;a31d   ; Primer parametro de largo_guarda: &s-2
	call largo_guarda		;a31e   ; largo_guarda(&s-2); s2 = 0; s3 = 0
lseek_A321:
	ld hl,00002h		;a321
	add hl,sp			;a324   ; Primer parametro de largo_mete: &s-2
	call largo_mete		;a325   ; largo_mete(&s-2)
	ld hl,00000h		;a328
	push hl			;a32b
	ld hl,00080h		;a32c
	push hl			;a32f   ; Segundo parametro de largo_divide: 128
	call largo_divide		;a330   ; largo_divide(DE?, 128)
	pop bc			;a333   ; Fuera de la pila: un parametro
	pop af			;a334
	ld hl,(0a20dh)		;a335   ; lseek_v1
	ld de,00021h		;a338
	add hl,de			;a33b
	ld (hl),c			;a33c
	inc hl			;a33d
	ld (hl),b			;a33e   ; *(int*)(lseek_v1+33) = 128
	ld hl,00002h		;a33f
	add hl,sp			;a342   ; Primer parametro de largo_mete: &s-2
	call largo_mete		;a343   ; largo_mete(&s-2)
	ld hl,00000h		;a346
	push hl			;a349
	ld hl,00080h		;a34a
	push hl			;a34d   ; Primer parametro de largo_resto: 128
	call largo_resto		;a34e   ; r16 = largo_resto(128)
	pop bc			;a351   ; Fuera de la pila: un parametro
	pop af			;a352
	ld hl,(0a20dh)		;a353   ; lseek_v1
	ld de,00024h		;a356
	add hl,de			;a359
	ld (hl),c			;a35a   ; *(lseek_v1+36) = 128
	ld hl,00000h		;a35b
	ret			;a35e

; ----------------------------------------------------------------------
; DATOS write_v1: Variable de write
;   0xa35f..0xa361  (2 bytes)
DATA_write_v1:
	defb 000h,000h	; a35f

; ----------------------------------------------------------------------
; DATOS write_v2: Variable de write
;   0xa361..0xa363  (2 bytes)
DATA_write_v2:
	defb 000h,000h	; a361

; ----------------------------------------------------------------------
; DATOS write_v3: Variable de write
;   0xa363..0xa365  (2 bytes)
DATA_write_v3:
	defb 000h,000h	; a363

; ----------------------------------------------------------------------
; DATOS write_v4: Variable de write
;   0xa365..0xa367  (2 bytes)
DATA_write_v4:
	defb 000h,000h	; a365

; ======================================================================
; CODIGO 0xa367..0xa4c9  (354 bytes)
; ======================================================================


write:
	push hl			;a367
	ex de,hl			;a368
	ld (0a365h),hl		;a369   ; write_v4 = DE
	ld l,c			;a36c
	ld h,b			;a36d
	ld (0a363h),hl		;a36e   ; write_v3 = BC
	pop hl			;a371   ; Primer parametro de fcb_de: HL
	call fcb_de		;a372   ; r1 = fcb_de(HL, HL)
	ld (0a361h),hl		;a375   ; write_v2 = r1
	ld a,l			;a378
	or h			;a379
	jp z,write_A38A		;a37a   ; if (r1 == 0) a 0xA38A
	ld hl,(0a361h)		;a37d   ; write_v2
	ld de,00025h		;a380
	add hl,de			;a383
	ld a,(hl)			;a384
	and 002h		;a385
	jp nz,write_A38E		;a387   ; if ((*(write_v2+37)&2)) a 0xA38E
write_A38A:
	ld hl,0ffffh		;a38a
	ret			;a38d   ; vuelve con -1
write_A38E:
	ld hl,(0a361h)		;a38e   ; write_v2
	ld a,(hl)			;a391
	cp 011h		;a392
	jp c,write_A3F6		;a394   ; if (*write_v2 < 17) a 0xA3F6
	ld hl,(0a363h)		;a397   ; write_v3
	ld (0a35fh),hl		;a39a   ; write_v1 = write_v3
write_A39D:
	ld hl,(0a35fh)		;a39d   ; write_v1
	ld a,l			;a3a0
	or h			;a3a1
	jp z,write_A3F2		;a3a2   ; if (write_v1 == 0) a 0xA3F2
	call mira_control_c		;a3a5   ; mira_control_c()
	ld hl,(0a365h)		;a3a8   ; write_v4
	ld a,(hl)			;a3ab
	inc hl			;a3ac
	ld (0a365h),hl		;a3ad   ; write_v4++
	ld e,a			;a3b0
	ld hl,(0a361h)		;a3b1   ; write_v2
	ld a,(hl)			;a3b4
	cp 011h		;a3b5
	jp z,write_A3CC		;a3b7   ; A = *write_v2; if (*write_v2 == 17) a 0xA3CC
	cp 012h		;a3ba
	jp z,write_A3D4		;a3bc   ; if (A == 18) a 0xA3D4
	cp 013h		;a3bf
	jp z,write_A3DC		;a3c1   ; if (A == 19) a 0xA3DC
	cp 015h		;a3c4
	jp z,write_A3E8		;a3c6   ; if (A == 21) a 0xA3E8
	jp write_A3E4		;a3c9   ; a 0xA3E4
write_A3CC:
	ld a,002h		;a3cc   ; Funcion de MSX-DOS: 2
	call bdos		;a3ce   ; r3 = bdos(2)
	jp write_A3E8		;a3d1   ; a 0xA3E8
write_A3D4:
	ld a,005h		;a3d4   ; Funcion de MSX-DOS: 5
	call bdos		;a3d6   ; r4 = bdos(5)
	jp write_A3E8		;a3d9   ; a 0xA3E8
write_A3DC:
	ld a,004h		;a3dc   ; Funcion de MSX-DOS: 4
	call bdos		;a3de   ; r5 = bdos(4)
	jp write_A3E8		;a3e1   ; a 0xA3E8
write_A3E4:
	ld hl,0ffffh		;a3e4
	ret			;a3e7   ; vuelve con -1
write_A3E8:
	ld hl,(0a35fh)		;a3e8   ; write_v1
	dec hl			;a3eb
	ld (0a35fh),hl		;a3ec   ; write_v1--
	jp write_A39D		;a3ef   ; a 0xA39D
write_A3F2:
	ld hl,(0a363h)		;a3f2   ; write_v3
	ret			;a3f5   ; vuelve con write_v3
write_A3F6:
	ld de,0ab30h		;a3f6   ; free_v1
	ld a,01ah		;a3f9   ; Funcion de MSX-DOS: 26
	call bdos		;a3fb   ; bdos(26)
	ld hl,(0a365h)		;a3fe   ; write_v4
	ex de,hl			;a401
	push de			;a402   ; s0 = write_v4
write_A403:
	ld hl,(0a363h)		;a403   ; write_v3
	ld a,l			;a406
	or h			;a407
	jp z,write_A4BE		;a408   ; if (write_v3 == 0) a 0xA4BE
	ld a,080h		;a40b
	ld hl,(0a361h)		;a40d   ; write_v2
	ld de,00024h		;a410
	add hl,de			;a413
	sub (hl)			;a414
	ld e,a			;a415   ; Segundo parametro de min: 128-*(write_v2+36)
	ld d,000h		;a416
	ld hl,(0a363h)		;a418   ; Primer parametro de min: write_v3
	call min		;a41b   ; r7 = min(write_v3, 128-*(write_v2+36))
	ld (0a35fh),hl		;a41e   ; write_v1 = r7
	ld a,l			;a421
	sub 080h		;a422
	ld a,h			;a424
	sbc a,000h		;a425
	jp c,write_A436		;a427   ; if (r7 < 128) a 0xA436
	ld hl,(0a361h)		;a42a   ; write_v2
	ld de,00024h		;a42d
	add hl,de			;a430
	ld a,(hl)			;a431
	or a			;a432
	jp z,write_A44E		;a433   ; DE = 36; if (!*(write_v2+36)) a 0xA44E
write_A436:
	ld hl,(0a361h)		;a436   ; write_v2
	ex de,hl			;a439
	ld a,021h		;a43a   ; Funcion de MSX-DOS: 33
	call bdos		;a43c   ; r8 = bdos(33)
	or a			;a43f
	jp z,write_A44E		;a440   ; if (!r8) a 0xA44E
	ld c,01ah		;a443   ; Con que: 26
	ld de,00080h		;a445   ; Cuantos bytes: 128
	ld hl,0ab30h		;a448   ; Desde: free_v1
	call rellena_memoria		;a44b   ; rellena_memoria(free_v1, 128, 26)
write_A44E:
	ld hl,(0a35fh)		;a44e   ; write_v1
	ld c,l			;a451   ; Cuantos bytes: write_v1
	ld b,h			;a452
	ld hl,(0a361h)		;a453   ; write_v2
	ld de,00024h		;a456
	add hl,de			;a459
	ld e,(hl)			;a45a
	ld d,000h		;a45b
	ld hl,0ab30h		;a45d   ; free_v1
	add hl,de			;a460   ; A donde: free_v1+*(write_v2+36)
	ex de,hl			;a461
	ld hl,(0a365h)		;a462   ; De donde: write_v4
	call copia_memoria		;a465   ; copia_memoria(write_v4, free_v1+*(write_v2+36), write_v1)
	ld hl,(0a361h)		;a468   ; write_v2
	ex de,hl			;a46b
	ld a,022h		;a46c   ; Funcion de MSX-DOS: 34
	call bdos		;a46e   ; r11 = bdos(34)
	or a			;a471
	jp nz,write_A4BE		;a472   ; if (r11) a 0xA4BE
	ld hl,(0a35fh)		;a475   ; write_v1
	ld a,l			;a478
	ld hl,(0a361h)		;a479   ; write_v2
	ld de,00024h		;a47c
	add hl,de			;a47f
	add a,(hl)			;a480
	ld (hl),a			;a481   ; *(write_v2+36) = write_v1+*(write_v2+36)
	cp 080h		;a482
	jp c,write_A4A0		;a484   ; DE = 36; if ((write_v1+*(write_v2+36)) < 128) a 0xA4A0
	ld hl,(0a361h)		;a487   ; write_v2
	ld de,00024h		;a48a
	add hl,de			;a48d
	ld (hl),000h		;a48e   ; *(write_v2+36) = 0
	ld hl,(0a361h)		;a490   ; write_v2
	ld de,00021h		;a493
	add hl,de			;a496
	ld a,(hl)			;a497
	add a,001h		;a498
	ld (hl),a			;a49a
	inc hl			;a49b
	ld a,(hl)			;a49c
	adc a,000h		;a49d
	ld (hl),a			;a49f   ; *(int*)(write_v2+33)++; DE = 33
write_A4A0:
	ld hl,(0a35fh)		;a4a0   ; write_v1
	ex de,hl			;a4a3
	ld hl,(0a365h)		;a4a4   ; write_v4
	add hl,de			;a4a7
	ld (0a365h),hl		;a4a8   ; write_v4 += write_v1
	ld hl,(0a35fh)		;a4ab   ; write_v1
	ex de,hl			;a4ae
	ld hl,(0a363h)		;a4af   ; write_v3
	ld a,l			;a4b2
	sub e			;a4b3
	ld l,a			;a4b4
	ld a,h			;a4b5
	sbc a,d			;a4b6
	ld h,a			;a4b7
	ld (0a363h),hl		;a4b8   ; write_v3 -= write_v1
	jp write_A403		;a4bb   ; a 0xA403
write_A4BE:
	pop de			;a4be
	ld hl,(0a365h)		;a4bf   ; write_v4
	ld a,l			;a4c2
	sub e			;a4c3
	ld l,a			;a4c4
	ld a,h			;a4c5
	sbc a,d			;a4c6
	ld h,a			;a4c7
	ret			;a4c8   ; vuelve con write_v4-s0

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v1: Variable de lee_del_teclado
;   0xa4c9..0xa4ca  (1 bytes)
DATA_lee_del_teclado_v1:
	defb 000h	; a4c9

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v2: Variable de lee_del_teclado
;   0xa4ca..0xa4cb  (1 bytes)
DATA_lee_del_teclado_v2:
	defb 000h	; a4ca

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v3: Datos de lee_del_teclado
;   0xa4cb..0xa5ca  (255 bytes)
DATA_lee_del_teclado_v3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a50b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a51b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a52b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a53b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a54b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a55b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a56b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a57b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a58b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a59b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5bb  ...............

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v4: Variable de lee_del_teclado
;   0xa5ca..0xa5cc  (2 bytes)
DATA_lee_del_teclado_v4:
	defb 000h,000h	; a5ca

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v5: Variable de lee_del_teclado
;   0xa5cc..0xa5ce  (2 bytes)
DATA_lee_del_teclado_v5:
	defb 000h,000h	; a5cc

; ======================================================================
; CODIGO 0xa5ce..0xa657  (137 bytes)
; ======================================================================


lee_del_teclado:
	ld (0a5cah),hl		;a5ce   ; lee_del_teclado_v4 = HL
	ld hl,(0a5cch)		;a5d1   ; lee_del_teclado_v5
	ld a,l			;a5d4
	or h			;a5d5
	jp nz,lee_del_teclado_A624		;a5d6   ; HL = lee_del_teclado_v5; if (HL != 0) a 0xA624
	push de			;a5d9
	ld a,0fdh		;a5da
	ld (0a4c9h),a		;a5dc   ; lee_del_teclado_v1 = 253
	ld de,0a4c9h		;a5df   ; lee_del_teclado_v1
	ld a,00ah		;a5e2   ; Funcion de MSX-DOS: 10
	call bdos		;a5e4   ; bdos(10)
	ld e,00ah		;a5e7
	ld a,002h		;a5e9   ; Funcion de MSX-DOS: 2
	call bdos		;a5eb   ; bdos(2)
	pop de			;a5ee
	ld a,(0a4cbh)		;a5ef   ; lee_del_teclado_v3
	cp 01ah		;a5f2
	jp nz,lee_del_teclado_A5FB		;a5f4   ; if (lee_del_teclado_v3 != 26) a 0xA5FB
	ld hl,00000h		;a5f7
	ret			;a5fa   ; vuelve con 0
lee_del_teclado_A5FB:
	push de			;a5fb
	ld hl,0a4cbh		;a5fc   ; lee_del_teclado_v3
	ld (0a5cch),hl		;a5ff   ; lee_del_teclado_v5 = lee_del_teclado_v3
	ld hl,0a4cah		;a602   ; lee_del_teclado_v2
	ld l,(hl)			;a605
	ld h,000h		;a606
	ld de,0a4cbh		;a608   ; lee_del_teclado_v3
	add hl,de			;a60b
	ld (hl),00dh		;a60c   ; lee_del_teclado_v3[lee_del_teclado_v2] = 13
	ld hl,0a4cbh		;a60e   ; lee_del_teclado_v3
	ld a,(0a4cah)		;a611   ; lee_del_teclado_v2
	inc a			;a614
	ld e,a			;a615
	ld d,000h		;a616
	add hl,de			;a618
	ld (hl),00ah		;a619   ; lee_del_teclado_v3[lee_del_teclado_v2+1] = 10
	ld a,(0a4cah)		;a61b   ; lee_del_teclado_v2
	add a,002h		;a61e
	ld (0a4cah),a		;a620   ; lee_del_teclado_v2 = lee_del_teclado_v2+2
	pop de			;a623   ; HL = lee_del_teclado_v3+(lee_del_teclado_v2+1)
lee_del_teclado_A624:
	ex de,hl			;a624
	ld a,(0a4cah)		;a625   ; lee_del_teclado_v2
	ld e,a			;a628   ; Segundo parametro de min: lee_del_teclado_v2
	ld d,000h		;a629
	call min		;a62b   ; r3 = min(DE, lee_del_teclado_v2)
	ex de,hl			;a62e
	push de			;a62f
	ld c,e			;a630   ; Cuantos bytes: r3
	ld b,d			;a631
	ld hl,(0a5cah)		;a632   ; A donde: lee_del_teclado_v4
	ex de,hl			;a635
	ld hl,(0a5cch)		;a636   ; De donde: lee_del_teclado_v5
	call copia_memoria		;a639   ; copia_memoria(lee_del_teclado_v5, lee_del_teclado_v4, r3)
	pop de			;a63c
	ld hl,(0a5cch)		;a63d   ; lee_del_teclado_v5
	add hl,de			;a640
	ld (0a5cch),hl		;a641   ; lee_del_teclado_v5 += r3
	ld a,(0a4cah)		;a644   ; lee_del_teclado_v2
	sub e			;a647
	ld (0a4cah),a		;a648   ; lee_del_teclado_v2 = lee_del_teclado_v2-(char)r3
	or a			;a64b
	jp nz,lee_del_teclado_A655		;a64c   ; HL = lee_del_teclado_v5+r3; DE = r3; if ((lee_del_teclado_v2-(char)DE)) a 0xA655
	ld hl,00000h		;a64f
	ld (0a5cch),hl		;a652   ; lee_del_teclado_v5 = 0; HL = 0
lee_del_teclado_A655:
	ex de,hl			;a655
	ret			;a656   ; vuelve con DE

; ----------------------------------------------------------------------
; DATOS close_v1: Variable de close
;   0xa657..0xa659  (2 bytes)
DATA_close_v1:
	defb 000h,000h	; a657

; ======================================================================
; CODIGO 0xa659..0xa6b1  (88 bytes)
; ======================================================================


close:
	ld (0a657h),hl		;a659   ; close_v1 = HL
	call fcb_de		;a65c   ; r1 = fcb_de(HL, DE)
	ex de,hl			;a65f
	ld a,e			;a660
	or d			;a661
	jp nz,close_A669		;a662   ; DE = r1; if (DE != 0) a 0xA669
	ld hl,0ffffh		;a665
	ret			;a668   ; vuelve con -1
close_A669:
	ld a,(de)			;a669
	cp 011h		;a66a
	jp c,close_A674		;a66c   ; if (*DE < 17) a 0xA674
	ld c,000h		;a66f
	jp close_A69B		;a671   ; BC = (hi(BC):0); a 0xA69B
close_A674:
	push de			;a674
	ld a,010h		;a675   ; Funcion de MSX-DOS: 16
	call bdos		;a677   ; r2 = bdos(16)
	ld c,a			;a67a
	pop de			;a67b
	ld hl,00025h		;a67c
	add hl,de			;a67f
	ld a,(hl)			;a680
	and 080h		;a681
	jp z,close_A69B		;a683   ; BC = (hi(BC?):r2); if (!(*(DE+37)&128)) a 0xA69B
	push bc			;a686   ; Segundo parametro: BC
	push de			;a687
	ld hl,0000ch		;a688
	add hl,de			;a68b   ; Desde: DE+12
	ld de,00015h		;a68c   ; Cuantos bytes: 21
	ld c,000h		;a68f   ; Con que: 0
	call rellena_memoria		;a691   ; rellena_memoria(DE+12, 21, 0)
	pop de			;a694
	ld a,013h		;a695   ; Funcion de MSX-DOS: 19
	call bdos		;a697   ; bdos(19, BC)
	pop bc			;a69a   ; Fuera de la pila: un parametro
close_A69B:
	push bc			;a69b   ; Segundo parametro de suelta_fcb: BC
	ld hl,(0a657h)		;a69c   ; Primer parametro de suelta_fcb: close_v1
	call suelta_fcb		;a69f   ; suelta_fcb(close_v1, BC)
	pop bc			;a6a2   ; Fuera de la pila: un parametro
	ld a,c			;a6a3
	cp 0ffh		;a6a4
	jp nz,close_A6AD		;a6a6   ; if ((char)BC != 255) a 0xA6AD
	ld hl,0ffffh		;a6a9
	ret			;a6ac   ; vuelve con -1
close_A6AD:
	ld hl,00000h		;a6ad
	ret			;a6b0   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS creat_v1: Variable de creat
;   0xa6b1..0xa6b3  (2 bytes)
DATA_creat_v1:
	defb 000h,000h	; a6b1

; ----------------------------------------------------------------------
; DATOS creat_v2: Variable de creat
;   0xa6b3..0xa6b5  (2 bytes)
DATA_creat_v2:
	defb 000h,000h	; a6b3

; ----------------------------------------------------------------------
; DATOS creat_v3: Variable de creat
;   0xa6b5..0xa6b7  (2 bytes)
DATA_creat_v3:
	defb 000h,000h	; a6b5

; ======================================================================
; CODIGO 0xa6b7..0xa726  (111 bytes)
; ======================================================================


creat:
	ld (0a6b5h),hl		;a6b7   ; creat_v3 = HL
	call fcb_nuevo		;a6ba   ; r1 = fcb_nuevo()
	ld (0a6b3h),hl		;a6bd   ; creat_v2 = r1
	ld a,l			;a6c0
	and h			;a6c1
	inc a			;a6c2
	jp nz,creat_A6CA		;a6c3   ; if (r1 != -1) a 0xA6CA
	ld hl,0ffffh		;a6c6
	ret			;a6c9   ; vuelve con -1
creat_A6CA:
	ld hl,(0a6b3h)		;a6ca   ; creat_v2
	add hl,hl			;a6cd
	ld de,0abb0h		;a6ce   ; free_v2
	add hl,de			;a6d1
	ld a,(hl)			;a6d2
	inc hl			;a6d3
	ld h,(hl)			;a6d4
	ld l,a			;a6d5   ; Segundo parametro de nombre_a_fcb: free_v2[creat_v2]
	ld (0a6b1h),hl		;a6d6   ; creat_v1 = free_v2[creat_v2]
	ex de,hl			;a6d9
	ld hl,(0a6b5h)		;a6da   ; Primer parametro de nombre_a_fcb: creat_v3
	call nombre_a_fcb		;a6dd   ; r2 = nombre_a_fcb(creat_v3, free_v2[creat_v2])
	ld a,l			;a6e0
	or h			;a6e1
	jp z,creat_A6EF		;a6e2   ; if (r2 == 0) a 0xA6EF
	ld hl,(0a6b3h)		;a6e5   ; Primer parametro de suelta_fcb: creat_v2
	call suelta_fcb		;a6e8   ; r3 = suelta_fcb(creat_v2)
	ld hl,0ffffh		;a6eb
	ret			;a6ee   ; vuelve con -1
creat_A6EF:
	ld hl,(0a6b1h)		;a6ef   ; creat_v1
	ld de,00025h		;a6f2
	add hl,de			;a6f5
	ld (hl),002h		;a6f6   ; *(creat_v1+37) = 2
	ld hl,(0a6b1h)		;a6f8   ; creat_v1
	ld a,(hl)			;a6fb
	cp 011h		;a6fc
	jp nc,creat_A722		;a6fe   ; DE = 37; if (*creat_v1 >= 17) a 0xA722
	ld hl,(0a6b1h)		;a701   ; creat_v1
	ex de,hl			;a704
	ld a,013h		;a705   ; Funcion de MSX-DOS: 19
	call bdos		;a707   ; bdos(19)
	ld hl,(0a6b1h)		;a70a   ; creat_v1
	ex de,hl			;a70d
	ld a,016h		;a70e   ; Funcion de MSX-DOS: 22
	call bdos		;a710   ; r5 = bdos(22)
	cp 0ffh		;a713
	jp nz,creat_A722		;a715   ; if (r5 != 255) a 0xA722
	ld hl,(0a6b3h)		;a718   ; Primer parametro de suelta_fcb: creat_v2
	call suelta_fcb		;a71b   ; r6 = suelta_fcb(creat_v2)
	ld hl,0ffffh		;a71e
	ret			;a721   ; vuelve con -1
creat_A722:
	ld hl,(0a6b3h)		;a722   ; creat_v2
	ret			;a725   ; vuelve con creat_v2

; ----------------------------------------------------------------------
; DATOS open_v1: Variable de open
;   0xa726..0xa728  (2 bytes)
DATA_open_v1:
	defb 000h,000h	; a726

; ----------------------------------------------------------------------
; DATOS open_v2: Variable de open
;   0xa728..0xa72a  (2 bytes)
DATA_open_v2:
	defb 000h,000h	; a728

; ----------------------------------------------------------------------
; DATOS open_v3: Variable de open
;   0xa72a..0xa72c  (2 bytes)
DATA_open_v3:
	defb 000h,000h	; a72a

; ----------------------------------------------------------------------
; DATOS open_v4: Variable de open
;   0xa72c..0xa72e  (2 bytes)
DATA_open_v4:
	defb 000h,000h	; a72c

; ======================================================================
; CODIGO 0xa72e..0xa7c0  (146 bytes)
; ======================================================================


open:
	ld (0a72ch),hl		;a72e   ; open_v4 = HL
	ex de,hl			;a731
	ld (0a72ah),hl		;a732   ; open_v3 = DE
	inc h			;a735
	dec h			;a736
	jp m,open_A747		;a737   ; DE = HL; if (DE < 0) a 0xA747
	ld hl,(0a72ah)		;a73a   ; open_v3
	ex de,hl			;a73d
	ld hl,00002h		;a73e
	call compara_con_signo		;a741
	jp nc,open_A74B		;a744   ; if (2 >= open_v3) a 0xA74B
open_A747:
	ld hl,0ffffh		;a747
	ret			;a74a   ; vuelve con -1
open_A74B:
	call fcb_nuevo		;a74b   ; r1 = fcb_nuevo()
	ld (0a728h),hl		;a74e   ; open_v2 = r1
	ld a,l			;a751
	and h			;a752
	inc a			;a753
	jp nz,open_A75B		;a754   ; if (r1 != -1) a 0xA75B
	ld hl,0ffffh		;a757
	ret			;a75a   ; vuelve con -1
open_A75B:
	ld hl,(0a728h)		;a75b   ; open_v2
	add hl,hl			;a75e
	ld de,0abb0h		;a75f   ; free_v2
	add hl,de			;a762
	ld a,(hl)			;a763
	inc hl			;a764
	ld h,(hl)			;a765
	ld l,a			;a766   ; Segundo parametro de nombre_a_fcb: free_v2[open_v2]
	ld (0a726h),hl		;a767   ; open_v1 = free_v2[open_v2]
	ex de,hl			;a76a
	ld hl,(0a72ch)		;a76b   ; Primer parametro de nombre_a_fcb: open_v4
	call nombre_a_fcb		;a76e   ; r2 = nombre_a_fcb(open_v4, free_v2[open_v2])
	ld a,l			;a771
	or h			;a772
	jp z,open_A780		;a773   ; if (r2 == 0) a 0xA780
	ld hl,(0a728h)		;a776   ; Primer parametro de suelta_fcb: open_v2
	call suelta_fcb		;a779   ; r3 = suelta_fcb(open_v2)
	ld hl,0ffffh		;a77c
	ret			;a77f   ; vuelve con -1
open_A780:
	ld hl,(0a72ah)		;a780   ; open_v3
	inc hl			;a783
	ld a,l			;a784
	ld hl,(0a726h)		;a785   ; open_v1
	ld de,00025h		;a788
	add hl,de			;a78b
	ld (hl),a			;a78c   ; *(open_v1+37) = (char)(open_v3+1)
	ld hl,(0a726h)		;a78d   ; open_v1
	ld a,(hl)			;a790
	cp 011h		;a791
	jp nc,open_A7AE		;a793   ; DE = 37; if (*open_v1 >= 17) a 0xA7AE
	ld hl,(0a726h)		;a796   ; open_v1
	ex de,hl			;a799
	ld a,00fh		;a79a   ; Funcion de MSX-DOS: 15
	call bdos		;a79c   ; r4 = bdos(15)
	cp 0ffh		;a79f
	jp nz,open_A7AE		;a7a1   ; if (r4 != 255) a 0xA7AE
	ld hl,(0a728h)		;a7a4   ; Primer parametro de suelta_fcb: open_v2
	call suelta_fcb		;a7a7   ; r5 = suelta_fcb(open_v2)
	ld hl,0ffffh		;a7aa
	ret			;a7ad   ; vuelve con -1
open_A7AE:
	ld hl,(0a728h)		;a7ae   ; open_v2
	ret			;a7b1   ; vuelve con open_v2
es_dispositivo:
	call fcb_de		;a7b2   ; r1 = fcb_de(HL, DE)
	ld a,(hl)			;a7b5
	cp 011h		;a7b6
	jp c,es_dispositivo_A7BE		;a7b8   ; if (*r1 < 17) a 0xA7BE
	ld a,001h		;a7bb
	ret			;a7bd   ; vuelve con 1
es_dispositivo_A7BE:
	xor a			;a7be
	ret			;a7bf   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS nombre_a_fcb_v1: Variable de nombre_a_fcb
;   0xa7c0..0xa7c2  (2 bytes)
DATA_nombre_a_fcb_v1:
	defb 000h,000h	; a7c0

; ----------------------------------------------------------------------
; DATOS nombre_a_fcb_v2: Variable de nombre_a_fcb
;   0xa7c2..0xa7c4  (2 bytes)
DATA_nombre_a_fcb_v2:
	defb 000h,000h	; a7c2

; ----------------------------------------------------------------------
; DATOS nombre_a_fcb_v3: Variable de nombre_a_fcb
;   0xa7c4..0xa7c6  (2 bytes)
DATA_nombre_a_fcb_v3:
	defb 000h,000h	; a7c4

; ======================================================================
; CODIGO 0xa7c6..0xa8af  (233 bytes)
; ======================================================================


nombre_a_fcb:
	ld (0a7c4h),hl		;a7c6   ; nombre_a_fcb_v3 = HL
	ex de,hl			;a7c9
	ld (0a7c2h),hl		;a7ca   ; nombre_a_fcb_v2 = DE
	ld hl,(0a7c4h)		;a7cd   ; nombre_a_fcb_v3
	ld (0a7c0h),hl		;a7d0   ; nombre_a_fcb_v1 = nombre_a_fcb_v3
	ld c,000h		;a7d3   ; Con que: 0
	ld de,00026h		;a7d5   ; Cuantos bytes: 38
	ld hl,(0a7c2h)		;a7d8   ; Desde: nombre_a_fcb_v2
	call rellena_memoria		;a7db   ; rellena_memoria(nombre_a_fcb_v2, 38, 0)
	ld c,020h		;a7de   ; Con que: 32
	ld de,0000bh		;a7e0   ; Cuantos bytes: 11
	ld hl,(0a7c2h)		;a7e3   ; nombre_a_fcb_v2
	inc hl			;a7e6   ; Desde: nombre_a_fcb_v2+1
	call rellena_memoria		;a7e7   ; rellena_memoria(nombre_a_fcb_v2+1, 11, 32)
	ld hl,(0a7c0h)		;a7ea   ; Primer parametro de que_dispositivo: nombre_a_fcb_v1
	call que_dispositivo		;a7ed   ; r3 = que_dispositivo(nombre_a_fcb_v1, DE?)
	ld hl,(0a7c2h)		;a7f0   ; nombre_a_fcb_v2
	ld (hl),a			;a7f3   ; *nombre_a_fcb_v2 = r3
	or a			;a7f4
	jp z,nombre_a_fcb_A805		;a7f5   ; if (!r3) a 0xA805
	ld hl,(0a7c0h)		;a7f8   ; nombre_a_fcb_v1
	inc hl			;a7fb
	inc hl			;a7fc
	inc hl			;a7fd
	inc hl			;a7fe
	ld (0a7c0h),hl		;a7ff   ; nombre_a_fcb_v1 += 4
	jp nombre_a_fcb_A835		;a802   ; a 0xA835
nombre_a_fcb_A805:
	ld hl,(0a7c0h)		;a805   ; nombre_a_fcb_v1
	ld a,(hl)			;a808
	or a			;a809
	jp z,nombre_a_fcb_A835		;a80a   ; if (!*nombre_a_fcb_v1) a 0xA835
	ld hl,(0a7c0h)		;a80d   ; nombre_a_fcb_v1
	inc hl			;a810
	ld a,(hl)			;a811
	cp 03ah		;a812
	jp nz,nombre_a_fcb_A835		;a814   ; if (*(nombre_a_fcb_v1+1) != 58':') a 0xA835
	ld hl,(0a7c0h)		;a817   ; nombre_a_fcb_v1
	ld a,(hl)			;a81a   ; Letra: *nombre_a_fcb_v1
	call toupper		;a81b   ; r4 = toupper(*nombre_a_fcb_v1)
	add a,0c0h		;a81e
	ld hl,(0a7c2h)		;a820   ; nombre_a_fcb_v2
	ld (hl),a			;a823   ; *nombre_a_fcb_v2 = r4-64
	cp 011h		;a824
	jp c,nombre_a_fcb_A82D		;a826   ; if ((r4-64) < 17) a 0xA82D
	ld hl,0ffffh		;a829
	ret			;a82c   ; vuelve con -1
nombre_a_fcb_A82D:
	ld hl,(0a7c0h)		;a82d   ; nombre_a_fcb_v1
	inc hl			;a830
	inc hl			;a831
	ld (0a7c0h),hl		;a832   ; nombre_a_fcb_v1 += 2
nombre_a_fcb_A835:
	ld bc,00008h		;a835   ; Tercer parametro de trozo_de_nombre: 8
	ld hl,(0a7c2h)		;a838   ; nombre_a_fcb_v2
	inc hl			;a83b   ; Segundo parametro de trozo_de_nombre: nombre_a_fcb_v2+1
	ex de,hl			;a83c
	ld hl,(0a7c0h)		;a83d   ; Primer parametro de trozo_de_nombre: nombre_a_fcb_v1
	call trozo_de_nombre		;a840   ; r5 = trozo_de_nombre(nombre_a_fcb_v1, nombre_a_fcb_v2+1, 8)
	ld (0a7c0h),hl		;a843   ; nombre_a_fcb_v1 = r5
	ld a,l			;a846
	or h			;a847
	jp z,nombre_a_fcb_A879		;a848   ; if (r5 == 0) a 0xA879
	ld hl,(0a7c0h)		;a84b   ; nombre_a_fcb_v1
	ld a,(hl)			;a84e
	cp 02eh		;a84f
	jp nz,nombre_a_fcb_A871		;a851   ; if (*nombre_a_fcb_v1 != 46'.') a 0xA871
	ld bc,00003h		;a854   ; Tercer parametro de trozo_de_nombre: 3
	ld hl,(0a7c2h)		;a857   ; nombre_a_fcb_v2
	ld de,00009h		;a85a
	add hl,de			;a85d   ; Segundo parametro de trozo_de_nombre: nombre_a_fcb_v2+9
	ex de,hl			;a85e
	ld hl,(0a7c0h)		;a85f   ; nombre_a_fcb_v1
	inc hl			;a862   ; Primer parametro de trozo_de_nombre: nombre_a_fcb_v1+1
	ld (0a7c0h),hl		;a863   ; nombre_a_fcb_v1++
	call trozo_de_nombre		;a866   ; r6 = trozo_de_nombre(nombre_a_fcb_v1+1, nombre_a_fcb_v2+9, 3)
	ld (0a7c0h),hl		;a869   ; nombre_a_fcb_v1 = r6
	ld a,l			;a86c
	or h			;a86d
	jp z,nombre_a_fcb_A879		;a86e   ; if (r6 == 0) a 0xA879
nombre_a_fcb_A871:
	ld hl,(0a7c0h)		;a871   ; nombre_a_fcb_v1
	ld a,(hl)			;a874
	or a			;a875
	jp z,nombre_a_fcb_A87D		;a876   ; if (!*nombre_a_fcb_v1) a 0xA87D
nombre_a_fcb_A879:
	ld hl,0ffffh		;a879
	ret			;a87c   ; vuelve con -1
nombre_a_fcb_A87D:
	ld hl,(0a7c4h)		;a87d   ; nombre_a_fcb_v3
	ld (0a7c0h),hl		;a880   ; nombre_a_fcb_v1 = nombre_a_fcb_v3
nombre_a_fcb_A883:
	ld hl,(0a7c0h)		;a883   ; nombre_a_fcb_v1
	ld a,(hl)			;a886
	or a			;a887
	jp z,nombre_a_fcb_A8AB		;a888   ; if (!*nombre_a_fcb_v1) a 0xA8AB
	ld hl,(0a7c0h)		;a88b   ; nombre_a_fcb_v1
	ld a,(hl)			;a88e
	cp 03fh		;a88f
	jp z,nombre_a_fcb_A89D		;a891   ; if (*nombre_a_fcb_v1 == 63'?') a 0xA89D
	ld hl,(0a7c0h)		;a894   ; nombre_a_fcb_v1
	ld a,(hl)			;a897
	cp 02ah		;a898
	jp nz,nombre_a_fcb_A8A1		;a89a   ; if (*nombre_a_fcb_v1 != 42'*') a 0xA8A1
nombre_a_fcb_A89D:
	ld hl,0fffeh		;a89d
	ret			;a8a0   ; vuelve con -2
nombre_a_fcb_A8A1:
	ld hl,(0a7c0h)		;a8a1   ; nombre_a_fcb_v1
	inc hl			;a8a4
	ld (0a7c0h),hl		;a8a5   ; nombre_a_fcb_v1++
	jp nombre_a_fcb_A883		;a8a8   ; a 0xA883
nombre_a_fcb_A8AB:
	ld hl,00000h		;a8ab
	ret			;a8ae   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v1: Variable de trozo_de_nombre
;   0xa8af..0xa8b1  (2 bytes)
DATA_trozo_de_nombre_v1:
	defb 000h,000h	; a8af

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v2: Variable de trozo_de_nombre
;   0xa8b1..0xa8b3  (2 bytes)
DATA_trozo_de_nombre_v2:
	defb 000h,000h	; a8b1

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v3: Variable de trozo_de_nombre
;   0xa8b3..0xa8b5  (2 bytes)
DATA_trozo_de_nombre_v3:
	defb 000h,000h	; a8b3

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v4: Variable de trozo_de_nombre
;   0xa8b5..0xa8b7  (2 bytes)
DATA_trozo_de_nombre_v4:
	defb 000h,000h	; a8b5

; ======================================================================
; CODIGO 0xa8b7..0xa951  (154 bytes)
; ======================================================================


trozo_de_nombre:
	ld (0a8b5h),hl		;a8b7   ; trozo_de_nombre_v4 = HL
	ex de,hl			;a8ba
	ld (0a8b3h),hl		;a8bb   ; trozo_de_nombre_v3 = DE
	ld l,c			;a8be
	ld h,b			;a8bf
	ld (0a8b1h),hl		;a8c0   ; trozo_de_nombre_v2 = BC
	ld hl,00000h		;a8c3
	ld (0a8afh),hl		;a8c6   ; trozo_de_nombre_v1 = 0; DE = HL
trozo_de_nombre_A8C9:
	ld hl,(0a8b5h)		;a8c9   ; trozo_de_nombre_v4
	ld a,(hl)			;a8cc
	or a			;a8cd
	jp z,trozo_de_nombre_A94D		;a8ce   ; if (!*trozo_de_nombre_v4) a 0xA94D
	ld hl,(0a8b5h)		;a8d1   ; trozo_de_nombre_v4
	ld a,(hl)			;a8d4
	cp 020h		;a8d5
	jp z,trozo_de_nombre_A94D		;a8d7   ; if (*trozo_de_nombre_v4 == 32) a 0xA94D
	ld hl,(0a8b5h)		;a8da   ; trozo_de_nombre_v4
	ld a,(hl)			;a8dd
	cp 02eh		;a8de
	jp z,trozo_de_nombre_A94D		;a8e0   ; if (*trozo_de_nombre_v4 == 46'.') a 0xA94D
	ld hl,(0a8b5h)		;a8e3   ; trozo_de_nombre_v4
	ld a,(hl)			;a8e6
	cp 03ah		;a8e7
	jp z,trozo_de_nombre_A94D		;a8e9   ; if (*trozo_de_nombre_v4 == 58':') a 0xA94D
	ld hl,(0a8b5h)		;a8ec   ; trozo_de_nombre_v4
	ld a,(hl)			;a8ef
	cp 03bh		;a8f0
	jp z,trozo_de_nombre_A94D		;a8f2   ; if (*trozo_de_nombre_v4 == 59';') a 0xA94D
	ld hl,(0a8b1h)		;a8f5   ; trozo_de_nombre_v2
	ex de,hl			;a8f8
	ld hl,(0a8afh)		;a8f9   ; trozo_de_nombre_v1
	ld a,l			;a8fc
	sub e			;a8fd
	ld a,h			;a8fe
	sbc a,d			;a8ff
	jp c,trozo_de_nombre_A907		;a900   ; if (trozo_de_nombre_v1 < trozo_de_nombre_v2u) a 0xA907
	ld hl,00000h		;a903
	ret			;a906   ; vuelve con 0
trozo_de_nombre_A907:
	ld hl,(0a8b5h)		;a907   ; trozo_de_nombre_v4
	ld a,(hl)			;a90a   ; Letra: *trozo_de_nombre_v4
	inc hl			;a90b
	ld (0a8b5h),hl		;a90c   ; trozo_de_nombre_v4++
	call toupper		;a90f   ; r1 = toupper(*trozo_de_nombre_v4)
	ld hl,(0a8b3h)		;a912   ; trozo_de_nombre_v3
	ld (hl),a			;a915   ; *trozo_de_nombre_v3 = r1
	cp 02ah		;a916
	jp nz,trozo_de_nombre_A93C		;a918   ; if (r1 != 42'*') a 0xA93C
trozo_de_nombre_A91B:
	ld hl,(0a8b1h)		;a91b   ; trozo_de_nombre_v2
	ex de,hl			;a91e
	ld hl,(0a8afh)		;a91f   ; trozo_de_nombre_v1
	ld a,l			;a922
	sub e			;a923
	ld a,h			;a924
	sbc a,d			;a925
	jp nc,trozo_de_nombre_A8C9		;a926   ; DE = trozo_de_nombre_v2; if (trozo_de_nombre_v1 >= DEu) a 0xA8C9
	ld hl,(0a8b3h)		;a929   ; trozo_de_nombre_v3
	ld (hl),03fh		;a92c   ; *trozo_de_nombre_v3 = 63
	inc hl			;a92e
	ld (0a8b3h),hl		;a92f   ; trozo_de_nombre_v3++
	ld hl,(0a8afh)		;a932   ; trozo_de_nombre_v1
	inc hl			;a935
	ld (0a8afh),hl		;a936   ; trozo_de_nombre_v1++
	jp trozo_de_nombre_A91B		;a939   ; a 0xA91B
trozo_de_nombre_A93C:
	ld hl,(0a8b3h)		;a93c   ; trozo_de_nombre_v3
	inc hl			;a93f
	ld (0a8b3h),hl		;a940   ; trozo_de_nombre_v3++
	ld hl,(0a8afh)		;a943   ; trozo_de_nombre_v1
	inc hl			;a946
	ld (0a8afh),hl		;a947   ; trozo_de_nombre_v1++
	jp trozo_de_nombre_A8C9		;a94a   ; a 0xA8C9
trozo_de_nombre_A94D:
	ld hl,(0a8b5h)		;a94d   ; trozo_de_nombre_v4
	ret			;a950   ; vuelve con trozo_de_nombre_v4

; ----------------------------------------------------------------------
; DATOS que_dispositivo_v1: Variable de que_dispositivo
;   0xa951..0xa953  (2 bytes)
DATA_que_dispositivo_v1:
	defb 000h,000h	; a951

; ======================================================================
; CODIGO 0xa953..0xa9d4  (129 bytes)
; ======================================================================


que_dispositivo:
	ld (0a951h),hl		;a953   ; que_dispositivo_v1 = HL
	ex de,hl			;a956
	ld hl,0a9f7h		;a957   ; Primer parametro de mismo_nombre: txt_A9F7
	call mismo_nombre		;a95a   ; r1 = mismo_nombre(txt_A9F7, HL)
	or a			;a95d
	jp z,que_dispositivo_A964		;a95e   ; if (!r1) a 0xA964
	ld a,011h		;a961
	ret			;a963   ; vuelve con 17
que_dispositivo_A964:
	ld hl,(0a951h)		;a964   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;a967
	ld hl,0a9f2h		;a968   ; Primer parametro de mismo_nombre: txt_A9F2
	call mismo_nombre		;a96b   ; r2 = mismo_nombre(txt_A9F2, que_dispositivo_v1)
	or a			;a96e
	jp nz,que_dispositivo_A980		;a96f   ; if (r2) a 0xA980
	ld hl,(0a951h)		;a972   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;a975
	ld hl,0a9edh		;a976   ; Primer parametro de mismo_nombre: txt_A9ED
	call mismo_nombre		;a979   ; r3 = mismo_nombre(txt_A9ED, que_dispositivo_v1)
	or a			;a97c
	jp z,que_dispositivo_A983		;a97d   ; if (!r3) a 0xA983
que_dispositivo_A980:
	ld a,012h		;a980
	ret			;a982   ; vuelve con 18
que_dispositivo_A983:
	ld hl,(0a951h)		;a983   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;a986
	ld hl,0a9e8h		;a987   ; Primer parametro de mismo_nombre: txt_A9E8
	call mismo_nombre		;a98a   ; r4 = mismo_nombre(txt_A9E8, que_dispositivo_v1)
	or a			;a98d
	jp nz,que_dispositivo_A99F		;a98e   ; if (r4) a 0xA99F
	ld hl,(0a951h)		;a991   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;a994
	ld hl,0a9e3h		;a995   ; Primer parametro de mismo_nombre: txt_A9E3
	call mismo_nombre		;a998   ; r5 = mismo_nombre(txt_A9E3, que_dispositivo_v1)
	or a			;a99b
	jp z,que_dispositivo_A9A2		;a99c   ; if (!r5) a 0xA9A2
que_dispositivo_A99F:
	ld a,013h		;a99f
	ret			;a9a1   ; vuelve con 19
que_dispositivo_A9A2:
	ld hl,(0a951h)		;a9a2   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;a9a5
	ld hl,0a9deh		;a9a6   ; Primer parametro de mismo_nombre: txt_A9DE
	call mismo_nombre		;a9a9   ; r6 = mismo_nombre(txt_A9DE, que_dispositivo_v1)
	or a			;a9ac
	jp nz,que_dispositivo_A9BE		;a9ad   ; if (r6) a 0xA9BE
	ld hl,(0a951h)		;a9b0   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;a9b3
	ld hl,0a9d9h		;a9b4   ; Primer parametro de mismo_nombre: txt_A9D9
	call mismo_nombre		;a9b7   ; r7 = mismo_nombre(txt_A9D9, que_dispositivo_v1)
	or a			;a9ba
	jp z,que_dispositivo_A9C1		;a9bb   ; if (!r7) a 0xA9C1
que_dispositivo_A9BE:
	ld a,014h		;a9be
	ret			;a9c0   ; vuelve con 20
que_dispositivo_A9C1:
	ld hl,(0a951h)		;a9c1   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;a9c4
	ld hl,0a9d4h		;a9c5   ; Primer parametro de mismo_nombre: txt_A9D4
	call mismo_nombre		;a9c8   ; r8 = mismo_nombre(txt_A9D4, que_dispositivo_v1)
	or a			;a9cb
	jp z,que_dispositivo_A9D2		;a9cc   ; if (!r8) a 0xA9D2
	ld a,015h		;a9cf
	ret			;a9d1   ; vuelve con 21
que_dispositivo_A9D2:
	xor a			;a9d2
	ret			;a9d3   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS txt_A9D4: "nul:"
;   0xa9d4..0xa9d9  (5 bytes)
DATA_txt_A9D4:
	defb 06eh,075h,06ch,03ah,000h	; a9d4

; ----------------------------------------------------------------------
; DATOS txt_A9D9: "axi:"
;   0xa9d9..0xa9de  (5 bytes)
DATA_txt_A9D9:
	defb 061h,078h,069h,03ah,000h	; a9d9

; ----------------------------------------------------------------------
; DATOS txt_A9DE: "rdr:"
;   0xa9de..0xa9e3  (5 bytes)
DATA_txt_A9DE:
	defb 072h,064h,072h,03ah,000h	; a9de

; ----------------------------------------------------------------------
; DATOS txt_A9E3: "axo:"
;   0xa9e3..0xa9e8  (5 bytes)
DATA_txt_A9E3:
	defb 061h,078h,06fh,03ah,000h	; a9e3

; ----------------------------------------------------------------------
; DATOS txt_A9E8: "pun:"
;   0xa9e8..0xa9ed  (5 bytes)
DATA_txt_A9E8:
	defb 070h,075h,06eh,03ah,000h	; a9e8

; ----------------------------------------------------------------------
; DATOS txt_A9ED: "prn:"
;   0xa9ed..0xa9f2  (5 bytes)
DATA_txt_A9ED:
	defb 070h,072h,06eh,03ah,000h	; a9ed

; ----------------------------------------------------------------------
; DATOS txt_A9F2: "lst:"
;   0xa9f2..0xa9f7  (5 bytes)
DATA_txt_A9F2:
	defb 06ch,073h,074h,03ah,000h	; a9f2

; ----------------------------------------------------------------------
; DATOS txt_A9F7: "con:"
;   0xa9f7..0xa9fc  (5 bytes)
DATA_txt_A9F7:
	defb 063h,06fh,06eh,03ah,000h	; a9f7

; ----------------------------------------------------------------------
; DATOS mismo_nombre_v1: Variable de mismo_nombre
;   0xa9fc..0xa9fe  (2 bytes)
DATA_mismo_nombre_v1:
	defb 000h,000h	; a9fc

; ----------------------------------------------------------------------
; DATOS mismo_nombre_v2: Variable de mismo_nombre
;   0xa9fe..0xaa00  (2 bytes)
DATA_mismo_nombre_v2:
	defb 000h,000h	; a9fe

; ======================================================================
; CODIGO 0xaa00..0xaa2b  (43 bytes)
; ======================================================================


mismo_nombre:
	ld (0a9feh),hl		;aa00   ; mismo_nombre_v2 = HL
	ex de,hl			;aa03
	ld (0a9fch),hl		;aa04   ; mismo_nombre_v1 = DE
mismo_nombre_AA07:
	ld hl,(0a9feh)		;aa07   ; mismo_nombre_v2
	ld a,(hl)			;aa0a
	or a			;aa0b
	jp z,mismo_nombre_AA28		;aa0c   ; if (!*mismo_nombre_v2) a 0xAA28
	ld hl,(0a9fch)		;aa0f   ; mismo_nombre_v1
	ld a,(hl)			;aa12   ; Letra: *mismo_nombre_v1
	inc hl			;aa13
	ld (0a9fch),hl		;aa14   ; mismo_nombre_v1++
	call tolower		;aa17   ; r1 = tolower(*mismo_nombre_v1)
	ld hl,(0a9feh)		;aa1a   ; mismo_nombre_v2
	ld e,(hl)			;aa1d
	inc hl			;aa1e
	ld (0a9feh),hl		;aa1f   ; mismo_nombre_v2++
	cp e			;aa22
	jp z,mismo_nombre_AA07		;aa23   ; if (r1 == *mismo_nombre_v2) a 0xAA07
	xor a			;aa26
	ret			;aa27   ; vuelve con 0
mismo_nombre_AA28:
	ld a,001h		;aa28
	ret			;aa2a   ; vuelve con 1

; ----------------------------------------------------------------------
; DATOS fcb_de_v1: Variable de fcb_de
;   0xaa2b..0xaa2d  (2 bytes)
DATA_fcb_de_v1:
	defb 000h,000h	; aa2b

; ======================================================================
; CODIGO 0xaa2d..0xaa53  (38 bytes)
; ======================================================================


fcb_de:
	ld (0aa2bh),hl		;aa2d   ; fcb_de_v1 = HL
	inc h			;aa30
	dec h			;aa31
	jp m,fcb_de_AA42		;aa32   ; if (HL < 0) a 0xAA42
	ld hl,(0aa2bh)		;aa35   ; fcb_de_v1
	ex de,hl			;aa38
	ld hl,00014h		;aa39
	call compara_con_signo		;aa3c
	jp nc,fcb_de_AA46		;aa3f   ; if (20 >= fcb_de_v1) a 0xAA46
fcb_de_AA42:
	ld hl,00000h		;aa42
	ret			;aa45   ; vuelve con 0
fcb_de_AA46:
	ld hl,(0aa2bh)		;aa46   ; fcb_de_v1
	add hl,hl			;aa49
	ld de,0abb0h		;aa4a   ; free_v2
	add hl,de			;aa4d
	ld a,(hl)			;aa4e
	inc hl			;aa4f
	ld h,(hl)			;aa50
	ld l,a			;aa51
	ret			;aa52   ; vuelve con free_v2[fcb_de_v1]

; ----------------------------------------------------------------------
; DATOS suelta_fcb_v1: Variable de suelta_fcb
;   0xaa53..0xaa55  (2 bytes)
DATA_suelta_fcb_v1:
	defb 000h,000h	; aa53

; ======================================================================
; CODIGO 0xaa55..0xaa7f  (42 bytes)
; ======================================================================


suelta_fcb:
	ld (0aa53h),hl		;aa55   ; suelta_fcb_v1 = HL
	add hl,hl			;aa58
	ld de,0abb0h		;aa59   ; free_v2
	add hl,de			;aa5c
	ld a,(hl)			;aa5d
	inc hl			;aa5e
	or (hl)			;aa5f
	ret z			;aa60   ; if (free_v2[HL] == 0) vuelve
	ld hl,(0aa53h)		;aa61   ; suelta_fcb_v1
	add hl,hl			;aa64
	ld de,0abb0h		;aa65   ; free_v2
	add hl,de			;aa68
	ld e,(hl)			;aa69   ; Que: free_v2[suelta_fcb_v1]
	inc hl			;aa6a   ; Segundo parametro: vABB1+suelta_fcb_v1*2
	ld d,(hl)			;aa6b
	ex de,hl			;aa6c
	call free		;aa6d   ; r1 = free(free_v2[suelta_fcb_v1], vABB1+suelta_fcb_v1*2)
	ld hl,(0aa53h)		;aa70   ; suelta_fcb_v1
	add hl,hl			;aa73
	ld de,0abb0h		;aa74   ; free_v2
	add hl,de			;aa77
	ld de,00000h		;aa78
	ld (hl),e			;aa7b
	inc hl			;aa7c
	ld (hl),d			;aa7d   ; free_v2[suelta_fcb_v1] = 0
	ret			;aa7e

; ----------------------------------------------------------------------
; DATOS fcb_nuevo_v1: Variable de fcb_nuevo
;   0xaa7f..0xaa81  (2 bytes)
DATA_fcb_nuevo_v1:
	defb 000h,000h	; aa7f

; ======================================================================
; CODIGO 0xaa81..0xaad7  (86 bytes)
; ======================================================================


fcb_nuevo:
	ld hl,00000h		;aa81
	ld (0aa7fh),hl		;aa84   ; fcb_nuevo_v1 = 0
fcb_nuevo_AA87:
	ld hl,(0aa7fh)		;aa87   ; fcb_nuevo_v1
	ld a,l			;aa8a
	sub 014h		;aa8b
	ld a,h			;aa8d
	sbc a,000h		;aa8e
	jp nc,fcb_nuevo_AAAB		;aa90   ; if (fcb_nuevo_v1 >= 20) a 0xAAAB
	ld hl,(0aa7fh)		;aa93   ; fcb_nuevo_v1
	add hl,hl			;aa96
	ld de,0abb0h		;aa97   ; free_v2
	add hl,de			;aa9a
	ld a,(hl)			;aa9b
	inc hl			;aa9c
	or (hl)			;aa9d
	jp z,fcb_nuevo_AAAB		;aa9e   ; if (free_v2[fcb_nuevo_v1] == 0) a 0xAAAB
	ld hl,(0aa7fh)		;aaa1   ; fcb_nuevo_v1
	inc hl			;aaa4
	ld (0aa7fh),hl		;aaa5   ; fcb_nuevo_v1++
	jp fcb_nuevo_AA87		;aaa8   ; a 0xAA87
fcb_nuevo_AAAB:
	ld hl,(0aa7fh)		;aaab   ; fcb_nuevo_v1
	ld a,l			;aaae
	sub 014h		;aaaf
	ld a,h			;aab1
	sbc a,000h		;aab2
	jp nc,fcb_nuevo_AACF		;aab4   ; if (fcb_nuevo_v1 >= 20) a 0xAACF
	ld hl,00026h		;aab7   ; Cuantos bytes: 38
	call alloc		;aaba   ; r1 = alloc(38)
	ld c,l			;aabd
	ld b,h			;aabe
	ld hl,(0aa7fh)		;aabf   ; fcb_nuevo_v1
	add hl,hl			;aac2
	ld de,0abb0h		;aac3   ; free_v2
	add hl,de			;aac6
	ld (hl),c			;aac7
	inc hl			;aac8
	ld (hl),b			;aac9   ; free_v2[fcb_nuevo_v1] = r1
	ld a,c			;aaca
	or b			;aacb
	jp nz,fcb_nuevo_AAD3		;aacc   ; if (r1 != 0) a 0xAAD3
fcb_nuevo_AACF:
	ld hl,0ffffh		;aacf
	ret			;aad2   ; vuelve con -1
fcb_nuevo_AAD3:
	ld hl,(0aa7fh)		;aad3   ; fcb_nuevo_v1
	ret			;aad6   ; vuelve con fcb_nuevo_v1

; ----------------------------------------------------------------------
; DATOS kbhit_v1: Variable de kbhit
;   0xaad7..0xaad8  (1 bytes)
DATA_kbhit_v1:
	defb 000h	; aad7

; ======================================================================
; CODIGO 0xaad8..0xab30  (88 bytes)
; ======================================================================


kbhit:
	ld a,(0aad7h)		;aad8   ; kbhit_v1
	or a			;aadb
	jp nz,kbhit_AAE8		;aadc   ; if (kbhit_v1) a 0xAAE8
	ld a,00bh		;aadf   ; Funcion de MSX-DOS: 11
	call bdos		;aae1   ; r1 = bdos(11)
	or a			;aae4
	jp z,kbhit_AAEB		;aae5   ; if (!r1) a 0xAAEB
kbhit_AAE8:
	ld a,001h		;aae8
	ret			;aaea
kbhit_AAEB:
	xor a			;aaeb
	ret			;aaec
getch:
	ld a,(0aad7h)		;aaed   ; kbhit_v1
	ld l,a			;aaf0
	inc l			;aaf1
	dec l			;aaf2
	jp z,getch_AAFC		;aaf3   ; L = kbhit_v1; if (!kbhit_v1) a 0xAAFC
	xor a			;aaf6
	ld (0aad7h),a		;aaf7   ; kbhit_v1 = 0
	ld a,l			;aafa
	ret			;aafb
getch_AAFC:
	ld a,001h		;aafc
	jp bdos		;aafe   ; vuelve con bdos(1)
mira_control_c:
	ld a,00bh		;ab01   ; Funcion de MSX-DOS: 11
	call bdos		;ab03   ; r1 = bdos(11)
	or a			;ab06
	ret z			;ab07   ; if (!r1) vuelve
	ld a,001h		;ab08   ; Funcion de MSX-DOS: 1
	call bdos		;ab0a   ; r2 = bdos(1)
	ld (0aad7h),a		;ab0d   ; kbhit_v1 = r2
	cp 003h		;ab10
	ret nz			;ab12   ; if (r2 != 3) vuelve
	ld e,05eh		;ab13
	ld a,002h		;ab15   ; Funcion de MSX-DOS: 2
	call bdos		;ab17   ; bdos(2)
	ld e,043h		;ab1a
	ld a,002h		;ab1c   ; Funcion de MSX-DOS: 2
	call bdos		;ab1e   ; r4 = bdos(2)
	ld hl,00001h		;ab21
	jp _exit		;ab24   ; vuelve con _exit(1)
putch:
	push af			;ab27
	ld e,a			;ab28
	ld a,002h		;ab29   ; Funcion de MSX-DOS: 2
	call bdos		;ab2b   ; bdos(2)
	pop af			;ab2e
	ret			;ab2f

; ----------------------------------------------------------------------
; DATOS free_v1: Datos de free
;   0xab30..0xabb0  (128 bytes)
DATA_free_v1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aba0  ................

; ----------------------------------------------------------------------
; DATOS free_v2: Datos de free
;   0xabb0..0xabd8  (40 bytes)
DATA_free_v2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; abd0  ........

; ----------------------------------------------------------------------
; DATOS free_v3: Datos de free
;   0xabd8..0xabe7  (15 bytes)
DATA_free_v3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abd8  ...............

; ----------------------------------------------------------------------
; DATOS free_v4: Datos de free
;   0xabe7..0xabf6  (15 bytes)
DATA_free_v4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abe7  ...............

; ----------------------------------------------------------------------
; DATOS free_v5: Datos de free
;   0xabf6..0xac6e  (120 bytes)
DATA_free_v5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abf6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac66  ........

; ----------------------------------------------------------------------
; DATOS free_v6: Variable de free
;   0xac6e..0xac70  (2 bytes)
DATA_free_v6:
	defb 000h,000h	; ac6e

; ----------------------------------------------------------------------
; DATOS free_v7: Variable de free
;   0xac70..0xac72  (2 bytes)
DATA_free_v7:
	defb 000h,000h	; ac70

; ----------------------------------------------------------------------
; DATOS free_v8: Variable de free
;   0xac72..0xac74  (2 bytes)
DATA_free_v8:
	defb 000h,000h	; ac72

; ----------------------------------------------------------------------
; DATOS free_v9: Variable de free
;   0xac74..0xac76  (2 bytes)
DATA_free_v9:
	defb 000h,000h	; ac74

; ----------------------------------------------------------------------
; DATOS free_v10: Variable de free
;   0xac76..0xac78  (2 bytes)
DATA_free_v10:
	defb 000h,000h	; ac76

; ----------------------------------------------------------------------
; DATOS free_v11: Variable de free
;   0xac78..0xac7a  (2 bytes)
DATA_free_v11:
	defb 000h,000h	; ac78

; ----------------------------------------------------------------------
; DATOS free_v12: Variable de free
;   0xac7a..0xac7c  (2 bytes)
DATA_free_v12:
	defb 000h,000h	; ac7a

; ======================================================================
; CODIGO 0xac7c..0xae59  (477 bytes)
; ======================================================================


free:
	dec hl			;ac7c
	dec hl			;ac7d
	dec hl			;ac7e
	dec hl			;ac7f
	ld (0ac74h),hl		;ac80   ; free_v9 = HL-4
	ld hl,(0ac7ah)		;ac83   ; free_v12
	ld (0ac72h),hl		;ac86   ; free_v8 = free_v12
free_AC89:
	ld hl,(0ac74h)		;ac89   ; free_v9
	ex de,hl			;ac8c
	ld hl,(0ac72h)		;ac8d   ; free_v8
	ld a,l			;ac90
	sub e			;ac91
	ld a,h			;ac92
	sbc a,d			;ac93
	jp nc,free_ACA7		;ac94   ; if (free_v8 >= free_v9u) a 0xACA7
	ld hl,(0ac72h)		;ac97   ; free_v8
	ld e,(hl)			;ac9a
	inc hl			;ac9b
	ld d,(hl)			;ac9c
	ld hl,(0ac74h)		;ac9d   ; free_v9
	ld a,l			;aca0
	sub e			;aca1
	ld a,h			;aca2
	sbc a,d			;aca3
	jp c,free_ACE2		;aca4   ; DE = *(int*)free_v8; if (free_v9 < DEu) a 0xACE2
free_ACA7:
	ld hl,(0ac72h)		;aca7   ; free_v8
	ld e,(hl)			;acaa
	inc hl			;acab
	ld d,(hl)			;acac
	ld hl,(0ac72h)		;acad   ; free_v8
	ld a,l			;acb0
	sub e			;acb1
	ld a,h			;acb2
	sbc a,d			;acb3
	jp c,free_ACD5		;acb4   ; DE = *(int*)free_v8; if (free_v8 < DEu) a 0xACD5
	ld hl,(0ac74h)		;acb7   ; free_v9
	ex de,hl			;acba
	ld hl,(0ac72h)		;acbb   ; free_v8
	ld a,l			;acbe
	sub e			;acbf
	ld a,h			;acc0
	sbc a,d			;acc1
	jp c,free_ACE2		;acc2   ; DE = free_v9; if (free_v8 < DEu) a 0xACE2
	ld hl,(0ac72h)		;acc5   ; free_v8
	ld e,(hl)			;acc8
	inc hl			;acc9
	ld d,(hl)			;acca
	ld hl,(0ac74h)		;accb   ; free_v9
	ld a,l			;acce
	sub e			;accf
	ld a,h			;acd0
	sbc a,d			;acd1
	jp c,free_ACE2		;acd2   ; DE = *(int*)free_v8; if (free_v9 < DEu) a 0xACE2
free_ACD5:
	ld hl,(0ac72h)		;acd5   ; free_v8
	ld a,(hl)			;acd8
	inc hl			;acd9
	ld h,(hl)			;acda
	ld l,a			;acdb
	ld (0ac72h),hl		;acdc   ; free_v8 = *(int*)free_v8
	jp free_AC89		;acdf   ; a 0xAC89
free_ACE2:
	ld hl,(0ac72h)		;ace2   ; free_v8
	ld c,(hl)			;ace5
	inc hl			;ace6
	ld b,(hl)			;ace7
	ld hl,(0ac74h)		;ace8   ; free_v9
	inc hl			;aceb
	inc hl			;acec
	ld a,(hl)			;aced
	inc hl			;acee
	ld h,(hl)			;acef
	ld l,a			;acf0
	add hl,hl			;acf1
	add hl,hl			;acf2
	ex de,hl			;acf3
	ld hl,(0ac74h)		;acf4   ; free_v9
	add hl,de			;acf7
	call compara_bc_con_signo		;acf8
	jp nz,free_AD29		;acfb   ; if (free_v9+*(int*)(free_v9+2)*4 != *(int*)free_v8) a 0xAD29
	ld hl,(0ac72h)		;acfe   ; free_v8
	ld a,(hl)			;ad01
	inc hl			;ad02
	ld h,(hl)			;ad03
	ld l,a			;ad04
	inc hl			;ad05
	inc hl			;ad06
	ld e,(hl)			;ad07
	inc hl			;ad08
	ld d,(hl)			;ad09
	ld hl,(0ac74h)		;ad0a   ; free_v9
	inc hl			;ad0d
	inc hl			;ad0e
	ld a,(hl)			;ad0f
	add a,e			;ad10
	ld (hl),a			;ad11
	inc hl			;ad12
	ld a,(hl)			;ad13
	adc a,d			;ad14
	ld (hl),a			;ad15   ; *(int*)(free_v9+2) += *(int*)(*(int*)free_v8+2)
	ld hl,(0ac72h)		;ad16   ; free_v8
	ld a,(hl)			;ad19
	inc hl			;ad1a
	ld h,(hl)			;ad1b
	ld l,a			;ad1c
	ld e,(hl)			;ad1d
	inc hl			;ad1e
	ld d,(hl)			;ad1f
	ld hl,(0ac74h)		;ad20   ; free_v9
	ld (hl),e			;ad23
	inc hl			;ad24
	ld (hl),d			;ad25   ; *(int*)free_v9 = *(int*)*(int*)free_v8
	jp free_AD35		;ad26   ; DE = *(int*)*(int*)free_v8; a 0xAD35
free_AD29:
	ld hl,(0ac72h)		;ad29   ; free_v8
	ld e,(hl)			;ad2c
	inc hl			;ad2d
	ld d,(hl)			;ad2e
	ld hl,(0ac74h)		;ad2f   ; free_v9
	ld (hl),e			;ad32
	inc hl			;ad33
	ld (hl),d			;ad34   ; *(int*)free_v9 = *(int*)free_v8; DE = *(int*)free_v8
free_AD35:
	ld hl,(0ac72h)		;ad35   ; free_v8
	inc hl			;ad38
	inc hl			;ad39
	ld a,(hl)			;ad3a
	inc hl			;ad3b
	ld h,(hl)			;ad3c
	ld l,a			;ad3d
	add hl,hl			;ad3e
	add hl,hl			;ad3f
	ex de,hl			;ad40
	ld hl,(0ac72h)		;ad41   ; free_v8
	add hl,de			;ad44
	ex de,hl			;ad45
	ld hl,(0ac74h)		;ad46   ; free_v9
	call compara_con_signo		;ad49
	jp nz,free_AD72		;ad4c   ; DE = free_v8+*(int*)(free_v8+2)*4; if (free_v9 != DE) a 0xAD72
	ld hl,(0ac74h)		;ad4f   ; free_v9
	inc hl			;ad52
	inc hl			;ad53
	ld e,(hl)			;ad54
	inc hl			;ad55
	ld d,(hl)			;ad56
	ld hl,(0ac72h)		;ad57   ; free_v8
	inc hl			;ad5a
	inc hl			;ad5b
	ld a,(hl)			;ad5c
	add a,e			;ad5d
	ld (hl),a			;ad5e
	inc hl			;ad5f
	ld a,(hl)			;ad60
	adc a,d			;ad61
	ld (hl),a			;ad62   ; *(int*)(free_v8+2) += *(int*)(free_v9+2)
	ld hl,(0ac74h)		;ad63   ; free_v9
	ld e,(hl)			;ad66
	inc hl			;ad67
	ld d,(hl)			;ad68
	ld hl,(0ac72h)		;ad69   ; free_v8
	ld (hl),e			;ad6c
	inc hl			;ad6d
	ld (hl),d			;ad6e   ; *(int*)free_v8 = *(int*)free_v9
	jp free_AD7C		;ad6f   ; a 0xAD7C
free_AD72:
	ld hl,(0ac74h)		;ad72   ; free_v9
	ex de,hl			;ad75
	ld hl,(0ac72h)		;ad76   ; free_v8
	ld (hl),e			;ad79
	inc hl			;ad7a
	ld (hl),d			;ad7b   ; *(int*)free_v8 = free_v9
free_AD7C:
	ld hl,(0ac72h)		;ad7c   ; free_v8
	ld (0ac7ah),hl		;ad7f   ; free_v12 = free_v8
	ret			;ad82
alloc:
	inc hl			;ad83
	inc hl			;ad84
	inc hl			;ad85
	ld de,00004h		;ad86
	call divide_sin_signo		;ad89
	inc hl			;ad8c
	ld (0ac76h),hl		;ad8d   ; free_v10 = (HL+3)/4+1
	ld hl,(0ac7ah)		;ad90   ; free_v12
	ld (0ac78h),hl		;ad93   ; free_v11 = free_v12
	ld a,l			;ad96
	or h			;ad97
	jp nz,alloc_ADAD		;ad98   ; if (free_v12 != 0) a 0xADAD
	ld hl,0ac6eh		;ad9b   ; free_v6
	ld (0ac78h),hl		;ad9e   ; free_v11 = free_v6
	ld (0ac7ah),hl		;ada1   ; free_v12 = free_v6
	ld (0ac6eh),hl		;ada4   ; free_v6 = free_v6
	ld hl,00000h		;ada7
	ld (0ac70h),hl		;adaa   ; free_v7 = 0
alloc_ADAD:
	ld hl,(0ac78h)		;adad   ; free_v11
	ld c,(hl)			;adb0
	inc hl			;adb1
	ld b,(hl)			;adb2   ; BC = *(int*)free_v11
alloc_ADB3:
	ld l,c			;adb3
	ld h,b			;adb4
	inc hl			;adb5
	inc hl			;adb6
	ld e,(hl)			;adb7
	inc hl			;adb8
	ld d,(hl)			;adb9
	ld hl,(0ac76h)		;adba   ; free_v10
	ld a,e			;adbd
	sub l			;adbe
	ld a,d			;adbf
	sbc a,h			;adc0
	jp c,alloc_AE16		;adc1   ; DE = *(int*)(BC+2); if (DE < free_v10u) a 0xAE16
	ld l,c			;adc4
	ld h,b			;adc5
	inc hl			;adc6
	inc hl			;adc7
	ld e,(hl)			;adc8
	inc hl			;adc9
	ld d,(hl)			;adca
	ld hl,(0ac76h)		;adcb   ; free_v10
	call compara_con_signo		;adce
	jp nz,alloc_ADE2		;add1   ; DE = *(int*)(BC+2); if (free_v10 != DE) a 0xADE2
	ld l,c			;add4
	ld h,b			;add5
	ld e,(hl)			;add6
	inc hl			;add7
	ld d,(hl)			;add8
	ld hl,(0ac78h)		;add9   ; free_v11
	ld (hl),e			;addc
	inc hl			;addd
	ld (hl),d			;adde   ; *(int*)free_v11 = *(int*)BC
	jp alloc_AE09		;addf   ; a 0xAE09
alloc_ADE2:
	ld hl,(0ac76h)		;ade2   ; free_v10
	ex de,hl			;ade5
	ld l,c			;ade6
	ld h,b			;ade7
	inc hl			;ade8
	inc hl			;ade9
	ld a,(hl)			;adea
	sub e			;adeb
	ld (hl),a			;adec
	inc hl			;aded
	ld a,(hl)			;adee
	sbc a,d			;adef
	ld (hl),a			;adf0   ; *(int*)(BC+2) -= free_v10
	ld l,c			;adf1
	ld h,b			;adf2
	inc hl			;adf3
	inc hl			;adf4
	ld a,(hl)			;adf5
	inc hl			;adf6
	ld h,(hl)			;adf7
	ld l,a			;adf8
	add hl,hl			;adf9
	add hl,hl			;adfa
	add hl,bc			;adfb
	ld c,l			;adfc
	ld b,h			;adfd
	ld hl,(0ac76h)		;adfe   ; free_v10
	ex de,hl			;ae01
	ld l,c			;ae02
	ld h,b			;ae03
	inc hl			;ae04
	inc hl			;ae05
	ld (hl),e			;ae06
	inc hl			;ae07
	ld (hl),d			;ae08   ; *(int*)(*(int*)(BC+2)*4+BC+2) = free_v10; BC = *(int*)(BC+2)*4+BC
alloc_AE09:
	ld hl,(0ac78h)		;ae09   ; free_v11
	ld (0ac7ah),hl		;ae0c   ; free_v12 = free_v11
	ld l,c			;ae0f
	ld h,b			;ae10
	inc hl			;ae11
	inc hl			;ae12
	inc hl			;ae13
	inc hl			;ae14
	ret			;ae15   ; vuelve con BC+4
alloc_AE16:
	ld hl,(0ac7ah)		;ae16   ; free_v12
	call compara_bc_con_signo		;ae19
	jp nz,alloc_AE4C		;ae1c   ; if (free_v12 != BC) a 0xAE4C
	ld hl,(0ac76h)		;ae1f   ; free_v10
	add hl,hl			;ae22
	add hl,hl			;ae23   ; Primer parametro de sbrk: free_v10*4
	call sbrk		;ae24   ; r1 = sbrk(free_v10*4, DE)
	ld c,l			;ae27
	ld b,h			;ae28
	ld a,c			;ae29
	and b			;ae2a
	inc a			;ae2b
	jp nz,alloc_AE33		;ae2c   ; BC = r1; if (BC != -1) a 0xAE33
	ld hl,00000h		;ae2f
	ret			;ae32   ; vuelve con 0
alloc_AE33:
	ld hl,(0ac76h)		;ae33   ; Segundo parametro: free_v10
	ex de,hl			;ae36
	ld l,c			;ae37
	ld h,b			;ae38
	inc hl			;ae39
	inc hl			;ae3a
	ld (hl),e			;ae3b
	inc hl			;ae3c
	ld (hl),d			;ae3d   ; *(int*)(BC+2) = free_v10
	ld l,c			;ae3e
	ld h,b			;ae3f
	inc hl			;ae40
	inc hl			;ae41
	inc hl			;ae42
	inc hl			;ae43   ; Que: BC+4
	call free		;ae44   ; free(BC+4, free_v10)
	ld hl,(0ac7ah)		;ae47   ; free_v12
	ld c,l			;ae4a
	ld b,h			;ae4b   ; BC = free_v12
alloc_AE4C:
	ld l,c			;ae4c
	ld h,b			;ae4d
	ld (0ac78h),hl		;ae4e   ; free_v11 = BC
	ld l,c			;ae51
	ld h,b			;ae52
	ld c,(hl)			;ae53
	inc hl			;ae54
	ld b,(hl)			;ae55
	jp alloc_ADB3		;ae56   ; BC = *(int*)BC; a 0xADB3

; ----------------------------------------------------------------------
; DATOS sbrk_v1: Variable de sbrk
;   0xae59..0xae5b  (2 bytes)
DATA_sbrk_v1:
	defb 000h,000h	; ae59

; ----------------------------------------------------------------------
; DATOS sbrk_v2: Variable de sbrk
;   0xae5b..0xae5d  (2 bytes)
DATA_sbrk_v2:
	defb 0e8h,003h	; ae5b

; ----------------------------------------------------------------------
; DATOS sbrk_v3: Variable de sbrk
;   0xae5d..0xae5f  (2 bytes)
DATA_sbrk_v3:
	defb 094h,0b2h	; ae5d

; ======================================================================
; CODIGO 0xae5f..0xaed1  (114 bytes)
; ======================================================================


sbrk:
	ld (0ae59h),hl		;ae5f   ; sbrk_v1 = HL
	ld hl,(0ae5dh)		;ae62   ; sbrk_v3
	ex de,hl			;ae65
	ld hl,00000h		;ae66
	add hl,sp			;ae69
	ld a,l			;ae6a
	sub e			;ae6b
	ld e,a			;ae6c
	ld a,h			;ae6d
	sbc a,d			;ae6e
	ld d,a			;ae6f
	ld hl,(0ae5bh)		;ae70   ; sbrk_v2
	ld a,e			;ae73
	sub l			;ae74
	ld e,a			;ae75
	ld a,d			;ae76
	sbc a,h			;ae77
	ld d,a			;ae78
	ld hl,(0ae59h)		;ae79   ; sbrk_v1
	ld a,e			;ae7c
	sub l			;ae7d
	ld a,d			;ae7e
	sbc a,h			;ae7f
	jp nc,sbrk_AE87		;ae80   ; DE = (ho(&s0-sbrk_v3-sbrk_v2):((char)&s0-sbrk_v3)-sbrk_v2); if (DE >= sbrk_v1u) a 0xAE87
	ld hl,0ffffh		;ae83
	ret			;ae86   ; vuelve con -1
sbrk_AE87:
	ld hl,(0ae5dh)		;ae87   ; sbrk_v3
	ld c,l			;ae8a
	ld b,h			;ae8b
	ld hl,(0ae59h)		;ae8c   ; sbrk_v1
	ex de,hl			;ae8f
	ld hl,(0ae5dh)		;ae90   ; sbrk_v3
	add hl,de			;ae93
	ld (0ae5dh),hl		;ae94   ; sbrk_v3 += sbrk_v1
	ld l,c			;ae97
	ld h,b			;ae98
	ret			;ae99   ; vuelve con sbrk_v3
rsvstk:
	ld (0ae5bh),hl		;ae9a   ; sbrk_v2 = HL
	ret			;ae9d
ejecuta_cargado:		; Se copia aparte: lee el programa nuevo sobre el viejo y salta a 0x0100
	ld hl,00100h		;ae9e
	ld a,l			;aea1
	sub 000h		;aea2
	ld a,h			;aea4
	sbc a,000h		;aea5
	jp nc,00000h		;aea7   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | HL = &arranque; if (&arranque >= 0) -> f0000
	push hl			;aeaa
	ex de,hl			;aeab
	ld c,01ah		;aeac
	call 00005h		;aeae   ; f0005()
	ld de,00000h		;aeb1
	ld c,014h		;aeb4
	call 00005h		;aeb6   ; r2 = f0005()
	pop hl			;aeb9
	ld de,00080h		;aeba
	add hl,de			;aebd
	or a			;aebe
	jp z,00000h		;aebf   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | if (!(char)r2) -> f0000
	ld hl,(00006h)		;aec2
	ld sp,hl			;aec5
	ld hl,00000h		;aec6
	push hl			;aec9
	jp arranque		;aeca   ; s0 = 0; vuelve con arranque()
bdos:		; La funcion A de MSX-DOS
	ld c,a			;aecd
	jp 00005h		;aece   ; -> f0005

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v1: Variable de cambia_trozos
;   0xaed1..0xaed3  (2 bytes)
DATA_cambia_trozos_v1:
	defb 000h,000h	; aed1

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v2: Variable de cambia_trozos
;   0xaed3..0xaed5  (2 bytes)
DATA_cambia_trozos_v2:
	defb 000h,000h	; aed3

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v3: Variable de cambia_trozos
;   0xaed5..0xaed7  (2 bytes)
DATA_cambia_trozos_v3:
	defb 000h,000h	; aed5

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v4: Variable de cambia_trozos
;   0xaed7..0xaed9  (2 bytes)
DATA_cambia_trozos_v4:
	defb 000h,000h	; aed7

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v5: Variable de cambia_trozos
;   0xaed9..0xaedb  (2 bytes)
DATA_cambia_trozos_v5:
	defb 000h,000h	; aed9

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v6: Variable de cambia_trozos
;   0xaedb..0xaedd  (2 bytes)
DATA_cambia_trozos_v6:
	defb 000h,000h	; aedb

; ======================================================================
; CODIGO 0xaedd..0xb1a3  (710 bytes)
; ======================================================================


cambia_trozos:
	ld a,l			;aedd
	or h			;aede
	ret z			;aedf   ; if (HL == 0) vuelve
	push hl			;aee0
	ld a,(de)			;aee1
	ld l,a			;aee2
	ld a,(bc)			;aee3
	ld (de),a			;aee4   ; *DE = *BC
	ld a,l			;aee5
	ld (bc),a			;aee6   ; *BC = *DE
	inc de			;aee7
	inc bc			;aee8
	pop hl			;aee9
	dec hl			;aeea
	jp cambia_trozos		;aeeb   ; HL = HL-1; DE = DE+1; BC = BC+1; a 0xAEDD
qsort:
	ld (0aedbh),hl		;aeee   ; cambia_trozos_v6 = HL
	ex de,hl			;aef1
	ld (0aed9h),hl		;aef2   ; cambia_trozos_v5 = DE
	ld l,c			;aef5
	ld h,b			;aef6
	ld (0aed7h),hl		;aef7   ; cambia_trozos_v4 = BC
	ld de,00001h		;aefa   ; DE = 1
qsort_AEFD:
	ld hl,(0aed9h)		;aefd   ; cambia_trozos_v5
	ld a,e			;af00
	sub l			;af01
	ld a,d			;af02
	sbc a,h			;af03
	jp nc,qsort_AF0E		;af04   ; HL = cambia_trozos_v5; if (DE >= HLu) a 0xAF0E
	ex de,hl			;af07
	add hl,hl			;af08
	inc hl			;af09
	ex de,hl			;af0a
	jp qsort_AEFD		;af0b   ; DE = DE*2+1; a 0xAEFD
qsort_AF0E:
	ex de,hl			;af0e
	dec hl			;af0f
	ld de,00002h		;af10
	call divide_sin_signo		;af13
	ex de,hl			;af16
qsort_AF17:
	ld a,e			;af17
	or d			;af18
	ret z			;af19   ; if ((DE-1)/2 == 0) vuelve; DE = (DE-1)/2
	push de			;af1a
	ld hl,(0aed7h)		;af1b   ; cambia_trozos_v4
	call multiplica		;af1e
	ld (0aed5h),hl		;af21   ; cambia_trozos_v3 = DE*cambia_trozos_v4
	ex de,hl			;af24
	ld hl,(0aedbh)		;af25   ; cambia_trozos_v6
	add hl,de			;af28
	ld (0aed3h),hl		;af29   ; cambia_trozos_v2 = cambia_trozos_v6+DE*cambia_trozos_v4
qsort_AF2C:
	ld hl,(0aed7h)		;af2c   ; cambia_trozos_v4
	ex de,hl			;af2f
	ld hl,(0aed9h)		;af30   ; cambia_trozos_v5
	call multiplica		;af33
	ex de,hl			;af36
	ld hl,(0aedbh)		;af37   ; cambia_trozos_v6
	add hl,de			;af3a
	ex de,hl			;af3b
	ld hl,(0aed3h)		;af3c   ; cambia_trozos_v2
	ld a,l			;af3f
	sub e			;af40
	ld a,h			;af41
	sbc a,d			;af42
	jp nc,qsort_cambia_AFB8		;af43   ; s0 = DE; DE = cambia_trozos_v6+cambia_trozos_v4*cambia_trozos_v5; if (cambia_trozos_v2 >= DEu) -> fAFB8
	ld hl,(0aed5h)		;af46   ; cambia_trozos_v3
	ex de,hl			;af49
	ld hl,(0aed3h)		;af4a   ; cambia_trozos_v2
	ld a,l			;af4d
	sub e			;af4e
	ld l,a			;af4f
	ld a,h			;af50
	sbc a,d			;af51
	ld h,a			;af52
	ld (0aed1h),hl		;af53   ; cambia_trozos_v1 = cambia_trozos_v2-cambia_trozos_v3
qsort_AF56:
	ld hl,(0aedbh)		;af56   ; cambia_trozos_v6
	ex de,hl			;af59
	ld hl,(0aed1h)		;af5a   ; cambia_trozos_v1
	ld a,l			;af5d
	sub e			;af5e
	ld a,h			;af5f
	sbc a,d			;af60
	jp c,qsort_cambia_AFAA		;af61   ; if (cambia_trozos_v1 < cambia_trozos_v6u) -> fAFAA
	ld hl,qsort_cambia		;af64   ; La rutina qsort_cambia
	push hl			;af67
	call pila_8		;af68
	push hl			;af6b
	ld hl,(0aed5h)		;af6c   ; cambia_trozos_v3
	ex de,hl			;af6f
	ld hl,(0aed1h)		;af70   ; cambia_trozos_v1
	add hl,de			;af73
	ex de,hl			;af74
	ld hl,(0aed1h)		;af75   ; cambia_trozos_v1
	ret			;af78
qsort_cambia:
	ex de,hl			;af79
	ld hl,00000h		;af7a
	call compara_con_signo		;af7d
	jp nc,qsort_cambia_AFAA		;af80   ; DE = HL; if (0 >= DE) a 0xAFAA
	ld hl,(0aed5h)		;af83   ; cambia_trozos_v3
	ex de,hl			;af86
	ld hl,(0aed1h)		;af87   ; cambia_trozos_v1
	add hl,de			;af8a
	ld c,l			;af8b   ; Tercer parametro de cambia_trozos: cambia_trozos_v1+cambia_trozos_v3
	ld b,h			;af8c
	ld hl,(0aed1h)		;af8d   ; Segundo parametro de cambia_trozos: cambia_trozos_v1
	ex de,hl			;af90
	ld hl,(0aed7h)		;af91   ; Primer parametro de cambia_trozos: cambia_trozos_v4
	call cambia_trozos		;af94   ; cambia_trozos(cambia_trozos_v4, cambia_trozos_v1, cambia_trozos_v1+cambia_trozos_v3)
	ld hl,(0aed5h)		;af97   ; cambia_trozos_v3
	ex de,hl			;af9a
	ld hl,(0aed1h)		;af9b   ; cambia_trozos_v1
	ld a,l			;af9e
	sub e			;af9f
	ld l,a			;afa0
	ld a,h			;afa1
	sbc a,d			;afa2
	ld h,a			;afa3
	ld (0aed1h),hl		;afa4   ; cambia_trozos_v1 -= cambia_trozos_v3
	jp qsort_AF56		;afa7   ; -> fAF56
qsort_cambia_AFAA:
	ld hl,(0aed7h)		;afaa   ; cambia_trozos_v4
	ex de,hl			;afad
	ld hl,(0aed3h)		;afae   ; cambia_trozos_v2
	add hl,de			;afb1
	ld (0aed3h),hl		;afb2   ; cambia_trozos_v2 += cambia_trozos_v4
	jp qsort_AF2C		;afb5   ; -> fAF2C
qsort_cambia_AFB8:
	pop hl			;afb8
	dec hl			;afb9
	ld de,00002h		;afba
	call divide_sin_signo		;afbd
	ex de,hl			;afc0
	jp qsort_AF17		;afc1   ; -> fAF17
min:
	call compara_con_signo		;afc4
	ret c			;afc7   ; if (HL < DE) vuelve con HL
	ld l,e			;afc8
	ld h,d			;afc9
	ret			;afca   ; vuelve con DE
tolower:
	cp 041h		;afcb
	ret c			;afcd   ; if (A < 65'A') vuelve con A
	cp 05bh		;afce
	ret nc			;afd0   ; if (A >= 91'[') vuelve con A
	add a,020h		;afd1
	ret			;afd3   ; vuelve con A+32
toupper:
	cp 061h		;afd4
	ret c			;afd6   ; if (A < 97'a') vuelve con A
	cp 07bh		;afd7
	ret nc			;afd9   ; if (A >= 123'{') vuelve con A
	add a,0e0h		;afda
	ret			;afdc   ; vuelve con A-32
strlen:
	ld e,l			;afdd
	ld d,h			;afde
	jp strlen_AFE3		;afdf   ; DE = HL; a 0xAFE3
strlen_AFE2:
	inc hl			;afe2   ; HL = HL+1
strlen_AFE3:
	ld a,(hl)			;afe3
	or a			;afe4
	jp nz,strlen_AFE2		;afe5   ; if (*HL) a 0xAFE2
	ld a,l			;afe8
	sub e			;afe9
	ld l,a			;afea
	ld a,h			;afeb
	sbc a,d			;afec
	ld h,a			;afed
	ret			;afee   ; vuelve con HL-DE
strcpy:
	ld c,l			;afef
	ld b,h			;aff0   ; BC = HL
strcpy_AFF1:
	ld a,(de)			;aff1
	inc de			;aff2
	ld (hl),a			;aff3   ; *HL = *DE
	inc hl			;aff4
	or a			;aff5
	jp nz,strcpy_AFF1		;aff6   ; HL = HL+1; DE = DE+1; if (*DE) a 0xAFF1
	ld l,c			;aff9
	ld h,b			;affa
	ret			;affb   ; vuelve con BC
strcmp:
	jp strcpy_B001		;affc   ; a 0xB001
strcpy_AFFF:
	inc hl			;afff
	inc de			;b000   ; HL = HL+1; DE = DE+1
strcpy_B001:
	ld a,(hl)			;b001
	or a			;b002
	jp z,strcpy_B00B		;b003   ; if (!*HL) a 0xB00B
	ld a,(de)			;b006
	cp (hl)			;b007
	jp z,strcpy_AFFF		;b008   ; if (*DE == *HL) a 0xAFFF
strcpy_B00B:
	ld a,(hl)			;b00b
	ld l,a			;b00c
	ld h,000h		;b00d
	ld a,(de)			;b00f
	ld e,a			;b010
	ld d,000h		;b011
	ld a,l			;b013
	sub e			;b014
	ld l,a			;b015
	ld a,h			;b016
	sbc a,d			;b017
	ld h,a			;b018
	ret			;b019   ; vuelve con *HL-*DE
copia_memoria:		; BC bytes de HL a DE
	push de			;b01a
	jp copia_memoria_B023		;b01b   ; s0 = DE; a 0xB023
copia_memoria_B01E:
	ld a,(hl)			;b01e
	inc hl			;b01f
	ld (de),a			;b020   ; *DE = *HL
	inc de			;b021
	dec bc			;b022   ; HL = HL+1; DE = DE+1; BC = BC-1
copia_memoria_B023:
	ld a,c			;b023
	or b			;b024
	jp nz,copia_memoria_B01E		;b025   ; if (BC != 0) a 0xB01E
	pop hl			;b028
	ret			;b029
rellena_memoria:		; DE bytes desde HL con C
	push hl			;b02a
	jp rellena_memoria_B032		;b02b   ; s0 = HL; C = C; a 0xB032
rellena_memoria_B02E:
	ld a,c			;b02e
	ld (hl),a			;b02f   ; *HL = (char)BC
	inc hl			;b030
	dec de			;b031   ; HL = HL+1; DE = DE-1
rellena_memoria_B032:
	ld a,e			;b032
	or d			;b033
	jp nz,rellena_memoria_B02E		;b034   ; if (DE != 0) a 0xB02E
	pop hl			;b037
	ret			;b038
largo_guarda:
	pop bc			;b039
	pop de			;b03a
	ld (hl),e			;b03b
	inc hl			;b03c
	ld (hl),d			;b03d   ; *(int*)HL = pila
	inc hl			;b03e
	pop de			;b03f
	ld (hl),e			;b040
	inc hl			;b041
	ld (hl),d			;b042   ; *(int*)(HL+2) = pila
	dec hl			;b043
	dec hl			;b044
	dec hl			;b045
	push bc			;b046
	ret			;b047
largo_mete:
	pop bc			;b048
	inc hl			;b049
	inc hl			;b04a
	inc hl			;b04b
	ld d,(hl)			;b04c
	dec hl			;b04d
	ld e,(hl)			;b04e
	push de			;b04f
	dec hl			;b050
	ld d,(hl)			;b051
	dec hl			;b052
	ld e,(hl)			;b053
	push de			;b054
	push bc			;b055
	ret			;b056
largo_resto:
	ld hl,00006h		;b057
	add hl,sp			;b05a
	push hl			;b05b
	inc hl			;b05c
	inc hl			;b05d
	inc hl			;b05e
	ld a,(hl)			;b05f
	pop hl			;b060   ; Primer parametro de largo_cambia_signo: &s6
	or a			;b061
	push af			;b062
	push hl			;b063
	call m,largo_cambia_signo		;b064   ; if (s9 < 0) largo_cambia_signo(&s6)
	ld hl,00009h		;b067
	add hl,sp			;b06a
	ld a,(hl)			;b06b
	dec hl			;b06c
	dec hl			;b06d
	dec hl			;b06e   ; Primer parametro de largo_cambia_signo: &s2
	or a			;b06f
	call m,largo_cambia_signo		;b070   ; if (s5 < 0) largo_cambia_signo(&s2)
	pop hl			;b073   ; Primer parametro de largo_division: &s6
	call largo_division		;b074   ; r3 = largo_division(&s6)
	push hl			;b077
	ld (hl),e			;b078
	inc hl			;b079
	ld (hl),d			;b07a   ; *(int*)r3 = DE?
	inc hl			;b07b
	ld (hl),c			;b07c
	inc hl			;b07d
	ld (hl),b			;b07e   ; *(int*)(r3+2) = BC?
	pop hl			;b07f   ; Primer parametro de largo_cambia_signo: r3
	pop af			;b080
	call m,largo_cambia_signo		;b081   ; if (s9 < 0) largo_cambia_signo(r3)
	pop bc			;b084   ; Fuera de la pila: un parametro
	pop af			;b085
	pop af			;b086
	push bc			;b087
	ret			;b088
largo_divide:
	ld hl,00006h		;b089
	add hl,sp			;b08c
	push hl			;b08d
	inc hl			;b08e
	inc hl			;b08f
	inc hl			;b090
	ld a,(hl)			;b091
	pop hl			;b092   ; Primer parametro de largo_cambia_signo: &s6
	or a			;b093
	push af			;b094
	call m,largo_cambia_signo		;b095   ; if (s9 < 0) largo_cambia_signo(&s6)
	pop af			;b098
	ex de,hl			;b099
	ld hl,00005h		;b09a
	add hl,sp			;b09d
	xor (hl)			;b09e
	push af			;b09f
	ld a,(hl)			;b0a0
	dec hl			;b0a1
	dec hl			;b0a2
	dec hl			;b0a3   ; Primer parametro de largo_cambia_signo: &s2
	or a			;b0a4
	call m,largo_cambia_signo		;b0a5   ; if (s5 < 0) largo_cambia_signo(&s2)
	ex de,hl			;b0a8
	call largo_division		;b0a9   ; r3 = largo_division(HL)
	pop af			;b0ac
	call m,largo_cambia_signo		;b0ad   ; if ((s9^s5) < 0) largo_cambia_signo(r3)
	pop bc			;b0b0   ; Fuera de la pila: un parametro
	pop af			;b0b1
	pop af			;b0b2
	push bc			;b0b3
	ret			;b0b4
largo_division:
	ld bc,00000h		;b0b5
	ld d,b			;b0b8
	ld e,b			;b0b9
	ld a,020h		;b0ba   ; DE = 0; BC = 0
largo_division_B0BC:
	push af			;b0bc
	push hl			;b0bd
	ld a,(hl)			;b0be
	add a,a			;b0bf
	ld (hl),a			;b0c0   ; *HL = *HL<<1
	inc hl			;b0c1
	ld a,(hl)			;b0c2
	rla			;b0c3
	ld (hl),a			;b0c4   ; *(HL+1) = rla(*(HL+1))
	inc hl			;b0c5
	ld a,(hl)			;b0c6
	rla			;b0c7
	ld (hl),a			;b0c8   ; *(HL+2) = rla(*(HL+2))
	inc hl			;b0c9
	ld a,(hl)			;b0ca
	rla			;b0cb
	ld (hl),a			;b0cc   ; *(HL+3) = rla(*(HL+3))
	ld a,e			;b0cd
	rla			;b0ce
	ld e,a			;b0cf
	ld a,d			;b0d0
	rla			;b0d1
	ld d,a			;b0d2
	ld a,c			;b0d3
	rla			;b0d4
	ld c,a			;b0d5
	ld a,b			;b0d6
	rla			;b0d7
	ld b,a			;b0d8
	push de			;b0d9
	push bc			;b0da
	ld hl,0000eh		;b0db
	add hl,sp			;b0de
	ld a,e			;b0df
	sub (hl)			;b0e0
	ld e,a			;b0e1
	inc hl			;b0e2
	ld a,d			;b0e3
	sbc a,(hl)			;b0e4
	ld d,a			;b0e5
	inc hl			;b0e6
	ld a,c			;b0e7
	sbc a,(hl)			;b0e8
	ld c,a			;b0e9
	inc hl			;b0ea
	ld a,b			;b0eb
	sbc a,(hl)			;b0ec
	ld b,a			;b0ed
	jp nc,largo_division_B0F7		;b0ee   ; s0 = A; s1 = HL; s2 = (rla(hi(DE)):rla((char)DE)); s3 = (rla(hi(BC)):rla((char)BC)); DE = (rla(hi(DE)):rla((char)DE))-s6; BC = (ho((rla(hi(BC)):rla((char)DE))-(s9:s6)):ho((rla((char)BC):rla((char)DE))-(s8:s6))); if ((rla(hi(BC...
	pop bc			;b0f1
	pop de			;b0f2
	pop hl			;b0f3
	jp largo_division_B0FB		;b0f4   ; HL = s1; DE = s2; BC = s3; a 0xB0FB
largo_division_B0F7:
	pop af			;b0f7
	pop af			;b0f8
	pop hl			;b0f9
	inc (hl)			;b0fa   ; *s1 = *s1+1; HL = s1
largo_division_B0FB:
	pop af			;b0fb
	dec a			;b0fc
	jp nz,largo_division_B0BC		;b0fd   ; if (hi(s0) != 1) a 0xB0BC
	ret			;b100   ; vuelve con HL
largo_divide_sin_signo:
	ld hl,00006h		;b101
	add hl,sp			;b104   ; Primer parametro de largo_division: &s6
	push af			;b105
	call largo_division		;b106   ; largo_division(&s6)
	pop af			;b109
	pop bc			;b10a
	pop af			;b10b
	pop af			;b10c
	push bc			;b10d
	ret			;b10e
largo_multiplica:
	ld hl,00006h		;b10f
	add hl,sp			;b112
	ld bc,00000h		;b113
	ld d,b			;b116
	ld e,b			;b117
	push hl			;b118
	jp largo_multiplica_B150		;b119   ; s0 = &s6; DE = 0; BC = 0; a 0xB150
largo_multiplica_B11C:
	ld a,(hl)			;b11c
	rra			;b11d
	ld (hl),a			;b11e   ; *HL = rra(*HL)
	dec hl			;b11f
	ld a,(hl)			;b120
	rra			;b121
	ld (hl),a			;b122   ; *(HL-1) = rra(*(HL-1))
	dec hl			;b123
	ld a,(hl)			;b124
	rra			;b125
	ld (hl),a			;b126   ; *(HL-2) = rra(*(HL-2))
	dec hl			;b127
	ld a,(hl)			;b128
	rra			;b129
	ld (hl),a			;b12a   ; *(HL-3) = rra(*(HL-3))
	jp nc,largo_multiplica_B13F		;b12b   ; if (nc?) a 0xB13F
	pop hl			;b12e
	push hl			;b12f
	ld a,e			;b130
	add a,(hl)			;b131
	ld e,a			;b132
	inc hl			;b133
	ld a,d			;b134
	adc a,(hl)			;b135
	ld d,a			;b136
	inc hl			;b137
	ld a,c			;b138
	adc a,(hl)			;b139
	ld c,a			;b13a
	inc hl			;b13b
	ld a,b			;b13c
	adc a,(hl)			;b13d
	ld b,a			;b13e   ; s0 = pila; DE = DE+*(int*)pila; BC = (ho((hi(BC):(char)DE)+(*(pila+3):*pila)):ho(((char)BC:(char)DE)+(*(pila+2):*pila)))
largo_multiplica_B13F:
	pop hl			;b13f
	push hl			;b140
	ld a,(hl)			;b141
	add a,a			;b142
	ld (hl),a			;b143   ; *pila = *pila<<1
	inc hl			;b144
	ld a,(hl)			;b145
	rla			;b146
	ld (hl),a			;b147   ; *(pila+1) = rla(*(pila+1))
	inc hl			;b148
	ld a,(hl)			;b149
	rla			;b14a
	ld (hl),a			;b14b   ; *(pila+2) = rla(*(pila+2))
	inc hl			;b14c
	ld a,(hl)			;b14d
	rla			;b14e
	ld (hl),a			;b14f   ; *(pila+3) = rla(*(pila+3)); s0 = pila
largo_multiplica_B150:
	ld hl,00004h		;b150
	add hl,sp			;b153
	ld a,(hl)			;b154
	inc hl			;b155
	or (hl)			;b156
	inc hl			;b157
	or (hl)			;b158
	inc hl			;b159
	or (hl)			;b15a
	jp nz,largo_multiplica_B11C		;b15b   ; HL = &s5; if (((?('or0', ('m1', ('sp', 2)), ('m1', ('sp', 3)))|s4)|*HL)) a 0xB11C
	pop hl			;b15e
	push hl			;b15f
	ld (hl),e			;b160
	inc hl			;b161
	ld (hl),d			;b162   ; *(int*)s0 = DE
	inc hl			;b163
	ld (hl),c			;b164
	inc hl			;b165
	ld (hl),b			;b166   ; *(int*)(s0+2) = BC
	pop hl			;b167
	pop bc			;b168
	pop af			;b169
	pop af			;b16a
	push bc			;b16b
	ret			;b16c
largo_suma:
	ld hl,00006h		;b16d
	add hl,sp			;b170   ; sigue en largo_suma_en
largo_suma_en:
	ex de,hl			;b171
	ld hl,00002h		;b172
	add hl,sp			;b175
	ld a,(de)			;b176
	add a,(hl)			;b177
	ld (de),a			;b178
	inc de			;b179
	inc hl			;b17a
	ld a,(de)			;b17b
	adc a,(hl)			;b17c
	ld (de),a			;b17d   ; *(int*)HL += s2
	inc de			;b17e
	inc hl			;b17f
	ld a,(de)			;b180
	adc a,(hl)			;b181
	ld (de),a			;b182   ; *(HL+2) = ho((*(HL+2):*HL)+(s4:s2))
	inc de			;b183
	inc hl			;b184
	ld a,(de)			;b185
	adc a,(hl)			;b186
	ld (de),a			;b187   ; *(HL+3) = ho((*(HL+3):*HL)+(s5:s2))
	dec de			;b188
	dec de			;b189
	dec de			;b18a
	ex de,hl			;b18b
	pop bc			;b18c
	pop af			;b18d
	pop af			;b18e
	push bc			;b18f
	ret			;b190
largo_compara:
	ld hl,00009h		;b191
	add hl,sp			;b194
	ex de,hl			;b195
	ld hl,00005h		;b196
	add hl,sp			;b199
	ld a,(de)			;b19a
	xor (hl)			;b19b
	jp p,largo_comparado		;b19c   ; HL = &s5; DE = &s9; if ((*DE^*HL) >= 0) vuelve con largo_comparado(&s5, &s9)
	ex de,hl			;b19f
	jp largo_comparado		;b1a0   ; vuelve con largo_comparado(DE, HL)

; ----------------------------------------------------------------------
; DATOS largo_comparado_v1: Datos de largo_comparado
;   0xb1a3..0xb1ac  (9 bytes)
DATA_largo_comparado_v1:
	defb 021h,009h,000h,039h,0ebh,021h,005h,000h,039h	; b1a3  !..9.!..9

; ======================================================================
; CODIGO 0xb1ac..0xb1cb  (31 bytes)
; ======================================================================


largo_comparado:
	call largo_compara_bytes		;b1ac   ; largo_compara_bytes(HL, DE)
	pop de			;b1af
	push af			;b1b0
	ld hl,0000ah		;b1b1
	add hl,sp			;b1b4
	pop af			;b1b5
	ld sp,hl			;b1b6
	ex de,hl			;b1b7
	jp (hl)			;b1b8   ; jp (hl); sigue en largo_compara_bytes
largo_compara_bytes:
	ld a,(de)			;b1b9
	cp (hl)			;b1ba
	ret nz			;b1bb   ; if (*DE != *HL) vuelve
	dec de			;b1bc
	dec hl			;b1bd
	ld a,(de)			;b1be
	cp (hl)			;b1bf
	ret nz			;b1c0   ; if (*(DE-1) != *(HL-1)) vuelve; HL = HL-1; DE = DE-1
	dec de			;b1c1
	dec hl			;b1c2
	ld a,(de)			;b1c3
	cp (hl)			;b1c4
	ret nz			;b1c5   ; if (*(DE-1) != *(HL-1)) vuelve; HL = HL-1; DE = DE-1
	dec de			;b1c6
	dec hl			;b1c7
	ld a,(de)			;b1c8
	cp (hl)			;b1c9
	ret			;b1ca

; ----------------------------------------------------------------------
; DATOS largo_cambia_signo_v1: Datos de largo_cambia_signo
;   0xb1cb..0xb1cf  (4 bytes)
DATA_largo_cambia_signo_v1:
	defb 021h,002h,000h,039h	; b1cb

; ======================================================================
; CODIGO 0xb1cf..0xb287  (184 bytes)
; ======================================================================


largo_cambia_signo:
	xor a			;b1cf
	sub (hl)			;b1d0
	ld (hl),a			;b1d1
	inc hl			;b1d2
	ld a,000h		;b1d3
	sbc a,(hl)			;b1d5
	ld (hl),a			;b1d6   ; *(int*)HL = 0-*(int*)HL
	inc hl			;b1d7
	ld a,000h		;b1d8
	sbc a,(hl)			;b1da
	ld (hl),a			;b1db   ; *(HL+2) = ho(0-(*(HL+2):*HL))
	inc hl			;b1dc
	ld a,000h		;b1dd
	sbc a,(hl)			;b1df
	ld (hl),a			;b1e0   ; *(HL+3) = ho(0-(*(HL+3):*HL))
	dec hl			;b1e1
	dec hl			;b1e2
	dec hl			;b1e3
	ret			;b1e4   ; vuelve con HL
compara_bc_con_signo:		; HL con BC: acarreo si HL es menor
	ld a,h			;b1e5
	xor b			;b1e6
	jp p,compara_bc_con_signo_B1ED		;b1e7   ; if ((hi(HL)^hi(BC)) >= 0) a 0xB1ED
	ld a,b			;b1ea
	cp h			;b1eb
	ret			;b1ec
compara_bc_con_signo_B1ED:
	ld a,h			;b1ed
	cp b			;b1ee
	ret nz			;b1ef   ; if (hi(HL) != hi(BC)) vuelve
	ld a,l			;b1f0
	cp c			;b1f1
	ret			;b1f2
compara_con_signo:		; HL con DE: acarreo si HL es menor
	ld a,h			;b1f3
	xor d			;b1f4
	jp p,compara_con_signo_B1FB		;b1f5   ; if ((hi(HL)^hi(DE)) >= 0) a 0xB1FB
	ld a,d			;b1f8
	cp h			;b1f9
	ret			;b1fa
compara_con_signo_B1FB:
	ld a,h			;b1fb
	cp d			;b1fc
	ret nz			;b1fd   ; if (hi(HL) != hi(DE)) vuelve
	ld a,l			;b1fe
	cp e			;b1ff
	ret			;b200
divide:		; HL entre DE, con signo; el resto, en DE
	ld a,h			;b201
	or a			;b202
	push af			;b203
	xor d			;b204
	push af			;b205
	call valor_absoluto		;b206   ; valor_absoluto(HL)
	ex de,hl			;b209
	call valor_absoluto		;b20a   ; r2 = valor_absoluto(DE?)
	ex de,hl			;b20d
	call divide_sin_signo		;b20e
	pop af			;b211
	call m,cambia_signo		;b212   ; if ((hi(HL)^hi(DE)) < 0) cambia_signo(DE?/r2)
	pop af			;b215
	ex de,hl			;b216
	call m,cambia_signo		;b217   ; if (HL < 0) cambia_signo(DE?%r2)
	ex de,hl			;b21a
	ret			;b21b   ; vuelve con HL
valor_absoluto:
	ld a,h			;b21c
	or a			;b21d
	ret p			;b21e   ; if (HL >= 0) vuelve con HL
cambia_signo:
	dec hl			;b21f
	ld a,l			;b220
	cpl			;b221
	ld l,a			;b222
	ld a,h			;b223
	cpl			;b224
	ld h,a			;b225
	ret			;b226   ; vuelve con HL-1^-1
divide_sin_signo:		; HL entre DE; el resto, en DE
	ld b,d			;b227
	ld c,e			;b228
	ex de,hl			;b229
	ld hl,00000h		;b22a
	ld a,010h		;b22d   ; HL = 0; DE = HL; BC = DE
divide_sin_signo_B22F:
	push af			;b22f
	add hl,hl			;b230
	xor a			;b231
	ex de,hl			;b232
	add hl,hl			;b233
	ex de,hl			;b234
	adc a,l			;b235
	sub c			;b236
	ld l,a			;b237
	ld a,h			;b238
	sbc a,b			;b239
	ld h,a			;b23a
	inc e			;b23b
	jp nc,divide_sin_signo_B241		;b23c   ; s0 = A; HL = (hi(HL*2):ho(0-((char)(HL*2):*HL)))-BC; DE = (hi(DE*2):(char)(DE*2)+1); if ((char)(DE*2) >= 255) a 0xB241
	add hl,bc			;b23f
	dec e			;b240   ; HL = HL+BC; DE = (hi(DE):(char)DE-1)
divide_sin_signo_B241:
	pop af			;b241
	dec a			;b242
	jp nz,divide_sin_signo_B22F		;b243   ; if (hi(s0) != 1) a 0xB22F
	ex de,hl			;b246
	ret			;b247   ; vuelve con DE
multiplica:		; HL por DE
	ld b,h			;b248
	ld c,l			;b249
	ld hl,00000h		;b24a
	ld a,010h		;b24d   ; HL = 0; BC = HL; A = 16
multiplica_B24F:
	add hl,hl			;b24f
	ex de,hl			;b250
	add hl,hl			;b251
	ex de,hl			;b252
	jp nc,multiplica_B257		;b253   ; HL = HL*2; DE = DE*2; if (nc?) a 0xB257
	add hl,bc			;b256   ; HL = HL+BC
multiplica_B257:
	dec a			;b257
	jp nz,multiplica_B24F		;b258   ; A = A-1; if (A != 1) a 0xB24F
	ret			;b25b   ; vuelve con HL
mete_en_pila_6:
	ld de,00006h		;b25c
	jp mete_en_pila_B26E		;b25f   ; -> fB26E
mete_en_pila_4:
	ld de,00004h		;b262
	jp mete_en_pila_B26E		;b265   ; -> fB26E
mete_en_pila:
	ex (sp),hl			;b268   ; ex (sp),hl
	ld e,(hl)			;b269
	inc hl			;b26a
	ld d,(hl)			;b26b
	inc hl			;b26c
	ex (sp),hl			;b26d   ; ex (sp),hl
mete_en_pila_B26E:
	ex de,hl			;b26e
	add hl,sp			;b26f
	ld (hl),e			;b270
	inc hl			;b271
	ld (hl),d			;b272   ; *(int*)SP+*(int*)HL = HL+2
	ex de,hl			;b273
	ret			;b274
pila_8:
	ld hl,00008h		;b275
	jp pila_n		;b278   ; vuelve con pila_n(8)
pila_6:
	ld hl,00006h		;b27b
	jp pila_n		;b27e   ; vuelve con pila_n(6)
pila_4:
	ld hl,00004h		;b281
	jp pila_n		;b284   ; vuelve con pila_n(4)

; ----------------------------------------------------------------------
; DATOS pila_n_v1: Datos de pila_n
;   0xb287..0xb28e  (7 bytes)
DATA_pila_n_v1:
	defb 0e1h,05eh,023h,056h,023h,0e5h,0ebh	; b287

; ======================================================================
; CODIGO 0xb28e..0xb294  (6 bytes)
; ======================================================================


pila_n:
	add hl,sp			;b28e
	ld e,(hl)			;b28f
	inc hl			;b290
	ld d,(hl)			;b291
	ex de,hl			;b292
	ret			;b293
