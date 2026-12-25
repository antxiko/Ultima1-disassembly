; Ultima I (Pony Canyon) para MSX2: las nueve melodias, los ficheros ULT*.MCP, uno detras de otro. Lo genera tools/musicas.py.
; Cuatro bytes por suceso: nota, duracion en cuadros, sonido (0 es silencio) y volumen (no se usa). El formato entero, en tools/musicas.py.

	org 0

; ===== ULT1.MCP: la melodia 2. Titulo en el fichero: "ULTIMA M1 LORD BRITISH'S THEME" =====
ult1:	; la cabecera, que el juego se salta
	defb 04dh,031h,055h,04ch,054h,049h,04dh,041h,020h,04dh,031h,020h,04ch,04fh,052h,044h
	defb 020h,042h,052h,049h,054h,049h,053h,048h,027h,053h,020h,054h,048h,045h,04dh,045h
	defb 030h,0aeh,004h,004h,009h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,001h,002h,003h,004h,005h,001h,000h,009h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 042h,041h,053h,053h,02fh,043h,048h,04fh,052h,044h,020h,020h,020h,020h,020h,020h
	defb 04dh,045h,04ch,04fh,044h,059h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult1_pista_1:
	defb 0e0h,000h,006h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 0fah,000h,0aeh,000h	; tempo 174: no se usa
	defb 051h,028h,048h,064h	; la5, 40 cuadros
	defb 051h,028h,048h,064h	; la5, 40 cuadros
	defb 0fdh,045h,040h,091h	; fin de compas
	defb 051h,00ah,018h,064h	; la5, 10 cuadros
	defb 053h,00ah,018h,064h	; si5, 10 cuadros
	defb 055h,00ah,018h,064h	; do#6, 10 cuadros
	defb 056h,00ah,018h,064h	; re6, 10 cuadros
	defb 058h,014h,030h,064h	; mi6, 20 cuadros
	defb 051h,014h,030h,064h	; la5, 20 cuadros
	defb 0fdh,0f9h,05ch,047h	; fin de compas
	defb 053h,03ch,060h,064h	; si5, 60 cuadros
	defb 055h,00ah,014h,064h	; do#6, 10 cuadros
	defb 056h,00ah,018h,064h	; re6, 10 cuadros
	defb 0fdh,0f9h,067h,040h	; fin de compas
	defb 055h,050h,078h,064h	; do#6, 80 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 051h,00ah,018h,064h	; la5, 10 cuadros
	defb 053h,00ah,018h,064h	; si5, 10 cuadros
	defb 051h,00ah,018h,064h	; la5, 10 cuadros
	defb 053h,00ah,018h,064h	; si5, 10 cuadros
	defb 055h,00ah,018h,064h	; do#6, 10 cuadros
	defb 056h,00ah,018h,064h	; re6, 10 cuadros
	defb 055h,00ah,018h,064h	; do#6, 10 cuadros
	defb 056h,00ah,018h,064h	; re6, 10 cuadros
	defb 0fdh,045h,05eh,081h	; fin de compas
	defb 058h,014h,030h,064h	; mi6, 20 cuadros
	defb 053h,014h,030h,064h	; si5, 20 cuadros
	defb 055h,014h,030h,064h	; do#6, 20 cuadros
	defb 053h,014h,030h,064h	; si5, 20 cuadros
	defb 0fdh,02eh,091h,05eh	; fin de compas
	defb 051h,01eh,048h,064h	; la5, 30 cuadros
	defb 053h,005h,00ch,064h	; si5, 5 cuadros
	defb 055h,005h,00ch,064h	; do#6, 5 cuadros
	defb 053h,014h,030h,064h	; si5, 20 cuadros
	defb 051h,014h,030h,064h	; la5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 050h,03ch,060h,064h	; sol#5, 60 cuadros
	defb 04ch,014h,030h,064h	; mi5, 20 cuadros
	defb 0fdh,047h,040h,045h	; fin de compas
	defb 050h,014h,030h,064h	; sol#5, 20 cuadros
	defb 04ch,014h,030h,064h	; mi5, 20 cuadros
	defb 053h,014h,030h,064h	; si5, 20 cuadros
	defb 04ch,014h,030h,064h	; mi5, 20 cuadros
	defb 0fdh,091h,040h,001h	; fin de compas
	defb 058h,014h,030h,064h	; mi6, 20 cuadros
	defb 057h,00ah,018h,064h	; re#6, 10 cuadros
	defb 055h,00ah,018h,064h	; do#6, 10 cuadros
	defb 053h,014h,030h,064h	; si5, 20 cuadros
	defb 051h,014h,030h,064h	; la5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 050h,01eh,048h,064h	; sol#5, 30 cuadros
	defb 04eh,002h,006h,064h	; fa#5, 2 cuadros
	defb 050h,003h,006h,064h	; sol#5, 3 cuadros
	defb 04eh,002h,006h,064h	; fa#5, 2 cuadros
	defb 050h,003h,006h,064h	; sol#5, 3 cuadros
	defb 04eh,002h,006h,064h	; fa#5, 2 cuadros
	defb 050h,003h,006h,064h	; sol#5, 3 cuadros
	defb 04eh,019h,03ch,064h	; fa#5, 25 cuadros
	defb 04ch,00ah,016h,064h	; mi5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ch,050h,090h,064h	; mi5, 80 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,028h,048h,064h	; la5, 40 cuadros
	defb 051h,01eh,048h,064h	; la5, 30 cuadros
	defb 04ch,00ah,010h,064h	; mi5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04eh,014h,030h,064h	; fa#5, 20 cuadros
	defb 04ah,028h,018h,064h	; re5, 40 cuadros
	defb 051h,014h,030h,064h	; la5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 056h,014h,030h,064h	; re6, 20 cuadros
	defb 055h,014h,030h,064h	; do#6, 20 cuadros
	defb 053h,014h,030h,064h	; si5, 20 cuadros
	defb 051h,014h,030h,064h	; la5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 050h,050h,090h,064h	; sol#5, 80 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 058h,028h,060h,064h	; mi6, 40 cuadros
	defb 056h,028h,060h,064h	; re6, 40 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 055h,00ah,018h,064h	; do#6, 10 cuadros
	defb 051h,00ah,018h,064h	; la5, 10 cuadros
	defb 056h,00ah,018h,064h	; re6, 10 cuadros
	defb 051h,00ah,018h,064h	; la5, 10 cuadros
	defb 058h,014h,030h,064h	; mi6, 20 cuadros
	defb 056h,014h,030h,064h	; re6, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 055h,028h,060h,064h	; do#6, 40 cuadros
	defb 053h,028h,060h,064h	; si5, 40 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,050h,090h,064h	; la5, 80 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 055h,03ch,060h,064h	; do#6, 60 cuadros
	defb 055h,014h,018h,064h	; do#6, 20 cuadros
	defb 0fdh,0f9h,005h,045h	; fin de compas
	defb 056h,014h,018h,064h	; re6, 20 cuadros
	defb 056h,028h,018h,064h	; re6, 40 cuadros
	defb 055h,014h,030h,064h	; do#6, 20 cuadros
	defb 0fdh,000h,000h,00bh	; fin de compas
	defb 056h,01eh,048h,064h	; re6, 30 cuadros
	defb 055h,00ah,018h,064h	; do#6, 10 cuadros
	defb 053h,01eh,048h,064h	; si5, 30 cuadros
	defb 051h,00ah,018h,064h	; la5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 050h,050h,090h,064h	; sol#5, 80 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 058h,028h,060h,064h	; mi6, 40 cuadros
	defb 056h,028h,060h,064h	; re6, 40 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 055h,00ah,018h,064h	; do#6, 10 cuadros
	defb 051h,00ah,018h,064h	; la5, 10 cuadros
	defb 056h,00ah,018h,064h	; re6, 10 cuadros
	defb 051h,00ah,018h,064h	; la5, 10 cuadros
	defb 058h,014h,030h,064h	; mi6, 20 cuadros
	defb 056h,014h,030h,064h	; re6, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 055h,01eh,048h,064h	; do#6, 30 cuadros
	defb 053h,002h,006h,064h	; si5, 2 cuadros
	defb 055h,003h,006h,064h	; do#6, 3 cuadros
	defb 053h,002h,006h,064h	; si5, 2 cuadros
	defb 055h,003h,006h,064h	; do#6, 3 cuadros
	defb 053h,002h,006h,064h	; si5, 2 cuadros
	defb 055h,003h,006h,064h	; do#6, 3 cuadros
	defb 053h,019h,03ch,064h	; si5, 25 cuadros
	defb 051h,00ah,016h,064h	; la5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,050h,090h,064h	; la5, 80 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult1_pista_2:
	defb 0e0h,000h,00fh,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,04ch	; articulacion 6
	defb 04ch,050h,078h,046h	; mi5, 80 cuadros
	defb 0fdh,002h,091h,073h	; fin de compas
	defb 04ch,050h,078h,046h	; mi5, 80 cuadros
	defb 0fdh,00ch,091h,050h	; fin de compas
	defb 047h,028h,0c0h,046h	; si4, 40 cuadros
	defb 04ch,028h,048h,046h	; mi5, 40 cuadros
	defb 0fdh,046h,0fch,050h	; fin de compas
	defb 04ch,050h,078h,046h	; mi5, 80 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 03ch,03ch,000h,000h	; silencio, 60 cuadros
	defb 04ch,014h,030h,046h	; mi5, 20 cuadros
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 047h,014h,030h,046h	; si4, 20 cuadros
	defb 044h,014h,02ch,046h	; sol#4, 20 cuadros
	defb 045h,014h,02ch,046h	; la4, 20 cuadros
	defb 046h,014h,02ch,046h	; la#4, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 047h,028h,060h,046h	; si4, 40 cuadros
	defb 042h,028h,060h,046h	; fa#4, 40 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 044h,050h,078h,046h	; sol#4, 80 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 044h,014h,030h,046h	; sol#4, 20 cuadros
	defb 040h,014h,030h,046h	; mi4, 20 cuadros
	defb 047h,014h,030h,046h	; si4, 20 cuadros
	defb 040h,014h,030h,046h	; mi4, 20 cuadros
	defb 0fdh,091h,040h,046h	; fin de compas
	defb 04ch,014h,030h,046h	; mi5, 20 cuadros
	defb 04bh,00ah,018h,046h	; re#5, 10 cuadros
	defb 049h,00ah,018h,046h	; do#5, 10 cuadros
	defb 047h,014h,030h,046h	; si4, 20 cuadros
	defb 045h,014h,030h,046h	; la4, 20 cuadros
	defb 0fdh,000h,000h,046h	; fin de compas
	defb 0fah,000h,0a3h,000h	; tempo 163: no se usa
	defb 04ch,028h,05ah,046h	; mi5, 40 cuadros
	defb 0fah,000h,093h,000h	; tempo 147: no se usa
	defb 047h,028h,05ah,046h	; si4, 40 cuadros
	defb 0fdh,000h,000h,046h	; fin de compas
	defb 047h,050h,090h,046h	; si4, 80 cuadros
	defb 0fah,000h,0aeh,000h	; tempo 174: no se usa
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 049h,028h,048h,046h	; do#5, 40 cuadros
	defb 049h,01eh,03ch,046h	; do#5, 30 cuadros
	defb 049h,00ah,00ch,046h	; do#5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03eh,014h,024h,046h	; re4, 20 cuadros
	defb 03eh,03ch,024h,046h	; re4, 60 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04eh,014h,030h,046h	; fa#5, 20 cuadros
	defb 04ch,014h,02ch,046h	; mi5, 20 cuadros
	defb 04ch,014h,030h,046h	; mi5, 20 cuadros
	defb 04ah,014h,030h,046h	; re5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 047h,028h,05ah,046h	; si4, 40 cuadros
	defb 040h,028h,060h,046h	; mi4, 40 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 045h,028h,060h,046h	; la4, 40 cuadros
	defb 042h,028h,060h,046h	; fa#4, 40 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04eh,00ah,016h,046h	; fa#5, 10 cuadros
	defb 049h,00ah,016h,046h	; do#5, 10 cuadros
	defb 04eh,00ah,016h,046h	; fa#5, 10 cuadros
	defb 04ah,00ah,016h,046h	; re5, 10 cuadros
	defb 050h,014h,02ch,046h	; sol#5, 20 cuadros
	defb 04eh,014h,02ch,046h	; fa#5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fah,000h,0a3h,000h	; tempo 163: no se usa
	defb 04ch,028h,05ah,046h	; mi5, 40 cuadros
	defb 0fah,000h,093h,000h	; tempo 147: no se usa
	defb 04ch,028h,05ah,046h	; mi5, 40 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ch,050h,090h,046h	; mi5, 80 cuadros
	defb 0fah,000h,0aeh,000h	; tempo 174: no se usa
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 055h,03ch,078h,046h	; do#6, 60 cuadros
	defb 045h,014h,018h,046h	; la4, 20 cuadros
	defb 0fdh,0f9h,005h,045h	; fin de compas
	defb 056h,014h,018h,046h	; re6, 20 cuadros
	defb 056h,028h,018h,046h	; re6, 40 cuadros
	defb 04eh,014h,018h,046h	; fa#5, 20 cuadros
	defb 0fdh,000h,000h,00bh	; fin de compas
	defb 051h,014h,02ch,046h	; la5, 20 cuadros
	defb 04eh,014h,02ch,046h	; fa#5, 20 cuadros
	defb 050h,014h,02ch,046h	; sol#5, 20 cuadros
	defb 04eh,014h,02ch,046h	; fa#5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 050h,050h,078h,046h	; sol#5, 80 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 045h,028h,060h,046h	; la4, 40 cuadros
	defb 042h,028h,060h,046h	; fa#4, 40 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04eh,00ah,016h,046h	; fa#5, 10 cuadros
	defb 049h,00ah,016h,046h	; do#5, 10 cuadros
	defb 04eh,00ah,016h,046h	; fa#5, 10 cuadros
	defb 04ah,00ah,016h,046h	; re5, 10 cuadros
	defb 050h,014h,02ch,046h	; sol#5, 20 cuadros
	defb 04eh,014h,02ch,046h	; fa#5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fah,000h,0a3h,000h	; tempo 163: no se usa
	defb 04ch,028h,05ah,046h	; mi5, 40 cuadros
	defb 0fah,000h,093h,000h	; tempo 147: no se usa
	defb 04ch,028h,05ah,046h	; mi5, 40 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ch,050h,090h,046h	; mi5, 80 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0fah,000h,0aeh,000h	; tempo 174: no se usa
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult1_pista_3:
	defb 0e0h,000h,00fh,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,04ch	; articulacion 6
	defb 045h,050h,078h,046h	; la4, 80 cuadros
	defb 0fdh,002h,091h,073h	; fin de compas
	defb 045h,050h,078h,046h	; la4, 80 cuadros
	defb 0fdh,00ch,091h,050h	; fin de compas
	defb 04eh,028h,048h,046h	; fa#5, 40 cuadros
	defb 03ch,028h,000h,000h	; silencio, 40 cuadros
	defb 0fdh,046h,0fch,050h	; fin de compas
	defb 045h,050h,078h,046h	; la4, 80 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 03ch,050h,000h,000h	; silencio, 80 cuadros
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 050h,014h,030h,046h	; sol#5, 20 cuadros
	defb 04bh,014h,02ch,046h	; re#5, 20 cuadros
	defb 04ch,014h,02ch,046h	; mi5, 20 cuadros
	defb 04dh,014h,02ch,046h	; fa5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04eh,028h,060h,046h	; fa#5, 40 cuadros
	defb 04bh,028h,060h,046h	; re#5, 40 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ch,050h,078h,046h	; mi5, 80 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03ch,050h,000h,046h	; silencio, 80 cuadros
	defb 0fdh,091h,040h,046h	; fin de compas
	defb 04ch,050h,000h,046h	; silencio, 80 cuadros
	defb 0fdh,000h,000h,046h	; fin de compas
	defb 050h,028h,05ah,046h	; sol#5, 40 cuadros
	defb 04eh,028h,05ah,046h	; fa#5, 40 cuadros
	defb 0fdh,000h,000h,046h	; fin de compas
	defb 04ch,050h,078h,046h	; mi5, 80 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 045h,028h,048h,046h	; la4, 40 cuadros
	defb 045h,01eh,03ch,046h	; la4, 30 cuadros
	defb 045h,00ah,00ch,046h	; la4, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 042h,014h,024h,046h	; fa#4, 20 cuadros
	defb 042h,03ch,024h,046h	; fa#4, 60 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 053h,014h,030h,046h	; si5, 20 cuadros
	defb 051h,014h,030h,046h	; la5, 20 cuadros
	defb 050h,014h,030h,046h	; sol#5, 20 cuadros
	defb 04eh,014h,030h,046h	; fa#5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ch,028h,05ah,046h	; mi5, 40 cuadros
	defb 04ch,028h,060h,046h	; mi5, 40 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 055h,028h,060h,046h	; do#6, 40 cuadros
	defb 053h,028h,060h,046h	; si5, 40 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 051h,00ah,016h,046h	; la5, 10 cuadros
	defb 04ch,00ah,016h,046h	; mi5, 10 cuadros
	defb 051h,00ah,016h,046h	; la5, 10 cuadros
	defb 04eh,00ah,016h,046h	; fa#5, 10 cuadros
	defb 053h,014h,02ch,046h	; si5, 20 cuadros
	defb 051h,014h,02ch,046h	; la5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,028h,05ah,046h	; la5, 40 cuadros
	defb 050h,028h,05ah,046h	; sol#5, 40 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 049h,050h,090h,046h	; do#5, 80 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 045h,03ch,078h,046h	; la4, 60 cuadros
	defb 04fh,014h,018h,046h	; sol5, 20 cuadros
	defb 0fdh,0f9h,005h,045h	; fin de compas
	defb 04eh,014h,018h,046h	; fa#5, 20 cuadros
	defb 04eh,028h,018h,046h	; fa#5, 40 cuadros
	defb 051h,014h,018h,046h	; la5, 20 cuadros
	defb 0fdh,000h,000h,00bh	; fin de compas
	defb 04eh,014h,02ch,046h	; fa#5, 20 cuadros
	defb 04ah,014h,02ch,046h	; re5, 20 cuadros
	defb 04ch,014h,02ch,046h	; mi5, 20 cuadros
	defb 04ah,014h,02ch,046h	; re5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ch,050h,078h,046h	; mi5, 80 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 055h,028h,060h,046h	; do#6, 40 cuadros
	defb 053h,028h,060h,046h	; si5, 40 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 051h,00ah,016h,046h	; la5, 10 cuadros
	defb 04ch,00ah,016h,046h	; mi5, 10 cuadros
	defb 051h,00ah,016h,046h	; la5, 10 cuadros
	defb 04eh,00ah,016h,046h	; fa#5, 10 cuadros
	defb 053h,014h,02ch,046h	; si5, 20 cuadros
	defb 051h,014h,02ch,046h	; la5, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,028h,05ah,046h	; la5, 40 cuadros
	defb 050h,028h,05ah,046h	; sol#5, 40 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 049h,050h,090h,046h	; do#5, 80 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 000h,000h,000h,000h	; detras de la tercera pista: no se toca (silencio, 0 cuadros)
	defb 000h,000h,000h,000h	; detras de la tercera pista: no se toca (silencio, 0 cuadros)

