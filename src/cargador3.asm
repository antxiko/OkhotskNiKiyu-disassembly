; El cargador de la cinta 3. Generado por tools/genera.py

	org 0e800h


; Pide la contrasena, pone el titulo y carga
empieza:
	call pide_la_contrasena	;e800
	push de	;e803
	call 0006ch	;e804   ; pantalla de texto de 40 columnas
	call 000cch	;e807   ; quita las teclas de funcion
	ld hl,0e8f9h	;e80a   ; el titulo
	call escribe_hasta_el_cero	;e80d
	pop de	;e810
	call lee_la_cinta	;e811

arranca_el_basic:
	ld a,0ffh	;e814   ; y que CTRL y STOP no lo paren
	ld (0fbb1h),a	;e816   ; que CTRL y STOP no paren el programa
	call reconoce_el_programa	;e819
	ld de,(0f676h)	;e81c   ; donde empieza el programa
	call 04257h	;e820   ; la rutina del BASIC que enlaza las lineas
	ld hl,0e87bh	;e823   ; RUN, ya convertido
	ld de,0f55eh	;e826   ; donde el BASIC guarda lo que se escribe
	ld bc,00004h	;e829   ; cuatro bytes
	ldir	;e82c
	ld hl,0f55eh	;e82e   ; donde el BASIC guarda lo que se escribe
	jp 04601h	;e831   ; y que lo ejecute, como si se acabara de escribir

; Le dice al BASIC que hay un programa y donde acaba
reconoce_el_programa:
	ld hl,(0f676h)	;e834   ; donde empieza el programa BASIC
	ld (hl),001h	;e837   ; el primer byte no puede ser cero
	push hl	;e839
	call 04253h	;e83a   ; la rutina del BASIC que enlaza las lineas
	pop hl	;e83d

busca_el_final:
	ld e,(hl)	;e83e
	inc hl	;e83f
	ld a,(hl)	;e840
	ld d,a	;e841
	inc hl	;e842
	ld (0f6c2h),hl	;e843   ; donde empiezan las variables
	ld (0f7b5h),hl	;e846   ; y otra vez
	push de	;e849
	ld de,0000bh	;e84a   ; once mas
	add hl,de	;e84d
	ld (0f6c4h),hl	;e84e   ; donde empiezan las listas
	ld (0f6c6h),hl	;e851   ; y donde hay sitio libre
	pop de	;e854
	or e	;e855   ; la ultima linea lleva un cero
	ret z	;e856
	ex de,hl	;e857
	jr busca_el_final	;e858

; Sin ella no carga
pide_la_contrasena:
	call 0006fh	;e85a   ; pantalla de texto
	ld hl,0e974h	;e85d   ; la palabra
	call escribe_hasta_el_cero	;e860
	call 000aeh	;e863   ; lo que se escriba, hasta INTRO
	jr c,pide_la_contrasena	;e866   ; ha apretado STOP: otra vez
	ld de,0e98eh	;e868   ; la buena, con uno de mas en cada letra
	inc hl	;e86b

compara_la_contrasena:
	ld a,(de)	;e86c
	or a	;e86d   ; se ha acabado: es la buena
	jr z,L_E878	;e86e
	dec a	;e870   ; quita el uno de mas
	cp (hl)	;e871   ; no es la misma letra
	jr nz,pide_la_contrasena	;e872
	inc de	;e874
	inc hl	;e875
	jr compara_la_contrasena	;e876

L_E878:
	ld d,003h	;e878
	ret	;e87a

; RUN, ya convertido
orden_run:
	defb 03ah,08ah,03ah,081h	;e87b

; Busca el bloque de la escena D y lo carga
lee_la_cinta:
	push de	;e87f
	call 000e1h	;e880   ; la cabecera
	jr c,error_de_lectura	;e883
	pop de	;e885
	push de	;e886

busca_la_marca:
	ld b,010h	;e887   ; dieciseis veces el numero de la escena

busca_la_marca_2:
	call lee_un_byte	;e889
	cp d	;e88c   ; es otra escena: sigue
	jr nz,busca_la_marca	;e88d
	djnz busca_la_marca_2	;e88f
	ld hl,0e94fh	;e891   ; SCENE#
	call escribe_hasta_el_cero	;e894
	call 000e7h	;e897   ; para el motor
	call 000e1h	;e89a   ; la cabecera del bloque grande
	jr c,error_de_lectura	;e89d
	pop de	;e89f

otra_vez_la_marca:
	ld b,010h	;e8a0   ; otras dieciseis veces

