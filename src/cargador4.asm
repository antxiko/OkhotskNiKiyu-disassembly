; El cargador de la cinta 4. Generado por tools/genera.py

	org 0e800h


; Pide la contrasena, pone el titulo y carga
empieza:
	call pide_la_contrasena	;e800
	push de	;e803
	call 0006ch	;e804   ; pantalla de texto de 40 columnas
	call 000cch	;e807   ; quita las teclas de funcion
	ld hl,0e92fh	;e80a   ; el titulo
	call escribe_hasta_el_cero	;e80d
	pop de	;e810
	call lee_la_cinta	;e811
	jr arranca_el_basic	;e814

; El segundo bloque de la cinta 4: aqui llega la escena 4 al acabar
carga_la_segunda:
	ld hl,0e9f2h	;e816   ; un cambio de linea
	call escribe_hasta_el_cero	;e819
	ld hl,0e976h	;e81c   ; cargando
	call escribe_hasta_el_cero	;e81f
	ld d,005h	;e822   ; la escena 5
	call lee_la_cinta	;e824

arranca_el_basic:
	ld a,0ffh	;e827   ; y que CTRL y STOP no lo paren
	ld (0fbb1h),a	;e829   ; que CTRL y STOP no paren el programa
	call reconoce_el_programa	;e82c
	ld de,(0f676h)	;e82f   ; donde empieza el programa
	call 04257h	;e833   ; la rutina del BASIC que enlaza las lineas
	ld hl,0e88eh	;e836   ; RUN, ya convertido
	ld de,0f55eh	;e839   ; donde el BASIC guarda lo que se escribe
	ld bc,00004h	;e83c   ; cuatro bytes
	ldir	;e83f
	ld hl,0f55eh	;e841   ; donde el BASIC guarda lo que se escribe
	jp 04601h	;e844   ; y que lo ejecute, como si se acabara de escribir

; Le dice al BASIC que hay un programa y donde acaba
reconoce_el_programa:
	ld hl,(0f676h)	;e847   ; donde empieza el programa BASIC
	ld (hl),001h	;e84a   ; el primer byte no puede ser cero
	push hl	;e84c
	call 04253h	;e84d   ; la rutina del BASIC que enlaza las lineas
	pop hl	;e850

busca_el_final:
	ld e,(hl)	;e851
	inc hl	;e852
	ld a,(hl)	;e853
	ld d,a	;e854
	inc hl	;e855
	ld (0f6c2h),hl	;e856   ; donde empiezan las variables
	ld (0f7b5h),hl	;e859   ; y otra vez
	push de	;e85c
	ld de,0000bh	;e85d   ; once mas
	add hl,de	;e860
	ld (0f6c4h),hl	;e861   ; donde empiezan las listas
	ld (0f6c6h),hl	;e864   ; y donde hay sitio libre
	pop de	;e867
	or e	;e868   ; la ultima linea lleva un cero
	ret z	;e869
	ex de,hl	;e86a
	jr busca_el_final	;e86b

; Sin ella no carga
pide_la_contrasena:
	call 0006fh	;e86d   ; pantalla de texto
	ld hl,0e9dbh	;e870   ; la palabra
	call escribe_hasta_el_cero	;e873
	call 000aeh	;e876   ; lo que se escriba, hasta INTRO
	jr c,pide_la_contrasena	;e879   ; ha apretado STOP: otra vez
	ld de,0e9f5h	;e87b   ; la buena, con uno de mas en cada letra
	inc hl	;e87e

compara_la_contrasena:
	ld a,(de)	;e87f
	or a	;e880   ; se ha acabado: es la buena
	jr z,contrasena_buena	;e881
	dec a	;e883   ; quita el uno de mas
	cp (hl)	;e884   ; no es la misma letra
	jr nz,pide_la_contrasena	;e885
	inc de	;e887
	inc hl	;e888
	jr compara_la_contrasena	;e889

contrasena_buena:
	ld d,004h	;e88b   ; que escena es
	ret	;e88d

; RUN, ya convertido
orden_run:
	defb 03ah,08ah,03ah,081h	;e88e

; Busca el bloque de la escena D y lo carga
lee_la_cinta:
	push de	;e892
	call 000e1h	;e893   ; la cabecera
	jr c,error_de_lectura	;e896
	pop de	;e898
	push de	;e899

busca_la_marca:
	ld b,010h	;e89a   ; dieciseis veces el numero de la escena

busca_la_marca_2:
	call lee_un_byte	;e89c
	cp d	;e89f   ; es otra escena: sigue
	jr nz,busca_la_marca	;e8a0
	djnz busca_la_marca_2	;e8a2
	ld hl,0e985h	;e8a4   ; SCENE#
	call escribe_hasta_el_cero	;e8a7
	ld a,030h	;e8aa
	add a,d	;e8ac   ; y su numero
	call 000a2h	;e8ad   ; escribe una letra
	call 000e7h	;e8b0   ; para el motor
	call 000e1h	;e8b3   ; la cabecera del bloque grande
	jr c,error_de_lectura	;e8b6
	pop de	;e8b8
	ld a,d	;e8b9
	ld (0e9fdh),a	;e8ba   ; relleno y restos

otra_vez_la_marca:
	ld b,010h	;e8bd   ; otras dieciseis veces