; ===== ULT6.MCP: la melodia 5. Titulo en el fichero: " ULTIMA 6" =====
ult6:	; la cabecera, que el juego se salta
	defb 04dh,031h,020h,055h,04ch,054h,049h,04dh,041h,020h,036h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 030h,073h,002h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,0ffh,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 048h,04fh,052h,04eh,020h,042h,041h,053h,053h,020h,020h,020h,020h,020h,020h,020h
	defb 041h,04ch,054h,04fh,020h,054h,050h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 054h,052h,055h,04dh,050h,045h,054h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult6_pista_1:
	defb 0e0h,000h,003h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,061h	; articulacion 7
	defb 0fah,000h,073h,000h	; tempo 115: no se usa
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 04ch,00ah,010h,078h	; mi5, 10 cuadros
	defb 04ch,005h,010h,078h	; mi5, 5 cuadros
	defb 04ch,005h,010h,078h	; mi5, 5 cuadros
	defb 04ch,00ah,010h,078h	; mi5, 10 cuadros
	defb 04ch,00ah,010h,078h	; mi5, 10 cuadros
	defb 048h,00ah,010h,078h	; do5, 10 cuadros
	defb 043h,00ah,010h,078h	; sol4, 10 cuadros
	defb 048h,00ah,010h,078h	; do5, 10 cuadros
	defb 043h,00ah,010h,078h	; sol4, 10 cuadros
	defb 048h,00ah,010h,078h	; do5, 10 cuadros
	defb 04ch,00ah,010h,078h	; mi5, 10 cuadros
	defb 04ch,00ah,010h,078h	; mi5, 10 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04fh,014h,010h,078h	; sol5, 20 cuadros
	defb 04dh,008h,010h,078h	; fa5, 8 cuadros
	defb 04fh,098h,010h,078h	; sol5, 152 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 000h,020h,000h,000h	; silencio, 32 cuadros
	defb 053h,00ah,010h,078h	; si5, 10 cuadros
	defb 053h,008h,010h,078h	; si5, 8 cuadros
	defb 053h,00ah,010h,078h	; si5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 04fh,014h,010h,078h	; sol5, 20 cuadros
	defb 04dh,007h,010h,078h	; fa5, 7 cuadros
	defb 04fh,041h,010h,078h	; sol5, 65 cuadros
	defb 04ch,00ah,010h,078h	; mi5, 10 cuadros
	defb 04ch,008h,010h,078h	; mi5, 8 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04fh,014h,010h,078h	; sol5, 20 cuadros
	defb 04dh,008h,010h,078h	; fa5, 8 cuadros
	defb 04fh,048h,010h,078h	; sol5, 72 cuadros
	defb 04fh,014h,000h,078h	; silencio, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,014h,010h,078h	; la5, 20 cuadros
	defb 04fh,007h,010h,078h	; sol5, 7 cuadros
	defb 051h,041h,010h,078h	; la5, 65 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 04dh,008h,010h,078h	; fa5, 8 cuadros
	defb 04fh,00ah,010h,078h	; sol5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,064h,010h,078h	; la5, 100 cuadros
	defb 051h,014h,000h,000h	; silencio, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04dh,014h,010h,078h	; fa5, 20 cuadros
	defb 04ch,007h,010h,078h	; mi5, 7 cuadros
	defb 04dh,041h,010h,078h	; fa5, 65 cuadros
	defb 04ah,00ah,010h,078h	; re5, 10 cuadros
	defb 04ah,008h,010h,078h	; re5, 8 cuadros
	defb 04ch,00ah,010h,078h	; mi5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04dh,014h,010h,078h	; fa5, 20 cuadros
	defb 04ch,007h,010h,078h	; mi5, 7 cuadros
	defb 04dh,041h,010h,078h	; fa5, 65 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 04fh,008h,010h,078h	; sol5, 8 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ch,048h,010h,078h	; mi5, 72 cuadros
	defb 04ch,014h,000h,078h	; silencio, 20 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 04fh,008h,010h,078h	; sol5, 8 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ch,064h,010h,078h	; mi5, 100 cuadros
	defb 04ch,014h,000h,000h	; silencio, 20 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04fh,014h,010h,078h	; sol5, 20 cuadros
	defb 04eh,007h,010h,078h	; fa#5, 7 cuadros
	defb 04fh,041h,010h,078h	; sol5, 65 cuadros
	defb 04bh,00ah,010h,078h	; re#5, 10 cuadros
	defb 04bh,008h,010h,078h	; re#5, 8 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04fh,048h,010h,078h	; sol5, 72 cuadros
	defb 04fh,014h,000h,078h	; silencio, 20 cuadros
	defb 04fh,00ah,010h,078h	; sol5, 10 cuadros
	defb 051h,008h,010h,078h	; la5, 8 cuadros
	defb 04fh,00ah,010h,078h	; sol5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ah,078h,010h,078h	; re5, 120 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ah,03ch,000h,078h	; silencio, 60 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ah,03ch,000h,078h	; silencio, 60 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04dh,014h,010h,078h	; fa5, 20 cuadros
	defb 04bh,007h,010h,078h	; re#5, 7 cuadros
	defb 04dh,041h,010h,078h	; fa5, 65 cuadros
	defb 049h,00ah,010h,078h	; do#5, 10 cuadros
	defb 049h,008h,010h,078h	; do#5, 8 cuadros
	defb 04bh,00ah,010h,078h	; re#5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04dh,048h,010h,078h	; fa5, 72 cuadros
	defb 04dh,014h,000h,078h	; silencio, 20 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 04bh,008h,010h,078h	; re#5, 8 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04eh,048h,010h,078h	; fa#5, 72 cuadros
	defb 04eh,014h,000h,078h	; silencio, 20 cuadros
	defb 04eh,00ah,010h,078h	; fa#5, 10 cuadros
	defb 04dh,008h,010h,078h	; fa5, 8 cuadros
	defb 04eh,00ah,010h,078h	; fa#5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04fh,064h,010h,078h	; sol5, 100 cuadros
	defb 04fh,014h,000h,078h	; silencio, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult6_pista_2:
	defb 0e0h,000h,003h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,061h	; articulacion 7
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 054h,00ah,010h,078h	; do6, 10 cuadros
	defb 054h,005h,010h,078h	; do6, 5 cuadros
	defb 054h,005h,010h,078h	; do6, 5 cuadros
	defb 054h,00ah,010h,078h	; do6, 10 cuadros
	defb 054h,00ah,010h,078h	; do6, 10 cuadros
	defb 04fh,00ah,010h,078h	; sol5, 10 cuadros
	defb 04ch,00ah,010h,078h	; mi5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04fh,00ah,010h,078h	; sol5, 10 cuadros
	defb 04ch,00ah,010h,078h	; mi5, 10 cuadros
	defb 04fh,00ah,010h,078h	; sol5, 10 cuadros
	defb 054h,00ah,010h,078h	; do6, 10 cuadros
	defb 054h,00ah,010h,078h	; do6, 10 cuadros
	defb 056h,00ah,010h,078h	; re6, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 058h,014h,010h,078h	; mi6, 20 cuadros
	defb 056h,008h,010h,078h	; re6, 8 cuadros
	defb 058h,098h,010h,078h	; mi6, 152 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 000h,020h,000h,000h	; silencio, 32 cuadros
	defb 05bh,00ah,010h,078h	; sol6, 10 cuadros
	defb 05bh,008h,010h,078h	; sol6, 8 cuadros
	defb 05bh,00ah,010h,078h	; sol6, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 058h,014h,010h,078h	; mi6, 20 cuadros
	defb 056h,007h,010h,078h	; re6, 7 cuadros
	defb 058h,041h,010h,078h	; mi6, 65 cuadros
	defb 054h,00ah,010h,078h	; do6, 10 cuadros
	defb 054h,008h,010h,078h	; do6, 8 cuadros
	defb 056h,00ah,010h,078h	; re6, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 058h,014h,010h,078h	; mi6, 20 cuadros
	defb 056h,008h,010h,078h	; re6, 8 cuadros
	defb 058h,048h,010h,078h	; mi6, 72 cuadros
	defb 058h,014h,000h,078h	; silencio, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 059h,014h,010h,078h	; fa6, 20 cuadros
	defb 058h,007h,010h,078h	; mi6, 7 cuadros
	defb 059h,041h,010h,078h	; fa6, 65 cuadros
	defb 056h,00ah,010h,078h	; re6, 10 cuadros
	defb 056h,008h,010h,078h	; re6, 8 cuadros
	defb 058h,00ah,010h,078h	; mi6, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 059h,064h,010h,078h	; fa6, 100 cuadros
	defb 059h,014h,000h,000h	; silencio, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 056h,014h,010h,078h	; re6, 20 cuadros
	defb 054h,007h,010h,078h	; do6, 7 cuadros
	defb 056h,041h,010h,078h	; re6, 65 cuadros
	defb 053h,00ah,010h,078h	; si5, 10 cuadros
	defb 053h,008h,010h,078h	; si5, 8 cuadros
	defb 054h,00ah,010h,078h	; do6, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 056h,014h,010h,078h	; re6, 20 cuadros
	defb 054h,007h,010h,078h	; do6, 7 cuadros
	defb 056h,041h,010h,078h	; re6, 65 cuadros
	defb 056h,00ah,010h,078h	; re6, 10 cuadros
	defb 058h,008h,010h,078h	; mi6, 8 cuadros
	defb 056h,00ah,010h,078h	; re6, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 054h,048h,010h,078h	; do6, 72 cuadros
	defb 054h,014h,000h,078h	; silencio, 20 cuadros
	defb 056h,00ah,010h,078h	; re6, 10 cuadros
	defb 058h,008h,010h,078h	; mi6, 8 cuadros
	defb 056h,00ah,010h,078h	; re6, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 054h,078h,010h,078h	; do6, 120 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 052h,014h,010h,078h	; la#5, 20 cuadros
	defb 051h,007h,010h,078h	; la5, 7 cuadros
	defb 052h,041h,010h,078h	; la#5, 65 cuadros
	defb 04fh,00ah,010h,078h	; sol5, 10 cuadros
	defb 04fh,008h,010h,078h	; sol5, 8 cuadros
	defb 051h,00ah,010h,078h	; la5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 052h,048h,010h,078h	; la#5, 72 cuadros
	defb 052h,014h,000h,078h	; silencio, 20 cuadros
	defb 052h,00ah,010h,078h	; la#5, 10 cuadros
	defb 054h,008h,010h,078h	; do6, 8 cuadros
	defb 052h,00ah,010h,078h	; la#5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04dh,078h,010h,078h	; fa5, 120 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04dh,03ch,000h,078h	; silencio, 60 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04dh,03ch,000h,078h	; silencio, 60 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 050h,014h,010h,078h	; sol#5, 20 cuadros
	defb 04fh,007h,010h,078h	; sol5, 7 cuadros
	defb 050h,041h,010h,078h	; sol#5, 65 cuadros
	defb 04dh,00ah,010h,078h	; fa5, 10 cuadros
	defb 04dh,008h,010h,078h	; fa5, 8 cuadros
	defb 04fh,00ah,010h,078h	; sol5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 050h,048h,010h,078h	; sol#5, 72 cuadros
	defb 050h,014h,000h,078h	; silencio, 20 cuadros
	defb 050h,00ah,010h,078h	; sol#5, 10 cuadros
	defb 04fh,008h,010h,078h	; sol5, 8 cuadros
	defb 050h,00ah,010h,078h	; sol#5, 10 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,048h,010h,078h	; la5, 72 cuadros
	defb 051h,014h,000h,078h	; silencio, 20 cuadros
	defb 051h,00ah,010h,078h	; la5, 10 cuadros
	defb 050h,008h,010h,078h	; sol#5, 8 cuadros
	defb 051h,00ah,010h,078h	; la5, 10 cuadros
	defb 0fdh,000h,001h,000h	; fin de compas
	defb 053h,064h,010h,078h	; si5, 100 cuadros
	defb 053h,014h,000h,078h	; silencio, 20 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult6_pista_3:
	defb 0e0h,000h,008h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 030h,078h,056h,064h	; do3, 120 cuadros
	defb 0fdh,037h,040h,091h	; fin de compas
	defb 030h,078h,056h,064h	; do3, 120 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 030h,03ch,000h,000h	; silencio, 60 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03ch,020h,000h,000h	; silencio, 32 cuadros
	defb 037h,00ah,008h,078h	; sol3, 10 cuadros
	defb 043h,008h,008h,078h	; sol4, 8 cuadros
	defb 03eh,00ah,008h,078h	; re4, 10 cuadros
	defb 0fdh,040h,000h,040h	; fin de compas
	defb 0fch,001h,006h,000h	; principio de repeticion
	defb 03ch,020h,030h,064h	; do4, 32 cuadros
	defb 043h,00ah,00ch,064h	; sol4, 10 cuadros
	defb 040h,008h,00ch,064h	; mi4, 8 cuadros
	defb 043h,00ah,00ch,064h	; sol4, 10 cuadros
	defb 0fdh,03ch,040h,091h	; fin de compas
	defb 04ch,032h,050h,064h	; mi5, 50 cuadros
	defb 037h,00ah,00ch,064h	; sol3, 10 cuadros
	defb 0fdh,081h,040h,003h	; fin de compas
	defb 03ch,020h,030h,064h	; do4, 32 cuadros
	defb 043h,00ah,00ch,064h	; sol4, 10 cuadros
	defb 040h,008h,00ch,064h	; mi4, 8 cuadros
	defb 043h,00ah,00ch,064h	; sol4, 10 cuadros
	defb 0fdh,03eh,040h,091h	; fin de compas
	defb 04ch,032h,050h,078h	; mi5, 50 cuadros
	defb 039h,00ah,010h,078h	; la3, 10 cuadros
	defb 0fdh,081h,041h,002h	; fin de compas
	defb 03eh,020h,030h,064h	; re4, 32 cuadros
	defb 045h,00ah,00ch,064h	; la4, 10 cuadros
	defb 041h,008h,00ch,064h	; fa4, 8 cuadros
	defb 045h,00ah,00ch,064h	; la4, 10 cuadros
	defb 0fdh,073h,00ah,03eh	; fin de compas
	defb 04ah,032h,050h,078h	; re5, 50 cuadros
	defb 039h,00ah,010h,078h	; la3, 10 cuadros
	defb 0fdh,041h,073h,081h	; fin de compas
	defb 03eh,020h,030h,064h	; re4, 32 cuadros
	defb 045h,008h,00ch,064h	; la4, 8 cuadros
	defb 041h,00ah,00ch,064h	; fa4, 10 cuadros
	defb 045h,00ah,00ch,064h	; la4, 10 cuadros
	defb 0fdh,091h,037h,00ch	; fin de compas
	defb 04ah,032h,050h,078h	; re5, 50 cuadros
	defb 03eh,00ah,010h,078h	; re4, 10 cuadros
	defb 0fdh,002h,091h,068h	; fin de compas
	defb 037h,020h,030h,064h	; sol3, 32 cuadros
	defb 03eh,00ah,00ch,064h	; re4, 10 cuadros
	defb 03bh,008h,00ch,064h	; si3, 8 cuadros
	defb 03eh,00ah,00ch,064h	; re4, 10 cuadros
	defb 0fdh,091h,037h,009h	; fin de compas
	defb 043h,032h,050h,078h	; sol4, 50 cuadros
	defb 03eh,00ah,010h,078h	; re4, 10 cuadros
	defb 0fdh,001h,091h,05eh	; fin de compas
	defb 037h,020h,030h,064h	; sol3, 32 cuadros
	defb 03eh,00ah,00ch,064h	; re4, 10 cuadros
	defb 03bh,008h,00ch,064h	; si3, 8 cuadros
	defb 03eh,00ah,00ch,064h	; re4, 10 cuadros
	defb 0fdh,040h,017h,03ch	; fin de compas
	defb 043h,03ch,060h,078h	; sol4, 60 cuadros
	defb 0fdh,043h,040h,091h	; fin de compas
	defb 03ch,020h,030h,064h	; do4, 32 cuadros
	defb 043h,00ah,00ch,064h	; sol4, 10 cuadros
	defb 040h,008h,00ch,064h	; mi4, 8 cuadros
	defb 043h,00ah,00ch,064h	; sol4, 10 cuadros
	defb 0fdh,081h,048h,003h	; fin de compas
	defb 048h,03ch,048h,078h	; do5, 60 cuadros
	defb 0fdh,00ah,081h,040h	; fin de compas
	defb 03ch,020h,00ch,064h	; do4, 32 cuadros
	defb 043h,00ah,00ch,064h	; sol4, 10 cuadros
	defb 040h,008h,00ch,064h	; mi4, 8 cuadros
	defb 043h,00ah,00ch,064h	; sol4, 10 cuadros
	defb 0fdh,081h,048h,003h	; fin de compas
	defb 048h,03ch,048h,078h	; do5, 60 cuadros
	defb 0fdh,00ah,081h,040h	; fin de compas
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 033h,014h,00ch,064h	; re#3, 20 cuadros
	defb 033h,00ah,00ch,064h	; re#3, 10 cuadros
	defb 033h,014h,00ch,064h	; re#3, 20 cuadros
	defb 033h,00ah,00ch,064h	; re#3, 10 cuadros
	defb 0fbh,004h,000h,000h	; repite: 4 veces en total
	defb 0fdh,001h,0f9h,081h	; fin de compas
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 03ah,014h,00ch,064h	; la#3, 20 cuadros
	defb 03ah,00ah,00ch,064h	; la#3, 10 cuadros
	defb 03ah,014h,00ch,064h	; la#3, 20 cuadros
	defb 03ah,00ah,00ch,064h	; la#3, 10 cuadros
	defb 0fbh,004h,000h,000h	; repite: 4 veces en total
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 031h,014h,00ch,064h	; do#3, 20 cuadros
	defb 031h,00ah,004h,064h	; do#3, 10 cuadros
	defb 031h,014h,060h,078h	; do#3, 20 cuadros
	defb 031h,00ah,00ch,064h	; do#3, 10 cuadros
	defb 0fbh,004h,000h,000h	; repite: 4 veces en total
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 032h,01eh,00ch,064h	; re3, 30 cuadros
	defb 03eh,00ah,00ch,064h	; re4, 10 cuadros
	defb 039h,00ah,00ch,064h	; la3, 10 cuadros
	defb 036h,00ah,00ch,064h	; fa#3, 10 cuadros
	defb 032h,03ch,004h,064h	; re3, 60 cuadros
	defb 0fdh,05eh,001h,043h	; fin de compas
	defb 037h,01eh,060h,078h	; sol3, 30 cuadros
	defb 043h,00ah,00ch,064h	; sol4, 10 cuadros
	defb 03eh,00ah,00ch,064h	; re4, 10 cuadros
	defb 03bh,00ah,00ch,064h	; si3, 10 cuadros
	defb 042h,003h,00ch,064h	; fa#4, 3 cuadros
	defb 043h,01bh,00ch,064h	; sol4, 27 cuadros
	defb 042h,003h,004h,064h	; fa#4, 3 cuadros
	defb 043h,01bh,048h,078h	; sol4, 27 cuadros
	defb 0fdh,091h,03ah,00bh	; fin de compas
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,064h	; fin de pista
	defb 045h,00ch,00ch,064h	; detras de la tercera pista: no se toca (la4, 12 cuadros)