otra_vez_la_marca_2:
	call lee_un_byte	;e8a2
	cp d	;e8a5   ; tiene que ser la misma
	jr nz,otra_vez_la_marca	;e8a6
	djnz otra_vez_la_marca_2	;e8a8
	call lee_un_byte	;e8aa
	ld l,a	;e8ad   ; adonde va
	call lee_un_byte	;e8ae
	ld h,a	;e8b1   ; byte alto
	call lee_un_byte	;e8b2
	ld e,a	;e8b5   ; y hasta donde
	call lee_un_byte	;e8b6
	ld d,a	;e8b9   ; byte alto
	inc de	;e8ba

un_trozo:
	ld b,000h	;e8bb   ; 256 bytes
	ld c,b	;e8bd   ; y su suma

un_byte_del_trozo:
	call lee_un_byte	;e8be
	ld (hl),a	;e8c1
	cpl	;e8c2   ; se suman tal como van en la cinta
	add a,c	;e8c3
	ld c,a	;e8c4
	inc hl	;e8c5
	djnz un_byte_del_trozo	;e8c6
	call lee_un_byte	;e8c8
	cp c	;e8cb   ; la suma tiene que salir
	jr nz,error_de_lectura	;e8cc
	push hl	;e8ce
	or a	;e8cf
	sbc hl,de	;e8d0   ; no ha acabado
	pop hl	;e8d2
	jr c,un_trozo	;e8d3
	jp 000e7h	;e8d5   ; para la cinta

; Lee un byte y le da la vuelta a los bits
lee_un_byte:
	push bc	;e8d8
	push de	;e8d9
	push hl	;e8da
	call 000e4h	;e8db   ; de la cinta
	pop hl	;e8de
	pop de	;e8df
	pop bc	;e8e0
	cpl	;e8e1   ; en la cinta va al reves
	jr c,error_de_lectura	;e8e2   ; la cinta ha fallado
	ret	;e8e4

error_de_lectura:
	call 000e7h	;e8e5   ; para el motor
	ld hl,0e957h	;e8e8   ; no se ha podido leer
	call escribe_hasta_el_cero	;e8eb

L_E8EE:
	jr L_E8EE	;e8ee

; Escribe un texto
escribe_hasta_el_cero:
	ld a,(hl)	;e8f0
	or a	;e8f1   ; un cero lo acaba
	ret z	;e8f2
	call 000a2h	;e8f3   ; escribe una letra
	inc hl	;e8f6
	jr escribe_hasta_el_cero	;e8f7

; El titulo
texto_e8f9:
	defb 04ch,04fh,047h,020h,049h,04eh,020h,053h,04fh,046h,054h,020h,050h,052h,045h,053h	;e8f9
	defb 045h,04eh,054h,053h,00dh,00ah,048h,04fh,04bh,04bh,041h,049h,044h,04fh,020h,052h	;e909
	defb 045h,04eh,053h,041h,020h,053h,041h,054h,053h,055h,04ah,049h,04eh,00dh,00ah,02ah	;e919
	defb 02ah,020h,04fh,048h,04fh,054h,053h,055h,04bh,055h,020h,04eh,049h,020h,04bh,049h	;e929
	defb 059h,055h,020h,02ah,02ah,00dh,00ah,00dh,00ah,04eh,04fh,057h,020h,04ch,04fh,041h	;e939
	defb 044h,049h,04eh,047h,03ah,000h	;e949

; El nombre de la escena
texto_e94f:
	defb 053h,043h,045h,04eh,045h,023h,033h,000h	;e94f

; No se ha podido leer
texto_e957:
	defb 00dh,00ah,00dh,00ah,053h,04fh,052h,052h,059h,02eh,02eh,020h,054h,041h,050h,045h	;e957
	defb 020h,052h,045h,041h,044h,020h,045h,052h,052h,04fh,052h,021h,000h	;e967

; Pide la contrasena
texto_contrasena:
	defb 0cah,0dfh,0bdh,0dch,0b0h,0c4h,0deh,086h,020h,0e6h,08dh,093h,0f8h,08eh,098h,09ch	;e974
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,00dh,00ah,000h	;e984

; La contrasena, con uno de mas en cada letra: きりのましゅうこ
contrasena:
	defb 098h,0f9h,0eah,0f0h,09dh,08eh,094h,09bh,000h	;e98e

; Relleno y restos
resto_e997:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e997
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9a7
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9b7
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9c7
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9d7
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9e7
	defb 000h,000h,000h,000h,000h,000h,000h,000h	;e9f7

; Relleno y restos
resto_e9ff:
	defb 010h	;e9ff
