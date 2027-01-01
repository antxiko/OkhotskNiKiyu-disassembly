; El cargador de la cinta 1. Generado por tools/genera.py

	org 0e800h


L_E800:
	call 0006ch	;e800   ; pantalla de texto de 40 columnas
	call 000cch	;e803   ; quita las teclas de funcion
	ld hl,0e8d5h	;e806   ; el titulo
	call escribe_hasta_el_cero	;e809
	ld d,001h	;e80c
	call lee_la_cinta	;e80e

arranca_el_basic:
	ld a,0ffh	;e811   ; y que CTRL y STOP no lo paren
	ld (0fbb1h),a	;e813   ; que CTRL y STOP no paren el programa
	call reconoce_el_programa	;e816
	ld de,(0f676h)	;e819   ; donde empieza el programa
	call 04257h	;e81d   ; la rutina del BASIC que enlaza las lineas
	ld hl,0e857h	;e820   ; RUN, ya convertido
	ld de,0f55eh	;e823   ; donde el BASIC guarda lo que se escribe
	ld bc,00004h	;e826   ; cuatro bytes
	ldir	;e829
	ld hl,0f55eh	;e82b   ; donde el BASIC guarda lo que se escribe
	jp 04601h	;e82e   ; y que lo ejecute, como si se acabara de escribir

; Le dice al BASIC que hay un programa y donde acaba
reconoce_el_programa:
	ld hl,(0f676h)	;e831   ; donde empieza el programa BASIC
	ld (hl),001h	;e834   ; el primer byte no puede ser cero
	push hl	;e836
	call 04253h	;e837   ; la rutina del BASIC que enlaza las lineas
	pop hl	;e83a

busca_el_final:
	ld e,(hl)	;e83b
	inc hl	;e83c
	ld a,(hl)	;e83d
	ld d,a	;e83e
	inc hl	;e83f
	ld (0f6c2h),hl	;e840   ; donde empiezan las variables
	ld (0f7b5h),hl	;e843   ; y otra vez
	push de	;e846
	ld de,0000bh	;e847   ; once mas
	add hl,de	;e84a
	ld (0f6c4h),hl	;e84b   ; donde empiezan las listas
	ld (0f6c6h),hl	;e84e   ; y donde hay sitio libre
	pop de	;e851
	or e	;e852   ; la ultima linea lleva un cero
	ret z	;e853
	ex de,hl	;e854
	jr busca_el_final	;e855

; RUN, ya convertido
orden_run:
	defb 03ah,08ah,03ah,081h	;e857

; Busca el bloque de la escena D y lo carga
lee_la_cinta:
	push de	;e85b
	call 000e1h	;e85c   ; la cabecera
	jr c,error_de_lectura	;e85f
	pop de	;e861
	push de	;e862

busca_la_marca:
	ld b,010h	;e863   ; dieciseis veces el numero de la escena

busca_la_marca_2:
	call lee_un_byte	;e865
	cp d	;e868   ; es otra escena: sigue
	jr nz,busca_la_marca	;e869
	djnz busca_la_marca_2	;e86b
	ld hl,0e92bh	;e86d   ; SCENE#
	call escribe_hasta_el_cero	;e870
	call 000e7h	;e873   ; para el motor
	call 000e1h	;e876   ; la cabecera del bloque grande
	jr c,error_de_lectura	;e879
	pop de	;e87b

otra_vez_la_marca:
	ld b,010h	;e87c   ; otras dieciseis veces

otra_vez_la_marca_2:
	call lee_un_byte	;e87e
	cp d	;e881   ; tiene que ser la misma
	jr nz,otra_vez_la_marca	;e882
	djnz otra_vez_la_marca_2	;e884
	call lee_un_byte	;e886
	ld l,a	;e889   ; adonde va
	call lee_un_byte	;e88a
	ld h,a	;e88d   ; byte alto
	call lee_un_byte	;e88e
	ld e,a	;e891   ; y hasta donde
	call lee_un_byte	;e892
	ld d,a	;e895   ; byte alto
	inc de	;e896

un_trozo:
	ld b,000h	;e897   ; 256 bytes
	ld c,b	;e899   ; y su suma

un_byte_del_trozo:
	call lee_un_byte	;e89a
	ld (hl),a	;e89d
	cpl	;e89e   ; se suman tal como van en la cinta
	add a,c	;e89f
	ld c,a	;e8a0
	inc hl	;e8a1
	djnz un_byte_del_trozo	;e8a2
	call lee_un_byte	;e8a4
	cp c	;e8a7   ; la suma tiene que salir
	jr nz,error_de_lectura	;e8a8
	push hl	;e8aa
	or a	;e8ab
	sbc hl,de	;e8ac   ; no ha acabado
	pop hl	;e8ae
	jr c,un_trozo	;e8af
	jp 000e7h	;e8b1   ; para la cinta

; Lee un byte y le da la vuelta a los bits
lee_un_byte:
	push bc	;e8b4
	push de	;e8b5
	push hl	;e8b6
	call 000e4h	;e8b7   ; de la cinta
	pop hl	;e8ba
	pop de	;e8bb
	pop bc	;e8bc
	cpl	;e8bd   ; en la cinta va al reves
	jr c,error_de_lectura	;e8be   ; la cinta ha fallado
	ret	;e8c0

error_de_lectura:
	call 000e7h	;e8c1   ; para el motor
	ld hl,0e933h	;e8c4   ; no se ha podido leer
	call escribe_hasta_el_cero	;e8c7

L_E8CA:
	jr L_E8CA	;e8ca

; Escribe un texto
escribe_hasta_el_cero:
	ld a,(hl)	;e8cc
	or a	;e8cd   ; un cero lo acaba
	ret z	;e8ce
	call 000a2h	;e8cf   ; escribe una letra
	inc hl	;e8d2
	jr escribe_hasta_el_cero	;e8d3

; El titulo
texto_e8d5:
	defb 04ch,04fh,047h,020h,049h,04eh,020h,053h,04fh,046h,054h,020h,050h,052h,045h,053h	;e8d5
	defb 045h,04eh,054h,053h,00dh,00ah,048h,04fh,04bh,04bh,041h,049h,044h,04fh,020h,052h	;e8e5
	defb 045h,04eh,053h,041h,020h,053h,041h,054h,053h,055h,04ah,049h,04eh,00dh,00ah,02ah	;e8f5
	defb 02ah,020h,04fh,048h,04fh,054h,053h,055h,04bh,055h,020h,04eh,049h,020h,04bh,049h	;e905
	defb 059h,055h,020h,02ah,02ah,00dh,00ah,00dh,00ah,04eh,04fh,057h,020h,04ch,04fh,041h	;e915
	defb 044h,049h,04eh,047h,03ah,000h	;e925

; El nombre de la escena
texto_e92b:
	defb 053h,043h,045h,04eh,045h,023h,031h,000h	;e92b

; No se ha podido leer
texto_e933:
	defb 00dh,00ah,00dh,00ah,053h,04fh,052h,052h,059h,02eh,02eh,020h,054h,041h,050h,045h	;e933
	defb 020h,052h,045h,041h,044h,020h,045h,052h,052h,04fh,052h,021h,000h	;e943

; Relleno y restos
resto_e950:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e950
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e960
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e970
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e980
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e990
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9a0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9c0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e9f0