otra_vez_la_marca_2:
	call lee_un_byte	;e8bf
	cp d	;e8c2   ; tiene que ser la misma
	jr nz,otra_vez_la_marca	;e8c3
	djnz otra_vez_la_marca_2	;e8c5
	call lee_un_byte	;e8c7
	ld l,a	;e8ca   ; adonde va
	call lee_un_byte	;e8cb
	ld h,a	;e8ce   ; byte alto
	call lee_un_byte	;e8cf
	ld e,a	;e8d2   ; y hasta donde
	call lee_un_byte	;e8d3
	ld d,a	;e8d6   ; byte alto
	inc de	;e8d7

un_trozo:
	ld b,000h	;e8d8   ; 256 bytes
	ld c,b	;e8da   ; y su suma

un_byte_del_trozo:
	call lee_un_byte	;e8db
	ld (hl),a	;e8de
	cpl	;e8df   ; se suman tal como van en la cinta
	add a,c	;e8e0
	ld c,a	;e8e1
	inc hl	;e8e2
	djnz un_byte_del_trozo	;e8e3
	call lee_un_byte	;e8e5
	cp c	;e8e8   ; la suma tiene que salir
	jr nz,error_de_lectura	;e8e9
	push hl	;e8eb
	or a	;e8ec
	sbc hl,de	;e8ed   ; no ha acabado
	pop hl	;e8ef
	jr c,un_trozo	;e8f0
	jp 000e7h	;e8f2   ; para la cinta

; Lee un byte y le da la vuelta a los bits
lee_un_byte:
	push bc	;e8f5
	push de	;e8f6
	push hl	;e8f7
	call 000e4h	;e8f8   ; de la cinta
	pop hl	;e8fb
	pop de	;e8fc
	pop bc	;e8fd
	cpl	;e8fe   ; en la cinta va al reves
	jr c,error_de_lectura	;e8ff   ; la cinta ha fallado
	ret	;e901

error_de_lectura:
	call 000e7h	;e902   ; para el motor
	ld a,(0e9fdh)	;e905   ; relleno y restos
	cp 005h	;e908   ; la segunda parte: antes, pantalla de texto
	call z,0006ch	;e90a
	ld hl,0e98ch	;e90d   ; no se ha podido leer
	call escribe_hasta_el_cero	;e910
	ld a,(0e9fdh)	;e913   ; relleno y restos
	cp 004h	;e916   ; con la primera no hay arreglo

se_queda_aqui:
	jr z,se_queda_aqui	;e918
	ld hl,0e9a9h	;e91a   ; con la segunda se puede rebobinar
	call escribe_hasta_el_cero	;e91d
	call 0009fh	;e920   ; una tecla, y otra vez
	jp carga_la_segunda	;e923

; Escribe un texto
escribe_hasta_el_cero:
	ld a,(hl)	;e926
	or a	;e927   ; un cero lo acaba
	ret z	;e928
	call 000a2h	;e929   ; escribe una letra
	inc hl	;e92c
	jr escribe_hasta_el_cero	;e92d

; El titulo
texto_e92f:
	defb 04ch,04fh,047h,020h,049h,04eh,020h,053h,04fh,046h,054h,020h,050h,052h,045h,053h	;e92f
	defb 045h,04eh,054h,053h,00dh,00ah,048h,04fh,04bh,04bh,041h,049h,044h,04fh,020h,052h	;e93f
	defb 045h,04eh,053h,041h,020h,053h,041h,054h,053h,055h,04ah,049h,04eh,00dh,00ah,02ah	;e94f
	defb 02ah,020h,04fh,048h,04fh,054h,053h,055h,04bh,055h,020h,04eh,049h,020h,04bh,049h	;e95f
	defb 059h,055h,020h,02ah,02ah,00dh,00ah,00dh,00ah,04eh,04fh,057h,020h,04ch,04fh,041h	;e96f
	defb 044h,049h,04eh,047h,03ah,000h	;e97f

; El nombre de la escena
texto_e985:
	defb 053h,043h,045h,04eh,045h,023h,000h	;e985

; No se ha podido leer
texto_e98c:
	defb 00dh,00ah,00dh,00ah,053h,04fh,052h,052h,059h,02eh,02eh,020h,054h,041h,050h,045h	;e98c
	defb 020h,052h,045h,041h,044h,020h,045h,052h,052h,04fh,052h,021h,000h	;e99c

; Que se puede repetir
texto_e9a9:
	defb 00dh,00ah,00dh,00ah,054h,052h,059h,020h,041h,047h,041h,049h,04eh,020h,050h,04ch	;e9a9
	defb 045h,041h,053h,045h,021h,00dh,00ah,00dh,00ah,053h,054h,052h,049h,04bh,045h,020h	;e9b9
	defb 041h,020h,04bh,045h,059h,020h,057h,048h,045h,04eh,020h,052h,045h,041h,044h,059h	;e9c9
	defb 02eh,000h	;e9d9

; Pide la contrasena
texto_contrasena:
	defb 0cah,0dfh,0bdh,0dch,0b0h,0c4h,0deh,086h,020h,0e6h,08dh,093h,0f8h,08eh,098h,09ch	;e9db
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,00dh,00ah,000h	;e9eb

; La contrasena, con uno de mas en cada letra: わたしはまりも
contrasena:
	defb 0fdh,0e1h,09dh,0ebh,0f0h,0f9h,0f4h,000h	;e9f5

; Relleno y restos
resto_e9fd:
	defb 000h	;e9fd

; Relleno y restos
resto_e9fe:
	defb 047h,080h	;e9fe