; ===== ULT7.MCP: la melodia 4. Titulo en el fichero: "ULT7" =====
ult7:	; la cabecera, que el juego se salta
	defb 04dh,031h,055h,04ch,054h,037h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 030h,0a0h,004h,004h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 001h,001h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 04dh,049h,044h,020h,050h,041h,052h,054h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 048h,049h,047h,048h,020h,050h,041h,052h,054h,020h,020h,020h,020h,020h,020h,020h
	defb 04ch,04fh,057h,020h,050h,041h,052h,054h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult7_pista_1:
	defb 0e0h,000h,004h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 0fah,000h,0a0h,000h	; tempo 160: no se usa
	defb 04eh,016h,030h,078h	; fa#5, 22 cuadros
	defb 051h,00bh,014h,078h	; la5, 11 cuadros
	defb 050h,00bh,014h,078h	; sol#5, 11 cuadros
	defb 04eh,016h,02ch,078h	; fa#5, 22 cuadros
	defb 04eh,00bh,014h,078h	; fa#5, 11 cuadros
	defb 04ch,00bh,014h,078h	; mi5, 11 cuadros
	defb 0fdh,000h,0f9h,049h	; fin de compas
	defb 04bh,016h,02ch,078h	; re#5, 22 cuadros
	defb 04bh,00bh,014h,078h	; re#5, 11 cuadros
	defb 049h,00bh,014h,078h	; do#5, 11 cuadros
	defb 047h,00bh,014h,078h	; si4, 11 cuadros
	defb 049h,00bh,014h,078h	; do#5, 11 cuadros
	defb 04bh,00bh,014h,078h	; re#5, 11 cuadros
	defb 04ch,00bh,014h,078h	; mi5, 11 cuadros
	defb 0fdh,04ah,04fh,081h	; fin de compas
	defb 04eh,058h,0c0h,078h	; fa#5, 88 cuadros
	defb 0fdh,040h,05eh,081h	; fin de compas
	defb 04bh,058h,090h,064h	; re#5, 88 cuadros
	defb 0fdh,091h,045h,032h	; fin de compas
	defb 0fch,001h,005h,000h	; principio de repeticion
	defb 0fch,001h,005h,000h	; principio de repeticion
	defb 050h,016h,00ch,064h	; sol#5, 22 cuadros
	defb 050h,00bh,018h,064h	; sol#5, 11 cuadros
	defb 051h,00bh,018h,064h	; la5, 11 cuadros
	defb 053h,016h,00ch,064h	; si5, 22 cuadros
	defb 050h,016h,00ch,064h	; sol#5, 22 cuadros
	defb 0fdh,051h,040h,091h	; fin de compas
	defb 04eh,016h,030h,064h	; fa#5, 22 cuadros
	defb 051h,00bh,018h,064h	; la5, 11 cuadros
	defb 050h,00bh,018h,064h	; sol#5, 11 cuadros
	defb 04eh,02ch,048h,064h	; fa#5, 44 cuadros
	defb 0fdh,040h,015h,04ch	; fin de compas
	defb 04ch,016h,00ch,064h	; mi5, 22 cuadros
	defb 04ch,00bh,018h,064h	; mi5, 11 cuadros
	defb 04eh,00bh,018h,064h	; fa#5, 11 cuadros
	defb 050h,016h,00ch,064h	; sol#5, 22 cuadros
	defb 04ch,016h,00ch,064h	; mi5, 22 cuadros
	defb 0fdh,04eh,056h,081h	; fin de compas
	defb 04bh,016h,030h,064h	; re#5, 22 cuadros
	defb 04eh,00bh,018h,064h	; fa#5, 11 cuadros
	defb 04ch,00bh,018h,064h	; mi5, 11 cuadros
	defb 04bh,02ch,048h,064h	; re#5, 44 cuadros
	defb 0fdh,04fh,003h,049h	; fin de compas
	defb 049h,016h,00ch,064h	; do#5, 22 cuadros
	defb 049h,00bh,018h,064h	; do#5, 11 cuadros
	defb 04bh,00bh,018h,064h	; re#5, 11 cuadros
	defb 04ch,016h,00ch,064h	; mi5, 22 cuadros
	defb 049h,016h,00ch,064h	; do#5, 22 cuadros
	defb 0fdh,081h,047h,014h	; fin de compas
	defb 047h,016h,00ch,064h	; si4, 22 cuadros
	defb 047h,00bh,018h,064h	; si4, 11 cuadros
	defb 049h,00bh,018h,064h	; do#5, 11 cuadros
	defb 04bh,016h,00ch,064h	; re#5, 22 cuadros
	defb 047h,016h,00ch,064h	; si4, 22 cuadros
	defb 0fdh,068h,017h,049h	; fin de compas
	defb 045h,016h,00ch,064h	; la4, 22 cuadros
	defb 045h,00bh,018h,064h	; la4, 11 cuadros
	defb 047h,00bh,018h,064h	; si4, 11 cuadros
	defb 049h,016h,00ch,064h	; do#5, 22 cuadros
	defb 04ch,016h,00ch,064h	; mi5, 22 cuadros
	defb 0fdh,043h,040h,091h	; fin de compas
	defb 04eh,00bh,018h,064h	; fa#5, 11 cuadros
	defb 04ch,00bh,018h,064h	; mi5, 11 cuadros
	defb 04bh,00bh,018h,064h	; re#5, 11 cuadros
	defb 04ch,00bh,018h,064h	; mi5, 11 cuadros
	defb 04eh,016h,030h,064h	; fa#5, 22 cuadros
	defb 04bh,016h,030h,064h	; re#5, 22 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,056h,003h,04ch	; fin de compas
	defb 0fch,001h,00dh,000h	; principio de repeticion
	defb 050h,00bh,018h,050h	; sol#5, 11 cuadros
	defb 04ch,00bh,018h,050h	; mi5, 11 cuadros
	defb 047h,00bh,018h,050h	; si4, 11 cuadros
	defb 04ch,00bh,018h,050h	; mi5, 11 cuadros
	defb 050h,00bh,018h,050h	; sol#5, 11 cuadros
	defb 053h,00bh,018h,050h	; si5, 11 cuadros
	defb 050h,00bh,018h,050h	; sol#5, 11 cuadros
	defb 04ch,00bh,018h,050h	; mi5, 11 cuadros
	defb 0fdh,000h,081h,040h	; fin de compas
	defb 04eh,016h,024h,046h	; fa#5, 22 cuadros
	defb 04eh,016h,024h,046h	; fa#5, 22 cuadros
	defb 04eh,016h,024h,046h	; fa#5, 22 cuadros
	defb 04eh,016h,024h,046h	; fa#5, 22 cuadros
	defb 0fdh,05eh,016h,007h	; fin de compas
	defb 04ch,016h,024h,046h	; mi5, 22 cuadros
	defb 04ch,016h,024h,046h	; mi5, 22 cuadros
	defb 04ch,016h,024h,046h	; mi5, 22 cuadros
	defb 04ch,016h,024h,046h	; mi5, 22 cuadros
	defb 0fdh,040h,015h,050h	; fin de compas
	defb 04bh,016h,024h,046h	; re#5, 22 cuadros
	defb 04bh,016h,024h,046h	; re#5, 22 cuadros
	defb 04bh,016h,024h,046h	; re#5, 22 cuadros
	defb 04bh,016h,024h,046h	; re#5, 22 cuadros
	defb 0fdh,04ah,040h,046h	; fin de compas
	defb 049h,016h,024h,046h	; do#5, 22 cuadros
	defb 049h,016h,024h,046h	; do#5, 22 cuadros
	defb 049h,016h,024h,046h	; do#5, 22 cuadros
	defb 049h,016h,024h,046h	; do#5, 22 cuadros
	defb 0fdh,03eh,040h,091h	; fin de compas
	defb 047h,016h,024h,046h	; si4, 22 cuadros
	defb 047h,016h,024h,046h	; si4, 22 cuadros
	defb 047h,016h,024h,046h	; si4, 22 cuadros
	defb 047h,016h,024h,046h	; si4, 22 cuadros
	defb 0fdh,040h,094h,046h	; fin de compas
	defb 045h,016h,024h,046h	; la4, 22 cuadros
	defb 045h,016h,024h,046h	; la4, 22 cuadros
	defb 045h,016h,024h,046h	; la4, 22 cuadros
	defb 045h,016h,024h,046h	; la4, 22 cuadros
	defb 0fdh,006h,091h,050h	; fin de compas
	defb 053h,00bh,018h,050h	; si5, 11 cuadros
	defb 047h,00bh,018h,078h	; si4, 11 cuadros
	defb 04eh,00bh,018h,078h	; fa#5, 11 cuadros
	defb 050h,00bh,018h,078h	; sol#5, 11 cuadros
	defb 051h,00bh,018h,078h	; la5, 11 cuadros
	defb 050h,00bh,018h,078h	; sol#5, 11 cuadros
	defb 04eh,00bh,018h,078h	; fa#5, 11 cuadros
	defb 04bh,00bh,018h,078h	; re#5, 11 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult7_pista_2:
	defb 0e0h,000h,004h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 04bh,016h,030h,078h	; re#5, 22 cuadros
	defb 04eh,00bh,014h,078h	; fa#5, 11 cuadros
	defb 04ch,00bh,014h,078h	; mi5, 11 cuadros
	defb 04bh,016h,02ch,078h	; re#5, 22 cuadros
	defb 04bh,00bh,014h,078h	; re#5, 11 cuadros
	defb 049h,00bh,014h,078h	; do#5, 11 cuadros
	defb 0fdh,000h,0f9h,049h	; fin de compas
	defb 047h,016h,02ch,078h	; si4, 22 cuadros
	defb 047h,00bh,014h,078h	; si4, 11 cuadros
	defb 045h,00bh,014h,078h	; la4, 11 cuadros
	defb 044h,00bh,014h,078h	; sol#4, 11 cuadros
	defb 045h,00bh,014h,078h	; la4, 11 cuadros
	defb 047h,00bh,014h,078h	; si4, 11 cuadros
	defb 049h,00bh,014h,078h	; do#5, 11 cuadros
	defb 0fdh,04ah,04fh,081h	; fin de compas
	defb 04bh,058h,0c0h,078h	; re#5, 88 cuadros
	defb 0fdh,091h,045h,032h	; fin de compas
	defb 047h,058h,090h,064h	; si4, 88 cuadros
	defb 0fdh,091h,045h,032h	; fin de compas
	defb 0fch,001h,005h,000h	; principio de repeticion
	defb 0fch,001h,005h,000h	; principio de repeticion
	defb 04ch,016h,00ch,064h	; mi5, 22 cuadros
	defb 04ch,00bh,018h,064h	; mi5, 11 cuadros
	defb 04eh,00bh,018h,064h	; fa#5, 11 cuadros
	defb 050h,016h,00ch,064h	; sol#5, 22 cuadros
	defb 04ch,016h,00ch,064h	; mi5, 22 cuadros
	defb 0fdh,051h,040h,091h	; fin de compas
	defb 04bh,016h,030h,064h	; re#5, 22 cuadros
	defb 04eh,00bh,018h,064h	; fa#5, 11 cuadros
	defb 04ch,00bh,018h,064h	; mi5, 11 cuadros
	defb 04bh,02ch,048h,064h	; re#5, 44 cuadros
	defb 0fdh,040h,015h,04ch	; fin de compas
	defb 049h,016h,00ch,064h	; do#5, 22 cuadros
	defb 049h,00bh,018h,064h	; do#5, 11 cuadros
	defb 04bh,00bh,018h,064h	; re#5, 11 cuadros
	defb 04ch,016h,00ch,064h	; mi5, 22 cuadros
	defb 049h,016h,00ch,064h	; do#5, 22 cuadros
	defb 0fdh,04eh,056h,081h	; fin de compas
	defb 047h,016h,030h,064h	; si4, 22 cuadros
	defb 04bh,00bh,018h,064h	; re#5, 11 cuadros
	defb 049h,00bh,018h,064h	; do#5, 11 cuadros
	defb 047h,02ch,048h,064h	; si4, 44 cuadros
	defb 0fdh,04fh,003h,049h	; fin de compas
	defb 045h,016h,00ch,064h	; la4, 22 cuadros
	defb 045h,00bh,018h,064h	; la4, 11 cuadros
	defb 047h,00bh,018h,064h	; si4, 11 cuadros
	defb 049h,016h,00ch,064h	; do#5, 22 cuadros
	defb 045h,016h,00ch,064h	; la4, 22 cuadros
	defb 0fdh,081h,047h,014h	; fin de compas
	defb 044h,016h,00ch,064h	; sol#4, 22 cuadros
	defb 044h,00bh,018h,064h	; sol#4, 11 cuadros
	defb 045h,00bh,018h,064h	; la4, 11 cuadros
	defb 047h,016h,00ch,064h	; si4, 22 cuadros
	defb 044h,016h,00ch,064h	; sol#4, 22 cuadros
	defb 0fdh,068h,017h,049h	; fin de compas
	defb 042h,016h,00ch,064h	; fa#4, 22 cuadros
	defb 042h,00bh,018h,064h	; fa#4, 11 cuadros
	defb 044h,00bh,018h,064h	; sol#4, 11 cuadros
	defb 045h,016h,00ch,064h	; la4, 22 cuadros
	defb 049h,016h,00ch,064h	; do#5, 22 cuadros
	defb 0fdh,043h,040h,091h	; fin de compas
	defb 04bh,00bh,018h,064h	; re#5, 11 cuadros
	defb 049h,00bh,018h,064h	; do#5, 11 cuadros
	defb 047h,00bh,018h,064h	; si4, 11 cuadros
	defb 049h,00bh,018h,064h	; do#5, 11 cuadros
	defb 04bh,016h,030h,064h	; re#5, 22 cuadros
	defb 047h,016h,030h,064h	; si4, 22 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,056h,003h,04ch	; fin de compas
	defb 0fch,001h,00dh,000h	; principio de repeticion
	defb 058h,00bh,018h,064h	; mi6, 11 cuadros
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 050h,00bh,018h,064h	; sol#5, 11 cuadros
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 058h,00bh,018h,064h	; mi6, 11 cuadros
	defb 05ch,00bh,018h,064h	; sol#6, 11 cuadros
	defb 058h,00bh,018h,064h	; mi6, 11 cuadros
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 0fdh,000h,081h,040h	; fin de compas
	defb 05ah,00bh,018h,064h	; fa#6, 11 cuadros
	defb 057h,00bh,018h,064h	; re#6, 11 cuadros
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 057h,00bh,018h,064h	; re#6, 11 cuadros
	defb 05ah,00bh,018h,064h	; fa#6, 11 cuadros
	defb 05fh,00bh,018h,064h	; si6, 11 cuadros
	defb 05ah,00bh,018h,064h	; fa#6, 11 cuadros
	defb 057h,00bh,018h,064h	; re#6, 11 cuadros
	defb 0fdh,07fh,001h,039h	; fin de compas
	defb 055h,00bh,018h,064h	; do#6, 11 cuadros
	defb 050h,00bh,018h,064h	; sol#5, 11 cuadros
	defb 04ch,00bh,018h,064h	; mi5, 11 cuadros
	defb 050h,00bh,018h,064h	; sol#5, 11 cuadros
	defb 055h,00bh,018h,064h	; do#6, 11 cuadros
	defb 058h,00bh,018h,064h	; mi6, 11 cuadros
	defb 055h,00bh,018h,064h	; do#6, 11 cuadros
	defb 050h,00bh,018h,064h	; sol#5, 11 cuadros
	defb 0fdh,015h,039h,000h	; fin de compas
	defb 057h,00bh,018h,064h	; re#6, 11 cuadros
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 050h,00bh,018h,064h	; sol#5, 11 cuadros
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 057h,00bh,018h,064h	; re#6, 11 cuadros
	defb 05ch,00bh,018h,064h	; sol#6, 11 cuadros
	defb 057h,00bh,018h,064h	; re#6, 11 cuadros
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 0fdh,001h,081h,040h	; fin de compas
	defb 055h,00bh,018h,064h	; do#6, 11 cuadros
	defb 051h,00bh,018h,064h	; la5, 11 cuadros
	defb 055h,00bh,018h,064h	; do#6, 11 cuadros
	defb 058h,00bh,018h,064h	; mi6, 11 cuadros
	defb 05dh,00bh,018h,064h	; la6, 11 cuadros
	defb 058h,00bh,018h,064h	; mi6, 11 cuadros
	defb 055h,00bh,018h,064h	; do#6, 11 cuadros
	defb 051h,00bh,018h,064h	; la5, 11 cuadros
	defb 0fdh,03eh,040h,091h	; fin de compas
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 050h,00bh,018h,064h	; sol#5, 11 cuadros
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 057h,00bh,018h,064h	; re#6, 11 cuadros
	defb 05ch,00bh,018h,064h	; sol#6, 11 cuadros
	defb 057h,00bh,018h,064h	; re#6, 11 cuadros
	defb 053h,00bh,018h,064h	; si5, 11 cuadros
	defb 050h,00bh,018h,064h	; sol#5, 11 cuadros
	defb 0fdh,091h,045h,005h	; fin de compas
	defb 051h,00bh,018h,064h	; la5, 11 cuadros
	defb 04eh,00bh,018h,064h	; fa#5, 11 cuadros
	defb 051h,00bh,018h,064h	; la5, 11 cuadros
	defb 055h,00bh,018h,064h	; do#6, 11 cuadros
	defb 05ah,00bh,018h,064h	; fa#6, 11 cuadros
	defb 055h,00bh,018h,064h	; do#6, 11 cuadros
	defb 051h,00bh,018h,064h	; la5, 11 cuadros
	defb 04eh,00bh,018h,064h	; fa#5, 11 cuadros
	defb 0fdh,009h,081h,040h	; fin de compas
	defb 057h,00bh,018h,050h	; re#6, 11 cuadros
	defb 053h,00bh,018h,078h	; si5, 11 cuadros
	defb 055h,00bh,018h,078h	; do#6, 11 cuadros
	defb 057h,00bh,018h,078h	; re#6, 11 cuadros
	defb 058h,00bh,018h,078h	; mi6, 11 cuadros
	defb 05ah,00bh,018h,078h	; fa#6, 11 cuadros
	defb 05ch,00bh,018h,078h	; sol#6, 11 cuadros
	defb 05dh,00bh,018h,078h	; la6, 11 cuadros
	defb 0fdh,05eh,000h,017h	; fin de compas
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult7_pista_3:
	defb 0e0h,000h,004h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 03bh,058h,0c0h,064h	; si3, 88 cuadros
	defb 0fdh,073h,001h,039h	; fin de compas
	defb 047h,02ch,05ah,064h	; si4, 44 cuadros
	defb 03bh,00bh,018h,078h	; si3, 11 cuadros
	defb 03dh,00bh,018h,078h	; do#4, 11 cuadros
	defb 03fh,00bh,018h,078h	; re#4, 11 cuadros
	defb 040h,00bh,018h,078h	; mi4, 11 cuadros
	defb 0fdh,091h,039h,001h	; fin de compas
	defb 042h,058h,0c0h,078h	; fa#4, 88 cuadros
	defb 0fdh,0beh,045h,001h	; fin de compas
	defb 03bh,058h,090h,078h	; si3, 88 cuadros
	defb 0fdh,036h,073h,081h	; fin de compas
	defb 0fch,001h,005h,000h	; principio de repeticion
	defb 0fch,001h,005h,000h	; principio de repeticion
	defb 040h,02ch,060h,064h	; mi4, 44 cuadros
	defb 034h,00bh,018h,064h	; mi3, 11 cuadros
	defb 038h,00bh,018h,064h	; sol#3, 11 cuadros
	defb 03bh,00bh,018h,064h	; si3, 11 cuadros
	defb 040h,00bh,018h,064h	; mi4, 11 cuadros
	defb 0fdh,03eh,040h,091h	; fin de compas
	defb 03fh,02ch,060h,064h	; re#4, 44 cuadros
	defb 042h,016h,030h,064h	; fa#4, 22 cuadros
	defb 03fh,016h,030h,064h	; re#4, 22 cuadros
	defb 0fdh,03bh,073h,081h	; fin de compas
	defb 03dh,02ch,060h,064h	; do#4, 44 cuadros
	defb 031h,00bh,018h,064h	; do#3, 11 cuadros
	defb 034h,00bh,018h,064h	; mi3, 11 cuadros
	defb 038h,00bh,018h,064h	; sol#3, 11 cuadros
	defb 03dh,00bh,018h,064h	; do#4, 11 cuadros
	defb 0fdh,081h,03bh,018h	; fin de compas
	defb 03bh,02ch,060h,064h	; si3, 44 cuadros
	defb 03fh,016h,030h,064h	; re#4, 22 cuadros
	defb 03bh,016h,030h,064h	; si3, 22 cuadros
	defb 0fdh,091h,039h,02eh	; fin de compas
	defb 039h,02ch,05ah,064h	; la3, 44 cuadros
	defb 039h,00bh,018h,064h	; la3, 11 cuadros
	defb 045h,00bh,018h,064h	; la4, 11 cuadros
	defb 040h,00bh,018h,064h	; mi4, 11 cuadros
	defb 039h,00bh,018h,064h	; la3, 11 cuadros
	defb 0fdh,040h,019h,036h	; fin de compas
	defb 038h,02ch,05ah,064h	; sol#3, 44 cuadros
	defb 038h,00bh,018h,064h	; sol#3, 11 cuadros
	defb 044h,00bh,018h,064h	; sol#4, 11 cuadros
	defb 03fh,00bh,018h,064h	; re#4, 11 cuadros
	defb 038h,00bh,018h,064h	; sol#3, 11 cuadros
	defb 0fdh,042h,040h,03dh	; fin de compas
	defb 036h,02ch,05ah,064h	; fa#3, 44 cuadros
	defb 036h,00bh,018h,064h	; fa#3, 11 cuadros
	defb 03ah,00bh,018h,064h	; la#3, 11 cuadros
	defb 03dh,00bh,018h,064h	; do#4, 11 cuadros
	defb 040h,00bh,018h,064h	; mi4, 11 cuadros
	defb 0fdh,049h,000h,056h	; fin de compas
	defb 03bh,02ch,05ah,064h	; si3, 44 cuadros
	defb 03bh,00bh,018h,078h	; si3, 11 cuadros
	defb 03dh,00bh,018h,078h	; do#4, 11 cuadros
	defb 03fh,00bh,018h,078h	; re#4, 11 cuadros
	defb 03bh,00bh,018h,078h	; si3, 11 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,039h,040h,091h	; fin de compas
	defb 0fch,001h,00dh,000h	; principio de repeticion
	defb 040h,016h,024h,046h	; mi4, 22 cuadros
	defb 040h,016h,024h,046h	; mi4, 22 cuadros
	defb 040h,016h,024h,046h	; mi4, 22 cuadros
	defb 040h,016h,024h,046h	; mi4, 22 cuadros
	defb 0fdh,047h,040h,046h	; fin de compas
	defb 03fh,016h,024h,046h	; re#4, 22 cuadros
	defb 03fh,016h,024h,046h	; re#4, 22 cuadros
	defb 03fh,016h,024h,046h	; re#4, 22 cuadros
	defb 03fh,016h,024h,046h	; re#4, 22 cuadros
	defb 0fdh,05eh,016h,046h	; fin de compas
	defb 03dh,016h,024h,046h	; do#4, 22 cuadros
	defb 03dh,016h,024h,046h	; do#4, 22 cuadros
	defb 03dh,016h,024h,046h	; do#4, 22 cuadros
	defb 03dh,016h,024h,046h	; do#4, 22 cuadros
	defb 0fdh,040h,015h,04ah	; fin de compas
	defb 03bh,016h,024h,046h	; si3, 22 cuadros
	defb 03bh,016h,024h,046h	; si3, 22 cuadros
	defb 03bh,016h,024h,046h	; si3, 22 cuadros
	defb 03bh,016h,024h,046h	; si3, 22 cuadros
	defb 0fdh,04ah,040h,04ch	; fin de compas
	defb 039h,016h,024h,046h	; la3, 22 cuadros
	defb 039h,016h,024h,046h	; la3, 22 cuadros
	defb 039h,016h,024h,046h	; la3, 22 cuadros
	defb 039h,016h,024h,046h	; la3, 22 cuadros
	defb 0fdh,040h,005h,0bfh	; fin de compas
	defb 038h,016h,024h,046h	; sol#3, 22 cuadros
	defb 038h,016h,024h,046h	; sol#3, 22 cuadros
	defb 038h,016h,024h,046h	; sol#3, 22 cuadros
	defb 038h,016h,024h,046h	; sol#3, 22 cuadros
	defb 0fdh,040h,094h,046h	; fin de compas
	defb 036h,016h,024h,046h	; fa#3, 22 cuadros
	defb 036h,016h,024h,046h	; fa#3, 22 cuadros
	defb 036h,016h,024h,046h	; fa#3, 22 cuadros
	defb 036h,016h,024h,046h	; fa#3, 22 cuadros
	defb 0fdh,006h,091h,04fh	; fin de compas
	defb 04bh,00bh,018h,050h	; re#5, 11 cuadros
	defb 042h,00bh,018h,078h	; fa#4, 11 cuadros
	defb 04bh,00bh,018h,078h	; re#5, 11 cuadros
	defb 04ch,00bh,018h,078h	; mi5, 11 cuadros
	defb 04eh,00bh,018h,078h	; fa#5, 11 cuadros
	defb 04ch,00bh,018h,078h	; mi5, 11 cuadros
	defb 04bh,00bh,018h,078h	; re#5, 11 cuadros
	defb 047h,00bh,018h,078h	; si4, 11 cuadros
	defb 0fdh,006h,091h,046h	; fin de compas
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 039h,018h,018h,064h	; detras de la tercera pista: no se toca (la3, 24 cuadros)
	defb 0fdh,040h,019h,036h	; detras de la tercera pista: no se toca (fin de compas)
	defb 038h,060h,05ah,064h	; detras de la tercera pista: no se toca (sol#3, 96 cuadros)

; ===== ULT12R.MCP: la melodia 6. Titulo en el fichero: "ULTIMA M12AR" =====
ult12r:	; la cabecera, que el juego se salta
	defb 04dh,031h,055h,04ch,054h,049h,04dh,041h,020h,04dh,031h,032h,041h,052h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 030h,078h,004h,004h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,004h,001h,005h,009h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 04dh,045h,04ch,04ch,04fh,020h,06dh,061h,069h,06eh,000h,0ffh,009h,000h,00dh,000h
	defb 04dh,045h,04ch,04ch,04fh,020h,073h,075h,062h,000h,092h,0ffh,009h,000h,00dh,000h
	defb 042h,041h,053h,053h,000h,0ffh,0dah,00ch,000h,0fbh,092h,0ffh,009h,000h,00dh,000h
	defb 020h,000h,006h,0f2h,092h,0ffh,0dah,00ch,000h,0fbh,092h,0ffh,009h,000h,00dh,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,000h,006h,0f2h,092h,0ffh,0dah,00ch,000h,0fbh,092h,0ffh,009h,000h,00dh,000h
	defb 020h,000h,006h,0f2h,092h,0ffh,0dah,00ch,000h,0fbh,092h,0ffh,009h,000h,00dh,000h
	defb 020h,000h,006h,0f2h,092h,0ffh,0dah,00ch,000h,0fbh,092h,0ffh,009h,000h,00dh,000h
	defb 052h,048h,059h,054h,048h,04dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult12r_pista_1:
	defb 0e0h,000h,000h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,057h	; articulacion 7
	defb 0fah,000h,078h,000h	; tempo 120: no se usa
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 04ah,007h,00ch,064h	; re5, 7 cuadros
	defb 049h,008h,00ch,064h	; do#5, 8 cuadros
	defb 047h,007h,00ch,064h	; si4, 7 cuadros
	defb 045h,008h,00ch,064h	; la4, 8 cuadros
	defb 044h,05ah,090h,064h	; sol#4, 90 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fdh,051h,04fh,081h	; fin de compas
	defb 03ch,078h,000h,000h	; silencio, 120 cuadros
	defb 0fdh,003h,081h,040h	; fin de compas
	defb 000h,078h,000h,000h	; silencio, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 048h,00fh,000h,000h	; silencio, 15 cuadros
	defb 05fh,00fh,010h,050h	; si6, 15 cuadros
	defb 065h,01eh,010h,050h	; fa7, 30 cuadros
	defb 065h,00fh,010h,050h	; fa7, 15 cuadros
	defb 05fh,02dh,010h,050h	; si6, 45 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 056h,007h,00ch,064h	; re6, 7 cuadros
	defb 055h,008h,00ch,064h	; do#6, 8 cuadros
	defb 053h,007h,00ch,064h	; si5, 7 cuadros
	defb 051h,008h,00ch,064h	; la5, 8 cuadros
	defb 050h,05ah,090h,064h	; sol#5, 90 cuadros
	defb 0fdh,081h,046h,003h	; fin de compas
	defb 03ch,078h,000h,000h	; silencio, 120 cuadros
	defb 0fdh,040h,007h,041h	; fin de compas
	defb 000h,078h,000h,000h	; silencio, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 048h,00fh,000h,000h	; silencio, 15 cuadros
	defb 05fh,00fh,010h,050h	; si6, 15 cuadros
	defb 065h,01eh,010h,050h	; fa7, 30 cuadros
	defb 065h,00fh,010h,050h	; fa7, 15 cuadros
	defb 05fh,02dh,010h,050h	; si6, 45 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ah,078h,0c0h,078h	; re5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 051h,078h,0c0h,078h	; la5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04dh,078h,0c0h,078h	; fa5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04ch,078h,0c0h,078h	; mi5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04ah,078h,0c0h,078h	; re5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 051h,078h,0c0h,078h	; la5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 050h,078h,0c0h,078h	; sol#5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 053h,078h,0c0h,078h	; si5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult12r_pista_2:
	defb 0e0h,000h,000h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,057h	; articulacion 7
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04ah,007h,00ch,064h	; re5, 7 cuadros
	defb 049h,008h,00ch,064h	; do#5, 8 cuadros
	defb 047h,007h,00ch,064h	; si4, 7 cuadros
	defb 045h,008h,00ch,064h	; la4, 8 cuadros
	defb 044h,05ah,090h,064h	; sol#4, 90 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03ch,078h,000h,000h	; silencio, 120 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03ch,078h,000h,000h	; silencio, 120 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03ch,00fh,000h,000h	; silencio, 15 cuadros
	defb 053h,00fh,030h,064h	; si5, 15 cuadros
	defb 059h,01eh,018h,064h	; fa6, 30 cuadros
	defb 059h,00fh,030h,064h	; fa6, 15 cuadros
	defb 053h,02dh,048h,064h	; si5, 45 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 056h,007h,00ch,064h	; re6, 7 cuadros
	defb 055h,008h,00ch,064h	; do#6, 8 cuadros
	defb 053h,007h,00ch,064h	; si5, 7 cuadros
	defb 051h,008h,00ch,064h	; la5, 8 cuadros
	defb 050h,05ah,090h,064h	; sol#5, 90 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03ch,078h,000h,000h	; silencio, 120 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03ch,078h,000h,000h	; silencio, 120 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03ch,00fh,000h,000h	; silencio, 15 cuadros
	defb 053h,00fh,018h,064h	; si5, 15 cuadros
	defb 059h,01eh,030h,064h	; fa6, 30 cuadros
	defb 059h,00fh,018h,064h	; fa6, 15 cuadros
	defb 053h,02dh,048h,064h	; si5, 45 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 04eh,078h,0beh,078h	; fa#5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04eh,078h,0c0h,078h	; fa#5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 050h,078h,0c0h,078h	; sol#5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04fh,078h,0c0h,078h	; sol5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04eh,078h,0beh,078h	; fa#5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04eh,078h,0c0h,078h	; fa#5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 04dh,078h,0c0h,064h	; fa5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 050h,078h,0c0h,078h	; sol#5, 120 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult12r_pista_3:
	defb 0e0h,000h,00ch,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,06ah	; articulacion 6
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 0fdh,010h,081h,040h	; fin de compas
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 0fdh,010h,081h,040h	; fin de compas
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 0fdh,010h,081h,040h	; fin de compas
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 0fdh,010h,081h,040h	; fin de compas
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 0fdh,010h,081h,03ch	; fin de compas
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 0fdh,010h,081h,040h	; fin de compas
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 0fdh,010h,081h,040h	; fin de compas
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,01eh,018h,03ch	; si2, 30 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 02fh,00fh,018h,03ch	; si2, 15 cuadros
	defb 03bh,00fh,018h,03ch	; si3, 15 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,010h,081h,040h	; fin de compas
	defb 02fh,01eh,02ch,06eh	; si2, 30 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 0fdh,010h,081h,040h	; fin de compas
	defb 02fh,01eh,02ch,06eh	; si2, 30 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 02fh,01eh,02ch,06eh	; si2, 30 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 02fh,01eh,02ch,06eh	; si2, 30 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 02fh,00fh,00ch,06eh	; si2, 15 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 02fh,00fh,00ch,078h	; si2, 15 cuadros
	defb 03bh,00fh,00ch,078h	; si3, 15 cuadros
	defb 032h,00fh,00ch,078h	; re3, 15 cuadros
	defb 03eh,00fh,00ch,078h	; re4, 15 cuadros
	defb 031h,00fh,00ch,078h	; do#3, 15 cuadros
	defb 03dh,00fh,00ch,078h	; do#4, 15 cuadros
	defb 034h,00fh,00ch,078h	; mi3, 15 cuadros
	defb 040h,00fh,00ch,078h	; mi4, 15 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0fdh,001h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 050h,000h,0c0h,078h	; detras de la tercera pista: no se toca (sol#5, 0 cuadros)
	defb 053h,0c0h,0c0h,078h	; detras de la tercera pista: no se toca (si5, 192 cuadros)

; ===== ULT13.MCP: la melodia 1. Titulo en el fichero: "ULT M13" =====
ult13:	; la cabecera, que el juego se salta
	defb 04dh,031h,055h,04ch,054h,020h,04dh,031h,033h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 030h,096h,004h,004h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 001h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 049h,032h,037h,020h,04dh,045h,04ch,04fh,044h,059h,020h,020h,020h,020h,020h,020h
	defb 020h,000h,006h,0f2h,096h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 042h,041h,053h,053h,000h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult13_pista_1:
	defb 0e0h,000h,007h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 0fah,000h,096h,000h	; tempo 150: no se usa
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 0fdh,0bbh,059h,002h	; fin de compas
	defb 058h,0c0h,0c0h,064h	; mi6, 192 cuadros
	defb 0fdh,091h,056h,003h	; fin de compas
	defb 059h,090h,090h,064h	; fa6, 144 cuadros
	defb 054h,030h,030h,064h	; do6, 48 cuadros
	defb 0fdh,002h,0f9h,054h	; fin de compas
	defb 056h,0c0h,0c0h,064h	; re6, 192 cuadros
	defb 0fdh,001h,0f9h,081h	; fin de compas
	defb 054h,090h,090h,064h	; do6, 144 cuadros
	defb 051h,018h,018h,064h	; la5, 24 cuadros
	defb 053h,018h,018h,064h	; si5, 24 cuadros
	defb 0fdh,068h,002h,054h	; fin de compas
	defb 054h,090h,090h,064h	; do6, 144 cuadros
	defb 053h,018h,018h,064h	; si5, 24 cuadros
	defb 054h,018h,018h,064h	; do6, 24 cuadros
	defb 0fdh,002h,081h,040h	; fin de compas
	defb 056h,090h,090h,064h	; re6, 144 cuadros
	defb 054h,018h,018h,064h	; do6, 24 cuadros
	defb 056h,018h,018h,064h	; re6, 24 cuadros
	defb 0fdh,081h,054h,006h	; fin de compas
	defb 058h,090h,090h,064h	; mi6, 144 cuadros
	defb 056h,018h,018h,064h	; re6, 24 cuadros
	defb 054h,018h,018h,064h	; do6, 24 cuadros
	defb 0fdh,040h,004h,054h	; fin de compas
	defb 053h,0c0h,0c0h,064h	; si5, 192 cuadros
	defb 0fdh,0c0h,054h,000h	; fin de compas
	defb 058h,0c0h,0c0h,064h	; mi6, 192 cuadros
	defb 0fdh,068h,013h,051h	; fin de compas
	defb 059h,090h,090h,064h	; fa6, 144 cuadros
	defb 054h,030h,030h,064h	; do6, 48 cuadros
	defb 0fdh,040h,01dh,056h	; fin de compas
	defb 056h,0c0h,0c0h,064h	; re6, 192 cuadros
	defb 0fdh,04fh,000h,054h	; fin de compas
	defb 054h,090h,090h,064h	; do6, 144 cuadros
	defb 051h,018h,018h,064h	; la5, 24 cuadros
	defb 053h,018h,018h,064h	; si5, 24 cuadros
	defb 0fdh,001h,081h,040h	; fin de compas
	defb 054h,090h,090h,064h	; do6, 144 cuadros
	defb 056h,018h,018h,064h	; re6, 24 cuadros
	defb 054h,018h,018h,064h	; do6, 24 cuadros
	defb 0fdh,000h,000h,064h	; fin de compas
	defb 053h,090h,090h,064h	; si5, 144 cuadros
	defb 054h,018h,018h,064h	; do6, 24 cuadros
	defb 053h,018h,018h,064h	; si5, 24 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,0c0h,0c0h,064h	; la5, 192 cuadros
	defb 0fdh,000h,000h,00ah	; fin de compas
	defb 051h,0c0h,060h,064h	; la5, 192 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fbh,004h,000h,000h	; repite: 4 veces en total
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult13_pista_2:
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 0fdh,039h,040h,0f9h	; fin de compas
	defb 039h,0c0h,0c0h,064h	; la3, 192 cuadros
	defb 0fdh,0f9h,004h,064h	; fin de compas
	defb 035h,0c0h,0c0h,064h	; fa3, 192 cuadros
	defb 0fdh,039h,040h,091h	; fin de compas
	defb 037h,0c0h,0c0h,064h	; sol3, 192 cuadros
	defb 0fdh,017h,091h,073h	; fin de compas
	defb 039h,060h,060h,064h	; la3, 96 cuadros
	defb 045h,018h,018h,064h	; la4, 24 cuadros
	defb 040h,018h,018h,064h	; mi4, 24 cuadros
	defb 03ch,018h,018h,064h	; do4, 24 cuadros
	defb 040h,018h,018h,064h	; mi4, 24 cuadros
	defb 0fdh,003h,081h,040h	; fin de compas
	defb 035h,078h,078h,064h	; fa3, 120 cuadros
	defb 039h,018h,018h,064h	; la3, 24 cuadros
	defb 03ch,018h,018h,064h	; do4, 24 cuadros
	defb 040h,018h,018h,064h	; mi4, 24 cuadros
	defb 0fdh,007h,043h,001h	; fin de compas
	defb 037h,078h,078h,064h	; sol3, 120 cuadros
	defb 043h,018h,018h,064h	; sol4, 24 cuadros
	defb 03eh,018h,018h,064h	; re4, 24 cuadros
	defb 043h,018h,018h,064h	; sol4, 24 cuadros
	defb 0fdh,091h,040h,00fh	; fin de compas
	defb 03ch,0c0h,0c0h,064h	; do4, 192 cuadros
	defb 0fdh,040h,068h,081h	; fin de compas
	defb 034h,078h,078h,064h	; mi3, 120 cuadros
	defb 040h,018h,018h,064h	; mi4, 24 cuadros
	defb 03bh,018h,018h,064h	; si3, 24 cuadros
	defb 034h,018h,018h,064h	; mi3, 24 cuadros
	defb 0fdh,000h,091h,068h	; fin de compas
	defb 039h,078h,078h,064h	; la3, 120 cuadros
	defb 045h,018h,018h,064h	; la4, 24 cuadros
	defb 040h,018h,018h,064h	; mi4, 24 cuadros
	defb 03ch,018h,018h,064h	; do4, 24 cuadros
	defb 0fdh,091h,03ch,001h	; fin de compas
	defb 035h,078h,078h,064h	; fa3, 120 cuadros
	defb 039h,018h,018h,064h	; la3, 24 cuadros
	defb 03ch,018h,018h,064h	; do4, 24 cuadros
	defb 039h,018h,018h,064h	; la3, 24 cuadros
	defb 0fdh,081h,043h,001h	; fin de compas
	defb 037h,078h,078h,064h	; sol3, 120 cuadros
	defb 043h,018h,018h,064h	; sol4, 24 cuadros
	defb 03eh,018h,018h,064h	; re4, 24 cuadros
	defb 043h,018h,018h,064h	; sol4, 24 cuadros
	defb 0fdh,091h,040h,001h	; fin de compas
	defb 039h,060h,060h,064h	; la3, 96 cuadros
	defb 037h,060h,060h,064h	; sol3, 96 cuadros
	defb 0fdh,035h,068h,081h	; fin de compas
	defb 035h,078h,078h,064h	; fa3, 120 cuadros
	defb 039h,018h,018h,064h	; la3, 24 cuadros
	defb 03ch,018h,018h,064h	; do4, 24 cuadros
	defb 039h,018h,018h,064h	; la3, 24 cuadros
	defb 0fdh,02fh,03bh,031h	; fin de compas
	defb 037h,078h,078h,064h	; sol3, 120 cuadros
	defb 03bh,018h,018h,064h	; si3, 24 cuadros
	defb 03eh,018h,018h,064h	; re4, 24 cuadros
	defb 03bh,018h,018h,064h	; si3, 24 cuadros
	defb 0fdh,040h,019h,032h	; fin de compas
	defb 039h,0c0h,0c0h,064h	; la3, 192 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 039h,0c0h,060h,064h	; la3, 192 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fbh,004h,000h,000h	; repite: 4 veces en total
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult13_pista_3:
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 000h,000h,000h,000h	; detras de la tercera pista: no se toca (silencio, 0 cuadros)
	defb 000h,000h,000h,000h	; detras de la tercera pista: no se toca (silencio, 0 cuadros)

; ===== ULT16R.MCP: la melodia 7. Titulo en el fichero: "ULT M16RE" =====
ult16r:	; la cabecera, que el juego se salta
	defb 04dh,031h,055h,04ch,054h,020h,04dh,031h,036h,052h,045h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 030h,09bh,004h,004h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,001h,001h,0ffh,001h,0ffh,0ffh,0ffh,009h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 053h,055h,042h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 04dh,045h,04ch,04fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 042h,041h,053h,053h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 052h,048h,059h,054h,048h,04dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult16r_pista_1:
	defb 0e0h,000h,000h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,056h	; articulacion 6
	defb 0fah,000h,09bh,000h	; tempo 155: no se usa
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 056h,018h,018h,03ch	; re6, 24 cuadros
	defb 054h,018h,018h,03ch	; do6, 24 cuadros
	defb 053h,018h,018h,03ch	; si5, 24 cuadros
	defb 054h,018h,018h,03ch	; do6, 24 cuadros
	defb 056h,018h,018h,03ch	; re6, 24 cuadros
	defb 054h,018h,018h,03ch	; do6, 24 cuadros
	defb 053h,018h,018h,03ch	; si5, 24 cuadros
	defb 054h,018h,018h,03ch	; do6, 24 cuadros
	defb 0fbh,008h,000h,000h	; repite: 8 veces en total
	defb 0fdh,0c0h,0f9h,0f9h	; fin de compas
	defb 0fch,001h,002h,000h	; principio de repeticion
	defb 045h,018h,018h,078h	; la4, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 04ah,018h,018h,078h	; re5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 0fdh,016h,091h,056h	; fin de compas
	defb 045h,018h,018h,078h	; la4, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 04ah,018h,018h,078h	; re5, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 0fdh,053h,04fh,081h	; fin de compas
	defb 043h,018h,018h,078h	; sol4, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 0fdh,05eh,003h,051h	; fin de compas
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 045h,018h,018h,078h	; la4, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 045h,018h,018h,078h	; la4, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,054h,049h,053h	; fin de compas
	defb 04ch,018h,018h,078h	; mi5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 056h,018h,018h,078h	; re6, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 0fdh,016h,091h,056h	; fin de compas
	defb 051h,018h,016h,078h	; la5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 056h,018h,018h,078h	; re6, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 0fdh,053h,04fh,081h	; fin de compas
	defb 04ah,018h,018h,078h	; re5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 04dh,018h,018h,078h	; fa5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 0fdh,05eh,003h,051h	; fin de compas
	defb 04fh,018h,016h,078h	; sol5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 04dh,018h,018h,078h	; fa5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 0fdh,054h,049h,053h	; fin de compas
	defb 04ch,018h,018h,078h	; mi5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 0fdh,016h,091h,056h	; fin de compas
	defb 051h,018h,016h,078h	; la5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 0fdh,053h,04fh,081h	; fin de compas
	defb 04ah,018h,018h,078h	; re5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 0fdh,05eh,003h,051h	; fin de compas
	defb 056h,018h,018h,078h	; re6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 0fdh,05eh,003h,051h	; fin de compas
	defb 0e2h,000h,007h,056h	; articulacion 6
	defb 0fch,001h,00eh,000h	; principio de repeticion
	defb 04ah,018h,016h,064h	; re5, 24 cuadros
	defb 04ah,018h,016h,064h	; re5, 24 cuadros
	defb 04ah,018h,016h,064h	; re5, 24 cuadros
	defb 04ah,018h,016h,064h	; re5, 24 cuadros
	defb 04ah,018h,016h,064h	; re5, 24 cuadros
	defb 04ah,018h,016h,064h	; re5, 24 cuadros
	defb 04ah,018h,016h,064h	; re5, 24 cuadros
	defb 04ah,018h,016h,064h	; re5, 24 cuadros
	defb 0fbh,008h,000h,000h	; repite: 8 veces en total
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 03ch,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fbh,004h,000h,000h	; repite: 4 veces en total
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult16r_pista_2:
	defb 0e0h,000h,000h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,056h	; articulacion 6
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 056h,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fbh,008h,000h,000h	; repite: 8 veces en total
	defb 0fdh,0c0h,0f9h,0f9h	; fin de compas
	defb 0fch,001h,002h,000h	; principio de repeticion
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 056h,018h,018h,078h	; re6, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 0fdh,016h,091h,056h	; fin de compas
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 056h,018h,018h,078h	; re6, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 0fdh,053h,04fh,081h	; fin de compas
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 045h,018h,018h,078h	; la4, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 045h,018h,018h,078h	; la4, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 0fdh,05eh,003h,051h	; fin de compas
	defb 043h,018h,018h,078h	; sol4, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 048h,018h,018h,078h	; do5, 24 cuadros
	defb 047h,018h,018h,078h	; si4, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 043h,018h,018h,078h	; sol4, 24 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,054h,049h,053h	; fin de compas
	defb 051h,018h,016h,078h	; la5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 0fdh,016h,091h,056h	; fin de compas
	defb 058h,018h,018h,078h	; mi6, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 0fdh,053h,04fh,081h	; fin de compas
	defb 04fh,018h,016h,078h	; sol5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 04dh,018h,018h,078h	; fa5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 0fdh,05eh,003h,051h	; fin de compas
	defb 056h,018h,018h,078h	; re6, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 04dh,018h,018h,078h	; fa5, 24 cuadros
	defb 04ch,018h,018h,078h	; mi5, 24 cuadros
	defb 0fdh,018h,049h,053h	; fin de compas
	defb 051h,018h,016h,078h	; la5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 056h,018h,018h,078h	; re6, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 0fdh,016h,091h,056h	; fin de compas
	defb 058h,018h,018h,078h	; mi6, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 053h,018h,018h,078h	; si5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 056h,018h,018h,078h	; re6, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 054h,018h,018h,078h	; do6, 24 cuadros
	defb 0fdh,053h,04fh,081h	; fin de compas
	defb 04fh,018h,016h,078h	; sol5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 04dh,018h,018h,078h	; fa5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 04dh,018h,018h,078h	; fa5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 0fdh,05eh,003h,051h	; fin de compas
	defb 04fh,018h,016h,078h	; sol5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 04dh,018h,018h,078h	; fa5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 051h,018h,018h,078h	; la5, 24 cuadros
	defb 04fh,018h,018h,078h	; sol5, 24 cuadros
	defb 04dh,018h,018h,078h	; fa5, 24 cuadros
	defb 04ch,018h,018h,078h	; mi5, 24 cuadros
	defb 0fdh,05eh,003h,051h	; fin de compas
	defb 0e2h,000h,007h,056h	; articulacion 6
	defb 0fch,001h,00eh,000h	; principio de repeticion
	defb 04ch,018h,016h,064h	; mi5, 24 cuadros
	defb 04ch,018h,016h,064h	; mi5, 24 cuadros
	defb 04ch,018h,016h,064h	; mi5, 24 cuadros
	defb 04ch,018h,016h,064h	; mi5, 24 cuadros
	defb 04ch,018h,016h,064h	; mi5, 24 cuadros
	defb 04ch,018h,016h,064h	; mi5, 24 cuadros
	defb 04ch,018h,016h,064h	; mi5, 24 cuadros
	defb 04ch,018h,016h,064h	; mi5, 24 cuadros
	defb 0fbh,008h,000h,000h	; repite: 8 veces en total
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 03ch,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fbh,004h,000h,000h	; repite: 4 veces en total
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult16r_pista_3:
	defb 0e0h,000h,000h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 04ch,078h,078h,064h	; mi5, 120 cuadros
	defb 045h,018h,018h,064h	; la4, 24 cuadros
	defb 048h,018h,018h,064h	; do5, 24 cuadros
	defb 04ch,018h,018h,064h	; mi5, 24 cuadros
	defb 0fdh,003h,095h,056h	; fin de compas
	defb 04dh,0c0h,0c0h,064h	; fa5, 192 cuadros
	defb 0fdh,040h,000h,045h	; fin de compas
	defb 04eh,078h,078h,064h	; fa#5, 120 cuadros
	defb 045h,018h,018h,064h	; la4, 24 cuadros
	defb 048h,018h,018h,064h	; do5, 24 cuadros
	defb 04eh,018h,018h,064h	; fa#5, 24 cuadros
	defb 0fdh,0a6h,04dh,00bh	; fin de compas
	defb 04dh,0c0h,0beh,064h	; fa5, 192 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,004h,085h,040h	; fin de compas
	defb 0fch,001h,005h,000h	; principio de repeticion
	defb 054h,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fdh,054h,073h,053h	; fin de compas
	defb 051h,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fdh,085h,054h,000h	; fin de compas
	defb 04fh,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fdh,068h,005h,000h	; fin de compas
	defb 04ah,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fdh,011h,095h,000h	; fin de compas
	defb 051h,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fdh,01fh,095h,000h	; fin de compas
	defb 051h,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 051h,0c0h,000h,000h	; silencio, 192 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0fch,001h,00dh,000h	; principio de repeticion
	defb 04ch,0c0h,000h,014h	; silencio, 192 cuadros
	defb 0fbh,008h,000h,000h	; repite: 8 veces en total
	defb 0fdh,04ah,056h,04ch	; fin de compas
	defb 04ah,0c0h,0beh,07fh	; re5, 192 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 047h,060h,060h,07fh	; si4, 96 cuadros
	defb 056h,060h,05eh,07fh	; re6, 96 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 056h,0c0h,0ach,07fh	; re6, 192 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 050h,018h,018h,050h	; sol#5, 24 cuadros
	defb 04dh,018h,018h,050h	; fa5, 24 cuadros
	defb 04ch,018h,018h,050h	; mi5, 24 cuadros
	defb 04ah,018h,018h,050h	; re5, 24 cuadros
	defb 048h,018h,016h,050h	; do5, 24 cuadros
	defb 047h,018h,016h,050h	; si4, 24 cuadros
	defb 045h,018h,016h,050h	; la4, 24 cuadros
	defb 044h,018h,016h,050h	; sol#4, 24 cuadros
	defb 0fdh,001h,006h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0fch,001h,001h,000h	; detras de la tercera pista: no se toca (principio de repeticion)
	defb 02dh,018h,018h,064h	; detras de la tercera pista: no se toca (la2, 24 cuadros)
	defb 034h,018h,018h,064h	; detras de la tercera pista: no se toca (mi3, 24 cuadros)
	defb 039h,018h,018h,064h	; detras de la tercera pista: no se toca (la3, 24 cuadros)
	defb 03ch,018h,018h,064h	; detras de la tercera pista: no se toca (do4, 24 cuadros)
	defb 02dh,018h,018h,064h	; detras de la tercera pista: no se toca (la2, 24 cuadros)
	defb 034h,018h,018h,064h	; detras de la tercera pista: no se toca (mi3, 24 cuadros)
	defb 039h,018h,018h,064h	; detras de la tercera pista: no se toca (la3, 24 cuadros)
	defb 03ch,018h,018h,064h	; detras de la tercera pista: no se toca (do4, 24 cuadros)
	defb 0fbh,008h,000h,000h	; detras de la tercera pista: no se toca (repite: 8 veces en total)
	defb 0fdh,016h,095h,068h	; detras de la tercera pista: no se toca (fin de compas)
	defb 0fch,001h,002h,000h	; detras de la tercera pista: no se toca (principio de repeticion)
	defb 034h,018h,018h,064h	; detras de la tercera pista: no se toca (mi3, 24 cuadros)
	defb 040h,018h,018h,064h	; detras de la tercera pista: no se toca (mi4, 24 cuadros)
	defb 03ch,018h,018h,064h	; detras de la tercera pista: no se toca (do4, 24 cuadros)
	defb 039h,018h,018h,064h	; detras de la tercera pista: no se toca (la3, 24 cuadros)
	defb 034h,018h,018h,064h	; detras de la tercera pista: no se toca (mi3, 24 cuadros)
	defb 040h,018h,018h,064h	; detras de la tercera pista: no se toca (mi4, 24 cuadros)
	defb 03ch,018h,018h,064h	; detras de la tercera pista: no se toca (do4, 24 cuadros)
	defb 039h,018h,018h,064h	; detras de la tercera pista: no se toca (la3, 24 cuadros)
	defb 0fdh,016h,095h,05eh	; detras de la tercera pista: no se toca (fin de compas)
	defb 034h,018h,018h,064h	; detras de la tercera pista: no se toca (mi3, 24 cuadros)
	defb 040h,018h,018h,064h	; detras de la tercera pista: no se toca (mi4, 24 cuadros)
	defb 03ch,018h,018h,064h	; detras de la tercera pista: no se toca (do4, 24 cuadros)
	defb 039h,018h,018h,064h	; detras de la tercera pista: no se toca (la3, 24 cuadros)
	defb 034h,018h,018h,064h	; detras de la tercera pista: no se toca (mi3, 24 cuadros)
	defb 040h,018h,018h,064h	; detras de la tercera pista: no se toca (mi4, 24 cuadros)
	defb 03ch,018h,018h,064h	; detras de la tercera pista: no se toca (do4, 24 cuadros)
	defb 039h,018h,018h,064h	; detras de la tercera pista: no se toca (la3, 24 cuadros)
	defb 0fdh,016h,095h,05eh	; detras de la tercera pista: no se toca (fin de compas)
	defb 037h,018h,018h,064h	; detras de la tercera pista: no se toca (sol3, 24 cuadros)
	defb 03eh,018h,018h,064h	; detras de la tercera pista: no se toca (re4, 24 cuadros)
	defb 03bh,018h,018h,064h	; detras de la tercera pista: no se toca (si3, 24 cuadros)
	defb 039h,018h,018h,064h	; detras de la tercera pista: no se toca (la3, 24 cuadros)
	defb 037h,018h,018h,064h	; detras de la tercera pista: no se toca (sol3, 24 cuadros)
	defb 043h,018h,018h,064h	; detras de la tercera pista: no se toca (sol4, 24 cuadros)
	defb 03eh,018h,018h,064h	; detras de la tercera pista: no se toca (re4, 24 cuadros)
	defb 03bh,018h,018h,064h	; detras de la tercera pista: no se toca (si3, 24 cuadros)
	defb 0fdh,032h,073h,085h	; detras de la tercera pista: no se toca (fin de compas)
	defb 037h,018h,018h,064h	; detras de la tercera pista: no se toca (sol3, 24 cuadros)
	defb 03eh,018h,018h,064h	; detras de la tercera pista: no se toca (re4, 24 cuadros)
	defb 03bh,018h,018h,064h	; detras de la tercera pista: no se toca (si3, 24 cuadros)
	defb 039h,018h,018h,064h	; detras de la tercera pista: no se toca (la3, 24 cuadros)
	defb 037h,018h,018h,064h	; detras de la tercera pista: no se toca (sol3, 24 cuadros)
	defb 043h,018h,018h,064h	; detras de la tercera pista: no se toca (sol4, 24 cuadros)
	defb 03eh,018h,018h,064h	; detras de la tercera pista: no se toca (re4, 24 cuadros)
	defb 03bh,018h,018h,064h	; detras de la tercera pista: no se toca (si3, 24 cuadros)
	defb 0fbh,004h,000h,000h	; detras de la tercera pista: no se toca (repite: 4 veces en total)
	defb 0fdh,032h,073h,085h	; detras de la tercera pista: no se toca (fin de compas)
	defb 0fch,001h,006h,000h	; detras de la tercera pista: no se toca (principio de repeticion)
	defb 032h,048h,048h,07fh	; detras de la tercera pista: no se toca (re3, 72 cuadros)
	defb 034h,048h,048h,07fh	; detras de la tercera pista: no se toca (mi3, 72 cuadros)
	defb 030h,030h,030h,07fh	; detras de la tercera pista: no se toca (do3, 48 cuadros)
	defb 0fdh,000h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 032h,048h,048h,07fh	; detras de la tercera pista: no se toca (re3, 72 cuadros)
	defb 034h,048h,048h,07fh	; detras de la tercera pista: no se toca (mi3, 72 cuadros)
	defb 035h,030h,030h,07fh	; detras de la tercera pista: no se toca (fa3, 48 cuadros)
	defb 0fdh,000h,000h,001h	; detras de la tercera pista: no se toca (fin de compas)
	defb 032h,048h,048h,07fh	; detras de la tercera pista: no se toca (re3, 72 cuadros)
	defb 034h,048h,048h,07fh	; detras de la tercera pista: no se toca (mi3, 72 cuadros)
	defb 030h,030h,030h,07fh	; detras de la tercera pista: no se toca (do3, 48 cuadros)
	defb 0fdh,000h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 032h,0c0h,090h,07fh	; detras de la tercera pista: no se toca (re3, 192 cuadros)
	defb 0fbh,002h,000h,000h	; detras de la tercera pista: no se toca (repite: 2 veces en total)
	defb 0fdh,000h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 0fdh,001h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 0fdh,001h,006h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 038h,018h,010h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 0fdh,001h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 034h,018h,018h,07fh	; detras de la tercera pista: no se toca (mi3, 24 cuadros)
	defb 038h,018h,018h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 03bh,018h,018h,07fh	; detras de la tercera pista: no se toca (si3, 24 cuadros)
	defb 038h,018h,018h,07fh	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 034h,018h,018h,07fh	; detras de la tercera pista: no se toca (mi3, 24 cuadros)
	defb 040h,018h,018h,07fh	; detras de la tercera pista: no se toca (mi4, 24 cuadros)
	defb 03bh,018h,018h,07fh	; detras de la tercera pista: no se toca (si3, 24 cuadros)
	defb 034h,018h,018h,07fh	; detras de la tercera pista: no se toca (mi3, 24 cuadros)
	defb 0fdh,001h,006h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,000h	; fin de pista
	defb 0fch,001h,001h,000h	; detras de la tercera pista: no se toca (principio de repeticion)

; ===== ULT19.MCP: la melodia 9. Titulo en el fichero: "ULT 19" =====
ult19:	; la cabecera, que el juego se salta
	defb 04dh,031h,055h,04ch,054h,020h,031h,039h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 030h,064h,004h,004h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,005h,0ffh,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 04dh,041h,052h,049h,04dh,042h,041h,020h,031h,000h,096h,0ffh,009h,000h,00dh,000h
	defb 04dh,041h,052h,049h,04dh,042h,041h,020h,032h,000h,096h,0ffh,009h,000h,00dh,000h
	defb 041h,043h,043h,045h,04eh,054h,020h,048h,049h,047h,048h,000h,009h,000h,00dh,000h
	defb 042h,041h,053h,053h,000h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 041h,043h,043h,045h,04eh,054h,020h,04ch,04fh,057h,000h,0ffh,009h,000h,00dh,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,000h,006h,0f2h,096h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 020h,000h,006h,0f2h,096h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult19_pista_1:
	defb 0e0h,000h,004h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 0fah,000h,064h,000h	; tempo 100: no se usa
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 036h,009h,008h,078h	; fa#3, 9 cuadros
	defb 03bh,012h,008h,078h	; si3, 18 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03bh,012h,008h,078h	; si3, 18 cuadros
	defb 036h,012h,008h,078h	; fa#3, 18 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 040h,009h,008h,078h	; mi4, 9 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03eh,009h,008h,078h	; re4, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 036h,009h,008h,078h	; fa#3, 9 cuadros
	defb 03bh,012h,008h,078h	; si3, 18 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03bh,012h,008h,078h	; si3, 18 cuadros
	defb 036h,012h,008h,078h	; fa#3, 18 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 040h,009h,008h,078h	; mi4, 9 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03eh,009h,008h,078h	; re4, 9 cuadros
	defb 03ch,009h,008h,078h	; do4, 9 cuadros
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 038h,009h,008h,078h	; sol#3, 9 cuadros
	defb 03dh,012h,008h,078h	; do#4, 18 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03dh,012h,008h,078h	; do#4, 18 cuadros
	defb 038h,012h,008h,078h	; sol#3, 18 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 042h,009h,008h,078h	; fa#4, 9 cuadros
	defb 041h,009h,008h,078h	; fa4, 9 cuadros
	defb 040h,009h,008h,078h	; mi4, 9 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 038h,009h,008h,078h	; sol#3, 9 cuadros
	defb 03dh,012h,008h,078h	; do#4, 18 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03dh,012h,008h,078h	; do#4, 18 cuadros
	defb 038h,012h,008h,078h	; sol#3, 18 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 042h,009h,008h,078h	; fa#4, 9 cuadros
	defb 041h,009h,008h,078h	; fa4, 9 cuadros
	defb 040h,009h,008h,078h	; mi4, 9 cuadros
	defb 03eh,009h,008h,078h	; re4, 9 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 047h,009h,008h,078h	; si4, 9 cuadros
	defb 047h,009h,008h,078h	; si4, 9 cuadros
	defb 04ah,012h,008h,078h	; re5, 18 cuadros
	defb 049h,009h,008h,078h	; do#5, 9 cuadros
	defb 049h,009h,008h,078h	; do#5, 9 cuadros
	defb 04ah,012h,008h,078h	; re5, 18 cuadros
	defb 045h,009h,008h,078h	; la4, 9 cuadros
	defb 045h,009h,008h,078h	; la4, 9 cuadros
	defb 044h,012h,008h,078h	; sol#4, 18 cuadros
	defb 042h,009h,008h,078h	; fa#4, 9 cuadros
	defb 045h,009h,008h,078h	; la4, 9 cuadros
	defb 044h,012h,008h,078h	; sol#4, 18 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 048h,009h,008h,078h	; do5, 9 cuadros
	defb 048h,009h,008h,078h	; do5, 9 cuadros
	defb 04bh,012h,008h,078h	; re#5, 18 cuadros
	defb 04ah,009h,008h,078h	; re5, 9 cuadros
	defb 04ah,009h,008h,078h	; re5, 9 cuadros
	defb 04bh,012h,008h,078h	; re#5, 18 cuadros
	defb 048h,009h,008h,078h	; do5, 9 cuadros
	defb 048h,009h,008h,078h	; do5, 9 cuadros
	defb 047h,012h,008h,078h	; si4, 18 cuadros
	defb 045h,009h,008h,078h	; la4, 9 cuadros
	defb 048h,009h,008h,078h	; do5, 9 cuadros
	defb 047h,012h,008h,078h	; si4, 18 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult19_pista_2:
	defb 0e0h,000h,004h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 036h,009h,008h,078h	; fa#3, 9 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 03eh,012h,008h,078h	; re4, 18 cuadros
	defb 039h,009h,008h,078h	; la3, 9 cuadros
	defb 039h,009h,008h,078h	; la3, 9 cuadros
	defb 03eh,012h,008h,078h	; re4, 18 cuadros
	defb 03bh,012h,008h,078h	; si3, 18 cuadros
	defb 038h,009h,008h,078h	; sol#3, 9 cuadros
	defb 03eh,009h,008h,078h	; re4, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03ch,009h,008h,078h	; do4, 9 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 03ah,009h,008h,078h	; la#3, 9 cuadros
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 036h,009h,008h,078h	; fa#3, 9 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 03eh,012h,008h,078h	; re4, 18 cuadros
	defb 039h,009h,008h,078h	; la3, 9 cuadros
	defb 039h,009h,008h,078h	; la3, 9 cuadros
	defb 03eh,012h,008h,078h	; re4, 18 cuadros
	defb 03bh,012h,008h,078h	; si3, 18 cuadros
	defb 038h,009h,008h,078h	; sol#3, 9 cuadros
	defb 03eh,009h,008h,078h	; re4, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03ch,009h,008h,078h	; do4, 9 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 039h,009h,008h,078h	; la3, 9 cuadros
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 038h,009h,008h,078h	; sol#3, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 040h,012h,008h,078h	; mi4, 18 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 040h,012h,008h,078h	; mi4, 18 cuadros
	defb 03dh,012h,008h,078h	; do#4, 18 cuadros
	defb 03ah,009h,008h,078h	; la#3, 9 cuadros
	defb 040h,009h,008h,078h	; mi4, 9 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03eh,009h,008h,078h	; re4, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03ch,009h,008h,078h	; do4, 9 cuadros
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 038h,009h,008h,078h	; sol#3, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 040h,012h,008h,078h	; mi4, 18 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 040h,012h,008h,078h	; mi4, 18 cuadros
	defb 03dh,012h,008h,078h	; do#4, 18 cuadros
	defb 03ah,009h,008h,078h	; la#3, 9 cuadros
	defb 040h,009h,008h,078h	; mi4, 9 cuadros
	defb 03fh,009h,008h,078h	; re#4, 9 cuadros
	defb 03eh,009h,008h,078h	; re4, 9 cuadros
	defb 03dh,009h,008h,078h	; do#4, 9 cuadros
	defb 03bh,009h,008h,078h	; si3, 9 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,006h,081h,040h	; fin de compas
	defb 03ch,048h,000h,000h	; silencio, 72 cuadros
	defb 042h,009h,008h,078h	; fa#4, 9 cuadros
	defb 042h,009h,008h,078h	; fa#4, 9 cuadros
	defb 041h,012h,008h,078h	; fa4, 18 cuadros
	defb 045h,009h,008h,078h	; la4, 9 cuadros
	defb 042h,009h,008h,078h	; fa#4, 9 cuadros
	defb 041h,012h,008h,078h	; fa4, 18 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 03ch,048h,000h,000h	; silencio, 72 cuadros
	defb 045h,009h,008h,078h	; la4, 9 cuadros
	defb 045h,009h,008h,078h	; la4, 9 cuadros
	defb 044h,012h,008h,078h	; sol#4, 18 cuadros
	defb 048h,009h,008h,078h	; do5, 9 cuadros
	defb 045h,009h,008h,078h	; la4, 9 cuadros
	defb 044h,012h,008h,078h	; sol#4, 18 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult19_pista_3:
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 02fh,012h,00ch,078h	; si2, 18 cuadros
	defb 032h,012h,00ch,078h	; re3, 18 cuadros
	defb 031h,012h,00ch,078h	; do#3, 18 cuadros
	defb 032h,012h,00ch,078h	; re3, 18 cuadros
	defb 02fh,024h,024h,078h	; si2, 36 cuadros
	defb 031h,024h,024h,078h	; do#3, 36 cuadros
	defb 0fdh,040h,002h,035h	; fin de compas
	defb 02fh,012h,00ch,078h	; si2, 18 cuadros
	defb 032h,012h,00ch,078h	; re3, 18 cuadros
	defb 031h,012h,00ch,078h	; do#3, 18 cuadros
	defb 032h,012h,00ch,078h	; re3, 18 cuadros
	defb 02fh,024h,024h,078h	; si2, 36 cuadros
	defb 031h,024h,024h,078h	; do#3, 36 cuadros
	defb 0fdh,04fh,001h,034h	; fin de compas
	defb 031h,012h,00ch,078h	; do#3, 18 cuadros
	defb 034h,012h,00ch,078h	; mi3, 18 cuadros
	defb 033h,012h,00ch,078h	; re#3, 18 cuadros
	defb 034h,012h,00ch,078h	; mi3, 18 cuadros
	defb 031h,024h,024h,078h	; do#3, 36 cuadros
	defb 036h,024h,024h,078h	; fa#3, 36 cuadros
	defb 0fdh,040h,012h,037h	; fin de compas
	defb 031h,012h,00ch,078h	; do#3, 18 cuadros
	defb 034h,012h,00ch,078h	; mi3, 18 cuadros
	defb 033h,012h,00ch,078h	; re#3, 18 cuadros
	defb 034h,012h,00ch,078h	; mi3, 18 cuadros
	defb 031h,024h,024h,078h	; do#3, 36 cuadros
	defb 033h,024h,024h,078h	; re#3, 36 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,04fh,001h,034h	; fin de compas
	defb 02fh,012h,008h,028h	; si2, 18 cuadros
	defb 02fh,012h,008h,028h	; si2, 18 cuadros
	defb 02fh,012h,008h,028h	; si2, 18 cuadros
	defb 031h,012h,008h,028h	; do#3, 18 cuadros
	defb 036h,009h,008h,078h	; fa#3, 9 cuadros
	defb 036h,009h,008h,078h	; fa#3, 9 cuadros
	defb 035h,012h,008h,078h	; fa3, 18 cuadros
	defb 036h,009h,008h,078h	; fa#3, 9 cuadros
	defb 036h,009h,008h,078h	; fa#3, 9 cuadros
	defb 035h,012h,008h,078h	; fa3, 18 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 02fh,012h,008h,028h	; si2, 18 cuadros
	defb 02fh,012h,008h,028h	; si2, 18 cuadros
	defb 032h,012h,008h,028h	; re3, 18 cuadros
	defb 031h,012h,008h,028h	; do#3, 18 cuadros
	defb 03ch,009h,008h,078h	; do4, 9 cuadros
	defb 03ch,009h,008h,078h	; do4, 9 cuadros
	defb 03bh,012h,008h,078h	; si3, 18 cuadros
	defb 03ch,009h,008h,078h	; do4, 9 cuadros
	defb 03ch,009h,008h,078h	; do4, 9 cuadros
	defb 03bh,012h,008h,078h	; si3, 18 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0e0h,000h,00eh,000h	; detras de la tercera pista: no se toca (de quien la escribio: no se usa)
	defb 0e2h,000h,007h,060h	; detras de la tercera pista: no se toca (articulacion 6)
	defb 0fch,000h,000h,000h	; detras de la tercera pista: no se toca (principio de repeticion)
	defb 03ch,0c0h,000h,000h	; detras de la tercera pista: no se toca (silencio, 192 cuadros)
	defb 0fbh,012h,000h,000h	; detras de la tercera pista: no se toca (repite: 18 veces en total)
	defb 0fdh,000h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 04ah,00ch,00bh,064h	; detras de la tercera pista: no se toca (re5, 12 cuadros)
	defb 04ah,00ch,00bh,064h	; detras de la tercera pista: no se toca (re5, 12 cuadros)
	defb 04dh,018h,016h,064h	; detras de la tercera pista: no se toca (fa5, 24 cuadros)
	defb 04ch,00ch,00bh,064h	; detras de la tercera pista: no se toca (mi5, 12 cuadros)
	defb 04ch,00ch,00bh,064h	; detras de la tercera pista: no se toca (mi5, 12 cuadros)
	defb 04dh,018h,016h,064h	; detras de la tercera pista: no se toca (fa5, 24 cuadros)
	defb 03ch,060h,000h,000h	; detras de la tercera pista: no se toca (silencio, 96 cuadros)
	defb 0fdh,000h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 04bh,00ch,00bh,064h	; detras de la tercera pista: no se toca (re#5, 12 cuadros)
	defb 04bh,00ch,00bh,064h	; detras de la tercera pista: no se toca (re#5, 12 cuadros)
	defb 04eh,018h,016h,064h	; detras de la tercera pista: no se toca (fa#5, 24 cuadros)
	defb 04dh,00ch,00bh,064h	; detras de la tercera pista: no se toca (fa5, 12 cuadros)
	defb 04dh,00ch,00bh,064h	; detras de la tercera pista: no se toca (fa5, 12 cuadros)
	defb 04eh,018h,016h,064h	; detras de la tercera pista: no se toca (fa#5, 24 cuadros)
	defb 03ch,060h,000h,000h	; detras de la tercera pista: no se toca (silencio, 96 cuadros)
	defb 0fdh,000h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0fch,000h,000h,000h	; detras de la tercera pista: no se toca (principio de repeticion)
	defb 03ch,0c0h,000h,000h	; detras de la tercera pista: no se toca (silencio, 192 cuadros)
	defb 0fbh,012h,000h,000h	; detras de la tercera pista: no se toca (repite: 18 veces en total)
	defb 0fdh,000h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 03eh,00ch,00bh,064h	; detras de la tercera pista: no se toca (re4, 12 cuadros)
	defb 03eh,00ch,00bh,064h	; detras de la tercera pista: no se toca (re4, 12 cuadros)
	defb 041h,018h,016h,064h	; detras de la tercera pista: no se toca (fa4, 24 cuadros)
	defb 040h,00ch,00bh,064h	; detras de la tercera pista: no se toca (mi4, 12 cuadros)
	defb 040h,00ch,00bh,064h	; detras de la tercera pista: no se toca (mi4, 12 cuadros)
	defb 041h,018h,016h,064h	; detras de la tercera pista: no se toca (fa4, 24 cuadros)
	defb 03ch,060h,000h,000h	; detras de la tercera pista: no se toca (silencio, 96 cuadros)
	defb 0fdh,000h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 03fh,00ch,00bh,064h	; detras de la tercera pista: no se toca (re#4, 12 cuadros)
	defb 03fh,00ch,00bh,064h	; detras de la tercera pista: no se toca (re#4, 12 cuadros)
	defb 042h,018h,016h,064h	; detras de la tercera pista: no se toca (fa#4, 24 cuadros)
	defb 041h,00ch,00bh,064h	; detras de la tercera pista: no se toca (fa4, 12 cuadros)
	defb 041h,00ch,00bh,064h	; detras de la tercera pista: no se toca (fa4, 12 cuadros)
	defb 042h,018h,016h,064h	; detras de la tercera pista: no se toca (fa#4, 24 cuadros)
	defb 03ch,060h,000h,000h	; detras de la tercera pista: no se toca (silencio, 96 cuadros)
	defb 0fdh,000h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 039h,00ch,008h,078h	; detras de la tercera pista: no se toca (la3, 12 cuadros)
	defb 038h,018h,008h,078h	; detras de la tercera pista: no se toca (sol#3, 24 cuadros)
	defb 0fdh,001h,000h,000h	; detras de la tercera pista: no se toca (fin de compas)

; ===== ULT22.MCP: la melodia 8. Titulo en el fichero: "ULT M22" =====
ult22:	; la cabecera, que el juego se salta
	defb 04dh,031h,055h,04ch,054h,020h,04dh,032h,032h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 030h,082h,004h,004h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,001h,005h,005h,009h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 06dh,065h,06ch,06fh,064h,079h,020h,062h,072h,061h,073h,073h,000h,000h,00dh,000h
	defb 06fh,062h,072h,069h,000h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 06fh,062h,072h,069h,020h,073h,075h,062h,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 062h,061h,073h,065h,000h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,000h,006h,0f2h,096h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 020h,000h,006h,0f2h,096h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 020h,000h,006h,0f2h,096h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 052h,048h,059h,054h,048h,04dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult22_pista_1:
	defb 0e0h,000h,002h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 0fah,000h,082h,000h	; tempo 130: no se usa
	defb 047h,01bh,018h,078h	; si4, 27 cuadros
	defb 047h,009h,010h,078h	; si4, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 047h,01bh,018h,078h	; si4, 27 cuadros
	defb 047h,009h,010h,078h	; si4, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 0fdh,04ah,07fh,081h	; fin de compas
	defb 047h,01bh,018h,078h	; si4, 27 cuadros
	defb 047h,009h,010h,078h	; si4, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 04ch,009h,010h,078h	; mi5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 0fdh,04ch,040h,091h	; fin de compas
	defb 047h,01bh,018h,078h	; si4, 27 cuadros
	defb 047h,009h,010h,078h	; si4, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 047h,01bh,018h,078h	; si4, 27 cuadros
	defb 047h,009h,010h,078h	; si4, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 0fdh,00fh,04dh,000h	; fin de compas
	defb 047h,01bh,018h,078h	; si4, 27 cuadros
	defb 047h,009h,010h,078h	; si4, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 04ch,009h,010h,078h	; mi5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 04ah,009h,010h,078h	; re5, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 047h,009h,010h,078h	; si4, 9 cuadros
	defb 0fdh,010h,04dh,002h	; fin de compas
	defb 046h,01bh,018h,078h	; la#4, 27 cuadros
	defb 046h,009h,010h,078h	; la#4, 9 cuadros
	defb 047h,009h,010h,078h	; si4, 9 cuadros
	defb 049h,009h,010h,078h	; do#5, 9 cuadros
	defb 046h,01bh,01ah,000h	; la#4, 27 cuadros
	defb 046h,009h,010h,064h	; la#4, 9 cuadros
	defb 047h,009h,010h,064h	; si4, 9 cuadros
	defb 049h,009h,010h,064h	; do#5, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 046h,01bh,018h,064h	; la#4, 27 cuadros
	defb 046h,009h,010h,064h	; la#4, 9 cuadros
	defb 047h,009h,010h,064h	; si4, 9 cuadros
	defb 049h,009h,010h,064h	; do#5, 9 cuadros
	defb 04eh,009h,010h,064h	; fa#5, 9 cuadros
	defb 04ch,009h,010h,064h	; mi5, 9 cuadros
	defb 04ah,009h,010h,064h	; re5, 9 cuadros
	defb 04ch,009h,010h,064h	; mi5, 9 cuadros
	defb 04ah,009h,010h,064h	; re5, 9 cuadros
	defb 049h,009h,010h,064h	; do#5, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 053h,01bh,018h,064h	; si5, 27 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 053h,01bh,018h,064h	; si5, 27 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 053h,01bh,018h,064h	; si5, 27 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 058h,009h,010h,064h	; mi6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 053h,01bh,018h,064h	; si5, 27 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 053h,01bh,018h,064h	; si5, 27 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 053h,01bh,018h,064h	; si5, 27 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 058h,009h,010h,064h	; mi6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 052h,01bh,018h,064h	; la#5, 27 cuadros
	defb 052h,009h,010h,064h	; la#5, 9 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 052h,01bh,018h,064h	; la#5, 27 cuadros
	defb 052h,009h,010h,064h	; la#5, 9 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 052h,01bh,018h,064h	; la#5, 27 cuadros
	defb 052h,009h,010h,064h	; la#5, 9 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 05ah,009h,010h,064h	; fa#6, 9 cuadros
	defb 058h,009h,010h,064h	; mi6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 058h,009h,010h,064h	; mi6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 053h,01bh,010h,064h	; si5, 27 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,064h	; re6, 9 cuadros
	defb 053h,01bh,010h,064h	; si5, 27 cuadros
	defb 053h,009h,010h,064h	; si5, 9 cuadros
	defb 055h,009h,010h,064h	; do#6, 9 cuadros
	defb 056h,009h,010h,040h	; re6, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 053h,06ch,010h,078h	; si5, 108 cuadros
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult22_pista_2:
	defb 0e0h,000h,003h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,060h	; articulacion 6
	defb 042h,06ch,0c0h,07fh	; fa#4, 108 cuadros
	defb 0fdh,068h,002h,0c0h	; fin de compas
	defb 042h,036h,060h,07fh	; fa#4, 54 cuadros
	defb 047h,036h,060h,07fh	; si4, 54 cuadros
	defb 0fdh,001h,0f9h,0f9h	; fin de compas
	defb 041h,06ch,0c0h,07fh	; fa4, 108 cuadros
	defb 0fdh,07fh,00fh,07fh	; fin de compas
	defb 041h,036h,060h,07fh	; fa4, 54 cuadros
	defb 047h,036h,060h,07fh	; si4, 54 cuadros
	defb 0fdh,001h,081h,07fh	; fin de compas
	defb 040h,06ch,0c0h,07fh	; mi4, 108 cuadros
	defb 0fdh,04ch,040h,04ah	; fin de compas
	defb 040h,036h,060h,07fh	; mi4, 54 cuadros
	defb 031h,036h,000h,07fh	; silencio, 54 cuadros
	defb 0fdh,091h,04ch,003h	; fin de compas
	defb 04eh,06ch,0c0h,07fh	; fa#5, 108 cuadros
	defb 0fdh,068h,002h,0c0h	; fin de compas
	defb 04eh,036h,060h,07fh	; fa#5, 54 cuadros
	defb 053h,036h,060h,07fh	; si5, 54 cuadros
	defb 0fdh,001h,0f9h,0f9h	; fin de compas
	defb 04dh,06ch,0c0h,07fh	; fa5, 108 cuadros
	defb 0fdh,07fh,00fh,07fh	; fin de compas
	defb 04dh,036h,060h,07fh	; fa5, 54 cuadros
	defb 053h,036h,060h,07fh	; si5, 54 cuadros
	defb 0fdh,001h,081h,07fh	; fin de compas
	defb 04ch,06ch,0c0h,07fh	; mi5, 108 cuadros
	defb 0fdh,04ch,040h,04ah	; fin de compas
	defb 04ch,036h,060h,07fh	; mi5, 54 cuadros
	defb 03dh,036h,000h,07fh	; silencio, 54 cuadros
	defb 0fdh,091h,04ch,003h	; fin de compas
	defb 02fh,01bh,018h,078h	; si2, 27 cuadros
	defb 02fh,009h,010h,078h	; si2, 9 cuadros
	defb 03dh,009h,010h,078h	; do#4, 9 cuadros
	defb 03eh,009h,010h,078h	; re4, 9 cuadros
	defb 02fh,01bh,018h,078h	; si2, 27 cuadros
	defb 03bh,009h,010h,078h	; si3, 9 cuadros
	defb 03dh,009h,010h,078h	; do#4, 9 cuadros
	defb 03eh,009h,010h,078h	; re4, 9 cuadros
	defb 0fdh,04ah,07fh,081h	; fin de compas
	defb 02fh,06ch,010h,078h	; si2, 108 cuadros
	defb 0fdh,001h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult22_pista_3:
	defb 03bh,01bh,018h,05ah	; si3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 03bh,01bh,018h,05ah	; si3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 0fdh,081h,03eh,01ch	; fin de compas
	defb 03bh,01bh,018h,05ah	; si3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 03bh,01bh,018h,05ah	; si3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 0fdh,044h,003h,015h	; fin de compas
	defb 037h,01bh,018h,05ah	; sol3, 27 cuadros
	defb 032h,01bh,018h,05ah	; re3, 27 cuadros
	defb 037h,01bh,018h,05ah	; sol3, 27 cuadros
	defb 032h,01bh,018h,05ah	; re3, 27 cuadros
	defb 0fdh,040h,011h,03ah	; fin de compas
	defb 037h,01bh,018h,05ah	; sol3, 27 cuadros
	defb 032h,01bh,018h,05ah	; re3, 27 cuadros
	defb 037h,01bh,018h,05ah	; sol3, 27 cuadros
	defb 032h,01bh,018h,05ah	; re3, 27 cuadros
	defb 0fdh,05eh,018h,035h	; fin de compas
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 031h,01bh,018h,05ah	; do#3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 031h,01bh,018h,05ah	; do#3, 27 cuadros
	defb 0fdh,040h,019h,039h	; fin de compas
	defb 036h,06ch,0beh,05ah	; fa#3, 108 cuadros
	defb 0fdh,056h,018h,045h	; fin de compas
	defb 03bh,01bh,018h,05ah	; si3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 03bh,01bh,018h,05ah	; si3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 0fdh,081h,03eh,01ch	; fin de compas
	defb 03bh,01bh,018h,05ah	; si3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 03bh,01bh,018h,05ah	; si3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 0fdh,044h,003h,015h	; fin de compas
	defb 037h,01bh,018h,05ah	; sol3, 27 cuadros
	defb 032h,01bh,018h,05ah	; re3, 27 cuadros
	defb 037h,01bh,018h,05ah	; sol3, 27 cuadros
	defb 032h,01bh,018h,05ah	; re3, 27 cuadros
	defb 0fdh,040h,011h,03ah	; fin de compas
	defb 037h,01bh,018h,05ah	; sol3, 27 cuadros
	defb 032h,01bh,018h,05ah	; re3, 27 cuadros
	defb 037h,01bh,018h,05ah	; sol3, 27 cuadros
	defb 032h,01bh,018h,05ah	; re3, 27 cuadros
	defb 0fdh,05eh,018h,035h	; fin de compas
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 031h,01bh,018h,05ah	; do#3, 27 cuadros
	defb 036h,01bh,018h,05ah	; fa#3, 27 cuadros
	defb 031h,01bh,018h,05ah	; do#3, 27 cuadros
	defb 0fdh,040h,019h,039h	; fin de compas
	defb 036h,036h,05ah,05ah	; fa#3, 54 cuadros
	defb 041h,003h,004h,05ah	; fa4, 3 cuadros
	defb 042h,018h,02ch,05ah	; fa#4, 24 cuadros
	defb 041h,003h,004h,05ah	; fa4, 3 cuadros
	defb 042h,018h,030h,05ah	; fa#4, 24 cuadros
	defb 0fdh,056h,018h,045h	; fin de compas
	defb 03bh,01bh,018h,064h	; si3, 27 cuadros
	defb 03bh,009h,010h,064h	; si3, 9 cuadros
	defb 031h,009h,010h,064h	; do#3, 9 cuadros
	defb 032h,009h,010h,064h	; re3, 9 cuadros
	defb 03bh,01bh,018h,064h	; si3, 27 cuadros
	defb 02fh,009h,010h,064h	; si2, 9 cuadros
	defb 031h,009h,010h,064h	; do#3, 9 cuadros
	defb 032h,009h,010h,064h	; re3, 9 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 03bh,06ch,010h,064h	; si3, 108 cuadros
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista

; ===== ULT23.MCP: la melodia 3. Titulo en el fichero: "ULT M23" =====
ult23:	; la cabecera, que el juego se salta
	defb 04dh,031h,055h,04ch,054h,020h,04dh,032h,033h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 030h,08ch,004h,004h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,001h,0ffh,0ffh,0ffh,0ffh,001h,001h,009h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 043h,048h,04fh,052h,044h,000h,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 043h,048h,04fh,052h,044h,020h,053h,055h,042h,000h,096h,0ffh,009h,000h,00dh,000h
	defb 04dh,045h,04ch,04fh,000h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 042h,041h,053h,053h,000h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 020h,000h,006h,0f2h,096h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 020h,000h,006h,0f2h,096h,0ffh,0dah,00ch,000h,0fbh,096h,0ffh,009h,000h,00dh,000h
	defb 052h,048h,059h,054h,048h,04dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult23_pista_1:
	defb 0e0h,000h,004h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,05eh	; articulacion 4
	defb 0fah,000h,08ch,000h	; tempo 140: no se usa
	defb 0fch,001h,001h,000h	; principio de repeticion
	defb 045h,00ch,00ch,078h	; la4, 12 cuadros
	defb 048h,00ch,00ch,078h	; do5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 045h,00ch,00ch,078h	; la4, 12 cuadros
	defb 048h,00ch,00ch,078h	; do5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 045h,00ch,00ch,078h	; la4, 12 cuadros
	defb 048h,00ch,00ch,078h	; do5, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,068h,00bh,048h	; fin de compas
	defb 0fch,001h,002h,000h	; principio de repeticion
	defb 047h,00ch,00ch,078h	; si4, 12 cuadros
	defb 04bh,00ch,00ch,078h	; re#5, 12 cuadros
	defb 04eh,00ch,00ch,078h	; fa#5, 12 cuadros
	defb 047h,00ch,00ch,078h	; si4, 12 cuadros
	defb 04bh,00ch,00ch,078h	; re#5, 12 cuadros
	defb 04eh,00ch,00ch,078h	; fa#5, 12 cuadros
	defb 047h,00ch,00ch,078h	; si4, 12 cuadros
	defb 04bh,00ch,00ch,078h	; re#5, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,068h,00ch,047h	; fin de compas
	defb 0fch,001h,003h,000h	; principio de repeticion
	defb 04ah,00ch,00ch,078h	; re5, 12 cuadros
	defb 04dh,00ch,00ch,078h	; fa5, 12 cuadros
	defb 051h,00ch,00ch,078h	; la5, 12 cuadros
	defb 04ah,00ch,00ch,078h	; re5, 12 cuadros
	defb 04dh,00ch,00ch,078h	; fa5, 12 cuadros
	defb 051h,00ch,00ch,078h	; la5, 12 cuadros
	defb 04ah,00ch,00ch,078h	; re5, 12 cuadros
	defb 04dh,00ch,00ch,078h	; fa5, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,081h,04bh,00eh	; fin de compas
	defb 0fch,001h,004h,000h	; principio de repeticion
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 050h,00ch,00ch,078h	; sol#5, 12 cuadros
	defb 053h,00ch,00ch,078h	; si5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 050h,00ch,00ch,078h	; sol#5, 12 cuadros
	defb 053h,00ch,00ch,078h	; si5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 050h,00ch,00ch,078h	; sol#5, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,081h,04ah,013h	; fin de compas
	defb 0fch,001h,005h,000h	; principio de repeticion
	defb 045h,00ch,00ch,078h	; la4, 12 cuadros
	defb 048h,00ch,00ch,078h	; do5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 045h,00ch,00ch,078h	; la4, 12 cuadros
	defb 048h,00ch,00ch,078h	; do5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 045h,00ch,00ch,078h	; la4, 12 cuadros
	defb 048h,00ch,00ch,078h	; do5, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,050h,056h,081h	; fin de compas
	defb 0fch,001h,006h,000h	; principio de repeticion
	defb 047h,00ch,00ch,078h	; si4, 12 cuadros
	defb 04bh,00ch,00ch,078h	; re#5, 12 cuadros
	defb 04eh,00ch,00ch,078h	; fa#5, 12 cuadros
	defb 047h,00ch,00ch,078h	; si4, 12 cuadros
	defb 04bh,00ch,00ch,078h	; re#5, 12 cuadros
	defb 04eh,00ch,00ch,078h	; fa#5, 12 cuadros
	defb 047h,00ch,00ch,078h	; si4, 12 cuadros
	defb 04bh,00ch,00ch,078h	; re#5, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,045h,05eh,081h	; fin de compas
	defb 0fch,001h,007h,000h	; principio de repeticion
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 050h,00ch,00ch,078h	; sol#5, 12 cuadros
	defb 053h,00ch,00ch,078h	; si5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 050h,00ch,00ch,078h	; sol#5, 12 cuadros
	defb 053h,00ch,00ch,078h	; si5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 050h,00ch,00ch,078h	; sol#5, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,04bh,056h,081h	; fin de compas
	defb 0fch,001h,008h,000h	; principio de repeticion
	defb 051h,00ch,00ch,078h	; la5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 048h,00ch,00ch,078h	; do5, 12 cuadros
	defb 051h,00ch,00ch,078h	; la5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 048h,00ch,00ch,078h	; do5, 12 cuadros
	defb 051h,00ch,00ch,078h	; la5, 12 cuadros
	defb 04ch,00ch,00ch,078h	; mi5, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,04eh,04fh,081h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult23_pista_2:
	defb 0e0h,000h,007h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,061h	; articulacion 7
	defb 045h,048h,090h,078h	; la4, 72 cuadros
	defb 047h,018h,030h,078h	; si4, 24 cuadros
	defb 0fdh,001h,095h,068h	; fin de compas
	defb 048h,030h,060h,078h	; do5, 48 cuadros
	defb 04ch,030h,060h,078h	; mi5, 48 cuadros
	defb 0fdh,085h,04bh,088h	; fin de compas
	defb 04bh,060h,0c0h,078h	; re#5, 96 cuadros
	defb 0fdh,047h,040h,095h	; fin de compas
	defb 047h,048h,090h,078h	; si4, 72 cuadros
	defb 047h,018h,000h,000h	; silencio, 24 cuadros
	defb 0fdh,04ah,056h,085h	; fin de compas
	defb 039h,00ch,018h,028h	; la3, 12 cuadros
	defb 03ch,00ch,018h,028h	; do4, 12 cuadros
	defb 03bh,00ch,018h,028h	; si3, 12 cuadros
	defb 03eh,00ch,018h,028h	; re4, 12 cuadros
	defb 03ch,00ch,018h,028h	; do4, 12 cuadros
	defb 040h,00ch,018h,028h	; mi4, 12 cuadros
	defb 03eh,00ch,018h,028h	; re4, 12 cuadros
	defb 041h,00ch,018h,028h	; fa4, 12 cuadros
	defb 0fdh,0f9h,0c0h,028h	; fin de compas
	defb 040h,00ch,018h,028h	; mi4, 12 cuadros
	defb 043h,00ch,018h,028h	; sol4, 12 cuadros
	defb 041h,00ch,018h,028h	; fa4, 12 cuadros
	defb 045h,00ch,018h,028h	; la4, 12 cuadros
	defb 043h,00ch,018h,028h	; sol4, 12 cuadros
	defb 047h,00ch,018h,028h	; si4, 12 cuadros
	defb 045h,00ch,018h,028h	; la4, 12 cuadros
	defb 048h,00ch,018h,028h	; do5, 12 cuadros
	defb 0fdh,004h,048h,000h	; fin de compas
	defb 047h,00ch,018h,028h	; si4, 12 cuadros
	defb 04ah,00ch,018h,028h	; re5, 12 cuadros
	defb 048h,00ch,018h,028h	; do5, 12 cuadros
	defb 04ch,00ch,018h,028h	; mi5, 12 cuadros
	defb 04ah,00ch,018h,028h	; re5, 12 cuadros
	defb 04dh,00ch,018h,028h	; fa5, 12 cuadros
	defb 04ch,00ch,018h,028h	; mi5, 12 cuadros
	defb 04fh,00ch,018h,028h	; sol5, 12 cuadros
	defb 0fdh,095h,04ch,001h	; fin de compas
	defb 04dh,00ch,018h,028h	; fa5, 12 cuadros
	defb 051h,00ch,018h,028h	; la5, 12 cuadros
	defb 04fh,00ch,018h,028h	; sol5, 12 cuadros
	defb 053h,00ch,018h,028h	; si5, 12 cuadros
	defb 051h,00ch,018h,028h	; la5, 12 cuadros
	defb 054h,00ch,018h,028h	; do6, 12 cuadros
	defb 053h,00ch,018h,028h	; si5, 12 cuadros
	defb 056h,00ch,018h,028h	; re6, 12 cuadros
	defb 0fdh,095h,002h,003h	; fin de compas
	defb 045h,048h,090h,078h	; la4, 72 cuadros
	defb 047h,018h,030h,078h	; si4, 24 cuadros
	defb 0fdh,051h,068h,085h	; fin de compas
	defb 048h,030h,063h,078h	; do5, 48 cuadros
	defb 04ch,030h,060h,078h	; mi5, 48 cuadros
	defb 0fdh,040h,072h,053h	; fin de compas
	defb 04bh,060h,0c0h,078h	; re#5, 96 cuadros
	defb 0fdh,095h,04ch,001h	; fin de compas
	defb 053h,048h,090h,078h	; si5, 72 cuadros
	defb 053h,018h,000h,000h	; silencio, 24 cuadros
	defb 0fdh,085h,04ah,012h	; fin de compas
	defb 0fch,001h,00dh,000h	; principio de repeticion
	defb 045h,00ch,000h,03ch	; silencio, 12 cuadros
	defb 047h,00ch,00ch,03ch	; si4, 12 cuadros
	defb 04ah,00ch,00ch,03ch	; re5, 12 cuadros
	defb 047h,00ch,00ch,03ch	; si4, 12 cuadros
	defb 04ch,00ch,00ch,03ch	; mi5, 12 cuadros
	defb 047h,00ch,00ch,03ch	; si4, 12 cuadros
	defb 04ah,00ch,00ch,03ch	; re5, 12 cuadros
	defb 047h,00ch,00ch,03ch	; si4, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0e0h,000h,004h,000h	; de quien la escribio: no se usa
	defb 0e2h,000h,007h,05eh	; articulacion 4
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0fch,000h,000h,000h	; principio de repeticion
	defb 05dh,00ch,00ch,078h	; la6, 12 cuadros
	defb 058h,00ch,00ch,078h	; mi6, 12 cuadros
	defb 054h,00ch,00ch,078h	; do6, 12 cuadros
	defb 05dh,00ch,00ch,078h	; la6, 12 cuadros
	defb 058h,00ch,00ch,078h	; mi6, 12 cuadros
	defb 054h,00ch,00ch,078h	; do6, 12 cuadros
	defb 05dh,00ch,00ch,078h	; la6, 12 cuadros
	defb 058h,00ch,00ch,078h	; mi6, 12 cuadros
	defb 0fbh,002h,000h,000h	; repite: 2 veces en total
	defb 0fdh,000h,000h,000h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
ult23_pista_3:
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 0fdh,001h,081h,040h	; fin de compas
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 0fdh,073h,001h,039h	; fin de compas
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 0fdh,02fh,040h,03bh	; fin de compas
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 0fdh,040h,001h,02fh	; fin de compas
	defb 032h,00ch,018h,078h	; re3, 12 cuadros
	defb 03eh,00ch,018h,078h	; re4, 12 cuadros
	defb 032h,00ch,018h,078h	; re3, 12 cuadros
	defb 03eh,00ch,018h,078h	; re4, 12 cuadros
	defb 032h,00ch,018h,078h	; re3, 12 cuadros
	defb 03eh,00ch,018h,078h	; re4, 12 cuadros
	defb 032h,00ch,018h,078h	; re3, 12 cuadros
	defb 03eh,00ch,018h,078h	; re4, 12 cuadros
	defb 0fdh,068h,017h,068h	; fin de compas
	defb 032h,00ch,018h,078h	; re3, 12 cuadros
	defb 03eh,00ch,018h,078h	; re4, 12 cuadros
	defb 032h,00ch,018h,078h	; re3, 12 cuadros
	defb 03eh,00ch,018h,078h	; re4, 12 cuadros
	defb 032h,00ch,018h,078h	; re3, 12 cuadros
	defb 03eh,00ch,018h,078h	; re4, 12 cuadros
	defb 032h,00ch,018h,078h	; re3, 12 cuadros
	defb 03eh,00ch,018h,078h	; re4, 12 cuadros
	defb 0fdh,000h,0f9h,03eh	; fin de compas
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 0fdh,068h,017h,068h	; fin de compas
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 038h,00ch,018h,07fh	; sol#3, 12 cuadros
	defb 03bh,00ch,018h,07fh	; si3, 12 cuadros
	defb 03eh,00ch,018h,07fh	; re4, 12 cuadros
	defb 040h,00ch,018h,07fh	; mi4, 12 cuadros
	defb 0fdh,068h,009h,032h	; fin de compas
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 0fdh,056h,006h,03eh	; fin de compas
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 0fdh,016h,091h,05eh	; fin de compas
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 0fdh,0f9h,001h,040h	; fin de compas
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 0fdh,003h,081h,040h	; fin de compas
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 0fdh,02fh,040h,03bh	; fin de compas
	defb 034h,00ch,018h,078h	; mi3, 12 cuadros
	defb 040h,00ch,018h,078h	; mi4, 12 cuadros
	defb 032h,00ch,018h,078h	; re3, 12 cuadros
	defb 03eh,00ch,018h,078h	; re4, 12 cuadros
	defb 030h,00ch,018h,078h	; do3, 12 cuadros
	defb 03ch,00ch,018h,078h	; do4, 12 cuadros
	defb 02fh,00ch,018h,078h	; si2, 12 cuadros
	defb 03bh,00ch,018h,078h	; si3, 12 cuadros
	defb 0fdh,040h,016h,040h	; fin de compas
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 0fdh,001h,081h,040h	; fin de compas
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 02dh,00ch,018h,078h	; la2, 12 cuadros
	defb 039h,00ch,018h,078h	; la3, 12 cuadros
	defb 0fdh,001h,081h,040h	; fin de compas
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 0feh,0feh,0feh,0feh	; fin de pista
	defb 04ch,018h,00ch,078h	; detras de la tercera pista: no se toca (mi5, 24 cuadros)

