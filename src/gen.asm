; ==========================================================================
; Ultima I (Pony Canyon) para MSX2: el menu y la creacion del personaje, GEN.COM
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
	ret			;0149   ; vuelve con error_de_disco_ultimo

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
; DATOS espera_tecla_v1: Datos de espera_tecla
;   0x047e..0x04be  (64 bytes)
DATA_espera_tecla_v1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 047e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 048e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 049e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 04ae  ................

; ----------------------------------------------------------------------
; DATOS espera_tecla_v2: Variable de espera_tecla
;   0x04be..0x04c0  (2 bytes)
DATA_espera_tecla_v2:
	defb 000h,000h	; 04be

; ----------------------------------------------------------------------
; DATOS espera_tecla_v3: Variable de espera_tecla
;   0x04c0..0x04c2  (2 bytes)
DATA_espera_tecla_v3:
	defb 000h,000h	; 04c0

; ----------------------------------------------------------------------
; DATOS espera_tecla_v4: Variable de espera_tecla
;   0x04c2..0x04c4  (2 bytes)
DATA_espera_tecla_v4:
	defb 000h,000h	; 04c2

; ----------------------------------------------------------------------
; DATOS espera_tecla_v5: Variable de espera_tecla
;   0x04c4..0x04c6  (2 bytes)
DATA_espera_tecla_v5:
	defb 000h,000h	; 04c4

; ----------------------------------------------------------------------
; DATOS espera_tecla_v6: Variable de espera_tecla
;   0x04c6..0x04c8  (2 bytes)
DATA_espera_tecla_v6:
	defb 000h,000h	; 04c6

; ----------------------------------------------------------------------
; DATOS espera_tecla_v7: Variable de espera_tecla
;   0x04c8..0x04ca  (2 bytes)
DATA_espera_tecla_v7:
	defb 000h,000h	; 04c8

; ----------------------------------------------------------------------
; DATOS espera_tecla_v8: Variable de espera_tecla
;   0x04ca..0x04cc  (2 bytes)
DATA_espera_tecla_v8:
	defb 000h,000h	; 04ca

; ----------------------------------------------------------------------
; DATOS espera_tecla_v9: Variable de espera_tecla
;   0x04cc..0x04ce  (2 bytes)
DATA_espera_tecla_v9:
	defb 000h,000h	; 04cc

; ----------------------------------------------------------------------
; DATOS espera_tecla_v10: Variable de espera_tecla
;   0x04ce..0x04d0  (2 bytes)
DATA_espera_tecla_v10:
	defb 000h,000h	; 04ce

; ----------------------------------------------------------------------
; DATOS espera_tecla_v11: Variable de espera_tecla
;   0x04d0..0x04d2  (2 bytes)
DATA_espera_tecla_v11:
	defb 000h,000h	; 04d0

; ----------------------------------------------------------------------
; DATOS espera_tecla_v12: Variable de espera_tecla
;   0x04d2..0x04d4  (2 bytes)
DATA_espera_tecla_v12:
	defb 000h,000h	; 04d2

; ----------------------------------------------------------------------
; DATOS espera_tecla_v13: Variable de espera_tecla
;   0x04d4..0x04d6  (2 bytes)
DATA_espera_tecla_v13:
	defb 000h,000h	; 04d4

; ----------------------------------------------------------------------
; DATOS espera_tecla_v14: Variable de espera_tecla
;   0x04d6..0x04d8  (2 bytes)
DATA_espera_tecla_v14:
	defb 000h,000h	; 04d6

; ----------------------------------------------------------------------
; DATOS espera_tecla_v15: Variable de espera_tecla
;   0x04d8..0x04da  (2 bytes)
DATA_espera_tecla_v15:
	defb 000h,000h	; 04d8

; ----------------------------------------------------------------------
; DATOS espera_tecla_v16: Variable de espera_tecla
;   0x04da..0x04dc  (2 bytes)
DATA_espera_tecla_v16:
	defb 000h,000h	; 04da

; ----------------------------------------------------------------------
; DATOS espera_tecla_v17: Variable de espera_tecla
;   0x04dc..0x04de  (2 bytes)
DATA_espera_tecla_v17:
	defb 000h,000h	; 04dc

; ----------------------------------------------------------------------
; DATOS espera_tecla_v18: Variable de espera_tecla
;   0x04de..0x04e0  (2 bytes)
DATA_espera_tecla_v18:
	defb 000h,000h	; 04de

; ----------------------------------------------------------------------
; DATOS espera_tecla_v19: Variable de espera_tecla
;   0x04e0..0x04e2  (2 bytes)
DATA_espera_tecla_v19:
	defb 000h,000h	; 04e0

; ----------------------------------------------------------------------
; DATOS espera_tecla_v20: Variable de espera_tecla
;   0x04e2..0x04e4  (2 bytes)
DATA_espera_tecla_v20:
	defb 000h,000h	; 04e2

; ----------------------------------------------------------------------
; DATOS espera_tecla_v21: Variable de espera_tecla
;   0x04e4..0x04e6  (2 bytes)
DATA_espera_tecla_v21:
	defb 000h,000h	; 04e4

; ----------------------------------------------------------------------
; DATOS espera_tecla_v22: Variable de espera_tecla
;   0x04e6..0x04e7  (1 bytes)
DATA_espera_tecla_v22:
	defb 000h	; 04e6

; ----------------------------------------------------------------------
; DATOS espera_tecla_v23: Variable de espera_tecla
;   0x04e7..0x04e9  (2 bytes)
DATA_espera_tecla_v23:
	defb 000h,000h	; 04e7

; ======================================================================
; CODIGO 0x04e9..0x0505  (28 bytes)
; ======================================================================


espera_tecla:		; Una tecla, con el cursor del color HL; no vuelve sin ella
	push hl			;04e9
	call lee_tecla		;04ea   ; r1 = lee_tecla((char)HL)
	push af			;04ed
	or a			;04ee
	jp nz,espera_tecla_04F8		;04ef   ; s0 = HL; s1 = r1; if (r1) a 0x04F8
	ld hl,00003h		;04f2
	jp espera_tecla_04FB		;04f5   ; HL = 3; a 0x04FB
espera_tecla_04F8:
	ld hl,00001h		;04f8   ; HL = 1
espera_tecla_04FB:
	call espera		;04fb   ; espera(HL)
	pop af			;04fe
	pop hl			;04ff
	or a			;0500
	jp z,espera_tecla		;0501   ; HL = s0; A = hi(s1); if (!hi(s1)) a 0x04E9
	ret			;0504   ; vuelve con A

; ----------------------------------------------------------------------
; DATOS nombres_de_razas
;   0x0505..0x050d  (8 bytes)
DATA_nombres_de_razas:
	defw 0050dh,00513h,00517h,0051dh	; 0505  -> DATA_txt_050D DATA_txt_0513 DATA_txt_0517 DATA_txt_051D

; ----------------------------------------------------------------------
; DATOS txt_050D: "Human"
;   0x050d..0x0513  (6 bytes)
DATA_txt_050D:
	defb 048h,075h,06dh,061h,06eh,000h	; 050d

; ----------------------------------------------------------------------
; DATOS txt_0513: "Elf"
;   0x0513..0x0517  (4 bytes)
DATA_txt_0513:
	defb 045h,06ch,066h,000h	; 0513

; ----------------------------------------------------------------------
; DATOS txt_0517: "Dwarf"
;   0x0517..0x051d  (6 bytes)
DATA_txt_0517:
	defb 044h,077h,061h,072h,066h,000h	; 0517

; ----------------------------------------------------------------------
; DATOS txt_051D: "Bobbit"
;   0x051d..0x0524  (7 bytes)
DATA_txt_051D:
	defb 042h,06fh,062h,062h,069h,074h,000h	; 051d

; ----------------------------------------------------------------------
; DATOS nombres_de_oficios
;   0x0524..0x052c  (8 bytes)
DATA_nombres_de_oficios:
	defw 0052ch,00534h,0053bh,00542h	; 0524  -> DATA_txt_052C DATA_txt_0534 DATA_txt_053B DATA_txt_0542

; ----------------------------------------------------------------------
; DATOS txt_052C: "Fighter"
;   0x052c..0x0534  (8 bytes)
DATA_txt_052C:
	defb 046h,069h,067h,068h,074h,065h,072h,000h	; 052c  Fighter.

; ----------------------------------------------------------------------
; DATOS txt_0534: "Cleric"
;   0x0534..0x053b  (7 bytes)
DATA_txt_0534:
	defb 043h,06ch,065h,072h,069h,063h,000h	; 0534

; ----------------------------------------------------------------------
; DATOS txt_053B: "Wizard"
;   0x053b..0x0542  (7 bytes)
DATA_txt_053B:
	defb 057h,069h,07ah,061h,072h,064h,000h	; 053b

; ----------------------------------------------------------------------
; DATOS txt_0542: "Thief"
;   0x0542..0x0548  (6 bytes)
DATA_txt_0542:
	defb 054h,068h,069h,065h,066h,000h	; 0542

; ----------------------------------------------------------------------
; DATOS marco_de_fuera_v1: Datos de marco_de_fuera
;   0x0548..0x054c  (4 bytes)
DATA_marco_de_fuera_v1:
	defb 04ah,005h,030h,000h	; 0548

; ----------------------------------------------------------------------
; DATOS hay_personaje
;   0x054c..0x0554  (8 bytes)
DATA_hay_personaje:
	defw 00000h,00000h,00000h,00000h	; 054c

; ----------------------------------------------------------------------
; DATOS ficheros_de_personajes
;   0x0554..0x055c  (8 bytes)
DATA_ficheros_de_personajes:
	defw 0055ch,00567h,00572h,0057dh	; 0554  -> DATA_txt_055C DATA_txt_0567 DATA_txt_0572 DATA_txt_057D

; ----------------------------------------------------------------------
; DATOS txt_055C: "player1.u1"
;   0x055c..0x0567  (11 bytes)
DATA_txt_055C:
	defb 070h,06ch,061h,079h,065h,072h,031h,02eh,075h,031h,000h	; 055c  player1.u1.

; ----------------------------------------------------------------------
; DATOS txt_0567: "player2.u1"
;   0x0567..0x0572  (11 bytes)
DATA_txt_0567:
	defb 070h,06ch,061h,079h,065h,072h,032h,02eh,075h,031h,000h	; 0567  player2.u1.

; ----------------------------------------------------------------------
; DATOS txt_0572: "player3.u1"
;   0x0572..0x057d  (11 bytes)
DATA_txt_0572:
	defb 070h,06ch,061h,079h,065h,072h,033h,02eh,075h,031h,000h	; 0572  player3.u1.

; ----------------------------------------------------------------------
; DATOS txt_057D: "player4.u1"
;   0x057d..0x0588  (11 bytes)
DATA_txt_057D:
	defb 070h,06ch,061h,079h,065h,072h,034h,02eh,075h,031h,000h	; 057d  player4.u1.

; ----------------------------------------------------------------------
; DATOS marco_de_fuera_v2: Variable de marco_de_fuera
;   0x0588..0x058a  (2 bytes)
DATA_marco_de_fuera_v2:
	defb 007h,000h	; 0588

; ----------------------------------------------------------------------
; DATOS marco_de_fuera_v3: Variable de marco_de_fuera
;   0x058a..0x058c  (2 bytes)
DATA_marco_de_fuera_v3:
	defb 001h,000h	; 058a

; ----------------------------------------------------------------------
; DATOS marco_de_fuera_v4: Variable de marco_de_fuera
;   0x058c..0x058e  (2 bytes)
DATA_marco_de_fuera_v4:
	defb 002h,000h	; 058c

; ----------------------------------------------------------------------
; DATOS marco_de_fuera_v5: Variable de marco_de_fuera
;   0x058e..0x0590  (2 bytes)
DATA_marco_de_fuera_v5:
	defb 007h,000h	; 058e

; ======================================================================
; CODIGO 0x0590..0x0844  (692 bytes)
; ======================================================================


marco_de_fuera:		; Las lineas negras que redondean las esquinas del marco
	ld hl,00000h		;0590
	ld (004c2h),hl		;0593   ; espera_tecla_v4 = 0
	jp marco_de_fuera_0665		;0596   ; a 0x0665
marco_de_fuera_0599:
	ld hl,00000h		;0599
	push hl			;059c   ; Color: 0
	ld hl,00000h		;059d
	push hl			;05a0   ; A y: 0
	ld hl,(004c2h)		;05a1   ; espera_tecla_v4
	ld de,0000ch		;05a4
	add hl,de			;05a7
	push hl			;05a8
	ld de,0000bh		;05a9
	ld hl,(004c2h)		;05ac   ; espera_tecla_v4
	ld a,e			;05af
	sub l			;05b0
	ld l,a			;05b1   ; De y: (11-espera_tecla_v4)/2
	ld a,d			;05b2
	sbc a,h			;05b3
	ld h,a			;05b4
	ld de,00002h		;05b5
	call divide		;05b8
	ex de,hl			;05bb
	ld hl,0000ch		;05bc   ; De x: 12
	pop bc			;05bf   ; A x: espera_tecla_v4+12
	call linea		;05c0   ; linea(12, (11-espera_tecla_v4)/2, espera_tecla_v4+12, 0, 0)
	pop bc			;05c3   ; Fuera de la pila: A y
	pop bc			;05c4   ; Fuera de la pila: Color
	ld hl,00000h		;05c5
	push hl			;05c8   ; Color: 0
	ld de,0000bh		;05c9
	ld hl,(004c2h)		;05cc   ; espera_tecla_v4
	ld a,e			;05cf
	sub l			;05d0
	ld l,a			;05d1
	ld a,d			;05d2
	sbc a,h			;05d3
	ld h,a			;05d4
	ld de,00002h		;05d5
	call divide		;05d8
	push hl			;05db   ; A y: (11-espera_tecla_v4)/2
	ld bc,001f3h		;05dc   ; A x: 499
	ld de,001f3h		;05df
	ld hl,(004c2h)		;05e2   ; espera_tecla_v4
	ld a,e			;05e5
	sub l			;05e6
	ld l,a			;05e7   ; De x: 499-espera_tecla_v4
	ld a,d			;05e8
	sbc a,h			;05e9
	ld h,a			;05ea
	ld de,00000h		;05eb   ; De y: 0
	call linea		;05ee   ; linea(499-espera_tecla_v4, 0, 499, (11-espera_tecla_v4)/2, 0)
	pop bc			;05f1   ; Fuera de la pila: A y
	pop bc			;05f2   ; Fuera de la pila: Color
	ld hl,00000h		;05f3
	push hl			;05f6   ; Color: 0
	ld de,0000bh		;05f7
	ld hl,(004c2h)		;05fa   ; espera_tecla_v4
	ld a,e			;05fd
	sub l			;05fe
	ld l,a			;05ff
	ld a,d			;0600
	sbc a,h			;0601
	ld h,a			;0602
	ld de,00002h		;0603
	call divide		;0606
	ld de,000d3h		;0609
	ld a,e			;060c
	sub l			;060d
	ld l,a			;060e
	ld a,d			;060f
	sbc a,h			;0610
	ld h,a			;0611
	push hl			;0612   ; A y: 211-(11-espera_tecla_v4)/2
	ld bc,0000ch		;0613   ; A x: 12
	ld hl,(004c2h)		;0616   ; espera_tecla_v4
	ld de,0000ch		;0619
	add hl,de			;061c   ; De x: espera_tecla_v4+12
	ld de,000d3h		;061d   ; De y: 211
	call linea		;0620   ; linea(espera_tecla_v4+12, 211, 12, 211-(11-espera_tecla_v4)/2, 0)
	pop bc			;0623   ; Fuera de la pila: A y
	pop bc			;0624   ; Fuera de la pila: Color
	ld hl,00000h		;0625
	push hl			;0628   ; Color: 0
	ld hl,000d3h		;0629
	push hl			;062c   ; A y: 211
	ld bc,001f3h		;062d
	ld hl,(004c2h)		;0630   ; espera_tecla_v4
	ld a,c			;0633
	sub l			;0634
	ld c,a			;0635
	ld a,b			;0636
	sbc a,h			;0637
	ld b,a			;0638
	push bc			;0639
	ld de,0000bh		;063a
	ld hl,(004c2h)		;063d   ; espera_tecla_v4
	ld a,e			;0640
	sub l			;0641
	ld l,a			;0642
	ld a,d			;0643
	sbc a,h			;0644
	ld h,a			;0645
	ld de,00002h		;0646
	call divide		;0649
	ld de,000d3h		;064c
	ld a,e			;064f
	sub l			;0650
	ld e,a			;0651   ; De y: 211-(11-espera_tecla_v4)/2
	ld a,d			;0652
	sbc a,h			;0653
	ld d,a			;0654
	ld hl,001f3h		;0655   ; De x: 499
	pop bc			;0658   ; A x: 499-espera_tecla_v4
	call linea		;0659   ; linea(499, 211-(11-espera_tecla_v4)/2, 499-espera_tecla_v4, 211, 0)
	pop bc			;065c   ; Fuera de la pila: A y
	pop bc			;065d   ; Fuera de la pila: Color
	ld hl,(004c2h)		;065e   ; espera_tecla_v4
	inc hl			;0661
	ld (004c2h),hl		;0662   ; espera_tecla_v4++
marco_de_fuera_0665:
	ld hl,(004c2h)		;0665   ; espera_tecla_v4
	ld de,0000bh		;0668
	call compara_con_signo		;066b
	jp c,marco_de_fuera_0599		;066e   ; if (espera_tecla_v4 < 11) a 0x0599
	ld hl,00000h		;0671
	push hl			;0674   ; Color: 0
	ld hl,00000h		;0675
	push hl			;0678   ; A y: 0
	ld bc,00012h		;0679   ; A x: 18
	ld de,00003h		;067c   ; De y: 3
	ld hl,0000ch		;067f   ; De x: 12
	call linea		;0682   ; linea(12, 3, 18, 0, 0)
	pop bc			;0685   ; Fuera de la pila: A y
	pop bc			;0686   ; Fuera de la pila: Color
	ld hl,00000h		;0687
	push hl			;068a   ; Color: 0
	ld hl,00003h		;068b
	push hl			;068e   ; A y: 3
	ld bc,001f3h		;068f   ; A x: 499
	ld de,00000h		;0692   ; De y: 0
	ld hl,001edh		;0695   ; De x: 493
	call linea		;0698   ; linea(493, 0, 499, 3, 0)
	pop bc			;069b   ; Fuera de la pila: A y
	pop bc			;069c   ; Fuera de la pila: Color
	ld hl,00000h		;069d
	push hl			;06a0   ; Color: 0
	ld hl,000d0h		;06a1
	push hl			;06a4   ; A y: 208
	ld bc,0000ch		;06a5   ; A x: 12
	ld de,000d3h		;06a8   ; De y: 211
	ld hl,00012h		;06ab   ; De x: 18
	call linea		;06ae   ; linea(18, 211, 12, 208, 0)
	pop bc			;06b1   ; Fuera de la pila: A y
	pop bc			;06b2   ; Fuera de la pila: Color
	ld hl,00000h		;06b3
	push hl			;06b6   ; Color: 0
	ld hl,000d3h		;06b7
	push hl			;06ba   ; A y: 211
	ld bc,001edh		;06bb   ; A x: 493
	ld de,000d0h		;06be   ; De y: 208
	ld hl,001f3h		;06c1   ; De x: 499
	call linea		;06c4   ; r8 = linea(499, 208, 493, 211, 0)
	pop bc			;06c7   ; Fuera de la pila: A y
	pop bc			;06c8   ; Fuera de la pila: Color
	ret			;06c9
marco:		; Las cuatro barras del marco y su linea clara
	ld hl,(0058ah)		;06ca   ; marco_de_fuera_v3
	push hl			;06cd   ; Color: marco_de_fuera_v3
	ld hl,00006h		;06ce
	push hl			;06d1   ; A y: 6
	ld bc,001e4h		;06d2   ; A x: 484
	ld de,00000h		;06d5   ; De y: 0
	ld hl,0001bh		;06d8   ; De x: 27
	call rellena		;06db   ; rellena(27, 0, 484, 6, marco_de_fuera_v3)
	pop bc			;06de   ; Fuera de la pila: A y
	pop bc			;06df   ; Fuera de la pila: Color
	ld hl,(0058ah)		;06e0   ; marco_de_fuera_v3
	push hl			;06e3   ; Color: marco_de_fuera_v3
	ld hl,000d3h		;06e4
	push hl			;06e7   ; A y: 211
	ld bc,0001ah		;06e8   ; A x: 26
	ld de,00000h		;06eb   ; De y: 0
	ld hl,0000ch		;06ee   ; De x: 12
	call rellena		;06f1   ; rellena(12, 0, 26, 211, marco_de_fuera_v3)
	pop bc			;06f4   ; Fuera de la pila: A y
	pop bc			;06f5   ; Fuera de la pila: Color
	ld hl,(0058ah)		;06f6   ; marco_de_fuera_v3
	push hl			;06f9   ; Color: marco_de_fuera_v3
	ld hl,000d3h		;06fa
	push hl			;06fd   ; A y: 211
	ld bc,001f3h		;06fe   ; A x: 499
	ld de,00000h		;0701   ; De y: 0
	ld hl,001e5h		;0704   ; De x: 485
	call rellena		;0707   ; rellena(485, 0, 499, 211, marco_de_fuera_v3)
	pop bc			;070a   ; Fuera de la pila: A y
	pop bc			;070b   ; Fuera de la pila: Color
	ld hl,(0058ah)		;070c   ; marco_de_fuera_v3
	push hl			;070f   ; Color: marco_de_fuera_v3
	ld hl,000d3h		;0710
	push hl			;0713   ; A y: 211
	ld bc,001e4h		;0714   ; A x: 484
	ld de,000cdh		;0717   ; De y: 205
	ld hl,0001bh		;071a   ; De x: 27
	call rellena		;071d   ; rellena(27, 205, 484, 211, marco_de_fuera_v3)
	pop bc			;0720   ; Fuera de la pila: A y
	pop bc			;0721   ; Fuera de la pila: Color
	ld hl,(00588h)		;0722   ; marco_de_fuera_v2
	push hl			;0725   ; Color: marco_de_fuera_v2
	ld hl,00007h		;0726
	push hl			;0729   ; A y: 7
	ld bc,001e3h		;072a   ; A x: 483
	ld de,00007h		;072d   ; De y: 7
	ld hl,0001bh		;0730   ; De x: 27
	call linea		;0733   ; linea(27, 7, 483, 7, marco_de_fuera_v2)
	pop bc			;0736   ; Fuera de la pila: A y
	pop bc			;0737   ; Fuera de la pila: Color
	ld hl,(00588h)		;0738   ; marco_de_fuera_v2
	push hl			;073b   ; Color: marco_de_fuera_v2
	ld hl,000cdh		;073c
	push hl			;073f   ; A y: 205
	ld bc,0001bh		;0740   ; A x: 27
	ld de,00007h		;0743   ; De y: 7
	ld hl,0001bh		;0746   ; De x: 27
	call linea		;0749   ; linea(27, 7, 27, 205, marco_de_fuera_v2)
	pop bc			;074c   ; Fuera de la pila: A y
	pop bc			;074d   ; Fuera de la pila: Color
	ld hl,(00588h)		;074e   ; marco_de_fuera_v2
	push hl			;0751   ; Color: marco_de_fuera_v2
	ld hl,000cdh		;0752
	push hl			;0755   ; A y: 205
	ld bc,001e4h		;0756   ; A x: 484
	ld de,00007h		;0759   ; De y: 7
	ld hl,001e4h		;075c   ; De x: 484
	call linea		;075f   ; linea(484, 7, 484, 205, marco_de_fuera_v2)
	pop bc			;0762   ; Fuera de la pila: A y
	pop bc			;0763   ; Fuera de la pila: Color
	ld hl,(00588h)		;0764   ; marco_de_fuera_v2
	push hl			;0767   ; Color: marco_de_fuera_v2
	ld hl,000cdh		;0768
	push hl			;076b   ; A y: 205
	ld bc,001e3h		;076c   ; A x: 483
	ld de,000cdh		;076f   ; De y: 205
	ld hl,0001bh		;0772   ; De x: 27
	call linea		;0775   ; r8 = linea(27, 205, 483, 205, marco_de_fuera_v2)
	pop bc			;0778   ; Fuera de la pila: A y
	pop bc			;0779   ; Fuera de la pila: Color
	jp marco_de_fuera		;077a   ; vuelve con marco_de_fuera()
limpia_marco:		; Vacia el interior y repasa la barra de arriba
	ld hl,00000h		;077d
	push hl			;0780   ; Color: 0
	ld hl,000bfh		;0781
	push hl			;0784   ; A y: 191
	ld bc,001dfh		;0785   ; A x: 479
	ld de,00008h		;0788   ; De y: 8
	ld hl,00020h		;078b   ; De x: 32
	call rellena		;078e   ; rellena(32, 8, 479, 191, 0)
	pop bc			;0791   ; Fuera de la pila: A y
	pop bc			;0792   ; Fuera de la pila: Color
	ld hl,(0058ah)		;0793   ; marco_de_fuera_v3
	push hl			;0796   ; Color: marco_de_fuera_v3
	ld hl,00006h		;0797
	push hl			;079a   ; A y: 6
	ld bc,0018fh		;079b   ; A x: 399
	ld de,00000h		;079e   ; De y: 0
	ld hl,00090h		;07a1   ; De x: 144
	call rellena		;07a4   ; rellena(144, 0, 399, 6, marco_de_fuera_v3)
	pop bc			;07a7   ; Fuera de la pila: A y
	pop bc			;07a8   ; Fuera de la pila: Color
	ld hl,(00588h)		;07a9   ; marco_de_fuera_v2
	push hl			;07ac   ; Color: marco_de_fuera_v2
	ld hl,00007h		;07ad
	push hl			;07b0   ; A y: 7
	ld bc,0018fh		;07b1   ; A x: 399
	ld de,00007h		;07b4   ; De y: 7
	ld hl,00090h		;07b7   ; De x: 144
	call linea		;07ba   ; r3 = linea(144, 7, 399, 7, marco_de_fuera_v2)
	pop bc			;07bd   ; Fuera de la pila: A y
	pop bc			;07be   ; Fuera de la pila: Color
	ret			;07bf
menu_principal:
	ld de,00006h		;07c0   ; Renglon: 6
	ld hl,00008h		;07c3   ; Columna: 8
	call situa		;07c6   ; situa(8, 6)
	ld hl,(0058eh)		;07c9   ; Color: marco_de_fuera_v5
	ex de,hl			;07cc
	ld hl,00844h		;07cd   ; Texto: txt_0844
	call pon_texto		;07d0   ; pon_texto(txt_0844, marco_de_fuera_v5)
	ld de,00009h		;07d3   ; Renglon: 9
	ld hl,00007h		;07d6   ; Columna: 7
	call situa		;07d9   ; situa(7, 9)
	ld hl,(0058eh)		;07dc   ; Color: marco_de_fuera_v5
	ex de,hl			;07df
	ld hl,00855h		;07e0   ; Texto: txt_0855
	call pon_texto		;07e3   ; pon_texto(txt_0855, marco_de_fuera_v5)
	ld de,0000ah		;07e6   ; Renglon: 10
	ld hl,0000ah		;07e9   ; Columna: 10
	call situa		;07ec   ; situa(10, 10)
	ld hl,(0058eh)		;07ef   ; Color: marco_de_fuera_v5
	ex de,hl			;07f2
	ld hl,00867h		;07f3   ; Texto: txt_0867
	call pon_texto		;07f6   ; pon_texto(txt_0867, marco_de_fuera_v5)
	ld de,0000eh		;07f9   ; Renglon: 14
	ld hl,00009h		;07fc   ; Columna: 9
	call situa		;07ff   ; situa(9, 14)
	ld hl,(0058eh)		;0802   ; Color: marco_de_fuera_v5
	ex de,hl			;0805
	ld hl,00873h		;0806   ; Texto: txt_0873
	call pon_texto		;0809   ; pon_texto(txt_0873, marco_de_fuera_v5)
	ld de,0000fh		;080c   ; Renglon: 15
	ld hl,00009h		;080f   ; Columna: 9
	call situa		;0812   ; situa(9, 15)
	ld hl,(0058eh)		;0815   ; Color: marco_de_fuera_v5
	ex de,hl			;0818
	ld hl,00881h		;0819   ; Texto: txt_0881
	call pon_texto		;081c   ; pon_texto(txt_0881, marco_de_fuera_v5)
	ld de,00012h		;081f   ; Renglon: 18
	ld hl,00009h		;0822   ; Columna: 9
	call situa		;0825   ; situa(9, 18)
	ld hl,(0058eh)		;0828   ; Color: marco_de_fuera_v5
	ex de,hl			;082b
	ld hl,0088dh		;082c   ; Texto: txt_088D
	call pon_texto		;082f   ; pon_texto(txt_088D, marco_de_fuera_v5)
menu_principal_0832:
	ld hl,(0058eh)		;0832   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;0835   ; r13 = espera_tecla(marco_de_fuera_v5)
	call toupper		;0838   ; r14 = toupper(r13)
	cp 041h		;083b
	ret z			;083d   ; if (r14 == 65'A') vuelve con r14; A = r14
	cp 042h		;083e
	jp nz,menu_principal_0832		;0840   ; if (A != 66'B') a 0x0832
	ret			;0843   ; vuelve con A

; ----------------------------------------------------------------------
; DATOS txt_0844: "*** Ultima I ***"
;   0x0844..0x0855  (17 bytes)
DATA_txt_0844:
	defb 02ah,02ah,02ah,020h,055h,06ch,074h,069h,06dh,061h,020h,049h,020h,02ah,02ah,02ah	; 0844  *** Ultima I ***
	defb 000h	; 0854

; ----------------------------------------------------------------------
; DATOS txt_0855: "くらく ふかい ダンジョンから"
;   0x0855..0x0867  (18 bytes)
DATA_txt_0855:
	defb 098h,0f7h,098h,020h,0ech,096h,092h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh,096h	; 0855  ... ... ........
	defb 0f7h,000h	; 0865

; ----------------------------------------------------------------------
; DATOS txt_0867: "はるかなる うちゅうへ"
;   0x0867..0x0873  (12 bytes)
DATA_txt_0867:
	defb 0eah,0f9h,096h,0e5h,0f9h,020h,093h,0e1h,08dh,093h,0edh,000h	; 0867  ..... ......

; ----------------------------------------------------------------------
; DATOS txt_0873: "a) キャラクターさくせい"
;   0x0873..0x0881  (14 bytes)
DATA_txt_0873:
	defb 061h,029h,020h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,09bh,098h,09eh,092h,000h	; 0873  a) ...........

; ----------------------------------------------------------------------
; DATOS txt_0881: "b) ゲームスタート"
;   0x0881..0x088d  (12 bytes)
DATA_txt_0881:
	defb 062h,029h,020h,0b9h,0deh,0b0h,0d1h,0bdh,0c0h,0b0h,0c4h,000h	; 0881  b) .........

; ----------------------------------------------------------------------
; DATOS txt_088D: "どちらに しますか?: "
;   0x088d..0x089b  (14 bytes)
DATA_txt_088D:
	defb 0e4h,0deh,0e1h,0f7h,0e6h,020h,09ch,0efh,09dh,096h,03fh,03ah,020h,000h	; 088d  ..... ....?: .

; ======================================================================
; CODIGO 0x089b..0x0a2a  (399 bytes)
; ======================================================================


pinta_atributo:		; El valor del atributo HL (1 a 6) en su renglon
	ld (004c4h),hl		;089b   ; espera_tecla_v5 = HL
	ld de,00005h		;089e
	add hl,de			;08a1   ; Renglon: (char)(HL+5)
	ex de,hl			;08a2
	ld hl,00018h		;08a3   ; Columna: 24
	call situa		;08a6   ; situa(24, (char)(HL+5))
	ld hl,(0058eh)		;08a9   ; marco_de_fuera_v5
	push hl			;08ac   ; Color: marco_de_fuera_v5
	ld c,020h		;08ad   ; Relleno: 32
	ld hl,(004c4h)		;08af   ; espera_tecla_v5
	add hl,hl			;08b2
	ld de,00160h		;08b3
	add hl,de			;08b6
	ld e,(hl)			;08b7   ; Numero: vida[espera_tecla_v5]
	inc hl			;08b8
	ld d,(hl)			;08b9
	ex de,hl			;08ba
	ld de,00002h		;08bb   ; Cifras: 2
	call pon_numero		;08be   ; r2 = pon_numero(vida[espera_tecla_v5], 2, 32, marco_de_fuera_v5)
	pop bc			;08c1   ; Fuera de la pila: Color
	ret			;08c2
elige_raza:		; Y suma lo que da cada una
	ld hl,00000h		;08c3
	push hl			;08c6   ; Color: 0
	ld hl,00027h		;08c7
	push hl			;08ca   ; A y: 39
	ld bc,001dfh		;08cb   ; A x: 479
	ld de,00020h		;08ce   ; De y: 32
	ld hl,00020h		;08d1   ; De x: 32
	call rellena		;08d4   ; rellena(32, 32, 479, 39, 0)
	pop bc			;08d7   ; Fuera de la pila: A y
	pop bc			;08d8   ; Fuera de la pila: Color
	ld hl,00000h		;08d9
	push hl			;08dc   ; Color: 0
	ld hl,000bfh		;08dd
	push hl			;08e0   ; A y: 191
	ld bc,001dfh		;08e1   ; A x: 479
	ld de,00080h		;08e4   ; De y: 128
	ld hl,00020h		;08e7   ; De x: 32
	call rellena		;08ea   ; rellena(32, 128, 479, 191, 0)
	pop bc			;08ed   ; Fuera de la pila: A y
	pop bc			;08ee   ; Fuera de la pila: Color
	ld de,00011h		;08ef   ; Renglon: 17
	ld hl,00008h		;08f2   ; Columna: 8
	call situa		;08f5   ; situa(8, 17)
	ld hl,(0058eh)		;08f8   ; Color: marco_de_fuera_v5
	ex de,hl			;08fb
	ld hl,00a2ah		;08fc   ; Texto: txt_0A2A
	call pon_texto		;08ff   ; pon_texto(txt_0A2A, marco_de_fuera_v5)
	ld de,00013h		;0902   ; Renglon: 19
	ld hl,00008h		;0905   ; Columna: 8
	call situa		;0908   ; situa(8, 19)
	ld hl,(0058eh)		;090b   ; Color: marco_de_fuera_v5
	ex de,hl			;090e
	ld hl,00a37h		;090f   ; Texto: txt_0A37
	call pon_texto		;0912   ; pon_texto(txt_0A37, marco_de_fuera_v5)
	ld de,00014h		;0915   ; Renglon: 20
	ld hl,00008h		;0918   ; Columna: 8
	call situa		;091b   ; situa(8, 20)
	ld hl,(0058eh)		;091e   ; Color: marco_de_fuera_v5
	ex de,hl			;0921
	ld hl,00a48h		;0922   ; Texto: txt_0A48
	call pon_texto		;0925   ; pon_texto(txt_0A48, marco_de_fuera_v5)
	ld de,00015h		;0928   ; Renglon: 21
	ld hl,00008h		;092b   ; Columna: 8
	call situa		;092e   ; situa(8, 21)
	ld hl,(0058eh)		;0931   ; Color: marco_de_fuera_v5
	ex de,hl			;0934
	ld hl,00a55h		;0935   ; Texto: txt_0A55
	call pon_texto		;0938   ; pon_texto(txt_0A55, marco_de_fuera_v5)
	ld de,00016h		;093b   ; Renglon: 22
	ld hl,00008h		;093e   ; Columna: 8
	call situa		;0941   ; situa(8, 22)
	ld hl,(0058eh)		;0944   ; Color: marco_de_fuera_v5
	ex de,hl			;0947
	ld hl,00a66h		;0948   ; Texto: txt_0A66
	call pon_texto		;094b   ; pon_texto(txt_0A66, marco_de_fuera_v5)
	ld de,00011h		;094e   ; Renglon: 17
	ld hl,00014h		;0951   ; Columna: 20
	call situa		;0954   ; situa(20, 17)
elige_raza_0957:
	ld hl,00001h		;0957
	ld (004c8h),hl		;095a   ; espera_tecla_v7 = 1
	ld hl,(0058eh)		;095d   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;0960   ; r14 = espera_tecla(marco_de_fuera_v5)
	call toupper		;0963   ; r15 = toupper(r14)
	cp 041h		;0966
	jp z,elige_raza_097D		;0968   ; A = r15; if (r15 == 65'A') a 0x097D
	cp 042h		;096b
	jp z,elige_raza_0996		;096d   ; if (A == 66'B') a 0x0996
	cp 043h		;0970
	jp z,elige_raza_09AF		;0972   ; if (A == 67'C') a 0x09AF
	cp 044h		;0975
	jp z,elige_raza_09C8		;0977   ; if (A == 68'D') a 0x09C8
	jp elige_raza_09F1		;097a   ; a 0x09F1
elige_raza_097D:
	ld hl,00000h		;097d
	ld (004c6h),hl		;0980   ; espera_tecla_v6 = 0
	ld hl,(0016ch)		;0983   ; inteligencia
	ld de,00005h		;0986
	add hl,de			;0989
	ld (0016ch),hl		;098a   ; inteligencia += 5
	ld hl,00006h		;098d   ; Primer parametro de pinta_atributo: 6
	call pinta_atributo		;0990   ; r16 = pinta_atributo(6)
	jp elige_raza_09F7		;0993   ; a 0x09F7
elige_raza_0996:
	ld hl,00001h		;0996
	ld (004c6h),hl		;0999   ; espera_tecla_v6 = 1
	ld hl,(00164h)		;099c   ; agilidad
	ld de,00005h		;099f
	add hl,de			;09a2
	ld (00164h),hl		;09a3   ; agilidad += 5
	ld hl,00002h		;09a6   ; Primer parametro de pinta_atributo: 2
	call pinta_atributo		;09a9   ; r17 = pinta_atributo(2)
	jp elige_raza_09F7		;09ac   ; a 0x09F7
elige_raza_09AF:
	ld hl,00002h		;09af
	ld (004c6h),hl		;09b2   ; espera_tecla_v6 = 2
	ld hl,(00162h)		;09b5   ; fuerza
	ld de,00005h		;09b8
	add hl,de			;09bb
	ld (00162h),hl		;09bc   ; fuerza += 5
	ld hl,00001h		;09bf   ; Primer parametro de pinta_atributo: 1
	call pinta_atributo		;09c2   ; r18 = pinta_atributo(1)
	jp elige_raza_09F7		;09c5   ; a 0x09F7
elige_raza_09C8:
	ld hl,00003h		;09c8
	ld (004c6h),hl		;09cb   ; espera_tecla_v6 = 3
	ld hl,(0016ah)		;09ce   ; sabiduria
	ld de,0000ah		;09d1
	add hl,de			;09d4
	ld (0016ah),hl		;09d5   ; sabiduria += 10
	ld hl,(00162h)		;09d8   ; fuerza
	ld de,0fffbh		;09db
	add hl,de			;09de
	ld (00162h),hl		;09df   ; fuerza -= 5
	ld hl,00005h		;09e2   ; Primer parametro de pinta_atributo: 5
	call pinta_atributo		;09e5   ; pinta_atributo(5)
	ld hl,00001h		;09e8   ; Primer parametro de pinta_atributo: 1
	call pinta_atributo		;09eb   ; r20 = pinta_atributo(1)
	jp elige_raza_09F7		;09ee   ; a 0x09F7
elige_raza_09F1:
	ld hl,00000h		;09f1
	ld (004c8h),hl		;09f4   ; espera_tecla_v7 = 0
elige_raza_09F7:
	ld hl,(004c8h)		;09f7   ; espera_tecla_v7
	ld a,l			;09fa
	or h			;09fb
	jp z,elige_raza_0957		;09fc   ; if (espera_tecla_v7 == 0) a 0x0957
	ld de,0000dh		;09ff   ; Renglon: 13
	ld hl,0000ah		;0a02   ; Columna: 10
	call situa		;0a05   ; situa(10, 13)
	ld hl,(0058eh)		;0a08   ; Color: marco_de_fuera_v5
	ex de,hl			;0a0b
	ld hl,00a79h		;0a0c   ; Texto: txt_0A79
	call pon_texto		;0a0f   ; pon_texto(txt_0A79, marco_de_fuera_v5)
	ld hl,(0058eh)		;0a12   ; marco_de_fuera_v5
	push hl			;0a15
	ld hl,(004c6h)		;0a16   ; espera_tecla_v6
	add hl,hl			;0a19
	ld de,00505h		;0a1a   ; nombres_de_razas
	add hl,de			;0a1d
	ld e,(hl)			;0a1e   ; Texto: nombres_de_razas[espera_tecla_v6]
	inc hl			;0a1f
	ld d,(hl)			;0a20
	ex de,hl			;0a21
	pop de			;0a22   ; Color: marco_de_fuera_v5
	call pon_texto		;0a23   ; r23 = pon_texto(nombres_de_razas[espera_tecla_v6], marco_de_fuera_v5)
	ld hl,(004c6h)		;0a26   ; espera_tecla_v6
	ret			;0a29   ; vuelve con espera_tecla_v6

; ----------------------------------------------------------------------
; DATOS txt_0A2A: "しゅぞくの せんたく:"
;   0x0a2a..0x0a37  (13 bytes)
DATA_txt_0A2A:
	defb 09ch,08dh,09fh,0deh,098h,0e9h,020h,09eh,0fdh,0e0h,098h,03ah,000h	; 0a2a  ...... ....:.

; ----------------------------------------------------------------------
; DATOS txt_0A37: "a)  Human(にんげん)"
;   0x0a37..0x0a48  (17 bytes)
DATA_txt_0A37:
	defb 061h,029h,020h,020h,048h,075h,06dh,061h,06eh,028h,0e6h,0fdh,099h,0deh,0fdh,029h	; 0a37  a)  Human(.....)
	defb 000h	; 0a47

; ----------------------------------------------------------------------
; DATOS txt_0A48: "b)  Elf(エルフ)"
;   0x0a48..0x0a55  (13 bytes)
DATA_txt_0A48:
	defb 062h,029h,020h,020h,045h,06ch,066h,028h,0b4h,0d9h,0cch,029h,000h	; 0a48  b)  Elf(...).

; ----------------------------------------------------------------------
; DATOS txt_0A55: "c)  Dwarf(ドワーフ)"
;   0x0a55..0x0a66  (17 bytes)
DATA_txt_0A55:
	defb 063h,029h,020h,020h,044h,077h,061h,072h,066h,028h,0c4h,0deh,0dch,0b0h,0cch,029h	; 0a55  c)  Dwarf(.....)
	defb 000h	; 0a65

; ----------------------------------------------------------------------
; DATOS txt_0A66: "d)  Bobbit(ボビット)"
;   0x0a66..0x0a79  (19 bytes)
DATA_txt_0A66:
	defb 064h,029h,020h,020h,042h,06fh,062h,062h,069h,074h,028h,0ceh,0deh,0cbh,0deh,0afh	; 0a66  d)  Bobbit(.....
	defb 0c4h,029h,000h	; 0a76

; ----------------------------------------------------------------------
; DATOS txt_0A79: "しゅぞく:"
;   0x0a79..0x0a80  (7 bytes)
DATA_txt_0A79:
	defb 09ch,08dh,09fh,0deh,098h,03ah,000h	; 0a79

; ======================================================================
; CODIGO 0x0a80..0x0b4a  (202 bytes)
; ======================================================================


elige_sexo:
	ld hl,00000h		;0a80
	push hl			;0a83   ; Color: 0
	ld hl,000bfh		;0a84
	push hl			;0a87   ; A y: 191
	ld bc,001dfh		;0a88   ; A x: 479
	ld de,00090h		;0a8b   ; De y: 144
	ld hl,00020h		;0a8e   ; De x: 32
	call rellena		;0a91   ; rellena(32, 144, 479, 191, 0)
	pop bc			;0a94   ; Fuera de la pila: A y
	pop bc			;0a95   ; Fuera de la pila: Color
	ld de,00011h		;0a96   ; Renglon: 17
	ld hl,00008h		;0a99   ; Columna: 8
	call situa		;0a9c   ; situa(8, 17)
	ld hl,(0058eh)		;0a9f   ; Color: marco_de_fuera_v5
	ex de,hl			;0aa2
	ld hl,00b4ah		;0aa3   ; Texto: txt_0B4A
	call pon_texto		;0aa6   ; pon_texto(txt_0B4A, marco_de_fuera_v5)
	ld de,00013h		;0aa9   ; Renglon: 19
	ld hl,00009h		;0aac   ; Columna: 9
	call situa		;0aaf   ; situa(9, 19)
	ld hl,(0058eh)		;0ab2   ; Color: marco_de_fuera_v5
	ex de,hl			;0ab5
	ld hl,00b57h		;0ab6   ; Texto: txt_0B57
	call pon_texto		;0ab9   ; pon_texto(txt_0B57, marco_de_fuera_v5)
	ld de,00014h		;0abc   ; Renglon: 20
	ld hl,00009h		;0abf   ; Columna: 9
	call situa		;0ac2   ; situa(9, 20)
	ld hl,(0058eh)		;0ac5   ; Color: marco_de_fuera_v5
	ex de,hl			;0ac8
	ld hl,00b65h		;0ac9   ; Texto: txt_0B65
	call pon_texto		;0acc   ; pon_texto(txt_0B65, marco_de_fuera_v5)
	ld de,00011h		;0acf   ; Renglon: 17
	ld hl,00014h		;0ad2   ; Columna: 20
	call situa		;0ad5   ; situa(20, 17)
elige_sexo_0AD8:
	ld hl,00001h		;0ad8
	ld (004cch),hl		;0adb   ; espera_tecla_v9 = 1
	ld hl,(0058eh)		;0ade   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;0ae1   ; r9 = espera_tecla(marco_de_fuera_v5)
	call toupper		;0ae4   ; r10 = toupper(r9)
	cp 041h		;0ae7
	jp z,elige_sexo_0AF4		;0ae9   ; A = r10; if (r10 == 65'A') a 0x0AF4
	cp 042h		;0aec
	jp z,elige_sexo_0AFD		;0aee   ; if (A == 66'B') a 0x0AFD
	jp elige_sexo_0B06		;0af1   ; a 0x0B06
elige_sexo_0AF4:
	ld hl,00000h		;0af4
	ld (004cah),hl		;0af7   ; espera_tecla_v8 = 0
	jp elige_sexo_0B0C		;0afa   ; a 0x0B0C
elige_sexo_0AFD:
	ld hl,00001h		;0afd
	ld (004cah),hl		;0b00   ; espera_tecla_v8 = 1
	jp elige_sexo_0B0C		;0b03   ; a 0x0B0C
elige_sexo_0B06:
	ld hl,00000h		;0b06
	ld (004cch),hl		;0b09   ; espera_tecla_v9 = 0
elige_sexo_0B0C:
	ld hl,(004cch)		;0b0c   ; espera_tecla_v9
	ld a,l			;0b0f
	or h			;0b10
	jp z,elige_sexo_0AD8		;0b11   ; if (espera_tecla_v9 == 0) a 0x0AD8
	ld de,0000eh		;0b14   ; Renglon: 14
	ld hl,0000ah		;0b17   ; Columna: 10
	call situa		;0b1a   ; situa(10, 14)
	ld hl,(0058eh)		;0b1d   ; Color: marco_de_fuera_v5
	ex de,hl			;0b20
	ld hl,00b75h		;0b21   ; Texto: txt_0B75
	call pon_texto		;0b24   ; pon_texto(txt_0B75, marco_de_fuera_v5)
	ld hl,(004cah)		;0b27   ; espera_tecla_v8
	ld a,l			;0b2a
	or h			;0b2b
	jp nz,elige_sexo_0B3C		;0b2c   ; if (espera_tecla_v8 != 0) a 0x0B3C
	ld hl,(0058eh)		;0b2f   ; Color: marco_de_fuera_v5
	ex de,hl			;0b32
	ld hl,00b7ch		;0b33   ; Texto: txt_0B7C
	call pon_texto		;0b36   ; r13 = pon_texto(txt_0B7C, marco_de_fuera_v5)
	jp elige_sexo_0B46		;0b39   ; a 0x0B46
elige_sexo_0B3C:
	ld hl,(0058eh)		;0b3c   ; Color: marco_de_fuera_v5
	ex de,hl			;0b3f
	ld hl,00b86h		;0b40   ; Texto: txt_0B86
	call pon_texto		;0b43   ; pon_texto(txt_0B86, marco_de_fuera_v5)
elige_sexo_0B46:
	ld hl,(004cah)		;0b46   ; espera_tecla_v8
	ret			;0b49   ; vuelve con espera_tecla_v8

; ----------------------------------------------------------------------
; DATOS txt_0B4A: "せいべつの せんたく:"
;   0x0b4a..0x0b57  (13 bytes)
DATA_txt_0B4A:
	defb 09eh,092h,0edh,0deh,0e2h,0e9h,020h,09eh,0fdh,0e0h,098h,03ah,000h	; 0b4a  ...... ....:.

; ----------------------------------------------------------------------
; DATOS txt_0B57: "a)  Male(おとこ)"
;   0x0b57..0x0b65  (14 bytes)
DATA_txt_0B57:
	defb 061h,029h,020h,020h,04dh,061h,06ch,065h,028h,095h,0e4h,09ah,029h,000h	; 0b57  a)  Male(...).

; ----------------------------------------------------------------------
; DATOS txt_0B65: "b)  Female(おんな)"
;   0x0b65..0x0b75  (16 bytes)
DATA_txt_0B65:
	defb 062h,029h,020h,020h,046h,065h,06dh,061h,06ch,065h,028h,095h,0fdh,0e5h,029h,000h	; 0b65  b)  Female(...).

; ----------------------------------------------------------------------
; DATOS txt_0B75: "せいべつ:"
;   0x0b75..0x0b7c  (7 bytes)
DATA_txt_0B75:
	defb 09eh,092h,0edh,0deh,0e2h,03ah,000h	; 0b75

; ----------------------------------------------------------------------
; DATOS txt_0B7C: "Male(おとこ)"
;   0x0b7c..0x0b86  (10 bytes)
DATA_txt_0B7C:
	defb 04dh,061h,06ch,065h,028h,095h,0e4h,09ah,029h,000h	; 0b7c  Male(...).

; ----------------------------------------------------------------------
; DATOS txt_0B86: "Female(おんな)"
;   0x0b86..0x0b92  (12 bytes)
DATA_txt_0B86:
	defb 046h,065h,06dh,061h,06ch,065h,028h,095h,0fdh,0e5h,029h,000h	; 0b86  Female(...).

; ======================================================================
; CODIGO 0x0b92..0x0ce3  (337 bytes)
; ======================================================================


elige_oficio:		; Y suma lo que da cada uno
	ld hl,00000h		;0b92
	push hl			;0b95   ; Color: 0
	ld hl,000bfh		;0b96
	push hl			;0b99   ; A y: 191
	ld bc,001dfh		;0b9a   ; A x: 479
	ld de,00090h		;0b9d   ; De y: 144
	ld hl,00020h		;0ba0   ; De x: 32
	call rellena		;0ba3   ; rellena(32, 144, 479, 191, 0)
	pop bc			;0ba6   ; Fuera de la pila: A y
	pop bc			;0ba7   ; Fuera de la pila: Color
	ld de,00011h		;0ba8   ; Renglon: 17
	ld hl,00007h		;0bab   ; Columna: 7
	call situa		;0bae   ; situa(7, 17)
	ld hl,(0058eh)		;0bb1   ; Color: marco_de_fuera_v5
	ex de,hl			;0bb4
	ld hl,00ce3h		;0bb5   ; Texto: txt_0CE3
	call pon_texto		;0bb8   ; pon_texto(txt_0CE3, marco_de_fuera_v5)
	ld de,00013h		;0bbb   ; Renglon: 19
	ld hl,00008h		;0bbe   ; Columna: 8
	call situa		;0bc1   ; situa(8, 19)
	ld hl,(0058eh)		;0bc4   ; Color: marco_de_fuera_v5
	ex de,hl			;0bc7
	ld hl,00cf2h		;0bc8   ; Texto: txt_0CF2
	call pon_texto		;0bcb   ; pon_texto(txt_0CF2, marco_de_fuera_v5)
	ld de,00014h		;0bce   ; Renglon: 20
	ld hl,00008h		;0bd1   ; Columna: 8
	call situa		;0bd4   ; situa(8, 20)
	ld hl,(0058eh)		;0bd7   ; Color: marco_de_fuera_v5
	ex de,hl			;0bda
	ld hl,00d03h		;0bdb   ; Texto: txt_0D03
	call pon_texto		;0bde   ; pon_texto(txt_0D03, marco_de_fuera_v5)
	ld de,00015h		;0be1   ; Renglon: 21
	ld hl,00008h		;0be4   ; Columna: 8
	call situa		;0be7   ; situa(8, 21)
	ld hl,(0058eh)		;0bea   ; Color: marco_de_fuera_v5
	ex de,hl			;0bed
	ld hl,00d14h		;0bee   ; Texto: txt_0D14
	call pon_texto		;0bf1   ; pon_texto(txt_0D14, marco_de_fuera_v5)
	ld de,00016h		;0bf4   ; Renglon: 22
	ld hl,00008h		;0bf7   ; Columna: 8
	call situa		;0bfa   ; situa(8, 22)
	ld hl,(0058eh)		;0bfd   ; Color: marco_de_fuera_v5
	ex de,hl			;0c00
	ld hl,00d27h		;0c01   ; Texto: txt_0D27
	call pon_texto		;0c04   ; pon_texto(txt_0D27, marco_de_fuera_v5)
	ld de,00011h		;0c07   ; Renglon: 17
	ld hl,00015h		;0c0a   ; Columna: 21
	call situa		;0c0d   ; situa(21, 17)
elige_oficio_0C10:
	ld hl,00001h		;0c10
	ld (004d0h),hl		;0c13   ; espera_tecla_v11 = 1
	ld hl,(0058eh)		;0c16   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;0c19   ; r13 = espera_tecla(marco_de_fuera_v5)
	call toupper		;0c1c   ; r14 = toupper(r13)
	cp 041h		;0c1f
	jp z,elige_oficio_0C36		;0c21   ; A = r14; if (r14 == 65'A') a 0x0C36
	cp 042h		;0c24
	jp z,elige_oficio_0C5F		;0c26   ; if (A == 66'B') a 0x0C5F
	cp 043h		;0c29
	jp z,elige_oficio_0C78		;0c2b   ; if (A == 67'C') a 0x0C78
	cp 044h		;0c2e
	jp z,elige_oficio_0C91		;0c30   ; if (A == 68'D') a 0x0C91
	jp elige_oficio_0CAA		;0c33   ; a 0x0CAA
elige_oficio_0C36:
	ld hl,00000h		;0c36
	ld (004ceh),hl		;0c39   ; espera_tecla_v10 = 0
	ld hl,(00162h)		;0c3c   ; fuerza
	ld de,0000ah		;0c3f
	add hl,de			;0c42
	ld (00162h),hl		;0c43   ; fuerza += 10
	ld hl,(00164h)		;0c46   ; agilidad
	ld de,0000ah		;0c49
	add hl,de			;0c4c
	ld (00164h),hl		;0c4d   ; agilidad += 10
	ld hl,00001h		;0c50   ; Primer parametro de pinta_atributo: 1
	call pinta_atributo		;0c53   ; pinta_atributo(1)
	ld hl,00002h		;0c56   ; Primer parametro de pinta_atributo: 2
	call pinta_atributo		;0c59   ; r16 = pinta_atributo(2)
	jp elige_oficio_0CB0		;0c5c   ; a 0x0CB0
elige_oficio_0C5F:
	ld hl,00001h		;0c5f
	ld (004ceh),hl		;0c62   ; espera_tecla_v10 = 1
	ld hl,(0016ah)		;0c65   ; sabiduria
	ld de,0000ah		;0c68
	add hl,de			;0c6b
	ld (0016ah),hl		;0c6c   ; sabiduria += 10
	ld hl,00005h		;0c6f   ; Primer parametro de pinta_atributo: 5
	call pinta_atributo		;0c72   ; r17 = pinta_atributo(5)
	jp elige_oficio_0CB0		;0c75   ; a 0x0CB0
elige_oficio_0C78:
	ld hl,00002h		;0c78
	ld (004ceh),hl		;0c7b   ; espera_tecla_v10 = 2
	ld hl,(0016ch)		;0c7e   ; inteligencia
	ld de,0000ah		;0c81
	add hl,de			;0c84
	ld (0016ch),hl		;0c85   ; inteligencia += 10
	ld hl,00006h		;0c88   ; Primer parametro de pinta_atributo: 6
	call pinta_atributo		;0c8b   ; r18 = pinta_atributo(6)
	jp elige_oficio_0CB0		;0c8e   ; a 0x0CB0
elige_oficio_0C91:
	ld hl,00003h		;0c91
	ld (004ceh),hl		;0c94   ; espera_tecla_v10 = 3
	ld hl,(00164h)		;0c97   ; agilidad
	ld de,0000ah		;0c9a
	add hl,de			;0c9d
	ld (00164h),hl		;0c9e   ; agilidad += 10
	ld hl,00002h		;0ca1   ; Primer parametro de pinta_atributo: 2
	call pinta_atributo		;0ca4   ; r19 = pinta_atributo(2)
	jp elige_oficio_0CB0		;0ca7   ; a 0x0CB0
elige_oficio_0CAA:
	ld hl,00000h		;0caa
	ld (004d0h),hl		;0cad   ; espera_tecla_v11 = 0
elige_oficio_0CB0:
	ld hl,(004d0h)		;0cb0   ; espera_tecla_v11
	ld a,l			;0cb3
	or h			;0cb4
	jp z,elige_oficio_0C10		;0cb5   ; if (espera_tecla_v11 == 0) a 0x0C10
	ld de,0000fh		;0cb8   ; Renglon: 15
	ld hl,0000ah		;0cbb   ; Columna: 10
	call situa		;0cbe   ; situa(10, 15)
	ld hl,(0058eh)		;0cc1   ; Color: marco_de_fuera_v5
	ex de,hl			;0cc4
	ld hl,00d38h		;0cc5   ; Texto: txt_0D38
	call pon_texto		;0cc8   ; pon_texto(txt_0D38, marco_de_fuera_v5)
	ld hl,(0058eh)		;0ccb   ; marco_de_fuera_v5
	push hl			;0cce
	ld hl,(004ceh)		;0ccf   ; espera_tecla_v10
	add hl,hl			;0cd2
	ld de,00524h		;0cd3   ; nombres_de_oficios
	add hl,de			;0cd6
	ld e,(hl)			;0cd7   ; Texto: nombres_de_oficios[espera_tecla_v10]
	inc hl			;0cd8
	ld d,(hl)			;0cd9
	ex de,hl			;0cda
	pop de			;0cdb   ; Color: marco_de_fuera_v5
	call pon_texto		;0cdc   ; r22 = pon_texto(nombres_de_oficios[espera_tecla_v10], marco_de_fuera_v5)
	ld hl,(004ceh)		;0cdf   ; espera_tecla_v10
	ret			;0ce2   ; vuelve con espera_tecla_v10

; ----------------------------------------------------------------------
; DATOS txt_0CE3: "しょくぎょうの せんたく:"
;   0x0ce3..0x0cf2  (15 bytes)
DATA_txt_0CE3:
	defb 09ch,08eh,098h,097h,0deh,08eh,093h,0e9h,020h,09eh,0fdh,0e0h,098h,03ah,000h	; 0ce3  ........ ....:.

; ----------------------------------------------------------------------
; DATOS txt_0CF2: "a)  Fighter(せんし)"
;   0x0cf2..0x0d03  (17 bytes)
DATA_txt_0CF2:
	defb 061h,029h,020h,020h,046h,069h,067h,068h,074h,065h,072h,028h,09eh,0fdh,09ch,029h	; 0cf2  a)  Fighter(...)
	defb 000h	; 0d02

; ----------------------------------------------------------------------
; DATOS txt_0D03: "b)  Cleric(そうりょ)"
;   0x0d03..0x0d14  (17 bytes)
DATA_txt_0D03:
	defb 062h,029h,020h,020h,043h,06ch,065h,072h,069h,063h,028h,09fh,093h,0f8h,08eh,029h	; 0d03  b)  Cleric(....)
	defb 000h	; 0d13

; ----------------------------------------------------------------------
; DATOS txt_0D14: "c)  Wizard(まじゅつし)"
;   0x0d14..0x0d27  (19 bytes)
DATA_txt_0D14:
	defb 063h,029h,020h,020h,057h,069h,07ah,061h,072h,064h,028h,0efh,09ch,0deh,08dh,0e2h	; 0d14  c)  Wizard(.....
	defb 09ch,029h,000h	; 0d24

; ----------------------------------------------------------------------
; DATOS txt_0D27: "d)  Thief(とうぞく)"
;   0x0d27..0x0d38  (17 bytes)
DATA_txt_0D27:
	defb 064h,029h,020h,020h,054h,068h,069h,065h,066h,028h,0e4h,093h,09fh,0deh,098h,029h	; 0d27  d)  Thief(.....)
	defb 000h	; 0d37

; ----------------------------------------------------------------------
; DATOS txt_0D38: "しょくぎょう:"
;   0x0d38..0x0d41  (9 bytes)
DATA_txt_0D38:
	defb 09ch,08eh,098h,097h,0deh,08eh,093h,03ah,000h	; 0d38  .......:.

; ======================================================================
; CODIGO 0x0d41..0x0e1a  (217 bytes)
; ======================================================================


pide_nombre:		; Hasta diez letras
	ld hl,00000h		;0d41
	push hl			;0d44
	ld bc,00000h		;0d45
	push bc			;0d48   ; Tercer parametro: 0
	ld hl,00000h		;0d49
	push hl			;0d4c   ; Color: 0
	ld hl,000bfh		;0d4d
	push hl			;0d50   ; A y: 191
	ld bc,001dfh		;0d51   ; A x: 479
	ld de,00080h		;0d54   ; De y: 128
	ld hl,00020h		;0d57   ; De x: 32
	call rellena		;0d5a   ; rellena(32, 128, 479, 191, 0)
	pop bc			;0d5d   ; Fuera de la pila: A y
	pop bc			;0d5e   ; Fuera de la pila: Color
	ld de,00011h		;0d5f   ; Renglon: 17
	ld hl,00002h		;0d62   ; Columna: 2
	call situa		;0d65   ; situa(2, 17)
	ld hl,(0058eh)		;0d68   ; Color: marco_de_fuera_v5
	ex de,hl			;0d6b
	ld hl,00e1ah		;0d6c   ; Texto: txt_0E1A
	call pon_texto		;0d6f   ; pon_texto(txt_0E1A, marco_de_fuera_v5, 0)
	pop bc			;0d72   ; Fuera de la pila: un parametro
	pop hl			;0d73   ; HL = 0; BC = 0
pide_nombre_0D74:
	push hl			;0d74
	push bc			;0d75
	ld hl,(0058eh)		;0d76   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;0d79   ; r4 = espera_tecla(marco_de_fuera_v5)
	ld e,a			;0d7c
	cp 07fh		;0d7d
	jp nz,pide_nombre_0D86		;0d7f   ; s0 = HL; s1 = BC; DE = (hi(DE?):r4); if (r4 != 127) a 0x0D86
	xor a			;0d82
	jp pide_nombre_0D87		;0d83   ; A = 0; a 0x0D87
pide_nombre_0D86:
	ld a,e			;0d86   ; A = (char)DE
pide_nombre_0D87:
	ld e,a			;0d87
	pop bc			;0d88
	pop hl			;0d89
	ld a,e			;0d8a
	cp 021h		;0d8b
	jp c,pide_nombre_0D99		;0d8d   ; HL = s0; DE = (hi(DE):A); BC = s1; if (A < 33'!') a 0x0D99
	ld a,c			;0d90
	sub 00ah		;0d91
	ld a,b			;0d93
	sbc a,000h		;0d94
	jp c,pide_nombre_0DB0		;0d96   ; if (BC < 10) a 0x0DB0
pide_nombre_0D99:
	ld a,e			;0d99
	cp 020h		;0d9a
	jp nz,pide_nombre_0DC5		;0d9c   ; if ((char)DE != 32) a 0x0DC5
	xor a			;0d9f
	sub c			;0da0
	ld a,000h		;0da1
	sbc a,b			;0da3
	jp nc,pide_nombre_0DC5		;0da4   ; if (BC == 0) a 0x0DC5
	ld a,c			;0da7
	sub 00ah		;0da8
	ld a,b			;0daa
	sbc a,000h		;0dab
	jp nc,pide_nombre_0DC5		;0dad   ; if (BC >= 10) a 0x0DC5
pide_nombre_0DB0:
	push hl			;0db0
	ld hl,0014ah		;0db1
	add hl,bc			;0db4
	ld (hl),e			;0db5   ; nombre[BC] = (char)DE
	inc bc			;0db6
	push bc			;0db7   ; Tercer parametro: BC+1
	ld a,e			;0db8
	ld hl,(0058eh)		;0db9   ; Color: marco_de_fuera_v5
	ex de,hl			;0dbc
	call pon_letra		;0dbd   ; r5 = pon_letra(DE, marco_de_fuera_v5, BC+1)
	pop bc			;0dc0   ; Fuera de la pila: un parametro
	pop hl			;0dc1
	jp pide_nombre_0E02		;0dc2   ; BC = BC+1; a 0x0E02
pide_nombre_0DC5:
	ld a,e			;0dc5
	cp 001h		;0dc6
	jp z,pide_nombre_0DD1		;0dc8   ; if ((char)DE == 1) a 0x0DD1
	ld a,e			;0dcb
	cp 008h		;0dcc
	jp nz,pide_nombre_0DEB		;0dce   ; if ((char)DE != 8) a 0x0DEB
pide_nombre_0DD1:
	xor a			;0dd1
	sub c			;0dd2
	ld a,000h		;0dd3
	sbc a,b			;0dd5
	jp nc,pide_nombre_0DEB		;0dd6   ; if (BC == 0) a 0x0DEB
	push hl			;0dd9
	dec bc			;0dda
	push bc			;0ddb   ; Tercer parametro: BC-1
	ld hl,(0058eh)		;0ddc   ; Color: marco_de_fuera_v5
	ex de,hl			;0ddf
	ld hl,00e2bh		;0de0   ; Texto: txt_0E2B
	call pon_texto		;0de3   ; r6 = pon_texto(txt_0E2B, marco_de_fuera_v5, BC-1)
	pop bc			;0de6   ; Fuera de la pila: un parametro
	pop hl			;0de7
	jp pide_nombre_0E02		;0de8   ; BC = BC-1; a 0x0E02
pide_nombre_0DEB:
	ld a,e			;0deb
	cp 00dh		;0dec
	jp nz,pide_nombre_0E02		;0dee   ; if ((char)DE != 13) a 0x0E02
	xor a			;0df1
	sub c			;0df2
	ld a,000h		;0df3
	sbc a,b			;0df5
	jp nc,pide_nombre_0E02		;0df6   ; if (BC == 0) a 0x0E02
	ld hl,0014ah		;0df9
	add hl,bc			;0dfc
	ld (hl),000h		;0dfd   ; nombre[BC] = 0
	ld hl,00001h		;0dff   ; HL = 1
pide_nombre_0E02:
	ld a,l			;0e02
	or h			;0e03
	jp z,pide_nombre_0D74		;0e04   ; if (HL == 0) a 0x0D74
	ld de,00004h		;0e07   ; Renglon: 4
	ld hl,0000bh		;0e0a   ; Columna: 11
	call situa		;0e0d   ; r7 = situa(11, 4)
	ld hl,(0058eh)		;0e10   ; marco_de_fuera_v5
	ex de,hl			;0e13
	ld hl,0014ah		;0e14
	jp pon_texto		;0e17   ; vuelve con pon_texto(330, marco_de_fuera_v5)

; ----------------------------------------------------------------------
; DATOS txt_0E1A: "そのキャラクターの なまえは: "
;   0x0e1a..0x0e2b  (17 bytes)
DATA_txt_0E1A:
	defb 09fh,0e9h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0e9h,020h,0e5h,0efh,094h,0eah,03ah,020h	; 0e1a  ......... ....: 
	defb 000h	; 0e2a

; ----------------------------------------------------------------------
; DATOS txt_0E2B: "<08> <08>"
;   0x0e2b..0x0e2f  (4 bytes)
DATA_txt_0E2B:
	defb 008h,020h,008h,000h	; 0e2b

; ======================================================================
; CODIGO 0x0e2f..0x0ea2  (115 bytes)
; ======================================================================


titulo_del_marco:		; El texto HL en la barra de arriba, entre dos adornos
	ld (004d2h),hl		;0e2f   ; espera_tecla_v12 = HL
	ld de,00000h		;0e32   ; Renglon: 0
	ld hl,00009h		;0e35   ; Columna: 9
	call adorno_izquierdo		;0e38   ; adorno_izquierdo(9, 0)
	ld hl,(0058eh)		;0e3b   ; Color: marco_de_fuera_v5
	ex de,hl			;0e3e
	ld hl,(004d2h)		;0e3f   ; Texto: espera_tecla_v12
	call pon_texto		;0e42   ; r2 = pon_texto(espera_tecla_v12, marco_de_fuera_v5)
	ld de,00000h		;0e45
	ld hl,00018h		;0e48
	jp adorno_derecho		;0e4b   ; -> adorno_derecho
pitido:
	ld hl,00001h		;0e4e
	jp ruido		;0e51   ; vuelve con ruido(1)
pregunta_guardar:
	ld hl,00000h		;0e54
	push hl			;0e57   ; Color: 0
	ld hl,000bfh		;0e58
	push hl			;0e5b   ; A y: 191
	ld bc,001dfh		;0e5c   ; A x: 479
	ld de,00080h		;0e5f   ; De y: 128
	ld hl,00020h		;0e62   ; De x: 32
	call rellena		;0e65   ; rellena(32, 128, 479, 191, 0)
	pop bc			;0e68   ; Fuera de la pila: A y
	pop bc			;0e69   ; Fuera de la pila: Color
	ld de,00016h		;0e6a   ; Renglon: 22
	ld hl,00002h		;0e6d   ; Columna: 2
	call situa		;0e70   ; situa(2, 22)
	ld hl,(0058eh)		;0e73   ; Color: marco_de_fuera_v5
	ex de,hl			;0e76
	ld hl,00ea2h		;0e77   ; Texto: txt_0EA2
	call pon_texto		;0e7a   ; pon_texto(txt_0EA2, marco_de_fuera_v5)
pregunta_guardar_0E7D:
	ld hl,(0058eh)		;0e7d   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;0e80   ; r4 = espera_tecla(marco_de_fuera_v5)
	call toupper		;0e83   ; r5 = toupper(r4)
	cp 059h		;0e86
	jp nz,pregunta_guardar_0E99		;0e88   ; A = r5; if (r5 != 89'Y') a 0x0E99
	ld hl,(0058eh)		;0e8b   ; Color: marco_de_fuera_v5
	ex de,hl			;0e8e
	ld hl,00ebch		;0e8f   ; Texto: txt_0EBC
	call pon_texto		;0e92   ; r6 = pon_texto(txt_0EBC, marco_de_fuera_v5)
	ld hl,00001h		;0e95
	ret			;0e98   ; vuelve con 1
pregunta_guardar_0E99:
	cp 04eh		;0e99
	jp nz,pregunta_guardar_0E7D		;0e9b   ; if (A != 78'N') a 0x0E7D
	ld hl,00000h		;0e9e
	ret			;0ea1   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS txt_0EA2: "このキャラクターを ほぞんしますか? (Y-N)"
;   0x0ea2..0x0ebc  (26 bytes)
DATA_txt_0EA2:
	defb 09ah,0e9h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,086h,020h,0eeh,09fh,0deh,0fdh,09ch,0efh	; 0ea2  ......... ......
	defb 09dh,096h,03fh,020h,028h,059h,02dh,04eh,029h,000h	; 0eb2  ..? (Y-N).

; ----------------------------------------------------------------------
; DATOS txt_0EBC: "Yes"
;   0x0ebc..0x0ec0  (4 bytes)
DATA_txt_0EBC:
	defb 059h,065h,073h,000h	; 0ebc

; ======================================================================
; CODIGO 0x0ec0..0x10c4  (516 bytes)
; ======================================================================


borra_flechas:
	ld (004d4h),hl		;0ec0   ; espera_tecla_v13 = HL
	ld de,00005h		;0ec3
	add hl,de			;0ec6   ; Renglon: (char)(HL+5)
	ex de,hl			;0ec7
	ld hl,00003h		;0ec8   ; Columna: 3
	call situa		;0ecb   ; situa(3, (char)(HL+5))
	ld hl,(0058eh)		;0ece   ; Color: marco_de_fuera_v5
	ex de,hl			;0ed1
	ld a,020h		;0ed2
	call pon_letra		;0ed4   ; pon_letra(DE?, marco_de_fuera_v5)
	ld hl,(004d4h)		;0ed7   ; espera_tecla_v13
	ld de,00005h		;0eda
	add hl,de			;0edd   ; Renglon: (char)(espera_tecla_v13+5)
	ex de,hl			;0ede
	ld hl,0001bh		;0edf   ; Columna: 27
	call situa		;0ee2   ; r3 = situa(27, (char)(espera_tecla_v13+5))
	ld hl,(0058eh)		;0ee5   ; marco_de_fuera_v5
	ex de,hl			;0ee8
	ld a,020h		;0ee9
	jp pon_letra		;0eeb   ; vuelve con pon_letra(DE?, marco_de_fuera_v5)
pon_flechas:
	ld (004d6h),hl		;0eee   ; espera_tecla_v14 = HL
	ld de,00005h		;0ef1
	add hl,de			;0ef4   ; Renglon: (char)(HL+5)
	ex de,hl			;0ef5
	ld hl,00003h		;0ef6   ; Columna: 3
	call adorno_izquierdo		;0ef9   ; r1 = adorno_izquierdo(3, (char)(HL+5))
	ld hl,(004d6h)		;0efc   ; espera_tecla_v14
	ld de,00005h		;0eff
	add hl,de			;0f02
	ex de,hl			;0f03
	ld hl,0001bh		;0f04
	jp adorno_derecho		;0f07   ; -> adorno_derecho
baja_atributo:		; No baja de 10
	ld (004d8h),hl		;0f0a   ; espera_tecla_v15 = HL
	add hl,hl			;0f0d
	ld de,00160h		;0f0e
	add hl,de			;0f11
	ld e,(hl)			;0f12
	inc hl			;0f13
	ld d,(hl)			;0f14
	ld hl,0000ah		;0f15
	call compara_con_signo		;0f18
	jp nc,baja_atributo_0F39		;0f1b   ; if (10 >= vida[HL]) a 0x0F39
	ld hl,(004d8h)		;0f1e   ; espera_tecla_v15
	add hl,hl			;0f21
	ld de,00160h		;0f22
	add hl,de			;0f25
	ld a,(hl)			;0f26
	sub 001h		;0f27
	ld (hl),a			;0f29
	inc hl			;0f2a
	ld a,(hl)			;0f2b
	sbc a,000h		;0f2c
	ld (hl),a			;0f2e   ; vida[espera_tecla_v15]--
	ld hl,(004d8h)		;0f2f   ; Primer parametro de pinta_atributo: espera_tecla_v15
	call pinta_atributo		;0f32   ; r1 = pinta_atributo(espera_tecla_v15)
	ld hl,00001h		;0f35
	ret			;0f38   ; vuelve con 1
baja_atributo_0F39:
	ld hl,00000h		;0f39
	ret			;0f3c   ; vuelve con 0
sube_atributo:		; No pasa de 25, y hacen falta puntos por repartir
	ld (004dah),hl		;0f3d   ; espera_tecla_v16 = HL
	add hl,hl			;0f40
	ld de,00160h		;0f41
	add hl,de			;0f44
	ld e,(hl)			;0f45
	inc hl			;0f46
	ld d,(hl)			;0f47
	ex de,hl			;0f48
	ld de,00019h		;0f49
	call compara_con_signo		;0f4c
	jp nc,sube_atributo_0F78		;0f4f   ; if (vida[HL] >= 25) a 0x0F78
	ld hl,(004beh)		;0f52   ; espera_tecla_v2
	xor a			;0f55
	sub l			;0f56
	ld a,000h		;0f57
	sbc a,h			;0f59
	jp nc,sube_atributo_0F78		;0f5a   ; if (espera_tecla_v2 == 0) a 0x0F78
	ld hl,(004dah)		;0f5d   ; espera_tecla_v16
	add hl,hl			;0f60
	ld de,00160h		;0f61
	add hl,de			;0f64
	ld a,(hl)			;0f65
	add a,001h		;0f66
	ld (hl),a			;0f68
	inc hl			;0f69
	ld a,(hl)			;0f6a
	adc a,000h		;0f6b
	ld (hl),a			;0f6d   ; vida[espera_tecla_v16]++
	ld hl,(004dah)		;0f6e   ; Primer parametro de pinta_atributo: espera_tecla_v16
	call pinta_atributo		;0f71   ; r1 = pinta_atributo(espera_tecla_v16)
	ld hl,00001h		;0f74
	ret			;0f77   ; vuelve con 1
sube_atributo_0F78:
	ld hl,00000h		;0f78
	ret			;0f7b   ; vuelve con 0
atributo_de_arriba:
	push hl			;0f7c
	call borra_flechas		;0f7d   ; borra_flechas(HL)
	pop hl			;0f80
	dec hl			;0f81
	ld a,l			;0f82
	sub 001h		;0f83
	ld a,h			;0f85
	sbc a,000h		;0f86
	jp nc,atributo_de_arriba_0F8E		;0f88   ; HL = HL-1; if (HL >= 1) a 0x0F8E
	ld hl,00006h		;0f8b   ; HL = 6
atributo_de_arriba_0F8E:
	push hl			;0f8e
	call pon_flechas		;0f8f   ; r2 = pon_flechas(HL)
	pop hl			;0f92
	ret			;0f93   ; vuelve con HL
atributo_de_abajo:
	push hl			;0f94
	call borra_flechas		;0f95   ; borra_flechas(HL)
	pop hl			;0f98
	inc hl			;0f99
	ld a,006h		;0f9a
	sub l			;0f9c
	ld a,000h		;0f9d
	sbc a,h			;0f9f
	jp nc,atributo_de_abajo_0FA6		;0fa0   ; HL = HL+1; if (HL <= 6) a 0x0FA6
	ld hl,00001h		;0fa3   ; HL = 1
atributo_de_abajo_0FA6:
	push hl			;0fa6
	call pon_flechas		;0fa7   ; r2 = pon_flechas(HL)
	pop hl			;0faa
	ret			;0fab   ; vuelve con HL
pantalla_atributos:
	ld hl,00000h		;0fac
	push hl			;0faf   ; Color: 0
	ld hl,000b7h		;0fb0
	push hl			;0fb3   ; A y: 183
	ld bc,001dfh		;0fb4   ; A x: 479
	ld de,00008h		;0fb7   ; De y: 8
	ld hl,00020h		;0fba   ; De x: 32
	call rellena		;0fbd   ; rellena(32, 8, 479, 183, 0)
	pop bc			;0fc0   ; Fuera de la pila: A y
	pop bc			;0fc1   ; Fuera de la pila: Color
	ld de,00004h		;0fc2   ; Renglon: 4
	ld hl,00005h		;0fc5   ; Columna: 5
	call situa		;0fc8   ; situa(5, 4)
	ld hl,(0058eh)		;0fcb   ; Color: marco_de_fuera_v5
	ex de,hl			;0fce
	ld hl,010c4h		;0fcf   ; Texto: txt_10C4
	call pon_texto		;0fd2   ; pon_texto(txt_10C4, marco_de_fuera_v5)
	ld de,00006h		;0fd5   ; Renglon: 6
	ld hl,00005h		;0fd8   ; Columna: 5
	call situa		;0fdb   ; situa(5, 6)
	ld hl,(0058eh)		;0fde   ; Color: marco_de_fuera_v5
	ex de,hl			;0fe1
	ld hl,010d8h		;0fe2   ; Texto: txt_10D8
	call pon_texto		;0fe5   ; pon_texto(txt_10D8, marco_de_fuera_v5)
	ld de,00007h		;0fe8   ; Renglon: 7
	ld hl,00005h		;0feb   ; Columna: 5
	call situa		;0fee   ; situa(5, 7)
	ld hl,(0058eh)		;0ff1   ; Color: marco_de_fuera_v5
	ex de,hl			;0ff4
	ld hl,010eeh		;0ff5   ; Texto: txt_10EE
	call pon_texto		;0ff8   ; pon_texto(txt_10EE, marco_de_fuera_v5)
	ld de,00008h		;0ffb   ; Renglon: 8
	ld hl,00005h		;0ffe   ; Columna: 5
	call situa		;1001   ; situa(5, 8)
	ld hl,(0058eh)		;1004   ; Color: marco_de_fuera_v5
	ex de,hl			;1007
	ld hl,01104h		;1008   ; Texto: txt_1104
	call pon_texto		;100b   ; pon_texto(txt_1104, marco_de_fuera_v5)
	ld de,00009h		;100e   ; Renglon: 9
	ld hl,00005h		;1011   ; Columna: 5
	call situa		;1014   ; situa(5, 9)
	ld hl,(0058eh)		;1017   ; Color: marco_de_fuera_v5
	ex de,hl			;101a
	ld hl,0111ah		;101b   ; Texto: txt_111A
	call pon_texto		;101e   ; pon_texto(txt_111A, marco_de_fuera_v5)
	ld de,0000ah		;1021   ; Renglon: 10
	ld hl,00005h		;1024   ; Columna: 5
	call situa		;1027   ; situa(5, 10)
	ld hl,(0058eh)		;102a   ; Color: marco_de_fuera_v5
	ex de,hl			;102d
	ld hl,01130h		;102e   ; Texto: txt_1130
	call pon_texto		;1031   ; pon_texto(txt_1130, marco_de_fuera_v5)
	ld de,0000bh		;1034   ; Renglon: 11
	ld hl,00005h		;1037   ; Columna: 5
	call situa		;103a   ; situa(5, 11)
	ld hl,(0058eh)		;103d   ; Color: marco_de_fuera_v5
	ex de,hl			;1040
	ld hl,01146h		;1041   ; Texto: txt_1146
	call pon_texto		;1044   ; pon_texto(txt_1146, marco_de_fuera_v5)
	ld de,00011h		;1047   ; Renglon: 17
	ld hl,00002h		;104a   ; Columna: 2
	call situa		;104d   ; situa(2, 17)
	ld hl,(0058eh)		;1050   ; Color: marco_de_fuera_v5
	ex de,hl			;1053
	ld hl,0115ch		;1054   ; Texto: txt_115C
	call pon_texto		;1057   ; pon_texto(txt_115C, marco_de_fuera_v5)
	ld de,00012h		;105a   ; Renglon: 18
	ld hl,00002h		;105d   ; Columna: 2
	call situa		;1060   ; situa(2, 18)
	ld hl,(0058eh)		;1063   ; Color: marco_de_fuera_v5
	ex de,hl			;1066
	ld hl,01179h		;1067   ; Texto: txt_1179
	call pon_texto		;106a   ; pon_texto(txt_1179, marco_de_fuera_v5)
	ld de,00014h		;106d   ; Renglon: 20
	ld hl,00002h		;1070   ; Columna: 2
	call situa		;1073   ; situa(2, 20)
	ld hl,(0058eh)		;1076   ; Color: marco_de_fuera_v5
	ex de,hl			;1079
	ld hl,01196h		;107a   ; Texto: txt_1196
	call pon_texto		;107d   ; pon_texto(txt_1196, marco_de_fuera_v5)
	ld de,00016h		;1080   ; Renglon: 22
	ld hl,00002h		;1083   ; Columna: 2
	call situa		;1086   ; situa(2, 22)
	ld hl,(0058eh)		;1089   ; Color: marco_de_fuera_v5
	ex de,hl			;108c
	ld hl,011b3h		;108d   ; Texto: txt_11B3
	call pon_texto		;1090   ; pon_texto(txt_11B3, marco_de_fuera_v5)
	ld de,00017h		;1093   ; Renglon: 23
	ld hl,00002h		;1096   ; Columna: 2
	call situa		;1099   ; situa(2, 23)
	ld hl,(0058eh)		;109c   ; Color: marco_de_fuera_v5
	ex de,hl			;109f
	ld hl,011d0h		;10a0   ; Texto: txt_11D0
	call pon_texto		;10a3   ; r25 = pon_texto(txt_11D0, marco_de_fuera_v5)
	ld bc,00001h		;10a6
	jp pantalla_atributos_10BA		;10a9   ; BC = 1; a 0x10BA
pantalla_atributos_10AC:
	ld l,c			;10ac
	ld h,b			;10ad
	add hl,hl			;10ae
	ld de,00160h		;10af
	add hl,de			;10b2
	ld de,0000ah		;10b3
	ld (hl),e			;10b6
	inc hl			;10b7
	ld (hl),d			;10b8   ; vida[BC] = 10
	inc bc			;10b9   ; BC = BC+1
pantalla_atributos_10BA:
	ld a,006h		;10ba
	sub c			;10bc
	ld a,000h		;10bd
	sbc a,b			;10bf
	jp nc,pantalla_atributos_10AC		;10c0   ; if (BC <= 6) a 0x10AC
	ret			;10c3

; ----------------------------------------------------------------------
; DATOS txt_10C4: "のこっている のうりょく ポイント:"
;   0x10c4..0x10d8  (20 bytes)
DATA_txt_10C4:
	defb 0e9h,09ah,08fh,0e3h,092h,0f9h,020h,0e9h,093h,0f8h,08eh,098h,020h,0ceh,0dfh,0b2h	; 10c4  ...... ..... ...
	defb 0ddh,0c4h,03ah,000h	; 10d4

; ----------------------------------------------------------------------
; DATOS txt_10D8: "Strength(つよさ)......10"
;   0x10d8..0x10ee  (22 bytes)
DATA_txt_10D8:
	defb 053h,074h,072h,065h,06eh,067h,074h,068h,028h,0e2h,0f6h,09bh,029h,02eh,02eh,02eh	; 10d8  Strength(...)...
	defb 02eh,02eh,02eh,031h,030h,000h	; 10e8

; ----------------------------------------------------------------------
; DATOS txt_10EE: "Agility(すばやさ).....10"
;   0x10ee..0x1104  (22 bytes)
DATA_txt_10EE:
	defb 041h,067h,069h,06ch,069h,074h,079h,028h,09dh,0eah,0deh,0f4h,09bh,029h,02eh,02eh	; 10ee  Agility(.....)..
	defb 02eh,02eh,02eh,031h,030h,000h	; 10fe

; ----------------------------------------------------------------------
; DATOS txt_1104: "Stamina(たいりょく).....10"
;   0x1104..0x111a  (22 bytes)
DATA_txt_1104:
	defb 053h,074h,061h,06dh,069h,06eh,061h,028h,0e0h,092h,0f8h,08eh,098h,029h,02eh,02eh	; 1104  Stamina(.....)..
	defb 02eh,02eh,02eh,031h,030h,000h	; 1114

; ----------------------------------------------------------------------
; DATOS txt_111A: "Charisma(みりょく).....10"
;   0x111a..0x1130  (22 bytes)
DATA_txt_111A:
	defb 043h,068h,061h,072h,069h,073h,06dh,061h,028h,0f0h,0f8h,08eh,098h,029h,02eh,02eh	; 111a  Charisma(....)..
	defb 02eh,02eh,02eh,031h,030h,000h	; 112a

; ----------------------------------------------------------------------
; DATOS txt_1130: "Wisdom(かしこさ).......10"
;   0x1130..0x1146  (22 bytes)
DATA_txt_1130:
	defb 057h,069h,073h,064h,06fh,06dh,028h,096h,09ch,09ah,09bh,029h,02eh,02eh,02eh,02eh	; 1130  Wisdom(....)....
	defb 02eh,02eh,02eh,031h,030h,000h	; 1140

; ----------------------------------------------------------------------
; DATOS txt_1146: "Intelligence(ちりょく).10"
;   0x1146..0x115c  (22 bytes)
DATA_txt_1146:
	defb 049h,06eh,074h,065h,06ch,06ch,069h,067h,065h,06eh,063h,065h,028h,0e1h,0f8h,08eh	; 1146  Intelligence(...
	defb 098h,029h,02eh,031h,030h,000h	; 1156

; ----------------------------------------------------------------------
; DATOS txt_115C: "じょうげのいどうキーでのうりょくを せんたくし、"
;   0x115c..0x1179  (29 bytes)
DATA_txt_115C:
	defb 09ch,0deh,08eh,093h,099h,0deh,0e9h,092h,0e4h,0deh,093h,0b7h,0b0h,0e3h,0deh,0e9h	; 115c  ................
	defb 093h,0f8h,08eh,098h,086h,020h,09eh,0fdh,0e0h,098h,09ch,0a4h,000h	; 116c  ..... .......

; ----------------------------------------------------------------------
; DATOS txt_1179: "さゆうの いどうキーでのうりょくを かげんします。"
;   0x1179..0x1196  (29 bytes)
DATA_txt_1179:
	defb 09bh,0f5h,093h,0e9h,020h,092h,0e4h,0deh,093h,0b7h,0b0h,0e3h,0deh,0e9h,093h,0f8h	; 1179  .... ...........
	defb 08eh,098h,086h,020h,096h,099h,0deh,0fdh,09ch,0efh,09dh,0a1h,000h	; 1189  ... .........

; ----------------------------------------------------------------------
; DATOS txt_1196: "せっていがおわったらスペースキーをおしてください。"
;   0x1196..0x11b3  (29 bytes)
DATA_txt_1196:
	defb 09eh,08fh,0e3h,092h,096h,0deh,095h,0fch,08fh,0e0h,0f7h,0bdh,0cdh,0dfh,0b0h,0bdh	; 1196  ................
	defb 0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,000h	; 11a6  .............

; ----------------------------------------------------------------------
; DATOS txt_11B3: "せっていをとちゅうでやめるときは ESCキーをおすと、"
;   0x11b3..0x11d0  (29 bytes)
DATA_txt_11B3:
	defb 09eh,08fh,0e3h,092h,086h,0e4h,0e1h,08dh,093h,0e3h,0deh,0f4h,0f2h,0f9h,0e4h,097h	; 11b3  ................
	defb 0eah,020h,045h,053h,043h,0b7h,0b0h,086h,095h,09dh,0e4h,0a4h,000h	; 11c3  . ESC........

; ----------------------------------------------------------------------
; DATOS txt_11D0: "さいしょの メニューに もどります"
;   0x11d0..0x11e3  (19 bytes)
DATA_txt_11D0:
	defb 09bh,092h,09ch,08eh,0e9h,020h,0d2h,0c6h,0adh,0b0h,0e6h,020h,0f3h,0e4h,0deh,0f8h	; 11d0  ..... ..... ....
	defb 0efh,09dh,000h	; 11e0

; ======================================================================
; CODIGO 0x11e3..0x1568  (901 bytes)
; ======================================================================


crea_personaje:
	ld (004e2h),hl		;11e3   ; espera_tecla_v20 = HL
crea_personaje_11E6:
	ld hl,01568h		;11e6   ; Primer parametro de titulo_del_marco: txt_1568
	call titulo_del_marco		;11e9   ; titulo_del_marco(txt_1568)
	call pantalla_atributos		;11ec   ; pantalla_atributos()
	ld hl,00001h		;11ef   ; Primer parametro de pon_flechas: 1
	ld (004e0h),hl		;11f2   ; espera_tecla_v19 = 1
	call pon_flechas		;11f5   ; pon_flechas(1)
	ld hl,0001eh		;11f8
	ld (004beh),hl		;11fb   ; espera_tecla_v2 = 30
	ld hl,00000h		;11fe
	ld (004dch),hl		;1201   ; espera_tecla_v17 = 0
	ld (004deh),hl		;1204   ; espera_tecla_v18 = 0
crea_personaje_1207:
	ld de,00004h		;1207   ; Renglon: 4
	ld hl,00018h		;120a   ; Columna: 24
	call situa		;120d   ; situa(24, 4)
	ld hl,(0058eh)		;1210   ; marco_de_fuera_v5
	push hl			;1213   ; Color: marco_de_fuera_v5
	ld c,020h		;1214   ; Relleno: 32
	ld de,00003h		;1216   ; Cifras: 3
	ld hl,(004beh)		;1219   ; Numero: espera_tecla_v2
	call pon_numero		;121c   ; pon_numero(espera_tecla_v2, 3, 32, marco_de_fuera_v5)
	pop bc			;121f   ; Fuera de la pila: Color
	ld hl,00000h		;1220   ; Color del cursor: 0
	call espera_tecla		;1223   ; r6 = espera_tecla(0)
	cp 001h		;1226
	jp z,crea_personaje_1247		;1228   ; A = r6; if (r6 == 1) a 0x1247
	cp 002h		;122b
	jp z,crea_personaje_125C		;122d   ; if (A == 2) a 0x125C
	cp 003h		;1230
	jp z,crea_personaje_1271		;1232   ; if (A == 3) a 0x1271
	cp 004h		;1235
	jp z,crea_personaje_127D		;1237   ; if (A == 4) a 0x127D
	cp 01bh		;123a
	jp z,crea_personaje_1289		;123c   ; if (A == 27) a 0x1289
	cp 020h		;123f
	jp z,crea_personaje_1292		;1241   ; if (A == 32) a 0x1292
	jp crea_personaje_12AB		;1244   ; a 0x12AB
crea_personaje_1247:
	ld hl,(004e0h)		;1247   ; Primer parametro de baja_atributo: espera_tecla_v19
	call baja_atributo		;124a   ; r7 = baja_atributo(espera_tecla_v19)
	ld a,l			;124d
	or h			;124e
	jp z,crea_personaje_12AB		;124f   ; if (r7 == 0) a 0x12AB
	ld hl,(004beh)		;1252   ; espera_tecla_v2
	inc hl			;1255
	ld (004beh),hl		;1256   ; espera_tecla_v2++
	jp crea_personaje_12AB		;1259   ; a 0x12AB
crea_personaje_125C:
	ld hl,(004e0h)		;125c   ; Primer parametro de sube_atributo: espera_tecla_v19
	call sube_atributo		;125f   ; r8 = sube_atributo(espera_tecla_v19)
	ld a,l			;1262
	or h			;1263
	jp z,crea_personaje_12AB		;1264   ; if (r8 == 0) a 0x12AB
	ld hl,(004beh)		;1267   ; espera_tecla_v2
	dec hl			;126a
	ld (004beh),hl		;126b   ; espera_tecla_v2--
	jp crea_personaje_12AB		;126e   ; a 0x12AB
crea_personaje_1271:
	ld hl,(004e0h)		;1271   ; Primer parametro de atributo_de_arriba: espera_tecla_v19
	call atributo_de_arriba		;1274   ; r9 = atributo_de_arriba(espera_tecla_v19)
	ld (004e0h),hl		;1277   ; espera_tecla_v19 = r9
	jp crea_personaje_12AB		;127a   ; a 0x12AB
crea_personaje_127D:
	ld hl,(004e0h)		;127d   ; Primer parametro de atributo_de_abajo: espera_tecla_v19
	call atributo_de_abajo		;1280   ; r10 = atributo_de_abajo(espera_tecla_v19)
	ld (004e0h),hl		;1283   ; espera_tecla_v19 = r10
	jp crea_personaje_12AB		;1286   ; a 0x12AB
crea_personaje_1289:
	ld hl,00001h		;1289
	ld (004dch),hl		;128c   ; espera_tecla_v17 = 1
	jp crea_personaje_12AB		;128f   ; a 0x12AB
crea_personaje_1292:
	ld hl,(004beh)		;1292   ; espera_tecla_v2
	ld a,l			;1295
	or h			;1296
	jp nz,crea_personaje_12A0		;1297   ; if (espera_tecla_v2 != 0) a 0x12A0
	ld hl,00001h		;129a
	jp crea_personaje_12A3		;129d   ; HL = 1; a 0x12A3
crea_personaje_12A0:
	ld hl,00000h		;12a0   ; HL = 0
crea_personaje_12A3:
	ld (004deh),hl		;12a3   ; espera_tecla_v18 = HL
	ld a,l			;12a6
	or h			;12a7
	call z,pitido		;12a8   ; if (HL == 0) pitido()
crea_personaje_12AB:
	ld hl,(004deh)		;12ab   ; espera_tecla_v18
	ld a,l			;12ae
	or h			;12af
	jp nz,crea_personaje_12BB		;12b0   ; if (espera_tecla_v18 != 0) a 0x12BB
	ld hl,(004dch)		;12b3   ; espera_tecla_v17
	ld a,l			;12b6
	or h			;12b7
	jp z,crea_personaje_1207		;12b8   ; if (espera_tecla_v17 == 0) a 0x1207
crea_personaje_12BB:
	ld hl,(004dch)		;12bb   ; espera_tecla_v17
	ld a,l			;12be
	or h			;12bf
	ret nz			;12c0   ; if (espera_tecla_v17 != 0) vuelve
	ld hl,(004e0h)		;12c1   ; Primer parametro de borra_flechas: espera_tecla_v19
	call borra_flechas		;12c4   ; borra_flechas(espera_tecla_v19)
	call elige_raza		;12c7   ; elige_raza()
	ld (0015ah),hl		;12ca   ; raza = r13
	call elige_sexo		;12cd   ; elige_sexo()
	ld (0015eh),hl		;12d0   ; sexo = r14
	call elige_oficio		;12d3   ; elige_oficio()
	ld (0015ch),hl		;12d6   ; oficio = r15
	call pide_nombre		;12d9   ; pide_nombre()
	call pregunta_guardar		;12dc   ; r17 = pregunta_guardar()
	ld (004deh),hl		;12df   ; espera_tecla_v18 = r17
	ld a,l			;12e2
	or h			;12e3
	jp z,crea_personaje_155F		;12e4   ; if (r17 == 0) a 0x155F
	call numero_del_reloj		;12e7   ; r18 = numero_del_reloj()
	ex de,hl			;12ea
	ld hl,(0016ah)		;12eb   ; sabiduria
	add hl,de			;12ee
	ex de,hl			;12ef
	ld hl,(0015ch)		;12f0   ; oficio
	add hl,de			;12f3
	ld (0017ch),hl		;12f4   ; semilla = oficio+(sabiduria+r18)
	ld hl,00096h		;12f7
	ld (00160h),hl		;12fa   ; vida = 150
	ld hl,00064h		;12fd
	ld (0016eh),hl		;1300   ; dinero = 100
	ld hl,00000h		;1303
	ld (00170h),hl		;1306   ; experiencia = 0
	ld hl,000c8h		;1309
	ld (00172h),hl		;130c   ; comida = 200
	ld hl,00001h		;130f
	ld (00174h),hl		;1312   ; arma = 1
	ld hl,00000h		;1315
	ld (00176h),hl		;1318   ; hechizo = 0
	ld hl,00001h		;131b
	ld (00178h),hl		;131e   ; armadura = 1
	ld hl,00000h		;1321
	ld (0017ah),hl		;1324   ; transporte = 0
	ld hl,00031h		;1327
	ld (0017eh),hl		;132a   ; x = 49
	ld hl,00028h		;132d
	ld (00180h),hl		;1330   ; y = 40
	ld hl,00001h		;1333
	ld (00182h),hl		;1336   ; con_ruido = 1
	ld hl,00001h		;1339
	ld (004e0h),hl		;133c   ; espera_tecla_v19 = 1
	jp crea_personaje_1357		;133f   ; a 0x1357
crea_personaje_1342:
	ld hl,(004e0h)		;1342   ; espera_tecla_v19
	add hl,hl			;1345
	ld de,00184h		;1346
	add hl,de			;1349
	ld de,00000h		;134a
	ld (hl),e			;134d
	inc hl			;134e
	ld (hl),d			;134f   ; misiones[espera_tecla_v19] = 0
	ld hl,(004e0h)		;1350   ; espera_tecla_v19
	inc hl			;1353
	ld (004e0h),hl		;1354   ; espera_tecla_v19++
crea_personaje_1357:
	ld hl,(004e0h)		;1357   ; espera_tecla_v19
	ld a,008h		;135a
	sub l			;135c
	ld a,000h		;135d
	sbc a,h			;135f
	jp nc,crea_personaje_1342		;1360   ; if (espera_tecla_v19 <= 8) a 0x1342
	ld hl,00000h		;1363
	ld (004e0h),hl		;1366   ; espera_tecla_v19 = 0
	jp crea_personaje_1381		;1369   ; a 0x1381
crea_personaje_136C:
	ld hl,(004e0h)		;136c   ; espera_tecla_v19
	add hl,hl			;136f
	ld de,00196h		;1370
	add hl,de			;1373
	ld de,00000h		;1374
	ld (hl),e			;1377
	inc hl			;1378
	ld (hl),d			;1379   ; gemas[espera_tecla_v19] = 0
	ld hl,(004e0h)		;137a   ; espera_tecla_v19
	inc hl			;137d
	ld (004e0h),hl		;137e   ; espera_tecla_v19++
crea_personaje_1381:
	ld hl,(004e0h)		;1381   ; espera_tecla_v19
	ld a,003h		;1384
	sub l			;1386
	ld a,000h		;1387
	sbc a,h			;1389
	jp nc,crea_personaje_136C		;138a   ; if (espera_tecla_v19 <= 3) a 0x136C
	ld hl,0ffffh		;138d
	ld (001cah),hl		;1390   ; hechizos = -1
	ld hl,00001h		;1393
	ld (004e0h),hl		;1396   ; espera_tecla_v19 = 1
	jp crea_personaje_13B1		;1399   ; a 0x13B1
crea_personaje_139C:
	ld hl,(004e0h)		;139c   ; espera_tecla_v19
	add hl,hl			;139f
	ld de,001cah		;13a0
	add hl,de			;13a3
	ld de,00000h		;13a4
	ld (hl),e			;13a7
	inc hl			;13a8
	ld (hl),d			;13a9   ; hechizos[espera_tecla_v19] = 0
	ld hl,(004e0h)		;13aa   ; espera_tecla_v19
	inc hl			;13ad
	ld (004e0h),hl		;13ae   ; espera_tecla_v19++
crea_personaje_13B1:
	ld hl,(004e0h)		;13b1   ; espera_tecla_v19
	ld a,00ah		;13b4
	sub l			;13b6
	ld a,000h		;13b7
	sbc a,h			;13b9
	jp nc,crea_personaje_139C		;13ba   ; if (espera_tecla_v19 <= 10) a 0x139C
	ld hl,0ffffh		;13bd
	ld (0019eh),hl		;13c0   ; armaduras = -1
	ld hl,00001h		;13c3
	ld (001a0h),hl		;13c6   ; v01A0 = 1
	ld hl,00002h		;13c9
	ld (004e0h),hl		;13cc   ; espera_tecla_v19 = 2
	jp crea_personaje_13E7		;13cf   ; a 0x13E7
crea_personaje_13D2:
	ld hl,(004e0h)		;13d2   ; espera_tecla_v19
	add hl,hl			;13d5
	ld de,0019eh		;13d6
	add hl,de			;13d9
	ld de,00000h		;13da
	ld (hl),e			;13dd
	inc hl			;13de
	ld (hl),d			;13df   ; armaduras[espera_tecla_v19] = 0
	ld hl,(004e0h)		;13e0   ; espera_tecla_v19
	inc hl			;13e3
	ld (004e0h),hl		;13e4   ; espera_tecla_v19++
crea_personaje_13E7:
	ld hl,(004e0h)		;13e7   ; espera_tecla_v19
	ld a,005h		;13ea
	sub l			;13ec
	ld a,000h		;13ed
	sbc a,h			;13ef
	jp nc,crea_personaje_13D2		;13f0   ; if (espera_tecla_v19 <= 5) a 0x13D2
	ld hl,0ffffh		;13f3
	ld (001aah),hl		;13f6   ; armas = -1
	ld hl,00002h		;13f9
	ld (001ach),hl		;13fc   ; v01AC = 2
	ld hl,00002h		;13ff
	ld (004e0h),hl		;1402   ; espera_tecla_v19 = 2
	jp crea_personaje_141D		;1405   ; a 0x141D
crea_personaje_1408:
	ld hl,(004e0h)		;1408   ; espera_tecla_v19
	add hl,hl			;140b
	ld de,001aah		;140c
	add hl,de			;140f
	ld de,00000h		;1410
	ld (hl),e			;1413
	inc hl			;1414
	ld (hl),d			;1415   ; armas[espera_tecla_v19] = 0
	ld hl,(004e0h)		;1416   ; espera_tecla_v19
	inc hl			;1419
	ld (004e0h),hl		;141a   ; espera_tecla_v19++
crea_personaje_141D:
	ld hl,(004e0h)		;141d   ; espera_tecla_v19
	ld a,00fh		;1420
	sub l			;1422
	ld a,000h		;1423
	sbc a,h			;1425
	jp nc,crea_personaje_1408		;1426   ; if (espera_tecla_v19 <= 15) a 0x1408
	ld hl,0ffffh		;1429
	ld (001e0h),hl		;142c   ; transportes = -1
	ld hl,00001h		;142f
	ld (004e0h),hl		;1432   ; espera_tecla_v19 = 1
	jp crea_personaje_144D		;1435   ; a 0x144D
crea_personaje_1438:
	ld hl,(004e0h)		;1438   ; espera_tecla_v19
	add hl,hl			;143b
	ld de,001e0h		;143c
	add hl,de			;143f
	ld de,00000h		;1440
	ld (hl),e			;1443
	inc hl			;1444
	ld (hl),d			;1445   ; transportes[espera_tecla_v19] = 0
	ld hl,(004e0h)		;1446   ; espera_tecla_v19
	inc hl			;1449
	ld (004e0h),hl		;144a   ; espera_tecla_v19++
crea_personaje_144D:
	ld hl,(004e0h)		;144d   ; espera_tecla_v19
	ld a,007h		;1450
	sub l			;1452
	ld a,000h		;1453
	sbc a,h			;1455
	jp nc,crea_personaje_1438		;1456   ; if (espera_tecla_v19 <= 7) a 0x1438
	ld hl,00000h		;1459
	ld (001f0h),hl		;145c   ; naves_derribadas = 0
	ld hl,00000h		;145f
	ld (001f4h),hl		;1462   ; cuantos_guardados = 0
	ld hl,00000h		;1465
	ld (001f6h),hl		;1468   ; pasos_guardados = 0
	ld hl,00000h		;146b
	ld (001f8h),hl		;146e   ; pasos_guardados_alto = 0
	ld hl,0ffffh		;1471
	ld (001f2h),hl		;1474   ; ultimo_monumento = -1
	ld hl,(0015ch)		;1477   ; oficio
	add hl,hl			;147a
	ld de,00034h		;147b
	add hl,de			;147e
	ld (001feh),hl		;147f   ; cosas = oficio*2+52
	ld hl,00001h		;1482
	ld (00200h),hl		;1485   ; v0200 = 1
	ld hl,(0017eh)		;1488   ; x
	ld (00202h),hl		;148b   ; v0202 = x
	ld hl,(00180h)		;148e   ; y
	ld (00204h),hl		;1491   ; v0204 = y
	ld hl,(004e2h)		;1494   ; espera_tecla_v20
	add hl,hl			;1497
	ld de,00554h		;1498   ; ficheros_de_personajes
	add hl,de			;149b
	ld e,(hl)			;149c   ; Fichero: ficheros_de_personajes[espera_tecla_v20]
	inc hl			;149d
	ld d,(hl)			;149e
	ex de,hl			;149f
	ld de,01577h		;14a0   ; Modo: txt_1577
	call fopen		;14a3   ; r19 = fopen(ficheros_de_personajes[espera_tecla_v20], txt_1577)
	ld a,l			;14a6
	or h			;14a7
	jp z,crea_personaje_151B		;14a8   ; HL = r19; if (HL == 0) a 0x151B
	push hl			;14ab
	push hl			;14ac   ; Fichero abierto: HL
	ld bc,00001h		;14ad   ; Cuantos: 1
	ld de,000b4h		;14b0   ; De cuantos bytes: 180
	ld hl,0014ah		;14b3   ; De donde: nombre
	call fwrite		;14b6   ; fwrite(nombre, 180, 1, HL)
	pop bc			;14b9   ; Fuera de la pila: Fichero abierto
	pop hl			;14ba
	push hl			;14bb
	push hl			;14bc   ; Fichero abierto: HL
	ld bc,00001h		;14bd   ; Cuantos: 1
	ld de,00280h		;14c0   ; De cuantos bytes: 640
	ld hl,001feh		;14c3   ; De donde: cosas
	call fwrite		;14c6   ; fwrite(cosas, 640, 1, HL)
	pop bc			;14c9   ; Fuera de la pila: Fichero abierto
	pop hl			;14ca   ; Fichero abierto: HL
	call fclose		;14cb   ; r22 = fclose(HL)
	ld hl,(004e2h)		;14ce   ; espera_tecla_v20
	add hl,hl			;14d1
	ld de,0054ch		;14d2   ; hay_personaje
	add hl,de			;14d5
	ld de,00001h		;14d6
	ld (hl),e			;14d9
	inc hl			;14da
	ld (hl),d			;14db   ; hay_personaje[espera_tecla_v20] = 1
	ld hl,(004c0h)		;14dc   ; espera_tecla_v3
	inc hl			;14df
	ld (004c0h),hl		;14e0   ; espera_tecla_v3++
	ld hl,00000h		;14e3
	ld (004e0h),hl		;14e6   ; espera_tecla_v19 = 0
	jp crea_personaje_150C		;14e9   ; a 0x150C
crea_personaje_14EC:
	ld hl,(004e0h)		;14ec   ; espera_tecla_v19
	ld de,0014ah		;14ef
	add hl,de			;14f2
	ld a,(hl)			;14f3
	ld hl,(004e2h)		;14f4   ; espera_tecla_v20
	add hl,hl			;14f7
	add hl,hl			;14f8
	add hl,hl			;14f9
	add hl,hl			;14fa
	ld de,0047eh		;14fb
	add hl,de			;14fe
	ex de,hl			;14ff
	ld hl,(004e0h)		;1500   ; espera_tecla_v19
	add hl,de			;1503
	ld (hl),a			;1504   ; espera_tecla_v1[espera_tecla_v19+espera_tecla_v20*16] = nombre[espera_tecla_v19]
	ld hl,(004e0h)		;1505   ; espera_tecla_v19
	inc hl			;1508
	ld (004e0h),hl		;1509   ; espera_tecla_v19++
crea_personaje_150C:
	ld hl,(004e0h)		;150c   ; espera_tecla_v19
	ld a,l			;150f
	sub 010h		;1510
	ld a,h			;1512
	sbc a,000h		;1513
	jp c,crea_personaje_14EC		;1515   ; if (espera_tecla_v19 < 16) a 0x14EC
	jp crea_personaje_155F		;1518   ; a 0x155F
crea_personaje_151B:
	ld de,00012h		;151b   ; Renglon: 18
	ld hl,00002h		;151e   ; Columna: 2
	call situa		;1521   ; situa(2, 18)
	ld hl,(0058ch)		;1524   ; Color: marco_de_fuera_v4
	ex de,hl			;1527
	ld hl,0157ah		;1528   ; Texto: txt_157A
	call pon_texto		;152b   ; pon_texto(txt_157A, marco_de_fuera_v4)
	ld de,00013h		;152e   ; Renglon: 19
	ld hl,00003h		;1531   ; Columna: 3
	call situa		;1534   ; situa(3, 19)
	ld hl,(0058eh)		;1537   ; Color: marco_de_fuera_v5
	ex de,hl			;153a
	ld hl,01596h		;153b   ; Texto: txt_1596
	call pon_texto		;153e   ; pon_texto(txt_1596, marco_de_fuera_v5)
	ld de,00014h		;1541   ; Renglon: 20
	ld hl,00007h		;1544   ; Columna: 7
	call situa		;1547   ; situa(7, 20)
	ld hl,(0058eh)		;154a   ; Color: marco_de_fuera_v5
	ex de,hl			;154d
	ld hl,015afh		;154e   ; Texto: txt_15AF
	call pon_texto		;1551   ; pon_texto(txt_15AF, marco_de_fuera_v5)
crea_personaje_1554:
	ld hl,(0058ch)		;1554   ; Color del cursor: marco_de_fuera_v4
	call espera_tecla		;1557   ; r29 = espera_tecla(marco_de_fuera_v4)
	cp 00dh		;155a
	jp nz,crea_personaje_1554		;155c   ; if (r29 != 13) a 0x1554
crea_personaje_155F:
	ld hl,(004deh)		;155f   ; espera_tecla_v18
	ld a,l			;1562
	or h			;1563
	jp z,crea_personaje_11E6		;1564   ; if (espera_tecla_v18 == 0) a 0x11E6
	ret			;1567

; ----------------------------------------------------------------------
; DATOS txt_1568: " キャラクターの さくせい "
;   0x1568..0x1577  (15 bytes)
DATA_txt_1568:
	defb 020h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0e9h,020h,09bh,098h,09eh,092h,020h,000h	; 1568   ....... .... .

; ----------------------------------------------------------------------
; DATOS txt_1577: "wb"
;   0x1577..0x157a  (3 bytes)
DATA_txt_1577:
	defb 077h,062h,000h	; 1577

; ----------------------------------------------------------------------
; DATOS txt_157A: "キャラクターディスクのかきこみに しっぱいしました"
;   0x157a..0x1596  (28 bytes)
DATA_txt_157A:
	defb 0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0c3h,0deh,0a8h,0bdh,0b8h,0e9h,096h,097h,09ah,0f0h	; 157a  ................
	defb 0e6h,020h,09ch,08fh,0eah,0dfh,092h,09ch,0efh,09ch,0e0h,000h	; 158a  . ..........

; ----------------------------------------------------------------------
; DATOS txt_1596: "ドライブに キャラクターディスクを いれて"
;   0x1596..0x15af  (25 bytes)
DATA_txt_1596:
	defb 0c4h,0deh,0d7h,0b2h,0cch,0deh,0e6h,020h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0c3h,0deh	; 1596  ....... ........
	defb 0a8h,0bdh,0b8h,086h,020h,092h,0fah,0e3h,000h	; 15a6  .... ....

; ----------------------------------------------------------------------
; DATOS txt_15AF: "リターンキーを おしてください"
;   0x15af..0x15c0  (17 bytes)
DATA_txt_15AF:
	defb 0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h	; 15af  ....... ........
	defb 000h	; 15bf

; ======================================================================
; CODIGO 0x15c0..0x162a  (106 bytes)
; ======================================================================


busca_personajes:		; Mira cuales de los cuatro ficheros estan en el disco y lee sus nombres
	ld hl,00000h		;15c0
	ld (004c0h),hl		;15c3   ; espera_tecla_v3 = 0
	ld hl,00000h		;15c6
	ld (004e4h),hl		;15c9   ; espera_tecla_v21 = 0
	jp busca_personajes_161D		;15cc   ; a 0x161D
busca_personajes_15CF:
	ld hl,(004e4h)		;15cf   ; espera_tecla_v21
	add hl,hl			;15d2
	ld de,00554h		;15d3   ; ficheros_de_personajes
	add hl,de			;15d6
	ld e,(hl)			;15d7   ; Fichero: ficheros_de_personajes[espera_tecla_v21]
	inc hl			;15d8
	ld d,(hl)			;15d9
	ex de,hl			;15da
	ld de,0162ah		;15db   ; Modo: txt_162A
	call fopen		;15de   ; r1 = fopen(ficheros_de_personajes[espera_tecla_v21], txt_162A)
	ld a,l			;15e1
	or h			;15e2
	jp z,busca_personajes_1616		;15e3   ; HL = r1; if (HL == 0) a 0x1616
	push hl			;15e6
	push hl			;15e7   ; Fichero abierto: HL
	ld bc,00010h		;15e8   ; Cuantos: 16
	ld hl,(004e4h)		;15eb   ; espera_tecla_v21
	add hl,hl			;15ee
	add hl,hl			;15ef
	add hl,hl			;15f0
	add hl,hl			;15f1
	ld de,0047eh		;15f2
	add hl,de			;15f5   ; A donde: espera_tecla_v1+espera_tecla_v21*16
	ld de,00001h		;15f6   ; De cuantos bytes: 1
	call fread		;15f9   ; fread(espera_tecla_v1+espera_tecla_v21*16, 1, 16, HL)
	pop bc			;15fc   ; Fuera de la pila: Fichero abierto
	pop hl			;15fd   ; Fichero abierto: HL
	call fclose		;15fe   ; fclose(HL)
	ld hl,(004e4h)		;1601   ; espera_tecla_v21
	add hl,hl			;1604
	ld de,0054ch		;1605   ; hay_personaje
	add hl,de			;1608
	ld de,00001h		;1609
	ld (hl),e			;160c
	inc hl			;160d
	ld (hl),d			;160e   ; hay_personaje[espera_tecla_v21] = 1
	ld hl,(004c0h)		;160f   ; espera_tecla_v3
	inc hl			;1612
	ld (004c0h),hl		;1613   ; espera_tecla_v3++
busca_personajes_1616:
	ld hl,(004e4h)		;1616   ; espera_tecla_v21
	inc hl			;1619
	ld (004e4h),hl		;161a   ; espera_tecla_v21++
busca_personajes_161D:
	ld hl,(004e4h)		;161d   ; espera_tecla_v21
	ld a,l			;1620
	sub 004h		;1621
	ld a,h			;1623
	sbc a,000h		;1624
	jp c,busca_personajes_15CF		;1626   ; if (espera_tecla_v21 < 4) a 0x15CF
	ret			;1629

; ----------------------------------------------------------------------
; DATOS txt_162A: "rb"
;   0x162a..0x162d  (3 bytes)
DATA_txt_162A:
	defb 072h,062h,000h	; 162a

; ======================================================================
; CODIGO 0x162d..0x1690  (99 bytes)
; ======================================================================


pide_disco_del_juego:
	call borra_mensajes		;162d   ; borra_mensajes()
	ld de,00017h		;1630   ; Renglon: 23
	ld hl,00001h		;1633   ; Columna: 1
	call situa		;1636   ; situa(1, 23)
	ld hl,(0058eh)		;1639   ; Color: marco_de_fuera_v5
	ex de,hl			;163c
	ld hl,01690h		;163d   ; Texto: txt_1690
	call pon_texto		;1640   ; pon_texto(txt_1690, marco_de_fuera_v5)
	ld de,00018h		;1643   ; Renglon: 24
	ld hl,00001h		;1646   ; Columna: 1
	call situa		;1649   ; situa(1, 24)
	ld hl,(0058eh)		;164c   ; Color: marco_de_fuera_v5
	ex de,hl			;164f
	ld hl,016a5h		;1650   ; Texto: txt_16A5
	call pon_texto		;1653   ; pon_texto(txt_16A5, marco_de_fuera_v5)
pide_disco_del_juego_1656:
	ld hl,(0058eh)		;1656   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;1659   ; r6 = espera_tecla(marco_de_fuera_v5)
	cp 020h		;165c
	jp nz,pide_disco_del_juego_1656		;165e   ; if (r6 != 32) a 0x1656
	ld de,00017h		;1661   ; Renglon: 23
	ld hl,00001h		;1664   ; Columna: 1
	call situa		;1667   ; situa(1, 23)
	ld hl,(0058eh)		;166a   ; Color: marco_de_fuera_v5
	ex de,hl			;166d
	ld hl,016b7h		;166e   ; Texto: txt_16B7
	call pon_texto		;1671   ; pon_texto(txt_16B7, marco_de_fuera_v5)
	ld de,00018h		;1674   ; Renglon: 24
	ld hl,00001h		;1677   ; Columna: 1
	call situa		;167a   ; situa(1, 24)
	ld hl,(0058eh)		;167d   ; Color: marco_de_fuera_v5
	ex de,hl			;1680
	ld hl,016cch		;1681   ; Texto: txt_16CC
	call pon_texto		;1684   ; r10 = pon_texto(txt_16CC, marco_de_fuera_v5)
	ld de,00017h		;1687
	ld hl,00001h		;168a
	jp situa		;168d   ; vuelve con situa(1, 23)

; ----------------------------------------------------------------------
; DATOS txt_1690: "ウルティマディスクをドライブにいれ"
;   0x1690..0x16a5  (21 bytes)
DATA_txt_1690:
	defb 0b3h,0d9h,0c3h,0a8h,0cfh,0c3h,0deh,0a8h,0bdh,0b8h,086h,0c4h,0deh,0d7h,0b2h,0cch	; 1690  ................
	defb 0deh,0e6h,092h,0fah,000h	; 16a0

; ----------------------------------------------------------------------
; DATOS txt_16A5: "スペースキーをおしてください。"
;   0x16a5..0x16b7  (18 bytes)
DATA_txt_16A5:
	defb 0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h	; 16a5  ................
	defb 0a1h,000h	; 16b5

; ----------------------------------------------------------------------
; DATOS txt_16B7: "                    "
;   0x16b7..0x16cc  (21 bytes)
DATA_txt_16B7:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 16b7                  
	defb 020h,020h,020h,020h,000h	; 16c7

; ----------------------------------------------------------------------
; DATOS txt_16CC: "                 "
;   0x16cc..0x16de  (18 bytes)
DATA_txt_16CC:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 16cc                  
	defb 020h,000h	; 16dc

; ======================================================================
; CODIGO 0x16de..0x1741  (99 bytes)
; ======================================================================


pide_disco_de_personajes:
	call borra_mensajes		;16de   ; borra_mensajes()
	ld de,00017h		;16e1   ; Renglon: 23
	ld hl,00001h		;16e4   ; Columna: 1
	call situa		;16e7   ; situa(1, 23)
	ld hl,(0058eh)		;16ea   ; Color: marco_de_fuera_v5
	ex de,hl			;16ed
	ld hl,01741h		;16ee   ; Texto: txt_1741
	call pon_texto		;16f1   ; pon_texto(txt_1741, marco_de_fuera_v5)
	ld de,00018h		;16f4   ; Renglon: 24
	ld hl,00001h		;16f7   ; Columna: 1
	call situa		;16fa   ; situa(1, 24)
	ld hl,(0058eh)		;16fd   ; Color: marco_de_fuera_v5
	ex de,hl			;1700
	ld hl,01756h		;1701   ; Texto: txt_1756
	call pon_texto		;1704   ; pon_texto(txt_1756, marco_de_fuera_v5)
pide_disco_de_personajes_1707:
	ld hl,(0058eh)		;1707   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;170a   ; r6 = espera_tecla(marco_de_fuera_v5)
	cp 020h		;170d
	jp nz,pide_disco_de_personajes_1707		;170f   ; if (r6 != 32) a 0x1707
	ld de,00017h		;1712   ; Renglon: 23
	ld hl,00001h		;1715   ; Columna: 1
	call situa		;1718   ; situa(1, 23)
	ld hl,(0058eh)		;171b   ; Color: marco_de_fuera_v5
	ex de,hl			;171e
	ld hl,01768h		;171f   ; Texto: txt_1768
	call pon_texto		;1722   ; pon_texto(txt_1768, marco_de_fuera_v5)
	ld de,00018h		;1725   ; Renglon: 24
	ld hl,00001h		;1728   ; Columna: 1
	call situa		;172b   ; situa(1, 24)
	ld hl,(0058eh)		;172e   ; Color: marco_de_fuera_v5
	ex de,hl			;1731
	ld hl,0177dh		;1732   ; Texto: txt_177D
	call pon_texto		;1735   ; r10 = pon_texto(txt_177D, marco_de_fuera_v5)
	ld de,00017h		;1738
	ld hl,00001h		;173b
	jp situa		;173e   ; vuelve con situa(1, 23)

; ----------------------------------------------------------------------
; DATOS txt_1741: "キャラクタディスクをドライブにいれ"
;   0x1741..0x1756  (21 bytes)
DATA_txt_1741:
	defb 0b7h,0ach,0d7h,0b8h,0c0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,0c4h,0deh,0d7h,0b2h,0cch	; 1741  ................
	defb 0deh,0e6h,092h,0fah,000h	; 1751

; ----------------------------------------------------------------------
; DATOS txt_1756: "スペースキーをおしてください。"
;   0x1756..0x1768  (18 bytes)
DATA_txt_1756:
	defb 0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h	; 1756  ................
	defb 0a1h,000h	; 1766

; ----------------------------------------------------------------------
; DATOS txt_1768: "                    "
;   0x1768..0x177d  (21 bytes)
DATA_txt_1768:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1768                  
	defb 020h,020h,020h,020h,000h	; 1778

; ----------------------------------------------------------------------
; DATOS txt_177D: "                 "
;   0x177d..0x178f  (18 bytes)
DATA_txt_177D:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 177d                  
	defb 020h,000h	; 178d

; ======================================================================
; CODIGO 0x178f..0x1825  (150 bytes)
; ======================================================================


pasa_la_partida:		; Copia la ficha y el estado del mundo a la VRAM, desde la 0x1C334: asi la recibe el programa siguiente
	ld hl,00334h		;178f   ; Cuantos bytes: 820
	call alloc		;1792   ; r1 = alloc(820)
	ex de,hl			;1795
	push de			;1796
	ld hl,0014ah		;1797   ; De donde: nombre
	ld bc,000b4h		;179a   ; Cuantos bytes: 180
	call copia_memoria		;179d   ; copia_memoria(nombre, r1, 180)
	pop de			;17a0
	push de			;17a1
	ld hl,000b4h		;17a2
	add hl,de			;17a5   ; A donde: r1+180
	ex de,hl			;17a6
	ld hl,001feh		;17a7   ; De donde: cosas
	ld bc,00280h		;17aa   ; Cuantos bytes: 640
	call copia_memoria		;17ad   ; copia_memoria(cosas, r1+180, 640)
	pop de			;17b0   ; De donde: r1
	push de			;17b1
	ex de,hl			;17b2
	ld de,00334h		;17b3   ; Cuantos bytes: 820
	call copia_a_vram		;17b6   ; r4 = copia_a_vram(r1, 820, BC?)
	pop hl			;17b9
	jp free		;17ba   ; vuelve con free(r1, DE?)
lee_personaje:
	ld (004e6h),a		;17bd   ; espera_tecla_v22 = A
lee_personaje_17C0:
	ld a,(004e6h)		;17c0   ; espera_tecla_v22
	add a,0cfh		;17c3
	ld l,a			;17c5
	ld h,000h		;17c6
	add hl,hl			;17c8
	ld de,00554h		;17c9   ; ficheros_de_personajes
	add hl,de			;17cc
	ld a,(hl)			;17cd
	inc hl			;17ce
	ld h,(hl)			;17cf
	ld l,a			;17d0   ; Fichero: ficheros_de_personajes[espera_tecla_v22-49]
	ld de,01825h		;17d1   ; Modo: txt_1825
	call fopen		;17d4   ; r1 = fopen(ficheros_de_personajes[espera_tecla_v22-49], txt_1825)
	ld e,l			;17d7
	ld d,h			;17d8
	ld a,e			;17d9
	or d			;17da
	jp z,lee_personaje_1805		;17db   ; HL = r1; DE = r1; if (DE == 0) a 0x1805
	push hl			;17de
	push hl			;17df   ; Fichero abierto: HL
	ld bc,00001h		;17e0   ; Cuantos: 1
	ld de,000b4h		;17e3   ; De cuantos bytes: 180
	ld hl,0014ah		;17e6   ; A donde: nombre
	call fread		;17e9   ; fread(nombre, 180, 1, HL)
	pop bc			;17ec   ; Fuera de la pila: Fichero abierto
	ex de,hl			;17ed
	pop hl			;17ee
	push hl			;17ef
	push hl			;17f0   ; Fichero abierto: HL
	ld bc,00001h		;17f1   ; Cuantos: 1
	ld de,00280h		;17f4   ; De cuantos bytes: 640
	ld hl,001feh		;17f7   ; A donde: cosas
	call fread		;17fa   ; r3 = fread(cosas, 640, 1, HL)
	pop bc			;17fd   ; Fuera de la pila: Fichero abierto
	ex de,hl			;17fe
	pop hl			;17ff   ; Fichero abierto: HL
	push de			;1800
	call fclose		;1801   ; fclose(HL)
	pop de			;1804   ; DE = r3
lee_personaje_1805:
	push de			;1805
	ld a,e			;1806
	or d			;1807
	call z,pide_disco_de_personajes		;1808   ; if (DE == 0) pide_disco_de_personajes()
	pop de			;180b
	ld a,e			;180c
	or d			;180d
	jp z,lee_personaje_17C0		;180e   ; if (DE == 0) a 0x17C0
lee_personaje_1811:
	call pide_disco_del_juego		;1811   ; pide_disco_del_juego()
	ld de,01833h		;1814   ; Modo: txt_1833
	ld hl,01828h		;1817   ; Fichero: txt_1828
	call fopen		;181a   ; r7 = fopen(txt_1828, txt_1833)
	ld a,l			;181d
	or h			;181e
	jp z,lee_personaje_1811		;181f   ; HL = r7; if (HL == 0) a 0x1811
	jp fclose		;1822   ; vuelve con fclose(HL)

; ----------------------------------------------------------------------
; DATOS txt_1825: "rb"
;   0x1825..0x1828  (3 bytes)
DATA_txt_1825:
	defb 072h,062h,000h	; 1825

; ----------------------------------------------------------------------
; DATOS txt_1828: "origin.bin"
;   0x1828..0x1833  (11 bytes)
DATA_txt_1828:
	defb 06fh,072h,069h,067h,069h,06eh,02eh,062h,069h,06eh,000h	; 1828  origin.bin.

; ----------------------------------------------------------------------
; DATOS txt_1833: "rb"
;   0x1833..0x1836  (3 bytes)
DATA_txt_1833:
	defb 072h,062h,000h	; 1833

; ======================================================================
; CODIGO 0x1836..0x18a6  (112 bytes)
; ======================================================================


hueco_libre:		; El primer sitio sin personaje, o -1
	ld bc,00000h		;1836
	jp hueco_libre_184D		;1839   ; BC = 0; a 0x184D
hueco_libre_183C:
	ld l,c			;183c
	ld h,b			;183d
	add hl,hl			;183e
	ld de,0054ch		;183f   ; hay_personaje
	add hl,de			;1842
	ld a,(hl)			;1843
	inc hl			;1844
	or (hl)			;1845
	jp nz,hueco_libre_184C		;1846   ; if (hay_personaje[BC] != 0) a 0x184C
	ld l,c			;1849
	ld h,b			;184a
	ret			;184b   ; vuelve con BC
hueco_libre_184C:
	inc bc			;184c   ; BC = BC+1
hueco_libre_184D:
	ld a,c			;184d
	sub 004h		;184e
	ld a,b			;1850
	sbc a,000h		;1851
	jp c,hueco_libre_183C		;1853   ; if (BC < 4) a 0x183C
	ld hl,0ffffh		;1856
	ret			;1859   ; vuelve con -1
lista_personajes:
	ld de,00000h		;185a
	jp lista_personajes_189C		;185d   ; DE = 0; a 0x189C
lista_personajes_1860:
	push de			;1860
	ld hl,00006h		;1861
	add hl,de			;1864   ; Renglon: (char)(DE+6)
	ex de,hl			;1865
	ld hl,00008h		;1866   ; Columna: 8
	call situa		;1869   ; situa(8, (char)(DE+6))
	pop de			;186c
	push de			;186d
	ld hl,(0058eh)		;186e   ; marco_de_fuera_v5
	push hl			;1871   ; Color: marco_de_fuera_v5
	ex de,hl			;1872
	inc hl			;1873   ; Numero: DE+1
	ld de,00001h		;1874   ; Cifras: 1
	ld c,020h		;1877   ; Relleno: 32
	call pon_numero		;1879   ; pon_numero(DE+1, 1, 32, marco_de_fuera_v5)
	pop bc			;187c   ; Fuera de la pila: Color
	ld hl,(0058eh)		;187d   ; Color: marco_de_fuera_v5
	ex de,hl			;1880
	ld hl,018a6h		;1881   ; Texto: txt_18A6
	call pon_texto		;1884   ; pon_texto(txt_18A6, marco_de_fuera_v5)
	pop de			;1887
	push de			;1888
	ld hl,(0058eh)		;1889   ; marco_de_fuera_v5
	push hl			;188c
	ex de,hl			;188d
	add hl,hl			;188e
	add hl,hl			;188f
	add hl,hl			;1890
	add hl,hl			;1891
	ld de,0047eh		;1892
	add hl,de			;1895   ; Texto: espera_tecla_v1+DE*16
	pop de			;1896   ; Color: marco_de_fuera_v5
	call pon_texto		;1897   ; pon_texto(espera_tecla_v1+DE*16, marco_de_fuera_v5)
	pop de			;189a
	inc de			;189b   ; DE = DE+1
lista_personajes_189C:
	ld a,e			;189c
	sub 004h		;189d
	ld a,d			;189f
	sbc a,000h		;18a0
	jp c,lista_personajes_1860		;18a2   ; if (DE < 4) a 0x1860
	ret			;18a5

; ----------------------------------------------------------------------
; DATOS txt_18A6: ") "
;   0x18a6..0x18a9  (3 bytes)
DATA_txt_18A6:
	defb 029h,020h,000h	; 18a6

; ======================================================================
; CODIGO 0x18a9..0x1959  (176 bytes)
; ======================================================================


elige_cual_borrar:
	ld hl,00000h		;18a9
	push hl			;18ac   ; Color: 0
	ld hl,000bfh		;18ad
	push hl			;18b0   ; A y: 191
	ld bc,001dfh		;18b1   ; A x: 479
	ld de,00008h		;18b4   ; De y: 8
	ld hl,00020h		;18b7   ; De x: 32
	call rellena		;18ba   ; rellena(32, 8, 479, 191, 0)
	pop bc			;18bd   ; Fuera de la pila: A y
	pop bc			;18be   ; Fuera de la pila: Color
	ld hl,01959h		;18bf   ; Primer parametro de titulo_del_marco: txt_1959
	call titulo_del_marco		;18c2   ; titulo_del_marco(txt_1959)
	call lista_personajes		;18c5   ; lista_personajes()
	ld de,0000eh		;18c8   ; Renglon: 14
	ld hl,00002h		;18cb   ; Columna: 2
	call situa		;18ce   ; situa(2, 14)
	ld hl,(0058eh)		;18d1   ; Color: marco_de_fuera_v5
	ex de,hl			;18d4
	ld hl,01968h		;18d5   ; Texto: txt_1968
	call pon_texto		;18d8   ; pon_texto(txt_1968, marco_de_fuera_v5)
	ld de,00010h		;18db   ; Renglon: 16
	ld hl,00002h		;18de   ; Columna: 2
	call situa		;18e1   ; situa(2, 16)
	ld hl,(0058eh)		;18e4   ; Color: marco_de_fuera_v5
	ex de,hl			;18e7
	ld hl,01984h		;18e8   ; Texto: txt_1984
	call pon_texto		;18eb   ; pon_texto(txt_1984, marco_de_fuera_v5)
	ld de,00011h		;18ee   ; Renglon: 17
	ld hl,00003h		;18f1   ; Columna: 3
	call situa		;18f4   ; situa(3, 17)
	ld hl,(0058eh)		;18f7   ; Color: marco_de_fuera_v5
	ex de,hl			;18fa
	ld hl,0199fh		;18fb   ; Texto: txt_199F
	call pon_texto		;18fe   ; pon_texto(txt_199F, marco_de_fuera_v5)
	ld de,00012h		;1901   ; Renglon: 18
	ld hl,00002h		;1904   ; Columna: 2
	call situa		;1907   ; situa(2, 18)
	ld hl,(0058eh)		;190a   ; Color: marco_de_fuera_v5
	ex de,hl			;190d
	ld hl,019b8h		;190e   ; Texto: txt_19B8
	call pon_texto		;1911   ; pon_texto(txt_19B8, marco_de_fuera_v5)
	ld de,00014h		;1914   ; Renglon: 20
	ld hl,00004h		;1917   ; Columna: 4
	call situa		;191a   ; situa(4, 20)
	ld hl,(0058eh)		;191d   ; Color: marco_de_fuera_v5
	ex de,hl			;1920
	ld hl,019d2h		;1921   ; Texto: txt_19D2
	call pon_texto		;1924   ; pon_texto(txt_19D2, marco_de_fuera_v5)
	ld de,00015h		;1927   ; Renglon: 21
	ld hl,00004h		;192a   ; Columna: 4
	call situa		;192d   ; situa(4, 21)
	ld hl,(0058eh)		;1930   ; Color: marco_de_fuera_v5
	ex de,hl			;1933
	ld hl,019e9h		;1934   ; Texto: txt_19E9
	call pon_texto		;1937   ; pon_texto(txt_19E9, marco_de_fuera_v5)
elige_cual_borrar_193A:
	ld hl,(0058eh)		;193a   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;193d   ; r16 = espera_tecla(marco_de_fuera_v5)
	cp 031h		;1940
	jp c,elige_cual_borrar_1950		;1942   ; A = r16; if (r16 < 49'1') a 0x1950
	cp 035h		;1945
	jp nc,elige_cual_borrar_1950		;1947   ; if (A >= 53'5') a 0x1950
	add a,0cfh		;194a
	ld l,a			;194c
	ld h,000h		;194d
	ret			;194f   ; vuelve con A-49
elige_cual_borrar_1950:
	cp 01bh		;1950
	jp nz,elige_cual_borrar_193A		;1952   ; if (A != 27) a 0x193A
	ld hl,0ffffh		;1955
	ret			;1958   ; vuelve con -1

; ----------------------------------------------------------------------
; DATOS txt_1959: " キャラクターの おきかえ "
;   0x1959..0x1968  (15 bytes)
DATA_txt_1959:
	defb 020h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0e9h,020h,095h,097h,096h,094h,020h,000h	; 1959   ....... .... .

; ----------------------------------------------------------------------
; DATOS txt_1968: "これいじょう とうろくすることが できません!!"
;   0x1968..0x1984  (28 bytes)
DATA_txt_1968:
	defb 09ah,0fah,092h,09ch,0deh,08eh,093h,020h,0e4h,093h,0fbh,098h,09dh,0f9h,09ah,0e4h	; 1968  ....... ........
	defb 096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,021h,000h	; 1978  .. ......!!.

; ----------------------------------------------------------------------
; DATOS txt_1984: "もし あたらしい キャラクターに おきかえたいときは"
;   0x1984..0x199f  (27 bytes)
DATA_txt_1984:
	defb 0f3h,09ch,020h,091h,0e0h,0f7h,09ch,092h,020h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0e6h	; 1984  .. ..... .......
	defb 020h,095h,097h,096h,094h,0e0h,092h,0e4h,097h,0eah,000h	; 1994   ..........

; ----------------------------------------------------------------------
; DATOS txt_199F: "そのばんごうを にゅうりょく してください"
;   0x199f..0x19b8  (25 bytes)
DATA_txt_199F:
	defb 09fh,0e9h,0eah,0deh,0fdh,09ah,0deh,093h,086h,020h,0e6h,08dh,093h,0f8h,08eh,098h	; 199f  ......... ......
	defb 020h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,000h	; 19af   ........

; ----------------------------------------------------------------------
; DATOS txt_19B8: "ただし,ふるい キャタクターは きえてしまいます"
;   0x19b8..0x19d2  (26 bytes)
DATA_txt_19B8:
	defb 0e0h,0e0h,0deh,09ch,02ch,0ech,0f9h,092h,020h,0b7h,0ach,0c0h,0b8h,0c0h,0b0h,0eah	; 19b8  ....,... .......
	defb 020h,097h,094h,0e3h,09ch,0efh,092h,0efh,09dh,000h	; 19c8   .........

; ----------------------------------------------------------------------
; DATOS txt_19D2: "ESCキーを おせば おきかえを せずに"
;   0x19d2..0x19e9  (23 bytes)
DATA_txt_19D2:
	defb 045h,053h,043h,0b7h,0b0h,086h,020h,095h,09eh,0eah,0deh,020h,095h,097h,096h,094h	; 19d2  ESC... .... ....
	defb 086h,020h,09eh,09dh,0deh,0e6h,000h	; 19e2

; ----------------------------------------------------------------------
; DATOS txt_19E9: "メインメニューに もどります"
;   0x19e9..0x19f9  (16 bytes)
DATA_txt_19E9:
	defb 0d2h,0b2h,0ddh,0d2h,0c6h,0adh,0b0h,0e6h,020h,0f3h,0e4h,0deh,0f8h,0efh,09dh,000h	; 19e9  ........ .......

; ======================================================================
; CODIGO 0x19f9..0x1a39  (64 bytes)
; ======================================================================


empieza_partida:
	push af			;19f9
	ld hl,(00548h)		;19fa   ; marco_de_fuera_v1
	ld (hl),a			;19fd   ; *marco_de_fuera_v1 = A
	ld hl,00003h		;19fe
	call borra_pantalla		;1a01   ; borra_pantalla()
	call marco_del_juego		;1a04   ; marco_del_juego()
	pop af			;1a07   ; Primer parametro de lee_personaje: A
	call lee_personaje		;1a08   ; lee_personaje(A)
	call pasa_la_partida		;1a0b   ; pasa_la_partida()
	ld de,0000ah		;1a0e   ; Renglon: 10
	ld hl,00009h		;1a11   ; Columna: 9
	call situa		;1a14   ; situa(9, 10)
	ld hl,(0058eh)		;1a17   ; Color: marco_de_fuera_v5
	ex de,hl			;1a1a
	ld hl,01a39h		;1a1b   ; Texto: txt_1A39
	call pon_texto		;1a1e   ; pon_texto(txt_1A39, marco_de_fuera_v5)
empieza_partida_1A21:
	ld hl,00000h		;1a21
	push hl			;1a24   ; Tercer parametro de execl: 0
	ld hl,(00548h)		;1a25   ; marco_de_fuera_v1
	push hl			;1a28   ; Segundo parametro de execl: marco_de_fuera_v1
	ld hl,01a48h		;1a29   ; "out.com"
	push hl			;1a2c   ; Primer parametro de execl: txt_1A48
	call execl		;1a2d   ; execl(txt_1A48, marco_de_fuera_v1, 0)
	pop bc			;1a30   ; Fuera de la pila: un parametro
	pop bc			;1a31   ; Fuera de la pila: un parametro
	pop bc			;1a32   ; Fuera de la pila: un parametro
	call pide_disco_del_juego		;1a33   ; r8 = pide_disco_del_juego()
	jp empieza_partida_1A21		;1a36   ; a 0x1A21

; ----------------------------------------------------------------------
; DATOS txt_1A39: "しばらく おまちください"
;   0x1a39..0x1a48  (15 bytes)
DATA_txt_1A39:
	defb 09ch,0eah,0deh,0f7h,098h,020h,095h,0efh,0e1h,098h,0e0h,0deh,09bh,092h,000h	; 1a39  ..... .........

; ----------------------------------------------------------------------
; DATOS txt_1A48: "out.com"
;   0x1a48..0x1a50  (8 bytes)
DATA_txt_1A48:
	defb 06fh,075h,074h,02eh,063h,06fh,06dh,000h	; 1a48  out.com.

; ======================================================================
; CODIGO 0x1a50..0x1b20  (208 bytes)
; ======================================================================


elige_personaje:
	ld hl,00000h		;1a50
	push hl			;1a53   ; Color: 0
	ld hl,000bfh		;1a54
	push hl			;1a57   ; A y: 191
	ld bc,001dfh		;1a58   ; A x: 479
	ld de,00008h		;1a5b   ; De y: 8
	ld hl,00020h		;1a5e   ; De x: 32
	call rellena		;1a61   ; rellena(32, 8, 479, 191, 0)
	pop bc			;1a64   ; Fuera de la pila: A y
	pop bc			;1a65   ; Fuera de la pila: Color
	ld hl,01b20h		;1a66   ; Primer parametro de titulo_del_marco: txt_1B20
	call titulo_del_marco		;1a69   ; titulo_del_marco(txt_1B20)
	ld hl,(004c0h)		;1a6c   ; espera_tecla_v3
	ld a,l			;1a6f
	or h			;1a70
	jp nz,elige_personaje_1AC6		;1a71   ; if (espera_tecla_v3 != 0) a 0x1AC6
	ld de,00008h		;1a74   ; Renglon: 8
	ld hl,00003h		;1a77   ; Columna: 3
	call situa		;1a7a   ; situa(3, 8)
	ld hl,(0058eh)		;1a7d   ; Color: marco_de_fuera_v5
	ex de,hl			;1a80
	ld hl,01b2fh		;1a81   ; Texto: txt_1B2F
	call pon_texto		;1a84   ; pon_texto(txt_1B2F, marco_de_fuera_v5)
	ld de,0000ch		;1a87   ; Renglon: 12
	ld hl,00002h		;1a8a   ; Columna: 2
	call situa		;1a8d   ; situa(2, 12)
	ld hl,(0058eh)		;1a90   ; Color: marco_de_fuera_v5
	ex de,hl			;1a93
	ld hl,01b4ah		;1a94   ; Texto: txt_1B4A
	call pon_texto		;1a97   ; pon_texto(txt_1B4A, marco_de_fuera_v5)
	ld de,0000eh		;1a9a   ; Renglon: 14
	ld hl,00002h		;1a9d   ; Columna: 2
	call situa		;1aa0   ; situa(2, 14)
	ld hl,(0058eh)		;1aa3   ; Color: marco_de_fuera_v5
	ex de,hl			;1aa6
	ld hl,01b67h		;1aa7   ; Texto: txt_1B67
	call pon_texto		;1aaa   ; pon_texto(txt_1B67, marco_de_fuera_v5)
elige_personaje_1AAD:
	ld hl,(0058eh)		;1aad   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;1ab0   ; r9 = espera_tecla(marco_de_fuera_v5)
	cp 00dh		;1ab3
	jp z,elige_personaje_1ABD		;1ab5   ; A = r9; if (r9 == 13) a 0x1ABD
	cp 01bh		;1ab8
	jp nz,elige_personaje_1AAD		;1aba   ; if (A != 27) a 0x1AAD
elige_personaje_1ABD:
	cp 00dh		;1abd
	ret nz			;1abf   ; if (A != 13) vuelve
	ld hl,00000h		;1ac0
	jp crea_personaje		;1ac3   ; vuelve con crea_personaje(0)
elige_personaje_1AC6:
	call lista_personajes		;1ac6   ; lista_personajes()
	ld de,0000eh		;1ac9   ; Renglon: 14
	ld hl,00002h		;1acc   ; Columna: 2
	call situa		;1acf   ; situa(2, 14)
	ld hl,(0058eh)		;1ad2   ; Color: marco_de_fuera_v5
	ex de,hl			;1ad5
	ld hl,01b82h		;1ad6   ; Texto: txt_1B82
	call pon_texto		;1ad9   ; pon_texto(txt_1B82, marco_de_fuera_v5)
	ld de,00010h		;1adc   ; Renglon: 16
	ld hl,00004h		;1adf   ; Columna: 4
	call situa		;1ae2   ; situa(4, 16)
	ld hl,(0058eh)		;1ae5   ; Color: marco_de_fuera_v5
	ex de,hl			;1ae8
	ld hl,01b9fh		;1ae9   ; Texto: txt_1B9F
	call pon_texto		;1aec   ; pon_texto(txt_1B9F, marco_de_fuera_v5)
elige_personaje_1AEF:
	ld hl,(0058eh)		;1aef   ; Color del cursor: marco_de_fuera_v5
	call espera_tecla		;1af2   ; r15 = espera_tecla(marco_de_fuera_v5)
	ld c,a			;1af5
	push bc			;1af6
	ld a,c			;1af7
	cp 031h		;1af8
	jp c,elige_personaje_1B18		;1afa   ; s0 = (hi(BC?):r15); C = r15; if (r15 < 49'1') a 0x1B18
	ld a,c			;1afd
	cp 035h		;1afe
	jp nc,elige_personaje_1B18		;1b00   ; if ((char)BC >= 53'5') a 0x1B18
	ld a,c			;1b03
	add a,0cfh		;1b04
	ld l,a			;1b06
	ld h,000h		;1b07
	add hl,hl			;1b09
	ld de,0054ch		;1b0a   ; hay_personaje
	add hl,de			;1b0d
	ld a,(hl)			;1b0e
	inc hl			;1b0f
	or (hl)			;1b10
	jp z,elige_personaje_1B18		;1b11   ; if (hay_personaje[(char)BC-49] == 0) a 0x1B18
	ld a,c			;1b14   ; Primer parametro de empieza_partida: (char)BC
	call empieza_partida		;1b15   ; empieza_partida((char)BC, s0)
elige_personaje_1B18:
	pop bc			;1b18   ; Fuera de la pila: un parametro
	ld a,c			;1b19
	cp 01bh		;1b1a
	jp nz,elige_personaje_1AEF		;1b1c   ; if ((char)s0 != 27) a 0x1AEF
	ret			;1b1f

; ----------------------------------------------------------------------
; DATOS txt_1B20: " キャラクターの せんたく "
;   0x1b20..0x1b2f  (15 bytes)
DATA_txt_1B20:
	defb 020h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0e9h,020h,09eh,0fdh,0e0h,098h,020h,000h	; 1b20   ....... .... .

; ----------------------------------------------------------------------
; DATOS txt_1B2F: "さいしょに キャラクターを さくせい してください"
;   0x1b2f..0x1b4a  (27 bytes)
DATA_txt_1B2F:
	defb 09bh,092h,09ch,08eh,0e6h,020h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,086h,020h,09bh,098h	; 1b2f  ..... ....... ..
	defb 09eh,092h,020h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,000h	; 1b3f  .. ........

; ----------------------------------------------------------------------
; DATOS txt_1B4A: "リタ-ンキーをおせばキャラクターさくせいをはじめます"
;   0x1b4a..0x1b67  (29 bytes)
DATA_txt_1B4A:
	defb 0d8h,0c0h,02dh,0ddh,0b7h,0b0h,086h,095h,09eh,0eah,0deh,0b7h,0ach,0d7h,0b8h,0c0h	; 1b4a  ..-.............
	defb 0b0h,09bh,098h,09eh,092h,086h,0eah,09ch,0deh,0f2h,0efh,09dh,000h	; 1b5a  .............

; ----------------------------------------------------------------------
; DATOS txt_1B67: "メインメニューへは ESCキーをおすと もどります"
;   0x1b67..0x1b82  (27 bytes)
DATA_txt_1B67:
	defb 0d2h,0b2h,0ddh,0d2h,0c6h,0adh,0b0h,0edh,0eah,020h,045h,053h,043h,0b7h,0b0h,086h	; 1b67  ......... ESC...
	defb 095h,09dh,0e4h,020h,0f3h,0e4h,0deh,0f8h,0efh,09dh,000h	; 1b77  ... .......

; ----------------------------------------------------------------------
; DATOS txt_1B82: "きぼうするキャラクターのばんごうをいれてください"
;   0x1b82..0x1b9f  (29 bytes)
DATA_txt_1B82:
	defb 097h,0eeh,0deh,093h,09dh,0f9h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0e9h,0eah,0deh,0fdh	; 1b82  ................
	defb 09ah,0deh,093h,086h,092h,0fah,0e3h,098h,0e0h,0deh,09bh,092h,000h	; 1b92  .............

; ----------------------------------------------------------------------
; DATOS txt_1B9F: "ESCキーでメインメニューに もどります "
;   0x1b9f..0x1bb7  (24 bytes)
DATA_txt_1B9F:
	defb 045h,053h,043h,0b7h,0b0h,0e3h,0deh,0d2h,0b2h,0ddh,0d2h,0c6h,0adh,0b0h,0e6h,020h	; 1b9f  ESC............ 
	defb 0f3h,0e4h,0deh,0f8h,0efh,09dh,020h,000h	; 1baf  ...... .

; ======================================================================
; CODIGO 0x1bb7..0x1d7f  (456 bytes)
; ======================================================================


principal:
	call quita_teclas_de_funcion		;1bb7   ; quita_teclas_de_funcion()
	ld hl,00003h		;1bba
	call borra_pantalla		;1bbd   ; borra_pantalla()
	call marco		;1bc0   ; marco()
	call vacia_teclado		;1bc3   ; vacia_teclado()
	ld de,00005h		;1bc6   ; Renglon: 5
	ld hl,00002h		;1bc9   ; Columna: 2
	call situa		;1bcc   ; situa(2, 5)
	ld hl,(0058eh)		;1bcf   ; Color: marco_de_fuera_v5
	ex de,hl			;1bd2
	ld hl,01d7fh		;1bd3   ; Texto: txt_1D7F
	call pon_texto		;1bd6   ; pon_texto(txt_1D7F, marco_de_fuera_v5)
	ld de,00008h		;1bd9   ; Renglon: 8
	ld hl,00008h		;1bdc   ; Columna: 8
	call situa		;1bdf   ; situa(8, 8)
	ld hl,(0058eh)		;1be2   ; Color: marco_de_fuera_v5
	ex de,hl			;1be5
	ld hl,01d9ch		;1be6   ; Texto: txt_1D9C
	call pon_texto		;1be9   ; pon_texto(txt_1D9C, marco_de_fuera_v5)
	ld de,00009h		;1bec   ; Renglon: 9
	ld hl,00009h		;1bef   ; Columna: 9
	call situa		;1bf2   ; situa(9, 9)
	ld hl,(0058eh)		;1bf5   ; Color: marco_de_fuera_v5
	ex de,hl			;1bf8
	ld hl,01dadh		;1bf9   ; Texto: txt_1DAD
	call pon_texto		;1bfc   ; pon_texto(txt_1DAD, marco_de_fuera_v5)
	ld de,0000ah		;1bff   ; Renglon: 10
	ld hl,00008h		;1c02   ; Columna: 8
	call situa		;1c05   ; situa(8, 10)
	ld hl,(0058eh)		;1c08   ; Color: marco_de_fuera_v5
	ex de,hl			;1c0b
	ld hl,01dbch		;1c0c   ; Texto: txt_1DBC
	call pon_texto		;1c0f   ; pon_texto(txt_1DBC, marco_de_fuera_v5)
	ld de,0000bh		;1c12   ; Renglon: 11
	ld hl,00009h		;1c15   ; Columna: 9
	call situa		;1c18   ; situa(9, 11)
	ld hl,(0058eh)		;1c1b   ; Color: marco_de_fuera_v5
	ex de,hl			;1c1e
	ld hl,01dceh		;1c1f   ; Texto: txt_1DCE
	call pon_texto		;1c22   ; pon_texto(txt_1DCE, marco_de_fuera_v5)
	ld de,0000ch		;1c25   ; Renglon: 12
	ld hl,00008h		;1c28   ; Columna: 8
	call situa		;1c2b   ; situa(8, 12)
	ld hl,(0058eh)		;1c2e   ; Color: marco_de_fuera_v5
	ex de,hl			;1c31
	ld hl,01ddeh		;1c32   ; Texto: txt_1DDE
	call pon_texto		;1c35   ; pon_texto(txt_1DDE, marco_de_fuera_v5)
	ld de,0000fh		;1c38   ; Renglon: 15
	ld hl,00002h		;1c3b   ; Columna: 2
	call situa		;1c3e   ; situa(2, 15)
	ld hl,(0058eh)		;1c41   ; Color: marco_de_fuera_v5
	ex de,hl			;1c44
	ld hl,01df0h		;1c45   ; Texto: txt_1DF0
	call pon_texto		;1c48   ; pon_texto(txt_1DF0, marco_de_fuera_v5)
	ld de,00010h		;1c4b   ; Renglon: 16
	ld hl,0000bh		;1c4e   ; Columna: 11
	call situa		;1c51   ; situa(11, 16)
	ld hl,(0058eh)		;1c54   ; Color: marco_de_fuera_v5
	ex de,hl			;1c57
	ld hl,01e03h		;1c58   ; Texto: txt_1E03
	call pon_texto		;1c5b   ; pon_texto(txt_1E03, marco_de_fuera_v5)
principal_1C5E:
	ld hl,(00588h)		;1c5e   ; Color del cursor: marco_de_fuera_v2
	call lee_tecla		;1c61   ; r21 = lee_tecla(marco_de_fuera_v2)
	or a			;1c64
	jp nz,principal_1C5E		;1c65   ; if (r21) a 0x1C5E
	jp principal_1C71		;1c68   ; a 0x1C71
principal_1C6B:
	ld hl,00003h		;1c6b   ; Cuanto: 3
	call espera		;1c6e   ; espera(3)
principal_1C71:
	ld hl,(00588h)		;1c71   ; Color del cursor: marco_de_fuera_v2
	call lee_tecla		;1c74   ; r23 = lee_tecla(marco_de_fuera_v2)
	cp 020h		;1c77
	jp nz,principal_1C6B		;1c79   ; if (r23 != 32) a 0x1C6B
	ld hl,00000h		;1c7c
	push hl			;1c7f   ; Color: 0
	ld hl,00097h		;1c80
	push hl			;1c83   ; A y: 151
	ld bc,001dfh		;1c84   ; A x: 479
	ld de,00038h		;1c87   ; De y: 56
	ld hl,00020h		;1c8a   ; De x: 32
	call rellena		;1c8d   ; rellena(32, 56, 479, 151, 0)
	pop bc			;1c90   ; Fuera de la pila: A y
	pop bc			;1c91   ; Fuera de la pila: Color
	ld de,0000ah		;1c92   ; Renglon: 10
	ld hl,00002h		;1c95   ; Columna: 2
	call situa		;1c98   ; situa(2, 10)
	ld hl,(0058eh)		;1c9b   ; Color: marco_de_fuera_v5
	ex de,hl			;1c9e
	ld hl,01e15h		;1c9f   ; Texto: txt_1E15
	call pon_texto		;1ca2   ; pon_texto(txt_1E15, marco_de_fuera_v5)
	ld de,0000bh		;1ca5   ; Renglon: 11
	ld hl,00002h		;1ca8   ; Columna: 2
	call situa		;1cab   ; situa(2, 11)
	ld hl,(0058eh)		;1cae   ; Color: marco_de_fuera_v5
	ex de,hl			;1cb1
	ld hl,01e28h		;1cb2   ; Texto: txt_1E28
	call pon_texto		;1cb5   ; pon_texto(txt_1E28, marco_de_fuera_v5)
principal_1CB8:
	call disco_se_deja_escribir		;1cb8   ; disco_se_deja_escribir(DE, BC)
	call ultimo_error		;1cbb   ; r30 = ultimo_error()
	ld (004e7h),hl		;1cbe   ; espera_tecla_v23 = r30
	ld a,l			;1cc1
	dec a			;1cc2
	or h			;1cc3
	jp nz,principal_1D2A		;1cc4   ; if (r30 != 1) a 0x1D2A
	ld hl,00000h		;1cc7
	push hl			;1cca   ; Color: 0
	ld hl,00097h		;1ccb
	push hl			;1cce   ; A y: 151
	ld bc,001dfh		;1ccf   ; A x: 479
	ld de,00038h		;1cd2   ; De y: 56
	ld hl,00020h		;1cd5   ; De x: 32
	call rellena		;1cd8   ; rellena(32, 56, 479, 151, 0)
	pop bc			;1cdb   ; Fuera de la pila: A y
	pop bc			;1cdc   ; Fuera de la pila: Color
	ld de,0000ah		;1cdd   ; Renglon: 10
	ld hl,00002h		;1ce0   ; Columna: 2
	call situa		;1ce3   ; situa(2, 10)
	ld hl,(0058ch)		;1ce6   ; Color: marco_de_fuera_v4
	ex de,hl			;1ce9
	ld hl,01e44h		;1cea   ; Texto: txt_1E44
	call pon_texto		;1ced   ; pon_texto(txt_1E44, marco_de_fuera_v4)
	ld de,0000ch		;1cf0   ; Renglon: 12
	ld hl,00004h		;1cf3   ; Columna: 4
	call situa		;1cf6   ; situa(4, 12)
	ld hl,(0058ch)		;1cf9   ; Color: marco_de_fuera_v4
	ex de,hl			;1cfc
	ld hl,01e61h		;1cfd   ; Texto: txt_1E61
	call pon_texto		;1d00   ; pon_texto(txt_1E61, marco_de_fuera_v4)
	ld de,0000dh		;1d03   ; Renglon: 13
	ld hl,00008h		;1d06   ; Columna: 8
	call situa		;1d09   ; situa(8, 13)
	ld hl,(0058ch)		;1d0c   ; Color: marco_de_fuera_v4
	ex de,hl			;1d0f
	ld hl,01e78h		;1d10   ; Texto: txt_1E78
	call pon_texto		;1d13   ; r37 = pon_texto(txt_1E78, marco_de_fuera_v4)
	jp principal_1D1F		;1d16   ; a 0x1D1F
principal_1D19:
	ld hl,00003h		;1d19   ; Cuanto: 3
	call espera		;1d1c   ; espera(3)
principal_1D1F:
	ld hl,(0058ch)		;1d1f   ; Color del cursor: marco_de_fuera_v4
	call lee_tecla		;1d22   ; r39 = lee_tecla(marco_de_fuera_v4)
	cp 020h		;1d25
	jp nz,principal_1D19		;1d27   ; if (r39 != 32) a 0x1D19
principal_1D2A:
	ld hl,(004e7h)		;1d2a   ; espera_tecla_v23
	ld a,l			;1d2d
	or h			;1d2e
	jp nz,principal_1CB8		;1d2f   ; if (espera_tecla_v23 != 0) a 0x1CB8
	call busca_personajes		;1d32   ; busca_personajes()
principal_1D35:
	ld hl,00000h		;1d35
	push hl			;1d38   ; Color: 0
	ld hl,000bfh		;1d39
	push hl			;1d3c   ; A y: 191
	ld bc,001dfh		;1d3d   ; A x: 479
	ld de,00008h		;1d40   ; De y: 8
	ld hl,00020h		;1d43   ; De x: 32
	call rellena		;1d46   ; rellena(32, 8, 479, 191, 0)
	pop bc			;1d49   ; Fuera de la pila: A y
	pop bc			;1d4a   ; Fuera de la pila: Color
	call vacia_teclado		;1d4b   ; vacia_teclado()
	call menu_principal		;1d4e   ; r43 = menu_principal()
	call toupper		;1d51   ; r44 = toupper(r43)
	cp 041h		;1d54
	jp z,principal_1D61		;1d56   ; A = r44; if (r44 == 65'A') a 0x1D61
	cp 042h		;1d59
	jp z,principal_1D76		;1d5b   ; if (A == 66'B') a 0x1D76
	jp principal_1D35		;1d5e   ; a 0x1D35
principal_1D61:
	call hueco_libre		;1d61   ; hueco_libre()
	ld a,l			;1d64
	and h			;1d65
	inc a			;1d66
	call z,elige_cual_borrar		;1d67   ; if (r45 == -1) elige_cual_borrar()
	ld a,l			;1d6a
	and h			;1d6b
	inc a			;1d6c
	call nz,crea_personaje		;1d6d   ; if (HL != -1) crea_personaje(HL)
	call limpia_marco		;1d70   ; r48 = limpia_marco()
	jp principal_1D35		;1d73   ; a 0x1D35
principal_1D76:
	call elige_personaje		;1d76   ; elige_personaje()
	call limpia_marco		;1d79   ; r50 = limpia_marco()
	jp principal_1D35		;1d7c   ; a 0x1D35

; ----------------------------------------------------------------------
; DATOS txt_1D7F: "キャラタ-ディスクを ドライブ1にいれてください"
;   0x1d7f..0x1d9c  (29 bytes)
DATA_txt_1D7F:
	defb 0b7h,0ach,0d7h,0c0h,02dh,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h	; 1d7f  ....-...... ....
	defb 0cch,0deh,031h,0e6h,092h,0fah,0e3h,098h,0e0h,0deh,09bh,092h,000h	; 1d8f  ..1..........

; ----------------------------------------------------------------------
; DATOS txt_1D9C: "はじめてプレイするときには、"
;   0x1d9c..0x1dad  (17 bytes)
DATA_txt_1D9C:
	defb 0eah,09ch,0deh,0f2h,0e3h,0cch,0dfh,0dah,0b2h,09dh,0f9h,0e4h,097h,0e6h,0eah,0a4h	; 1d9c  ................
	defb 000h	; 1dac

; ----------------------------------------------------------------------
; DATOS txt_1DAD: "フォ-マットしたディスクを"
;   0x1dad..0x1dbc  (15 bytes)
DATA_txt_1DAD:
	defb 0cch,0abh,02dh,0cfh,0afh,0c4h,09ch,0e0h,0c3h,0deh,0a8h,0bdh,0b8h,086h,000h	; 1dad  ..-............

; ----------------------------------------------------------------------
; DATOS txt_1DBC: "ドライブ1にいれてください。"
;   0x1dbc..0x1dce  (18 bytes)
DATA_txt_1DBC:
	defb 0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,098h,0e0h,0deh,09bh,092h	; 1dbc  ......1.........
	defb 0a1h,000h	; 1dcc

; ----------------------------------------------------------------------
; DATOS txt_1DCE: "これからは、そのディスクが"
;   0x1dce..0x1dde  (16 bytes)
DATA_txt_1DCE:
	defb 09ah,0fah,096h,0f7h,0eah,0a4h,09fh,0e9h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,000h	; 1dce  ................

; ----------------------------------------------------------------------
; DATOS txt_1DDE: "キャラクタ-ディスクになります。"
;   0x1dde..0x1df0  (18 bytes)
DATA_txt_1DDE:
	defb 0b7h,0ach,0d7h,0b8h,0c0h,02dh,0c3h,0deh,0a8h,0bdh,0b8h,0e6h,0e5h,0f8h,0efh,09dh	; 1dde  .....-..........
	defb 0a1h,000h	; 1dee

; ----------------------------------------------------------------------
; DATOS txt_1DF0: "ディスクのいれかえがすんだら、"
;   0x1df0..0x1e03  (19 bytes)
DATA_txt_1DF0:
	defb 0c3h,0deh,0a8h,0bdh,0b8h,0e9h,092h,0fah,096h,094h,096h,0deh,09dh,0fdh,0e0h,0deh	; 1df0  ................
	defb 0f7h,0a4h,000h	; 1e00

; ----------------------------------------------------------------------
; DATOS txt_1E03: "スペ-スキ-をおしてください。"
;   0x1e03..0x1e15  (18 bytes)
DATA_txt_1E03:
	defb 0bdh,0cdh,0dfh,02dh,0bdh,0b7h,02dh,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h	; 1e03  ...-..-.........
	defb 0a1h,000h	; 1e13

; ----------------------------------------------------------------------
; DATOS txt_1E15: " ドライブにいれたディスクは,"
;   0x1e15..0x1e28  (19 bytes)
DATA_txt_1E15:
	defb 020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,0e6h,092h,0fah,0e0h,0c3h,0deh,0a8h,0bdh,0b8h	; 1e15   ...............
	defb 0eah,02ch,000h	; 1e25

; ----------------------------------------------------------------------
; DATOS txt_1E28: "  しじがあるまで いれかえないでください."
;   0x1e28..0x1e44  (28 bytes)
DATA_txt_1E28:
	defb 020h,020h,09ch,09ch,0deh,096h,0deh,091h,0f9h,0efh,0e3h,0deh,020h,092h,0fah,096h	; 1e28    .......... ...
	defb 094h,0e5h,092h,0e3h,0deh,098h,0e0h,0deh,09bh,092h,02eh,000h	; 1e38  ............

; ----------------------------------------------------------------------
; DATOS txt_1E44: "ディスクに、ライトプロテクトが かかっています !"
;   0x1e44..0x1e61  (29 bytes)
DATA_txt_1E44:
	defb 0c3h,0deh,0a8h,0bdh,0b8h,0e6h,0a4h,0d7h,0b2h,0c4h,0cch,0dfh,0dbh,0c3h,0b8h,0c4h	; 1e44  ................
	defb 096h,0deh,020h,096h,096h,08fh,0e3h,092h,0efh,09dh,020h,021h,000h	; 1e54  .. ....... !.

; ----------------------------------------------------------------------
; DATOS txt_1E61: "ディスクの ライトプロテクトをはずして"
;   0x1e61..0x1e78  (23 bytes)
DATA_txt_1E61:
	defb 0c3h,0deh,0a8h,0bdh,0b8h,0e9h,020h,0d7h,0b2h,0c4h,0cch,0dfh,0dbh,0c3h,0b8h,0c4h	; 1e61  ...... .........
	defb 086h,0eah,09dh,0deh,09ch,0e3h,000h	; 1e71

; ----------------------------------------------------------------------
; DATOS txt_1E78: "スペースキーを おしてください."
;   0x1e78..0x1e8b  (19 bytes)
DATA_txt_1E78:
	defb 0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh	; 1e78  ........ .......
	defb 092h,02eh,000h	; 1e88

; ----------------------------------------------------------------------
; DATOS marco_del_juego_v1: Variable de marco_del_juego
;   0x1e8b..0x1e8d  (2 bytes)
DATA_marco_del_juego_v1:
	defb 000h,000h	; 1e8b

; ======================================================================
; CODIGO 0x1e8d..0x2061  (468 bytes)
; ======================================================================


marco_del_juego:
	ld hl,(0058ah)		;1e8d   ; marco_de_fuera_v3
	push hl			;1e90   ; Color: marco_de_fuera_v3
	ld hl,00006h		;1e91
	push hl			;1e94   ; A y: 6
	ld bc,001e4h		;1e95   ; A x: 484
	ld de,00000h		;1e98   ; De y: 0
	ld hl,0001bh		;1e9b   ; De x: 27
	call rellena		;1e9e   ; rellena(27, 0, 484, 6, marco_de_fuera_v3)
	pop bc			;1ea1   ; Fuera de la pila: A y
	pop bc			;1ea2   ; Fuera de la pila: Color
	ld hl,(0058ah)		;1ea3   ; marco_de_fuera_v3
	push hl			;1ea6   ; Color: marco_de_fuera_v3
	ld hl,00098h		;1ea7
	push hl			;1eaa   ; A y: 152
	ld bc,0001ah		;1eab   ; A x: 26
	ld de,00000h		;1eae   ; De y: 0
	ld hl,0000ch		;1eb1   ; De x: 12
	call rellena		;1eb4   ; rellena(12, 0, 26, 152, marco_de_fuera_v3)
	pop bc			;1eb7   ; Fuera de la pila: A y
	pop bc			;1eb8   ; Fuera de la pila: Color
	ld hl,(0058ah)		;1eb9   ; marco_de_fuera_v3
	push hl			;1ebc   ; Color: marco_de_fuera_v3
	ld hl,00098h		;1ebd
	push hl			;1ec0   ; A y: 152
	ld bc,001f3h		;1ec1   ; A x: 499
	ld de,00000h		;1ec4   ; De y: 0
	ld hl,001e5h		;1ec7   ; De x: 485
	call rellena		;1eca   ; rellena(485, 0, 499, 152, marco_de_fuera_v3)
	pop bc			;1ecd   ; Fuera de la pila: A y
	pop bc			;1ece   ; Fuera de la pila: Color
	ld hl,(0058ah)		;1ecf   ; marco_de_fuera_v3
	push hl			;1ed2   ; Color: marco_de_fuera_v3
	ld hl,0009eh		;1ed3
	push hl			;1ed6   ; A y: 158
	ld bc,001f3h		;1ed7   ; A x: 499
	ld de,00099h		;1eda   ; De y: 153
	ld hl,0000ch		;1edd   ; De x: 12
	call rellena		;1ee0   ; rellena(12, 153, 499, 158, marco_de_fuera_v3)
	pop bc			;1ee3   ; Fuera de la pila: A y
	pop bc			;1ee4   ; Fuera de la pila: Color
	ld hl,(00588h)		;1ee5   ; marco_de_fuera_v2
	push hl			;1ee8   ; Color: marco_de_fuera_v2
	ld hl,00007h		;1ee9
	push hl			;1eec   ; A y: 7
	ld bc,001e3h		;1eed   ; A x: 483
	ld de,00007h		;1ef0   ; De y: 7
	ld hl,0001ch		;1ef3   ; De x: 28
	call linea		;1ef6   ; linea(28, 7, 483, 7, marco_de_fuera_v2)
	pop bc			;1ef9   ; Fuera de la pila: A y
	pop bc			;1efa   ; Fuera de la pila: Color
	ld hl,(00588h)		;1efb   ; marco_de_fuera_v2
	push hl			;1efe   ; Color: marco_de_fuera_v2
	ld hl,00097h		;1eff
	push hl			;1f02   ; A y: 151
	ld bc,0001bh		;1f03   ; A x: 27
	ld de,00007h		;1f06   ; De y: 7
	ld hl,0001bh		;1f09   ; De x: 27
	call linea		;1f0c   ; linea(27, 7, 27, 151, marco_de_fuera_v2)
	pop bc			;1f0f   ; Fuera de la pila: A y
	pop bc			;1f10   ; Fuera de la pila: Color
	ld hl,(00588h)		;1f11   ; marco_de_fuera_v2
	push hl			;1f14   ; Color: marco_de_fuera_v2
	ld hl,00097h		;1f15
	push hl			;1f18   ; A y: 151
	ld bc,001e4h		;1f19   ; A x: 484
	ld de,00007h		;1f1c   ; De y: 7
	ld hl,001e4h		;1f1f   ; De x: 484
	call linea		;1f22   ; linea(484, 7, 484, 151, marco_de_fuera_v2)
	pop bc			;1f25   ; Fuera de la pila: A y
	pop bc			;1f26   ; Fuera de la pila: Color
	ld hl,(00588h)		;1f27   ; marco_de_fuera_v2
	push hl			;1f2a   ; Color: marco_de_fuera_v2
	ld hl,00098h		;1f2b
	push hl			;1f2e   ; A y: 152
	ld bc,001e4h		;1f2f   ; A x: 484
	ld de,00098h		;1f32   ; De y: 152
	ld hl,0001bh		;1f35   ; De x: 27
	call linea		;1f38   ; linea(27, 152, 484, 152, marco_de_fuera_v2)
	pop bc			;1f3b   ; Fuera de la pila: A y
	pop bc			;1f3c   ; Fuera de la pila: Color
	ld hl,(00588h)		;1f3d   ; marco_de_fuera_v2
	push hl			;1f40   ; Color: marco_de_fuera_v2
	ld hl,0009fh		;1f41
	push hl			;1f44   ; A y: 159
	ld bc,001f3h		;1f45   ; A x: 499
	ld de,0009fh		;1f48   ; De y: 159
	ld hl,0000ch		;1f4b   ; De x: 12
	call linea		;1f4e   ; linea(12, 159, 499, 159, marco_de_fuera_v2)
	pop bc			;1f51   ; Fuera de la pila: A y
	pop bc			;1f52   ; Fuera de la pila: Color
	ld hl,(00588h)		;1f53   ; marco_de_fuera_v2
	push hl			;1f56   ; Color: marco_de_fuera_v2
	ld hl,000c7h		;1f57
	push hl			;1f5a   ; A y: 199
	ld bc,00151h		;1f5b   ; A x: 337
	ld de,0009fh		;1f5e   ; De y: 159
	ld hl,00151h		;1f61   ; De x: 337
	call linea		;1f64   ; linea(337, 159, 337, 199, marco_de_fuera_v2)
	pop bc			;1f67   ; Fuera de la pila: A y
	pop bc			;1f68   ; Fuera de la pila: Color
	ld hl,(0058ah)		;1f69   ; marco_de_fuera_v3
	push hl			;1f6c   ; Color: marco_de_fuera_v3
	ld hl,000c7h		;1f6d
	push hl			;1f70   ; A y: 199
	ld bc,0015dh		;1f71   ; A x: 349
	ld de,0009fh		;1f74   ; De y: 159
	ld hl,00152h		;1f77   ; De x: 338
	call rellena		;1f7a   ; rellena(338, 159, 349, 199, marco_de_fuera_v3)
	pop bc			;1f7d   ; Fuera de la pila: A y
	pop bc			;1f7e   ; Fuera de la pila: Color
	ld hl,(00588h)		;1f7f   ; marco_de_fuera_v2
	push hl			;1f82   ; Color: marco_de_fuera_v2
	ld hl,000c7h		;1f83
	push hl			;1f86   ; A y: 199
	ld bc,0015eh		;1f87   ; A x: 350
	ld de,0009fh		;1f8a   ; De y: 159
	ld hl,0015eh		;1f8d   ; De x: 350
	call linea		;1f90   ; linea(350, 159, 350, 199, marco_de_fuera_v2)
	pop bc			;1f93   ; Fuera de la pila: A y
	pop bc			;1f94   ; Fuera de la pila: Color
	ld hl,00000h		;1f95
	ld (01e8bh),hl		;1f98   ; marco_del_juego_v1 = 0
marco_del_juego_1F9B:
	ld hl,(01e8bh)		;1f9b   ; marco_del_juego_v1
	ld de,0000bh		;1f9e
	call compara_con_signo		;1fa1
	ret nc			;1fa4   ; if (marco_del_juego_v1 >= 11) vuelve
	ld hl,00000h		;1fa5
	push hl			;1fa8   ; Color: 0
	ld hl,00000h		;1fa9
	push hl			;1fac   ; A y: 0
	ld hl,(01e8bh)		;1fad   ; marco_del_juego_v1
	ld de,0000ch		;1fb0
	add hl,de			;1fb3
	push hl			;1fb4
	ld de,0000bh		;1fb5
	ld hl,(01e8bh)		;1fb8   ; marco_del_juego_v1
	ld a,e			;1fbb
	sub l			;1fbc
	ld l,a			;1fbd   ; De y: (11-marco_del_juego_v1)/2
	ld a,d			;1fbe
	sbc a,h			;1fbf
	ld h,a			;1fc0
	ld de,00002h		;1fc1
	call divide		;1fc4
	ex de,hl			;1fc7
	ld hl,0000ch		;1fc8   ; De x: 12
	pop bc			;1fcb   ; A x: marco_del_juego_v1+12
	call linea		;1fcc   ; linea(12, (11-marco_del_juego_v1)/2, marco_del_juego_v1+12, 0, 0)
	pop bc			;1fcf   ; Fuera de la pila: A y
	pop bc			;1fd0   ; Fuera de la pila: Color
	ld hl,00000h		;1fd1
	push hl			;1fd4   ; Color: 0
	ld de,0000bh		;1fd5
	ld hl,(01e8bh)		;1fd8   ; marco_del_juego_v1
	ld a,e			;1fdb
	sub l			;1fdc
	ld l,a			;1fdd
	ld a,d			;1fde
	sbc a,h			;1fdf
	ld h,a			;1fe0
	ld de,00002h		;1fe1
	call divide		;1fe4
	push hl			;1fe7   ; A y: (11-marco_del_juego_v1)/2
	ld bc,001f3h		;1fe8   ; A x: 499
	ld de,001f3h		;1feb
	ld hl,(01e8bh)		;1fee   ; marco_del_juego_v1
	ld a,e			;1ff1
	sub l			;1ff2
	ld l,a			;1ff3   ; De x: 499-marco_del_juego_v1
	ld a,d			;1ff4
	sbc a,h			;1ff5
	ld h,a			;1ff6
	ld de,00000h		;1ff7   ; De y: 0
	call linea		;1ffa   ; r14 = linea(499-marco_del_juego_v1, 0, 499, (11-marco_del_juego_v1)/2, 0)
	pop bc			;1ffd   ; Fuera de la pila: A y
	pop bc			;1ffe   ; Fuera de la pila: Color
	ld hl,(01e8bh)		;1fff   ; marco_del_juego_v1
	inc hl			;2002
	ld (01e8bh),hl		;2003   ; marco_del_juego_v1++
	jp marco_del_juego_1F9B		;2006   ; a 0x1F9B
vram_pon_byte:
	di			;2009   ; di
	push af			;200a
	push hl			;200b
	ld a,h			;200c
	and 0c0h		;200d
	rlca			;200f
	rlca			;2010
	or 004h		;2011
	out (099h),a		;2013   ; out(099h, rlca(rlca(hi(HL)&192))|4)
	ld a,08eh		;2015
	out (099h),a		;2017   ; out(099h, 142)
	pop hl			;2019
	ld a,l			;201a
	out (099h),a		;201b   ; out(099h, (char)HL)
	ld a,h			;201d
	and 03fh		;201e
	or 040h		;2020
	out (099h),a		;2022   ; out(099h, (hi(HL)&63)|64)
	ld a,e			;2024
	out (098h),a		;2025   ; out(098h, E)
	ei			;2027   ; ei
	pop af			;2028
	ret			;2029
copia_a_vram:		; DE bytes de HL a la VRAM, desde la 0x1C000 + BC
	di			;202a   ; di
	push af			;202b
	call vram_direccion		;202c   ; r1 = vram_direccion(HL)
	or 040h		;202f
	out (099h),a		;2031   ; out(099h, (char)r1|64); s0 = A; HL = r1
copia_a_vram_2033:
	ld a,(hl)			;2033
	out (098h),a		;2034   ; out(098h, *HL)
	inc hl			;2036
	dec de			;2037
	ld a,e			;2038
	or d			;2039
	jr nz,copia_a_vram_2033		;203a   ; HL = HL+1; DE = DE-1; if (DE != 0) a 0x2033
	pop af			;203c
	ei			;203d   ; ei
	ret			;203e
copia_de_vram:
	di			;203f   ; di
	push af			;2040
	call vram_direccion		;2041   ; r1 = vram_direccion(HL)
	out (099h),a		;2044   ; out(099h, (char)r1); s0 = A; HL = r1
copia_de_vram_2046:
	in a,(098h)		;2046
	ld (hl),a			;2048   ; *HL = in(098h)
	inc hl			;2049
	dec de			;204a
	ld a,e			;204b
	or d			;204c
	jr nz,copia_de_vram_2046		;204d   ; HL = HL+1; DE = DE-1; if (DE != 0) a 0x2046
	pop af			;204f
	ei			;2050   ; ei
	ret			;2051
vram_direccion:
	ld a,007h		;2052
	out (099h),a		;2054   ; out(099h, 7)
	ld a,08eh		;2056
	out (099h),a		;2058   ; out(099h, 142)
	ld a,000h		;205a
	out (099h),a		;205c   ; out(099h, 0)
	ld a,010h		;205e
	ret			;2060   ; vuelve con HL

; ----------------------------------------------------------------------
; DATOS disco_se_deja_escribir_v1: Datos de disco_se_deja_escribir
;   0x2061..0x2087  (38 bytes)
DATA_disco_se_deja_escribir_v1:
	defb 001h,043h,048h,045h,043h,04bh,045h,052h,053h,020h,020h,020h,000h,000h,000h,000h	; 2061  .CHECKERS   ....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2071  ................
	defb 000h,000h,000h,000h,000h,000h	; 2081

; ----------------------------------------------------------------------
; DATOS disco_se_deja_escribir_v2: Datos de disco_se_deja_escribir
;   0x2087..0x20ad  (38 bytes)
DATA_disco_se_deja_escribir_v2:
	defb 001h,043h,048h,045h,043h,04bh,045h,052h,053h,020h,020h,020h,000h,000h,000h,000h	; 2087  .CHECKERS   ....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2097  ................
	defb 000h,000h,000h,000h,000h,000h	; 20a7

; ======================================================================
; CODIGO 0x20ad..0x2112  (101 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Escribe CHECKERS en el disco para saber si se puede guardar.
; ----------------------------------------------------------------------
disco_se_deja_escribir:		; Crea y borra el fichero CHECKERS: 0 si el disco no deja
	push de			;20ad
	push bc			;20ae
	ld de,02061h		;20af   ; disco_se_deja_escribir_v1
	ld c,011h		;20b2
	call 00005h		;20b4   ; r1 = f0005()
	or a			;20b7
	jr nz,disco_se_deja_escribir_20C5		;20b8   ; s0 = DE; s1 = BC; if ((char)r1) a 0x20C5
	ld de,02061h		;20ba   ; disco_se_deja_escribir_v1
	ld c,013h		;20bd
	call 00005h		;20bf   ; r2 = f0005()
	inc a			;20c2
	jr z,disco_se_deja_escribir_20D9		;20c3   ; if ((char)r2 == 255) a 0x20D9
disco_se_deja_escribir_20C5:
	ld de,02087h		;20c5   ; disco_se_deja_escribir_v2
	ld c,016h		;20c8
	call 00005h		;20ca   ; r3 = f0005()
	inc a			;20cd
	jr z,disco_se_deja_escribir_20D9		;20ce   ; if ((char)r3 == 255) a 0x20D9
	ld de,02087h		;20d0   ; disco_se_deja_escribir_v2
	ld c,010h		;20d3
	call 00005h		;20d5   ; f0005()
	inc a			;20d8
disco_se_deja_escribir_20D9:
	pop bc			;20d9
	pop de			;20da
	ret			;20db
espera:		; HL vueltas de 2.000
	ld de,007d0h		;20dc   ; DE = 2000
espera_20DF:
	ld a,l			;20df
	or h			;20e0
	ret z			;20e1   ; if (HL == 0) vuelve
	push hl			;20e2
	ld hl,00000h		;20e3   ; s0 = HL; HL = 0
espera_20E6:
	call compara_con_signo		;20e6
	jp nc,espera_20F0		;20e9   ; if (HL >= DE) a 0x20F0
	inc hl			;20ec
	jp espera_20E6		;20ed   ; HL = HL+1; a 0x20E6
espera_20F0:
	pop hl			;20f0
	dec hl			;20f1
	jp espera_20DF		;20f2   ; HL = s0-1; a 0x20DF
ruido:		; El numero HL de los diez que salen por el altavoz de las teclas
	push af			;20f5
	push bc			;20f6
	push de			;20f7
	push ix		;20f8
	push iy		;20fa
	ld a,l			;20fc
	add a,a			;20fd
	ld l,a			;20fe
	ld h,000h		;20ff
	ld de,02112h		;2101   ; ruidos
	add hl,de			;2104
	ld e,(hl)			;2105
	inc hl			;2106
	ld d,(hl)			;2107
	ex de,hl			;2108
	jp (hl)			;2109   ; jp (hl)
ruido_fin:
	pop iy		;210a
	pop ix		;210c
	pop de			;210e
	pop bc			;210f
	pop af			;2110
	ret			;2111

; ----------------------------------------------------------------------
; DATOS ruidos: Las diez rutinas de ruido
;   0x2112..0x2126  (20 bytes)
DATA_ruidos:
	defw 021d8h,02126h,02186h,021eeh,021a4h	; 2112
	defw 0212bh,02169h,021f5h,021bah,0214ch	; 211c

; ======================================================================
; CODIGO 0x2126..0x2268  (322 bytes)
; ======================================================================


ruido_1:		; Cuando: orden que no vale
	ld h,01eh		;2126
	jp ruido_1_216B		;2128   ; a 0x216B
ruido_5:		; Cuando: sale un hechizo
	ld b,0b4h		;212b
	ld c,0c8h		;212d
	jp ruido_1_21DC		;212f   ; a 0x21DC
ruido_1_2132:
	ld c,e			;2132
ruido_1_2133:
	ld b,d			;2133
	ld a,080h		;2134   ; Primer parametro de altavoz: 128
	call altavoz		;2136   ; altavoz(128)
ruido_1_2139:
	djnz ruido_1_2139		;2139   ; si --B, a a 0x2139
	ld a,000h		;213b   ; Primer parametro de altavoz: 0
	ld b,d			;213d
	call altavoz		;213e   ; altavoz(0)
ruido_1_2141:
	djnz ruido_1_2141		;2141   ; si --B, a a 0x2141
	dec c			;2143
	jr nz,ruido_1_2133		;2144   ; if ((char)BC != 1) a 0x2133
	inc d			;2146
	jr nz,ruido_1_2132		;2147   ; DE = (hi(DE)+1:(char)DE); if (hi(DE) != 255) a 0x2132
	jp ruido_fin		;2149   ; -> ruido_fin
ruido_9:		; Cuando: el motor de la nave
	ld h,064h		;214c
ruido_1_214E:
	ld d,00ah		;214e
	ld e,00ah		;2150
	ld a,080h		;2152   ; Primer parametro de altavoz: 128
	call altavoz		;2154   ; altavoz(128)
	ld b,d			;2157   ; BC = (hi(DE?):(char)BC?)
ruido_1_2158:
	djnz ruido_1_2158		;2158   ; si --B, a a 0x2158
	ld a,000h		;215a   ; Primer parametro de altavoz: 0
	call altavoz		;215c   ; r4 = altavoz(0)
	ld c,e			;215f   ; HL = r4; C = (char)DE?
ruido_1_2160:
	dec c			;2160
	jr nz,ruido_1_2160		;2161   ; C = (char)BC-1; if ((char)BC != 1) a 0x2160
	dec h			;2163
	jr nz,ruido_1_214E		;2164   ; if (hi(HL) != 1) a 0x214E
	jp ruido_fin		;2166   ; -> ruido_fin
ruido_6:		; Cuando: no sale el hechizo
	ld h,03ch		;2169
ruido_1_216B:
	ld d,028h		;216b
	ld e,00ah		;216d
	ld a,080h		;216f   ; Primer parametro de altavoz: 128
	call altavoz		;2171   ; altavoz(128)
	ld b,d			;2174   ; BC = (hi(DE?):(char)BC?)
ruido_1_2175:
	djnz ruido_1_2175		;2175   ; si --B, a a 0x2175
	ld a,000h		;2177   ; Primer parametro de altavoz: 0
	call altavoz		;2179   ; r6 = altavoz(0)
	ld c,e			;217c   ; HL = r6; C = (char)DE?
ruido_1_217D:
	dec c			;217d
	jr nz,ruido_1_217D		;217e   ; C = (char)BC-1; if ((char)BC != 1) a 0x217D
	dec h			;2180
	jr nz,ruido_1_216B		;2181   ; if (hi(HL) != 1) a 0x216B
	jp ruido_fin		;2183   ; -> ruido_fin
ruido_2:		; Cuando: golpe
	ld h,064h		;2186
	ld d,078h		;2188
ruido_1_218A:
	ld e,00ah		;218a
	ld a,080h		;218c   ; Primer parametro de altavoz: 128
	call altavoz		;218e   ; altavoz(128)
	ld b,d			;2191   ; BC = (hi(DE?):(char)BC?)
ruido_1_2192:
	djnz ruido_1_2192		;2192   ; si --B, a a 0x2192
	ld a,000h		;2194   ; Primer parametro de altavoz: 0
	call altavoz		;2196   ; r8 = altavoz(0)
	ld c,d			;2199   ; HL = r8; C = hi(DE?)
ruido_1_219A:
	dec c			;219a
	jr nz,ruido_1_219A		;219b   ; C = (char)BC-1; if ((char)BC != 1) a 0x219A
	inc d			;219d
	dec h			;219e
	jr nz,ruido_1_218A		;219f   ; if (hi(HL) != 1) a 0x218A
	jp ruido_fin		;21a1   ; -> ruido_fin
ruido_4:		; Cuando: un paso
	ld c,0ffh		;21a4
ruido_1_21A6:
	ld a,080h		;21a6   ; Primer parametro de altavoz: 128
	call altavoz		;21a8   ; altavoz(128)
	ld b,01eh		;21ab   ; BC = (30:(char)BC?)
ruido_1_21AD:
	djnz ruido_1_21AD		;21ad   ; si --B, a a 0x21AD
	ld a,000h		;21af   ; Primer parametro de altavoz: 0
	call altavoz		;21b1   ; altavoz(0)
	dec c			;21b4
	jr nz,ruido_1_21A6		;21b5   ; if ((char)BC? != 1) a 0x21A6
	jp ruido_fin		;21b7   ; -> ruido_fin
ruido_8:		; Cuando: disparo en el espacio
	ld h,064h		;21ba
	ld d,014h		;21bc
ruido_1_21BE:
	ld e,00ah		;21be
	ld a,080h		;21c0   ; Primer parametro de altavoz: 128
	call altavoz		;21c2   ; altavoz(128)
	ld b,d			;21c5   ; BC = (hi(DE?):(char)BC?)
ruido_1_21C6:
	djnz ruido_1_21C6		;21c6   ; si --B, a a 0x21C6
	ld a,000h		;21c8   ; Primer parametro de altavoz: 0
	call altavoz		;21ca   ; r12 = altavoz(0)
	ld c,d			;21cd   ; HL = r12; C = hi(DE?)
ruido_1_21CE:
	dec c			;21ce
	jr nz,ruido_1_21CE		;21cf   ; C = (char)BC-1; if ((char)BC != 1) a 0x21CE
	dec d			;21d1
	dec h			;21d2
	jr nz,ruido_1_21BE		;21d3   ; if (hi(HL) != 1) a 0x21BE
	jp ruido_fin		;21d5   ; -> ruido_fin
ruido_0:		; Cuando: no se puede pasar, o choque
	ld b,0ffh		;21d8
	ld c,00ah		;21da
ruido_1_21DC:
	ld a,080h		;21dc   ; Primer parametro de altavoz: 128
	call altavoz		;21de   ; altavoz(128)
ruido_1_21E1:
	djnz ruido_1_21E1		;21e1   ; si --B, a a 0x21E1
	ld a,000h		;21e3   ; Primer parametro de altavoz: 0
	call altavoz		;21e5   ; altavoz(0)
	dec c			;21e8
	jr nz,ruido_1_21DC		;21e9   ; if ((char)BC? != 1) a 0x21DC
	jp ruido_fin		;21eb   ; -> ruido_fin
ruido_3:		; Cuando: ataca el enemigo
	ld d,002h		;21ee
	ld e,001h		;21f0
	jp ruido_1_2132		;21f2   ; DE = 513; a 0x2132
ruido_7:		; Cuando: golpe o tiro del jugador
	ld d,001h		;21f5
	ld e,001h		;21f7
	jp ruido_1_2132		;21f9   ; DE = 257; a 0x2132
altavoz:		; El bit 7 del registro C del PPI: el chasquido de las teclas
	ld ix,00135h		;21fc
	ld iy,(0fcc0h)		;2200
	call 0001ch		;2204   ; BIOS CALSLT - Executes inter-slot call | r1 = f001C()
	ei			;2207   ; ei
	ret			;2208   ; vuelve con r1
azar:		; Un numero de HL a DE, los dos incluidos; DE no pasa de 255
	push af			;2209
	push bc			;220a
	push de			;220b
	push hl			;220c
	ld hl,(02268h)		;220d   ; borra_mensajes_v1
	ld bc,09248h		;2210
	add hl,bc			;2213
	ld a,l			;2214
	rrca			;2215
	rr h		;2216
	rr l		;2218
	rr h		;221a
	rr l		;221c
	rr h		;221e
	rr l		;2220
	ld (02268h),hl		;2222   ; borra_mensajes_v1 = (rr(rr(rr(hi(0x9248+borra_mensajes_v1)))):rr(rr(rr((char)(0x9248+borra_mensajes_v1)))))
	ld a,h			;2225
	and 003h		;2226
	ld h,a			;2228
	ex de,hl			;2229
	ld a,h			;222a
	and a			;222b
	jr z,azar_2231		;222c   ; s0 = A; s1 = BC; s2 = DE; s3 = HL; HL = DE; DE = (rr(rr(rr(hi(0x9248+borra_mensajes_v1))))&3:rr(rr(rr((char)(0x9248+borra_mensajes_v1))))); A = hi(DE); if (!hi(HL)) a 0x2231
	ld hl,000ffh		;222e   ; HL = 255
azar_2231:
	pop bc			;2231
	and a			;2232
	sbc hl,bc		;2233   ; sbc hl,bc
	ex de,hl			;2235
	or a			;2236   ; HL = DE; DE = HL; BC = s3
azar_2237:
	sbc hl,de		;2237
	jr nc,azar_2237		;2239   ; HL = HL-DE; if (HL >= DEu) a 0x2237
	add hl,de			;223b
	add hl,bc			;223c
	pop de			;223d
	pop bc			;223e
	pop af			;223f
	ret			;2240
numero_del_reloj:		; Un numero sacado de la hora
	push af			;2241
	push bc			;2242
	push de			;2243
	ld c,02ch		;2244
	call 00005h		;2246   ; r1 = f0005()
	sla h		;2249
	sla l		;224b
	sla l		;224d
	sla d		;224f
	sla d		;2251
	sla d		;2253
	add hl,de			;2255
	ld a,h			;2256
	xor 091h		;2257
	and 00fh		;2259
	ld h,a			;225b
	ld a,l			;225c
	xor 0ebh		;225d
	ld l,a			;225f
	pop de			;2260
	pop bc			;2261
	pop af			;2262
	ret			;2263   ; vuelve con ((hi((sla(hi(r1)):sla(sla((char)r1)))+(sla(sla(sla(hi(DE?)))):(char)DE?))^145)&15:(char)((sla(hi(r1)):sla(sla((char)r1)))+(sla(sla(sla(hi(DE?)))):(char)DE?))^235)
siembra:		; Nadie la llama en este programa
	ld (02268h),hl		;2264   ; borra_mensajes_v1 = HL
	ret			;2267

; ----------------------------------------------------------------------
; DATOS borra_mensajes_v1: Variable de borra_mensajes
;   0x2268..0x226c  (4 bytes)
DATA_borra_mensajes_v1:
	defb 000h,000h,000h,000h	; 2268

; ======================================================================
; CODIGO 0x226c..0x228e  (34 bytes)
; ======================================================================


borra_mensajes:
	push af			;226c
	push hl			;226d
	di			;226e   ; di
	ld hl,0228eh		;226f   ; Primer parametro de orden_vdp: borra_pantalla_v1
	call orden_vdp		;2272   ; orden_vdp(borra_pantalla_v1)
	ld hl,00000h		;2275
	push hl			;2278
	ld hl,000c7h		;2279
	push hl			;227c
	ld bc,0014fh		;227d   ; A x: 335
	ld de,000c0h		;2280   ; De y: 192
	ld hl,00000h		;2283   ; De x: 0
	call rellena		;2286   ; rellena(0, 192, 335)
	pop hl			;2289
	pop hl			;228a
	pop hl			;228b
	pop af			;228c
	ret			;228d

; ----------------------------------------------------------------------
; DATOS borra_pantalla_v1: Datos de borra_pantalla
;   0x228e..0x229c  (14 bytes)
DATA_borra_pantalla_v1:
	defb 000h,000h,0b0h,000h,000h,000h,0a8h,000h,050h,001h,018h,000h,000h,090h	; 228e  ........P.....

; ======================================================================
; CODIGO 0x229c..0x22ef  (83 bytes)
; ======================================================================


borra_pantalla:
	push af			;229c
	push bc			;229d
	push de			;229e
	push hl			;229f
	ld hl,00000h		;22a0
	push hl			;22a3
	ld hl,000d3h		;22a4
	push hl			;22a7
	ld bc,001ffh		;22a8   ; A x: 511
	ld de,00000h		;22ab   ; De y: 0
	ld hl,00000h		;22ae   ; De x: 0
	call rellena		;22b1   ; rellena(0, 0, 511)
	pop hl			;22b4
	pop hl			;22b5
	pop hl			;22b6
	pop de			;22b7
	pop bc			;22b8
	pop af			;22b9
	ret			;22ba
adorno_izquierdo:
	push af			;22bb
	push bc			;22bc
	push hl			;22bd
	ld a,00eh		;22be
	jr adorno_izquierdo_22C7		;22c0   ; s0 = A; s1 = BC; s2 = (hi(HL):L); L = L; E = E; a 0x22C7
adorno_derecho:
	push af			;22c2
	push bc			;22c3
	push hl			;22c4
	ld a,010h		;22c5   ; s0 = A; s1 = BC; s2 = HL
adorno_izquierdo_22C7:
	call situa		;22c7   ; situa((char)HL, (char)DE)
	ld hl,022efh		;22ca   ; Texto: pon_numero_v1
	ld (hl),a			;22cd   ; pon_numero_v1 = r1
	ld b,h			;22ce
	ld c,l			;22cf
	ld e,007h		;22d0   ; Color: 7
	call pon_texto		;22d2   ; pon_texto(pon_numero_v1, 7)
	ld hl,02447h		;22d5   ; linea_v1
	dec (hl)			;22d8   ; linea_v1 = linea_v1-1
	ld hl,02449h		;22d9   ; linea_v3
	ld (hl),002h		;22dc   ; linea_v3 = 2
	ld h,b			;22de
	ld l,c			;22df
	inc (hl)			;22e0   ; *BC? = *BC?+1
	ld e,001h		;22e1   ; Color: 1
	call pon_texto		;22e3   ; r3 = pon_texto(BC?, 1)
	ld hl,02449h		;22e6   ; linea_v3
	ld (hl),000h		;22e9   ; linea_v3 = 0
	pop hl			;22eb
	pop bc			;22ec
	pop af			;22ed
	ret			;22ee

; ----------------------------------------------------------------------
; DATOS pon_numero_v1: Variable de pon_numero
;   0x22ef..0x22f1  (2 bytes)
DATA_pon_numero_v1:
	defb 000h,000h	; 22ef

; ======================================================================
; CODIGO 0x22f1..0x2353  (98 bytes)
; ======================================================================


pon_numero:		; HL con DE cifras; C es lo que se pone en vez de los ceros de delante, y el color va en la pila
	ld ix,0235ch		;22f1   ; ""
	push hl			;22f5
	ld hl,00004h		;22f6
	add hl,sp			;22f9
	ld a,(hl)			;22fa
	ld (0235bh),a		;22fb   ; pon_texto_v2 = s2
	pop hl			;22fe
	push af			;22ff
	push ix		;2300
	push iy		;2302
	ld a,e			;2304
	dec a			;2305
	ld b,a			;2306
	jr z,pon_numero_2337		;2307   ; s0 = s2; s1 = ix; s2 = iy; BC = (E-1:C); A = E-1; if (E == 1) a 0x2337
	dec a			;2309
	add a,a			;230a
	ld iy,02353h		;230b   ; pon_texto_v1
	ld e,a			;230f
	ld d,000h		;2310
	add iy,de		;2312   ; add iy,de
pon_numero_2314:
	ld d,(iy+001h)		;2314
	ld e,(iy+000h)		;2317
	xor a			;231a   ; DE = ((iy+001h):(iy+000h)); A = 0
pon_numero_231B:
	sbc hl,de		;231b
	jr c,pon_numero_2322		;231d   ; HL = HL-DE; if (HL < DEu) a 0x2322
	inc a			;231f
	jr pon_numero_231B		;2320   ; A = A+1; a 0x231B
pon_numero_2322:
	add hl,de			;2322
	or a			;2323
	jr nz,pon_numero_2329		;2324   ; HL = HL+DE; if (A) a 0x2329
	ld a,c			;2326
	jr pon_numero_232C		;2327   ; A = (char)BC; a 0x232C
pon_numero_2329:
	ld c,030h		;2329
	add a,c			;232b   ; BC = (hi(BC):48); A = A+48
pon_numero_232C:
	ld (ix+000h),a		;232c   ; (ix+000h) = A
	inc ix		;232f
	dec iy		;2331
	dec iy		;2333
	djnz pon_numero_2314		;2335   ; si --B, a a 0x2314
pon_numero_2337:
	ld a,l			;2337
	add a,030h		;2338
	ld (ix+000h),a		;233a   ; (ix+000h) = (char)HL+48
	ld (ix+001h),000h		;233d   ; (ix+001h) = 0
	inc ix		;2341
	ld a,(0235bh)		;2343   ; pon_texto_v2
	ld e,a			;2346   ; Color: pon_texto_v2
	ld hl,0235ch		;2347   ; Texto: ""
	call pon_texto		;234a   ; r1 = pon_texto("", pon_texto_v2)
	pop iy		;234d
	pop ix		;234f
	pop af			;2351
	ret			;2352

; ----------------------------------------------------------------------
; DATOS pon_texto_v1: Datos de pon_texto
;   0x2353..0x235b  (8 bytes)
DATA_pon_texto_v1:
	defb 00ah,000h,064h,000h,0e8h,003h,010h,027h	; 2353  ..d....'

; ----------------------------------------------------------------------
; DATOS pon_texto_v2: Variable de pon_texto
;   0x235b..0x235c  (1 bytes)
DATA_pon_texto_v2:
	defb 000h	; 235b

; ----------------------------------------------------------------------
; DATOS vacio_235C: Un texto vacio: solo pasa de linea
;   0x235c..0x235d  (1 bytes)
DATA_vacio_235C:
	defb 000h	; 235c

; ----------------------------------------------------------------------
; DATOS pon_texto_v3: Datos de pon_texto
;   0x235d..0x2362  (5 bytes)
DATA_pon_texto_v3:
	defb 000h,000h,000h,000h,000h	; 235d

; ======================================================================
; CODIGO 0x2362..0x2447  (229 bytes)
; ======================================================================


pon_texto:		; El texto HL, del color DE, donde este el cursor
	push af			;2362
	push bc			;2363
	push ix		;2364
	push iy		;2366
	call elige_color		;2368   ; r1 = elige_color(HL, E); s0 = A; s1 = BC; s2 = ix; s3 = iy; HL = r1
pon_texto_236B:
	ld a,(hl)			;236b
	or a			;236c
	jp z,pon_texto_237D		;236d   ; A = *HL; if (!*HL) a 0x237D
	push hl			;2370
	call dibuja_letra		;2371   ; dibuja_letra(A)
	ld hl,02447h		;2374   ; linea_v1
	inc (hl)			;2377   ; linea_v1 = linea_v1+1
	pop hl			;2378
	inc hl			;2379
	jp pon_texto_236B		;237a   ; HL = HL+1; a 0x236B
pon_texto_237D:
	pop iy		;237d
	pop ix		;237f
	pop bc			;2381
	pop af			;2382
	ret			;2383
pon_letra:		; La letra A
	push hl			;2384
	push bc			;2385
	push ix		;2386
	push iy		;2388
	push af			;238a
	call elige_color		;238b   ; elige_color(HL, E)
	pop af			;238e   ; Primer parametro de dibuja_letra: A
	call dibuja_letra		;238f   ; dibuja_letra(A)
	ld hl,02447h		;2392   ; linea_v1
	inc (hl)			;2395   ; linea_v1 = linea_v1+1
	pop iy		;2396
	pop ix		;2398
	pop bc			;239a
	pop hl			;239b
	ret			;239c
pon_letra_quieta:		; La letra A, sin mover el cursor
	push hl			;239d
	push bc			;239e
	push ix		;239f
	push iy		;23a1
	push af			;23a3
	call elige_color		;23a4   ; elige_color(HL, E)
	pop af			;23a7   ; Primer parametro de dibuja_letra: A
	call dibuja_letra		;23a8   ; r2 = dibuja_letra(A)
	pop iy		;23ab
	pop ix		;23ad
	pop bc			;23af
	pop hl			;23b0
	ret			;23b1
dibuja_letra:		; Lee sus 16 bytes de la VRAM 0x1D400 y la pinta punto a punto
	cp 008h		;23b2
	jp z,atras		;23b4   ; if (A == 8) -> atras
	ld h,000h		;23b7
	ld l,a			;23b9
	add hl,hl			;23ba
	add hl,hl			;23bb
	add hl,hl			;23bc
	add hl,hl			;23bd
	ld de,0d400h		;23be
	add hl,de			;23c1
	di			;23c2   ; di
	ld a,h			;23c3
	and 0c0h		;23c4
	rlca			;23c6
	rlca			;23c7
	out (099h),a		;23c8   ; out(099h, rlca(rlca(hi(0xD400+A*16)&192)))
	ld a,08eh		;23ca
	out (099h),a		;23cc   ; out(099h, 142)
	ld a,l			;23ce
	out (099h),a		;23cf   ; out(099h, (char)(0xD400+A*16))
	ld a,h			;23d1
	and 03fh		;23d2
	out (099h),a		;23d4   ; out(099h, hi(0xD400+A*16)&63)
	ld hl,02457h		;23d6   ; linea_v9
	ld b,010h		;23d9   ; HL = linea_v9; BC = (16:(char)BC)
dibuja_letra_23DB:
	in a,(098h)		;23db
	ld (hl),a			;23dd   ; *HL = in(098h)
	inc hl			;23de
	djnz dibuja_letra_23DB		;23df   ; HL = HL+1; si --B, a a 0x23DB
	ei			;23e1   ; ei
	ld de,02457h		;23e2   ; linea_v9
	ld hl,0246bh		;23e5   ; linea_v10
	ld c,010h		;23e8   ; HL = linea_v10; DE = linea_v9; C = 16
dibuja_letra_23EA:
	ld a,(de)			;23ea
	ld b,008h		;23eb   ; BC = (8:(char)BC); A = *DE
dibuja_letra_23ED:
	rlca			;23ed
	jr nc,dibuja_letra_23F8		;23ee   ; A = rlca(A); if (nc?) a 0x23F8
	push af			;23f0
	ld a,(02456h)		;23f1   ; linea_v8
	ld (hl),a			;23f4   ; *HL = linea_v8
	pop af			;23f5
	jr dibuja_letra_23FA		;23f6   ; a 0x23FA
dibuja_letra_23F8:
	ld (hl),000h		;23f8   ; *HL = 0
dibuja_letra_23FA:
	inc hl			;23fa
	djnz dibuja_letra_23ED		;23fb   ; HL = HL+1; si --B, a a 0x23ED
	inc de			;23fd
	dec c			;23fe
	jr nz,dibuja_letra_23EA		;23ff   ; DE = DE+1; BC = (hi(BC):(char)BC-1); if ((char)BC != 1) a 0x23EA
	ld a,(02448h)		;2401   ; linea_v2
	ld h,000h		;2404
	ld l,a			;2406
	add hl,hl			;2407
	add hl,hl			;2408
	add hl,hl			;2409
	ld (0244ch),hl		;240a   ; linea_v5 = linea_v2*8
	ld a,(02447h)		;240d   ; linea_v1
	ld h,000h		;2410
	ld l,a			;2412
	add hl,hl			;2413
	add hl,hl			;2414
	add hl,hl			;2415
	add hl,hl			;2416
	ld (0244ah),hl		;2417   ; linea_v4 = linea_v1*16
	ld a,(02449h)		;241a   ; linea_v3
	or 0b0h		;241d
	ld (02453h),a		;241f   ; linea_v7 = linea_v3|176
	ld a,000h		;2422
	ld (02452h),a		;2424   ; linea_v6 = 0
	ld hl,0244ah		;2427   ; linea_v4
	ld de,0246bh		;242a   ; linea_v10
	call pon_rectangulo		;242d   ; r1 = pon_rectangulo(BC)
	ret			;2430
elige_color:
	ld a,e			;2431
	ld (02456h),a		;2432   ; linea_v8 = E
	ret			;2435   ; vuelve con HL
atras:
	ld hl,02447h		;2436   ; linea_v1
	dec (hl)			;2439   ; linea_v1 = linea_v1-1
	dec (hl)			;243a   ; linea_v1 = linea_v1-1
	ret			;243b   ; vuelve con linea_v1
situa:		; El cursor en la columna HL y el renglon DE
	push af			;243c
	ld a,l			;243d
	ld (02447h),a		;243e   ; linea_v1 = L
	ld a,e			;2441
	ld (02448h),a		;2442   ; linea_v2 = E
	pop af			;2445
	ret			;2446   ; vuelve con A

; ----------------------------------------------------------------------
; DATOS linea_v1: Variable de linea
;   0x2447..0x2448  (1 bytes)
DATA_linea_v1:
	defb 000h	; 2447

; ----------------------------------------------------------------------
; DATOS linea_v2: Variable de linea
;   0x2448..0x2449  (1 bytes)
DATA_linea_v2:
	defb 000h	; 2448

; ----------------------------------------------------------------------
; DATOS linea_v3: Variable de linea
;   0x2449..0x244a  (1 bytes)
DATA_linea_v3:
	defb 000h	; 2449

; ----------------------------------------------------------------------
; DATOS linea_v4: Variable de linea
;   0x244a..0x244c  (2 bytes)
DATA_linea_v4:
	defb 000h,000h	; 244a

; ----------------------------------------------------------------------
; DATOS linea_v5: Datos de linea
;   0x244c..0x2452  (6 bytes)
DATA_linea_v5:
	defb 000h,000h,010h,000h,008h,000h	; 244c

; ----------------------------------------------------------------------
; DATOS linea_v6: Variable de linea
;   0x2452..0x2453  (1 bytes)
DATA_linea_v6:
	defb 000h	; 2452

; ----------------------------------------------------------------------
; DATOS linea_v7: Variable de linea
;   0x2453..0x2456  (3 bytes)
DATA_linea_v7:
	defb 000h,000h,000h	; 2453

; ----------------------------------------------------------------------
; DATOS linea_v8: Variable de linea
;   0x2456..0x2457  (1 bytes)
DATA_linea_v8:
	defb 000h	; 2456

; ----------------------------------------------------------------------
; DATOS linea_v9: Datos de linea
;   0x2457..0x246b  (20 bytes)
DATA_linea_v9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2457  ................
	defb 010h,000h,008h,000h	; 2467

; ----------------------------------------------------------------------
; DATOS linea_v10: Datos de linea
;   0x246b..0x24eb  (128 bytes)
DATA_linea_v10:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 246b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 247b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 248b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 249b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24db  ................

; ======================================================================
; CODIGO 0x24eb..0x270e  (547 bytes)
; ======================================================================


linea:		; De (HL, DE) a (BC, pila), del color de la pila
	ld (0270eh),hl		;24eb   ; orden_vdp_v1 = HL
	ld (02710h),de		;24ee   ; orden_vdp_v2 = DE
	ld (02712h),bc		;24f2   ; orden_vdp_v3 = BC
	ld (02716h),bc		;24f6   ; orden_vdp_v5 = BC
	ld hl,00002h		;24fa
	add hl,sp			;24fd
	ld e,(hl)			;24fe
	inc hl			;24ff
	ld d,(hl)			;2500
	ld (02714h),de		;2501   ; orden_vdp_v4 = s2
	ld (02718h),de		;2505   ; orden_vdp_v6 = s2
	inc hl			;2509
	push af			;250a
	ld a,(hl)			;250b
	ld (0271ah),a		;250c   ; orden_vdp_v7 = s4
linea_calcula:
	xor a			;250f
	ld hl,(0270eh)		;2510   ; orden_vdp_v1
	ex de,hl			;2513
	ld hl,(02712h)		;2514   ; orden_vdp_v3
	push hl			;2517
	or a			;2518
	sbc hl,de		;2519
	pop hl			;251b
	ld b,000h		;251c
	jr nc,linea_2523		;251e   ; s0 = A; HL = orden_vdp_v3; DE = orden_vdp_v1; BC = (char)BC; A = 0; if (HL >= DEu) a 0x2523
	ld b,004h		;2520
	ex de,hl			;2522   ; HL = DE; DE = HL; BC = (4:(char)BC)
linea_2523:
	or a			;2523
	sbc hl,de		;2524
	ex de,hl			;2526
	push de			;2527
	ld hl,(02710h)		;2528   ; orden_vdp_v2
	ex de,hl			;252b
	ld hl,(02714h)		;252c   ; orden_vdp_v4
	push hl			;252f
	or a			;2530
	sbc hl,de		;2531
	pop hl			;2533
	ld c,000h		;2534
	jr nc,linea_253B		;2536   ; s1 = HL-DE; HL = orden_vdp_v4; DE = orden_vdp_v2; BC = (hi(BC):0); if (HL >= DEu) a 0x253B
	ld c,008h		;2538
	ex de,hl			;253a   ; HL = DE; DE = HL; BC = (hi(BC):8)
linea_253B:
	or a			;253b
	sbc hl,de		;253c
	pop de			;253e
	push hl			;253f
	or a			;2540
	sbc hl,de		;2541
	pop hl			;2543
	push af			;2544
	jr nc,linea_2548		;2545   ; s1 = A; HL = HL-DE; DE = s1; if (HL >= DEu) a 0x2548
	ex de,hl			;2547   ; HL = DE; DE = HL
linea_2548:
	ld (0271fh),hl		;2548   ; orden_vdp_v10 = HL
	ld (02721h),de		;254b   ; orden_vdp_v11 = DE
	pop af			;254f
	ccf			;2550
	rla			;2551
	or b			;2552
	or c			;2553
	push af			;2554
	di			;2555   ; di
	call espera_orden		;2556   ; espera_orden(HL)
	ld c,099h		;2559
	ld a,024h		;255b
	out (c),a		;255d   ; out(153, 36)
	ld a,091h		;255f
	out (c),a		;2561   ; out(153, 145)
	ld c,09bh		;2563
	ld hl,(0270eh)		;2565   ; orden_vdp_v1
	out (c),l		;2568   ; out(155, orden_vdp_v1)
	out (c),h		;256a   ; out(155, hi(orden_vdp_v1))
	ld hl,(02710h)		;256c   ; orden_vdp_v2
	out (c),l		;256f   ; out(155, orden_vdp_v2)
	out (c),h		;2571   ; out(155, hi(orden_vdp_v2))
	ld hl,(02721h)		;2573   ; orden_vdp_v11
	ex de,hl			;2576
	ld hl,(0271fh)		;2577   ; orden_vdp_v10
	out (c),l		;257a   ; out(155, orden_vdp_v10)
	out (c),h		;257c   ; out(155, hi(orden_vdp_v10))
	out (c),e		;257e   ; out(155, orden_vdp_v11)
	out (c),d		;2580   ; out(155, hi(orden_vdp_v11))
	ld a,(0271ah)		;2582   ; orden_vdp_v7
	out (c),a		;2585   ; out(155, orden_vdp_v7)
	pop af			;2587
	out (c),a		;2588   ; out(155, (rla(hi(s1))|hi(BC))|(char)BC)
	ld a,(02449h)		;258a   ; linea_v3
	or 070h		;258d
	out (c),a		;258f   ; out(155, linea_v3|112)
	ld a,08fh		;2591
	out (c),a		;2593   ; out(155, 143)
	ei			;2595   ; ei
	pop af			;2596
	ret			;2597
linea_desde_la_ultima:
	push af			;2598
	ld a,c			;2599
	ld (0271ah),a		;259a   ; orden_vdp_v7 = C
	push hl			;259d
	ld hl,(02716h)		;259e   ; orden_vdp_v5
	ld (0270eh),hl		;25a1   ; orden_vdp_v1 = orden_vdp_v5
	ld hl,(02718h)		;25a4   ; orden_vdp_v6
	ld (02710h),hl		;25a7   ; orden_vdp_v2 = orden_vdp_v6
	pop hl			;25aa
	ld (02716h),hl		;25ab   ; orden_vdp_v5 = HL
	ld (02712h),hl		;25ae   ; orden_vdp_v3 = HL
	ld (02718h),de		;25b1   ; orden_vdp_v6 = DE
	ld (02714h),de		;25b5   ; orden_vdp_v4 = DE
	jp linea_calcula		;25b9   ; s0 = A; -> linea_calcula
rellena:		; El rectangulo de (HL, DE) a (BC, pila), del color de la pila
	ld (0270eh),hl		;25bc   ; orden_vdp_v1 = HL
	ld (02710h),de		;25bf   ; orden_vdp_v2 = DE
	ld (02712h),bc		;25c3   ; orden_vdp_v3 = BC
	ld hl,00002h		;25c7
	add hl,sp			;25ca
	ld e,(hl)			;25cb
	inc hl			;25cc
	ld d,(hl)			;25cd
	ld (02714h),de		;25ce   ; orden_vdp_v4 = s2
	inc hl			;25d2
	push af			;25d3
	ld a,(hl)			;25d4
	ld (0271ah),a		;25d5   ; orden_vdp_v7 = s4
	ld hl,(0270eh)		;25d8   ; orden_vdp_v1
	ex de,hl			;25db
	ld hl,(02712h)		;25dc   ; orden_vdp_v3
	push hl			;25df
	or a			;25e0
	sbc hl,de		;25e1
	pop hl			;25e3
	jr nc,rellena_25E7		;25e4   ; s0 = A; HL = orden_vdp_v3; DE = orden_vdp_v1; A = s4; if (HL >= DEu) a 0x25E7
	ex de,hl			;25e6   ; HL = DE; DE = HL
rellena_25E7:
	ld (0270eh),de		;25e7   ; orden_vdp_v1 = DE
	ld (02712h),hl		;25eb   ; orden_vdp_v3 = HL
	or a			;25ee
	sbc hl,de		;25ef
	inc hl			;25f1
	ld (0271bh),hl		;25f2   ; orden_vdp_v8 = HL-DE+1
	ex de,hl			;25f5
	push de			;25f6
	ld hl,(02710h)		;25f7   ; orden_vdp_v2
	ex de,hl			;25fa
	ld hl,(02714h)		;25fb   ; orden_vdp_v4
	push hl			;25fe
	or a			;25ff
	sbc hl,de		;2600
	pop hl			;2602
	jr nc,rellena_2606		;2603   ; s1 = HL-DE+1; HL = orden_vdp_v4; DE = orden_vdp_v2; if (HL >= DEu) a 0x2606
	ex de,hl			;2605   ; HL = DE; DE = HL
rellena_2606:
	ld (02710h),de		;2606   ; orden_vdp_v2 = DE
	ld (02714h),hl		;260a   ; orden_vdp_v4 = HL
	or a			;260d
	sbc hl,de		;260e
	inc hl			;2610   ; Primer parametro de espera_orden: HL-DE+1
	ld (0271dh),hl		;2611   ; orden_vdp_v9 = HL-DE+1
	pop de			;2614
	di			;2615   ; di
	call espera_orden		;2616   ; espera_orden(HL-DE+1)
	ld c,099h		;2619
	ld a,024h		;261b
	out (c),a		;261d   ; out(153, 36)
	ld a,091h		;261f
	out (c),a		;2621   ; out(153, 145)
	ld c,09bh		;2623
	ld hl,(0270eh)		;2625   ; orden_vdp_v1
	out (c),l		;2628   ; out(155, orden_vdp_v1)
	out (c),h		;262a   ; out(155, hi(orden_vdp_v1))
	ld hl,(02710h)		;262c   ; orden_vdp_v2
	out (c),l		;262f   ; out(155, orden_vdp_v2)
	out (c),h		;2631   ; out(155, hi(orden_vdp_v2))
	ld hl,(0271dh)		;2633   ; orden_vdp_v9
	ex de,hl			;2636
	ld hl,(0271bh)		;2637   ; orden_vdp_v8
	out (c),l		;263a   ; out(155, orden_vdp_v8)
	out (c),h		;263c   ; out(155, hi(orden_vdp_v8))
	out (c),e		;263e   ; out(155, orden_vdp_v9)
	out (c),d		;2640   ; out(155, hi(orden_vdp_v9))
	ld a,(0271ah)		;2642   ; orden_vdp_v7
	out (c),a		;2645   ; out(155, orden_vdp_v7)
	xor a			;2647
	out (c),a		;2648   ; out(155, 0)
	ld a,(02449h)		;264a   ; linea_v3
	or 080h		;264d
	out (c),a		;264f   ; out(155, linea_v3|128)
	pop af			;2651
	ei			;2652   ; ei
	ret			;2653
punto:
	push af			;2654
	ld (02716h),hl		;2655   ; orden_vdp_v5 = HL
	ld (02718h),de		;2658   ; orden_vdp_v6 = DE
	ld a,c			;265c
	ld (0271ah),a		;265d   ; orden_vdp_v7 = C
	di			;2660   ; di
	call espera_orden		;2661   ; espera_orden(HL)
	ld c,099h		;2664
	ld a,024h		;2666
	out (c),a		;2668   ; out(153, 36)
	ld a,091h		;266a
	out (c),a		;266c   ; out(153, 145)
	ld c,09bh		;266e
	ld hl,(02716h)		;2670   ; orden_vdp_v5
	out (c),l		;2673   ; out(155, orden_vdp_v5)
	out (c),h		;2675   ; out(155, hi(orden_vdp_v5))
	ld hl,(02718h)		;2677   ; orden_vdp_v6
	out (c),l		;267a   ; out(155, orden_vdp_v6)
	out (c),h		;267c   ; out(155, hi(orden_vdp_v6))
	ld c,099h		;267e
	ld a,02ch		;2680
	out (c),a		;2682   ; out(153, 44)
	ld a,091h		;2684
	out (c),a		;2686   ; out(153, 145)
	ld c,09bh		;2688
	ld a,(0271ah)		;268a   ; orden_vdp_v7
	out (c),a		;268d   ; out(155, orden_vdp_v7)
	xor a			;268f
	out (c),a		;2690   ; out(155, 0)
	ld a,(02449h)		;2692   ; linea_v3
	or 050h		;2695
	out (c),a		;2697   ; out(155, linea_v3|80)
	ei			;2699   ; ei
	pop af			;269a
	ret			;269b
punto_encima:
	push af			;269c
	ld a,(02449h)		;269d   ; linea_v3
	push af			;26a0
	ld a,003h		;26a1
	ld (02449h),a		;26a3   ; linea_v3 = 3
	call punto		;26a6   ; punto(HL, DE, C)
	pop af			;26a9
	ld (02449h),a		;26aa   ; linea_v3 = linea_v3
	pop af			;26ad
	ret			;26ae
lee_punto:
	push af			;26af
	push bc			;26b0
	di			;26b1   ; di
	call espera_orden		;26b2   ; r1 = espera_orden(HL)
	ld c,099h		;26b5
	ld a,020h		;26b7
	out (c),a		;26b9   ; out(153, 32)
	ld a,091h		;26bb
	out (c),a		;26bd   ; out(153, 145)
	ld c,09bh		;26bf
	out (c),l		;26c1   ; out(155, (char)r1)
	out (c),h		;26c3   ; out(155, hi(r1))
	out (c),e		;26c5   ; out(155, (char)DE?)
	out (c),d		;26c7   ; out(155, hi(DE?))
	ld c,099h		;26c9
	xor a			;26cb
	out (c),a		;26cc   ; out(153, 0)
	ld a,0adh		;26ce
	out (c),a		;26d0   ; out(153, 173)
	ld a,040h		;26d2
	out (c),a		;26d4   ; out(153, 64)
	ld a,0aeh		;26d6
	out (c),a		;26d8   ; out(153, 174)
	call espera_orden		;26da   ; espera_orden(r1)
	ld a,007h		;26dd   ; Primer parametro de vdp_estado_bis: 7
	call vdp_estado_bis		;26df   ; vdp_estado_bis(7)
	ld h,000h		;26e2
	ld l,a			;26e4
	xor a			;26e5   ; Primer parametro de vdp_estado_bis: 0
	call vdp_estado_bis		;26e6   ; vdp_estado_bis(0)
	ei			;26e9   ; ei
	pop bc			;26ea
	pop af			;26eb
	ret			;26ec
espera_orden:
	ld a,002h		;26ed
	out (099h),a		;26ef   ; out(099h, 2)
	ld a,08fh		;26f1
	out (099h),a		;26f3   ; out(099h, 143)
	in a,(099h)		;26f5
	and 001h		;26f7
	jr nz,espera_orden		;26f9   ; if ((in(099h)&1)) a 0x26ED
	xor a			;26fb
	out (099h),a		;26fc   ; out(099h, 0)
	ld a,08fh		;26fe
	out (099h),a		;2700   ; out(099h, 143)
	in a,(099h)		;2702
	ret			;2704   ; vuelve con HL
vdp_estado_bis:
	out (099h),a		;2705   ; out(099h, A)
	ld a,08fh		;2707
	out (099h),a		;2709   ; out(099h, 143)
	in a,(099h)		;270b
	ret			;270d   ; vuelve con in(099h)

; ----------------------------------------------------------------------
; DATOS orden_vdp_v1: Variable de orden_vdp
;   0x270e..0x2710  (2 bytes)
DATA_orden_vdp_v1:
	defb 000h,000h	; 270e

; ----------------------------------------------------------------------
; DATOS orden_vdp_v2: Variable de orden_vdp
;   0x2710..0x2712  (2 bytes)
DATA_orden_vdp_v2:
	defb 000h,000h	; 2710

; ----------------------------------------------------------------------
; DATOS orden_vdp_v3: Variable de orden_vdp
;   0x2712..0x2714  (2 bytes)
DATA_orden_vdp_v3:
	defb 000h,000h	; 2712

; ----------------------------------------------------------------------
; DATOS orden_vdp_v4: Variable de orden_vdp
;   0x2714..0x2716  (2 bytes)
DATA_orden_vdp_v4:
	defb 000h,000h	; 2714

; ----------------------------------------------------------------------
; DATOS orden_vdp_v5: Variable de orden_vdp
;   0x2716..0x2718  (2 bytes)
DATA_orden_vdp_v5:
	defb 000h,000h	; 2716

; ----------------------------------------------------------------------
; DATOS orden_vdp_v6: Variable de orden_vdp
;   0x2718..0x271a  (2 bytes)
DATA_orden_vdp_v6:
	defb 000h,000h	; 2718

; ----------------------------------------------------------------------
; DATOS orden_vdp_v7: Variable de orden_vdp
;   0x271a..0x271b  (1 bytes)
DATA_orden_vdp_v7:
	defb 000h	; 271a

; ----------------------------------------------------------------------
; DATOS orden_vdp_v8: Variable de orden_vdp
;   0x271b..0x271d  (2 bytes)
DATA_orden_vdp_v8:
	defb 002h,000h	; 271b

; ----------------------------------------------------------------------
; DATOS orden_vdp_v9: Variable de orden_vdp
;   0x271d..0x271f  (2 bytes)
DATA_orden_vdp_v9:
	defb 002h,000h	; 271d

; ----------------------------------------------------------------------
; DATOS orden_vdp_v10: Variable de orden_vdp
;   0x271f..0x2721  (2 bytes)
DATA_orden_vdp_v10:
	defb 002h,000h	; 271f

; ----------------------------------------------------------------------
; DATOS orden_vdp_v11: Variable de orden_vdp
;   0x2721..0x2723  (2 bytes)
DATA_orden_vdp_v11:
	defb 002h,000h	; 2721

; ======================================================================
; CODIGO 0x2723..0x2882  (351 bytes)
; ======================================================================


orden_vdp:		; Los 15 registros de una orden de copiar, desde HL
	di			;2723   ; di
	push bc			;2724
	call vdp_libre		;2725   ; vdp_libre()
	ld a,020h		;2728
	out (099h),a		;272a   ; out(099h, 32)
	ld a,091h		;272c
	out (099h),a		;272e   ; out(099h, 145)
	ld b,00ch		;2730
	ld c,09bh		;2732
	otir		;2734   ; otir
	ld a,02dh		;2736
	out (099h),a		;2738   ; out(099h, 45)
	ld a,091h		;273a
	out (099h),a		;273c   ; out(099h, 145)
	ld b,002h		;273e
	ld c,09bh		;2740
	otir		;2742   ; otir
	pop bc			;2744
	ei			;2745   ; ei
	ret			;2746
lee_rectangulo:		; De la pantalla a la memoria, con sus medidas delante
	di			;2747   ; di
	push bc			;2748
	call vdp_libre		;2749   ; vdp_libre()
	ld a,020h		;274c
	out (099h),a		;274e   ; out(099h, 32)
	ld a,091h		;2750
	out (099h),a		;2752   ; out(099h, 145)
	ld b,004h		;2754
	ld c,09bh		;2756
	otir		;2758   ; otir
	ld a,028h		;275a
	out (099h),a		;275c   ; out(099h, 40)
	ld a,091h		;275e
	out (099h),a		;2760   ; out(099h, 145)
	ld b,004h		;2762
	otir		;2764   ; otir
	ld a,007h		;2766   ; Primer parametro de vdp_estado: 7
	call vdp_estado		;2768   ; vdp_estado(7)
	ld a,02dh		;276b
	out (099h),a		;276d   ; out(099h, 45)
	ld a,091h		;276f
	out (099h),a		;2771   ; out(099h, 145)
	ld b,002h		;2773
	otir		;2775   ; otir
	ex de,hl			;2777   ; s0 = BC
lee_rectangulo_2778:
	ld a,002h		;2778   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;277a   ; r3 = vdp_estado(2)
	ld e,a			;277d
	bit 7,a		;277e   ; bit 7,a
	jr z,lee_rectangulo_2789		;2780   ; E = (char)r3; if (z?) a 0x2789
	ld a,007h		;2782   ; Primer parametro de vdp_estado: 7
	call vdp_estado		;2784   ; vdp_estado(7)
	ld (hl),a			;2787   ; *r4 = (char)r4
	inc hl			;2788   ; E = (char)DE?
lee_rectangulo_2789:
	bit 0,e		;2789   ; bit 0,e
	jr nz,lee_rectangulo_2778		;278b   ; if (nz?) a 0x2778
	ld a,000h		;278d   ; Primer parametro de vdp_estado: 0
	call vdp_estado		;278f   ; r5 = vdp_estado(0, s0)
	pop bc			;2792   ; Fuera de la pila: un parametro
	ei			;2793   ; ei
	ret			;2794
pon_rectangulo:		; De la memoria DE a la pantalla, con la orden de HL
	di			;2795   ; di
	push bc			;2796
	call vdp_libre		;2797   ; vdp_libre()
	ld a,024h		;279a
	out (099h),a		;279c   ; out(099h, 36)
	ld a,091h		;279e
	out (099h),a		;27a0   ; out(099h, 145)
	ld b,008h		;27a2
	ld c,09bh		;27a4
	otir		;27a6   ; otir
	ld a,(de)			;27a8
	out (c),a		;27a9   ; out(155, *DE?)
	ld b,002h		;27ab
	otir		;27ad   ; otir
	ex de,hl			;27af
	inc hl			;27b0
	ld c,099h		;27b1   ; s0 = BC
pon_rectangulo_27B3:
	ld a,002h		;27b3   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;27b5   ; r2 = vdp_estado(2)
	bit 0,a		;27b8   ; bit 0,a
	jr z,pon_rectangulo_27C8		;27ba   ; HL = r2; A = (char)r2; if (z?) a 0x27C8
	bit 7,a		;27bc   ; bit 7,a
	jr z,pon_rectangulo_27B3		;27be   ; if (z?) a 0x27B3
	outi		;27c0   ; outi
	ld a,0ach		;27c2
	out (099h),a		;27c4   ; out(099h, 172)
	jr pon_rectangulo_27B3		;27c6   ; a 0x27B3
pon_rectangulo_27C8:
	ld a,000h		;27c8   ; Primer parametro de vdp_estado: 0
	call vdp_estado		;27ca   ; r3 = vdp_estado(0, s0)
	pop bc			;27cd   ; Fuera de la pila: un parametro
	ei			;27ce   ; ei
	ret			;27cf
vdp_estado:		; El registro de estado A
	out (099h),a		;27d0   ; out(099h, A)
	ld a,08fh		;27d2
	out (099h),a		;27d4   ; out(099h, 143)
	in a,(099h)		;27d6
	ret			;27d8   ; vuelve con HL
vdp_libre:		; Espera a que acabe la orden anterior
	ld a,002h		;27d9   ; Primer parametro de vdp_estado: 2
	call vdp_estado		;27db   ; r1 = vdp_estado(2)
	and 001h		;27de
	jr nz,vdp_libre		;27e0   ; if (((char)r1&1)) a 0x27D9
	xor a			;27e2   ; Primer parametro de vdp_estado: 0
	call vdp_estado		;27e3   ; r2 = vdp_estado(0)
	ret			;27e6   ; vuelve con r2
vdp_paleta_0:
	di			;27e7   ; di
	call vdp_libre		;27e8   ; vdp_libre()
	ld a,03fh		;27eb
	out (099h),a		;27ed   ; out(099h, 63)
	ld a,082h		;27ef
	out (099h),a		;27f1   ; out(099h, 130)
	ei			;27f3   ; ei
	ret			;27f4
nada:
	ret			;27f5
lee_tecla:		; Una tecla, o 0: 1 derecha, 2 izquierda, 3 arriba, 4 abajo. Pinta el cursor
	push bc			;27f6
	push de			;27f7
	push ix		;27f8
	push iy		;27fa
	ld a,l			;27fc
	ld (02882h),a		;27fd   ; vacia_teclado_v1 = L
	ld e,0ffh		;2800
	ld c,006h		;2802
	call 00005h		;2804   ; r1 = f0005()
	or a			;2807
	jp z,lee_tecla_2840		;2808   ; s0 = BC; s1 = DE; s2 = ix; s3 = iy; HL = r1; A = (char)r1; if (!(char)HL) a 0x2840
	cp 0feh		;280b
	jp z,lee_tecla_2857		;280d   ; if (A == 254) a 0x2857
	cp 01ch		;2810
	jr z,lee_tecla_2826		;2812   ; if (A == 28) a 0x2826
	cp 01dh		;2814
	jr z,lee_tecla_2822		;2816   ; if (A == 29) a 0x2822
	cp 01eh		;2818
	jr z,lee_tecla_282A		;281a   ; if (A == 30) a 0x282A
	cp 01fh		;281c
	jr z,lee_tecla_282E		;281e   ; if (A == 31) a 0x282E
	jr lee_tecla_2830		;2820   ; a 0x2830
lee_tecla_2822:
	ld a,001h		;2822
	jr lee_tecla_2830		;2824   ; a 0x2830
lee_tecla_2826:
	ld a,002h		;2826
	jr lee_tecla_2830		;2828   ; a 0x2830
lee_tecla_282A:
	ld a,003h		;282a
	jr lee_tecla_2830		;282c   ; a 0x2830
lee_tecla_282E:
	ld a,004h		;282e
lee_tecla_2830:
	push af			;2830
	ld a,020h		;2831
	ld e,000h		;2833   ; Segundo parametro de pon_letra_quieta: 0
	call pon_letra_quieta		;2835   ; pon_letra_quieta(HL, 0)
	pop af			;2838
lee_tecla_2839:
	pop iy		;2839
	pop ix		;283b
	pop de			;283d
	pop bc			;283e
	ret			;283f   ; vuelve con A
lee_tecla_2840:
	ld a,(02882h)		;2840   ; vacia_teclado_v1
	ld e,a			;2843   ; Segundo parametro de pon_letra_quieta: vacia_teclado_v1
	ld a,(02883h)		;2844   ; vacia_teclado_v2
	call pon_letra_quieta		;2847   ; pon_letra_quieta(HL, vacia_teclado_v1)
	ld a,(02883h)		;284a   ; vacia_teclado_v2
	inc a			;284d
	and 003h		;284e
	ld (02883h),a		;2850   ; vacia_teclado_v2 = (vacia_teclado_v2+1)&3
	ld a,000h		;2853
	jr lee_tecla_2839		;2855   ; A = 0; a 0x2839
lee_tecla_2857:
	ld a,(0fcach)		;2857
	and a			;285a
	jr z,lee_tecla_286B		;285b   ; if (![FCAC]) a 0x286B
	xor a			;285d
	ld (0fcach),a		;285e   ; [FCAC] = 0
	ld a,(0fafch)		;2861
	or 001h		;2864
	ld (0fafch),a		;2866   ; [FAFC] = [FAFC]|1
	jr lee_tecla_287F		;2869   ; a 0x287F
lee_tecla_286B:
	ld a,(0fafch)		;286b
	bit 0,a		;286e   ; bit 0,a
	jr z,lee_tecla_287F		;2870   ; if (z?) a 0x287F
	ld a,001h		;2872
	ld (0fcach),a		;2874   ; [FCAC] = 1
	ld a,(0fafch)		;2877
	and 0feh		;287a
	ld (0fafch),a		;287c   ; [FAFC] = [FAFC]&254
lee_tecla_287F:
	xor a			;287f
	jr lee_tecla_2839		;2880   ; A = 0; a 0x2839

; ----------------------------------------------------------------------
; DATOS vacia_teclado_v1: Variable de vacia_teclado
;   0x2882..0x2883  (1 bytes)
DATA_vacia_teclado_v1:
	defb 000h	; 2882

; ----------------------------------------------------------------------
; DATOS vacia_teclado_v2: Variable de vacia_teclado
;   0x2883..0x2884  (1 bytes)
DATA_vacia_teclado_v2:
	defb 000h	; 2883

; ======================================================================
; CODIGO 0x2884..0x28b1  (45 bytes)
; ======================================================================


vacia_teclado:
	push hl			;2884
	ld iy,(0fcc0h)		;2885
	ld ix,00156h		;2889
	call 0001ch		;288d   ; BIOS CALSLT - Executes inter-slot call | r1 = f001C()
	pop hl			;2890
	ret			;2891
quita_teclas_de_funcion:		; Las deja vacias, menos F10, que da 0xFE y cambia de letras
	push af			;2892
	push bc			;2893
	push de			;2894
	push hl			;2895
	xor a			;2896
	ld (0f3dbh),a		;2897   ; [F3DB] = 0
	ld hl,0f87fh		;289a
	ld de,00010h		;289d
	ld b,009h		;28a0
	xor a			;28a2   ; s0 = A; s1 = BC; s2 = DE; s3 = HL; HL = 0xF87F; DE = 16; BC = (9:(char)BC); A = 0
quita_teclas_de_funcion_28A3:
	ld (hl),a			;28a3   ; *HL = A
	add hl,de			;28a4
	djnz quita_teclas_de_funcion_28A3		;28a5   ; HL = HL+DE; si --B, a a 0x28A3
	ld (hl),0feh		;28a7
	inc hl			;28a9
	ld (hl),000h		;28aa   ; *(int*)HL = 254
	pop hl			;28ac
	pop de			;28ad
	pop bc			;28ae
	pop af			;28af
	ret			;28b0

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v1: Datos de devuelve_letra
;   0x28b1..0x29b1  (256 bytes)
DATA_devuelve_letra_v1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28f1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2901  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2911  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2921  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2931  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2941  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2951  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2961  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2971  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2981  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2991  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29a1  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v2: Variable de devuelve_letra
;   0x29b1..0x29b2  (1 bytes)
DATA_devuelve_letra_v2:
	defb 000h	; 29b1

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v3: Datos de devuelve_letra
;   0x29b2..0x29d0  (30 bytes)
DATA_devuelve_letra_v3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29c2  ..............

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v4: Datos de devuelve_letra
;   0x29d0..0x29ee  (30 bytes)
DATA_devuelve_letra_v4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29e0  ..............

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v5: Variable de devuelve_letra
;   0x29ee..0x29f1  (3 bytes)
DATA_devuelve_letra_v5:
	defb 000h,000h,000h	; 29ee

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v6: Variable de devuelve_letra
;   0x29f1..0x29f2  (1 bytes)
DATA_devuelve_letra_v6:
	defb 000h	; 29f1

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v7: Variable de devuelve_letra
;   0x29f2..0x29f4  (2 bytes)
DATA_devuelve_letra_v7:
	defb 000h,000h	; 29f2

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v8: Variable de devuelve_letra
;   0x29f4..0x29f6  (2 bytes)
DATA_devuelve_letra_v8:
	defb 000h,000h	; 29f4

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v9: Datos de devuelve_letra
;   0x29f6..0x2a0a  (20 bytes)
DATA_devuelve_letra_v9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29f6  ................
	defb 000h,000h,000h,000h	; 2a06

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v10: Variable de devuelve_letra
;   0x2a0a..0x2a0c  (2 bytes)
DATA_devuelve_letra_v10:
	defb 000h,000h	; 2a0a

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v11: Datos de devuelve_letra
;   0x2a0c..0x2b0c  (256 bytes)
DATA_devuelve_letra_v11:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2aac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2abc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2acc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2adc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2aec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2afc  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v12: Datos de devuelve_letra
;   0x2b0c..0x2b8c  (128 bytes)
DATA_devuelve_letra_v12:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b7c  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v13: Variable de devuelve_letra
;   0x2b8c..0x2b8d  (1 bytes)
DATA_devuelve_letra_v13:
	defb 000h	; 2b8c

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v14: Variable de devuelve_letra
;   0x2b8d..0x2b8e  (1 bytes)
DATA_devuelve_letra_v14:
	defb 000h	; 2b8d

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v15: Variable de devuelve_letra
;   0x2b8e..0x2b90  (2 bytes)
DATA_devuelve_letra_v15:
	defb 000h,000h	; 2b8e

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v16: Datos de devuelve_letra
;   0x2b90..0x2bd0  (64 bytes)
DATA_devuelve_letra_v16:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ba0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bc0  ................

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v17: Variable de devuelve_letra
;   0x2bd0..0x2bd2  (2 bytes)
DATA_devuelve_letra_v17:
	defb 000h,000h	; 2bd0

; ----------------------------------------------------------------------
; DATOS devuelve_letra_v18: Variable de devuelve_letra
;   0x2bd2..0x2bd4  (2 bytes)
DATA_devuelve_letra_v18:
	defb 0eeh,029h	; 2bd2

; ======================================================================
; CODIGO 0x2bd4..0x2d2b  (343 bytes)
; ======================================================================


devuelve_letra:		; De la biblioteca de MSX-C: lee la linea de ordenes
	ld hl,(02bd2h)		;2bd4   ; devuelve_letra_v18
	ld (hl),a			;2bd7   ; *devuelve_letra_v18 = A
	inc hl			;2bd8
	ld (02bd2h),hl		;2bd9   ; devuelve_letra_v18++
	ret			;2bdc
lee_letra_de_la_linea:
	ld de,029eeh		;2bdd   ; devuelve_letra_v5
	ld hl,(02bd2h)		;2be0   ; devuelve_letra_v18
	ld a,e			;2be3
	sub l			;2be4
	ld a,d			;2be5
	sbc a,h			;2be6
	jp nc,lee_letra_de_la_linea_2BF3		;2be7   ; if (devuelve_letra_v18 <= devuelve_letra_v5) a 0x2BF3
	ld hl,(02bd2h)		;2bea   ; devuelve_letra_v18
	dec hl			;2bed
	ld (02bd2h),hl		;2bee   ; devuelve_letra_v18--
	ld a,(hl)			;2bf1
	ret			;2bf2   ; vuelve con *(devuelve_letra_v18-1)
lee_letra_de_la_linea_2BF3:
	ld hl,(02bd0h)		;2bf3   ; devuelve_letra_v17
	ld a,l			;2bf6
	or h			;2bf7
	jp nz,lee_letra_de_la_linea_2C14		;2bf8   ; if (devuelve_letra_v17 != 0) a 0x2C14
	ld e,03eh		;2bfb
	ld a,002h		;2bfd   ; Funcion de MSX-DOS: 2
	call bdos		;2bff   ; bdos(2)
	ld de,000ffh		;2c02   ; Segundo parametro de lee_del_teclado: 255
	ld hl,028b1h		;2c05   ; Primer parametro de lee_del_teclado: devuelve_letra_v1
	ld (02bd0h),hl		;2c08   ; devuelve_letra_v17 = devuelve_letra_v1
	call lee_del_teclado		;2c0b   ; lee_del_teclado(devuelve_letra_v1, 255)
	ld de,028b1h		;2c0e   ; devuelve_letra_v1
	add hl,de			;2c11
	ld (hl),000h		;2c12   ; devuelve_letra_v1[r2] = 0
lee_letra_de_la_linea_2C14:
	ld hl,(02bd0h)		;2c14   ; devuelve_letra_v17
	ld a,(hl)			;2c17
	inc hl			;2c18
	ld (02bd0h),hl		;2c19   ; devuelve_letra_v17++
	cp 00dh		;2c1c
	jp z,lee_letra_de_la_linea_2C14		;2c1e   ; A = *devuelve_letra_v17; if (*devuelve_letra_v17 == 13) a 0x2C14
	or a			;2c21
	jp z,lee_letra_de_la_linea_2C28		;2c22   ; if (!A) a 0x2C28
	cp 00ah		;2c25
	ret nz			;2c27   ; if (A != 10) vuelve con A
lee_letra_de_la_linea_2C28:
	ld a,00ah		;2c28
	ld hl,00000h		;2c2a
	ld (02bd0h),hl		;2c2d   ; devuelve_letra_v17 = 0
	ret			;2c30   ; vuelve con 10
salta_blancos:
	call lee_letra_de_la_linea		;2c31   ; r1 = lee_letra_de_la_linea()
	cp 020h		;2c34
	jp z,salta_blancos		;2c36   ; A = r1; if (r1 == 32) a 0x2C31
	cp 009h		;2c39
	jp z,salta_blancos		;2c3b   ; if (A == 9) a 0x2C31
	ret			;2c3e   ; vuelve con A
lee_palabra:
	push hl			;2c3f
	ld (029f2h),hl		;2c40   ; devuelve_letra_v7 = HL
	call salta_blancos		;2c43   ; r1 = salta_blancos()
	ld l,a			;2c46
	xor a			;2c47
	ld (029f1h),a		;2c48   ; devuelve_letra_v6 = 0; s0 = HL; L = r1
lee_palabra_2C4B:
	ld a,(029f1h)		;2c4b   ; devuelve_letra_v6
	or a			;2c4e
	jp nz,lee_palabra_2C64		;2c4f   ; if (devuelve_letra_v6) a 0x2C64
	ld a,l			;2c52
	cp 020h		;2c53
	jp z,lee_palabra_2D04		;2c55   ; if ((char)HL == 32) a 0x2D04
	ld a,l			;2c58
	cp 009h		;2c59
	jp z,lee_palabra_2D04		;2c5b   ; if ((char)HL == 9) a 0x2D04
	ld a,l			;2c5e
	cp 00ah		;2c5f
	jp z,lee_palabra_2D04		;2c61   ; if ((char)HL == 10) a 0x2D04
lee_palabra_2C64:
	ld a,l			;2c64
	cp 022h		;2c65
	jp nz,lee_palabra_2C7D		;2c67   ; if ((char)HL != 34'"') a 0x2C7D
	ld a,(029f1h)		;2c6a   ; devuelve_letra_v6
	or a			;2c6d
	jp nz,lee_palabra_2C76		;2c6e   ; if (devuelve_letra_v6) a 0x2C76
	ld a,001h		;2c71
	jp lee_palabra_2C77		;2c73   ; A = 1; a 0x2C77
lee_palabra_2C76:
	xor a			;2c76   ; A = 0
lee_palabra_2C77:
	ld (029f1h),a		;2c77   ; devuelve_letra_v6 = A
	jp lee_palabra_2CFD		;2c7a   ; a 0x2CFD
lee_palabra_2C7D:
	ld a,l			;2c7d
	cp 027h		;2c7e
	jp nz,lee_palabra_2C98		;2c80   ; if ((char)HL != 39''') a 0x2C98
lee_palabra_2C83:
	call lee_letra_de_la_linea		;2c83   ; r2 = lee_letra_de_la_linea()
	ld l,a			;2c86
	cp 027h		;2c87
	jp z,lee_palabra_2CFD		;2c89   ; L = r2; if (r2 == 39''') a 0x2CFD
	ld a,l			;2c8c
	ld hl,(029f2h)		;2c8d   ; devuelve_letra_v7
	ld (hl),a			;2c90   ; *devuelve_letra_v7 = (char)HL
	inc hl			;2c91
	ld (029f2h),hl		;2c92   ; devuelve_letra_v7++
	jp lee_palabra_2C83		;2c95   ; a 0x2C83
lee_palabra_2C98:
	ld a,l			;2c98
	cp 05ch		;2c99
	jp nz,lee_palabra_2CCD		;2c9b   ; if ((char)HL != 92'\') a 0x2CCD
	call lee_letra_de_la_linea		;2c9e   ; r3 = lee_letra_de_la_linea()
	ld l,a			;2ca1
	cp 00ah		;2ca2
	jp z,lee_palabra_2CFD		;2ca4   ; L = r3; if (r3 == 10) a 0x2CFD
	ld a,l			;2ca7
	or 020h		;2ca8
	cp 06eh		;2caa
	jp nz,lee_palabra_2CB4		;2cac   ; if (((char)HL|32) != 110'n') a 0x2CB4
	ld a,00ah		;2caf
	jp lee_palabra_2CC2		;2cb1   ; A = 10; a 0x2CC2
lee_palabra_2CB4:
	ld a,l			;2cb4
	or 020h		;2cb5
	cp 074h		;2cb7
	jp nz,lee_palabra_2CC1		;2cb9   ; if (((char)HL|32) != 116't') a 0x2CC1
	ld a,009h		;2cbc
	jp lee_palabra_2CC2		;2cbe   ; A = 9; a 0x2CC2
lee_palabra_2CC1:
	ld a,l			;2cc1   ; A = (char)HL
lee_palabra_2CC2:
	ld hl,(029f2h)		;2cc2   ; devuelve_letra_v7
	ld (hl),a			;2cc5   ; *devuelve_letra_v7 = A
	inc hl			;2cc6
	ld (029f2h),hl		;2cc7   ; devuelve_letra_v7++
	jp lee_palabra_2CFD		;2cca   ; a 0x2CFD
lee_palabra_2CCD:
	ld a,(029f1h)		;2ccd   ; devuelve_letra_v6
	or a			;2cd0
	jp nz,lee_palabra_2CF4		;2cd1   ; if (devuelve_letra_v6) a 0x2CF4
	ld a,l			;2cd4
	cp 02ah		;2cd5
	jp z,lee_palabra_2CE6		;2cd7   ; if ((char)HL == 42'*') a 0x2CE6
	ld a,l			;2cda
	cp 03fh		;2cdb
	jp z,lee_palabra_2CE6		;2cdd   ; if ((char)HL == 63'?') a 0x2CE6
	ld a,l			;2ce0
	cp 05bh		;2ce1
	jp nz,lee_palabra_2CF4		;2ce3   ; if ((char)HL != 91'[') a 0x2CF4
lee_palabra_2CE6:
	ld a,l			;2ce6
	or 080h		;2ce7
	ld hl,(029f2h)		;2ce9   ; devuelve_letra_v7
	ld (hl),a			;2cec   ; *devuelve_letra_v7 = (char)HL|128
	inc hl			;2ced
	ld (029f2h),hl		;2cee   ; devuelve_letra_v7++
	jp lee_palabra_2CFD		;2cf1   ; a 0x2CFD
lee_palabra_2CF4:
	ld a,l			;2cf4
	ld hl,(029f2h)		;2cf5   ; devuelve_letra_v7
	ld (hl),a			;2cf8   ; *devuelve_letra_v7 = (char)HL
	inc hl			;2cf9
	ld (029f2h),hl		;2cfa   ; devuelve_letra_v7++
lee_palabra_2CFD:
	call lee_letra_de_la_linea		;2cfd   ; r4 = lee_letra_de_la_linea()
	ld l,a			;2d00
	jp lee_palabra_2C4B		;2d01   ; L = r4; a 0x2C4B
lee_palabra_2D04:
	ld a,l			;2d04   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;2d05   ; r5 = devuelve_letra((char)HL)
	ld hl,(029f2h)		;2d08   ; devuelve_letra_v7
	ld (hl),000h		;2d0b   ; *devuelve_letra_v7 = 0
	pop hl			;2d0d
	ret			;2d0e
sin_unidad:
	ld (029f4h),hl		;2d0f   ; devuelve_letra_v8 = HL
	ld a,(hl)			;2d12
	or a			;2d13
	jp z,sin_unidad_2D27		;2d14   ; if (!*HL) a 0x2D27
	ld hl,(029f4h)		;2d17   ; devuelve_letra_v8
	inc hl			;2d1a
	ld a,(hl)			;2d1b
	cp 03ah		;2d1c
	jp nz,sin_unidad_2D27		;2d1e   ; if (*(devuelve_letra_v8+1) != 58':') a 0x2D27
	ld hl,(029f4h)		;2d21   ; devuelve_letra_v8
	inc hl			;2d24
	inc hl			;2d25
	ret			;2d26   ; vuelve con devuelve_letra_v8+2
sin_unidad_2D27:
	ld hl,(029f4h)		;2d27   ; devuelve_letra_v8
	ret			;2d2a   ; vuelve con devuelve_letra_v8

; ----------------------------------------------------------------------
; DATOS txt_2D2B: "<"
;   0x2d2b..0x2d2d  (2 bytes)
DATA_txt_2D2B:
	defb 03ch,000h	; 2d2b

; ----------------------------------------------------------------------
; DATOS _exit_v1: Datos de _exit
;   0x2d2d..0x2d35  (8 bytes)
DATA__exit_v1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 2d2d  ........

; ======================================================================
; CODIGO 0x2d35..0x2e07  (210 bytes)
; ======================================================================


_exit:		; exit() de MSX-C, con las tuberias de la linea de ordenes
	push hl			;2d35
	call cierra_todo		;2d36   ; cierra_todo()
	ld bc,00000h		;2d39   ; s0 = HL; BC = 0
_exit_2D3C:
	ld a,c			;2d3c
	sub 020h		;2d3d
	ld a,b			;2d3f
	sbc a,000h		;2d40
	jp nc,_exit_2D68		;2d42   ; if (BC >= 32) a 0x2D68
	push bc			;2d45
	ld l,c			;2d46
	ld h,b			;2d47
	add hl,hl			;2d48
	ld de,02b90h		;2d49   ; devuelve_letra_v16
	add hl,de			;2d4c
	ld a,(hl)			;2d4d
	inc hl			;2d4e
	or (hl)			;2d4f
	jp z,_exit_2D63		;2d50   ; s1 = BC; DE = devuelve_letra_v16; if (devuelve_letra_v16[BC] == 0) a 0x2D63
	ld hl,_exit_2D63		;2d53
	push hl			;2d56
	ld l,c			;2d57
	ld h,b			;2d58
	add hl,hl			;2d59
	ld de,02b90h		;2d5a   ; devuelve_letra_v16
	add hl,de			;2d5d
	ld e,(hl)			;2d5e
	inc hl			;2d5f
	ld d,(hl)			;2d60
	push de			;2d61
	ret			;2d62
_exit_2D63:
	pop bc			;2d63
	inc bc			;2d64
	jp _exit_2D3C		;2d65   ; BC = s1+1; a 0x2D3C
_exit_2D68:
	pop hl			;2d68
	ld a,l			;2d69
	or h			;2d6a
	jp z,_exit_2D77		;2d6b   ; if (s0 == 0) a 0x2D77
	ld hl,02e09h		;2d6e   ; Primer parametro de unlink: txt_2E09
	call unlink		;2d71   ; r2 = unlink(txt_2E09, DE)
	jp _exit_2E03		;2d74   ; a 0x2E03
_exit_2D77:
	ld hl,(02bd0h)		;2d77   ; HL = devuelve_letra_v17
_exit_2D7A:
	ld a,(hl)			;2d7a
	or a			;2d7b
	jp z,_exit_2D8F		;2d7c   ; if (!*HL) a 0x2D8F
	ld a,(hl)			;2d7f
	cp 00dh		;2d80
	jp z,_exit_2D8F		;2d82   ; if (*HL == 13) a 0x2D8F
	ld a,(hl)			;2d85
	cp 00ah		;2d86
	jp z,_exit_2D8F		;2d88   ; if (*HL == 10) a 0x2D8F
	inc hl			;2d8b
	jp _exit_2D7A		;2d8c   ; HL = HL+1; a 0x2D7A
_exit_2D8F:
	xor a			;2d8f
	ld (hl),a			;2d90   ; *HL = 0
	ld hl,029b2h		;2d91   ; Primer parametro de sin_unidad: devuelve_letra_v3
	call sin_unidad		;2d94   ; r3 = sin_unidad(devuelve_letra_v3)
	ld a,(hl)			;2d97
	cp 07ch		;2d98
	jp nz,_exit_2DA3		;2d9a   ; if (*r3 != 124'|') a 0x2DA3
	ld hl,029b2h		;2d9d   ; Primer parametro de unlink: devuelve_letra_v3
	call unlink		;2da0   ; unlink(devuelve_letra_v3, DE)
_exit_2DA3:
	ld a,(029b1h)		;2da3   ; devuelve_letra_v2
	cp 03bh		;2da6
	jp nz,_exit_2DC3		;2da8   ; if (devuelve_letra_v2 != 59';') a 0x2DC3
	ld hl,029f6h		;2dab   ; Primer parametro de lee_palabra: devuelve_letra_v9
	call lee_palabra		;2dae   ; lee_palabra(devuelve_letra_v9)
	ld hl,00000h		;2db1
	push hl			;2db4   ; Tercer parametro de execl: 0
	ld hl,(02bd0h)		;2db5   ; devuelve_letra_v17
	push hl			;2db8   ; Segundo parametro de execl: devuelve_letra_v17
	ld hl,029f6h		;2db9   ; devuelve_letra_v9
	push hl			;2dbc   ; Primer parametro de execl: devuelve_letra_v9
	call execl		;2dbd   ; execl(devuelve_letra_v9, devuelve_letra_v17, 0)
	pop bc			;2dc0   ; Fuera de la pila: un parametro
	pop bc			;2dc1   ; Fuera de la pila: un parametro
	pop bc			;2dc2   ; Fuera de la pila: un parametro
_exit_2DC3:
	ld a,(029b1h)		;2dc3   ; devuelve_letra_v2
	cp 07ch		;2dc6
	jp nz,_exit_2E03		;2dc8   ; if (devuelve_letra_v2 != 124'|') a 0x2E03
	ld hl,029f6h		;2dcb   ; Primer parametro de lee_palabra: devuelve_letra_v9
	call lee_palabra		;2dce   ; lee_palabra(devuelve_letra_v9)
	ld de,02e07h		;2dd1   ; Segundo parametro de rename: txt_2E07
	ld hl,029d0h		;2dd4   ; Primer parametro de rename: devuelve_letra_v4
	call rename		;2dd7   ; rename(devuelve_letra_v4, txt_2E07)
	ld hl,029d0h		;2dda   ; Primer parametro de sin_unidad: devuelve_letra_v4
	call sin_unidad		;2ddd   ; sin_unidad(devuelve_letra_v4)
	inc hl			;2de0
	ld (hl),000h		;2de1   ; *(r9+1) = 0
	ld de,029d0h		;2de3   ; De donde: devuelve_letra_v4
	ld hl,02d2ch		;2de6   ; A donde: v2D2C
	call strcpy		;2de9   ; strcpy(v2D2C, devuelve_letra_v4)
	ld hl,00000h		;2dec
	push hl			;2def   ; Cuarto parametro de execl: 0
	ld hl,(02bd0h)		;2df0   ; devuelve_letra_v17
	push hl			;2df3   ; Tercer parametro de execl: devuelve_letra_v17
	ld hl,02d2bh		;2df4   ; txt_2D2B
	push hl			;2df7   ; Segundo parametro de execl: txt_2D2B
	ld hl,029f6h		;2df8   ; devuelve_letra_v9
	push hl			;2dfb   ; Primer parametro de execl: devuelve_letra_v9
	call execl		;2dfc   ; execl(devuelve_letra_v9, txt_2D2B, devuelve_letra_v17, 0)
	pop bc			;2dff   ; Fuera de la pila: un parametro
	pop bc			;2e00   ; Fuera de la pila: un parametro
	pop bc			;2e01   ; Fuera de la pila: un parametro
	pop bc			;2e02   ; Fuera de la pila: un parametro
_exit_2E03:
	xor a			;2e03
	jp bdos		;2e04   ; vuelve con bdos(0)

; ----------------------------------------------------------------------
; DATOS txt_2E07: "|"
;   0x2e07..0x2e09  (2 bytes)
DATA_txt_2E07:
	defb 07ch,000h	; 2e07

; ----------------------------------------------------------------------
; DATOS txt_2E09: "a:$$$.sub"
;   0x2e09..0x2e13  (10 bytes)
DATA_txt_2E09:
	defb 061h,03ah,024h,024h,024h,02eh,073h,075h,062h,000h	; 2e09  a:$$$.sub.

; ======================================================================
; CODIGO 0x2e13..0x2e4e  (59 bytes)
; ======================================================================


aborta:
	ld hl,00001h		;2e13
	jp _exit		;2e16   ; vuelve con _exit(1)
al_acabar:
	ld (02a0ah),hl		;2e19   ; devuelve_letra_v10 = HL
	ld bc,00000h		;2e1c   ; BC = 0
al_acabar_2E1F:
	ld a,c			;2e1f
	sub 020h		;2e20
	ld a,b			;2e22
	sbc a,000h		;2e23
	jp nc,al_acabar_2E4A		;2e25   ; if (BC >= 32) a 0x2E4A
	ld l,c			;2e28
	ld h,b			;2e29
	add hl,hl			;2e2a
	ld de,02b90h		;2e2b   ; devuelve_letra_v16
	add hl,de			;2e2e
	ld a,(hl)			;2e2f
	inc hl			;2e30
	or (hl)			;2e31
	jp nz,al_acabar_2E46		;2e32   ; if (devuelve_letra_v16[BC] != 0) a 0x2E46
	ld hl,(02a0ah)		;2e35   ; devuelve_letra_v10
	push hl			;2e38
	ld l,c			;2e39
	ld h,b			;2e3a
	add hl,hl			;2e3b
	ld de,02b90h		;2e3c   ; devuelve_letra_v16
	add hl,de			;2e3f
	pop de			;2e40
	ld (hl),e			;2e41
	inc hl			;2e42
	ld (hl),d			;2e43   ; devuelve_letra_v16[BC] = devuelve_letra_v10
	ex de,hl			;2e44
	ret			;2e45
al_acabar_2E46:
	inc bc			;2e46
	jp al_acabar_2E1F		;2e47   ; BC = BC+1; a 0x2E1F
al_acabar_2E4A:
	ld hl,00000h		;2e4a
	ret			;2e4d

; ----------------------------------------------------------------------
; DATOS txt_2E4E: "_:|out"
;   0x2e4e..0x2e55  (7 bytes)
DATA_txt_2E4E:
	defb 05fh,03ah,07ch,06fh,075h,074h,000h	; 2e4e

; ======================================================================
; CODIGO 0x2e55..0x2fc4  (367 bytes)
; ======================================================================


_main:		; Prepara argc y argv, abre la entrada y la salida y llama a principal
	push hl			;2e55
	ld de,03003h		;2e56   ; De donde: txt_3003
	ld hl,029b2h		;2e59   ; A donde: devuelve_letra_v3
	call strcpy		;2e5c   ; r1 = strcpy(devuelve_letra_v3, txt_3003)
	ex de,hl			;2e5f
	ld hl,029d0h		;2e60   ; A donde: devuelve_letra_v4
	call strcpy		;2e63   ; strcpy(devuelve_letra_v4, r1)
	ld bc,04869h		;2e66   ; Tercer parametro de freopen: free_v5
	ld de,03001h		;2e69   ; Segundo parametro de freopen: txt_3001
	ld hl,029d0h		;2e6c   ; Primer parametro de freopen: devuelve_letra_v4
	call freopen		;2e6f   ; r3 = freopen(devuelve_letra_v4, txt_3001, free_v5)
	ld a,l			;2e72
	or h			;2e73
	jp nz,_main_2E81		;2e74   ; s0 = HL; if (r3 != 0) a 0x2E81
	ld hl,02feeh		;2e77   ; Primer parametro de mensaje_de_error: txt_2FEE
	call mensaje_de_error		;2e7a   ; mensaje_de_error(txt_2FEE)
	xor a			;2e7d   ; Funcion de MSX-DOS: 0
	call bdos		;2e7e   ; bdos(0)
_main_2E81:
	ld a,077h		;2e81
	ld (02b8ch),a		;2e83   ; devuelve_letra_v13 = 119
	xor a			;2e86
	ld (02b8dh),a		;2e87   ; devuelve_letra_v14 = 0
	ld hl,00000h		;2e8a
	ld (02b8eh),hl		;2e8d   ; devuelve_letra_v15 = 0
	inc hl			;2e90
	ld (02b8eh),hl		;2e91   ; devuelve_letra_v15 = 1
	add hl,hl			;2e94
	ld de,02a0ah		;2e95   ; devuelve_letra_v10
	add hl,de			;2e98
	ld de,02fedh		;2e99   ; compara_cadenas_indirecto_v1
	ld (hl),e			;2e9c
	inc hl			;2e9d
	ld (hl),d			;2e9e   ; devuelve_letra_v11 = compara_cadenas_indirecto_v1
	pop hl			;2e9f
	ld (02bd0h),hl		;2ea0   ; devuelve_letra_v17 = s0
_main_2EA3:
	call salta_blancos		;2ea3   ; r6 = salta_blancos()
	ld l,a			;2ea6
	cp 00ah		;2ea7
	jp z,_main_2F35		;2ea9   ; L = r6; if (r6 == 10) a 0x2F35
	ld a,l			;2eac
	cp 03bh		;2ead
	jp z,_main_2F35		;2eaf   ; if ((char)HL == 59';') a 0x2F35
	ld a,l			;2eb2
	cp 07ch		;2eb3
	jp z,_main_2F35		;2eb5   ; if ((char)HL == 124'|') a 0x2F35
	ld a,l			;2eb8
	cp 03ch		;2eb9
	jp nz,_main_2EC7		;2ebb   ; if ((char)HL != 60'<') a 0x2EC7
	ld hl,029b2h		;2ebe   ; Primer parametro de lee_palabra: devuelve_letra_v3
	call lee_palabra		;2ec1   ; r7 = lee_palabra(devuelve_letra_v3)
	jp _main_2EA3		;2ec4   ; a 0x2EA3
_main_2EC7:
	ld a,l			;2ec7
	cp 03eh		;2ec8
	jp nz,_main_2EF0		;2eca   ; if ((char)HL != 62'>') a 0x2EF0
	call lee_letra_de_la_linea		;2ecd   ; r8 = lee_letra_de_la_linea()
	ld l,a			;2ed0
	cp 03eh		;2ed1
	jp nz,_main_2EDE		;2ed3   ; L = r8; if (r8 != 62'>') a 0x2EDE
	ld a,061h		;2ed6
	ld (02b8ch),a		;2ed8   ; devuelve_letra_v13 = 97
	jp _main_2EE7		;2edb   ; a 0x2EE7
_main_2EDE:
	ld a,l			;2ede   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;2edf   ; devuelve_letra((char)HL)
	ld a,077h		;2ee2
	ld (02b8ch),a		;2ee4   ; devuelve_letra_v13 = 119
_main_2EE7:
	ld hl,029d0h		;2ee7   ; Primer parametro de lee_palabra: devuelve_letra_v4
	call lee_palabra		;2eea   ; r10 = lee_palabra(devuelve_letra_v4)
	jp _main_2EA3		;2eed   ; a 0x2EA3
_main_2EF0:
	ld a,l			;2ef0   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;2ef1   ; devuelve_letra((char)HL)
	ld hl,02b0ch		;2ef4   ; Primer parametro de lee_palabra: devuelve_letra_v12
	call lee_palabra		;2ef7   ; lee_palabra(devuelve_letra_v12)
	ld hl,(02b8eh)		;2efa   ; devuelve_letra_v15
	add hl,hl			;2efd
	ld de,02a0ch		;2efe   ; devuelve_letra_v11
	add hl,de			;2f01
	ld c,l			;2f02   ; Tercer parametro de expande_comodines: devuelve_letra_v11+devuelve_letra_v15*2
	ld b,h			;2f03
	ld de,00080h		;2f04
	ld hl,(02b8eh)		;2f07   ; devuelve_letra_v15
	ld a,e			;2f0a
	sub l			;2f0b
	ld e,a			;2f0c   ; Segundo parametro de expande_comodines: 128-devuelve_letra_v15
	ld a,d			;2f0d
	sbc a,h			;2f0e
	ld d,a			;2f0f
	ld hl,02b0ch		;2f10   ; Primer parametro de expande_comodines: devuelve_letra_v12
	call expande_comodines		;2f13   ; r13 = expande_comodines(devuelve_letra_v12, 128-devuelve_letra_v15, devuelve_letra_v11+devuelve_letra_v15*2)
	ex de,hl			;2f16
	ld a,e			;2f17
	and d			;2f18
	inc a			;2f19
	jp nz,_main_2F2B		;2f1a   ; DE = r13; if (DE != -1) a 0x2F2B
	push de			;2f1d
	ld hl,02fe0h		;2f1e   ; Primer parametro de mensaje_de_error: txt_2FE0
	call mensaje_de_error		;2f21   ; mensaje_de_error(txt_2FE0)
	ld hl,00001h		;2f24   ; Primer parametro de _exit: 1
	call _exit		;2f27   ; _exit(1)
	pop de			;2f2a
_main_2F2B:
	ld hl,(02b8eh)		;2f2b   ; devuelve_letra_v15
	add hl,de			;2f2e
	ld (02b8eh),hl		;2f2f   ; devuelve_letra_v15 += DE
	jp _main_2EA3		;2f32   ; a 0x2EA3
_main_2F35:
	ld a,l			;2f35
	ld (029b1h),a		;2f36   ; devuelve_letra_v2 = (char)HL
	ld a,l			;2f39
	cp 07ch		;2f3a
	jp nz,_main_2F6F		;2f3c   ; if ((char)HL != 124'|') a 0x2F6F
	call lee_letra_de_la_linea		;2f3f   ; r16 = lee_letra_de_la_linea()
	ld l,a			;2f42
	or 020h		;2f43
	cp 061h		;2f45
	jp c,_main_2F62		;2f47   ; L = r16; if ((r16|32) < 97'a') a 0x2F62
	ld a,l			;2f4a
	or 020h		;2f4b
	cp 071h		;2f4d
	jp nc,_main_2F62		;2f4f   ; if (((char)HL|32) >= 113'q') a 0x2F62
	ld a,l			;2f52
	ld (02e4eh),a		;2f53   ; txt_2E4E = (char)HL
	ld de,02e4eh		;2f56   ; De donde: txt_2E4E
	ld hl,029d0h		;2f59   ; A donde: devuelve_letra_v4
	call strcpy		;2f5c   ; r17 = strcpy(devuelve_letra_v4, txt_2E4E)
	jp _main_2F6F		;2f5f   ; a 0x2F6F
_main_2F62:
	ld a,l			;2f62   ; Primer parametro de devuelve_letra: (char)HL
	call devuelve_letra		;2f63   ; devuelve_letra((char)HL)
	ld de,02e50h		;2f66   ; De donde: "|out"
	ld hl,029d0h		;2f69   ; A donde: devuelve_letra_v4
	call strcpy		;2f6c   ; strcpy(devuelve_letra_v4, "|out")
_main_2F6F:
	ld bc,0484bh		;2f6f   ; Tercer parametro de freopen: free_v3
	ld de,02fdeh		;2f72   ; Segundo parametro de freopen: txt_2FDE
	ld hl,029b2h		;2f75   ; Primer parametro de freopen: devuelve_letra_v3
	call freopen		;2f78   ; r20 = freopen(devuelve_letra_v3, txt_2FDE, free_v3)
	ld a,l			;2f7b
	or h			;2f7c
	jp nz,_main_2F92		;2f7d   ; if (r20 != 0) a 0x2F92
	ld hl,02fd1h		;2f80   ; Primer parametro de mensaje_de_error: txt_2FD1
	call mensaje_de_error		;2f83   ; mensaje_de_error(txt_2FD1)
	ld hl,029b2h		;2f86   ; Primer parametro de mensaje_de_error: devuelve_letra_v3
	call mensaje_de_error		;2f89   ; mensaje_de_error(devuelve_letra_v3)
	ld hl,00001h		;2f8c   ; Primer parametro de _exit: 1
	call _exit		;2f8f   ; _exit(1)
_main_2F92:
	ld bc,0485ah		;2f92   ; Tercer parametro de freopen: free_v4
	ld de,02b8ch		;2f95   ; Segundo parametro de freopen: devuelve_letra_v13
	ld hl,029d0h		;2f98   ; Primer parametro de freopen: devuelve_letra_v4
	call freopen		;2f9b   ; r24 = freopen(devuelve_letra_v4, devuelve_letra_v13, free_v4)
	ld a,l			;2f9e
	or h			;2f9f
	jp nz,_main_2FB5		;2fa0   ; if (r24 != 0) a 0x2FB5
	ld hl,02fc4h		;2fa3   ; Primer parametro de mensaje_de_error: txt_2FC4
	call mensaje_de_error		;2fa6   ; mensaje_de_error(txt_2FC4)
	ld hl,029d0h		;2fa9   ; Primer parametro de mensaje_de_error: devuelve_letra_v4
	call mensaje_de_error		;2fac   ; mensaje_de_error(devuelve_letra_v4)
	ld hl,00001h		;2faf   ; Primer parametro de _exit: 1
	call _exit		;2fb2   ; _exit(1)
_main_2FB5:
	ld de,02a0ch		;2fb5   ; devuelve_letra_v11
	ld hl,(02b8eh)		;2fb8   ; devuelve_letra_v15
	call principal		;2fbb   ; r28 = principal()
	ld hl,00000h		;2fbe
	jp _exit		;2fc1   ; vuelve con _exit(0)

; ----------------------------------------------------------------------
; DATOS txt_2FC4: "can't make: "
;   0x2fc4..0x2fd1  (13 bytes)
DATA_txt_2FC4:
	defb 063h,061h,06eh,027h,074h,020h,06dh,061h,06bh,065h,03ah,020h,000h	; 2fc4  can't make: .

; ----------------------------------------------------------------------
; DATOS txt_2FD1: "can't open: "
;   0x2fd1..0x2fde  (13 bytes)
DATA_txt_2FD1:
	defb 063h,061h,06eh,027h,074h,020h,06fh,070h,065h,06eh,03ah,020h,000h	; 2fd1  can't open: .

; ----------------------------------------------------------------------
; DATOS txt_2FDE: "r"
;   0x2fde..0x2fe0  (2 bytes)
DATA_txt_2FDE:
	defb 072h,000h	; 2fde

; ----------------------------------------------------------------------
; DATOS txt_2FE0: "can't expand"
;   0x2fe0..0x2fed  (13 bytes)
DATA_txt_2FE0:
	defb 063h,061h,06eh,027h,074h,020h,065h,078h,070h,061h,06eh,064h,000h	; 2fe0  can't expand.

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v1: Variable de compara_cadenas_indirecto
;   0x2fed..0x2fee  (1 bytes)
DATA_compara_cadenas_indirecto_v1:
	defb 000h	; 2fed

; ----------------------------------------------------------------------
; DATOS txt_2FEE: "can't open: stderr"
;   0x2fee..0x3001  (19 bytes)
DATA_txt_2FEE:
	defb 063h,061h,06eh,027h,074h,020h,06fh,070h,065h,06eh,03ah,020h,073h,074h,064h,065h	; 2fee  can't open: stde
	defb 072h,072h,000h	; 2ffe

; ----------------------------------------------------------------------
; DATOS txt_3001: "w"
;   0x3001..0x3003  (2 bytes)
DATA_txt_3001:
	defb 077h,000h	; 3001

; ----------------------------------------------------------------------
; DATOS txt_3003: "CON:"
;   0x3003..0x3008  (5 bytes)
DATA_txt_3003:
	defb 043h,04fh,04eh,03ah,000h	; 3003

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v2: Variable de compara_cadenas_indirecto
;   0x3008..0x300a  (2 bytes)
DATA_compara_cadenas_indirecto_v2:
	defb 000h,000h	; 3008

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v3: Variable de compara_cadenas_indirecto
;   0x300a..0x300b  (1 bytes)
DATA_compara_cadenas_indirecto_v3:
	defb 000h	; 300a

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v4: Variable de compara_cadenas_indirecto
;   0x300b..0x300c  (1 bytes)
DATA_compara_cadenas_indirecto_v4:
	defb 000h	; 300b

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v5: Variable de compara_cadenas_indirecto
;   0x300c..0x300e  (2 bytes)
DATA_compara_cadenas_indirecto_v5:
	defb 000h,000h	; 300c

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v6: Datos de compara_cadenas_indirecto
;   0x300e..0x3022  (20 bytes)
DATA_compara_cadenas_indirecto_v6:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 300e  ................
	defb 000h,000h,000h,000h	; 301e

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v7: Variable de compara_cadenas_indirecto
;   0x3022..0x3024  (2 bytes)
DATA_compara_cadenas_indirecto_v7:
	defb 000h,000h	; 3022

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v8: Variable de compara_cadenas_indirecto
;   0x3024..0x3026  (2 bytes)
DATA_compara_cadenas_indirecto_v8:
	defb 000h,000h	; 3024

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v9: Variable de compara_cadenas_indirecto
;   0x3026..0x3027  (1 bytes)
DATA_compara_cadenas_indirecto_v9:
	defb 000h	; 3026

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v10: Variable de compara_cadenas_indirecto
;   0x3027..0x3029  (2 bytes)
DATA_compara_cadenas_indirecto_v10:
	defb 000h,000h	; 3027

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v11: Variable de compara_cadenas_indirecto
;   0x3029..0x302b  (2 bytes)
DATA_compara_cadenas_indirecto_v11:
	defb 000h,000h	; 3029

; ----------------------------------------------------------------------
; DATOS compara_cadenas_indirecto_v12: Variable de compara_cadenas_indirecto
;   0x302b..0x302d  (2 bytes)
DATA_compara_cadenas_indirecto_v12:
	defb 000h,000h	; 302b

; ======================================================================
; CODIGO 0x302d..0x31ae  (385 bytes)
; ======================================================================


compara_cadenas_indirecto:
	ld (03008h),hl		;302d   ; compara_cadenas_indirecto_v2 = HL
	ex de,hl			;3030
	ld e,(hl)			;3031
	inc hl			;3032
	ld d,(hl)			;3033
	ld hl,(03008h)		;3034   ; compara_cadenas_indirecto_v2
	ld a,(hl)			;3037
	inc hl			;3038
	ld h,(hl)			;3039
	ld l,a			;303a
	jp strcmp		;303b   ; -> strcmp
casa_letra:
	ld (0300ch),hl		;303e   ; compara_cadenas_indirecto_v5 = HL
	ld a,e			;3041   ; Letra: E
	ld (0300bh),a		;3042   ; compara_cadenas_indirecto_v4 = E
	call tolower		;3045   ; tolower(E)
	ld (0300bh),a		;3048   ; compara_cadenas_indirecto_v4 = r1
	ld hl,(0300ch)		;304b   ; compara_cadenas_indirecto_v5
	ld a,(hl)			;304e
	cp 0bfh		;304f
	jp nz,casa_letra_306C		;3051   ; if (*compara_cadenas_indirecto_v5 != 191) a 0x306C
	ld a,(0300bh)		;3054   ; compara_cadenas_indirecto_v4
	or a			;3057
	jp z,casa_letra_3063		;3058   ; if (!compara_cadenas_indirecto_v4) a 0x3063
	ld a,(0300bh)		;305b   ; compara_cadenas_indirecto_v4
	cp 02eh		;305e
	jp nz,casa_letra_3067		;3060   ; if (compara_cadenas_indirecto_v4 != 46'.') a 0x3067
casa_letra_3063:
	ld hl,00000h		;3063
	ret			;3066   ; vuelve con 0
casa_letra_3067:
	ld hl,(0300ch)		;3067   ; compara_cadenas_indirecto_v5
	inc hl			;306a
	ret			;306b   ; vuelve con compara_cadenas_indirecto_v5+1
casa_letra_306C:
	ld hl,(0300ch)		;306c   ; compara_cadenas_indirecto_v5
	ld a,(hl)			;306f
	cp 0dbh		;3070
	jp nz,casa_letra_30F2		;3072   ; if (*compara_cadenas_indirecto_v5 != 219) a 0x30F2
	xor a			;3075
	ld (0300ah),a		;3076   ; compara_cadenas_indirecto_v3 = 0
casa_letra_3079:
	ld hl,(0300ch)		;3079   ; compara_cadenas_indirecto_v5
	ld a,(hl)			;307c
	or a			;307d
	jp z,casa_letra_30E3		;307e   ; if (!*compara_cadenas_indirecto_v5) a 0x30E3
	ld hl,(0300ch)		;3081   ; compara_cadenas_indirecto_v5
	ld a,(hl)			;3084   ; Letra: *compara_cadenas_indirecto_v5
	inc hl			;3085
	ld (0300ch),hl		;3086   ; compara_cadenas_indirecto_v5++
	call tolower		;3089   ; r2 = tolower(*compara_cadenas_indirecto_v5)
	ld e,a			;308c
	cp 05dh		;308d
	jp z,casa_letra_30E3		;308f   ; E = r2; if (r2 == 93']') a 0x30E3
	ld hl,(0300ch)		;3092   ; compara_cadenas_indirecto_v5
	ld a,(hl)			;3095
	cp 02dh		;3096
	jp nz,casa_letra_30D4		;3098   ; if (*compara_cadenas_indirecto_v5 != 45'-') a 0x30D4
	ld hl,(0300ch)		;309b   ; compara_cadenas_indirecto_v5
	inc hl			;309e
	ld a,(hl)			;309f
	or a			;30a0
	jp z,casa_letra_30D4		;30a1   ; if (!*(compara_cadenas_indirecto_v5+1)) a 0x30D4
	ld hl,(0300ch)		;30a4   ; compara_cadenas_indirecto_v5
	inc hl			;30a7
	ld a,(hl)			;30a8
	cp 05dh		;30a9
	jp z,casa_letra_30D4		;30ab   ; if (*(compara_cadenas_indirecto_v5+1) == 93']') a 0x30D4
	ld a,(0300bh)		;30ae   ; compara_cadenas_indirecto_v4
	cp e			;30b1
	jp c,casa_letra_30C9		;30b2   ; if (compara_cadenas_indirecto_v4 < (char)DE) a 0x30C9
	ld hl,(0300ch)		;30b5   ; compara_cadenas_indirecto_v5
	inc hl			;30b8
	ld a,(hl)			;30b9   ; Letra: *(compara_cadenas_indirecto_v5+1)
	call tolower		;30ba   ; r3 = tolower(*(compara_cadenas_indirecto_v5+1))
	ld hl,0300bh		;30bd   ; compara_cadenas_indirecto_v4
	cp (hl)			;30c0
	jp c,casa_letra_30C9		;30c1   ; if (r3 < compara_cadenas_indirecto_v4) a 0x30C9
	ld a,001h		;30c4
	ld (0300ah),a		;30c6   ; compara_cadenas_indirecto_v3 = 1
casa_letra_30C9:
	ld hl,(0300ch)		;30c9   ; compara_cadenas_indirecto_v5
	inc hl			;30cc
	inc hl			;30cd
	ld (0300ch),hl		;30ce   ; compara_cadenas_indirecto_v5 += 2
	jp casa_letra_3079		;30d1   ; a 0x3079
casa_letra_30D4:
	ld a,(0300bh)		;30d4   ; compara_cadenas_indirecto_v4
	cp e			;30d7
	jp nz,casa_letra_3079		;30d8   ; if (compara_cadenas_indirecto_v4 != (char)DE) a 0x3079
	ld a,001h		;30db
	ld (0300ah),a		;30dd   ; compara_cadenas_indirecto_v3 = 1
	jp casa_letra_3079		;30e0   ; a 0x3079
casa_letra_30E3:
	ld a,(0300ah)		;30e3   ; compara_cadenas_indirecto_v3
	or a			;30e6
	jp z,casa_letra_30EE		;30e7   ; if (!compara_cadenas_indirecto_v3) a 0x30EE
	ld hl,(0300ch)		;30ea   ; compara_cadenas_indirecto_v5
	ret			;30ed   ; vuelve con compara_cadenas_indirecto_v5
casa_letra_30EE:
	ld hl,00000h		;30ee
	ret			;30f1   ; vuelve con 0
casa_letra_30F2:
	ld hl,(0300ch)		;30f2   ; compara_cadenas_indirecto_v5
	ld a,(hl)			;30f5   ; Letra: *compara_cadenas_indirecto_v5
	call tolower		;30f6   ; r4 = tolower(*compara_cadenas_indirecto_v5)
	ld hl,0300bh		;30f9   ; compara_cadenas_indirecto_v4
	cp (hl)			;30fc
	jp nz,casa_letra_3105		;30fd   ; if (r4 != compara_cadenas_indirecto_v4) a 0x3105
	ld hl,(0300ch)		;3100   ; compara_cadenas_indirecto_v5
	inc hl			;3103
	ret			;3104   ; vuelve con compara_cadenas_indirecto_v5+1
casa_letra_3105:
	ld hl,00000h		;3105
	ret			;3108   ; vuelve con 0
casa_nombre:
	push hl			;3109
	push de			;310a
	push bc			;310b   ; s0 = HL; s1 = DE; s2 = BC
casa_nombre_310C:
	call pila_6		;310c
	ld a,(hl)			;310f
	or a			;3110
	jp z,casa_nombre_318A		;3111   ; if (!*s0) a 0x318A
	call pila_6		;3114
	ld a,(hl)			;3117
	cp 0aah		;3118
	jp nz,casa_nombre_3168		;311a   ; if (*s0 != 170) a 0x3168
	call pila_4		;311d
	pop de			;3120
	push hl			;3121   ; s2 = s1
casa_nombre_3122:
	pop hl			;3122
	push hl			;3123
	ld a,(hl)			;3124
	or a			;3125
	jp z,casa_nombre_3139		;3126   ; if (!*s2) a 0x3139
	pop hl			;3129
	push hl			;312a
	ld a,(hl)			;312b
	cp 02eh		;312c
	jp z,casa_nombre_3139		;312e   ; if (*s2 == 46'.') a 0x3139
	pop hl			;3131
	push hl			;3132
	inc hl			;3133
	pop de			;3134
	push hl			;3135
	jp casa_nombre_3122		;3136   ; s2 = s2+1; a 0x3122
casa_nombre_3139:
	call pila_4		;3139
	push hl			;313c
	call pila_4		;313d
	pop de			;3140
	ld a,l			;3141
	sub e			;3142
	ld a,h			;3143
	sbc a,d			;3144
	jp c,casa_nombre_3164		;3145   ; if (s2 < s1u) a 0x3164
	pop hl			;3148
	push hl			;3149
	push hl			;314a
	call pila_8		;314b
	inc hl			;314e   ; Primer parametro de casa_nombre: s0+1
	pop de			;314f   ; Segundo parametro de casa_nombre: s2
	call casa_nombre		;3150   ; r1 = casa_nombre(s0+1, s2, BC)
	or a			;3153
	jp z,casa_nombre_315C		;3154   ; if (!r1) a 0x315C
	ld a,001h		;3157
	jp casa_nombre_31AA		;3159   ; A = 1; a 0x31AA
casa_nombre_315C:
	pop hl			;315c
	push hl			;315d
	dec hl			;315e
	pop de			;315f
	push hl			;3160
	jp casa_nombre_3139		;3161   ; s2 = s2-1; a 0x3139
casa_nombre_3164:
	xor a			;3164
	jp casa_nombre_31AA		;3165   ; A = 0; a 0x31AA
casa_nombre_3168:
	call pila_4		;3168
	ld l,(hl)			;316b   ; Primer parametro de casa_letra: s0
	push hl			;316c
	call pila_8		;316d
	pop de			;3170   ; Segundo parametro de casa_letra: *s1
	call casa_letra		;3171   ; r2 = casa_letra(s0, *s1)
	call mete_en_pila_6		;3174   ; pila[4] = r2
	ld a,l			;3177
	or h			;3178
	jp nz,casa_nombre_3180		;3179   ; s0 = r2; if (r2 != 0) a 0x3180
	xor a			;317c
	jp casa_nombre_31AA		;317d   ; A = 0; a 0x31AA
casa_nombre_3180:
	call pila_4		;3180
	inc hl			;3183
	call mete_en_pila_4		;3184   ; pila[2] = s1+1
	jp casa_nombre_310C		;3187   ; s1 = s1+1; a 0x310C
casa_nombre_318A:
	call pila_4		;318a
	ld a,(hl)			;318d
	or a			;318e
	jp z,casa_nombre_31A4		;318f   ; if (!*s1) a 0x31A4
	call pila_4		;3192
	ld a,(hl)			;3195
	cp 02eh		;3196
	jp nz,casa_nombre_31A9		;3198   ; if (*s1 != 46'.') a 0x31A9
	call pila_4		;319b
	inc hl			;319e
	ld a,(hl)			;319f
	or a			;31a0
	jp nz,casa_nombre_31A9		;31a1   ; if (*(s1+1)) a 0x31A9
casa_nombre_31A4:
	ld a,001h		;31a4
	jp casa_nombre_31AA		;31a6   ; A = 1; a 0x31AA
casa_nombre_31A9:
	xor a			;31a9   ; A = 0
casa_nombre_31AA:
	pop bc			;31aa
	pop bc			;31ab
	pop bc			;31ac
	ret			;31ad   ; vuelve con A

; ----------------------------------------------------------------------
; DATOS expande_comodines_v1: Datos de expande_comodines
;   0x31ae..0x31d4  (38 bytes)
DATA_expande_comodines_v1:
	defb 000h,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,000h,000h,000h,000h	; 31ae  .???????????....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31be  ................
	defb 000h,000h,000h,000h,000h,000h	; 31ce

; ======================================================================
; CODIGO 0x31d4..0x33d5  (513 bytes)
; ======================================================================


expande_comodines:
	ld (0302bh),hl		;31d4   ; compara_cadenas_indirecto_v12 = HL
	ex de,hl			;31d7
	ld (03029h),hl		;31d8   ; compara_cadenas_indirecto_v11 = DE
	ld l,c			;31db
	ld h,b			;31dc
	ld (03027h),hl		;31dd   ; compara_cadenas_indirecto_v10 = BC
	ld hl,0ff80h		;31e0
	add hl,sp			;31e3
	ld sp,hl			;31e4
	ld hl,(0302bh)		;31e5   ; compara_cadenas_indirecto_v12
	ld (03024h),hl		;31e8   ; compara_cadenas_indirecto_v8 = compara_cadenas_indirecto_v12; DE = HL
expande_comodines_31EB:
	ld hl,(03024h)		;31eb   ; compara_cadenas_indirecto_v8
	ld a,(hl)			;31ee
	or a			;31ef
	jp z,expande_comodines_3206		;31f0   ; if (!*compara_cadenas_indirecto_v8) a 0x3206
	ld hl,(03024h)		;31f3   ; compara_cadenas_indirecto_v8
	ld a,(hl)			;31f6
	and 080h		;31f7
	jp nz,expande_comodines_3206		;31f9   ; if ((*compara_cadenas_indirecto_v8&128)) a 0x3206
	ld hl,(03024h)		;31fc   ; compara_cadenas_indirecto_v8
	inc hl			;31ff
	ld (03024h),hl		;3200   ; compara_cadenas_indirecto_v8++
	jp expande_comodines_31EB		;3203   ; a 0x31EB
expande_comodines_3206:
	ld hl,(03024h)		;3206   ; compara_cadenas_indirecto_v8
	ld a,(hl)			;3209
	and 080h		;320a
	jp z,expande_comodines_3385		;320c   ; if (!(*compara_cadenas_indirecto_v8&128)) a 0x3385
	ld hl,(0302bh)		;320f   ; compara_cadenas_indirecto_v12
	ld a,(hl)			;3212
	or a			;3213
	jp z,expande_comodines_323B		;3214   ; if (!*compara_cadenas_indirecto_v12) a 0x323B
	ld hl,(0302bh)		;3217   ; compara_cadenas_indirecto_v12
	inc hl			;321a
	ld a,(hl)			;321b
	cp 03ah		;321c
	jp nz,expande_comodines_323B		;321e   ; if (*(compara_cadenas_indirecto_v12+1) != 58':') a 0x323B
	ld hl,(0302bh)		;3221   ; compara_cadenas_indirecto_v12
	ld a,(hl)			;3224   ; Letra: *compara_cadenas_indirecto_v12
	call toupper		;3225   ; r1 = toupper(*compara_cadenas_indirecto_v12)
	add a,0c0h		;3228
	cp 011h		;322a
	jp c,expande_comodines_3235		;322c   ; A = r1-64; if ((r1-64) < 17) a 0x3235
	ld hl,0ffffh		;322f
	jp expande_comodines_33CD		;3232   ; HL = -1; a 0x33CD
expande_comodines_3235:
	ld (031aeh),a		;3235   ; expande_comodines_v1 = A
	jp expande_comodines_323F		;3238   ; a 0x323F
expande_comodines_323B:
	xor a			;323b
	ld (031aeh),a		;323c   ; expande_comodines_v1 = 0
expande_comodines_323F:
	ld hl,00000h		;323f
	ld (03022h),hl		;3242   ; compara_cadenas_indirecto_v7 = 0
	ld hl,00000h		;3245
	add hl,sp			;3248
	ex de,hl			;3249
	ld a,01ah		;324a   ; Funcion de MSX-DOS: 26
	call bdos		;324c   ; bdos(26)
	ld de,031aeh		;324f   ; expande_comodines_v1
	ld a,011h		;3252   ; Funcion de MSX-DOS: 17
	call bdos		;3254   ; bdos(17)
	ld (03026h),a		;3257   ; compara_cadenas_indirecto_v9 = r3
expande_comodines_325A:
	ld a,(03026h)		;325a   ; compara_cadenas_indirecto_v9
	cp 0ffh		;325d
	jp z,expande_comodines_3357		;325f   ; if (compara_cadenas_indirecto_v9 == 255) a 0x3357
	ld hl,0300eh		;3262   ; compara_cadenas_indirecto_v6
	ld (03024h),hl		;3265   ; compara_cadenas_indirecto_v8 = compara_cadenas_indirecto_v6
	ld a,(031aeh)		;3268   ; expande_comodines_v1
	or a			;326b
	jp z,expande_comodines_3282		;326c   ; if (!expande_comodines_v1) a 0x3282
	ld a,(031aeh)		;326f   ; expande_comodines_v1
	add a,040h		;3272
	ld hl,(03024h)		;3274   ; compara_cadenas_indirecto_v8
	ld (hl),a			;3277   ; *compara_cadenas_indirecto_v8 = expande_comodines_v1+64
	inc hl			;3278
	ld (03024h),hl		;3279   ; compara_cadenas_indirecto_v8++
	ld (hl),03ah		;327c   ; *(compara_cadenas_indirecto_v8+1) = 58
	inc hl			;327e
	ld (03024h),hl		;327f   ; compara_cadenas_indirecto_v8 += 2
expande_comodines_3282:
	ld bc,00000h		;3282   ; BC = 0
expande_comodines_3285:
	ld l,c			;3285
	ld h,b			;3286
	ld de,00008h		;3287
	call compara_con_signo		;328a
	jp nc,expande_comodines_32B5		;328d   ; DE = 8; if (BC >= 8) a 0x32B5
	ld hl,03026h		;3290   ; compara_cadenas_indirecto_v9
	ld l,(hl)			;3293
	ld h,000h		;3294
	add hl,hl			;3296
	add hl,hl			;3297
	add hl,hl			;3298
	add hl,hl			;3299
	add hl,hl			;329a
	ex de,hl			;329b
	ld hl,00000h		;329c
	add hl,sp			;329f
	add hl,de			;32a0
	inc hl			;32a1
	add hl,bc			;32a2
	ld a,(hl)			;32a3
	cp 020h		;32a4
	jp z,expande_comodines_32B5		;32a6   ; A = *(&s0+compara_cadenas_indirecto_v9*32+BC+1); if (*(&s0+compara_cadenas_indirecto_v9*32+BC+1) == 32) a 0x32B5
	ld hl,(03024h)		;32a9   ; compara_cadenas_indirecto_v8
	ld (hl),a			;32ac   ; *compara_cadenas_indirecto_v8 = A
	inc hl			;32ad
	ld (03024h),hl		;32ae   ; compara_cadenas_indirecto_v8++
	inc bc			;32b1
	jp expande_comodines_3285		;32b2   ; BC = BC+1; a 0x3285
expande_comodines_32B5:
	ld hl,(03024h)		;32b5   ; compara_cadenas_indirecto_v8
	ld (hl),02eh		;32b8   ; *compara_cadenas_indirecto_v8 = 46
	inc hl			;32ba
	ld (03024h),hl		;32bb   ; compara_cadenas_indirecto_v8++
	ld bc,00000h		;32be   ; BC = 0
expande_comodines_32C1:
	ld l,c			;32c1
	ld h,b			;32c2
	ld de,00003h		;32c3
	call compara_con_signo		;32c6
	jp nc,expande_comodines_32F4		;32c9   ; DE = 3; if (BC >= 3) a 0x32F4
	ld hl,03026h		;32cc   ; compara_cadenas_indirecto_v9
	ld l,(hl)			;32cf
	ld h,000h		;32d0
	add hl,hl			;32d2
	add hl,hl			;32d3
	add hl,hl			;32d4
	add hl,hl			;32d5
	add hl,hl			;32d6
	ex de,hl			;32d7
	ld hl,00000h		;32d8
	add hl,sp			;32db
	add hl,de			;32dc
	ld de,00009h		;32dd
	add hl,de			;32e0
	add hl,bc			;32e1
	ld a,(hl)			;32e2
	cp 020h		;32e3
	jp z,expande_comodines_32F4		;32e5   ; A = *(&s0+compara_cadenas_indirecto_v9*32+BC+9); if (*(&s0+compara_cadenas_indirecto_v9*32+BC+9) == 32) a 0x32F4
	ld hl,(03024h)		;32e8   ; compara_cadenas_indirecto_v8
	ld (hl),a			;32eb   ; *compara_cadenas_indirecto_v8 = A
	inc hl			;32ec
	ld (03024h),hl		;32ed   ; compara_cadenas_indirecto_v8++
	inc bc			;32f0
	jp expande_comodines_32C1		;32f1   ; BC = BC+1; a 0x32C1
expande_comodines_32F4:
	ld hl,(03024h)		;32f4   ; compara_cadenas_indirecto_v8
	ld (hl),000h		;32f7   ; *compara_cadenas_indirecto_v8 = 0
	inc hl			;32f9
	ld (03024h),hl		;32fa   ; compara_cadenas_indirecto_v8++
	ld de,0300eh		;32fd   ; Segundo parametro de casa_nombre: compara_cadenas_indirecto_v6
	ld hl,(0302bh)		;3300   ; Primer parametro de casa_nombre: compara_cadenas_indirecto_v12
	call casa_nombre		;3303   ; r4 = casa_nombre(compara_cadenas_indirecto_v12, compara_cadenas_indirecto_v6, BC)
	or a			;3306
	jp z,expande_comodines_334C		;3307   ; if (!r4) a 0x334C
	ld hl,(03029h)		;330a   ; compara_cadenas_indirecto_v11
	ex de,hl			;330d
	ld hl,(03022h)		;330e   ; compara_cadenas_indirecto_v7
	call compara_con_signo		;3311
	jp nc,expande_comodines_3357		;3314   ; DE = compara_cadenas_indirecto_v11; if (compara_cadenas_indirecto_v7 >= DE) a 0x3357
	ld hl,(03024h)		;3317   ; compara_cadenas_indirecto_v8
	ld de,0300eh		;331a   ; Segundo parametro de sbrk: compara_cadenas_indirecto_v6
	ld a,l			;331d
	sub e			;331e
	ld l,a			;331f   ; Primer parametro de sbrk: 0xCFF2+compara_cadenas_indirecto_v8
	ld a,h			;3320
	sbc a,d			;3321
	ld h,a			;3322
	call sbrk		;3323   ; r5 = sbrk(0xCFF2+compara_cadenas_indirecto_v8, compara_cadenas_indirecto_v6)
	ld (03024h),hl		;3326   ; compara_cadenas_indirecto_v8 = r5
	ld a,l			;3329
	and h			;332a
	inc a			;332b
	jp z,expande_comodines_3357		;332c   ; if (r5 == -1) a 0x3357
	ld de,0300eh		;332f   ; De donde: compara_cadenas_indirecto_v6
	ld hl,(03024h)		;3332   ; A donde: compara_cadenas_indirecto_v8
	call strcpy		;3335   ; strcpy(compara_cadenas_indirecto_v8, compara_cadenas_indirecto_v6)
	ld c,l			;3338
	ld b,h			;3339
	ld hl,(03022h)		;333a   ; compara_cadenas_indirecto_v7
	inc hl			;333d
	ld (03022h),hl		;333e   ; compara_cadenas_indirecto_v7++
	add hl,hl			;3341
	dec hl			;3342
	dec hl			;3343
	ex de,hl			;3344
	ld hl,(03027h)		;3345   ; compara_cadenas_indirecto_v10
	add hl,de			;3348
	ld (hl),c			;3349
	inc hl			;334a
	ld (hl),b			;334b   ; *(int*)(compara_cadenas_indirecto_v10+(compara_cadenas_indirecto_v7+(compara_cadenas_indirecto_v7+1))-1) = r6
expande_comodines_334C:
	ld a,012h		;334c   ; Funcion de MSX-DOS: 18
	call bdos		;334e   ; r7 = bdos(18)
	ld (03026h),a		;3351   ; compara_cadenas_indirecto_v9 = r7
	jp expande_comodines_325A		;3354   ; a 0x325A
expande_comodines_3357:
	ld a,(03026h)		;3357   ; compara_cadenas_indirecto_v9
	cp 0ffh		;335a
	jp z,expande_comodines_3365		;335c   ; if (compara_cadenas_indirecto_v9 == 255) a 0x3365
	ld hl,0ffffh		;335f
	jp expande_comodines_33CD		;3362   ; HL = -1; a 0x33CD
expande_comodines_3365:
	ld hl,0302dh		;3365   ; La rutina compara_cadenas_indirecto
	push hl			;3368   ; Cuarto parametro de qsort: &compara_cadenas_indirecto
	ld bc,00002h		;3369   ; Tercer parametro de qsort: 2
	ld hl,(03022h)		;336c   ; Segundo parametro de qsort: compara_cadenas_indirecto_v7
	ex de,hl			;336f
	ld hl,(03027h)		;3370   ; Primer parametro de qsort: compara_cadenas_indirecto_v10
	call qsort		;3373   ; qsort(compara_cadenas_indirecto_v10, compara_cadenas_indirecto_v7, 2, &compara_cadenas_indirecto)
	pop bc			;3376   ; Fuera de la pila: un parametro
	ld hl,(03022h)		;3377   ; compara_cadenas_indirecto_v7
	ld a,l			;337a
	or h			;337b
	jp z,expande_comodines_3385		;337c   ; if (compara_cadenas_indirecto_v7 == 0) a 0x3385
	ld hl,(03022h)		;337f   ; compara_cadenas_indirecto_v7
	jp expande_comodines_33CD		;3382   ; HL = compara_cadenas_indirecto_v7; a 0x33CD
expande_comodines_3385:
	ld hl,(03029h)		;3385   ; compara_cadenas_indirecto_v11
	ld de,00001h		;3388
	call compara_con_signo		;338b
	jp c,expande_comodines_33A4		;338e   ; DE = 1; if (compara_cadenas_indirecto_v11 < 1) a 0x33A4
	ld hl,(0302bh)		;3391   ; Primer parametro de strlen: compara_cadenas_indirecto_v12
	call strlen		;3394   ; r9 = strlen(compara_cadenas_indirecto_v12)
	inc hl			;3397   ; Primer parametro de sbrk: r9+1
	call sbrk		;3398   ; r10 = sbrk(r9+1, DE?)
	ld (03024h),hl		;339b   ; compara_cadenas_indirecto_v8 = r10
	ld a,l			;339e
	and h			;339f
	inc a			;33a0
	jp nz,expande_comodines_33AA		;33a1   ; if (r10 != -1) a 0x33AA
expande_comodines_33A4:
	ld hl,0ffffh		;33a4
	jp expande_comodines_33CD		;33a7   ; HL = -1; a 0x33CD
expande_comodines_33AA:
	ld hl,(03024h)		;33aa   ; compara_cadenas_indirecto_v8
	ex de,hl			;33ad
	ld hl,(03027h)		;33ae   ; compara_cadenas_indirecto_v10
	ld (hl),e			;33b1
	inc hl			;33b2
	ld (hl),d			;33b3   ; *(int*)compara_cadenas_indirecto_v10 = compara_cadenas_indirecto_v8; DE = compara_cadenas_indirecto_v8
expande_comodines_33B4:
	ld hl,(0302bh)		;33b4   ; compara_cadenas_indirecto_v12
	ld a,(hl)			;33b7
	inc hl			;33b8
	ld (0302bh),hl		;33b9   ; compara_cadenas_indirecto_v12++
	and 07fh		;33bc
	ld hl,(03024h)		;33be   ; compara_cadenas_indirecto_v8
	ld (hl),a			;33c1   ; *compara_cadenas_indirecto_v8 = *compara_cadenas_indirecto_v12&127
	inc hl			;33c2
	ld (03024h),hl		;33c3   ; compara_cadenas_indirecto_v8++
	or a			;33c6
	jp nz,expande_comodines_33B4		;33c7   ; if ((*compara_cadenas_indirecto_v12&127)) a 0x33B4
	ld hl,00001h		;33ca   ; HL = 1
expande_comodines_33CD:
	ex de,hl			;33cd
	ld hl,00080h		;33ce
	add hl,sp			;33d1
	ld sp,hl			;33d2
	ex de,hl			;33d3
	ret			;33d4   ; vuelve con HL

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v1: Variable de mensaje_de_error
;   0x33d5..0x33d7  (2 bytes)
DATA_mensaje_de_error_v1:
	defb 000h,000h	; 33d5

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v2: Variable de mensaje_de_error
;   0x33d7..0x33d9  (2 bytes)
DATA_mensaje_de_error_v2:
	defb 000h,000h	; 33d7

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v3: Variable de mensaje_de_error
;   0x33d9..0x33db  (2 bytes)
DATA_mensaje_de_error_v3:
	defb 000h,000h	; 33d9

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v4: Variable de mensaje_de_error
;   0x33db..0x33dd  (2 bytes)
DATA_mensaje_de_error_v4:
	defb 000h,000h	; 33db

; ----------------------------------------------------------------------
; DATOS mensaje_de_error_v5: Variable de mensaje_de_error
;   0x33dd..0x33df  (2 bytes)
DATA_mensaje_de_error_v5:
	defb 000h,000h	; 33dd

; ======================================================================
; CODIGO 0x33df..0x3574  (405 bytes)
; ======================================================================


mensaje_de_error:
	ld (033d5h),hl		;33df   ; mensaje_de_error_v1 = HL
mensaje_de_error_33E2:
	ld hl,(033d5h)		;33e2   ; mensaje_de_error_v1
	ld a,(hl)			;33e5
	or a			;33e6
	ret z			;33e7   ; if (!*mensaje_de_error_v1) vuelve
	ld hl,(033d5h)		;33e8   ; mensaje_de_error_v1
	ld e,(hl)			;33eb
	inc hl			;33ec
	ld (033d5h),hl		;33ed   ; mensaje_de_error_v1++
	ld a,002h		;33f0   ; Funcion de MSX-DOS: 2
	call bdos		;33f2   ; r1 = bdos(2)
	jp mensaje_de_error_33E2		;33f5   ; a 0x33E2
execv:
	ld (033ddh),hl		;33f8   ; mensaje_de_error_v5 = HL
	ex de,hl			;33fb
	ld (033dbh),hl		;33fc   ; mensaje_de_error_v4 = DE
	ld hl,0ffaah		;33ff
	add hl,sp			;3402
	ld sp,hl			;3403
	ld c,000h		;3404   ; Con que: 0
	ld de,00021h		;3406   ; Cuantos bytes: 33
	ld hl,0005ch		;3409   ; Desde: 92
	call rellena_memoria		;340c   ; rellena_memoria(92, 33, 0)
	ld hl,00000h		;340f
	add hl,sp			;3412
	ex de,hl			;3413
	ld hl,(033dbh)		;3414   ; mensaje_de_error_v4
	ld a,(hl)			;3417
	inc hl			;3418
	or (hl)			;3419
	jp z,mensaje_de_error_3427		;341a   ; DE = &s-86; if (*(int*)mensaje_de_error_v4 == 0) a 0x3427
	ld hl,(033dbh)		;341d   ; mensaje_de_error_v4
	ld a,(hl)			;3420
	inc hl			;3421
	ld h,(hl)			;3422
	ld l,a			;3423
	jp mensaje_de_error_342A		;3424   ; HL = *(int*)mensaje_de_error_v4; a 0x342A
mensaje_de_error_3427:
	ld hl,03580h		;3427   ; HL = execl_v1
mensaje_de_error_342A:
	call nombre_a_fcb		;342a   ; nombre_a_fcb(HL, DE)
	ld bc,0000ch		;342d   ; Cuantos bytes: 12
	ld de,0005ch		;3430   ; A donde: 92
	ld hl,00000h		;3433
	add hl,sp			;3436   ; De donde: &s0
	call copia_memoria		;3437   ; copia_memoria(&s0, 92, 12)
	ld hl,00000h		;343a
	add hl,sp			;343d
	ex de,hl			;343e
	ld hl,(033dbh)		;343f   ; mensaje_de_error_v4
	ld a,(hl)			;3442
	inc hl			;3443
	or (hl)			;3444
	jp z,mensaje_de_error_345F		;3445   ; DE = &s0; if (*(int*)mensaje_de_error_v4 == 0) a 0x345F
	ld hl,(033dbh)		;3448   ; mensaje_de_error_v4
	inc hl			;344b
	inc hl			;344c
	ld a,(hl)			;344d
	inc hl			;344e
	or (hl)			;344f
	jp z,mensaje_de_error_345F		;3450   ; if (*(int*)(mensaje_de_error_v4+2) == 0) a 0x345F
	ld hl,(033dbh)		;3453   ; mensaje_de_error_v4
	inc hl			;3456
	inc hl			;3457
	ld a,(hl)			;3458
	inc hl			;3459
	ld h,(hl)			;345a
	ld l,a			;345b
	jp mensaje_de_error_3462		;345c   ; HL = *(int*)(mensaje_de_error_v4+2); a 0x3462
mensaje_de_error_345F:
	ld hl,03580h		;345f   ; HL = execl_v1
mensaje_de_error_3462:
	call nombre_a_fcb		;3462   ; nombre_a_fcb(HL, DE)
	ld bc,0000ch		;3465   ; Cuantos bytes: 12
	ld de,0006ch		;3468   ; A donde: 108
	ld hl,00000h		;346b
	add hl,sp			;346e   ; De donde: &s0
	call copia_memoria		;346f   ; copia_memoria(&s0, 108, 12)
	ld hl,00081h		;3472
	ld (033d9h),hl		;3475   ; mensaje_de_error_v3 = 129
mensaje_de_error_3478:
	ld hl,(033dbh)		;3478   ; mensaje_de_error_v4
	ld a,(hl)			;347b
	inc hl			;347c
	or (hl)			;347d
	jp z,mensaje_de_error_34D3		;347e   ; if (*(int*)mensaje_de_error_v4 == 0) a 0x34D3
	ld hl,(033dbh)		;3481   ; mensaje_de_error_v4
	ld e,(hl)			;3484
	inc hl			;3485
	ld d,(hl)			;3486
	inc hl			;3487
	ld (033dbh),hl		;3488   ; mensaje_de_error_v4 += 2
	ex de,hl			;348b
	ld (033d7h),hl		;348c   ; mensaje_de_error_v2 = *(int*)mensaje_de_error_v4
mensaje_de_error_348F:
	ld hl,(033d9h)		;348f   ; mensaje_de_error_v3
	ld a,l			;3492
	sub 000h		;3493
	ld a,h			;3495
	sbc a,001h		;3496
	jp nc,mensaje_de_error_34BB		;3498   ; if (mensaje_de_error_v3 >= &arranqueu) a 0x34BB
	ld hl,(033d7h)		;349b   ; mensaje_de_error_v2
	ld a,(hl)			;349e   ; Letra: *mensaje_de_error_v2
	call toupper		;349f   ; r7 = toupper(*mensaje_de_error_v2)
	ld hl,(033d9h)		;34a2   ; mensaje_de_error_v3
	ld (hl),a			;34a5   ; *mensaje_de_error_v3 = r7
	or a			;34a6
	jp z,mensaje_de_error_34BB		;34a7   ; if (!r7) a 0x34BB
	ld hl,(033d9h)		;34aa   ; mensaje_de_error_v3
	inc hl			;34ad
	ld (033d9h),hl		;34ae   ; mensaje_de_error_v3++
	ld hl,(033d7h)		;34b1   ; mensaje_de_error_v2
	inc hl			;34b4
	ld (033d7h),hl		;34b5   ; mensaje_de_error_v2++
	jp mensaje_de_error_348F		;34b8   ; a 0x348F
mensaje_de_error_34BB:
	ld hl,(033d9h)		;34bb   ; mensaje_de_error_v3
	ld a,l			;34be
	sub 000h		;34bf
	ld a,h			;34c1
	sbc a,001h		;34c2
	jp nc,mensaje_de_error_3478		;34c4   ; if (mensaje_de_error_v3 >= &arranqueu) a 0x3478
	ld hl,(033d9h)		;34c7   ; mensaje_de_error_v3
	ld (hl),020h		;34ca   ; *mensaje_de_error_v3 = 32
	inc hl			;34cc
	ld (033d9h),hl		;34cd   ; mensaje_de_error_v3++
	jp mensaje_de_error_3478		;34d0   ; a 0x3478
mensaje_de_error_34D3:
	ld hl,(033d9h)		;34d3   ; mensaje_de_error_v3
	ld (hl),000h		;34d6   ; *mensaje_de_error_v3 = 0
	ld hl,00081h		;34d8   ; Primer parametro de strlen: 129
	call strlen		;34db   ; strlen(129)
	ld a,l			;34de
	ld (00080h),a		;34df   ; v0080 = (char)r8
	ld hl,00000h		;34e2
	add hl,sp			;34e5   ; Segundo parametro de nombre_a_fcb: &s0
	ex de,hl			;34e6
	ld hl,(033ddh)		;34e7   ; Primer parametro de nombre_a_fcb: mensaje_de_error_v5
	call nombre_a_fcb		;34ea   ; r9 = nombre_a_fcb(mensaje_de_error_v5, &s0)
	ld a,l			;34ed
	or h			;34ee
	jp nz,mensaje_de_error_355C		;34ef   ; if (r9 != 0) a 0x355C
	ld hl,00009h		;34f2
	add hl,sp			;34f5
	ld a,(hl)			;34f6
	cp 020h		;34f7
	jp nz,mensaje_de_error_3507		;34f9   ; HL = &s9; if (*HL != 32) a 0x3507
	ld a,043h		;34fc
	ld (hl),a			;34fe
	inc hl			;34ff
	ld a,04fh		;3500
	ld (hl),a			;3502   ; *(int*)HL = 20291
	inc hl			;3503
	ld a,04dh		;3504
	ld (hl),a			;3506   ; *(HL+2) = 77
mensaje_de_error_3507:
	ld hl,00000h		;3507
	add hl,sp			;350a
	ex de,hl			;350b
	ld a,00fh		;350c   ; Funcion de MSX-DOS: 15
	call bdos		;350e   ; r10 = bdos(15)
	cp 0ffh		;3511
	jp z,mensaje_de_error_355C		;3513   ; if (r10 == 255) a 0x355C
	ld bc,0002fh		;3516   ; Cuantos bytes: 47
	ld hl,00026h		;3519
	add hl,sp			;351c   ; A donde: &s38
	ex de,hl			;351d
	ld hl,04b11h		;351e   ; De donde: &ejecuta_cargado
	call copia_memoria		;3521   ; copia_memoria(&ejecuta_cargado, &s38, 47)
	ld hl,0ff6ah		;3524
	add hl,sp			;3527
	ld a,l			;3528
	ld hl,0002bh		;3529
	add hl,sp			;352c
	ld (hl),a			;352d   ; s43 = (char)&s-150
	ld hl,0ff6ah		;352e
	add hl,sp			;3531
	ld a,h			;3532
	ld hl,0002eh		;3533
	add hl,sp			;3536
	ld (hl),a			;3537   ; s46 = hi(&s-150)
	ld hl,00000h		;3538
	add hl,sp			;353b
	call mete_en_pila		;353c   ; pila[58] = &s0
	inc a			;353f
	nop			;3540
	ld hl,00029h		;3541
	add hl,sp			;3544
	call mete_en_pila		;3545   ; pila[72] = &s41
	ld c,d			;3548
	nop			;3549
	ld de,00080h		;354a
	ld a,01ah		;354d   ; Funcion de MSX-DOS: 26
	call bdos		;354f   ; r12 = bdos(26)
	ld hl,mensaje_de_error_355C		;3552
	push hl			;3555
	ld hl,00028h		;3556
	add hl,sp			;3559
	push hl			;355a
	ret			;355b
mensaje_de_error_355C:
	ld hl,03574h		;355c   ; Primer parametro de mensaje_de_error: txt_3574
	call mensaje_de_error		;355f   ; mensaje_de_error(txt_3574)
	ld hl,(033ddh)		;3562   ; Primer parametro de mensaje_de_error: mensaje_de_error_v5
	call mensaje_de_error		;3565   ; mensaje_de_error(mensaje_de_error_v5)
	ld hl,00001h		;3568   ; Primer parametro de _exit: 1
	call _exit		;356b   ; r15 = _exit(1)
	ld hl,00056h		;356e
	add hl,sp			;3571
	ld sp,hl			;3572
	ret			;3573

; ----------------------------------------------------------------------
; DATOS txt_3574: "can't open:"
;   0x3574..0x3580  (12 bytes)
DATA_txt_3574:
	defb 063h,061h,06eh,027h,074h,020h,06fh,070h,065h,06eh,03ah,000h	; 3574  can't open:.

; ----------------------------------------------------------------------
; DATOS execl_v1: Variable de execl
;   0x3580..0x3581  (1 bytes)
DATA_execl_v1:
	defb 000h	; 3580

; ======================================================================
; CODIGO 0x3581..0x35d1  (80 bytes)
; ======================================================================


execl:		; Carga otro programa del disco y le da el mando
	ld hl,00004h		;3581
	add hl,sp			;3584
	ld c,l			;3585
	ld b,h			;3586
	call pila_4		;3587
	ld e,c			;358a
	ld d,b			;358b
	jp execv		;358c   ; -> execv
cierra_todo:
	ld de,0484bh		;358f   ; DE = free_v3
cierra_todo_3592:
	ld hl,048e1h		;3592   ; free_v6
	ld a,e			;3595
	sub l			;3596
	ld a,d			;3597
	sbc a,h			;3598
	jp nc,cierra_todo_35AF		;3599   ; HL = free_v6; if (DE >= free_v6u) a 0x35AF
	push de			;359c
	ld a,(de)			;359d
	or a			;359e
	jp z,cierra_todo_35A6		;359f   ; s0 = DE; if (!*DE) a 0x35A6
	ex de,hl			;35a2
	call fclose		;35a3   ; fclose(DE)
cierra_todo_35A6:
	pop de			;35a6
	ld hl,0000fh		;35a7
	add hl,de			;35aa
	ex de,hl			;35ab
	jp cierra_todo_3592		;35ac   ; DE = s0+15; a 0x3592
cierra_todo_35AF:
	ld bc,00000h		;35af   ; BC = 0
cierra_todo_35B2:
	ld a,c			;35b2
	sub 014h		;35b3
	ld a,b			;35b5
	sbc a,000h		;35b6
	ret nc			;35b8   ; if (BC >= 20) vuelve
	push bc			;35b9
	ld l,c			;35ba
	ld h,b			;35bb
	add hl,hl			;35bc
	ld de,04823h		;35bd   ; free_v2
	add hl,de			;35c0
	ld a,(hl)			;35c1
	inc hl			;35c2
	or (hl)			;35c3
	jp z,cierra_todo_35CC		;35c4   ; s0 = BC; DE = free_v2; if (free_v2[BC] == 0) a 0x35CC
	ld l,c			;35c7   ; Primer parametro de close: BC
	ld h,b			;35c8
	call close		;35c9   ; close(BC, DE, s0)
cierra_todo_35CC:
	pop bc			;35cc   ; Fuera de la pila: un parametro
	inc bc			;35cd
	jp cierra_todo_35B2		;35ce   ; BC = s0+1; a 0x35B2

; ----------------------------------------------------------------------
; DATOS fwrite_v1: Variable de fwrite
;   0x35d1..0x35d3  (2 bytes)
DATA_fwrite_v1:
	defb 000h,000h	; 35d1

; ----------------------------------------------------------------------
; DATOS fwrite_v2: Variable de fwrite
;   0x35d3..0x35d5  (2 bytes)
DATA_fwrite_v2:
	defb 000h,000h	; 35d3

; ----------------------------------------------------------------------
; DATOS fwrite_v3: Variable de fwrite
;   0x35d5..0x35d7  (2 bytes)
DATA_fwrite_v3:
	defb 000h,000h	; 35d5

; ----------------------------------------------------------------------
; DATOS fwrite_v4: Variable de fwrite
;   0x35d7..0x35d9  (2 bytes)
DATA_fwrite_v4:
	defb 000h,000h	; 35d7

; ----------------------------------------------------------------------
; DATOS fwrite_v5: Variable de fwrite
;   0x35d9..0x35db  (2 bytes)
DATA_fwrite_v5:
	defb 000h,000h	; 35d9

; ======================================================================
; CODIGO 0x35db..0x363b  (96 bytes)
; ======================================================================


fwrite:
	ld (035d9h),hl		;35db   ; fwrite_v5 = HL
	ex de,hl			;35de
	ld (035d7h),hl		;35df   ; fwrite_v4 = DE
	ld l,c			;35e2
	ld h,b			;35e3
	ld (035d5h),hl		;35e4   ; fwrite_v3 = BC
	ld (035d3h),hl		;35e7   ; fwrite_v2 = BC
fwrite_35EA:
	ld hl,(035d3h)		;35ea   ; fwrite_v2
	ld a,l			;35ed
	or h			;35ee
	jp z,fwrite_3637		;35ef   ; if (fwrite_v2 == 0) a 0x3637
	ld hl,(035d7h)		;35f2   ; fwrite_v4
	ld (035d1h),hl		;35f5   ; fwrite_v1 = fwrite_v4
fwrite_35F8:
	ld hl,(035d1h)		;35f8   ; fwrite_v1
	ld a,l			;35fb
	or h			;35fc
	jp z,fwrite_362D		;35fd   ; if (fwrite_v1 == 0) a 0x362D
	call pila_4		;3600
	ex de,hl			;3603
	ld hl,(035d9h)		;3604   ; fwrite_v5
	ld a,(hl)			;3607   ; Primer parametro de fputc: *fwrite_v5
	inc hl			;3608   ; Segundo parametro de fputc: fwrite_v5+1
	ld (035d9h),hl		;3609   ; fwrite_v5++
	call fputc		;360c   ; r1 = fputc(*fwrite_v5, fwrite_v5+1, arg4)
	ld a,l			;360f
	and h			;3610
	inc a			;3611
	jp nz,fwrite_3623		;3612   ; if (r1 != -1) a 0x3623
	ld hl,(035d3h)		;3615   ; fwrite_v2
	ex de,hl			;3618
	ld hl,(035d5h)		;3619   ; fwrite_v3
	ld a,l			;361c
	sub e			;361d
	ld l,a			;361e
	ld a,h			;361f
	sbc a,d			;3620
	ld h,a			;3621
	ret			;3622
fwrite_3623:
	ld hl,(035d1h)		;3623   ; fwrite_v1
	dec hl			;3626
	ld (035d1h),hl		;3627   ; fwrite_v1--
	jp fwrite_35F8		;362a   ; a 0x35F8
fwrite_362D:
	ld hl,(035d3h)		;362d   ; fwrite_v2
	dec hl			;3630
	ld (035d3h),hl		;3631   ; fwrite_v2--
	jp fwrite_35EA		;3634   ; a 0x35EA
fwrite_3637:
	ld hl,(035d5h)		;3637   ; fwrite_v3
	ret			;363a

; ----------------------------------------------------------------------
; DATOS fread_v1: Variable de fread
;   0x363b..0x363d  (2 bytes)
DATA_fread_v1:
	defb 000h,000h	; 363b

; ----------------------------------------------------------------------
; DATOS fread_v2: Variable de fread
;   0x363d..0x363f  (2 bytes)
DATA_fread_v2:
	defb 000h,000h	; 363d

; ----------------------------------------------------------------------
; DATOS fread_v3: Variable de fread
;   0x363f..0x3641  (2 bytes)
DATA_fread_v3:
	defb 000h,000h	; 363f

; ----------------------------------------------------------------------
; DATOS fread_v4: Variable de fread
;   0x3641..0x3643  (2 bytes)
DATA_fread_v4:
	defb 000h,000h	; 3641

; ----------------------------------------------------------------------
; DATOS fread_v5: Variable de fread
;   0x3643..0x3645  (2 bytes)
DATA_fread_v5:
	defb 000h,000h	; 3643

; ======================================================================
; CODIGO 0x3645..0x36a5  (96 bytes)
; ======================================================================


fread:
	ld (03643h),hl		;3645   ; fread_v5 = HL
	ex de,hl			;3648
	ld (03641h),hl		;3649   ; fread_v4 = DE
	ld l,c			;364c
	ld h,b			;364d
	ld (0363fh),hl		;364e   ; fread_v3 = BC
	ld (0363dh),hl		;3651   ; fread_v2 = BC
fread_3654:
	ld hl,(0363dh)		;3654   ; fread_v2
	ld a,l			;3657
	or h			;3658
	jp z,fread_36A1		;3659   ; if (fread_v2 == 0) a 0x36A1
	ld hl,(03641h)		;365c   ; fread_v4
	ld (0363bh),hl		;365f   ; fread_v1 = fread_v4
fread_3662:
	ld hl,(0363bh)		;3662   ; fread_v1
	ld a,l			;3665
	or h			;3666
	jp z,fread_3697		;3667   ; if (fread_v1 == 0) a 0x3697
	call pila_4		;366a
	call fgetc		;366d   ; r1 = fgetc(arg4)
	ld a,l			;3670
	and h			;3671
	inc a			;3672
	jp nz,fread_3684		;3673   ; L = (char)r1; if (r1 != -1) a 0x3684
	ld hl,(0363dh)		;3676   ; fread_v2
	ex de,hl			;3679
	ld hl,(0363fh)		;367a   ; fread_v3
	ld a,l			;367d
	sub e			;367e
	ld l,a			;367f
	ld a,h			;3680
	sbc a,d			;3681
	ld h,a			;3682
	ret			;3683   ; vuelve con fread_v3-fread_v2
fread_3684:
	ld a,l			;3684
	ld hl,(03643h)		;3685   ; fread_v5
	ld (hl),a			;3688   ; *fread_v5 = (char)HL
	inc hl			;3689
	ld (03643h),hl		;368a   ; fread_v5++
	ld hl,(0363bh)		;368d   ; fread_v1
	dec hl			;3690
	ld (0363bh),hl		;3691   ; fread_v1--
	jp fread_3662		;3694   ; a 0x3662
fread_3697:
	ld hl,(0363dh)		;3697   ; fread_v2
	dec hl			;369a
	ld (0363dh),hl		;369b   ; fread_v2--
	jp fread_3654		;369e   ; a 0x3654
fread_36A1:
	ld hl,(0363fh)		;36a1   ; fread_v3
	ret			;36a4   ; vuelve con fread_v3

; ----------------------------------------------------------------------
; DATOS freopen_v1: Variable de freopen
;   0x36a5..0x36a7  (2 bytes)
DATA_freopen_v1:
	defb 000h,000h	; 36a5

; ----------------------------------------------------------------------
; DATOS freopen_v2: Variable de freopen
;   0x36a7..0x36a9  (2 bytes)
DATA_freopen_v2:
	defb 000h,000h	; 36a7

; ----------------------------------------------------------------------
; DATOS freopen_v3: Variable de freopen
;   0x36a9..0x36ab  (2 bytes)
DATA_freopen_v3:
	defb 000h,000h	; 36a9

; ======================================================================
; CODIGO 0x36ab..0x36da  (47 bytes)
; ======================================================================


freopen:
	ld (036a9h),hl		;36ab   ; freopen_v3 = HL
	ex de,hl			;36ae
	ld (036a7h),hl		;36af   ; freopen_v2 = DE
	ld l,c			;36b2
	ld h,b			;36b3
	ld (036a5h),hl		;36b4   ; freopen_v1 = BC
	ld a,(hl)			;36b7
	or a			;36b8
	jp z,freopen_36CB		;36b9   ; DE = HL; if (!*BC) a 0x36CB
	ld hl,(036a5h)		;36bc   ; Fichero abierto: freopen_v1
	call fclose		;36bf   ; r1 = fclose(freopen_v1)
	ld a,l			;36c2
	or h			;36c3
	jp z,freopen_36CB		;36c4   ; if (r1 == 0) a 0x36CB
	ld hl,00000h		;36c7
	ret			;36ca   ; vuelve con 0
freopen_36CB:
	ld hl,(036a5h)		;36cb   ; freopen_v1
	ld c,l			;36ce
	ld b,h			;36cf
	ld hl,(036a7h)		;36d0   ; freopen_v2
	ex de,hl			;36d3
	ld hl,(036a9h)		;36d4   ; freopen_v3
	jp abre_en		;36d7   ; vuelve con abre_en(freopen_v3, freopen_v2, freopen_v1)

; ----------------------------------------------------------------------
; DATOS fclose_v1: Variable de fclose
;   0x36da..0x36dc  (2 bytes)
DATA_fclose_v1:
	defb 000h,000h	; 36da

; ======================================================================
; CODIGO 0x36dc..0x3725  (73 bytes)
; ======================================================================


fclose:
	ld (036dah),hl		;36dc   ; fclose_v1 = HL
	ld a,l			;36df
	or h			;36e0
	jp nz,fclose_36E8		;36e1   ; if (HL != 0) a 0x36E8
	ld hl,0ffffh		;36e4
	ret			;36e7   ; vuelve con -1
fclose_36E8:
	ld hl,(036dah)		;36e8   ; Primer parametro de fflush: fclose_v1
	call fflush		;36eb   ; r1 = fflush(fclose_v1)
	push hl			;36ee
	ld hl,(036dah)		;36ef   ; fclose_v1
	ld de,0000eh		;36f2
	add hl,de			;36f5
	ld a,(hl)			;36f6
	or a			;36f7
	jp z,fclose_3709		;36f8   ; s0 = r1; if (!*(fclose_v1+14)) a 0x3709
	ld hl,(036dah)		;36fb   ; fclose_v1
	ld de,00007h		;36fe
	add hl,de			;3701
	ld e,(hl)			;3702   ; Que: *(int*)(fclose_v1+7)
	inc hl			;3703   ; Segundo parametro: fclose_v1+8
	ld d,(hl)			;3704
	ex de,hl			;3705
	call free		;3706   ; free(*(int*)(fclose_v1+7), fclose_v1+8)
fclose_3709:
	pop de			;3709
	ld a,e			;370a
	or d			;370b
	jp nz,fclose_371E		;370c   ; DE = s0; if (DE != 0) a 0x371E
	ld hl,(036dah)		;370f   ; fclose_v1
	ld de,0000bh		;3712
	add hl,de			;3715
	ld e,(hl)			;3716   ; Primer parametro de close: *(int*)(fclose_v1+11)
	inc hl			;3717   ; Segundo parametro de close: fclose_v1+12
	ld d,(hl)			;3718
	ex de,hl			;3719
	call close		;371a   ; r3 = close(*(int*)(fclose_v1+11), fclose_v1+12)
	ex de,hl			;371d   ; DE = r3
fclose_371E:
	ld hl,(036dah)		;371e   ; fclose_v1
	ld (hl),000h		;3721   ; *fclose_v1 = 0
	ex de,hl			;3723
	ret			;3724   ; vuelve con DE

; ----------------------------------------------------------------------
; DATOS fopen_v1: Variable de fopen
;   0x3725..0x3727  (2 bytes)
DATA_fopen_v1:
	defb 000h,000h	; 3725

; ----------------------------------------------------------------------
; DATOS fopen_v2: Variable de fopen
;   0x3727..0x3729  (2 bytes)
DATA_fopen_v2:
	defb 000h,000h	; 3727

; ======================================================================
; CODIGO 0x3729..0x3764  (59 bytes)
; ======================================================================


fopen:
	ld (03727h),hl		;3729   ; fopen_v2 = HL
	ex de,hl			;372c
	ld (03725h),hl		;372d   ; fopen_v1 = DE
	ld de,0484bh		;3730   ; DE = free_v3
fopen_3733:
	ld hl,048e1h		;3733   ; free_v6
	ld a,e			;3736
	sub l			;3737
	ld a,d			;3738
	sbc a,h			;3739
	jp nc,fopen_374A		;373a   ; if (DE >= free_v6u) a 0x374A
	ld a,(de)			;373d
	or a			;373e
	jp z,fopen_374A		;373f   ; if (!*DE) a 0x374A
	ld hl,0000fh		;3742
	add hl,de			;3745
	ex de,hl			;3746
	jp fopen_3733		;3747   ; DE = DE+15; a 0x3733
fopen_374A:
	ld hl,048e1h		;374a   ; free_v6
	ld a,e			;374d
	sub l			;374e
	ld a,d			;374f
	sbc a,h			;3750
	jp c,fopen_3758		;3751   ; if (DE < free_v6u) a 0x3758
	ld hl,00000h		;3754
	ret			;3757   ; vuelve con 0
fopen_3758:
	ld c,e			;3758
	ld b,d			;3759
	ld hl,(03725h)		;375a   ; fopen_v1
	ex de,hl			;375d
	ld hl,(03727h)		;375e   ; fopen_v2
	jp abre_en		;3761   ; vuelve con abre_en(fopen_v2, fopen_v1, DE)

; ----------------------------------------------------------------------
; DATOS abre_en_v1: Variable de abre_en
;   0x3764..0x3766  (2 bytes)
DATA_abre_en_v1:
	defb 000h,000h	; 3764

; ----------------------------------------------------------------------
; DATOS abre_en_v2: Variable de abre_en
;   0x3766..0x3768  (2 bytes)
DATA_abre_en_v2:
	defb 000h,000h	; 3766

; ----------------------------------------------------------------------
; DATOS abre_en_v3: Variable de abre_en
;   0x3768..0x376a  (2 bytes)
DATA_abre_en_v3:
	defb 000h,000h	; 3768

; ----------------------------------------------------------------------
; DATOS abre_en_v4: Variable de abre_en
;   0x376a..0x376c  (2 bytes)
DATA_abre_en_v4:
	defb 000h,000h	; 376a

; ======================================================================
; CODIGO 0x376c..0x38d6  (362 bytes)
; ======================================================================


abre_en:
	ld (0376ah),hl		;376c   ; abre_en_v4 = HL
	ex de,hl			;376f
	ld (03768h),hl		;3770   ; abre_en_v3 = DE
	ld l,c			;3773
	ld h,b			;3774
	ld (03766h),hl		;3775   ; abre_en_v2 = BC
	ld hl,(03768h)		;3778   ; abre_en_v3
	ld (03764h),hl		;377b   ; abre_en_v1 = abre_en_v3
	ld a,(hl)			;377e
	inc hl			;377f
	ld (03764h),hl		;3780   ; abre_en_v1 = abre_en_v3+1
	cp 072h		;3783
	jp z,abre_en_3795		;3785   ; A = *abre_en_v3; if (*abre_en_v3 == 114'r') a 0x3795
	cp 077h		;3788
	jp z,abre_en_37BC		;378a   ; if (A == 119'w') a 0x37BC
	cp 061h		;378d
	jp z,abre_en_37E0		;378f   ; if (A == 97'a') a 0x37E0
	jp abre_en_381F		;3792   ; a 0x381F
abre_en_3795:
	ld de,00000h		;3795   ; Segundo parametro de open: 0
	ld hl,(0376ah)		;3798   ; Primer parametro de open: abre_en_v4
	call open		;379b   ; r1 = open(abre_en_v4, 0)
	ld c,l			;379e
	ld b,h			;379f
	ld hl,(03766h)		;37a0   ; abre_en_v2
	ld de,0000bh		;37a3
	add hl,de			;37a6
	ld (hl),c			;37a7
	inc hl			;37a8
	ld (hl),b			;37a9   ; *(int*)(abre_en_v2+11) = r1
	ld a,c			;37aa
	and b			;37ab
	inc a			;37ac
	jp nz,abre_en_37B4		;37ad   ; if (r1 != -1) a 0x37B4
	ld hl,00000h		;37b0
	ret			;37b3   ; vuelve con 0
abre_en_37B4:
	ld hl,(03766h)		;37b4   ; abre_en_v2
	ld (hl),001h		;37b7   ; *abre_en_v2 = 1
	jp abre_en_3823		;37b9   ; a 0x3823
abre_en_37BC:
	ld hl,(0376ah)		;37bc   ; Primer parametro de creat: abre_en_v4
	call creat		;37bf   ; r2 = creat(abre_en_v4)
	ld c,l			;37c2
	ld b,h			;37c3
	ld hl,(03766h)		;37c4   ; abre_en_v2
	ld de,0000bh		;37c7
	add hl,de			;37ca
	ld (hl),c			;37cb
	inc hl			;37cc
	ld (hl),b			;37cd   ; *(int*)(abre_en_v2+11) = r2
	ld a,c			;37ce
	and b			;37cf
	inc a			;37d0
	jp nz,abre_en_37D8		;37d1   ; if (r2 != -1) a 0x37D8
	ld hl,00000h		;37d4
	ret			;37d7   ; vuelve con 0
abre_en_37D8:
	ld hl,(03766h)		;37d8   ; abre_en_v2
	ld (hl),002h		;37db   ; *abre_en_v2 = 2
	jp abre_en_3823		;37dd   ; a 0x3823
abre_en_37E0:
	ld de,00001h		;37e0   ; Segundo parametro de open: 1
	ld hl,(0376ah)		;37e3   ; Primer parametro de open: abre_en_v4
	call open		;37e6   ; r3 = open(abre_en_v4, 1)
	ld c,l			;37e9
	ld b,h			;37ea
	ld hl,(03766h)		;37eb   ; abre_en_v2
	ld de,0000bh		;37ee
	add hl,de			;37f1
	ld (hl),c			;37f2
	inc hl			;37f3
	ld (hl),b			;37f4   ; *(int*)(abre_en_v2+11) = r3
	ld a,c			;37f5
	and b			;37f6
	inc a			;37f7
	jp nz,abre_en_3817		;37f8   ; if (r3 != -1) a 0x3817
	ld hl,(0376ah)		;37fb   ; Primer parametro de creat: abre_en_v4
	call creat		;37fe   ; r4 = creat(abre_en_v4)
	ld c,l			;3801
	ld b,h			;3802
	ld hl,(03766h)		;3803   ; abre_en_v2
	ld de,0000bh		;3806
	add hl,de			;3809
	ld (hl),c			;380a
	inc hl			;380b
	ld (hl),b			;380c   ; *(int*)(abre_en_v2+11) = r4
	ld a,c			;380d
	and b			;380e
	inc a			;380f
	jp nz,abre_en_3817		;3810   ; if (r4 != -1) a 0x3817
	ld hl,00000h		;3813
	ret			;3816   ; vuelve con 0
abre_en_3817:
	ld hl,(03766h)		;3817   ; abre_en_v2
	ld (hl),002h		;381a   ; *abre_en_v2 = 2
	jp abre_en_3823		;381c   ; a 0x3823
abre_en_381F:
	ld hl,00000h		;381f
	ret			;3822   ; vuelve con 0
abre_en_3823:
	ld hl,(03764h)		;3823   ; abre_en_v1
	ld a,(hl)			;3826
	cp 02bh		;3827
	jp nz,abre_en_384E		;3829   ; if (*abre_en_v1 != 43'+') a 0x384E
	ld hl,(03764h)		;382c   ; abre_en_v1
	inc hl			;382f
	ld (03764h),hl		;3830   ; abre_en_v1++
	ld hl,(03766h)		;3833   ; abre_en_v2
	ld a,003h		;3836
	or (hl)			;3838
	ld (hl),a			;3839   ; *abre_en_v2 = 3|*abre_en_v2
	ld hl,(03766h)		;383a   ; abre_en_v2
	ld de,0000bh		;383d
	add hl,de			;3840
	ld e,(hl)			;3841   ; Primer parametro de fcb_de: *(int*)(abre_en_v2+11)
	inc hl			;3842   ; Segundo parametro de fcb_de: abre_en_v2+12
	ld d,(hl)			;3843
	ex de,hl			;3844
	call fcb_de		;3845   ; fcb_de(*(int*)(abre_en_v2+11), abre_en_v2+12)
	ld de,00025h		;3848
	add hl,de			;384b
	ld (hl),003h		;384c   ; *(r5+37) = 3
abre_en_384E:
	ld hl,(03764h)		;384e   ; abre_en_v1
	ld a,(hl)			;3851
	cp 062h		;3852
	jp nz,abre_en_385E		;3854   ; if (*abre_en_v1 != 98'b') a 0x385E
	ld hl,(03766h)		;3857   ; abre_en_v2
	ld a,010h		;385a
	or (hl)			;385c
	ld (hl),a			;385d   ; *abre_en_v2 = 16|*abre_en_v2
abre_en_385E:
	ld hl,(03766h)		;385e   ; abre_en_v2
	ld de,0000bh		;3861
	add hl,de			;3864
	ld e,(hl)			;3865   ; Primer parametro de es_dispositivo: *(int*)(abre_en_v2+11)
	inc hl			;3866   ; Segundo parametro de es_dispositivo: abre_en_v2+12
	ld d,(hl)			;3867
	ex de,hl			;3868
	call es_dispositivo		;3869   ; r6 = es_dispositivo(*(int*)(abre_en_v2+11), abre_en_v2+12)
	or a			;386c
	jp z,abre_en_3876		;386d   ; if (!r6) a 0x3876
	ld bc,00000h		;3870
	jp abre_en_3879		;3873   ; BC = 0; a 0x3879
abre_en_3876:
	ld bc,00400h		;3876   ; BC = 1024
abre_en_3879:
	ld hl,(03766h)		;3879   ; abre_en_v2
	ld de,00009h		;387c
	add hl,de			;387f
	ld (hl),c			;3880
	inc hl			;3881
	ld (hl),b			;3882   ; *(int*)(abre_en_v2+9) = BC
	ld hl,(03766h)		;3883   ; abre_en_v2
	ld de,00007h		;3886
	add hl,de			;3889
	ld de,00000h		;388a
	ld (hl),e			;388d
	inc hl			;388e
	ld (hl),d			;388f   ; *(int*)(abre_en_v2+7) = 0
	ld hl,(03766h)		;3890   ; abre_en_v2
	inc hl			;3893
	ld (hl),e			;3894
	inc hl			;3895
	ld (hl),d			;3896   ; *(int*)(abre_en_v2+1) = 0
	ld hl,(03766h)		;3897   ; abre_en_v2
	ld de,0000eh		;389a
	add hl,de			;389d
	ld (hl),000h		;389e   ; *(abre_en_v2+14) = 0
	ld hl,(03766h)		;38a0   ; abre_en_v2
	ld de,00005h		;38a3
	add hl,de			;38a6
	ld de,00000h		;38a7
	ld (hl),e			;38aa
	inc hl			;38ab
	ld (hl),d			;38ac   ; *(int*)(abre_en_v2+5) = 0
	ld hl,(03766h)		;38ad   ; abre_en_v2
	inc hl			;38b0
	inc hl			;38b1
	inc hl			;38b2
	ld (hl),e			;38b3
	inc hl			;38b4
	ld (hl),d			;38b5   ; *(int*)(abre_en_v2+3) = 0
	ld hl,(03768h)		;38b6   ; abre_en_v3
	ld a,(hl)			;38b9
	cp 061h		;38ba
	jp nz,abre_en_38D2		;38bc   ; if (*abre_en_v3 != 97'a') a 0x38D2
	ld hl,00000h		;38bf
	push hl			;38c2   ; Cuarto parametro de fseek: 0
	ld hl,00000h		;38c3
	push hl			;38c6   ; Tercer parametro de fseek: 0
	ld de,00002h		;38c7   ; Segundo parametro de fseek: 2
	ld hl,(03766h)		;38ca   ; Primer parametro de fseek: abre_en_v2
	call fseek		;38cd   ; fseek(abre_en_v2, 2, 0, 0)
	pop bc			;38d0   ; Fuera de la pila: un parametro
	pop bc			;38d1   ; Fuera de la pila: un parametro
abre_en_38D2:
	ld hl,(03766h)		;38d2   ; abre_en_v2
	ret			;38d5   ; vuelve con abre_en_v2

; ----------------------------------------------------------------------
; DATOS fseek_v1: Variable de fseek
;   0x38d6..0x38d8  (2 bytes)
DATA_fseek_v1:
	defb 000h,000h	; 38d6

; ----------------------------------------------------------------------
; DATOS fseek_v2: Variable de fseek
;   0x38d8..0x38da  (2 bytes)
DATA_fseek_v2:
	defb 000h,000h	; 38d8

; ======================================================================
; CODIGO 0x38da..0x3924  (74 bytes)
; ======================================================================


fseek:
	ld (038d8h),hl		;38da   ; fseek_v2 = HL
	ex de,hl			;38dd
	ld (038d6h),hl		;38de   ; fseek_v1 = DE
	ld hl,(038d8h)		;38e1   ; Primer parametro de fflush: fseek_v2
	call fflush		;38e4   ; fflush(fseek_v2)
	ld hl,(038d8h)		;38e7   ; fseek_v2
	ld a,0f3h		;38ea
	and (hl)			;38ec
	ld (hl),a			;38ed   ; *fseek_v2 = 243&*fseek_v2
	ld hl,00002h		;38ee
	add hl,sp			;38f1   ; Primer parametro de largo_mete: &s2
	call largo_mete		;38f2   ; largo_mete(&s2)
	ld hl,(038d6h)		;38f5   ; fseek_v1
	ld a,l			;38f8
	sub 002h		;38f9
	or h			;38fb
	jp nz,fseek_390E		;38fc   ; if (fseek_v1 != 2) a 0x390E
	ld hl,(038d8h)		;38ff   ; fseek_v2
	ld a,(hl)			;3902
	and 010h		;3903
	jp nz,fseek_390E		;3905   ; if ((*fseek_v2&16)) a 0x390E
	ld hl,00003h		;3908
	jp fseek_3911		;390b   ; HL = 3; a 0x3911
fseek_390E:
	ld hl,(038d6h)		;390e   ; HL = fseek_v1
fseek_3911:
	push hl			;3911
	ld hl,(038d8h)		;3912   ; fseek_v2
	ld de,0000bh		;3915
	add hl,de			;3918
	ld e,(hl)			;3919   ; Primer parametro de lseek: *(int*)(fseek_v2+11)
	inc hl			;391a
	ld d,(hl)			;391b
	ex de,hl			;391c
	pop de			;391d   ; Segundo parametro de lseek: HL
	call lseek		;391e   ; r3 = lseek(*(int*)(fseek_v2+11), HL)
	pop bc			;3921   ; Fuera de la pila: un parametro
	pop bc			;3922   ; Fuera de la pila: un parametro
	ret			;3923

; ----------------------------------------------------------------------
; DATOS getc_v1: Variable de getc
;   0x3924..0x3926  (2 bytes)
DATA_getc_v1:
	defb 000h,000h	; 3924

; ----------------------------------------------------------------------
; DATOS getc_v2: Variable de getc
;   0x3926..0x3928  (2 bytes)
DATA_getc_v2:
	defb 000h,000h	; 3926

; ======================================================================
; CODIGO 0x3928..0x3a1e  (246 bytes)
; ======================================================================


getc:
	ld (03924h),hl		;3928   ; getc_v1 = HL
getc_392B:
	ld hl,(03924h)		;392b   ; getc_v1
	inc hl			;392e
	inc hl			;392f
	inc hl			;3930
	ld a,(hl)			;3931
	sub 001h		;3932
	ld (hl),a			;3934
	inc hl			;3935
	ld a,(hl)			;3936
	sbc a,000h		;3937
	ld (hl),a			;3939   ; *(int*)(getc_v1+3)--
	ld d,(hl)			;393a
	dec hl			;393b
	ld e,(hl)			;393c
	inc d			;393d
	dec d			;393e
	jp p,getc_39DB		;393f   ; if (*(int*)(getc_v1+3) >= 0) a 0x39DB
	ld hl,(03924h)		;3942   ; getc_v1
	inc hl			;3945
	inc hl			;3946
	inc hl			;3947
	ld de,00000h		;3948
	ld (hl),e			;394b
	inc hl			;394c
	ld (hl),d			;394d   ; *(int*)(getc_v1+3) = 0
	ld hl,(03924h)		;394e   ; getc_v1
	ld a,(hl)			;3951
	and 004h		;3952
	jp nz,getc_396B		;3954   ; if ((*getc_v1&4)) a 0x396B
	ld hl,(03924h)		;3957   ; getc_v1
	ld a,(hl)			;395a
	and 001h		;395b
	jp z,getc_396B		;395d   ; if (!(*getc_v1&1)) a 0x396B
	ld hl,(03924h)		;3960   ; Primer parametro de fflush: getc_v1
	call fflush		;3963   ; r1 = fflush(getc_v1)
	ld a,l			;3966
	or h			;3967
	jp z,getc_396F		;3968   ; if (r1 == 0) a 0x396F
getc_396B:
	ld hl,0ffffh		;396b
	ret			;396e   ; vuelve con -1
getc_396F:
	ld hl,(03924h)		;396f   ; Primer parametro de pide_buffer: getc_v1
	call pide_buffer		;3972   ; pide_buffer(getc_v1)
	ld hl,(03924h)		;3975   ; getc_v1
	ld de,00009h		;3978
	add hl,de			;397b
	ld e,(hl)			;397c   ; Primer parametro de max: *(int*)(getc_v1+9)
	inc hl			;397d
	ld d,(hl)			;397e
	ex de,hl			;397f
	ld de,00001h		;3980   ; Segundo parametro de max: 1
	call max		;3983   ; r3 = max(*(int*)(getc_v1+9), 1)
	ld c,l			;3986   ; Tercer parametro de read: r3
	ld b,h			;3987
	ld hl,(03924h)		;3988   ; getc_v1
	ld de,00007h		;398b
	add hl,de			;398e
	ld e,(hl)			;398f
	inc hl			;3990
	ld d,(hl)			;3991
	push de			;3992
	ld hl,(03924h)		;3993   ; getc_v1
	ld de,0000bh		;3996
	add hl,de			;3999
	ld e,(hl)			;399a   ; Primer parametro de read: *(int*)(getc_v1+11)
	inc hl			;399b
	ld d,(hl)			;399c
	ex de,hl			;399d
	pop de			;399e   ; Segundo parametro de read: *(int*)(getc_v1+7)
	call read		;399f   ; r4 = read(*(int*)(getc_v1+11), *(int*)(getc_v1+7), r3)
	ex de,hl			;39a2
	ld hl,(03924h)		;39a3   ; getc_v1
	inc hl			;39a6
	inc hl			;39a7
	inc hl			;39a8
	ld (hl),e			;39a9
	inc hl			;39aa
	ld (hl),d			;39ab   ; *(int*)(getc_v1+3) = r4
	ld hl,00000h		;39ac
	call compara_con_signo		;39af
	jp c,getc_39C0		;39b2   ; if (0 < r4) a 0x39C0
	ld hl,(03924h)		;39b5   ; getc_v1
	ld a,004h		;39b8
	or (hl)			;39ba
	ld (hl),a			;39bb   ; *getc_v1 = 4|*getc_v1
	ld hl,0ffffh		;39bc
	ret			;39bf   ; vuelve con -1
getc_39C0:
	ld hl,(03924h)		;39c0   ; getc_v1
	ld a,020h		;39c3
	or (hl)			;39c5
	ld (hl),a			;39c6   ; *getc_v1 = 32|*getc_v1
	ld hl,(03924h)		;39c7   ; getc_v1
	ld de,00007h		;39ca
	add hl,de			;39cd
	ld e,(hl)			;39ce
	inc hl			;39cf
	ld d,(hl)			;39d0
	ld hl,(03924h)		;39d1   ; getc_v1
	inc hl			;39d4
	ld (hl),e			;39d5
	inc hl			;39d6
	ld (hl),d			;39d7   ; *(int*)(getc_v1+1) = *(int*)(getc_v1+7)
	jp getc_392B		;39d8   ; a 0x392B
getc_39DB:
	ld hl,(03924h)		;39db   ; getc_v1
	inc hl			;39de
	ld a,(hl)			;39df
	add a,001h		;39e0
	ld (hl),a			;39e2
	inc hl			;39e3
	ld a,(hl)			;39e4
	adc a,000h		;39e5
	ld (hl),a			;39e7   ; *(int*)(getc_v1+1)++
	ld d,(hl)			;39e8
	dec hl			;39e9
	ld e,(hl)			;39ea
	dec de			;39eb
	ld a,(de)			;39ec
	ld l,a			;39ed
	ld h,000h		;39ee
	ret			;39f0   ; vuelve con *(*(int*)(getc_v1+1)-1)
fgetc:
	ld (03926h),hl		;39f1   ; getc_v2 = HL
	ld a,(hl)			;39f4
	and 010h		;39f5
	jp z,fgetc_3A00		;39f7   ; if (!(*HL&16)) a 0x3A00
	ld hl,(03926h)		;39fa   ; getc_v2
	jp getc		;39fd   ; vuelve con getc(getc_v2)
fgetc_3A00:
	ld hl,(03926h)		;3a00   ; Primer parametro de getc: getc_v2
	call getc		;3a03   ; r1 = getc(getc_v2)
	ld a,l			;3a06
	sub 00dh		;3a07
	or h			;3a09
	jp z,fgetc_3A00		;3a0a   ; HL = r1; if (HL == 13) a 0x3A00
	ld a,l			;3a0d
	sub 01ah		;3a0e
	or h			;3a10
	ret nz			;3a11   ; if (HL != 26) vuelve con HL
	ld a,l			;3a12   ; Primer parametro de ungetc: (char)HL
	ld hl,(03926h)		;3a13   ; Tercer parametro de ungetc: getc_v2
	ex de,hl			;3a16
	call ungetc		;3a17   ; r2 = ungetc((char)HL, DE, getc_v2)
	ld hl,0ffffh		;3a1a
	ret			;3a1d   ; vuelve con -1

; ----------------------------------------------------------------------
; DATOS ungetc_v1: Variable de ungetc
;   0x3a1e..0x3a20  (2 bytes)
DATA_ungetc_v1:
	defb 000h,000h	; 3a1e

; ----------------------------------------------------------------------
; DATOS ungetc_v2: Variable de ungetc
;   0x3a20..0x3a21  (1 bytes)
DATA_ungetc_v2:
	defb 000h	; 3a20

; ======================================================================
; CODIGO 0x3a21..0x3a71  (80 bytes)
; ======================================================================


ungetc:
	ld (03a20h),a		;3a21   ; ungetc_v2 = A
	ex de,hl			;3a24
	ld (03a1eh),hl		;3a25   ; ungetc_v1 = DE
	ld a,(hl)			;3a28
	and 001h		;3a29
	jp z,ungetc_3A6D		;3a2b   ; if (!(*DE&1)) a 0x3A6D
	ld hl,(03a1eh)		;3a2e   ; ungetc_v1
	ld de,00007h		;3a31
	add hl,de			;3a34
	ld e,(hl)			;3a35
	inc hl			;3a36
	ld d,(hl)			;3a37
	ld hl,(03a1eh)		;3a38   ; ungetc_v1
	inc hl			;3a3b
	ld c,(hl)			;3a3c
	inc hl			;3a3d
	ld b,(hl)			;3a3e
	ld a,e			;3a3f
	sub c			;3a40
	ld a,d			;3a41
	sbc a,b			;3a42
	jp nc,ungetc_3A6D		;3a43   ; if (*(int*)(ungetc_v1+7) >= *(int*)(ungetc_v1+1)u) a 0x3A6D
	ld hl,(03a1eh)		;3a46   ; ungetc_v1
	inc hl			;3a49
	inc hl			;3a4a
	inc hl			;3a4b
	ld a,(hl)			;3a4c
	add a,001h		;3a4d
	ld (hl),a			;3a4f
	inc hl			;3a50
	ld a,(hl)			;3a51
	adc a,000h		;3a52
	ld (hl),a			;3a54   ; *(int*)(ungetc_v1+3)++
	ld hl,(03a1eh)		;3a55   ; ungetc_v1
	inc hl			;3a58
	ld a,(hl)			;3a59
	sub 001h		;3a5a
	ld (hl),a			;3a5c
	inc hl			;3a5d
	ld a,(hl)			;3a5e
	sbc a,000h		;3a5f
	ld (hl),a			;3a61   ; *(int*)(ungetc_v1+1)--
	ld d,(hl)			;3a62
	dec hl			;3a63
	ld e,(hl)			;3a64
	ld a,(03a20h)		;3a65   ; ungetc_v2
	ld (de),a			;3a68   ; **(int*)(ungetc_v1+1) = ungetc_v2
	ld l,a			;3a69
	ld h,000h		;3a6a
	ret			;3a6c
ungetc_3A6D:
	ld hl,0ffffh		;3a6d
	ret			;3a70

; ----------------------------------------------------------------------
; DATOS putc_v1: Variable de putc
;   0x3a71..0x3a73  (2 bytes)
DATA_putc_v1:
	defb 000h,000h	; 3a71

; ----------------------------------------------------------------------
; DATOS putc_v2: Variable de putc
;   0x3a73..0x3a74  (1 bytes)
DATA_putc_v2:
	defb 000h	; 3a73

; ======================================================================
; CODIGO 0x3a74..0x3b5f  (235 bytes)
; ======================================================================


putc:
	ld (03a73h),a		;3a74   ; putc_v2 = A
	ex de,hl			;3a77
	ld (03a71h),hl		;3a78   ; putc_v1 = DE
putc_3A7B:
	ld hl,(03a71h)		;3a7b   ; putc_v1
	ld de,00005h		;3a7e
	add hl,de			;3a81
	ld a,(hl)			;3a82
	sub 001h		;3a83
	ld (hl),a			;3a85
	inc hl			;3a86
	ld a,(hl)			;3a87
	sbc a,000h		;3a88
	ld (hl),a			;3a8a   ; *(int*)(putc_v1+5)--
	ld d,(hl)			;3a8b
	dec hl			;3a8c
	ld e,(hl)			;3a8d
	inc d			;3a8e
	dec d			;3a8f
	jp p,putc_3B2F		;3a90   ; if (*(int*)(putc_v1+5) >= 0) a 0x3B2F
	ld hl,(03a71h)		;3a93   ; putc_v1
	ld de,00005h		;3a96
	add hl,de			;3a99
	ld de,00000h		;3a9a
	ld (hl),e			;3a9d
	inc hl			;3a9e
	ld (hl),d			;3a9f   ; *(int*)(putc_v1+5) = 0
	ld hl,(03a71h)		;3aa0   ; putc_v1
	ld a,(hl)			;3aa3
	and 008h		;3aa4
	jp nz,putc_3ABD		;3aa6   ; if ((*putc_v1&8)) a 0x3ABD
	ld hl,(03a71h)		;3aa9   ; putc_v1
	ld a,(hl)			;3aac
	and 002h		;3aad
	jp z,putc_3ABD		;3aaf   ; if (!(*putc_v1&2)) a 0x3ABD
	ld hl,(03a71h)		;3ab2   ; Primer parametro de fflush: putc_v1
	call fflush		;3ab5   ; r1 = fflush(putc_v1)
	ld a,l			;3ab8
	or h			;3ab9
	jp z,putc_3AC1		;3aba   ; if (r1 == 0) a 0x3AC1
putc_3ABD:
	ld hl,0ffffh		;3abd
	ret			;3ac0   ; vuelve con -1
putc_3AC1:
	ld hl,(03a71h)		;3ac1   ; Primer parametro de pide_buffer: putc_v1
	call pide_buffer		;3ac4   ; pide_buffer(putc_v1)
	ld hl,(03a71h)		;3ac7   ; putc_v1
	ld de,00009h		;3aca
	add hl,de			;3acd
	ld a,(hl)			;3ace
	inc hl			;3acf
	or (hl)			;3ad0
	jp nz,putc_3B00		;3ad1   ; if (*(int*)(putc_v1+9) != 0) a 0x3B00
	ld bc,00001h		;3ad4   ; Tercer parametro de write: 1
	ld hl,(03a71h)		;3ad7   ; putc_v1
	ld de,0000bh		;3ada
	add hl,de			;3add
	ld e,(hl)			;3ade   ; Primer parametro de write: *(int*)(putc_v1+11)
	inc hl			;3adf
	ld d,(hl)			;3ae0
	ex de,hl			;3ae1
	ld de,03a73h		;3ae2   ; Segundo parametro de write: putc_v2
	call write		;3ae5   ; r3 = write(*(int*)(putc_v1+11), putc_v2, 1)
	ld a,l			;3ae8
	dec a			;3ae9
	or h			;3aea
	jp z,putc_3AF9		;3aeb   ; if (r3 == 1) a 0x3AF9
	ld hl,(03a71h)		;3aee   ; putc_v1
	ld a,008h		;3af1
	or (hl)			;3af3
	ld (hl),a			;3af4   ; *putc_v1 = 8|*putc_v1
	ld hl,0ffffh		;3af5
	ret			;3af8   ; vuelve con -1
putc_3AF9:
	ld hl,03a73h		;3af9   ; putc_v2
	ld l,(hl)			;3afc
	ld h,000h		;3afd
	ret			;3aff   ; vuelve con putc_v2
putc_3B00:
	ld hl,(03a71h)		;3b00   ; putc_v1
	ld a,040h		;3b03
	or (hl)			;3b05
	ld (hl),a			;3b06   ; *putc_v1 = 64|*putc_v1
	ld hl,(03a71h)		;3b07   ; putc_v1
	ld de,00007h		;3b0a
	add hl,de			;3b0d
	ld e,(hl)			;3b0e
	inc hl			;3b0f
	ld d,(hl)			;3b10
	ld hl,(03a71h)		;3b11   ; putc_v1
	inc hl			;3b14
	ld (hl),e			;3b15
	inc hl			;3b16
	ld (hl),d			;3b17   ; *(int*)(putc_v1+1) = *(int*)(putc_v1+7)
	ld hl,(03a71h)		;3b18   ; putc_v1
	ld de,00009h		;3b1b
	add hl,de			;3b1e
	ld c,(hl)			;3b1f
	inc hl			;3b20
	ld b,(hl)			;3b21
	ld hl,(03a71h)		;3b22   ; putc_v1
	ld de,00005h		;3b25
	add hl,de			;3b28
	ld (hl),c			;3b29
	inc hl			;3b2a
	ld (hl),b			;3b2b   ; *(int*)(putc_v1+5) = *(int*)(putc_v1+9)
	jp putc_3A7B		;3b2c   ; a 0x3A7B
putc_3B2F:
	ld hl,(03a71h)		;3b2f   ; putc_v1
	inc hl			;3b32
	ld a,(hl)			;3b33
	add a,001h		;3b34
	ld (hl),a			;3b36
	inc hl			;3b37
	ld a,(hl)			;3b38
	adc a,000h		;3b39
	ld (hl),a			;3b3b   ; *(int*)(putc_v1+1)++
	ld d,(hl)			;3b3c
	dec hl			;3b3d
	ld e,(hl)			;3b3e
	dec de			;3b3f
	ld a,(03a73h)		;3b40   ; putc_v2
	ld (de),a			;3b43   ; *(*(int*)(putc_v1+1)-1) = putc_v2
	ld l,a			;3b44
	ld h,000h		;3b45
	ret			;3b47   ; vuelve con putc_v2
fputc:
	push de			;3b48
	push af			;3b49
	cp 00ah		;3b4a
	jp nz,fputc_3B5A		;3b4c   ; s0 = DE; s1 = A; if (A != 10) a 0x3B5A
	ld a,(de)			;3b4f
	and 010h		;3b50
	jp nz,fputc_3B5A		;3b52   ; if ((*DE&16)) a 0x3B5A
	ld a,00dh		;3b55   ; Primer parametro de putc: 13
	call putc		;3b57   ; r1 = putc(13, HL, DE); HL = r1
fputc_3B5A:
	pop af			;3b5a
	pop de			;3b5b
	jp putc		;3b5c   ; vuelve con putc(HL, s0)

; ----------------------------------------------------------------------
; DATOS fflush_v1: Variable de fflush
;   0x3b5f..0x3b61  (2 bytes)
DATA_fflush_v1:
	defb 000h,000h	; 3b5f

; ----------------------------------------------------------------------
; DATOS fflush_v2: Variable de fflush
;   0x3b61..0x3b63  (2 bytes)
DATA_fflush_v2:
	defb 000h,000h	; 3b61

; ======================================================================
; CODIGO 0x3b63..0x3c30  (205 bytes)
; ======================================================================


fflush:
	ld (03b61h),hl		;3b63   ; fflush_v2 = HL
	ld de,00009h		;3b66
	add hl,de			;3b69
	ld a,(hl)			;3b6a
	inc hl			;3b6b
	or (hl)			;3b6c
	jp z,fflush_3C16		;3b6d   ; if (*(int*)(HL+9) == 0) a 0x3C16
	ld hl,(03b61h)		;3b70   ; fflush_v2
	ld a,(hl)			;3b73
	and 040h		;3b74
	jp z,fflush_3BCC		;3b76   ; if (!(*fflush_v2&64)) a 0x3BCC
	ld hl,(03b61h)		;3b79   ; fflush_v2
	ld a,0bfh		;3b7c
	and (hl)			;3b7e
	ld (hl),a			;3b7f   ; *fflush_v2 = 191&*fflush_v2
	ld hl,(03b61h)		;3b80   ; fflush_v2
	ld de,00007h		;3b83
	add hl,de			;3b86
	ld c,(hl)			;3b87
	inc hl			;3b88
	ld b,(hl)			;3b89
	ld hl,(03b61h)		;3b8a   ; fflush_v2
	inc hl			;3b8d
	ld e,(hl)			;3b8e
	inc hl			;3b8f
	ld d,(hl)			;3b90
	ld a,e			;3b91
	sub c			;3b92
	ld l,a			;3b93
	ld a,d			;3b94
	sbc a,b			;3b95
	ld h,a			;3b96
	ld (03b5fh),hl		;3b97   ; fflush_v1 = *(int*)(fflush_v2+1)-*(int*)(fflush_v2+7)
	push hl			;3b9a
	ld hl,(03b5fh)		;3b9b   ; fflush_v1
	ld c,l			;3b9e   ; Tercer parametro de write: fflush_v1
	ld b,h			;3b9f
	ld hl,(03b61h)		;3ba0   ; fflush_v2
	ld de,00007h		;3ba3
	add hl,de			;3ba6
	ld e,(hl)			;3ba7
	inc hl			;3ba8
	ld d,(hl)			;3ba9
	push de			;3baa
	ld hl,(03b61h)		;3bab   ; fflush_v2
	ld de,0000bh		;3bae
	add hl,de			;3bb1
	ld e,(hl)			;3bb2   ; Primer parametro de write: *(int*)(fflush_v2+11)
	inc hl			;3bb3
	ld d,(hl)			;3bb4
	ex de,hl			;3bb5
	pop de			;3bb6   ; Segundo parametro de write: *(int*)(fflush_v2+7)
	call write		;3bb7   ; r1 = write(*(int*)(fflush_v2+11), *(int*)(fflush_v2+7), fflush_v1)
	pop de			;3bba
	call compara_con_signo		;3bbb
	jp nc,fflush_3BCC		;3bbe   ; if (r1 >= *(int*)(fflush_v2+1)-*(int*)(fflush_v2+7)) a 0x3BCC
	ld hl,(03b61h)		;3bc1   ; fflush_v2
	ld a,008h		;3bc4
	or (hl)			;3bc6
	ld (hl),a			;3bc7   ; *fflush_v2 = 8|*fflush_v2
	ld hl,0ffffh		;3bc8
	ret			;3bcb   ; vuelve con -1
fflush_3BCC:
	ld hl,(03b61h)		;3bcc   ; fflush_v2
	ld a,(hl)			;3bcf
	and 020h		;3bd0
	jp z,fflush_3C16		;3bd2   ; if (!(*fflush_v2&32)) a 0x3C16
	ld hl,(03b61h)		;3bd5   ; fflush_v2
	ld a,0dfh		;3bd8
	and (hl)			;3bda
	ld (hl),a			;3bdb   ; *fflush_v2 = 223&*fflush_v2
	ld hl,(03b61h)		;3bdc   ; fflush_v2
	inc hl			;3bdf
	inc hl			;3be0
	inc hl			;3be1
	ld a,(hl)			;3be2
	inc hl			;3be3
	or (hl)			;3be4
	jp z,fflush_3C16		;3be5   ; if (*(int*)(fflush_v2+3) == 0) a 0x3C16
	ld hl,(03b61h)		;3be8   ; fflush_v2
	inc hl			;3beb
	inc hl			;3bec
	inc hl			;3bed
	ld e,(hl)			;3bee
	inc hl			;3bef
	ld d,(hl)			;3bf0
	ld a,e			;3bf1
	cpl			;3bf2
	ld l,a			;3bf3
	ld a,d			;3bf4
	cpl			;3bf5
	ld h,a			;3bf6
	inc hl			;3bf7
	ld bc,00000h		;3bf8
	inc h			;3bfb
	dec h			;3bfc
	jp p,fflush_3C01		;3bfd   ; HL = (*(int*)(fflush_v2+3)^-1)+1; BC = 0; if (HL >= 0) a 0x3C01
	dec bc			;3c00   ; BC = BC-1
fflush_3C01:
	push bc			;3c01   ; Cuarto parametro de lseek: BC
	push hl			;3c02   ; Tercer parametro de lseek: HL
	ld hl,(03b61h)		;3c03   ; fflush_v2
	ld de,0000bh		;3c06
	add hl,de			;3c09
	ld e,(hl)			;3c0a   ; Primer parametro de lseek: *(int*)(fflush_v2+11)
	inc hl			;3c0b
	ld d,(hl)			;3c0c
	ex de,hl			;3c0d
	ld de,00001h		;3c0e   ; Segundo parametro de lseek: 1
	call lseek		;3c11   ; lseek(*(int*)(fflush_v2+11), 1, HL, BC)
	pop bc			;3c14   ; Fuera de la pila: un parametro
	pop bc			;3c15   ; Fuera de la pila: un parametro
fflush_3C16:
	ld hl,(03b61h)		;3c16   ; fflush_v2
	inc hl			;3c19
	inc hl			;3c1a
	inc hl			;3c1b
	ld bc,00000h		;3c1c
	ld (hl),c			;3c1f
	inc hl			;3c20
	ld (hl),b			;3c21   ; *(int*)(fflush_v2+3) = 0
	ld hl,(03b61h)		;3c22   ; fflush_v2
	ld de,00005h		;3c25
	add hl,de			;3c28
	ld (hl),c			;3c29
	inc hl			;3c2a
	ld (hl),b			;3c2b   ; *(int*)(fflush_v2+5) = 0
	ld hl,00000h		;3c2c
	ret			;3c2f   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS pide_buffer_v1: Variable de pide_buffer
;   0x3c30..0x3c32  (2 bytes)
DATA_pide_buffer_v1:
	defb 000h,000h	; 3c30

; ======================================================================
; CODIGO 0x3c32..0x3c94  (98 bytes)
; ======================================================================


pide_buffer:
	ld (03c30h),hl		;3c32   ; pide_buffer_v1 = HL
	ld de,00007h		;3c35
	add hl,de			;3c38
	ld a,(hl)			;3c39
	inc hl			;3c3a
	or (hl)			;3c3b
	ret nz			;3c3c   ; if (*(int*)(HL+7) != 0) vuelve
	ld hl,(03c30h)		;3c3d   ; pide_buffer_v1
	ld de,00009h		;3c40
	add hl,de			;3c43
	ld a,(hl)			;3c44
	inc hl			;3c45
	or (hl)			;3c46
	jp z,pide_buffer_3C73		;3c47   ; if (*(int*)(pide_buffer_v1+9) == 0) a 0x3C73
	ld hl,(03c30h)		;3c4a   ; pide_buffer_v1
	ld de,00009h		;3c4d
	add hl,de			;3c50
	ld e,(hl)			;3c51   ; Cuantos bytes: *(int*)(pide_buffer_v1+9)
	inc hl			;3c52
	ld d,(hl)			;3c53
	ex de,hl			;3c54
	call alloc		;3c55   ; r1 = alloc(*(int*)(pide_buffer_v1+9))
	ld c,l			;3c58
	ld b,h			;3c59
	ld hl,(03c30h)		;3c5a   ; pide_buffer_v1
	ld de,00007h		;3c5d
	add hl,de			;3c60
	ld (hl),c			;3c61
	inc hl			;3c62
	ld (hl),b			;3c63   ; *(int*)(pide_buffer_v1+7) = r1
	ld a,c			;3c64
	or b			;3c65
	jp z,pide_buffer_3C73		;3c66   ; if (r1 == 0) a 0x3C73
	ld hl,(03c30h)		;3c69   ; pide_buffer_v1
	ld de,0000eh		;3c6c
	add hl,de			;3c6f
	ld (hl),001h		;3c70   ; *(pide_buffer_v1+14) = 1
	ret			;3c72
pide_buffer_3C73:
	ld hl,(03c30h)		;3c73   ; pide_buffer_v1
	ld de,0000dh		;3c76
	add hl,de			;3c79
	push hl			;3c7a
	ld hl,(03c30h)		;3c7b   ; pide_buffer_v1
	ld de,00007h		;3c7e
	add hl,de			;3c81
	pop de			;3c82
	ld (hl),e			;3c83
	inc hl			;3c84
	ld (hl),d			;3c85   ; *(int*)(pide_buffer_v1+7) = pide_buffer_v1+13
	ld hl,(03c30h)		;3c86   ; pide_buffer_v1
	ld de,00009h		;3c89
	add hl,de			;3c8c
	ld de,00000h		;3c8d
	ld (hl),e			;3c90
	inc hl			;3c91
	ld (hl),d			;3c92   ; *(int*)(pide_buffer_v1+9) = 0
	ret			;3c93

; ----------------------------------------------------------------------
; DATOS rename_v1: Variable de rename
;   0x3c94..0x3c96  (2 bytes)
DATA_rename_v1:
	defb 000h,000h	; 3c94

; ----------------------------------------------------------------------
; DATOS rename_v2: Variable de rename
;   0x3c96..0x3c98  (2 bytes)
DATA_rename_v2:
	defb 000h,000h	; 3c96

; ======================================================================
; CODIGO 0x3c98..0x3d13  (123 bytes)
; ======================================================================


rename:
	ld (03c96h),hl		;3c98   ; rename_v2 = HL
	ex de,hl			;3c9b
	ld (03c94h),hl		;3c9c   ; rename_v1 = DE
	ld hl,0ffb4h		;3c9f
	add hl,sp			;3ca2
	ld sp,hl			;3ca3
	ld hl,00026h		;3ca4
	add hl,sp			;3ca7   ; Segundo parametro de nombre_a_fcb: &s-38
	ex de,hl			;3ca8
	ld hl,(03c96h)		;3ca9   ; Primer parametro de nombre_a_fcb: rename_v2
	call nombre_a_fcb		;3cac   ; r1 = nombre_a_fcb(rename_v2, &s-38)
	ld a,l			;3caf
	or h			;3cb0
	jp z,rename_3CBA		;3cb1   ; if (r1 == 0) a 0x3CBA
	ld hl,0ffffh		;3cb4
	jp rename_3D0B		;3cb7   ; HL = -1; a 0x3D0B
rename_3CBA:
	ld hl,00000h		;3cba
	add hl,sp			;3cbd   ; Segundo parametro de nombre_a_fcb: &s0
	ex de,hl			;3cbe
	ld hl,(03c94h)		;3cbf   ; Primer parametro de nombre_a_fcb: rename_v1
	call nombre_a_fcb		;3cc2   ; r2 = nombre_a_fcb(rename_v1, &s0)
	ld a,l			;3cc5
	or h			;3cc6
	jp z,rename_3CD0		;3cc7   ; if (r2 == 0) a 0x3CD0
	ld hl,0ffffh		;3cca
	jp rename_3D0B		;3ccd   ; HL = -1; a 0x3D0B
rename_3CD0:
	ld hl,00026h		;3cd0
	add hl,sp			;3cd3
	ld a,(hl)			;3cd4
	ld hl,00000h		;3cd5
	add hl,sp			;3cd8
	ld (hl),a			;3cd9   ; s0 = s38
	ld hl,00000h		;3cda
	add hl,sp			;3cdd
	ex de,hl			;3cde
	ld a,013h		;3cdf   ; Funcion de MSX-DOS: 19
	call bdos		;3ce1   ; bdos(19)
	ld bc,0000ch		;3ce4   ; Cuantos bytes: 12
	ld hl,00036h		;3ce7
	add hl,sp			;3cea   ; A donde: &s54
	ex de,hl			;3ceb
	ld hl,00000h		;3cec
	add hl,sp			;3cef   ; De donde: &s0
	call copia_memoria		;3cf0   ; copia_memoria(&s0, &s54, 12)
	ld hl,00026h		;3cf3
	add hl,sp			;3cf6
	ex de,hl			;3cf7
	ld a,017h		;3cf8   ; Funcion de MSX-DOS: 23
	call bdos		;3cfa   ; r5 = bdos(23)
	cp 0ffh		;3cfd
	jp nz,rename_3D08		;3cff   ; if (r5 != 255) a 0x3D08
	ld hl,0ffffh		;3d02
	jp rename_3D0B		;3d05   ; HL = -1; a 0x3D0B
rename_3D08:
	ld hl,00000h		;3d08   ; HL = 0
rename_3D0B:
	ex de,hl			;3d0b
	ld hl,0004ch		;3d0c
	add hl,sp			;3d0f
	ld sp,hl			;3d10
	ex de,hl			;3d11
	ret			;3d12

; ----------------------------------------------------------------------
; DATOS unlink_v1: Variable de unlink
;   0x3d13..0x3d15  (2 bytes)
DATA_unlink_v1:
	defb 000h,000h	; 3d13

; ======================================================================
; CODIGO 0x3d15..0x3d54  (63 bytes)
; ======================================================================


unlink:
	ld (03d13h),hl		;3d15   ; unlink_v1 = HL
	ld hl,0ffdah		;3d18
	add hl,sp			;3d1b
	ld sp,hl			;3d1c
	ld hl,00000h		;3d1d
	add hl,sp			;3d20   ; Segundo parametro de nombre_a_fcb: &s-38
	ex de,hl			;3d21
	ld hl,(03d13h)		;3d22   ; Primer parametro de nombre_a_fcb: unlink_v1
	call nombre_a_fcb		;3d25   ; r1 = nombre_a_fcb(unlink_v1, &s-38)
	ld a,l			;3d28
	and h			;3d29
	inc a			;3d2a
	jp nz,unlink_3D34		;3d2b   ; if (r1 != -1) a 0x3D34
	ld hl,0ffffh		;3d2e
	jp unlink_3D4C		;3d31   ; HL = -1; a 0x3D4C
unlink_3D34:
	ld hl,00000h		;3d34
	add hl,sp			;3d37
	ex de,hl			;3d38
	ld a,013h		;3d39   ; Funcion de MSX-DOS: 19
	call bdos		;3d3b   ; r2 = bdos(19)
	cp 0ffh		;3d3e
	jp nz,unlink_3D49		;3d40   ; if (r2 != 255) a 0x3D49
	ld hl,0ffffh		;3d43
	jp unlink_3D4C		;3d46   ; HL = -1; a 0x3D4C
unlink_3D49:
	ld hl,00000h		;3d49   ; HL = 0
unlink_3D4C:
	ex de,hl			;3d4c
	ld hl,00026h		;3d4d
	add hl,sp			;3d50
	ld sp,hl			;3d51
	ex de,hl			;3d52
	ret			;3d53

; ----------------------------------------------------------------------
; DATOS lseek_v1: Variable de lseek
;   0x3d54..0x3d56  (2 bytes)
DATA_lseek_v1:
	defb 000h,000h	; 3d54

; ----------------------------------------------------------------------
; DATOS lseek_v2: Variable de lseek
;   0x3d56..0x3d58  (2 bytes)
DATA_lseek_v2:
	defb 000h,000h	; 3d56

; ======================================================================
; CODIGO 0x3d58..0x3ea6  (334 bytes)
; ======================================================================


lseek:
	push hl			;3d58
	ex de,hl			;3d59
	ld (03d56h),hl		;3d5a   ; lseek_v2 = DE
	pop hl			;3d5d   ; Primer parametro de fcb_de: HL
	call fcb_de		;3d5e   ; r1 = fcb_de(HL, HL)
	ld (03d54h),hl		;3d61   ; lseek_v1 = r1
	ld a,l			;3d64
	or h			;3d65
	jp nz,lseek_3D6D		;3d66   ; if (r1 != 0) a 0x3D6D
	ld hl,0ffffh		;3d69
	ret			;3d6c
lseek_3D6D:
	ld hl,(03d56h)		;3d6d   ; lseek_v2
	ld a,l			;3d70
	or h			;3d71
	jp z,lseek_3E44		;3d72   ; HL = lseek_v2; if (HL == 0) a 0x3E44
	ld a,l			;3d75
	sub 002h		;3d76
	or h			;3d78
	jp z,lseek_3D8C		;3d79   ; if (HL == 2) a 0x3D8C
	ld a,l			;3d7c
	sub 003h		;3d7d
	or h			;3d7f
	jp z,lseek_3D8C		;3d80   ; if (HL == 3) a 0x3D8C
	ld a,l			;3d83
	dec a			;3d84
	or h			;3d85
	jp z,lseek_3E0A		;3d86   ; if (HL == 1) a 0x3E0A
	jp lseek_3E40		;3d89   ; a 0x3E40
lseek_3D8C:
	ld hl,(03d54h)		;3d8c   ; lseek_v1
	ld de,00024h		;3d8f
	add hl,de			;3d92
	ld (hl),000h		;3d93   ; *(lseek_v1+36) = 0
	ld hl,(03d54h)		;3d95   ; lseek_v1
	ex de,hl			;3d98
	ld a,010h		;3d99   ; Funcion de MSX-DOS: 16
	call bdos		;3d9b   ; bdos(16)
	ld hl,(03d54h)		;3d9e   ; lseek_v1
	ex de,hl			;3da1
	ld a,00fh		;3da2   ; Funcion de MSX-DOS: 15
	call bdos		;3da4   ; bdos(15)
	ld hl,(03d54h)		;3da7   ; lseek_v1
	ex de,hl			;3daa
	ld a,023h		;3dab   ; Funcion de MSX-DOS: 35
	call bdos		;3dad   ; bdos(35)
	ld hl,(03d56h)		;3db0   ; lseek_v2
	ld a,l			;3db3
	sub 003h		;3db4
	or h			;3db6
	jp nz,lseek_3E0A		;3db7   ; if (lseek_v2 != 3) a 0x3E0A
	ld hl,(03d54h)		;3dba   ; lseek_v1
	ld de,00021h		;3dbd
	add hl,de			;3dc0
	ld a,(hl)			;3dc1
	inc hl			;3dc2
	or (hl)			;3dc3
	jp z,lseek_3E0A		;3dc4   ; if (*(int*)(lseek_v1+33) == 0) a 0x3E0A
	ld hl,(03d54h)		;3dc7   ; lseek_v1
	ld de,00021h		;3dca
	add hl,de			;3dcd
	ld a,(hl)			;3dce
	sub 001h		;3dcf
	ld (hl),a			;3dd1
	inc hl			;3dd2
	ld a,(hl)			;3dd3
	sbc a,000h		;3dd4
	ld (hl),a			;3dd6   ; *(int*)(lseek_v1+33)--
	ld de,047a3h		;3dd7   ; free_v1
	ld a,01ah		;3dda   ; Funcion de MSX-DOS: 26
	call bdos		;3ddc   ; bdos(26)
	ld hl,(03d54h)		;3ddf   ; lseek_v1
	ex de,hl			;3de2
	ld a,021h		;3de3   ; Funcion de MSX-DOS: 33
	call bdos		;3de5   ; bdos(33)
	ld bc,00000h		;3de8   ; BC = 0
lseek_3DEB:
	ld a,c			;3deb
	sub 080h		;3dec
	ld a,b			;3dee
	sbc a,000h		;3def
	jp nc,lseek_3E02		;3df1   ; if (BC >= 128) a 0x3E02
	ld hl,047a3h		;3df4   ; free_v1
	add hl,bc			;3df7
	ld a,(hl)			;3df8
	cp 01ah		;3df9
	jp z,lseek_3E02		;3dfb   ; if (free_v1[BC] == 26) a 0x3E02
	inc bc			;3dfe
	jp lseek_3DEB		;3dff   ; BC = BC+1; a 0x3DEB
lseek_3E02:
	ld hl,(03d54h)		;3e02   ; lseek_v1
	ld de,00024h		;3e05
	add hl,de			;3e08
	ld (hl),c			;3e09   ; *(lseek_v1+36) = (char)BC
lseek_3E0A:
	ld hl,(03d54h)		;3e0a   ; lseek_v1
	ld de,00021h		;3e0d
	add hl,de			;3e10
	ld e,(hl)			;3e11
	inc hl			;3e12
	ld d,(hl)			;3e13
	ld bc,00000h		;3e14
	push bc			;3e17
	push de			;3e18
	ld hl,00000h		;3e19
	push hl			;3e1c
	ld hl,00080h		;3e1d
	push hl			;3e20
	call largo_multiplica		;3e21   ; largo_multiplica()
	ld hl,(03d54h)		;3e24   ; lseek_v1
	ld de,00024h		;3e27   ; Primer parametro de largo_suma: 36
	add hl,de			;3e2a
	ld l,(hl)			;3e2b
	ld h,000h		;3e2c
	ld bc,00000h		;3e2e
	push bc			;3e31
	push hl			;3e32
	call largo_suma		;3e33   ; largo_suma(36)
	ld hl,00006h		;3e36
	add hl,sp			;3e39   ; Primer parametro de largo_suma_en: &s-6
	call largo_suma_en		;3e3a   ; r9 = largo_suma_en(&s-6, DE?)
	jp lseek_3E44		;3e3d   ; s0 = 0; s1 = *(int*)(lseek_v1+33); s2 = 0; s3 = 128; s4 = 0; s5 = *(lseek_v1+36); a 0x3E44
lseek_3E40:
	ld hl,0ffffh		;3e40
	ret			;3e43
lseek_3E44:
	ld hl,00002h		;3e44
	add hl,sp			;3e47   ; Primer parametro de largo_mete: &s2
	call largo_mete		;3e48   ; largo_mete(&s2)
	ld hl,00000h		;3e4b
	push hl			;3e4e
	ld hl,00000h		;3e4f
	push hl			;3e52
	call largo_compara		;3e53   ; r11 = largo_compara(DE?)
	jp nc,lseek_3E68		;3e56   ; s0 = 0; s1 = 0; if (nc?(char)r11) a 0x3E68
	ld hl,00000h		;3e59
	push hl			;3e5c
	ld hl,00000h		;3e5d
	push hl			;3e60
	ld hl,00006h		;3e61
	add hl,sp			;3e64   ; Primer parametro de largo_guarda: &s-2
	call largo_guarda		;3e65   ; largo_guarda(&s-2); s2 = 0; s3 = 0
lseek_3E68:
	ld hl,00002h		;3e68
	add hl,sp			;3e6b   ; Primer parametro de largo_mete: &s-2
	call largo_mete		;3e6c   ; largo_mete(&s-2)
	ld hl,00000h		;3e6f
	push hl			;3e72
	ld hl,00080h		;3e73
	push hl			;3e76   ; Segundo parametro de largo_divide: 128
	call largo_divide		;3e77   ; largo_divide(DE?, 128)
	pop bc			;3e7a   ; Fuera de la pila: un parametro
	pop af			;3e7b
	ld hl,(03d54h)		;3e7c   ; lseek_v1
	ld de,00021h		;3e7f
	add hl,de			;3e82
	ld (hl),c			;3e83
	inc hl			;3e84
	ld (hl),b			;3e85   ; *(int*)(lseek_v1+33) = 128
	ld hl,00002h		;3e86
	add hl,sp			;3e89   ; Primer parametro de largo_mete: &s-2
	call largo_mete		;3e8a   ; largo_mete(&s-2)
	ld hl,00000h		;3e8d
	push hl			;3e90
	ld hl,00080h		;3e91
	push hl			;3e94   ; Primer parametro de largo_resto: 128
	call largo_resto		;3e95   ; r16 = largo_resto(128)
	pop bc			;3e98   ; Fuera de la pila: un parametro
	pop af			;3e99
	ld hl,(03d54h)		;3e9a   ; lseek_v1
	ld de,00024h		;3e9d
	add hl,de			;3ea0
	ld (hl),c			;3ea1   ; *(lseek_v1+36) = 128
	ld hl,00000h		;3ea2
	ret			;3ea5

; ----------------------------------------------------------------------
; DATOS write_v1: Variable de write
;   0x3ea6..0x3ea8  (2 bytes)
DATA_write_v1:
	defb 000h,000h	; 3ea6

; ----------------------------------------------------------------------
; DATOS write_v2: Variable de write
;   0x3ea8..0x3eaa  (2 bytes)
DATA_write_v2:
	defb 000h,000h	; 3ea8

; ----------------------------------------------------------------------
; DATOS write_v3: Variable de write
;   0x3eaa..0x3eac  (2 bytes)
DATA_write_v3:
	defb 000h,000h	; 3eaa

; ----------------------------------------------------------------------
; DATOS write_v4: Variable de write
;   0x3eac..0x3eae  (2 bytes)
DATA_write_v4:
	defb 000h,000h	; 3eac

; ======================================================================
; CODIGO 0x3eae..0x4010  (354 bytes)
; ======================================================================


write:
	push hl			;3eae
	ex de,hl			;3eaf
	ld (03each),hl		;3eb0   ; write_v4 = DE
	ld l,c			;3eb3
	ld h,b			;3eb4
	ld (03eaah),hl		;3eb5   ; write_v3 = BC
	pop hl			;3eb8   ; Primer parametro de fcb_de: HL
	call fcb_de		;3eb9   ; r1 = fcb_de(HL, HL)
	ld (03ea8h),hl		;3ebc   ; write_v2 = r1
	ld a,l			;3ebf
	or h			;3ec0
	jp z,write_3ED1		;3ec1   ; if (r1 == 0) a 0x3ED1
	ld hl,(03ea8h)		;3ec4   ; write_v2
	ld de,00025h		;3ec7
	add hl,de			;3eca
	ld a,(hl)			;3ecb
	and 002h		;3ecc
	jp nz,write_3ED5		;3ece   ; if ((*(write_v2+37)&2)) a 0x3ED5
write_3ED1:
	ld hl,0ffffh		;3ed1
	ret			;3ed4   ; vuelve con -1
write_3ED5:
	ld hl,(03ea8h)		;3ed5   ; write_v2
	ld a,(hl)			;3ed8
	cp 011h		;3ed9
	jp c,write_3F3D		;3edb   ; if (*write_v2 < 17) a 0x3F3D
	ld hl,(03eaah)		;3ede   ; write_v3
	ld (03ea6h),hl		;3ee1   ; write_v1 = write_v3
write_3EE4:
	ld hl,(03ea6h)		;3ee4   ; write_v1
	ld a,l			;3ee7
	or h			;3ee8
	jp z,write_3F39		;3ee9   ; if (write_v1 == 0) a 0x3F39
	call mira_control_c		;3eec   ; mira_control_c()
	ld hl,(03each)		;3eef   ; write_v4
	ld a,(hl)			;3ef2
	inc hl			;3ef3
	ld (03each),hl		;3ef4   ; write_v4++
	ld e,a			;3ef7
	ld hl,(03ea8h)		;3ef8   ; write_v2
	ld a,(hl)			;3efb
	cp 011h		;3efc
	jp z,write_3F13		;3efe   ; A = *write_v2; if (*write_v2 == 17) a 0x3F13
	cp 012h		;3f01
	jp z,write_3F1B		;3f03   ; if (A == 18) a 0x3F1B
	cp 013h		;3f06
	jp z,write_3F23		;3f08   ; if (A == 19) a 0x3F23
	cp 015h		;3f0b
	jp z,write_3F2F		;3f0d   ; if (A == 21) a 0x3F2F
	jp write_3F2B		;3f10   ; a 0x3F2B
write_3F13:
	ld a,002h		;3f13   ; Funcion de MSX-DOS: 2
	call bdos		;3f15   ; r3 = bdos(2)
	jp write_3F2F		;3f18   ; a 0x3F2F
write_3F1B:
	ld a,005h		;3f1b   ; Funcion de MSX-DOS: 5
	call bdos		;3f1d   ; r4 = bdos(5)
	jp write_3F2F		;3f20   ; a 0x3F2F
write_3F23:
	ld a,004h		;3f23   ; Funcion de MSX-DOS: 4
	call bdos		;3f25   ; r5 = bdos(4)
	jp write_3F2F		;3f28   ; a 0x3F2F
write_3F2B:
	ld hl,0ffffh		;3f2b
	ret			;3f2e   ; vuelve con -1
write_3F2F:
	ld hl,(03ea6h)		;3f2f   ; write_v1
	dec hl			;3f32
	ld (03ea6h),hl		;3f33   ; write_v1--
	jp write_3EE4		;3f36   ; a 0x3EE4
write_3F39:
	ld hl,(03eaah)		;3f39   ; write_v3
	ret			;3f3c   ; vuelve con write_v3
write_3F3D:
	ld de,047a3h		;3f3d   ; free_v1
	ld a,01ah		;3f40   ; Funcion de MSX-DOS: 26
	call bdos		;3f42   ; bdos(26)
	ld hl,(03each)		;3f45   ; write_v4
	ex de,hl			;3f48
	push de			;3f49   ; s0 = write_v4
write_3F4A:
	ld hl,(03eaah)		;3f4a   ; write_v3
	ld a,l			;3f4d
	or h			;3f4e
	jp z,write_4005		;3f4f   ; if (write_v3 == 0) a 0x4005
	ld a,080h		;3f52
	ld hl,(03ea8h)		;3f54   ; write_v2
	ld de,00024h		;3f57
	add hl,de			;3f5a
	sub (hl)			;3f5b
	ld e,a			;3f5c   ; Segundo parametro de min: 128-*(write_v2+36)
	ld d,000h		;3f5d
	ld hl,(03eaah)		;3f5f   ; Primer parametro de min: write_v3
	call min		;3f62   ; r7 = min(write_v3, 128-*(write_v2+36))
	ld (03ea6h),hl		;3f65   ; write_v1 = r7
	ld a,l			;3f68
	sub 080h		;3f69
	ld a,h			;3f6b
	sbc a,000h		;3f6c
	jp c,write_3F7D		;3f6e   ; if (r7 < 128) a 0x3F7D
	ld hl,(03ea8h)		;3f71   ; write_v2
	ld de,00024h		;3f74
	add hl,de			;3f77
	ld a,(hl)			;3f78
	or a			;3f79
	jp z,write_3F95		;3f7a   ; DE = 36; if (!*(write_v2+36)) a 0x3F95
write_3F7D:
	ld hl,(03ea8h)		;3f7d   ; write_v2
	ex de,hl			;3f80
	ld a,021h		;3f81   ; Funcion de MSX-DOS: 33
	call bdos		;3f83   ; r8 = bdos(33)
	or a			;3f86
	jp z,write_3F95		;3f87   ; if (!r8) a 0x3F95
	ld c,01ah		;3f8a   ; Con que: 26
	ld de,00080h		;3f8c   ; Cuantos bytes: 128
	ld hl,047a3h		;3f8f   ; Desde: free_v1
	call rellena_memoria		;3f92   ; rellena_memoria(free_v1, 128, 26)
write_3F95:
	ld hl,(03ea6h)		;3f95   ; write_v1
	ld c,l			;3f98   ; Cuantos bytes: write_v1
	ld b,h			;3f99
	ld hl,(03ea8h)		;3f9a   ; write_v2
	ld de,00024h		;3f9d
	add hl,de			;3fa0
	ld e,(hl)			;3fa1
	ld d,000h		;3fa2
	ld hl,047a3h		;3fa4   ; free_v1
	add hl,de			;3fa7   ; A donde: free_v1+*(write_v2+36)
	ex de,hl			;3fa8
	ld hl,(03each)		;3fa9   ; De donde: write_v4
	call copia_memoria		;3fac   ; copia_memoria(write_v4, free_v1+*(write_v2+36), write_v1)
	ld hl,(03ea8h)		;3faf   ; write_v2
	ex de,hl			;3fb2
	ld a,022h		;3fb3   ; Funcion de MSX-DOS: 34
	call bdos		;3fb5   ; r11 = bdos(34)
	or a			;3fb8
	jp nz,write_4005		;3fb9   ; if (r11) a 0x4005
	ld hl,(03ea6h)		;3fbc   ; write_v1
	ld a,l			;3fbf
	ld hl,(03ea8h)		;3fc0   ; write_v2
	ld de,00024h		;3fc3
	add hl,de			;3fc6
	add a,(hl)			;3fc7
	ld (hl),a			;3fc8   ; *(write_v2+36) = write_v1+*(write_v2+36)
	cp 080h		;3fc9
	jp c,write_3FE7		;3fcb   ; DE = 36; if ((write_v1+*(write_v2+36)) < 128) a 0x3FE7
	ld hl,(03ea8h)		;3fce   ; write_v2
	ld de,00024h		;3fd1
	add hl,de			;3fd4
	ld (hl),000h		;3fd5   ; *(write_v2+36) = 0
	ld hl,(03ea8h)		;3fd7   ; write_v2
	ld de,00021h		;3fda
	add hl,de			;3fdd
	ld a,(hl)			;3fde
	add a,001h		;3fdf
	ld (hl),a			;3fe1
	inc hl			;3fe2
	ld a,(hl)			;3fe3
	adc a,000h		;3fe4
	ld (hl),a			;3fe6   ; *(int*)(write_v2+33)++; DE = 33
write_3FE7:
	ld hl,(03ea6h)		;3fe7   ; write_v1
	ex de,hl			;3fea
	ld hl,(03each)		;3feb   ; write_v4
	add hl,de			;3fee
	ld (03each),hl		;3fef   ; write_v4 += write_v1
	ld hl,(03ea6h)		;3ff2   ; write_v1
	ex de,hl			;3ff5
	ld hl,(03eaah)		;3ff6   ; write_v3
	ld a,l			;3ff9
	sub e			;3ffa
	ld l,a			;3ffb
	ld a,h			;3ffc
	sbc a,d			;3ffd
	ld h,a			;3ffe
	ld (03eaah),hl		;3fff   ; write_v3 -= write_v1
	jp write_3F4A		;4002   ; a 0x3F4A
write_4005:
	pop de			;4005
	ld hl,(03each)		;4006   ; write_v4
	ld a,l			;4009
	sub e			;400a
	ld l,a			;400b
	ld a,h			;400c
	sbc a,d			;400d
	ld h,a			;400e
	ret			;400f   ; vuelve con write_v4-s0

; ----------------------------------------------------------------------
; DATOS read_v1: Variable de read
;   0x4010..0x4012  (2 bytes)
DATA_read_v1:
	defb 000h,000h	; 4010

; ----------------------------------------------------------------------
; DATOS read_v2: Variable de read
;   0x4012..0x4014  (2 bytes)
DATA_read_v2:
	defb 000h,000h	; 4012

; ----------------------------------------------------------------------
; DATOS read_v3: Variable de read
;   0x4014..0x4016  (2 bytes)
DATA_read_v3:
	defb 000h,000h	; 4014

; ----------------------------------------------------------------------
; DATOS read_v4: Variable de read
;   0x4016..0x4018  (2 bytes)
DATA_read_v4:
	defb 000h,000h	; 4016

; ======================================================================
; CODIGO 0x4018..0x413c  (292 bytes)
; ======================================================================


read:
	push hl			;4018
	ex de,hl			;4019
	ld (04016h),hl		;401a   ; read_v4 = DE
	ld l,c			;401d
	ld h,b			;401e
	ld (04014h),hl		;401f   ; read_v3 = BC
	pop hl			;4022   ; Primer parametro de fcb_de: HL
	call fcb_de		;4023   ; r1 = fcb_de(HL, HL)
	ld (04012h),hl		;4026   ; read_v2 = r1
	ld a,l			;4029
	or h			;402a
	jp z,read_403B		;402b   ; if (r1 == 0) a 0x403B
	ld hl,(04012h)		;402e   ; read_v2
	ld de,00025h		;4031
	add hl,de			;4034
	ld a,(hl)			;4035
	and 001h		;4036
	jp nz,read_403F		;4038   ; DE = 37; if ((*(read_v2+37)&1)) a 0x403F
read_403B:
	ld hl,0ffffh		;403b
	ret			;403e   ; vuelve con -1
read_403F:
	ld hl,(04012h)		;403f   ; read_v2
	ld a,(hl)			;4042
	cp 011h		;4043
	jp c,read_40A4		;4045   ; if (*read_v2 < 17) a 0x40A4
	ld hl,(04012h)		;4048   ; read_v2
	ld a,(hl)			;404b
	cp 011h		;404c
	jp z,read_405E		;404e   ; A = *read_v2; if (*read_v2 == 17) a 0x405E
	cp 014h		;4051
	jp z,read_4068		;4053   ; if (A == 20) a 0x4068
	cp 015h		;4056
	jp z,read_409C		;4058   ; if (A == 21) a 0x409C
	jp read_40A0		;405b   ; a 0x40A0
read_405E:
	ld hl,(04014h)		;405e   ; read_v3
	ex de,hl			;4061
	ld hl,(04016h)		;4062   ; read_v4
	jp lee_del_teclado		;4065   ; vuelve con lee_del_teclado(read_v4, read_v3)
read_4068:
	ld hl,00000h		;4068
	ld (04010h),hl		;406b   ; read_v1 = 0
read_406E:
	ld hl,(04014h)		;406e   ; read_v3
	ex de,hl			;4071
	ld hl,(04010h)		;4072   ; read_v1
	ld a,l			;4075
	sub e			;4076
	ld a,h			;4077
	sbc a,d			;4078
	jp nc,read_4098		;4079   ; if (read_v1 >= read_v3u) a 0x4098
	ld a,003h		;407c   ; Funcion de MSX-DOS: 3
	call bdos		;407e   ; r2 = bdos(3)
	ld hl,(04016h)		;4081   ; read_v4
	ld (hl),a			;4084   ; *read_v4 = r2
	inc hl			;4085
	ld (04016h),hl		;4086   ; read_v4++
	cp 01ah		;4089
	jp z,read_4098		;408b   ; if (r2 == 26) a 0x4098
	ld hl,(04010h)		;408e   ; read_v1
	inc hl			;4091
	ld (04010h),hl		;4092   ; read_v1++
	jp read_406E		;4095   ; a 0x406E
read_4098:
	ld hl,(04010h)		;4098   ; read_v1
	ret			;409b   ; vuelve con read_v1
read_409C:
	ld hl,00000h		;409c
	ret			;409f   ; vuelve con 0
read_40A0:
	ld hl,0ffffh		;40a0
	ret			;40a3   ; vuelve con -1
read_40A4:
	ld de,047a3h		;40a4   ; free_v1
	ld a,01ah		;40a7   ; Funcion de MSX-DOS: 26
	call bdos		;40a9   ; bdos(26)
	ld hl,(04016h)		;40ac   ; read_v4
	ex de,hl			;40af
	push de			;40b0   ; s0 = read_v4; DE = read_v4
read_40B1:
	ld hl,(04014h)		;40b1   ; read_v3
	ld a,l			;40b4
	or h			;40b5
	jp z,read_4131		;40b6   ; if (read_v3 == 0) a 0x4131
	ld hl,(04012h)		;40b9   ; read_v2
	ex de,hl			;40bc
	ld a,021h		;40bd   ; Funcion de MSX-DOS: 33
	call bdos		;40bf   ; r4 = bdos(33)
	or a			;40c2
	jp nz,read_4131		;40c3   ; if (r4) a 0x4131
	ld a,080h		;40c6
	ld hl,(04012h)		;40c8   ; read_v2
	ld de,00024h		;40cb
	add hl,de			;40ce
	sub (hl)			;40cf
	ld e,a			;40d0   ; Segundo parametro de min: 128-*(read_v2+36)
	ld d,000h		;40d1
	ld hl,(04014h)		;40d3   ; Primer parametro de min: read_v3
	call min		;40d6   ; r5 = min(read_v3, 128-*(read_v2+36))
	ld c,l			;40d9   ; Cuantos bytes: r5
	ld b,h			;40da
	push bc			;40db   ; Cuarto parametro: r5
	ld hl,(04016h)		;40dc   ; read_v4
	push hl			;40df
	ld hl,(04012h)		;40e0   ; read_v2
	ld de,00024h		;40e3
	add hl,de			;40e6
	ld e,(hl)			;40e7
	ld d,000h		;40e8
	ld hl,047a3h		;40ea   ; free_v1
	add hl,de			;40ed   ; De donde: free_v1+*(read_v2+36)
	pop de			;40ee   ; A donde: read_v4
	call copia_memoria		;40ef   ; copia_memoria(free_v1+*(read_v2+36), read_v4, r5, r5)
	pop bc			;40f2   ; Fuera de la pila: un parametro
	ld a,c			;40f3
	ld hl,(04012h)		;40f4   ; read_v2
	ld de,00024h		;40f7
	add hl,de			;40fa
	add a,(hl)			;40fb
	ld (hl),a			;40fc   ; *(read_v2+36) = (char)r5+*(read_v2+36)
	cp 080h		;40fd
	jp c,read_411B		;40ff   ; DE = 36; BC = r5; if (((char)BC+*(read_v2+36)) < 128) a 0x411B
	ld hl,(04012h)		;4102   ; read_v2
	ld de,00024h		;4105
	add hl,de			;4108
	ld (hl),000h		;4109   ; *(read_v2+36) = 0
	ld hl,(04012h)		;410b   ; read_v2
	ld de,00021h		;410e
	add hl,de			;4111
	ld a,(hl)			;4112
	add a,001h		;4113
	ld (hl),a			;4115
	inc hl			;4116
	ld a,(hl)			;4117
	adc a,000h		;4118
	ld (hl),a			;411a   ; *(int*)(read_v2+33)++; DE = 33
read_411B:
	ld hl,(04016h)		;411b   ; read_v4
	add hl,bc			;411e
	ld (04016h),hl		;411f   ; read_v4 += BC
	ld hl,(04014h)		;4122   ; read_v3
	ld a,l			;4125
	sub c			;4126
	ld l,a			;4127
	ld a,h			;4128
	sbc a,b			;4129
	ld h,a			;412a
	ld (04014h),hl		;412b   ; read_v3 -= BC
	jp read_40B1		;412e   ; a 0x40B1
read_4131:
	pop de			;4131
	ld hl,(04016h)		;4132   ; read_v4
	ld a,l			;4135
	sub e			;4136
	ld l,a			;4137
	ld a,h			;4138
	sbc a,d			;4139
	ld h,a			;413a
	ret			;413b   ; vuelve con read_v4-s0

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v1: Variable de lee_del_teclado
;   0x413c..0x413d  (1 bytes)
DATA_lee_del_teclado_v1:
	defb 000h	; 413c

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v2: Variable de lee_del_teclado
;   0x413d..0x413e  (1 bytes)
DATA_lee_del_teclado_v2:
	defb 000h	; 413d

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v3: Datos de lee_del_teclado
;   0x413e..0x423d  (255 bytes)
DATA_lee_del_teclado_v3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 413e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 414e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 415e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 416e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 417e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 418e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 419e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 420e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 421e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 422e  ...............

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v4: Variable de lee_del_teclado
;   0x423d..0x423f  (2 bytes)
DATA_lee_del_teclado_v4:
	defb 000h,000h	; 423d

; ----------------------------------------------------------------------
; DATOS lee_del_teclado_v5: Variable de lee_del_teclado
;   0x423f..0x4241  (2 bytes)
DATA_lee_del_teclado_v5:
	defb 000h,000h	; 423f

; ======================================================================
; CODIGO 0x4241..0x42ca  (137 bytes)
; ======================================================================


lee_del_teclado:
	ld (0423dh),hl		;4241   ; lee_del_teclado_v4 = HL
	ld hl,(0423fh)		;4244   ; lee_del_teclado_v5
	ld a,l			;4247
	or h			;4248
	jp nz,lee_del_teclado_4297		;4249   ; HL = lee_del_teclado_v5; if (HL != 0) a 0x4297
	push de			;424c
	ld a,0fdh		;424d
	ld (0413ch),a		;424f   ; lee_del_teclado_v1 = 253
	ld de,0413ch		;4252   ; lee_del_teclado_v1
	ld a,00ah		;4255   ; Funcion de MSX-DOS: 10
	call bdos		;4257   ; bdos(10)
	ld e,00ah		;425a
	ld a,002h		;425c   ; Funcion de MSX-DOS: 2
	call bdos		;425e   ; bdos(2)
	pop de			;4261
	ld a,(0413eh)		;4262   ; lee_del_teclado_v3
	cp 01ah		;4265
	jp nz,lee_del_teclado_426E		;4267   ; if (lee_del_teclado_v3 != 26) a 0x426E
	ld hl,00000h		;426a
	ret			;426d   ; vuelve con 0
lee_del_teclado_426E:
	push de			;426e
	ld hl,0413eh		;426f   ; lee_del_teclado_v3
	ld (0423fh),hl		;4272   ; lee_del_teclado_v5 = lee_del_teclado_v3
	ld hl,0413dh		;4275   ; lee_del_teclado_v2
	ld l,(hl)			;4278
	ld h,000h		;4279
	ld de,0413eh		;427b   ; lee_del_teclado_v3
	add hl,de			;427e
	ld (hl),00dh		;427f   ; lee_del_teclado_v3[lee_del_teclado_v2] = 13
	ld hl,0413eh		;4281   ; lee_del_teclado_v3
	ld a,(0413dh)		;4284   ; lee_del_teclado_v2
	inc a			;4287
	ld e,a			;4288
	ld d,000h		;4289
	add hl,de			;428b
	ld (hl),00ah		;428c   ; lee_del_teclado_v3[lee_del_teclado_v2+1] = 10
	ld a,(0413dh)		;428e   ; lee_del_teclado_v2
	add a,002h		;4291
	ld (0413dh),a		;4293   ; lee_del_teclado_v2 = lee_del_teclado_v2+2
	pop de			;4296   ; HL = lee_del_teclado_v3+(lee_del_teclado_v2+1)
lee_del_teclado_4297:
	ex de,hl			;4297
	ld a,(0413dh)		;4298   ; lee_del_teclado_v2
	ld e,a			;429b   ; Segundo parametro de min: lee_del_teclado_v2
	ld d,000h		;429c
	call min		;429e   ; r3 = min(DE, lee_del_teclado_v2)
	ex de,hl			;42a1
	push de			;42a2
	ld c,e			;42a3   ; Cuantos bytes: r3
	ld b,d			;42a4
	ld hl,(0423dh)		;42a5   ; A donde: lee_del_teclado_v4
	ex de,hl			;42a8
	ld hl,(0423fh)		;42a9   ; De donde: lee_del_teclado_v5
	call copia_memoria		;42ac   ; copia_memoria(lee_del_teclado_v5, lee_del_teclado_v4, r3)
	pop de			;42af
	ld hl,(0423fh)		;42b0   ; lee_del_teclado_v5
	add hl,de			;42b3
	ld (0423fh),hl		;42b4   ; lee_del_teclado_v5 += r3
	ld a,(0413dh)		;42b7   ; lee_del_teclado_v2
	sub e			;42ba
	ld (0413dh),a		;42bb   ; lee_del_teclado_v2 = lee_del_teclado_v2-(char)r3
	or a			;42be
	jp nz,lee_del_teclado_42C8		;42bf   ; HL = lee_del_teclado_v5+r3; DE = r3; if ((lee_del_teclado_v2-(char)DE)) a 0x42C8
	ld hl,00000h		;42c2
	ld (0423fh),hl		;42c5   ; lee_del_teclado_v5 = 0; HL = 0
lee_del_teclado_42C8:
	ex de,hl			;42c8
	ret			;42c9   ; vuelve con DE

; ----------------------------------------------------------------------
; DATOS close_v1: Variable de close
;   0x42ca..0x42cc  (2 bytes)
DATA_close_v1:
	defb 000h,000h	; 42ca

; ======================================================================
; CODIGO 0x42cc..0x4324  (88 bytes)
; ======================================================================


close:
	ld (042cah),hl		;42cc   ; close_v1 = HL
	call fcb_de		;42cf   ; r1 = fcb_de(HL, DE)
	ex de,hl			;42d2
	ld a,e			;42d3
	or d			;42d4
	jp nz,close_42DC		;42d5   ; DE = r1; if (DE != 0) a 0x42DC
	ld hl,0ffffh		;42d8
	ret			;42db   ; vuelve con -1
close_42DC:
	ld a,(de)			;42dc
	cp 011h		;42dd
	jp c,close_42E7		;42df   ; if (*DE < 17) a 0x42E7
	ld c,000h		;42e2
	jp close_430E		;42e4   ; BC = (hi(BC):0); a 0x430E
close_42E7:
	push de			;42e7
	ld a,010h		;42e8   ; Funcion de MSX-DOS: 16
	call bdos		;42ea   ; r2 = bdos(16)
	ld c,a			;42ed
	pop de			;42ee
	ld hl,00025h		;42ef
	add hl,de			;42f2
	ld a,(hl)			;42f3
	and 080h		;42f4
	jp z,close_430E		;42f6   ; BC = (hi(BC?):r2); if (!(*(DE+37)&128)) a 0x430E
	push bc			;42f9   ; Segundo parametro: BC
	push de			;42fa
	ld hl,0000ch		;42fb
	add hl,de			;42fe   ; Desde: DE+12
	ld de,00015h		;42ff   ; Cuantos bytes: 21
	ld c,000h		;4302   ; Con que: 0
	call rellena_memoria		;4304   ; rellena_memoria(DE+12, 21, 0)
	pop de			;4307
	ld a,013h		;4308   ; Funcion de MSX-DOS: 19
	call bdos		;430a   ; bdos(19, BC)
	pop bc			;430d   ; Fuera de la pila: un parametro
close_430E:
	push bc			;430e   ; Segundo parametro de suelta_fcb: BC
	ld hl,(042cah)		;430f   ; Primer parametro de suelta_fcb: close_v1
	call suelta_fcb		;4312   ; suelta_fcb(close_v1, BC)
	pop bc			;4315   ; Fuera de la pila: un parametro
	ld a,c			;4316
	cp 0ffh		;4317
	jp nz,close_4320		;4319   ; if ((char)BC != 255) a 0x4320
	ld hl,0ffffh		;431c
	ret			;431f   ; vuelve con -1
close_4320:
	ld hl,00000h		;4320
	ret			;4323   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS creat_v1: Variable de creat
;   0x4324..0x4326  (2 bytes)
DATA_creat_v1:
	defb 000h,000h	; 4324

; ----------------------------------------------------------------------
; DATOS creat_v2: Variable de creat
;   0x4326..0x4328  (2 bytes)
DATA_creat_v2:
	defb 000h,000h	; 4326

; ----------------------------------------------------------------------
; DATOS creat_v3: Variable de creat
;   0x4328..0x432a  (2 bytes)
DATA_creat_v3:
	defb 000h,000h	; 4328

; ======================================================================
; CODIGO 0x432a..0x4399  (111 bytes)
; ======================================================================


creat:
	ld (04328h),hl		;432a   ; creat_v3 = HL
	call fcb_nuevo		;432d   ; r1 = fcb_nuevo()
	ld (04326h),hl		;4330   ; creat_v2 = r1
	ld a,l			;4333
	and h			;4334
	inc a			;4335
	jp nz,creat_433D		;4336   ; if (r1 != -1) a 0x433D
	ld hl,0ffffh		;4339
	ret			;433c   ; vuelve con -1
creat_433D:
	ld hl,(04326h)		;433d   ; creat_v2
	add hl,hl			;4340
	ld de,04823h		;4341   ; free_v2
	add hl,de			;4344
	ld a,(hl)			;4345
	inc hl			;4346
	ld h,(hl)			;4347
	ld l,a			;4348   ; Segundo parametro de nombre_a_fcb: free_v2[creat_v2]
	ld (04324h),hl		;4349   ; creat_v1 = free_v2[creat_v2]
	ex de,hl			;434c
	ld hl,(04328h)		;434d   ; Primer parametro de nombre_a_fcb: creat_v3
	call nombre_a_fcb		;4350   ; r2 = nombre_a_fcb(creat_v3, free_v2[creat_v2])
	ld a,l			;4353
	or h			;4354
	jp z,creat_4362		;4355   ; if (r2 == 0) a 0x4362
	ld hl,(04326h)		;4358   ; Primer parametro de suelta_fcb: creat_v2
	call suelta_fcb		;435b   ; r3 = suelta_fcb(creat_v2)
	ld hl,0ffffh		;435e
	ret			;4361   ; vuelve con -1
creat_4362:
	ld hl,(04324h)		;4362   ; creat_v1
	ld de,00025h		;4365
	add hl,de			;4368
	ld (hl),002h		;4369   ; *(creat_v1+37) = 2
	ld hl,(04324h)		;436b   ; creat_v1
	ld a,(hl)			;436e
	cp 011h		;436f
	jp nc,creat_4395		;4371   ; DE = 37; if (*creat_v1 >= 17) a 0x4395
	ld hl,(04324h)		;4374   ; creat_v1
	ex de,hl			;4377
	ld a,013h		;4378   ; Funcion de MSX-DOS: 19
	call bdos		;437a   ; bdos(19)
	ld hl,(04324h)		;437d   ; creat_v1
	ex de,hl			;4380
	ld a,016h		;4381   ; Funcion de MSX-DOS: 22
	call bdos		;4383   ; r5 = bdos(22)
	cp 0ffh		;4386
	jp nz,creat_4395		;4388   ; if (r5 != 255) a 0x4395
	ld hl,(04326h)		;438b   ; Primer parametro de suelta_fcb: creat_v2
	call suelta_fcb		;438e   ; r6 = suelta_fcb(creat_v2)
	ld hl,0ffffh		;4391
	ret			;4394   ; vuelve con -1
creat_4395:
	ld hl,(04326h)		;4395   ; creat_v2
	ret			;4398   ; vuelve con creat_v2

; ----------------------------------------------------------------------
; DATOS open_v1: Variable de open
;   0x4399..0x439b  (2 bytes)
DATA_open_v1:
	defb 000h,000h	; 4399

; ----------------------------------------------------------------------
; DATOS open_v2: Variable de open
;   0x439b..0x439d  (2 bytes)
DATA_open_v2:
	defb 000h,000h	; 439b

; ----------------------------------------------------------------------
; DATOS open_v3: Variable de open
;   0x439d..0x439f  (2 bytes)
DATA_open_v3:
	defb 000h,000h	; 439d

; ----------------------------------------------------------------------
; DATOS open_v4: Variable de open
;   0x439f..0x43a1  (2 bytes)
DATA_open_v4:
	defb 000h,000h	; 439f

; ======================================================================
; CODIGO 0x43a1..0x4433  (146 bytes)
; ======================================================================


open:
	ld (0439fh),hl		;43a1   ; open_v4 = HL
	ex de,hl			;43a4
	ld (0439dh),hl		;43a5   ; open_v3 = DE
	inc h			;43a8
	dec h			;43a9
	jp m,open_43BA		;43aa   ; DE = HL; if (DE < 0) a 0x43BA
	ld hl,(0439dh)		;43ad   ; open_v3
	ex de,hl			;43b0
	ld hl,00002h		;43b1
	call compara_con_signo		;43b4
	jp nc,open_43BE		;43b7   ; if (2 >= open_v3) a 0x43BE
open_43BA:
	ld hl,0ffffh		;43ba
	ret			;43bd   ; vuelve con -1
open_43BE:
	call fcb_nuevo		;43be   ; r1 = fcb_nuevo()
	ld (0439bh),hl		;43c1   ; open_v2 = r1
	ld a,l			;43c4
	and h			;43c5
	inc a			;43c6
	jp nz,open_43CE		;43c7   ; if (r1 != -1) a 0x43CE
	ld hl,0ffffh		;43ca
	ret			;43cd   ; vuelve con -1
open_43CE:
	ld hl,(0439bh)		;43ce   ; open_v2
	add hl,hl			;43d1
	ld de,04823h		;43d2   ; free_v2
	add hl,de			;43d5
	ld a,(hl)			;43d6
	inc hl			;43d7
	ld h,(hl)			;43d8
	ld l,a			;43d9   ; Segundo parametro de nombre_a_fcb: free_v2[open_v2]
	ld (04399h),hl		;43da   ; open_v1 = free_v2[open_v2]
	ex de,hl			;43dd
	ld hl,(0439fh)		;43de   ; Primer parametro de nombre_a_fcb: open_v4
	call nombre_a_fcb		;43e1   ; r2 = nombre_a_fcb(open_v4, free_v2[open_v2])
	ld a,l			;43e4
	or h			;43e5
	jp z,open_43F3		;43e6   ; if (r2 == 0) a 0x43F3
	ld hl,(0439bh)		;43e9   ; Primer parametro de suelta_fcb: open_v2
	call suelta_fcb		;43ec   ; r3 = suelta_fcb(open_v2)
	ld hl,0ffffh		;43ef
	ret			;43f2   ; vuelve con -1
open_43F3:
	ld hl,(0439dh)		;43f3   ; open_v3
	inc hl			;43f6
	ld a,l			;43f7
	ld hl,(04399h)		;43f8   ; open_v1
	ld de,00025h		;43fb
	add hl,de			;43fe
	ld (hl),a			;43ff   ; *(open_v1+37) = (char)(open_v3+1)
	ld hl,(04399h)		;4400   ; open_v1
	ld a,(hl)			;4403
	cp 011h		;4404
	jp nc,open_4421		;4406   ; DE = 37; if (*open_v1 >= 17) a 0x4421
	ld hl,(04399h)		;4409   ; open_v1
	ex de,hl			;440c
	ld a,00fh		;440d   ; Funcion de MSX-DOS: 15
	call bdos		;440f   ; r4 = bdos(15)
	cp 0ffh		;4412
	jp nz,open_4421		;4414   ; if (r4 != 255) a 0x4421
	ld hl,(0439bh)		;4417   ; Primer parametro de suelta_fcb: open_v2
	call suelta_fcb		;441a   ; r5 = suelta_fcb(open_v2)
	ld hl,0ffffh		;441d
	ret			;4420   ; vuelve con -1
open_4421:
	ld hl,(0439bh)		;4421   ; open_v2
	ret			;4424   ; vuelve con open_v2
es_dispositivo:
	call fcb_de		;4425   ; r1 = fcb_de(HL, DE)
	ld a,(hl)			;4428
	cp 011h		;4429
	jp c,es_dispositivo_4431		;442b   ; if (*r1 < 17) a 0x4431
	ld a,001h		;442e
	ret			;4430   ; vuelve con 1
es_dispositivo_4431:
	xor a			;4431
	ret			;4432   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS nombre_a_fcb_v1: Variable de nombre_a_fcb
;   0x4433..0x4435  (2 bytes)
DATA_nombre_a_fcb_v1:
	defb 000h,000h	; 4433

; ----------------------------------------------------------------------
; DATOS nombre_a_fcb_v2: Variable de nombre_a_fcb
;   0x4435..0x4437  (2 bytes)
DATA_nombre_a_fcb_v2:
	defb 000h,000h	; 4435

; ----------------------------------------------------------------------
; DATOS nombre_a_fcb_v3: Variable de nombre_a_fcb
;   0x4437..0x4439  (2 bytes)
DATA_nombre_a_fcb_v3:
	defb 000h,000h	; 4437

; ======================================================================
; CODIGO 0x4439..0x4522  (233 bytes)
; ======================================================================


nombre_a_fcb:
	ld (04437h),hl		;4439   ; nombre_a_fcb_v3 = HL
	ex de,hl			;443c
	ld (04435h),hl		;443d   ; nombre_a_fcb_v2 = DE
	ld hl,(04437h)		;4440   ; nombre_a_fcb_v3
	ld (04433h),hl		;4443   ; nombre_a_fcb_v1 = nombre_a_fcb_v3
	ld c,000h		;4446   ; Con que: 0
	ld de,00026h		;4448   ; Cuantos bytes: 38
	ld hl,(04435h)		;444b   ; Desde: nombre_a_fcb_v2
	call rellena_memoria		;444e   ; rellena_memoria(nombre_a_fcb_v2, 38, 0)
	ld c,020h		;4451   ; Con que: 32
	ld de,0000bh		;4453   ; Cuantos bytes: 11
	ld hl,(04435h)		;4456   ; nombre_a_fcb_v2
	inc hl			;4459   ; Desde: nombre_a_fcb_v2+1
	call rellena_memoria		;445a   ; rellena_memoria(nombre_a_fcb_v2+1, 11, 32)
	ld hl,(04433h)		;445d   ; Primer parametro de que_dispositivo: nombre_a_fcb_v1
	call que_dispositivo		;4460   ; r3 = que_dispositivo(nombre_a_fcb_v1, DE?)
	ld hl,(04435h)		;4463   ; nombre_a_fcb_v2
	ld (hl),a			;4466   ; *nombre_a_fcb_v2 = r3
	or a			;4467
	jp z,nombre_a_fcb_4478		;4468   ; if (!r3) a 0x4478
	ld hl,(04433h)		;446b   ; nombre_a_fcb_v1
	inc hl			;446e
	inc hl			;446f
	inc hl			;4470
	inc hl			;4471
	ld (04433h),hl		;4472   ; nombre_a_fcb_v1 += 4
	jp nombre_a_fcb_44A8		;4475   ; a 0x44A8
nombre_a_fcb_4478:
	ld hl,(04433h)		;4478   ; nombre_a_fcb_v1
	ld a,(hl)			;447b
	or a			;447c
	jp z,nombre_a_fcb_44A8		;447d   ; if (!*nombre_a_fcb_v1) a 0x44A8
	ld hl,(04433h)		;4480   ; nombre_a_fcb_v1
	inc hl			;4483
	ld a,(hl)			;4484
	cp 03ah		;4485
	jp nz,nombre_a_fcb_44A8		;4487   ; if (*(nombre_a_fcb_v1+1) != 58':') a 0x44A8
	ld hl,(04433h)		;448a   ; nombre_a_fcb_v1
	ld a,(hl)			;448d   ; Letra: *nombre_a_fcb_v1
	call toupper		;448e   ; r4 = toupper(*nombre_a_fcb_v1)
	add a,0c0h		;4491
	ld hl,(04435h)		;4493   ; nombre_a_fcb_v2
	ld (hl),a			;4496   ; *nombre_a_fcb_v2 = r4-64
	cp 011h		;4497
	jp c,nombre_a_fcb_44A0		;4499   ; if ((r4-64) < 17) a 0x44A0
	ld hl,0ffffh		;449c
	ret			;449f   ; vuelve con -1
nombre_a_fcb_44A0:
	ld hl,(04433h)		;44a0   ; nombre_a_fcb_v1
	inc hl			;44a3
	inc hl			;44a4
	ld (04433h),hl		;44a5   ; nombre_a_fcb_v1 += 2
nombre_a_fcb_44A8:
	ld bc,00008h		;44a8   ; Tercer parametro de trozo_de_nombre: 8
	ld hl,(04435h)		;44ab   ; nombre_a_fcb_v2
	inc hl			;44ae   ; Segundo parametro de trozo_de_nombre: nombre_a_fcb_v2+1
	ex de,hl			;44af
	ld hl,(04433h)		;44b0   ; Primer parametro de trozo_de_nombre: nombre_a_fcb_v1
	call trozo_de_nombre		;44b3   ; r5 = trozo_de_nombre(nombre_a_fcb_v1, nombre_a_fcb_v2+1, 8)
	ld (04433h),hl		;44b6   ; nombre_a_fcb_v1 = r5
	ld a,l			;44b9
	or h			;44ba
	jp z,nombre_a_fcb_44EC		;44bb   ; if (r5 == 0) a 0x44EC
	ld hl,(04433h)		;44be   ; nombre_a_fcb_v1
	ld a,(hl)			;44c1
	cp 02eh		;44c2
	jp nz,nombre_a_fcb_44E4		;44c4   ; if (*nombre_a_fcb_v1 != 46'.') a 0x44E4
	ld bc,00003h		;44c7   ; Tercer parametro de trozo_de_nombre: 3
	ld hl,(04435h)		;44ca   ; nombre_a_fcb_v2
	ld de,00009h		;44cd
	add hl,de			;44d0   ; Segundo parametro de trozo_de_nombre: nombre_a_fcb_v2+9
	ex de,hl			;44d1
	ld hl,(04433h)		;44d2   ; nombre_a_fcb_v1
	inc hl			;44d5   ; Primer parametro de trozo_de_nombre: nombre_a_fcb_v1+1
	ld (04433h),hl		;44d6   ; nombre_a_fcb_v1++
	call trozo_de_nombre		;44d9   ; r6 = trozo_de_nombre(nombre_a_fcb_v1+1, nombre_a_fcb_v2+9, 3)
	ld (04433h),hl		;44dc   ; nombre_a_fcb_v1 = r6
	ld a,l			;44df
	or h			;44e0
	jp z,nombre_a_fcb_44EC		;44e1   ; if (r6 == 0) a 0x44EC
nombre_a_fcb_44E4:
	ld hl,(04433h)		;44e4   ; nombre_a_fcb_v1
	ld a,(hl)			;44e7
	or a			;44e8
	jp z,nombre_a_fcb_44F0		;44e9   ; if (!*nombre_a_fcb_v1) a 0x44F0
nombre_a_fcb_44EC:
	ld hl,0ffffh		;44ec
	ret			;44ef   ; vuelve con -1
nombre_a_fcb_44F0:
	ld hl,(04437h)		;44f0   ; nombre_a_fcb_v3
	ld (04433h),hl		;44f3   ; nombre_a_fcb_v1 = nombre_a_fcb_v3
nombre_a_fcb_44F6:
	ld hl,(04433h)		;44f6   ; nombre_a_fcb_v1
	ld a,(hl)			;44f9
	or a			;44fa
	jp z,nombre_a_fcb_451E		;44fb   ; if (!*nombre_a_fcb_v1) a 0x451E
	ld hl,(04433h)		;44fe   ; nombre_a_fcb_v1
	ld a,(hl)			;4501
	cp 03fh		;4502
	jp z,nombre_a_fcb_4510		;4504   ; if (*nombre_a_fcb_v1 == 63'?') a 0x4510
	ld hl,(04433h)		;4507   ; nombre_a_fcb_v1
	ld a,(hl)			;450a
	cp 02ah		;450b
	jp nz,nombre_a_fcb_4514		;450d   ; if (*nombre_a_fcb_v1 != 42'*') a 0x4514
nombre_a_fcb_4510:
	ld hl,0fffeh		;4510
	ret			;4513   ; vuelve con -2
nombre_a_fcb_4514:
	ld hl,(04433h)		;4514   ; nombre_a_fcb_v1
	inc hl			;4517
	ld (04433h),hl		;4518   ; nombre_a_fcb_v1++
	jp nombre_a_fcb_44F6		;451b   ; a 0x44F6
nombre_a_fcb_451E:
	ld hl,00000h		;451e
	ret			;4521   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v1: Variable de trozo_de_nombre
;   0x4522..0x4524  (2 bytes)
DATA_trozo_de_nombre_v1:
	defb 000h,000h	; 4522

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v2: Variable de trozo_de_nombre
;   0x4524..0x4526  (2 bytes)
DATA_trozo_de_nombre_v2:
	defb 000h,000h	; 4524

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v3: Variable de trozo_de_nombre
;   0x4526..0x4528  (2 bytes)
DATA_trozo_de_nombre_v3:
	defb 000h,000h	; 4526

; ----------------------------------------------------------------------
; DATOS trozo_de_nombre_v4: Variable de trozo_de_nombre
;   0x4528..0x452a  (2 bytes)
DATA_trozo_de_nombre_v4:
	defb 000h,000h	; 4528

; ======================================================================
; CODIGO 0x452a..0x45c4  (154 bytes)
; ======================================================================


trozo_de_nombre:
	ld (04528h),hl		;452a   ; trozo_de_nombre_v4 = HL
	ex de,hl			;452d
	ld (04526h),hl		;452e   ; trozo_de_nombre_v3 = DE
	ld l,c			;4531
	ld h,b			;4532
	ld (04524h),hl		;4533   ; trozo_de_nombre_v2 = BC
	ld hl,00000h		;4536
	ld (04522h),hl		;4539   ; trozo_de_nombre_v1 = 0; DE = HL
trozo_de_nombre_453C:
	ld hl,(04528h)		;453c   ; trozo_de_nombre_v4
	ld a,(hl)			;453f
	or a			;4540
	jp z,trozo_de_nombre_45C0		;4541   ; if (!*trozo_de_nombre_v4) a 0x45C0
	ld hl,(04528h)		;4544   ; trozo_de_nombre_v4
	ld a,(hl)			;4547
	cp 020h		;4548
	jp z,trozo_de_nombre_45C0		;454a   ; if (*trozo_de_nombre_v4 == 32) a 0x45C0
	ld hl,(04528h)		;454d   ; trozo_de_nombre_v4
	ld a,(hl)			;4550
	cp 02eh		;4551
	jp z,trozo_de_nombre_45C0		;4553   ; if (*trozo_de_nombre_v4 == 46'.') a 0x45C0
	ld hl,(04528h)		;4556   ; trozo_de_nombre_v4
	ld a,(hl)			;4559
	cp 03ah		;455a
	jp z,trozo_de_nombre_45C0		;455c   ; if (*trozo_de_nombre_v4 == 58':') a 0x45C0
	ld hl,(04528h)		;455f   ; trozo_de_nombre_v4
	ld a,(hl)			;4562
	cp 03bh		;4563
	jp z,trozo_de_nombre_45C0		;4565   ; if (*trozo_de_nombre_v4 == 59';') a 0x45C0
	ld hl,(04524h)		;4568   ; trozo_de_nombre_v2
	ex de,hl			;456b
	ld hl,(04522h)		;456c   ; trozo_de_nombre_v1
	ld a,l			;456f
	sub e			;4570
	ld a,h			;4571
	sbc a,d			;4572
	jp c,trozo_de_nombre_457A		;4573   ; if (trozo_de_nombre_v1 < trozo_de_nombre_v2u) a 0x457A
	ld hl,00000h		;4576
	ret			;4579   ; vuelve con 0
trozo_de_nombre_457A:
	ld hl,(04528h)		;457a   ; trozo_de_nombre_v4
	ld a,(hl)			;457d   ; Letra: *trozo_de_nombre_v4
	inc hl			;457e
	ld (04528h),hl		;457f   ; trozo_de_nombre_v4++
	call toupper		;4582   ; r1 = toupper(*trozo_de_nombre_v4)
	ld hl,(04526h)		;4585   ; trozo_de_nombre_v3
	ld (hl),a			;4588   ; *trozo_de_nombre_v3 = r1
	cp 02ah		;4589
	jp nz,trozo_de_nombre_45AF		;458b   ; if (r1 != 42'*') a 0x45AF
trozo_de_nombre_458E:
	ld hl,(04524h)		;458e   ; trozo_de_nombre_v2
	ex de,hl			;4591
	ld hl,(04522h)		;4592   ; trozo_de_nombre_v1
	ld a,l			;4595
	sub e			;4596
	ld a,h			;4597
	sbc a,d			;4598
	jp nc,trozo_de_nombre_453C		;4599   ; DE = trozo_de_nombre_v2; if (trozo_de_nombre_v1 >= DEu) a 0x453C
	ld hl,(04526h)		;459c   ; trozo_de_nombre_v3
	ld (hl),03fh		;459f   ; *trozo_de_nombre_v3 = 63
	inc hl			;45a1
	ld (04526h),hl		;45a2   ; trozo_de_nombre_v3++
	ld hl,(04522h)		;45a5   ; trozo_de_nombre_v1
	inc hl			;45a8
	ld (04522h),hl		;45a9   ; trozo_de_nombre_v1++
	jp trozo_de_nombre_458E		;45ac   ; a 0x458E
trozo_de_nombre_45AF:
	ld hl,(04526h)		;45af   ; trozo_de_nombre_v3
	inc hl			;45b2
	ld (04526h),hl		;45b3   ; trozo_de_nombre_v3++
	ld hl,(04522h)		;45b6   ; trozo_de_nombre_v1
	inc hl			;45b9
	ld (04522h),hl		;45ba   ; trozo_de_nombre_v1++
	jp trozo_de_nombre_453C		;45bd   ; a 0x453C
trozo_de_nombre_45C0:
	ld hl,(04528h)		;45c0   ; trozo_de_nombre_v4
	ret			;45c3   ; vuelve con trozo_de_nombre_v4

; ----------------------------------------------------------------------
; DATOS que_dispositivo_v1: Variable de que_dispositivo
;   0x45c4..0x45c6  (2 bytes)
DATA_que_dispositivo_v1:
	defb 000h,000h	; 45c4

; ======================================================================
; CODIGO 0x45c6..0x4647  (129 bytes)
; ======================================================================


que_dispositivo:
	ld (045c4h),hl		;45c6   ; que_dispositivo_v1 = HL
	ex de,hl			;45c9
	ld hl,0466ah		;45ca   ; Primer parametro de mismo_nombre: txt_466A
	call mismo_nombre		;45cd   ; r1 = mismo_nombre(txt_466A, HL)
	or a			;45d0
	jp z,que_dispositivo_45D7		;45d1   ; if (!r1) a 0x45D7
	ld a,011h		;45d4
	ret			;45d6   ; vuelve con 17
que_dispositivo_45D7:
	ld hl,(045c4h)		;45d7   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;45da
	ld hl,04665h		;45db   ; Primer parametro de mismo_nombre: txt_4665
	call mismo_nombre		;45de   ; r2 = mismo_nombre(txt_4665, que_dispositivo_v1)
	or a			;45e1
	jp nz,que_dispositivo_45F3		;45e2   ; if (r2) a 0x45F3
	ld hl,(045c4h)		;45e5   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;45e8
	ld hl,04660h		;45e9   ; Primer parametro de mismo_nombre: txt_4660
	call mismo_nombre		;45ec   ; r3 = mismo_nombre(txt_4660, que_dispositivo_v1)
	or a			;45ef
	jp z,que_dispositivo_45F6		;45f0   ; if (!r3) a 0x45F6
que_dispositivo_45F3:
	ld a,012h		;45f3
	ret			;45f5   ; vuelve con 18
que_dispositivo_45F6:
	ld hl,(045c4h)		;45f6   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;45f9
	ld hl,0465bh		;45fa   ; Primer parametro de mismo_nombre: txt_465B
	call mismo_nombre		;45fd   ; r4 = mismo_nombre(txt_465B, que_dispositivo_v1)
	or a			;4600
	jp nz,que_dispositivo_4612		;4601   ; if (r4) a 0x4612
	ld hl,(045c4h)		;4604   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;4607
	ld hl,04656h		;4608   ; Primer parametro de mismo_nombre: txt_4656
	call mismo_nombre		;460b   ; r5 = mismo_nombre(txt_4656, que_dispositivo_v1)
	or a			;460e
	jp z,que_dispositivo_4615		;460f   ; if (!r5) a 0x4615
que_dispositivo_4612:
	ld a,013h		;4612
	ret			;4614   ; vuelve con 19
que_dispositivo_4615:
	ld hl,(045c4h)		;4615   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;4618
	ld hl,04651h		;4619   ; Primer parametro de mismo_nombre: txt_4651
	call mismo_nombre		;461c   ; r6 = mismo_nombre(txt_4651, que_dispositivo_v1)
	or a			;461f
	jp nz,que_dispositivo_4631		;4620   ; if (r6) a 0x4631
	ld hl,(045c4h)		;4623   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;4626
	ld hl,0464ch		;4627   ; Primer parametro de mismo_nombre: txt_464C
	call mismo_nombre		;462a   ; r7 = mismo_nombre(txt_464C, que_dispositivo_v1)
	or a			;462d
	jp z,que_dispositivo_4634		;462e   ; if (!r7) a 0x4634
que_dispositivo_4631:
	ld a,014h		;4631
	ret			;4633   ; vuelve con 20
que_dispositivo_4634:
	ld hl,(045c4h)		;4634   ; Segundo parametro de mismo_nombre: que_dispositivo_v1
	ex de,hl			;4637
	ld hl,04647h		;4638   ; Primer parametro de mismo_nombre: txt_4647
	call mismo_nombre		;463b   ; r8 = mismo_nombre(txt_4647, que_dispositivo_v1)
	or a			;463e
	jp z,que_dispositivo_4645		;463f   ; if (!r8) a 0x4645
	ld a,015h		;4642
	ret			;4644   ; vuelve con 21
que_dispositivo_4645:
	xor a			;4645
	ret			;4646   ; vuelve con 0

; ----------------------------------------------------------------------
; DATOS txt_4647: "nul:"
;   0x4647..0x464c  (5 bytes)
DATA_txt_4647:
	defb 06eh,075h,06ch,03ah,000h	; 4647

; ----------------------------------------------------------------------
; DATOS txt_464C: "axi:"
;   0x464c..0x4651  (5 bytes)
DATA_txt_464C:
	defb 061h,078h,069h,03ah,000h	; 464c

; ----------------------------------------------------------------------
; DATOS txt_4651: "rdr:"
;   0x4651..0x4656  (5 bytes)
DATA_txt_4651:
	defb 072h,064h,072h,03ah,000h	; 4651

; ----------------------------------------------------------------------
; DATOS txt_4656: "axo:"
;   0x4656..0x465b  (5 bytes)
DATA_txt_4656:
	defb 061h,078h,06fh,03ah,000h	; 4656

; ----------------------------------------------------------------------
; DATOS txt_465B: "pun:"
;   0x465b..0x4660  (5 bytes)
DATA_txt_465B:
	defb 070h,075h,06eh,03ah,000h	; 465b

; ----------------------------------------------------------------------
; DATOS txt_4660: "prn:"
;   0x4660..0x4665  (5 bytes)
DATA_txt_4660:
	defb 070h,072h,06eh,03ah,000h	; 4660

; ----------------------------------------------------------------------
; DATOS txt_4665: "lst:"
;   0x4665..0x466a  (5 bytes)
DATA_txt_4665:
	defb 06ch,073h,074h,03ah,000h	; 4665

; ----------------------------------------------------------------------
; DATOS txt_466A: "con:"
;   0x466a..0x466f  (5 bytes)
DATA_txt_466A:
	defb 063h,06fh,06eh,03ah,000h	; 466a

; ----------------------------------------------------------------------
; DATOS mismo_nombre_v1: Variable de mismo_nombre
;   0x466f..0x4671  (2 bytes)
DATA_mismo_nombre_v1:
	defb 000h,000h	; 466f

; ----------------------------------------------------------------------
; DATOS mismo_nombre_v2: Variable de mismo_nombre
;   0x4671..0x4673  (2 bytes)
DATA_mismo_nombre_v2:
	defb 000h,000h	; 4671

; ======================================================================
; CODIGO 0x4673..0x469e  (43 bytes)
; ======================================================================


mismo_nombre:
	ld (04671h),hl		;4673   ; mismo_nombre_v2 = HL
	ex de,hl			;4676
	ld (0466fh),hl		;4677   ; mismo_nombre_v1 = DE
mismo_nombre_467A:
	ld hl,(04671h)		;467a   ; mismo_nombre_v2
	ld a,(hl)			;467d
	or a			;467e
	jp z,mismo_nombre_469B		;467f   ; if (!*mismo_nombre_v2) a 0x469B
	ld hl,(0466fh)		;4682   ; mismo_nombre_v1
	ld a,(hl)			;4685   ; Letra: *mismo_nombre_v1
	inc hl			;4686
	ld (0466fh),hl		;4687   ; mismo_nombre_v1++
	call tolower		;468a   ; r1 = tolower(*mismo_nombre_v1)
	ld hl,(04671h)		;468d   ; mismo_nombre_v2
	ld e,(hl)			;4690
	inc hl			;4691
	ld (04671h),hl		;4692   ; mismo_nombre_v2++
	cp e			;4695
	jp z,mismo_nombre_467A		;4696   ; if (r1 == *mismo_nombre_v2) a 0x467A
	xor a			;4699
	ret			;469a   ; vuelve con 0
mismo_nombre_469B:
	ld a,001h		;469b
	ret			;469d   ; vuelve con 1

; ----------------------------------------------------------------------
; DATOS fcb_de_v1: Variable de fcb_de
;   0x469e..0x46a0  (2 bytes)
DATA_fcb_de_v1:
	defb 000h,000h	; 469e

; ======================================================================
; CODIGO 0x46a0..0x46c6  (38 bytes)
; ======================================================================


fcb_de:
	ld (0469eh),hl		;46a0   ; fcb_de_v1 = HL
	inc h			;46a3
	dec h			;46a4
	jp m,fcb_de_46B5		;46a5   ; if (HL < 0) a 0x46B5
	ld hl,(0469eh)		;46a8   ; fcb_de_v1
	ex de,hl			;46ab
	ld hl,00014h		;46ac
	call compara_con_signo		;46af
	jp nc,fcb_de_46B9		;46b2   ; if (20 >= fcb_de_v1) a 0x46B9
fcb_de_46B5:
	ld hl,00000h		;46b5
	ret			;46b8   ; vuelve con 0
fcb_de_46B9:
	ld hl,(0469eh)		;46b9   ; fcb_de_v1
	add hl,hl			;46bc
	ld de,04823h		;46bd   ; free_v2
	add hl,de			;46c0
	ld a,(hl)			;46c1
	inc hl			;46c2
	ld h,(hl)			;46c3
	ld l,a			;46c4
	ret			;46c5   ; vuelve con free_v2[fcb_de_v1]

; ----------------------------------------------------------------------
; DATOS suelta_fcb_v1: Variable de suelta_fcb
;   0x46c6..0x46c8  (2 bytes)
DATA_suelta_fcb_v1:
	defb 000h,000h	; 46c6

; ======================================================================
; CODIGO 0x46c8..0x46f2  (42 bytes)
; ======================================================================


suelta_fcb:
	ld (046c6h),hl		;46c8   ; suelta_fcb_v1 = HL
	add hl,hl			;46cb
	ld de,04823h		;46cc   ; free_v2
	add hl,de			;46cf
	ld a,(hl)			;46d0
	inc hl			;46d1
	or (hl)			;46d2
	ret z			;46d3   ; if (free_v2[HL] == 0) vuelve
	ld hl,(046c6h)		;46d4   ; suelta_fcb_v1
	add hl,hl			;46d7
	ld de,04823h		;46d8   ; free_v2
	add hl,de			;46db
	ld e,(hl)			;46dc   ; Que: free_v2[suelta_fcb_v1]
	inc hl			;46dd   ; Segundo parametro: v4824+suelta_fcb_v1*2
	ld d,(hl)			;46de
	ex de,hl			;46df
	call free		;46e0   ; r1 = free(free_v2[suelta_fcb_v1], v4824+suelta_fcb_v1*2)
	ld hl,(046c6h)		;46e3   ; suelta_fcb_v1
	add hl,hl			;46e6
	ld de,04823h		;46e7   ; free_v2
	add hl,de			;46ea
	ld de,00000h		;46eb
	ld (hl),e			;46ee
	inc hl			;46ef
	ld (hl),d			;46f0   ; free_v2[suelta_fcb_v1] = 0
	ret			;46f1

; ----------------------------------------------------------------------
; DATOS fcb_nuevo_v1: Variable de fcb_nuevo
;   0x46f2..0x46f4  (2 bytes)
DATA_fcb_nuevo_v1:
	defb 000h,000h	; 46f2

; ======================================================================
; CODIGO 0x46f4..0x474a  (86 bytes)
; ======================================================================


fcb_nuevo:
	ld hl,00000h		;46f4
	ld (046f2h),hl		;46f7   ; fcb_nuevo_v1 = 0
fcb_nuevo_46FA:
	ld hl,(046f2h)		;46fa   ; fcb_nuevo_v1
	ld a,l			;46fd
	sub 014h		;46fe
	ld a,h			;4700
	sbc a,000h		;4701
	jp nc,fcb_nuevo_471E		;4703   ; if (fcb_nuevo_v1 >= 20) a 0x471E
	ld hl,(046f2h)		;4706   ; fcb_nuevo_v1
	add hl,hl			;4709
	ld de,04823h		;470a   ; free_v2
	add hl,de			;470d
	ld a,(hl)			;470e
	inc hl			;470f
	or (hl)			;4710
	jp z,fcb_nuevo_471E		;4711   ; if (free_v2[fcb_nuevo_v1] == 0) a 0x471E
	ld hl,(046f2h)		;4714   ; fcb_nuevo_v1
	inc hl			;4717
	ld (046f2h),hl		;4718   ; fcb_nuevo_v1++
	jp fcb_nuevo_46FA		;471b   ; a 0x46FA
fcb_nuevo_471E:
	ld hl,(046f2h)		;471e   ; fcb_nuevo_v1
	ld a,l			;4721
	sub 014h		;4722
	ld a,h			;4724
	sbc a,000h		;4725
	jp nc,fcb_nuevo_4742		;4727   ; if (fcb_nuevo_v1 >= 20) a 0x4742
	ld hl,00026h		;472a   ; Cuantos bytes: 38
	call alloc		;472d   ; r1 = alloc(38)
	ld c,l			;4730
	ld b,h			;4731
	ld hl,(046f2h)		;4732   ; fcb_nuevo_v1
	add hl,hl			;4735
	ld de,04823h		;4736   ; free_v2
	add hl,de			;4739
	ld (hl),c			;473a
	inc hl			;473b
	ld (hl),b			;473c   ; free_v2[fcb_nuevo_v1] = r1
	ld a,c			;473d
	or b			;473e
	jp nz,fcb_nuevo_4746		;473f   ; if (r1 != 0) a 0x4746
fcb_nuevo_4742:
	ld hl,0ffffh		;4742
	ret			;4745   ; vuelve con -1
fcb_nuevo_4746:
	ld hl,(046f2h)		;4746   ; fcb_nuevo_v1
	ret			;4749   ; vuelve con fcb_nuevo_v1

; ----------------------------------------------------------------------
; DATOS kbhit_v1: Variable de kbhit
;   0x474a..0x474b  (1 bytes)
DATA_kbhit_v1:
	defb 000h	; 474a

; ======================================================================
; CODIGO 0x474b..0x47a3  (88 bytes)
; ======================================================================


kbhit:
	ld a,(0474ah)		;474b   ; kbhit_v1
	or a			;474e
	jp nz,kbhit_475B		;474f   ; if (kbhit_v1) a 0x475B
	ld a,00bh		;4752   ; Funcion de MSX-DOS: 11
	call bdos		;4754   ; r1 = bdos(11)
	or a			;4757
	jp z,kbhit_475E		;4758   ; if (!r1) a 0x475E
kbhit_475B:
	ld a,001h		;475b
	ret			;475d
kbhit_475E:
	xor a			;475e
	ret			;475f
getch:
	ld a,(0474ah)		;4760   ; kbhit_v1
	ld l,a			;4763
	inc l			;4764
	dec l			;4765
	jp z,getch_476F		;4766   ; L = kbhit_v1; if (!kbhit_v1) a 0x476F
	xor a			;4769
	ld (0474ah),a		;476a   ; kbhit_v1 = 0
	ld a,l			;476d
	ret			;476e
getch_476F:
	ld a,001h		;476f
	jp bdos		;4771   ; vuelve con bdos(1)
mira_control_c:
	ld a,00bh		;4774   ; Funcion de MSX-DOS: 11
	call bdos		;4776   ; r1 = bdos(11)
	or a			;4779
	ret z			;477a   ; if (!r1) vuelve
	ld a,001h		;477b   ; Funcion de MSX-DOS: 1
	call bdos		;477d   ; r2 = bdos(1)
	ld (0474ah),a		;4780   ; kbhit_v1 = r2
	cp 003h		;4783
	ret nz			;4785   ; if (r2 != 3) vuelve
	ld e,05eh		;4786
	ld a,002h		;4788   ; Funcion de MSX-DOS: 2
	call bdos		;478a   ; bdos(2)
	ld e,043h		;478d
	ld a,002h		;478f   ; Funcion de MSX-DOS: 2
	call bdos		;4791   ; r4 = bdos(2)
	ld hl,00001h		;4794
	jp _exit		;4797   ; vuelve con _exit(1)
putch:
	push af			;479a
	ld e,a			;479b
	ld a,002h		;479c   ; Funcion de MSX-DOS: 2
	call bdos		;479e   ; bdos(2)
	pop af			;47a1
	ret			;47a2

; ----------------------------------------------------------------------
; DATOS free_v1: Datos de free
;   0x47a3..0x4823  (128 bytes)
DATA_free_v1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4803  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4813  ................

; ----------------------------------------------------------------------
; DATOS free_v2: Datos de free
;   0x4823..0x484b  (40 bytes)
DATA_free_v2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4823  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4833  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4843  ........

; ----------------------------------------------------------------------
; DATOS free_v3: Datos de free
;   0x484b..0x485a  (15 bytes)
DATA_free_v3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 484b  ...............

; ----------------------------------------------------------------------
; DATOS free_v4: Datos de free
;   0x485a..0x4869  (15 bytes)
DATA_free_v4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 485a  ...............

; ----------------------------------------------------------------------
; DATOS free_v5: Datos de free
;   0x4869..0x48e1  (120 bytes)
DATA_free_v5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4869  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4879  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4889  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4899  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 48c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 48d9  ........

; ----------------------------------------------------------------------
; DATOS free_v6: Variable de free
;   0x48e1..0x48e3  (2 bytes)
DATA_free_v6:
	defb 000h,000h	; 48e1

; ----------------------------------------------------------------------
; DATOS free_v7: Variable de free
;   0x48e3..0x48e5  (2 bytes)
DATA_free_v7:
	defb 000h,000h	; 48e3

; ----------------------------------------------------------------------
; DATOS free_v8: Variable de free
;   0x48e5..0x48e7  (2 bytes)
DATA_free_v8:
	defb 000h,000h	; 48e5

; ----------------------------------------------------------------------
; DATOS free_v9: Variable de free
;   0x48e7..0x48e9  (2 bytes)
DATA_free_v9:
	defb 000h,000h	; 48e7

; ----------------------------------------------------------------------
; DATOS free_v10: Variable de free
;   0x48e9..0x48eb  (2 bytes)
DATA_free_v10:
	defb 000h,000h	; 48e9

; ----------------------------------------------------------------------
; DATOS free_v11: Variable de free
;   0x48eb..0x48ed  (2 bytes)
DATA_free_v11:
	defb 000h,000h	; 48eb

; ----------------------------------------------------------------------
; DATOS free_v12: Variable de free
;   0x48ed..0x48ef  (2 bytes)
DATA_free_v12:
	defb 000h,000h	; 48ed

; ======================================================================
; CODIGO 0x48ef..0x4acc  (477 bytes)
; ======================================================================


free:
	dec hl			;48ef
	dec hl			;48f0
	dec hl			;48f1
	dec hl			;48f2
	ld (048e7h),hl		;48f3   ; free_v9 = HL-4
	ld hl,(048edh)		;48f6   ; free_v12
	ld (048e5h),hl		;48f9   ; free_v8 = free_v12
free_48FC:
	ld hl,(048e7h)		;48fc   ; free_v9
	ex de,hl			;48ff
	ld hl,(048e5h)		;4900   ; free_v8
	ld a,l			;4903
	sub e			;4904
	ld a,h			;4905
	sbc a,d			;4906
	jp nc,free_491A		;4907   ; if (free_v8 >= free_v9u) a 0x491A
	ld hl,(048e5h)		;490a   ; free_v8
	ld e,(hl)			;490d
	inc hl			;490e
	ld d,(hl)			;490f
	ld hl,(048e7h)		;4910   ; free_v9
	ld a,l			;4913
	sub e			;4914
	ld a,h			;4915
	sbc a,d			;4916
	jp c,free_4955		;4917   ; DE = *(int*)free_v8; if (free_v9 < DEu) a 0x4955
free_491A:
	ld hl,(048e5h)		;491a   ; free_v8
	ld e,(hl)			;491d
	inc hl			;491e
	ld d,(hl)			;491f
	ld hl,(048e5h)		;4920   ; free_v8
	ld a,l			;4923
	sub e			;4924
	ld a,h			;4925
	sbc a,d			;4926
	jp c,free_4948		;4927   ; DE = *(int*)free_v8; if (free_v8 < DEu) a 0x4948
	ld hl,(048e7h)		;492a   ; free_v9
	ex de,hl			;492d
	ld hl,(048e5h)		;492e   ; free_v8
	ld a,l			;4931
	sub e			;4932
	ld a,h			;4933
	sbc a,d			;4934
	jp c,free_4955		;4935   ; DE = free_v9; if (free_v8 < DEu) a 0x4955
	ld hl,(048e5h)		;4938   ; free_v8
	ld e,(hl)			;493b
	inc hl			;493c
	ld d,(hl)			;493d
	ld hl,(048e7h)		;493e   ; free_v9
	ld a,l			;4941
	sub e			;4942
	ld a,h			;4943
	sbc a,d			;4944
	jp c,free_4955		;4945   ; DE = *(int*)free_v8; if (free_v9 < DEu) a 0x4955
free_4948:
	ld hl,(048e5h)		;4948   ; free_v8
	ld a,(hl)			;494b
	inc hl			;494c
	ld h,(hl)			;494d
	ld l,a			;494e
	ld (048e5h),hl		;494f   ; free_v8 = *(int*)free_v8
	jp free_48FC		;4952   ; a 0x48FC
free_4955:
	ld hl,(048e5h)		;4955   ; free_v8
	ld c,(hl)			;4958
	inc hl			;4959
	ld b,(hl)			;495a
	ld hl,(048e7h)		;495b   ; free_v9
	inc hl			;495e
	inc hl			;495f
	ld a,(hl)			;4960
	inc hl			;4961
	ld h,(hl)			;4962
	ld l,a			;4963
	add hl,hl			;4964
	add hl,hl			;4965
	ex de,hl			;4966
	ld hl,(048e7h)		;4967   ; free_v9
	add hl,de			;496a
	call compara_bc_con_signo		;496b
	jp nz,free_499C		;496e   ; if (free_v9+*(int*)(free_v9+2)*4 != *(int*)free_v8) a 0x499C
	ld hl,(048e5h)		;4971   ; free_v8
	ld a,(hl)			;4974
	inc hl			;4975
	ld h,(hl)			;4976
	ld l,a			;4977
	inc hl			;4978
	inc hl			;4979
	ld e,(hl)			;497a
	inc hl			;497b
	ld d,(hl)			;497c
	ld hl,(048e7h)		;497d   ; free_v9
	inc hl			;4980
	inc hl			;4981
	ld a,(hl)			;4982
	add a,e			;4983
	ld (hl),a			;4984
	inc hl			;4985
	ld a,(hl)			;4986
	adc a,d			;4987
	ld (hl),a			;4988   ; *(int*)(free_v9+2) += *(int*)(*(int*)free_v8+2)
	ld hl,(048e5h)		;4989   ; free_v8
	ld a,(hl)			;498c
	inc hl			;498d
	ld h,(hl)			;498e
	ld l,a			;498f
	ld e,(hl)			;4990
	inc hl			;4991
	ld d,(hl)			;4992
	ld hl,(048e7h)		;4993   ; free_v9
	ld (hl),e			;4996
	inc hl			;4997
	ld (hl),d			;4998   ; *(int*)free_v9 = *(int*)*(int*)free_v8
	jp free_49A8		;4999   ; DE = *(int*)*(int*)free_v8; a 0x49A8
free_499C:
	ld hl,(048e5h)		;499c   ; free_v8
	ld e,(hl)			;499f
	inc hl			;49a0
	ld d,(hl)			;49a1
	ld hl,(048e7h)		;49a2   ; free_v9
	ld (hl),e			;49a5
	inc hl			;49a6
	ld (hl),d			;49a7   ; *(int*)free_v9 = *(int*)free_v8; DE = *(int*)free_v8
free_49A8:
	ld hl,(048e5h)		;49a8   ; free_v8
	inc hl			;49ab
	inc hl			;49ac
	ld a,(hl)			;49ad
	inc hl			;49ae
	ld h,(hl)			;49af
	ld l,a			;49b0
	add hl,hl			;49b1
	add hl,hl			;49b2
	ex de,hl			;49b3
	ld hl,(048e5h)		;49b4   ; free_v8
	add hl,de			;49b7
	ex de,hl			;49b8
	ld hl,(048e7h)		;49b9   ; free_v9
	call compara_con_signo		;49bc
	jp nz,free_49E5		;49bf   ; DE = free_v8+*(int*)(free_v8+2)*4; if (free_v9 != DE) a 0x49E5
	ld hl,(048e7h)		;49c2   ; free_v9
	inc hl			;49c5
	inc hl			;49c6
	ld e,(hl)			;49c7
	inc hl			;49c8
	ld d,(hl)			;49c9
	ld hl,(048e5h)		;49ca   ; free_v8
	inc hl			;49cd
	inc hl			;49ce
	ld a,(hl)			;49cf
	add a,e			;49d0
	ld (hl),a			;49d1
	inc hl			;49d2
	ld a,(hl)			;49d3
	adc a,d			;49d4
	ld (hl),a			;49d5   ; *(int*)(free_v8+2) += *(int*)(free_v9+2)
	ld hl,(048e7h)		;49d6   ; free_v9
	ld e,(hl)			;49d9
	inc hl			;49da
	ld d,(hl)			;49db
	ld hl,(048e5h)		;49dc   ; free_v8
	ld (hl),e			;49df
	inc hl			;49e0
	ld (hl),d			;49e1   ; *(int*)free_v8 = *(int*)free_v9
	jp free_49EF		;49e2   ; a 0x49EF
free_49E5:
	ld hl,(048e7h)		;49e5   ; free_v9
	ex de,hl			;49e8
	ld hl,(048e5h)		;49e9   ; free_v8
	ld (hl),e			;49ec
	inc hl			;49ed
	ld (hl),d			;49ee   ; *(int*)free_v8 = free_v9
free_49EF:
	ld hl,(048e5h)		;49ef   ; free_v8
	ld (048edh),hl		;49f2   ; free_v12 = free_v8
	ret			;49f5
alloc:
	inc hl			;49f6
	inc hl			;49f7
	inc hl			;49f8
	ld de,00004h		;49f9
	call divide_sin_signo		;49fc
	inc hl			;49ff
	ld (048e9h),hl		;4a00   ; free_v10 = (HL+3)/4+1
	ld hl,(048edh)		;4a03   ; free_v12
	ld (048ebh),hl		;4a06   ; free_v11 = free_v12
	ld a,l			;4a09
	or h			;4a0a
	jp nz,alloc_4A20		;4a0b   ; if (free_v12 != 0) a 0x4A20
	ld hl,048e1h		;4a0e   ; free_v6
	ld (048ebh),hl		;4a11   ; free_v11 = free_v6
	ld (048edh),hl		;4a14   ; free_v12 = free_v6
	ld (048e1h),hl		;4a17   ; free_v6 = free_v6
	ld hl,00000h		;4a1a
	ld (048e3h),hl		;4a1d   ; free_v7 = 0
alloc_4A20:
	ld hl,(048ebh)		;4a20   ; free_v11
	ld c,(hl)			;4a23
	inc hl			;4a24
	ld b,(hl)			;4a25   ; BC = *(int*)free_v11
alloc_4A26:
	ld l,c			;4a26
	ld h,b			;4a27
	inc hl			;4a28
	inc hl			;4a29
	ld e,(hl)			;4a2a
	inc hl			;4a2b
	ld d,(hl)			;4a2c
	ld hl,(048e9h)		;4a2d   ; free_v10
	ld a,e			;4a30
	sub l			;4a31
	ld a,d			;4a32
	sbc a,h			;4a33
	jp c,alloc_4A89		;4a34   ; DE = *(int*)(BC+2); if (DE < free_v10u) a 0x4A89
	ld l,c			;4a37
	ld h,b			;4a38
	inc hl			;4a39
	inc hl			;4a3a
	ld e,(hl)			;4a3b
	inc hl			;4a3c
	ld d,(hl)			;4a3d
	ld hl,(048e9h)		;4a3e   ; free_v10
	call compara_con_signo		;4a41
	jp nz,alloc_4A55		;4a44   ; DE = *(int*)(BC+2); if (free_v10 != DE) a 0x4A55
	ld l,c			;4a47
	ld h,b			;4a48
	ld e,(hl)			;4a49
	inc hl			;4a4a
	ld d,(hl)			;4a4b
	ld hl,(048ebh)		;4a4c   ; free_v11
	ld (hl),e			;4a4f
	inc hl			;4a50
	ld (hl),d			;4a51   ; *(int*)free_v11 = *(int*)BC
	jp alloc_4A7C		;4a52   ; a 0x4A7C
alloc_4A55:
	ld hl,(048e9h)		;4a55   ; free_v10
	ex de,hl			;4a58
	ld l,c			;4a59
	ld h,b			;4a5a
	inc hl			;4a5b
	inc hl			;4a5c
	ld a,(hl)			;4a5d
	sub e			;4a5e
	ld (hl),a			;4a5f
	inc hl			;4a60
	ld a,(hl)			;4a61
	sbc a,d			;4a62
	ld (hl),a			;4a63   ; *(int*)(BC+2) -= free_v10
	ld l,c			;4a64
	ld h,b			;4a65
	inc hl			;4a66
	inc hl			;4a67
	ld a,(hl)			;4a68
	inc hl			;4a69
	ld h,(hl)			;4a6a
	ld l,a			;4a6b
	add hl,hl			;4a6c
	add hl,hl			;4a6d
	add hl,bc			;4a6e
	ld c,l			;4a6f
	ld b,h			;4a70
	ld hl,(048e9h)		;4a71   ; free_v10
	ex de,hl			;4a74
	ld l,c			;4a75
	ld h,b			;4a76
	inc hl			;4a77
	inc hl			;4a78
	ld (hl),e			;4a79
	inc hl			;4a7a
	ld (hl),d			;4a7b   ; *(int*)(*(int*)(BC+2)*4+BC+2) = free_v10; BC = *(int*)(BC+2)*4+BC
alloc_4A7C:
	ld hl,(048ebh)		;4a7c   ; free_v11
	ld (048edh),hl		;4a7f   ; free_v12 = free_v11
	ld l,c			;4a82
	ld h,b			;4a83
	inc hl			;4a84
	inc hl			;4a85
	inc hl			;4a86
	inc hl			;4a87
	ret			;4a88   ; vuelve con BC+4
alloc_4A89:
	ld hl,(048edh)		;4a89   ; free_v12
	call compara_bc_con_signo		;4a8c
	jp nz,alloc_4ABF		;4a8f   ; if (free_v12 != BC) a 0x4ABF
	ld hl,(048e9h)		;4a92   ; free_v10
	add hl,hl			;4a95
	add hl,hl			;4a96   ; Primer parametro de sbrk: free_v10*4
	call sbrk		;4a97   ; r1 = sbrk(free_v10*4, DE)
	ld c,l			;4a9a
	ld b,h			;4a9b
	ld a,c			;4a9c
	and b			;4a9d
	inc a			;4a9e
	jp nz,alloc_4AA6		;4a9f   ; BC = r1; if (BC != -1) a 0x4AA6
	ld hl,00000h		;4aa2
	ret			;4aa5   ; vuelve con 0
alloc_4AA6:
	ld hl,(048e9h)		;4aa6   ; Segundo parametro: free_v10
	ex de,hl			;4aa9
	ld l,c			;4aaa
	ld h,b			;4aab
	inc hl			;4aac
	inc hl			;4aad
	ld (hl),e			;4aae
	inc hl			;4aaf
	ld (hl),d			;4ab0   ; *(int*)(BC+2) = free_v10
	ld l,c			;4ab1
	ld h,b			;4ab2
	inc hl			;4ab3
	inc hl			;4ab4
	inc hl			;4ab5
	inc hl			;4ab6   ; Que: BC+4
	call free		;4ab7   ; free(BC+4, free_v10)
	ld hl,(048edh)		;4aba   ; free_v12
	ld c,l			;4abd
	ld b,h			;4abe   ; BC = free_v12
alloc_4ABF:
	ld l,c			;4abf
	ld h,b			;4ac0
	ld (048ebh),hl		;4ac1   ; free_v11 = BC
	ld l,c			;4ac4
	ld h,b			;4ac5
	ld c,(hl)			;4ac6
	inc hl			;4ac7
	ld b,(hl)			;4ac8
	jp alloc_4A26		;4ac9   ; BC = *(int*)BC; a 0x4A26

; ----------------------------------------------------------------------
; DATOS sbrk_v1: Variable de sbrk
;   0x4acc..0x4ace  (2 bytes)
DATA_sbrk_v1:
	defb 000h,000h	; 4acc

; ----------------------------------------------------------------------
; DATOS sbrk_v2: Variable de sbrk
;   0x4ace..0x4ad0  (2 bytes)
DATA_sbrk_v2:
	defb 0e8h,003h	; 4ace

; ----------------------------------------------------------------------
; DATOS sbrk_v3: Variable de sbrk
;   0x4ad0..0x4ad2  (2 bytes)
DATA_sbrk_v3:
	defb 00eh,04fh	; 4ad0

; ======================================================================
; CODIGO 0x4ad2..0x4b44  (114 bytes)
; ======================================================================


sbrk:
	ld (04acch),hl		;4ad2   ; sbrk_v1 = HL
	ld hl,(04ad0h)		;4ad5   ; sbrk_v3
	ex de,hl			;4ad8
	ld hl,00000h		;4ad9
	add hl,sp			;4adc
	ld a,l			;4add
	sub e			;4ade
	ld e,a			;4adf
	ld a,h			;4ae0
	sbc a,d			;4ae1
	ld d,a			;4ae2
	ld hl,(04aceh)		;4ae3   ; sbrk_v2
	ld a,e			;4ae6
	sub l			;4ae7
	ld e,a			;4ae8
	ld a,d			;4ae9
	sbc a,h			;4aea
	ld d,a			;4aeb
	ld hl,(04acch)		;4aec   ; sbrk_v1
	ld a,e			;4aef
	sub l			;4af0
	ld a,d			;4af1
	sbc a,h			;4af2
	jp nc,sbrk_4AFA		;4af3   ; DE = (ho(&s0-sbrk_v3-sbrk_v2):((char)&s0-sbrk_v3)-sbrk_v2); if (DE >= sbrk_v1u) a 0x4AFA
	ld hl,0ffffh		;4af6
	ret			;4af9   ; vuelve con -1
sbrk_4AFA:
	ld hl,(04ad0h)		;4afa   ; sbrk_v3
	ld c,l			;4afd
	ld b,h			;4afe
	ld hl,(04acch)		;4aff   ; sbrk_v1
	ex de,hl			;4b02
	ld hl,(04ad0h)		;4b03   ; sbrk_v3
	add hl,de			;4b06
	ld (04ad0h),hl		;4b07   ; sbrk_v3 += sbrk_v1
	ld l,c			;4b0a
	ld h,b			;4b0b
	ret			;4b0c   ; vuelve con sbrk_v3
rsvstk:
	ld (04aceh),hl		;4b0d   ; sbrk_v2 = HL
	ret			;4b10
ejecuta_cargado:		; Se copia aparte: lee el programa nuevo sobre el viejo y salta a 0x0100
	ld hl,00100h		;4b11
	ld a,l			;4b14
	sub 000h		;4b15
	ld a,h			;4b17
	sbc a,000h		;4b18
	jp nc,00000h		;4b1a   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | HL = &arranque; if (&arranque >= 0) -> f0000
	push hl			;4b1d
	ex de,hl			;4b1e
	ld c,01ah		;4b1f
	call 00005h		;4b21   ; f0005()
	ld de,00000h		;4b24
	ld c,014h		;4b27
	call 00005h		;4b29   ; r2 = f0005()
	pop hl			;4b2c
	ld de,00080h		;4b2d
	add hl,de			;4b30
	or a			;4b31
	jp z,00000h		;4b32   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | if (!(char)r2) -> f0000
	ld hl,(00006h)		;4b35
	ld sp,hl			;4b38
	ld hl,00000h		;4b39
	push hl			;4b3c
	jp arranque		;4b3d   ; s0 = 0; vuelve con arranque()
bdos:		; La funcion A de MSX-DOS
	ld c,a			;4b40
	jp 00005h		;4b41   ; -> f0005

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v1: Variable de cambia_trozos
;   0x4b44..0x4b46  (2 bytes)
DATA_cambia_trozos_v1:
	defb 000h,000h	; 4b44

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v2: Variable de cambia_trozos
;   0x4b46..0x4b48  (2 bytes)
DATA_cambia_trozos_v2:
	defb 000h,000h	; 4b46

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v3: Variable de cambia_trozos
;   0x4b48..0x4b4a  (2 bytes)
DATA_cambia_trozos_v3:
	defb 000h,000h	; 4b48

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v4: Variable de cambia_trozos
;   0x4b4a..0x4b4c  (2 bytes)
DATA_cambia_trozos_v4:
	defb 000h,000h	; 4b4a

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v5: Variable de cambia_trozos
;   0x4b4c..0x4b4e  (2 bytes)
DATA_cambia_trozos_v5:
	defb 000h,000h	; 4b4c

; ----------------------------------------------------------------------
; DATOS cambia_trozos_v6: Variable de cambia_trozos
;   0x4b4e..0x4b50  (2 bytes)
DATA_cambia_trozos_v6:
	defb 000h,000h	; 4b4e

; ======================================================================
; CODIGO 0x4b50..0x4f01  (945 bytes)
; ======================================================================


cambia_trozos:
	ld a,l			;4b50
	or h			;4b51
	ret z			;4b52   ; if (HL == 0) vuelve
	push hl			;4b53
	ld a,(de)			;4b54
	ld l,a			;4b55
	ld a,(bc)			;4b56
	ld (de),a			;4b57   ; *DE = *BC
	ld a,l			;4b58
	ld (bc),a			;4b59   ; *BC = *DE
	inc de			;4b5a
	inc bc			;4b5b
	pop hl			;4b5c
	dec hl			;4b5d
	jp cambia_trozos		;4b5e   ; HL = HL-1; DE = DE+1; BC = BC+1; a 0x4B50
qsort:
	ld (04b4eh),hl		;4b61   ; cambia_trozos_v6 = HL
	ex de,hl			;4b64
	ld (04b4ch),hl		;4b65   ; cambia_trozos_v5 = DE
	ld l,c			;4b68
	ld h,b			;4b69
	ld (04b4ah),hl		;4b6a   ; cambia_trozos_v4 = BC
	ld de,00001h		;4b6d   ; DE = 1
qsort_4B70:
	ld hl,(04b4ch)		;4b70   ; cambia_trozos_v5
	ld a,e			;4b73
	sub l			;4b74
	ld a,d			;4b75
	sbc a,h			;4b76
	jp nc,qsort_4B81		;4b77   ; HL = cambia_trozos_v5; if (DE >= HLu) a 0x4B81
	ex de,hl			;4b7a
	add hl,hl			;4b7b
	inc hl			;4b7c
	ex de,hl			;4b7d
	jp qsort_4B70		;4b7e   ; DE = DE*2+1; a 0x4B70
qsort_4B81:
	ex de,hl			;4b81
	dec hl			;4b82
	ld de,00002h		;4b83
	call divide_sin_signo		;4b86
	ex de,hl			;4b89
qsort_4B8A:
	ld a,e			;4b8a
	or d			;4b8b
	ret z			;4b8c   ; if ((DE-1)/2 == 0) vuelve; DE = (DE-1)/2
	push de			;4b8d
	ld hl,(04b4ah)		;4b8e   ; cambia_trozos_v4
	call multiplica		;4b91
	ld (04b48h),hl		;4b94   ; cambia_trozos_v3 = DE*cambia_trozos_v4
	ex de,hl			;4b97
	ld hl,(04b4eh)		;4b98   ; cambia_trozos_v6
	add hl,de			;4b9b
	ld (04b46h),hl		;4b9c   ; cambia_trozos_v2 = cambia_trozos_v6+DE*cambia_trozos_v4
qsort_4B9F:
	ld hl,(04b4ah)		;4b9f   ; cambia_trozos_v4
	ex de,hl			;4ba2
	ld hl,(04b4ch)		;4ba3   ; cambia_trozos_v5
	call multiplica		;4ba6
	ex de,hl			;4ba9
	ld hl,(04b4eh)		;4baa   ; cambia_trozos_v6
	add hl,de			;4bad
	ex de,hl			;4bae
	ld hl,(04b46h)		;4baf   ; cambia_trozos_v2
	ld a,l			;4bb2
	sub e			;4bb3
	ld a,h			;4bb4
	sbc a,d			;4bb5
	jp nc,qsort_cambia_4C2B		;4bb6   ; s0 = DE; DE = cambia_trozos_v6+cambia_trozos_v4*cambia_trozos_v5; if (cambia_trozos_v2 >= DEu) -> f4C2B
	ld hl,(04b48h)		;4bb9   ; cambia_trozos_v3
	ex de,hl			;4bbc
	ld hl,(04b46h)		;4bbd   ; cambia_trozos_v2
	ld a,l			;4bc0
	sub e			;4bc1
	ld l,a			;4bc2
	ld a,h			;4bc3
	sbc a,d			;4bc4
	ld h,a			;4bc5
	ld (04b44h),hl		;4bc6   ; cambia_trozos_v1 = cambia_trozos_v2-cambia_trozos_v3
qsort_4BC9:
	ld hl,(04b4eh)		;4bc9   ; cambia_trozos_v6
	ex de,hl			;4bcc
	ld hl,(04b44h)		;4bcd   ; cambia_trozos_v1
	ld a,l			;4bd0
	sub e			;4bd1
	ld a,h			;4bd2
	sbc a,d			;4bd3
	jp c,qsort_cambia_4C1D		;4bd4   ; if (cambia_trozos_v1 < cambia_trozos_v6u) -> f4C1D
	ld hl,qsort_cambia		;4bd7   ; La rutina qsort_cambia
	push hl			;4bda
	call pila_8		;4bdb
	push hl			;4bde
	ld hl,(04b48h)		;4bdf   ; cambia_trozos_v3
	ex de,hl			;4be2
	ld hl,(04b44h)		;4be3   ; cambia_trozos_v1
	add hl,de			;4be6
	ex de,hl			;4be7
	ld hl,(04b44h)		;4be8   ; cambia_trozos_v1
	ret			;4beb
qsort_cambia:
	ex de,hl			;4bec
	ld hl,00000h		;4bed
	call compara_con_signo		;4bf0
	jp nc,qsort_cambia_4C1D		;4bf3   ; DE = HL; if (0 >= DE) a 0x4C1D
	ld hl,(04b48h)		;4bf6   ; cambia_trozos_v3
	ex de,hl			;4bf9
	ld hl,(04b44h)		;4bfa   ; cambia_trozos_v1
	add hl,de			;4bfd
	ld c,l			;4bfe   ; Tercer parametro de cambia_trozos: cambia_trozos_v1+cambia_trozos_v3
	ld b,h			;4bff
	ld hl,(04b44h)		;4c00   ; Segundo parametro de cambia_trozos: cambia_trozos_v1
	ex de,hl			;4c03
	ld hl,(04b4ah)		;4c04   ; Primer parametro de cambia_trozos: cambia_trozos_v4
	call cambia_trozos		;4c07   ; cambia_trozos(cambia_trozos_v4, cambia_trozos_v1, cambia_trozos_v1+cambia_trozos_v3)
	ld hl,(04b48h)		;4c0a   ; cambia_trozos_v3
	ex de,hl			;4c0d
	ld hl,(04b44h)		;4c0e   ; cambia_trozos_v1
	ld a,l			;4c11
	sub e			;4c12
	ld l,a			;4c13
	ld a,h			;4c14
	sbc a,d			;4c15
	ld h,a			;4c16
	ld (04b44h),hl		;4c17   ; cambia_trozos_v1 -= cambia_trozos_v3
	jp qsort_4BC9		;4c1a   ; -> f4BC9
qsort_cambia_4C1D:
	ld hl,(04b4ah)		;4c1d   ; cambia_trozos_v4
	ex de,hl			;4c20
	ld hl,(04b46h)		;4c21   ; cambia_trozos_v2
	add hl,de			;4c24
	ld (04b46h),hl		;4c25   ; cambia_trozos_v2 += cambia_trozos_v4
	jp qsort_4B9F		;4c28   ; -> f4B9F
qsort_cambia_4C2B:
	pop hl			;4c2b
	dec hl			;4c2c
	ld de,00002h		;4c2d
	call divide_sin_signo		;4c30
	ex de,hl			;4c33
	jp qsort_4B8A		;4c34   ; -> f4B8A
max:
	call compara_con_signo		;4c37
	ret nc			;4c3a   ; if (HL >= DE) vuelve con HL
	ld l,e			;4c3b
	ld h,d			;4c3c
	ret			;4c3d   ; vuelve con DE
min:
	call compara_con_signo		;4c3e
	ret c			;4c41   ; if (HL < DE) vuelve con HL
	ld l,e			;4c42
	ld h,d			;4c43
	ret			;4c44   ; vuelve con DE
tolower:
	cp 041h		;4c45
	ret c			;4c47   ; if (A < 65'A') vuelve con A
	cp 05bh		;4c48
	ret nc			;4c4a   ; if (A >= 91'[') vuelve con A
	add a,020h		;4c4b
	ret			;4c4d   ; vuelve con A+32
toupper:
	cp 061h		;4c4e
	ret c			;4c50   ; if (A < 97'a') vuelve con A
	cp 07bh		;4c51
	ret nc			;4c53   ; if (A >= 123'{') vuelve con A
	add a,0e0h		;4c54
	ret			;4c56   ; vuelve con A-32
strlen:
	ld e,l			;4c57
	ld d,h			;4c58
	jp strlen_4C5D		;4c59   ; DE = HL; a 0x4C5D
strlen_4C5C:
	inc hl			;4c5c   ; HL = HL+1
strlen_4C5D:
	ld a,(hl)			;4c5d
	or a			;4c5e
	jp nz,strlen_4C5C		;4c5f   ; if (*HL) a 0x4C5C
	ld a,l			;4c62
	sub e			;4c63
	ld l,a			;4c64
	ld a,h			;4c65
	sbc a,d			;4c66
	ld h,a			;4c67
	ret			;4c68   ; vuelve con HL-DE
strcpy:
	ld c,l			;4c69
	ld b,h			;4c6a   ; BC = HL
strcpy_4C6B:
	ld a,(de)			;4c6b
	inc de			;4c6c
	ld (hl),a			;4c6d   ; *HL = *DE
	inc hl			;4c6e
	or a			;4c6f
	jp nz,strcpy_4C6B		;4c70   ; HL = HL+1; DE = DE+1; if (*DE) a 0x4C6B
	ld l,c			;4c73
	ld h,b			;4c74
	ret			;4c75   ; vuelve con BC
strcmp:
	jp strcpy_4C7B		;4c76   ; a 0x4C7B
strcpy_4C79:
	inc hl			;4c79
	inc de			;4c7a   ; HL = HL+1; DE = DE+1
strcpy_4C7B:
	ld a,(hl)			;4c7b
	or a			;4c7c
	jp z,strcpy_4C85		;4c7d   ; if (!*HL) a 0x4C85
	ld a,(de)			;4c80
	cp (hl)			;4c81
	jp z,strcpy_4C79		;4c82   ; if (*DE == *HL) a 0x4C79
strcpy_4C85:
	ld a,(hl)			;4c85
	ld l,a			;4c86
	ld h,000h		;4c87
	ld a,(de)			;4c89
	ld e,a			;4c8a
	ld d,000h		;4c8b
	ld a,l			;4c8d
	sub e			;4c8e
	ld l,a			;4c8f
	ld a,h			;4c90
	sbc a,d			;4c91
	ld h,a			;4c92
	ret			;4c93   ; vuelve con *HL-*DE
copia_memoria:		; BC bytes de HL a DE
	push de			;4c94
	jp copia_memoria_4C9D		;4c95   ; s0 = DE; a 0x4C9D
copia_memoria_4C98:
	ld a,(hl)			;4c98
	inc hl			;4c99
	ld (de),a			;4c9a   ; *DE = *HL
	inc de			;4c9b
	dec bc			;4c9c   ; HL = HL+1; DE = DE+1; BC = BC-1
copia_memoria_4C9D:
	ld a,c			;4c9d
	or b			;4c9e
	jp nz,copia_memoria_4C98		;4c9f   ; if (BC != 0) a 0x4C98
	pop hl			;4ca2
	ret			;4ca3   ; vuelve con s0
rellena_memoria:		; DE bytes desde HL con C
	push hl			;4ca4
	jp rellena_memoria_4CAC		;4ca5   ; s0 = HL; C = C; a 0x4CAC
rellena_memoria_4CA8:
	ld a,c			;4ca8
	ld (hl),a			;4ca9   ; *HL = (char)BC
	inc hl			;4caa
	dec de			;4cab   ; HL = HL+1; DE = DE-1
rellena_memoria_4CAC:
	ld a,e			;4cac
	or d			;4cad
	jp nz,rellena_memoria_4CA8		;4cae   ; if (DE != 0) a 0x4CA8
	pop hl			;4cb1
	ret			;4cb2
largo_guarda:
	pop bc			;4cb3
	pop de			;4cb4
	ld (hl),e			;4cb5
	inc hl			;4cb6
	ld (hl),d			;4cb7   ; *(int*)HL = pila
	inc hl			;4cb8
	pop de			;4cb9
	ld (hl),e			;4cba
	inc hl			;4cbb
	ld (hl),d			;4cbc   ; *(int*)(HL+2) = pila
	dec hl			;4cbd
	dec hl			;4cbe
	dec hl			;4cbf
	push bc			;4cc0
	ret			;4cc1
largo_mete:
	pop bc			;4cc2
	inc hl			;4cc3
	inc hl			;4cc4
	inc hl			;4cc5
	ld d,(hl)			;4cc6
	dec hl			;4cc7
	ld e,(hl)			;4cc8
	push de			;4cc9
	dec hl			;4cca
	ld d,(hl)			;4ccb
	dec hl			;4ccc
	ld e,(hl)			;4ccd
	push de			;4cce
	push bc			;4ccf
	ret			;4cd0
largo_resto:
	ld hl,00006h		;4cd1
	add hl,sp			;4cd4
	push hl			;4cd5
	inc hl			;4cd6
	inc hl			;4cd7
	inc hl			;4cd8
	ld a,(hl)			;4cd9
	pop hl			;4cda   ; Primer parametro de largo_cambia_signo: &s6
	or a			;4cdb
	push af			;4cdc
	push hl			;4cdd
	call m,largo_cambia_signo		;4cde   ; if (s9 < 0) largo_cambia_signo(&s6)
	ld hl,00009h		;4ce1
	add hl,sp			;4ce4
	ld a,(hl)			;4ce5
	dec hl			;4ce6
	dec hl			;4ce7
	dec hl			;4ce8   ; Primer parametro de largo_cambia_signo: &s2
	or a			;4ce9
	call m,largo_cambia_signo		;4cea   ; if (s5 < 0) largo_cambia_signo(&s2)
	pop hl			;4ced   ; Primer parametro de largo_division: &s6
	call largo_division		;4cee   ; r3 = largo_division(&s6)
	push hl			;4cf1
	ld (hl),e			;4cf2
	inc hl			;4cf3
	ld (hl),d			;4cf4   ; *(int*)r3 = DE?
	inc hl			;4cf5
	ld (hl),c			;4cf6
	inc hl			;4cf7
	ld (hl),b			;4cf8   ; *(int*)(r3+2) = BC?
	pop hl			;4cf9   ; Primer parametro de largo_cambia_signo: r3
	pop af			;4cfa
	call m,largo_cambia_signo		;4cfb   ; if (s9 < 0) largo_cambia_signo(r3)
	pop bc			;4cfe   ; Fuera de la pila: un parametro
	pop af			;4cff
	pop af			;4d00
	push bc			;4d01
	ret			;4d02
largo_divide:
	ld hl,00006h		;4d03
	add hl,sp			;4d06
	push hl			;4d07
	inc hl			;4d08
	inc hl			;4d09
	inc hl			;4d0a
	ld a,(hl)			;4d0b
	pop hl			;4d0c   ; Primer parametro de largo_cambia_signo: &s6
	or a			;4d0d
	push af			;4d0e
	call m,largo_cambia_signo		;4d0f   ; if (s9 < 0) largo_cambia_signo(&s6)
	pop af			;4d12
	ex de,hl			;4d13
	ld hl,00005h		;4d14
	add hl,sp			;4d17
	xor (hl)			;4d18
	push af			;4d19
	ld a,(hl)			;4d1a
	dec hl			;4d1b
	dec hl			;4d1c
	dec hl			;4d1d   ; Primer parametro de largo_cambia_signo: &s2
	or a			;4d1e
	call m,largo_cambia_signo		;4d1f   ; if (s5 < 0) largo_cambia_signo(&s2)
	ex de,hl			;4d22
	call largo_division		;4d23   ; r3 = largo_division(HL)
	pop af			;4d26
	call m,largo_cambia_signo		;4d27   ; if ((s9^s5) < 0) largo_cambia_signo(r3)
	pop bc			;4d2a   ; Fuera de la pila: un parametro
	pop af			;4d2b
	pop af			;4d2c
	push bc			;4d2d
	ret			;4d2e
largo_division:
	ld bc,00000h		;4d2f
	ld d,b			;4d32
	ld e,b			;4d33
	ld a,020h		;4d34   ; DE = 0; BC = 0
largo_division_4D36:
	push af			;4d36
	push hl			;4d37
	ld a,(hl)			;4d38
	add a,a			;4d39
	ld (hl),a			;4d3a   ; *HL = *HL<<1
	inc hl			;4d3b
	ld a,(hl)			;4d3c
	rla			;4d3d
	ld (hl),a			;4d3e   ; *(HL+1) = rla(*(HL+1))
	inc hl			;4d3f
	ld a,(hl)			;4d40
	rla			;4d41
	ld (hl),a			;4d42   ; *(HL+2) = rla(*(HL+2))
	inc hl			;4d43
	ld a,(hl)			;4d44
	rla			;4d45
	ld (hl),a			;4d46   ; *(HL+3) = rla(*(HL+3))
	ld a,e			;4d47
	rla			;4d48
	ld e,a			;4d49
	ld a,d			;4d4a
	rla			;4d4b
	ld d,a			;4d4c
	ld a,c			;4d4d
	rla			;4d4e
	ld c,a			;4d4f
	ld a,b			;4d50
	rla			;4d51
	ld b,a			;4d52
	push de			;4d53
	push bc			;4d54
	ld hl,0000eh		;4d55
	add hl,sp			;4d58
	ld a,e			;4d59
	sub (hl)			;4d5a
	ld e,a			;4d5b
	inc hl			;4d5c
	ld a,d			;4d5d
	sbc a,(hl)			;4d5e
	ld d,a			;4d5f
	inc hl			;4d60
	ld a,c			;4d61
	sbc a,(hl)			;4d62
	ld c,a			;4d63
	inc hl			;4d64
	ld a,b			;4d65
	sbc a,(hl)			;4d66
	ld b,a			;4d67
	jp nc,largo_division_4D71		;4d68   ; s0 = A; s1 = HL; s2 = (rla(hi(DE)):rla((char)DE)); s3 = (rla(hi(BC)):rla((char)BC)); DE = (rla(hi(DE)):rla((char)DE))-s6; BC = (ho((rla(hi(BC)):rla((char)DE))-(s9:s6)):ho((rla((char)BC):rla((char)DE))-(s8:s6))); if ((rla(hi(BC...
	pop bc			;4d6b
	pop de			;4d6c
	pop hl			;4d6d
	jp largo_division_4D75		;4d6e   ; HL = s1; DE = s2; BC = s3; a 0x4D75
largo_division_4D71:
	pop af			;4d71
	pop af			;4d72
	pop hl			;4d73
	inc (hl)			;4d74   ; *s1 = *s1+1; HL = s1
largo_division_4D75:
	pop af			;4d75
	dec a			;4d76
	jp nz,largo_division_4D36		;4d77   ; if (hi(s0) != 1) a 0x4D36
	ret			;4d7a   ; vuelve con HL
largo_divide_sin_signo:
	ld hl,00006h		;4d7b
	add hl,sp			;4d7e   ; Primer parametro de largo_division: &s6
	push af			;4d7f
	call largo_division		;4d80   ; largo_division(&s6)
	pop af			;4d83
	pop bc			;4d84
	pop af			;4d85
	pop af			;4d86
	push bc			;4d87
	ret			;4d88
largo_multiplica:
	ld hl,00006h		;4d89
	add hl,sp			;4d8c
	ld bc,00000h		;4d8d
	ld d,b			;4d90
	ld e,b			;4d91
	push hl			;4d92
	jp largo_multiplica_4DCA		;4d93   ; s0 = &s6; DE = 0; BC = 0; a 0x4DCA
largo_multiplica_4D96:
	ld a,(hl)			;4d96
	rra			;4d97
	ld (hl),a			;4d98   ; *HL = rra(*HL)
	dec hl			;4d99
	ld a,(hl)			;4d9a
	rra			;4d9b
	ld (hl),a			;4d9c   ; *(HL-1) = rra(*(HL-1))
	dec hl			;4d9d
	ld a,(hl)			;4d9e
	rra			;4d9f
	ld (hl),a			;4da0   ; *(HL-2) = rra(*(HL-2))
	dec hl			;4da1
	ld a,(hl)			;4da2
	rra			;4da3
	ld (hl),a			;4da4   ; *(HL-3) = rra(*(HL-3))
	jp nc,largo_multiplica_4DB9		;4da5   ; if (nc?) a 0x4DB9
	pop hl			;4da8
	push hl			;4da9
	ld a,e			;4daa
	add a,(hl)			;4dab
	ld e,a			;4dac
	inc hl			;4dad
	ld a,d			;4dae
	adc a,(hl)			;4daf
	ld d,a			;4db0
	inc hl			;4db1
	ld a,c			;4db2
	adc a,(hl)			;4db3
	ld c,a			;4db4
	inc hl			;4db5
	ld a,b			;4db6
	adc a,(hl)			;4db7
	ld b,a			;4db8   ; s0 = pila; DE = DE+*(int*)pila; BC = (ho((hi(BC):(char)DE)+(*(pila+3):*pila)):ho(((char)BC:(char)DE)+(*(pila+2):*pila)))
largo_multiplica_4DB9:
	pop hl			;4db9
	push hl			;4dba
	ld a,(hl)			;4dbb
	add a,a			;4dbc
	ld (hl),a			;4dbd   ; *pila = *pila<<1
	inc hl			;4dbe
	ld a,(hl)			;4dbf
	rla			;4dc0
	ld (hl),a			;4dc1   ; *(pila+1) = rla(*(pila+1))
	inc hl			;4dc2
	ld a,(hl)			;4dc3
	rla			;4dc4
	ld (hl),a			;4dc5   ; *(pila+2) = rla(*(pila+2))
	inc hl			;4dc6
	ld a,(hl)			;4dc7
	rla			;4dc8
	ld (hl),a			;4dc9   ; *(pila+3) = rla(*(pila+3)); s0 = pila
largo_multiplica_4DCA:
	ld hl,00004h		;4dca
	add hl,sp			;4dcd
	ld a,(hl)			;4dce
	inc hl			;4dcf
	or (hl)			;4dd0
	inc hl			;4dd1
	or (hl)			;4dd2
	inc hl			;4dd3
	or (hl)			;4dd4
	jp nz,largo_multiplica_4D96		;4dd5   ; HL = &s5; if (((?('or0', ('m1', ('sp', 2)), ('m1', ('sp', 3)))|s4)|*HL)) a 0x4D96
	pop hl			;4dd8
	push hl			;4dd9
	ld (hl),e			;4dda
	inc hl			;4ddb
	ld (hl),d			;4ddc   ; *(int*)s0 = DE
	inc hl			;4ddd
	ld (hl),c			;4dde
	inc hl			;4ddf
	ld (hl),b			;4de0   ; *(int*)(s0+2) = BC
	pop hl			;4de1
	pop bc			;4de2
	pop af			;4de3
	pop af			;4de4
	push bc			;4de5
	ret			;4de6
largo_suma:
	ld hl,00006h		;4de7
	add hl,sp			;4dea   ; sigue en largo_suma_en
largo_suma_en:
	ex de,hl			;4deb
	ld hl,00002h		;4dec
	add hl,sp			;4def
	ld a,(de)			;4df0
	add a,(hl)			;4df1
	ld (de),a			;4df2
	inc de			;4df3
	inc hl			;4df4
	ld a,(de)			;4df5
	adc a,(hl)			;4df6
	ld (de),a			;4df7   ; *(int*)HL += s2
	inc de			;4df8
	inc hl			;4df9
	ld a,(de)			;4dfa
	adc a,(hl)			;4dfb
	ld (de),a			;4dfc   ; *(HL+2) = ho((*(HL+2):*HL)+(s4:s2))
	inc de			;4dfd
	inc hl			;4dfe
	ld a,(de)			;4dff
	adc a,(hl)			;4e00
	ld (de),a			;4e01   ; *(HL+3) = ho((*(HL+3):*HL)+(s5:s2))
	dec de			;4e02
	dec de			;4e03
	dec de			;4e04
	ex de,hl			;4e05
	pop bc			;4e06
	pop af			;4e07
	pop af			;4e08
	push bc			;4e09
	ret			;4e0a
largo_compara:
	ld hl,00009h		;4e0b
	add hl,sp			;4e0e
	ex de,hl			;4e0f
	ld hl,00005h		;4e10
	add hl,sp			;4e13
	ld a,(de)			;4e14
	xor (hl)			;4e15
	jp p,largo_comparado		;4e16   ; HL = &s5; DE = &s9; if ((*DE^*HL) >= 0) -> largo_comparado
	ex de,hl			;4e19
	jp largo_comparado		;4e1a   ; -> largo_comparado
largo_compara_sin_signo:
	ld hl,00009h		;4e1d
	add hl,sp			;4e20   ; Segundo parametro de largo_compara_bytes: &s9
	ex de,hl			;4e21
	ld hl,00005h		;4e22
	add hl,sp			;4e25   ; Primer parametro de largo_compara_bytes: &s5
largo_comparado:
	call largo_compara_bytes		;4e26   ; largo_compara_bytes(&s5, &s9)
	pop de			;4e29
	push af			;4e2a
	ld hl,0000ah		;4e2b
	add hl,sp			;4e2e
	pop af			;4e2f
	ld sp,hl			;4e30
	ex de,hl			;4e31
	jp (hl)			;4e32   ; jp (hl); sigue en largo_compara_bytes
largo_compara_bytes:
	ld a,(de)			;4e33
	cp (hl)			;4e34
	ret nz			;4e35   ; if (*DE != *HL) vuelve
	dec de			;4e36
	dec hl			;4e37
	ld a,(de)			;4e38
	cp (hl)			;4e39
	ret nz			;4e3a   ; if (*(DE-1) != *(HL-1)) vuelve; HL = HL-1; DE = DE-1
	dec de			;4e3b
	dec hl			;4e3c
	ld a,(de)			;4e3d
	cp (hl)			;4e3e
	ret nz			;4e3f   ; if (*(DE-1) != *(HL-1)) vuelve; HL = HL-1; DE = DE-1
	dec de			;4e40
	dec hl			;4e41
	ld a,(de)			;4e42
	cp (hl)			;4e43
	ret			;4e44
largo_cambia_signo_pila:
	ld hl,00002h		;4e45
	add hl,sp			;4e48   ; sigue en largo_cambia_signo
largo_cambia_signo:
	xor a			;4e49
	sub (hl)			;4e4a
	ld (hl),a			;4e4b
	inc hl			;4e4c
	ld a,000h		;4e4d
	sbc a,(hl)			;4e4f
	ld (hl),a			;4e50   ; *(int*)HL = 0-*(int*)HL
	inc hl			;4e51
	ld a,000h		;4e52
	sbc a,(hl)			;4e54
	ld (hl),a			;4e55   ; *(HL+2) = ho(0-(*(HL+2):*HL))
	inc hl			;4e56
	ld a,000h		;4e57
	sbc a,(hl)			;4e59
	ld (hl),a			;4e5a   ; *(HL+3) = ho(0-(*(HL+3):*HL))
	dec hl			;4e5b
	dec hl			;4e5c
	dec hl			;4e5d
	ret			;4e5e   ; vuelve con HL
compara_bc_con_signo:		; HL con BC: acarreo si HL es menor
	ld a,h			;4e5f
	xor b			;4e60
	jp p,compara_bc_con_signo_4E67		;4e61   ; if ((hi(HL)^hi(BC)) >= 0) a 0x4E67
	ld a,b			;4e64
	cp h			;4e65
	ret			;4e66
compara_bc_con_signo_4E67:
	ld a,h			;4e67
	cp b			;4e68
	ret nz			;4e69   ; if (hi(HL) != hi(BC)) vuelve
	ld a,l			;4e6a
	cp c			;4e6b
	ret			;4e6c
compara_con_signo:		; HL con DE: acarreo si HL es menor
	ld a,h			;4e6d
	xor d			;4e6e
	jp p,compara_con_signo_4E75		;4e6f   ; if ((hi(HL)^hi(DE)) >= 0) a 0x4E75
	ld a,d			;4e72
	cp h			;4e73
	ret			;4e74
compara_con_signo_4E75:
	ld a,h			;4e75
	cp d			;4e76
	ret nz			;4e77   ; if (hi(HL) != hi(DE)) vuelve
	ld a,l			;4e78
	cp e			;4e79
	ret			;4e7a
divide:		; HL entre DE, con signo; el resto, en DE
	ld a,h			;4e7b
	or a			;4e7c
	push af			;4e7d
	xor d			;4e7e
	push af			;4e7f
	call valor_absoluto		;4e80   ; valor_absoluto(HL)
	ex de,hl			;4e83
	call valor_absoluto		;4e84   ; r2 = valor_absoluto(DE?)
	ex de,hl			;4e87
	call divide_sin_signo		;4e88
	pop af			;4e8b
	call m,cambia_signo		;4e8c   ; if ((hi(HL)^hi(DE)) < 0) cambia_signo(DE?/r2)
	pop af			;4e8f
	ex de,hl			;4e90
	call m,cambia_signo		;4e91   ; if (HL < 0) cambia_signo(DE?%r2)
	ex de,hl			;4e94
	ret			;4e95   ; vuelve con HL
valor_absoluto:
	ld a,h			;4e96
	or a			;4e97
	ret p			;4e98   ; if (HL >= 0) vuelve con HL
cambia_signo:
	dec hl			;4e99
	ld a,l			;4e9a
	cpl			;4e9b
	ld l,a			;4e9c
	ld a,h			;4e9d
	cpl			;4e9e
	ld h,a			;4e9f
	ret			;4ea0   ; vuelve con HL-1^-1
divide_sin_signo:		; HL entre DE; el resto, en DE
	ld b,d			;4ea1
	ld c,e			;4ea2
	ex de,hl			;4ea3
	ld hl,00000h		;4ea4
	ld a,010h		;4ea7   ; HL = 0; DE = HL; BC = DE
divide_sin_signo_4EA9:
	push af			;4ea9
	add hl,hl			;4eaa
	xor a			;4eab
	ex de,hl			;4eac
	add hl,hl			;4ead
	ex de,hl			;4eae
	adc a,l			;4eaf
	sub c			;4eb0
	ld l,a			;4eb1
	ld a,h			;4eb2
	sbc a,b			;4eb3
	ld h,a			;4eb4
	inc e			;4eb5
	jp nc,divide_sin_signo_4EBB		;4eb6   ; s0 = A; HL = (hi(HL*2):ho(0-((char)(HL*2):*HL)))-BC; DE = (hi(DE*2):(char)(DE*2)+1); if ((char)(DE*2) >= 255) a 0x4EBB
	add hl,bc			;4eb9
	dec e			;4eba   ; HL = HL+BC; DE = (hi(DE):(char)DE-1)
divide_sin_signo_4EBB:
	pop af			;4ebb
	dec a			;4ebc
	jp nz,divide_sin_signo_4EA9		;4ebd   ; if (hi(s0) != 1) a 0x4EA9
	ex de,hl			;4ec0
	ret			;4ec1   ; vuelve con DE
multiplica:		; HL por DE
	ld b,h			;4ec2
	ld c,l			;4ec3
	ld hl,00000h		;4ec4
	ld a,010h		;4ec7   ; HL = 0; BC = HL; A = 16
multiplica_4EC9:
	add hl,hl			;4ec9
	ex de,hl			;4eca
	add hl,hl			;4ecb
	ex de,hl			;4ecc
	jp nc,multiplica_4ED1		;4ecd   ; HL = HL*2; DE = DE*2; if (nc?) a 0x4ED1
	add hl,bc			;4ed0   ; HL = HL+BC
multiplica_4ED1:
	dec a			;4ed1
	jp nz,multiplica_4EC9		;4ed2   ; A = A-1; if (A != 1) a 0x4EC9
	ret			;4ed5   ; vuelve con HL
mete_en_pila_6:
	ld de,00006h		;4ed6
	jp mete_en_pila_4EE8		;4ed9   ; -> f4EE8
mete_en_pila_4:
	ld de,00004h		;4edc
	jp mete_en_pila_4EE8		;4edf   ; -> f4EE8
mete_en_pila:
	ex (sp),hl			;4ee2   ; ex (sp),hl
	ld e,(hl)			;4ee3
	inc hl			;4ee4
	ld d,(hl)			;4ee5
	inc hl			;4ee6
	ex (sp),hl			;4ee7   ; ex (sp),hl
mete_en_pila_4EE8:
	ex de,hl			;4ee8
	add hl,sp			;4ee9
	ld (hl),e			;4eea
	inc hl			;4eeb
	ld (hl),d			;4eec   ; *(int*)SP+*(int*)HL = HL+2
	ex de,hl			;4eed
	ret			;4eee
pila_8:
	ld hl,00008h		;4eef
	jp pila_n		;4ef2   ; vuelve con pila_n(8)
pila_6:
	ld hl,00006h		;4ef5
	jp pila_n		;4ef8   ; vuelve con pila_n(6)
pila_4:
	ld hl,00004h		;4efb
	jp pila_n		;4efe   ; vuelve con pila_n(4)

; ----------------------------------------------------------------------
; DATOS pila_n_v1: Datos de pila_n
;   0x4f01..0x4f08  (7 bytes)
DATA_pila_n_v1:
	defb 0e1h,05eh,023h,056h,023h,0e5h,0ebh	; 4f01

; ======================================================================
; CODIGO 0x4f08..0x4f0e  (6 bytes)
; ======================================================================


pila_n:
	add hl,sp			;4f08
	ld e,(hl)			;4f09
	inc hl			;4f0a
	ld d,(hl)			;4f0b
	ex de,hl			;4f0c
	ret			;4f0d
