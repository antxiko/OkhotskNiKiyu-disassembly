; ==========================================================================
; Okhotsk ni Kiyu (ASCII, 1985) - escena1
; Generado por tools/genera.py. Da los 26.624 bytes que carga la cinta, de 8000h a E7FFh.
; ==========================================================================

	org 08000h

	defb 000h	;8000   asi empieza siempre un programa BASIC

; ===== EL PROGRAMA BASIC: 361 lineas. En limpio, src/escena1.lst =====

; ===== EL ARRANQUE =====
; La orden con la que el autor lo grababa: act1msx.bas
	defw 08019h,0	;8001   0
	defb 03ah,08fh,0e6h,073h,061h,076h,065h,022h,061h,063h,074h,031h,06dh,073h,078h,02eh	;8005   'save"act1msx.bas
	defb 062h,061h,073h,000h	;8015
; Reserva la memoria desde A900h para los mensajes, el codigo y los dibujos; casi todo son enteros
	defw 0802bh,1	;8019   1
	defb 092h,00fh,064h,02ch,00ch,0ffh,0a8h,03ah,0ach,020h,041h,0f2h,05ah,000h	;801d   CLEAR100,&HA8FF:DEFINT A-Z
; Quitado: lo que impediria parar el programa con CTRL y STOP
	defw 0805ch,2	;802b   2
	defb 03ah,08fh,0e6h,04fh,04eh,020h,053h,054h,04fh,050h,020h,047h,04fh,053h,055h,042h	;802f   'ON STOP GOSUB 10000:STOP ON:POKE &HFBB1,0
	defb 020h,031h,030h,030h,030h,030h,03ah,053h,054h,04fh,050h,020h,04fh,04eh,03ah,050h	;803f
	defb 04fh,04bh,045h,020h,026h,048h,046h,042h,042h,031h,02ch,030h,000h	;804f
; Las teclas de funcion, vacias
	defw 08070h,5	;805c   5
	defb 082h,049h,0efh,012h,0d9h,00fh,00ah,03ah,0cch,049h,02ch,022h,022h,03ah,083h,000h	;8060   FORI=1TO10:KEYI,"":NEXT
; Los verbos, las cosas que se pueden nombrar, y los que salen en cada menu
	defw 08091h,40	;8070   40
	defb 086h,056h,024h,028h,00fh,00ah,029h,02ch,04fh,024h,028h,00fh,028h,029h,02ch,056h	;8074   DIMV$(10),O$(40),VS(10),OS(10)
	defb 053h,028h,00fh,00ah,029h,02ch,04fh,053h,028h,00fh,00ah,029h,000h	;8084
; Las tres rutinas en codigo maquina: el mensaje numero N, un texto, y un dibujo
	defw 0809eh,41	;8091   41
	defb 097h,020h,0ddh,011h,0efh,00ch,0c0h,0bah,000h	;8095   DEF USR0=&HBAC0
; Las tres rutinas en codigo maquina: el mensaje numero N, un texto, y un dibujo
	defw 080abh,42	;809e   42
	defb 097h,020h,0ddh,012h,0efh,00ch,0c3h,0bah,000h	;80a2   DEF USR1=&HBAC3
; Las tres rutinas en codigo maquina: el mensaje numero N, un texto, y un dibujo
	defw 080b8h,43	;80ab   43
	defb 097h,020h,0ddh,013h,0efh,00ch,0c6h,0bah,000h	;80af   DEF USR2=&HBAC6
; Y una de la BIOS: olvida las teclas ya pulsadas
	defw 080d0h,44	;80b8   44
	defb 097h,020h,0ddh,014h,0efh,00ch,056h,001h,020h,03ah,03ah,08fh,0e6h,04bh,049h,04ch	;80bc   DEF USR3=&H156 :'KILBUF
	defb 042h,055h,046h,000h	;80cc
; Pantalla de texto
	defw 080e7h,130	;80d0   130
	defb 0c5h,012h,03ah,0a0h,020h,00fh,020h,03ah,0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;80d4   SCREEN1:WIDTH 32:COLOR15,1,1:CLS:
	defb 09fh,03ah,000h	;80e4
; La introduccion: ha aparecido un cadaver en el puerto de Tokio, y alli van el jefe y su ayudante Kuroki
	defw 0810fh,140	;80e7   140
	defb 0d8h,020h,011h,02ch,015h,03ah,091h,022h,020h,020h,020h,020h,020h,03ch,03ch,020h	;80eb   LOCATE 0,4:PRINT"     << LOG IN  PRESENTS >>
	defb 04ch,04fh,047h,020h,049h,04eh,020h,020h,050h,052h,045h,053h,045h,04eh,054h,053h	;80fb
	defb 020h,03eh,03eh,000h	;810b
; La introduccion: ha aparecido un cadaver en el puerto de Tokio, y alli van el jefe y su ayudante Kuroki
	defw 08138h,150	;810f   150
	defb 091h,03ah,091h,03ah,091h,022h,020h,020h,0a2h,0e4h,093h,097h,08eh,093h,0fch,0fdh	;8113   PRINT:PRINT:PRINT"  「とうきょうわん・はるみ ふとうに おとこの したいが
	defb 0a5h,0eah,0f9h,0f0h,020h,0ech,0e4h,093h,0e6h,020h,095h,0e4h,09ah,0e9h,020h,09ch	;8123
	defb 0e0h,092h,096h,0deh,000h	;8133
; La introduccion: ha aparecido un cadaver en el puerto de Tokio, y alli van el jefe y su ayudante Kuroki
	defw 0815ch,160	;8138   160
	defb 091h,03ah,091h,022h,020h,020h,020h,020h,091h,096h,0deh,08fh,0e0h,021h,0a3h,0e4h	;813c   PRINT:PRINT"    あがった!」との しらせを うけた あなたは
	defb 0e9h,020h,09ch,0f7h,09eh,086h,020h,093h,099h,0e0h,020h,091h,0e5h,0e0h,0eah,000h	;814c
; La introduccion: ha aparecido un cadaver en el puerto de Tokio, y alli van el jefe y su ayudante Kuroki
	defw 0817bh,170	;815c   170
	defb 091h,03ah,091h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0ech,0deh	;8160   PRINT:PRINT"          ぶかの クロキを つれ
	defb 096h,0e9h,020h,0b8h,0dbh,0b7h,086h,020h,0e2h,0fah,000h	;8170
; La introduccion: ha aparecido un cadaver en el puerto de Tokio, y alli van el jefe y su ayudante Kuroki
	defw 0819fh,180	;817b   180
	defb 091h,03ah,091h,022h,020h,020h,020h,020h,020h,09bh,08fh,09fh,098h,020h,099h,0deh	;817f   PRINT:PRINT"     さっそく げんばに かけつけたのだった
	defb 0fdh,0eah,0deh,0e6h,020h,096h,099h,0e2h,099h,0e0h,0e9h,0e0h,0deh,08fh,0e0h,000h	;818f
; La introduccion: ha aparecido un cadaver en el puerto de Tokio, y alli van el jefe y su ayudante Kuroki
	defw 081cch,190	;819f   190
	defb 091h,03ah,091h,03ah,091h,022h,020h,020h,020h,020h,020h,05bh,050h,052h,045h,053h	;81a3   PRINT:PRINT:PRINT"     [PRESS SPACE TO BEGIN]";:GOSUB3780
	defb 053h,020h,053h,050h,041h,043h,045h,020h,054h,04fh,020h,042h,045h,047h,049h,04eh	;81b3
	defb 05dh,022h,03bh,03ah,08dh,00dh,052h,09fh,000h	;81c3
; El principio de la partida
	defw 081d9h,270	;81cc   270
	defb 08fh,02dh,02dh,02dh,049h,04eh,049h,054h,000h	;81d0   REM---INIT
; La pantalla de dibujos, y un canal para escribir en ella
	defw 08200h,280	;81d9   280
	defb 0c5h,020h,013h,03ah,0bdh,020h,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,03ah,0b0h	;81dd   SCREEN 2:COLOR 15,1,1:CLS:OPEN "GRP:" FOR OUTPUT AS #1
	defb 020h,022h,047h,052h,050h,03ah,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h	;81ed
	defb 023h,012h,000h	;81fd
; Los cuarenta nombres de cosas
	defw 0821ah,290	;8200   290
	defb 08ch,00eh,028h,00fh,03ah,082h,049h,0efh,012h,0d9h,00fh,028h,03ah,087h,04fh,024h	;8204   RESTORE3880:FORI=1TO40:READO$(I):NEXT
	defb 028h,049h,029h,03ah,083h,000h	;8214
; Los diez verbos. Se empieza en la escena 1
	defw 08234h,300	;821a   300
	defb 082h,049h,0efh,012h,0d9h,00fh,00ah,03ah,087h,056h,024h,028h,049h,029h,03ah,083h	;821e   FORI=1TO10:READV$(I):NEXT:SC=1
	defb 03ah,053h,043h,0efh,012h,000h	;822e
; "~": limpia la zona del texto
	defw 08243h,310	;8234   310
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07eh,022h,029h,000h	;8238   U$=USR1("~")

; ===== CADA SITIO =====
; Aqui se vuelve cada vez que se cambia de sitio
	defw 08255h,320	;8243   320
	defb 08fh,02dh,02dh,02dh,070h,069h,063h,020h,077h,072h,069h,074h,065h,000h	;8247   REM---pic write
; Que verbos valen aqui
	defw 08272h,330	;8255   330
	defb 08dh,00eh,086h,00bh,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,0b8h,0dbh,0b7h	;8259   GOSUB2950:U$=USR1("|クロキ「"):RESTORE370
	defb 0a2h,022h,029h,03ah,08ch,00eh,072h,001h,000h	;8269
; Ya ha estado en la puerta del Le Blanc: se puede volver
	defw 08281h,340	;8272   340
	defb 08bh,053h,043h,0efh,015h,0dah,04ch,04bh,0efh,012h,000h	;8276   IFSC=4THENLK=1
; Kuroki dice donde estais
	defw 082a6h,350	;8281   350
	defb 082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,049h,024h,03ah,083h,03ah,055h,024h	;8285   FORI=1TOSC:READI$:NEXT:U$=USR1(I$+" です」|")
	defb 0efh,0ddh,012h,028h,049h,024h,0f1h,022h,020h,0e3h,0deh,09dh,0a3h,07ch,022h,029h	;8295
	defb 000h	;82a5
; Los nueve sitios: el puerto, Takadanobaba, la calle Sakae, Le Blanc, Akemi, Emmy, Luna, la pension y su habitacion
	defw 082e7h,370	;82a6   370
	defb 084h,0eah,0f9h,0f0h,0ech,0e4h,093h,02ch,0e0h,096h,0e0h,0deh,0e9h,0eah,0deh,0eah	;82aa   DATAはるみふとう,たかだのばば,さかえどおり,ルブラン,アケミ,エミー,ルナ,たかだりょかん,りょかんの へや
	defb 0deh,02ch,09bh,096h,094h,0e4h,0deh,095h,0f8h,02ch,0d9h,0cch,0deh,0d7h,0ddh,02ch	;82ba
	defb 0b1h,0b9h,0d0h,02ch,0b4h,0d0h,0b0h,02ch,0d9h,0c5h,02ch,0e0h,096h,0e0h,0deh,0f8h	;82ca
	defb 08eh,096h,0fdh,02ch,0f8h,08eh,096h,0fdh,0e9h,020h,0edh,0f4h,000h	;82da
; Dibuja el sitio
	defw 082f0h,380	;82e7   380
	defb 08ch,00eh,09ah,001h,000h	;82eb   RESTORE410
; Dibuja el sitio
	defw 08303h,390	;82f0   390
	defb 082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,050h,041h,024h,03ah,083h,000h	;82f4   FORI=1TOSC:READPA$:NEXT
; Dibuja el sitio
	defw 08320h,400	;8303   400
	defb 050h,041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,050h,041h,024h,029h,03ah	;8307   PA=VAL("&H"+PA$):U=USR2(PA)
	defb 055h,0efh,0ddh,013h,028h,050h,041h,029h,000h	;8317
; Donde esta el dibujo de cada uno
	defw 08353h,410	;8320   410
	defb 084h,020h,043h,030h,030h,030h,02ch,043h,035h,039h,036h,02ch,043h,036h,046h,031h	;8324   DATA C000,C596,C6F1,C8FF,CA7F,CC0A,CD19,CE9E,D093
	defb 02ch,043h,038h,046h,046h,02ch,043h,041h,037h,046h,02ch,043h,043h,030h,041h,02ch	;8334
	defb 043h,044h,031h,039h,02ch,043h,045h,039h,045h,02ch,044h,030h,039h,033h,000h	;8344
; Lo que dicen al llegar
	defw 0836eh,420	;8353   420
	defb 08bh,028h,053h,043h,0efh,016h,029h,0f3h,028h,050h,054h,0efh,011h,029h,0dah,041h	;8357   IF(SC=5)*(PT=0)THENA=USR(103)
	defb 0efh,0ddh,028h,00fh,067h,029h,000h	;8367
; Lo que dicen al llegar
	defw 08385h,430	;836e   430
	defb 08bh,053h,043h,0efh,017h,0dah,041h,0efh,0ddh,028h,00fh,080h,029h,03ah,043h,036h	;8372   IFSC=6THENA=USR(128):C6=0
	defb 0efh,011h,000h	;8382
; Lo que dicen al llegar
	defw 08397h,440	;8385   440
	defb 08bh,053h,043h,0efh,018h,0dah,041h,0efh,0ddh,028h,00fh,08dh,029h,000h	;8389   IFSC=7THENA=USR(141)
; Lo que dicen al llegar
	defw 083bch,450	;8397   450
	defb 08bh,053h,043h,0efh,019h,0dah,041h,0efh,0ddh,028h,00fh,0a4h,029h,03ah,055h,024h	;839b   IFSC=8THENA=USR(164):U$=USR1("|"):A=USR(165)
	defb 0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,0a5h,029h	;83ab
	defb 000h	;83bb
; Lo que dicen al llegar
	defw 083ceh,451	;83bc   451
	defb 08bh,053h,043h,0efh,01ah,0dah,041h,0efh,0ddh,028h,00fh,0b5h,029h,000h	;83c0   IFSC=9THENA=USR(181)

; ===== LA PREGUNTA =====
; Aqui se vuelve tras cada orden
	defw 083deh,460	;83ce   460
	defb 08fh,02dh,02dh,02dh,076h,020h,069h,06eh,070h,075h,074h,000h	;83d2   REM---v input
; Nueve ordenes con Emmy, y se va: aparece otra vez Akemi
	defw 08415h,470	;83de   470
	defb 08bh,028h,053h,043h,0efh,017h,029h,0f3h,028h,043h,036h,0eeh,019h,029h,0dah,055h	;83e2   IF(SC=6)*(C6>8)THENU$=USR1("|エミー「サヨナラ、マタネ!」|"):SC=5:GOTO330
	defb 024h,0efh,0ddh,012h,028h,022h,07ch,0b4h,0d0h,0b0h,0a2h,0bbh,0d6h,0c5h,0d7h,0a4h	;83f2
	defb 0cfh,0c0h,0c8h,021h,0a3h,07ch,022h,029h,03ah,053h,043h,0efh,016h,03ah,089h,00eh	;8402
	defb 04ah,001h,000h	;8412
; Escribe el menu de verbos
	defw 0841eh,480	;8415   480
	defb 08dh,00eh,0cch,00bh,000h	;8419   GOSUB3020
; "Jefe?": espera un verbo
	defw 08442h,490	;841e   490
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,0ceh,0deh,0bdh,03fh,020h,022h,029h,03ah	;8422   U$=USR1("|ボス? "):C=0:GOSUB3250:IFCTHEN490
	defb 043h,0efh,011h,03ah,08dh,00eh,0b2h,00ch,03ah,08bh,043h,0dah,00eh,0eah,001h,000h	;8432
; El verbo elegido
	defw 0844bh,500	;8442   500
	defb 056h,043h,0efh,046h,000h	;8446   VC=F
; Akemi se ha enfadado al ver la placa: solo vale irse o llamar a otra
	defw 08474h,510	;844b   510
	defb 08bh,028h,053h,043h,0efh,016h,029h,0f3h,050h,054h,0f3h,028h,056h,043h,0f0h,0eeh	;844f   IF(SC=5)*PT*(VC<>1)*(VC<>9)THENGOSUB600:GOTO490
	defb 012h,029h,0f3h,028h,056h,043h,0f0h,0eeh,01ah,029h,0dah,08dh,00eh,058h,002h,03ah	;845f
	defb 089h,00eh,0eah,001h,000h	;846f
; A la rutina de cada verbo: ir, registrar, buscar, sondear, preguntar, coger, mirar, ensenar, llamar y telefonear
	defw 08484h,520	;8474   520
	defb 08fh,02dh,02dh,02dh,06fh,020h,069h,06eh,070h,075h,074h,000h	;8478   REM---o input
; A la rutina de cada verbo: ir, registrar, buscar, sondear, preguntar, coger, mirar, ensenar, llamar y telefonear
	defw 084b4h,530	;8484   530
	defb 095h,056h,043h,08dh,00eh,08ah,002h,02ch,00eh,002h,003h,02ch,00eh,07ah,003h,02ch	;8488   ONVCGOSUB650,770,890,970,1060,1180,1290,1750,1950,2580
	defb 00eh,0cah,003h,02ch,00eh,024h,004h,02ch,00eh,09ch,004h,02ch,00eh,00ah,005h,02ch	;8498
	defb 00eh,0d6h,006h,02ch,00eh,09eh,007h,02ch,00eh,014h,00ah,000h	;84a8
; Se ha arrepentido
	defw 084bfh,540	;84b4   540
	defb 08bh,043h,0dah,00eh,0d6h,001h,000h	;84b8   IFCTHEN470
; Cuantas ordenes lleva con el portero, y con Emmy
	defw 084d1h,550	;84bf   550
	defb 08bh,053h,043h,0efh,015h,0dah,043h,034h,0efh,043h,034h,0f1h,012h,000h	;84c3   IFSC=4THENC4=C4+1
; Cuantas ordenes lleva con el portero, y con Emmy
	defw 084e3h,560	;84d1   560
	defb 08bh,053h,043h,0efh,017h,0dah,043h,036h,0efh,043h,036h,0f1h,012h,000h	;84d5   IFSC=6THENC6=C6+1
; Un mensaje ha mandado a otro sitio
	defw 084eeh,570	;84e3   570
	defb 08bh,041h,0dah,00eh,04ah,001h,000h	;84e7   IFATHEN330
; Hay que volver a dibujar
	defw 084feh,580	;84ee   580
	defb 08bh,04bh,0dah,04bh,0efh,011h,03ah,089h,00eh,07ch,001h,000h	;84f2   IFKTHENK=0:GOTO380
; Y a por otra orden
	defw 08508h,590	;84fe   590
	defb 089h,020h,00eh,0d6h,001h,000h	;8502   GOTO 470

akemi_protesta:
; Una de cada seis veces, el mensaje 125
	defw 08529h,600	;8508   600
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,029h,03ah,08bh,041h	;850c   A=INT(RND(1)*6):IFA=0THENA=USR(125):RETURN
	defb 0efh,011h,0dah,041h,0efh,0ddh,028h,00fh,07dh,029h,03ah,08eh,000h	;851c
; Las otras, una de cinco
	defw 08556h,610	;8529   610
	defb 08ch,00eh,06ch,002h,03ah,082h,049h,0efh,012h,0d9h,041h,03ah,087h,041h,024h,03ah	;852d   RESTORE620:FORI=1TOA:READA$:NEXT:U$=USR1("アケミ「"+A$+"」"):RETURN
	defb 083h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,0b1h,0b9h,0d0h,0a2h,022h,0f1h,041h	;853d
	defb 024h,0f1h,022h,0a3h,022h,029h,03ah,08eh,000h	;854d
; Largate, viejo verde, que grito...
	defw 0858bh,620	;8556   620
	defb 084h,0f3h,093h,08fh,020h,092h,0f4h,08fh,0e3h,020h,092h,08fh,0e3h,0f9h,0e3h,0deh	;855a   DATAもうっ いやって いってるでしょ!,あっちいってよ! エロじじい!,いいかげんにしてよ
	defb 09ch,08eh,021h,02ch,091h,08fh,0e1h,092h,08fh,0e3h,0f6h,021h,020h,0b4h,0dbh,09ch	;856a
	defb 0deh,09ch,0deh,092h,021h,02ch,092h,092h,096h,099h,0deh,0fdh,0e6h,09ch,0e3h,0f6h	;857a
	defb 000h	;858a
; Largate, viejo verde, que grito...
	defw 085a7h,630	;858b   630
	defb 084h,0eeh,0fdh,0e4h,0e6h,020h,096h,094h,08fh,0e3h,0f6h,02ch,095h,095h,09ah,0deh	;858f   DATAほんとに かえってよ,おおごえ だすわよ
	defb 094h,020h,0e0h,0deh,09dh,0fch,0f6h,000h	;859f

; ===== IR =====
; El verbo IR
	defw 085b2h,640	;85a7   640
	defb 08fh,02dh,02dh,02dh,0b2h,0b9h,000h	;85ab   REM---イケ

ir:
; Segun donde este
	defw 085deh,650	;85b2   650
	defb 095h,053h,043h,089h,00eh,094h,002h,02ch,00eh,0a8h,002h,02ch,00eh,0b2h,002h,02ch	;85b6   ONSCGOTO660,680,690,710,720,720,730,750,750
	defb 00eh,0c6h,002h,02ch,00eh,0d0h,002h,02ch,00eh,0d0h,002h,02ch,00eh,0dah,002h,02ch	;85c6
	defb 00eh,0eeh,002h,02ch,00eh,0eeh,002h,000h	;85d6
; Sin haber visto el folleto no se sabe adonde ir
	defw 08619h,660	;85de   660
	defb 08bh,043h,048h,0efh,011h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0b8h,0dbh,0b7h	;85e2   IFCH=0THENU$=USR1("クロキ「ボス まだ どこに いったらいいのか わかりませんが..」"):RETURN
	defb 0a2h,0ceh,0deh,0bdh,020h,0efh,0e0h,0deh,020h,0e4h,0deh,09ah,0e6h,020h,092h,08fh	;85f2
	defb 0e0h,0f7h,092h,092h,0e9h,096h,020h,0fch,096h,0f8h,0efh,09eh,0fdh,096h,0deh,02eh	;8602
	defb 02eh,0a3h,022h,029h,03ah,08eh,000h	;8612
; Que sitios se ofrecen desde cada uno: cada letra de PR$ es una cosa de la lista, y BA, el mensaje de la primera
	defw 08632h,670	;8619   670
	defb 050h,052h,024h,0efh,022h,0b1h,0b2h,0b3h,0b4h,022h,03ah,042h,041h,0efh,012h,03ah	;861d   PR$="アイウエ":BA=1:GOTO2270
	defb 089h,00eh,0deh,008h,000h	;862d
; Que sitios se ofrecen desde cada uno: cada letra de PR$ es una cosa de la lista, y BA, el mensaje de la primera
	defw 0864ch,680	;8632   680
	defb 050h,052h,024h,0efh,022h,0b2h,0b3h,0b1h,0b4h,022h,03ah,042h,041h,0efh,00fh,020h	;8636   PR$="イウアエ":BA=32:GOTO2270
	defb 03ah,089h,00eh,0deh,008h,000h	;8646
; Que sitios se ofrecen desde cada uno: cada letra de PR$ es una cosa de la lista, y BA, el mensaje de la primera
	defw 0866ah,690	;864c   690
	defb 050h,052h,024h,0efh,022h,0b2h,0b1h,0b4h,0b3h,022h,03ah,08bh,054h,050h,0dah,050h	;8650   PR$="イアエウ":IFTPTHENPR$=PR$+"ナ
	defb 052h,024h,0efh,050h,052h,024h,0f1h,022h,0c5h,000h	;8660
; Que sitios se ofrecen desde cada uno: cada letra de PR$ es una cosa de la lista, y BA, el mensaje de la primera
	defw 08679h,700	;866a   700
	defb 042h,041h,0efh,00fh,034h,03ah,089h,00eh,0deh,008h,000h	;866e   BA=52:GOTO2270
; Que sitios se ofrecen desde cada uno: cada letra de PR$ es una cosa de la lista, y BA, el mensaje de la primera
	defw 08694h,710	;8679   710
	defb 050h,052h,024h,0efh,022h,0b4h,0c6h,0b1h,0b2h,0b3h,022h,03ah,042h,041h,0efh,00fh	;867d   PR$="エニアイウ":BA=76:GOTO2270
	defb 04ch,03ah,089h,00eh,0deh,008h,000h	;868d
; Que sitios se ofrecen desde cada uno: cada letra de PR$ es una cosa de la lista, y BA, el mensaje de la primera
	defw 086aeh,720	;8694   720
	defb 050h,052h,024h,0efh,022h,0b2h,0c7h,0b1h,0b4h,022h,03ah,042h,041h,0efh,00fh,068h	;8698   PR$="イヌアエ":BA=104:GOTO2270
	defb 03ah,089h,00eh,0deh,008h,000h	;86a8
; Que sitios se ofrecen desde cada uno: cada letra de PR$ es una cosa de la lista, y BA, el mensaje de la primera
	defw 086cch,730	;86ae   730
	defb 050h,052h,024h,0efh,022h,0b2h,0c7h,0b1h,0b4h,022h,03ah,08bh,054h,052h,0dah,050h	;86b2   PR$="イヌアエ":IFTRTHENPR$=PR$+"ナ
	defb 052h,024h,0efh,050h,052h,024h,0f1h,022h,0c5h,000h	;86c2
; Que sitios se ofrecen desde cada uno: cada letra de PR$ es una cosa de la lista, y BA, el mensaje de la primera
	defw 086dbh,740	;86cc   740
	defb 042h,041h,0efh,00fh,08eh,03ah,089h,00eh,0deh,008h,000h	;86d0   BA=142:GOTO2270
; Aun no toca
	defw 086e9h,750	;86db   750
	defb 041h,0efh,0ddh,028h,00fh,0a6h,029h,03ah,08eh,000h	;86df   A=USR(166):RETURN

; ===== REGISTRAR =====
; El verbo REGISTRAR
	defw 086f7h,760	;86e9   760
	defb 08fh,02dh,02dh,02dh,0bch,0d7h,0cdh,0deh,0dbh,000h	;86ed   REM---シラベロ

registrar:
; Segun donde este
	defw 08723h,770	;86f7   770
	defb 095h,053h,043h,089h,00eh,00ch,003h,02ch,00eh,020h,003h,02ch,00eh,020h,003h,02ch	;86fb   ONSCGOTO780,800,800,810,820,830,840,850,860
	defb 00eh,02ah,003h,02ch,00eh,034h,003h,02ch,00eh,03eh,003h,02ch,00eh,048h,003h,02ch	;870b
	defb 00eh,052h,003h,02ch,00eh,05ch,003h,000h	;871b
; Que cosas se ofrecen; algunas, solo si ya han aparecido
	defw 08741h,780	;8723   780
	defb 050h,052h,024h,0efh,022h,0b5h,0b6h,0b7h,0b8h,022h,03ah,08bh,043h,054h,0dah,050h	;8727   PR$="オカキク":IFCTTHENPR$=PR$+"ケ
	defb 052h,024h,0efh,050h,052h,024h,0f1h,022h,0b9h,000h	;8737
; Que cosas se ofrecen; algunas, solo si ya han aparecido
	defw 0874fh,790	;8741   790
	defb 042h,041h,0efh,016h,03ah,089h,00eh,0deh,008h,000h	;8745   BA=5:GOTO2270
; Que cosas se ofrecen; algunas, solo si ya han aparecido
	defw 08765h,800	;874f   800
	defb 050h,052h,024h,0efh,022h,0b9h,022h,03ah,042h,041h,0efh,01ah,03ah,089h,00eh,0deh	;8753   PR$="ケ":BA=9:GOTO2270
	defb 008h,000h	;8763
; Que cosas se ofrecen; algunas, solo si ya han aparecido
	defw 0877dh,810	;8765   810
	defb 050h,052h,024h,0efh,022h,0c7h,0c8h,022h,03ah,042h,041h,0efh,00fh,051h,03ah,089h	;8769   PR$="ヌネ":BA=81:GOTO2270
	defb 00eh,0deh,008h,000h	;8779
; Que cosas se ofrecen; algunas, solo si ya han aparecido
	defw 08797h,820	;877d   820
	defb 050h,052h,024h,0efh,022h,0cdh,0c6h,0ceh,0cfh,022h,03ah,042h,041h,0efh,00fh,06ch	;8781   PR$="ヘニホマ":BA=108:GOTO2270
	defb 03ah,089h,00eh,0deh,008h,000h	;8791
; Que cosas se ofrecen; algunas, solo si ya han aparecido
	defw 087a5h,830	;8797   830
	defb 041h,0efh,0ddh,028h,00fh,085h,029h,03ah,08eh,000h	;879b   A=USR(133):RETURN
; Que cosas se ofrecen; algunas, solo si ya han aparecido
	defw 087bfh,840	;87a5   840
	defb 050h,052h,024h,0efh,022h,0cdh,0c6h,0cfh,0cch,022h,03ah,042h,041h,0efh,00fh,093h	;87a9   PR$="ヘニマフ":BA=147:GOTO2270
	defb 03ah,089h,00eh,0deh,008h,000h	;87b9
; Que cosas se ofrecen; algunas, solo si ya han aparecido
	defw 087d8h,850	;87bf   850
	defb 050h,052h,024h,0efh,022h,0d3h,0d4h,0d5h,022h,03ah,042h,041h,0efh,00fh,0a7h,03ah	;87c3   PR$="モヤユ":BA=167:GOTO2270
	defb 089h,00eh,0deh,008h,000h	;87d3
; Que cosas se ofrecen; algunas, solo si ya han aparecido
	defw 087f4h,860	;87d8   860
	defb 050h,052h,024h,0efh,022h,0d6h,0d7h,022h,03ah,08bh,048h,054h,0dah,050h,052h,024h	;87dc   PR$="ヨラ":IFHTTHENPR$=PR$+"リ
	defb 0efh,050h,052h,024h,0f1h,022h,0d8h,000h	;87ec
; Al menu
	defw 08803h,870	;87f4   870
	defb 042h,041h,0efh,00fh,0b7h,03ah,089h,00eh,0deh,008h,000h	;87f8   BA=183:GOTO2270

; ===== BUSCAR =====
; El verbo BUSCAR
	defw 08810h,880	;8803   880
	defb 08fh,02dh,02dh,02dh,0bbh,0b6h,0deh,0beh,000h	;8807   REM---サガセ

buscar:
; Segun donde este
	defw 0883ch,890	;8810   890
	defb 095h,053h,043h,089h,00eh,084h,003h,02ch,00eh,08eh,003h,02ch,00eh,098h,003h,02ch	;8814   ONSCGOTO900,910,920,940,940,950,940,940,940
	defb 00eh,0ach,003h,02ch,00eh,0ach,003h,02ch,00eh,0b6h,003h,02ch,00eh,0ach,003h,02ch	;8824
	defb 00eh,0ach,003h,02ch,00eh,0ach,003h,000h	;8834
; Que cosas se ofrecen
	defw 08856h,900	;883c   900
	defb 050h,052h,024h,0efh,022h,0bah,0bbh,0bch,0bdh,022h,03ah,042h,041h,0efh,00fh,00ah	;8840   PR$="コサシス":BA=10:GOTO2270
	defb 03ah,089h,00eh,0deh,008h,000h	;8850
; Que cosas se ofrecen
	defw 08870h,910	;8856   910
	defb 050h,052h,024h,0efh,022h,0bbh,0bch,0bdh,0b3h,022h,03ah,042h,041h,0efh,00fh,025h	;885a   PR$="サシスウ":BA=37:GOTO2270
	defb 03ah,089h,00eh,0deh,008h,000h	;886a
; Que cosas se ofrecen
	defw 0888eh,920	;8870   920
	defb 050h,052h,024h,0efh,022h,0bbh,0bch,0bdh,0b3h,022h,03ah,08bh,054h,052h,0dah,050h	;8874   PR$="サシスウ":IFTRTHENPR$=PR$+"ナ
	defb 052h,024h,0efh,050h,052h,024h,0f1h,022h,0c5h,000h	;8884
; Que cosas se ofrecen
	defw 0889dh,930	;888e   930
	defb 042h,041h,0efh,00fh,03ah,03ah,089h,00eh,0deh,008h,000h	;8892   BA=58:GOTO2270
; Que cosas se ofrecen
	defw 088b6h,940	;889d   940
	defb 050h,052h,024h,0efh,022h,0bbh,0bch,0bdh,022h,03ah,042h,041h,0efh,00fh,055h,03ah	;88a1   PR$="サシス":BA=85:GOTO2270
	defb 089h,00eh,0deh,008h,000h	;88b1
; Emmy no entiende
	defw 088c4h,950	;88b6   950
	defb 041h,0efh,0ddh,028h,00fh,086h,029h,03ah,08eh,000h	;88ba   A=USR(134):RETURN

; ===== SONDEAR =====
; Preguntar a la gente en general
	defw 088d1h,960	;88c4   960
	defb 08fh,02dh,02dh,02dh,0b7h,0b7h,0bah,0d0h,000h	;88c8   REM---キキコミ

sondear:
; Segun donde este
	defw 088f9h,970	;88d1   970
	defb 095h,053h,043h,089h,00eh,0d4h,003h,02ch,00eh,0deh,003h,02ch,00eh,0e8h,003h,02ch	;88d5   ONSCGOTO980,990,1000,1010,1020,1030,1020,1040
	defb 00eh,0f2h,003h,02ch,00eh,0fch,003h,02ch,00eh,006h,004h,02ch,00eh,0fch,003h,02ch	;88e5
	defb 00eh,010h,004h,000h	;88f5
; No hay nadie, o nadie sabe nada
	defw 08907h,980	;88f9   980
	defb 041h,0efh,0ddh,028h,00fh,00eh,029h,03ah,08eh,000h	;88fd   A=USR(14):RETURN
; No hay nadie, o nadie sabe nada
	defw 08915h,990	;8907   990
	defb 041h,0efh,0ddh,028h,00fh,029h,029h,03ah,08eh,000h	;890b   A=USR(41):RETURN
; En la calle Sakae, con el dato de Luna, un peaton dice donde esta la pension Takada
	defw 0893fh,1000	;8915   1000
	defb 08bh,054h,052h,0dah,041h,0efh,0ddh,028h,00fh,040h,029h,03ah,055h,024h,0efh,0ddh	;8919   IFTRTHENA=USR(64):U$=USR1("|"):A=USR(65):TP=1:RETURN
	defb 012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,041h,029h,03ah,054h	;8929
	defb 050h,0efh,012h,03ah,08eh,000h	;8939
; El portero nombra a Emmy: desde ahora se puede preguntar por ella
	defw 08952h,1010	;893f   1010
	defb 041h,0efh,0ddh,028h,00fh,03fh,029h,03ah,045h,04bh,0efh,012h,03ah,08eh,000h	;8943   A=USR(63):EK=1:RETURN
; Para uno solo esta el verbo PREGUNTAR
	defw 08960h,1020	;8952   1020
	defb 041h,0efh,0ddh,028h,00fh,075h,029h,03ah,08eh,000h	;8956   A=USR(117):RETURN
; Para uno solo esta el verbo PREGUNTAR
	defw 0896eh,1030	;8960   1030
	defb 041h,0efh,0ddh,028h,00fh,087h,029h,03ah,08eh,000h	;8964   A=USR(135):RETURN
; Para uno solo esta el verbo PREGUNTAR
	defw 0897ch,1040	;896e   1040
	defb 041h,0efh,0ddh,028h,00fh,0adh,029h,03ah,08eh,000h	;8972   A=USR(173):RETURN

; ===== PREGUNTAR =====
; El verbo PREGUNTAR
	defw 08987h,1050	;897c   1050
	defb 08fh,02dh,02dh,02dh,0b7h,0b9h,000h	;8980   REM---キケ

preguntar:
; Segun donde este
	defw 089abh,1060	;8987   1060
	defb 095h,053h,043h,089h,00eh,02eh,004h,02ch,00eh,038h,004h,02ch,00eh,038h,004h,02ch	;898b   ONSCGOTO1070,1080,1080,1090,1110,1140,1150
	defb 00eh,042h,004h,02ch,00eh,056h,004h,02ch,00eh,074h,004h,02ch,00eh,07eh,004h,000h	;899b
; No hay a quien
	defw 089b9h,1070	;89ab   1070
	defb 041h,0efh,0ddh,028h,00fh,00fh,029h,03ah,08eh,000h	;89af   A=USR(15):RETURN
; No hay a quien
	defw 089c7h,1080	;89b9   1080
	defb 041h,0efh,0ddh,028h,00fh,02ah,029h,03ah,08eh,000h	;89bd   A=USR(42):RETURN
; Al portero: por el muerto y, si ya la han nombrado, por Emmy
	defw 089e2h,1090	;89c7   1090
	defb 050h,052h,024h,0efh,022h,0c9h,022h,03ah,08bh,045h,04bh,0dah,050h,052h,024h,0efh	;89cb   PR$="ノ":IFEKTHENPR$=PR$+"ハ
	defb 050h,052h,024h,0f1h,022h,0cah,000h	;89db
; Al portero: por el muerto y, si ya la han nombrado, por Emmy
	defw 089f1h,1100	;89e2   1100
	defb 042h,041h,0efh,00fh,059h,03ah,089h,00eh,0deh,008h,000h	;89e6   BA=89:GOTO2270
; A Akemi: por el muerto, Emmy y Luna
	defw 08a0ch,1110	;89f1   1110
	defb 050h,052h,024h,0efh,022h,0c9h,022h,03ah,08bh,045h,04bh,0dah,050h,052h,024h,0efh	;89f5   PR$="ノ":IFEKTHENPR$=PR$+"ハ
	defb 050h,052h,024h,0f1h,022h,0cah,000h	;8a05
; A Akemi: por el muerto, Emmy y Luna
	defw 08a1fh,1120	;8a0c   1120
	defb 08bh,052h,04bh,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0d0h,000h	;8a10   IFRKTHENPR$=PR$+"ミ
; A Akemi: por el muerto, Emmy y Luna
	defw 08a2eh,1130	;8a1f   1130
	defb 042h,041h,0efh,00fh,076h,03ah,089h,00eh,0deh,008h,000h	;8a23   BA=118:GOTO2270
; Emmy contesta cualquier cosa
	defw 08a3ch,1140	;8a2e   1140
	defb 041h,0efh,0ddh,028h,00fh,088h,029h,03ah,08eh,000h	;8a32   A=USR(136):RETURN
; Luna no cuenta nada si no ha visto la foto
	defw 08a50h,1150	;8a3c   1150
	defb 08bh,052h,050h,0efh,011h,0dah,041h,0efh,0ddh,028h,00fh,09dh,029h,03ah,08eh,000h	;8a40   IFRP=0THENA=USR(157):RETURN
; Y si la ha visto, habla de la pension Takada: ya se puede buscar
	defw 08a70h,1160	;8a50   1160
	defb 041h,0efh,0ddh,028h,00fh,09eh,029h,03ah,08dh,00eh,0bah,00eh,03ah,041h,0efh,0ddh	;8a54   A=USR(158):GOSUB3770:A=USR(159):TR=1:RETURN
	defb 028h,00fh,09fh,029h,03ah,054h,052h,0efh,012h,03ah,08eh,000h	;8a64

; ===== COGER =====
; El verbo COGER, que tambien es hacer fotos
	defw 08a7bh,1170	;8a70   1170
	defb 08fh,02dh,02dh,02dh,0c4h,0dah,000h	;8a74   REM---トレ

coger:
; Segun donde este
	defw 08a9fh,1180	;8a7b   1180
	defb 095h,053h,043h,089h,00eh,0a6h,004h,02ch,00eh,0ceh,004h,02ch,00eh,0ceh,004h,02ch	;8a7f   ONSCGOTO1190,1230,1230,1240,1250,1260,1270
	defb 00eh,0d8h,004h,02ch,00eh,0e2h,004h,02ch,00eh,0ech,004h,02ch,00eh,0f6h,004h,000h	;8a8f
; En el puerto: la ropa, el folleto y la foto del muerto
	defw 08ab1h,1190	;8a9f   1190
	defb 050h,052h,024h,0efh,022h,0bfh,022h,03ah,042h,041h,0efh,00fh,012h,000h	;8aa3   PR$="ソ":BA=18
; En el puerto: la ropa, el folleto y la foto del muerto
	defw 08acbh,1200	;8ab1   1200
	defb 08bh,04bh,04bh,0dah,050h,052h,024h,0efh,022h,0beh,022h,0f1h,050h,052h,024h,03ah	;8ab5   IFKKTHENPR$="セ"+PR$:BA=17
	defb 042h,041h,0efh,00fh,011h,000h	;8ac5
; En el puerto: la ropa, el folleto y la foto del muerto
	defw 08ae5h,1210	;8acb   1210
	defb 08bh,043h,054h,0dah,050h,052h,024h,0efh,022h,0b9h,022h,0f1h,050h,052h,024h,03ah	;8acf   IFCTTHENPR$="ケ"+PR$:BA=16
	defb 042h,041h,0efh,00fh,010h,000h	;8adf
; En el puerto: la ropa, el folleto y la foto del muerto
	defw 08aeeh,1220	;8ae5   1220
	defb 089h,00eh,0deh,008h,000h	;8ae9   GOTO2270
; En la calle no hay nada que coger
	defw 08b06h,1230	;8aee   1230
	defb 050h,052h,024h,0efh,022h,0bfh,0b9h,022h,03ah,042h,041h,0efh,00fh,02bh,03ah,089h	;8af2   PR$="ソケ":BA=43:GOTO2270
	defb 00eh,0deh,008h,000h	;8b02
; En la calle no hay nada que coger
	defw 08b1dh,1240	;8b06   1240
	defb 050h,052h,024h,0efh,022h,0bfh,022h,03ah,042h,041h,0efh,00fh,05bh,03ah,089h,00eh	;8b0a   PR$="ソ":BA=91:GOTO2270
	defb 0deh,008h,000h	;8b1a
; Con Akemi: su foto, la cerveza o el sosten
	defw 08b36h,1250	;8b1d   1250
	defb 050h,052h,024h,0efh,022h,0bfh,0d1h,0d2h,022h,03ah,042h,041h,0efh,00fh,079h,03ah	;8b21   PR$="ソムメ":BA=121:GOTO2270
	defb 089h,00eh,0deh,008h,000h	;8b31
; Emmy se niega
	defw 08b44h,1260	;8b36   1260
	defb 041h,0efh,0ddh,028h,00fh,089h,029h,03ah,08eh,000h	;8b3a   A=USR(137):RETURN
; Con Luna, lo mismo que con Akemi
	defw 08b5dh,1270	;8b44   1270
	defb 050h,052h,024h,0efh,022h,0bfh,0d1h,0d2h,022h,03ah,042h,041h,0efh,00fh,0a0h,03ah	;8b48   PR$="ソムメ":BA=160:GOTO2270
	defb 089h,00eh,0deh,008h,000h	;8b58

; ===== MIRAR =====
; El verbo MIRAR
	defw 08b68h,1280	;8b5d   1280
	defb 08fh,02dh,02dh,02dh,0d0h,0dbh,000h	;8b61   REM---ミロ

mirar:
; Segun donde este. Con las chicas iria a la 1650, que no existe; pero ahi no se ofrece MIRAR
	defw 08b94h,1290	;8b68   1290
	defb 095h,053h,043h,089h,00eh,014h,005h,02ch,00eh,05ah,005h,02ch,00eh,078h,005h,02ch	;8b6c   ONSCGOTO1300,1370,1400,1430,1650,1650,1650,1440,1450
	defb 00eh,096h,005h,02ch,00eh,072h,006h,02ch,00eh,072h,006h,02ch,00eh,072h,006h,02ch	;8b7c
	defb 00eh,0a0h,005h,02ch,00eh,0aah,005h,000h	;8b8c
; En el puerto: el cadaver, lo de alrededor y, si ha salido, el folleto
	defw 08bb0h,1300	;8b94   1300
	defb 050h,052h,024h,0efh,022h,0b5h,0c0h,022h,03ah,08bh,043h,054h,0dah,050h,052h,024h	;8b98   PR$="オタ":IFCTTHENPR$=PR$+"ケ
	defb 0efh,050h,052h,024h,0f1h,022h,0b9h,000h	;8ba8
; En el puerto: el cadaver, lo de alrededor y, si ha salido, el folleto
	defw 08bbfh,1310	;8bb0   1310
	defb 042h,041h,0efh,00fh,013h,03ah,08dh,00eh,0deh,008h,000h	;8bb4   BA=19:GOSUB2270
; Solo el folleto lleva dibujo
	defw 08bcbh,1320	;8bbf   1320
	defb 08bh,046h,0f0h,0eeh,013h,0dah,08eh,000h	;8bc3   IFF<>2THENRETURN
; El folleto
	defw 08bd5h,1330	;8bcb   1330
	defb 08fh,02dh,02dh,02dh,02dh,000h	;8bcf   REM----
; Ya sabe adonde ir
	defw 08bdeh,1340	;8bd5   1340
	defb 043h,048h,0efh,012h,000h	;8bd9   CH=1
; El dibujo del folleto de Le Blanc
	defw 08bech,1350	;8bde   1350
	defb 055h,0efh,0ddh,013h,028h,00ch,0f1h,0c2h,029h,000h	;8be2   U=USR2(&HC2F1)
; El telefono, escrito encima: 486-8086, como el procesador. Espera, y vuelve a dibujar el sitio
	defw 08c19h,1360	;8bec   1360
	defb 0c2h,028h,00fh,050h,02ch,00fh,06fh,029h,02ch,00fh,00fh,03ah,0bdh,012h,03ah,091h	;8bf0   PSET(80,111),15:COLOR1:PRINT#1,"486・8O86":GOSUB3770:K=1:RETURN
	defb 023h,012h,02ch,022h,034h,038h,036h,0a5h,038h,04fh,038h,036h,022h,03ah,08dh,00eh	;8c00
	defb 0bah,00eh,03ah,04bh,0efh,012h,03ah,08eh,000h	;8c10
; En Takadanobaba se puede volver a mirar
	defw 08c31h,1370	;8c19   1370
	defb 050h,052h,024h,0efh,022h,0b9h,0c0h,022h,03ah,042h,041h,0efh,00fh,02dh,03ah,08dh	;8c1d   PR$="ケタ":BA=45:GOSUB2270
	defb 00eh,0deh,008h,000h	;8c2d
; En Takadanobaba se puede volver a mirar
	defw 08c3eh,1380	;8c31   1380
	defb 08bh,046h,0efh,011h,0dah,00eh,03ch,005h,000h	;8c35   IFF=0THEN1340
; En Takadanobaba se puede volver a mirar
	defw 08c44h,1390	;8c3e   1390
	defb 08eh,000h	;8c42   RETURN
; Y en la calle Sakae
	defw 08c5ch,1400	;8c44   1400
	defb 050h,052h,024h,0efh,022h,0c0h,0b9h,022h,03ah,042h,041h,0efh,00fh,045h,03ah,08dh	;8c48   PR$="タケ":BA=69:GOSUB2270
	defb 00eh,0deh,008h,000h	;8c58
; Y en la calle Sakae
	defw 08c69h,1410	;8c5c   1410
	defb 08bh,046h,0efh,012h,0dah,00eh,03ch,005h,000h	;8c60   IFF=1THEN1340
; Y en la calle Sakae
	defw 08c6fh,1420	;8c69   1420
	defb 08eh,000h	;8c6d   RETURN
; Nada que llame la atencion
	defw 08c7dh,1430	;8c6f   1430
	defb 041h,0efh,0ddh,028h,00fh,05ch,029h,03ah,08eh,000h	;8c73   A=USR(92):RETURN
; Nada que llame la atencion
	defw 08c8bh,1440	;8c7d   1440
	defb 041h,0efh,0ddh,028h,00fh,0aeh,029h,03ah,08eh,000h	;8c81   A=USR(174):RETURN
; En la habitacion: el bolso y, si ya la ha encontrado, la postal
	defw 08ca7h,1450	;8c8b   1450
	defb 050h,052h,024h,0efh,022h,0d6h,0d7h,022h,03ah,08bh,048h,054h,0dah,050h,052h,024h	;8c8f   PR$="ヨラ":IFHTTHENPR$=PR$+"リ
	defb 0efh,050h,052h,024h,0f1h,022h,0d8h,000h	;8c9f
; En la habitacion: el bolso y, si ya la ha encontrado, la postal
	defw 08cb6h,1460	;8ca7   1460
	defb 042h,041h,0efh,00fh,0bdh,03ah,08dh,00eh,0deh,008h,000h	;8cab   BA=189:GOSUB2270
; No era la postal
	defw 08cc2h,1470	;8cb6   1470
	defb 08bh,048h,048h,0efh,011h,0dah,08eh,000h	;8cba   IFHH=0THENRETURN
; LA POSTAL: se acaba la primera cara
	defw 08ccbh,1480	;8cc2   1480
	defb 08fh,02dh,02dh,02dh,000h	;8cc6   REM---
; El dibujo de la postal: Bunkichi Masuda, de Kushiro
	defw 08cd9h,1490	;8ccb   1490
	defb 055h,0efh,0ddh,013h,028h,00ch,099h,0d1h,029h,000h	;8ccf   U=USR2(&HD199)
; Kuroki se entusiasma: ya hay nombre y direccion
	defw 08cf5h,1500	;8cd9   1500
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh	;8cdd   U$=USR1("|"):A=USR(191):GOSUB3770
	defb 0bfh,029h,03ah,08dh,00eh,0bah,00eh,000h	;8ced
; El titulo, a toda pantalla, con su musica
	defw 08d09h,1505	;8cf5   1505
	defb 055h,0efh,0ddh,013h,028h,00ch,015h,0d4h,029h,03ah,08dh,020h,00eh,020h,04eh,000h	;8cf9   U=USR2(&HD415):GOSUB 20000
; Espera el boton
	defw 08d24h,1506	;8d09   1506
	defb 053h,0efh,0ffh,0a3h,028h,011h,029h,0f1h,0ffh,0a3h,028h,012h,029h,03ah,08bh,053h	;8d0d   S=STRIG(0)+STRIG(1):IFS=0THEN1506
	defb 0efh,011h,0dah,00eh,0e2h,005h,000h	;8d1d
; La contrasena de la cara siguiente, disimulada: a cada letra le faltan 96
	defw 08d54h,1510	;8d24   1510
	defb 0c5h,020h,012h,03ah,0a0h,020h,00fh,020h,03ah,0d8h,016h,02ch,016h,03ah,091h,022h	;8d28   SCREEN 1:WIDTH 32:LOCATE5,5:PRINT"[PASSWORD = ";:A$="6を6~82♠2
	defb 05bh,050h,041h,053h,053h,057h,04fh,052h,044h,020h,03dh,020h,022h,03bh,03ah,041h	;8d38
	defb 024h,0efh,022h,036h,086h,036h,07eh,038h,032h,080h,032h,000h	;8d48
; La contrasena de la cara siguiente, disimulada: a cada letra le faltan 96
	defw 08d79h,1520	;8d54   1520
	defb 082h,049h,0efh,012h,0d9h,019h,03ah,091h,0ffh,096h,028h,0ffh,095h,028h,0ffh,083h	;8d58   FORI=1TO8:PRINTCHR$(ASC(MID$(A$,I,1))+96);:NEXT
	defb 028h,041h,024h,02ch,049h,02ch,012h,029h,029h,0f1h,00fh,060h,029h,03bh,03ah,083h	;8d68
	defb 000h	;8d78
; La contrasena de la cara siguiente, disimulada: a cada letra le faltan 96
	defw 08d81h,1530	;8d79   1530
	defb 091h,022h,05dh,000h	;8d7d   PRINT"]
; Sigue en la escena 2
	defw 08da8h,1531	;8d81   1531
	defb 091h,03ah,091h,022h,020h,020h,09ah,0e9h,020h,0cah,0dfh,0bdh,0dch,0b0h,0c4h,0deh	;8d85   PRINT:PRINT"  この パスワードと ともに シーン2へ つづく..
	defb 0e4h,020h,0e4h,0f3h,0e6h,020h,0bch,0b0h,0ddh,032h,0edh,020h,0e2h,0e2h,0deh,098h	;8d95
	defb 02eh,02eh,000h	;8da5
; Y aqui se queda
	defw 08db1h,1732	;8da8   1732
	defb 089h,00eh,0c4h,006h,000h	;8dac   GOTO1732

; ===== ENSENAR =====
; El verbo ENSENAR
	defw 08dbdh,1740	;8db1   1740
	defb 08fh,02dh,02dh,02dh,0d0h,0beh,0dbh,000h	;8db5   REM---ミセロ

ensenar:
; Segun donde este
	defw 08de5h,1750	;8dbd   1750
	defb 095h,053h,043h,089h,00eh,0e0h,006h,02ch,00eh,0eah,006h,02ch,00eh,0eah,006h,02ch	;8dc1   ONSCGOTO1760,1770,1770,1780,1840,1850,1860,1870
	defb 00eh,0f4h,006h,02ch,00eh,030h,007h,02ch,00eh,03ah,007h,02ch,00eh,044h,007h,02ch	;8dd1
	defb 00eh,04eh,007h,000h	;8de1
; Para mirar uno mismo esta MIRAR
	defw 08df3h,1760	;8de5   1760
	defb 041h,0efh,0ddh,028h,00fh,016h,029h,03ah,08eh,000h	;8de9   A=USR(22):RETURN
; A la gente de la calle
	defw 08e07h,1770	;8df3   1770
	defb 042h,041h,0efh,00fh,048h,03ah,08dh,00eh,080h,007h,03ah,089h,00eh,0deh,008h,000h	;8df7   BA=72:GOSUB1920:GOTO2270
; Al portero
	defw 08e15h,1780	;8e07   1780
	defb 08dh,00eh,080h,007h,03ah,08dh,00eh,0deh,008h,000h	;8e0b   GOSUB1920:GOSUB2270
; Al portero
	defw 08e20h,1790	;8e15   1790
	defb 08bh,046h,0f0h,011h,0dah,08eh,000h	;8e19   IFF<0THENRETURN
; Por la foto se acuerda: lo atendio Luna. Ya se puede llamar a Luna
	defw 08e39h,1800	;8e20   1800
	defb 08bh,04dh,024h,0efh,022h,0c3h,022h,0dah,041h,0efh,0ddh,028h,00fh,05dh,029h,03ah	;8e24   IFM$="テ"THENA=USR(93):RK=1
	defb 052h,04bh,0efh,012h,000h	;8e34
; La placa, nada mas llegar: el mensaje 94
	defw 08e58h,1810	;8e39   1810
	defb 08bh,028h,04dh,024h,0efh,022h,0c4h,022h,029h,0f3h,028h,043h,034h,0efh,011h,029h	;8e3d   IF(M$="ト")*(C4=0)THENA=USR(94):RETURN
	defb 0dah,041h,0efh,0ddh,028h,00fh,05eh,029h,03ah,08eh,000h	;8e4d
; La placa, mas tarde
	defw 08e6ch,1820	;8e58   1820
	defb 08bh,04dh,024h,0efh,022h,0c4h,022h,0dah,041h,0efh,0ddh,028h,00fh,05fh,029h,000h	;8e5c   IFM$="ト"THENA=USR(95)
; Otra orden
	defw 08e72h,1830	;8e6c   1830
	defb 08eh,000h	;8e70   RETURN
; A Akemi: con la placa se enfada
	defw 08e86h,1840	;8e72   1840
	defb 042h,041h,0efh,00fh,07ch,03ah,08dh,00eh,080h,007h,03ah,089h,00eh,0deh,008h,000h	;8e76   BA=124:GOSUB1920:GOTO2270
; A Emmy, nada
	defw 08e94h,1850	;8e86   1850
	defb 041h,0efh,0ddh,028h,00fh,08ah,029h,03ah,08eh,000h	;8e8a   A=USR(138):RETURN
; A Luna: con la foto habla
	defw 08ea8h,1860	;8e94   1860
	defb 042h,041h,0efh,00fh,0a3h,03ah,08dh,00eh,080h,007h,03ah,089h,00eh,0deh,008h,000h	;8e98   BA=163:GOSUB1920:GOTO2270
; A la duena de la pension
	defw 08eb6h,1870	;8ea8   1870
	defb 08dh,00eh,080h,007h,03ah,08dh,00eh,0deh,008h,000h	;8eac   GOSUB1920:GOSUB2270
; A la duena de la pension
	defw 08ec1h,1880	;8eb6   1880
	defb 08bh,046h,0f0h,011h,0dah,08eh,000h	;8eba   IFF<0THENRETURN
; Con la foto le reconoce, y pasais a la habitacion
	defw 08ee4h,1890	;8ec1   1890
	defb 08bh,04dh,024h,0efh,022h,0c3h,022h,0dah,041h,0efh,0ddh,028h,00fh,0afh,029h,03ah	;8ec5   IFM$="テ"THENA=USR(175):SC=9:A=SC:GOSUB3770
	defb 053h,043h,0efh,01ah,03ah,041h,0efh,053h,043h,03ah,08dh,00eh,0bah,00eh,000h	;8ed5
; Con la placa, pregunta que ha pasado
	defw 08ef8h,1900	;8ee4   1900
	defb 08bh,04dh,024h,0efh,022h,0c4h,022h,0dah,041h,0efh,0ddh,028h,00fh,0b0h,029h,000h	;8ee8   IFM$="ト"THENA=USR(176)
; Otra orden
	defw 08efeh,1910	;8ef8   1910
	defb 08eh,000h	;8efc   RETURN

que_puede_ensenar:
; La placa y, si la ha hecho, la foto del muerto
	defw 08f22h,1920	;8efe   1920
	defb 050h,052h,024h,0efh,022h,0c4h,022h,03ah,08bh,053h,054h,0dah,050h,052h,024h,0efh	;8f02   PR$="ト":IFSTTHENPR$="テ"+PR$:BA=BA-1
	defb 022h,0c3h,022h,0f1h,050h,052h,024h,03ah,042h,041h,0efh,042h,041h,0f2h,012h,000h	;8f12
; Listo
	defw 08f28h,1930	;8f22   1930
	defb 08eh,000h	;8f26   RETURN

; ===== LLAMAR A ALGUIEN =====
; El verbo LLAMAR
	defw 08f34h,1940	;8f28   1940
	defb 08fh,02dh,02dh,02dh,0d6h,0cdh,0deh,000h	;8f2c   REM---ヨベ

llamar:
; Segun donde este
	defw 08f60h,1950	;8f34   1950
	defb 095h,053h,043h,089h,00eh,0a8h,007h,02ch,00eh,0f8h,007h,02ch,00eh,0f8h,007h,02ch	;8f38   ONSCGOTO1960,2040,2040,2050,2130,2160,2180,2040,2040
	defb 00eh,002h,008h,02ch,00eh,052h,008h,02ch,00eh,070h,008h,02ch,00eh,084h,008h,02ch	;8f48
	defb 00eh,0f8h,007h,02ch,00eh,0f8h,007h,000h	;8f58
; En el puerto: al que encontro el cadaver
	defw 08f73h,1960	;8f60   1960
	defb 050h,052h,024h,0efh,022h,0bdh,0c1h,0c2h,022h,03ah,08dh,00eh,0deh,008h,000h	;8f64   PR$="スチツ":GOSUB2270
; En el puerto: al que encontro el cadaver
	defw 08f8ch,1970	;8f73   1970
	defb 08bh,028h,046h,0efh,011h,029h,0f1h,028h,046h,0efh,012h,029h,0dah,041h,0efh,0ddh	;8f77   IF(F=0)+(F=1)THENA=USR(23)
	defb 028h,00fh,017h,029h,000h	;8f87
; En el puerto: al que encontro el cadaver
	defw 08f98h,1980	;8f8c   1980
	defb 08bh,046h,0f0h,0eeh,013h,0dah,08eh,000h	;8f90   IFF<>2THENRETURN
; El senor Takano, con su dibujo
	defw 08fa9h,1990	;8f98   1990
	defb 08fh,02dh,02dh,02dh,0c0h,0b6h,0c9h,0bbh,0ddh,0c9h,020h,0b4h,000h	;8f9c   REM---タカノサンノ エ
; El senor Takano, con su dibujo
	defw 08fb7h,2000	;8fa9   2000
	defb 055h,0efh,0ddh,013h,028h,00ch,0afh,0c1h,029h,000h	;8fad   U=USR2(&HC1AF)
; Lo que cuenta: el cuerpo flotaba, y aviso a la policia
	defw 08fceh,2010	;8fb7   2010
	defb 041h,0efh,0ddh,028h,00fh,018h,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch	;8fbb   A=USR(24):U$=USR1("|")
	defb 022h,029h,000h	;8fcb
; Lo que cuenta: el cuerpo flotaba, y aviso a la policia
	defw 08fdfh,2020	;8fce   2020
	defb 041h,0efh,0ddh,028h,00fh,019h,029h,03ah,08dh,00eh,0bah,00eh,000h	;8fd2   A=USR(25):GOSUB3770
; Lo que cuenta: el cuerpo flotaba, y aviso a la policia
	defw 08ff6h,2030	;8fdf   2030
	defb 041h,0efh,0ddh,028h,00fh,01ah,029h,03ah,04bh,0efh,012h,03ah,08dh,00eh,0bah,00eh	;8fe3   A=USR(26):K=1:GOSUB3770:RETURN
	defb 03ah,08eh,000h	;8ff3
; En la calle nadie acude
	defw 0900fh,2040	;8ff6   2040
	defb 050h,052h,024h,0efh,022h,0bdh,0c1h,0c2h,022h,03ah,042h,041h,0efh,00fh,030h,03ah	;8ffa   PR$="スチツ":BA=48:GOTO2270
	defb 089h,00eh,0deh,008h,000h	;900a
; Al portero se le puede pedir a Emmy o a Luna, si ya han salido
	defw 0902ch,2050	;900f   2050
	defb 050h,052h,024h,0efh,022h,0bdh,0c1h,0c2h,022h,03ah,08bh,045h,04bh,0dah,050h,052h	;9013   PR$="スチツ":IFEKTHENPR$=PR$+"ヒ
	defb 024h,0efh,050h,052h,024h,0f1h,022h,0cbh,000h	;9023
; Al portero se le puede pedir a Emmy o a Luna, si ya han salido
	defw 0903fh,2060	;902c   2060
	defb 08bh,052h,04bh,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0cch,000h	;9030   IFRKTHENPR$=PR$+"フ
; Los demas no vienen
	defw 09048h,2070	;903f   2070
	defb 08dh,00eh,0deh,008h,000h	;9043   GOSUB2270
; Los demas no vienen
	defw 09069h,2080	;9048   2080
	defb 08bh,046h,0efh,011h,020h,0f7h,020h,046h,0efh,012h,020h,0f7h,020h,046h,0efh,013h	;904c   IFF=0 OR F=1 OR F=2THENA=USR(F+48):RETURN
	defb 0dah,041h,0efh,0ddh,028h,046h,0f1h,00fh,030h,029h,03ah,08eh,000h	;905c
; Los demas no vienen
	defw 09074h,2090	;9069   2090
	defb 08bh,046h,0f0h,014h,0dah,08eh,000h	;906d   IFF<3THENRETURN
; Que venga Emmy
	defw 0909bh,2100	;9074   2100
	defb 08bh,04dh,024h,0efh,022h,0cbh,022h,0dah,041h,0efh,0ddh,028h,00fh,064h,029h,03ah	;9078   IFM$="ヒ"THENA=USR(100):U$=USR1("|"):A=USR(102)
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh	;9088
	defb 066h,029h,000h	;9098
; Que venga Luna
	defw 090c2h,2110	;909b   2110
	defb 08bh,04dh,024h,0efh,022h,0cch,022h,0dah,041h,0efh,0ddh,028h,00fh,063h,029h,03ah	;909f   IFM$="フ"THENA=USR(99):U$=USR1("|"):A=USR(101)
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh	;90af
	defb 065h,029h,000h	;90bf
; Otra orden
	defw 090c8h,2120	;90c2   2120
	defb 08eh,000h	;90c6   RETURN
; Con Akemi: a Emmy o a Luna
	defw 090e5h,2130	;90c8   2130
	defb 050h,052h,024h,0efh,022h,0bdh,0c1h,0c2h,022h,03ah,08bh,045h,04bh,0dah,050h,052h	;90cc   PR$="スチツ":IFEKTHENPR$=PR$+"ヒ
	defb 024h,0efh,050h,052h,024h,0f1h,022h,0cbh,000h	;90dc
; Con Akemi: a Emmy o a Luna
	defw 090f8h,2140	;90e5   2140
	defb 08bh,052h,04bh,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0cch,000h	;90e9   IFRKTHENPR$=PR$+"フ
; Con Akemi: a Emmy o a Luna
	defw 09101h,2150	;90f8   2150
	defb 089h,00eh,08eh,008h,000h	;90fc   GOTO2190
; Con Emmy: a Akemi o a Luna
	defw 0911fh,2160	;9101   2160
	defb 050h,052h,024h,0efh,022h,0bdh,0c1h,0c2h,0ceh,022h,03ah,08bh,052h,04bh,0dah,050h	;9105   PR$="スチツホ":IFRKTHENPR$=PR$+"フ
	defb 052h,024h,0efh,050h,052h,024h,0f1h,022h,0cch,000h	;9115
; Con Emmy: a Akemi o a Luna
	defw 09128h,2170	;911f   2170
	defb 089h,00eh,08eh,008h,000h	;9123   GOTO2190
; Con Luna: a Akemi o a Emmy
	defw 09146h,2180	;9128   2180
	defb 050h,052h,024h,0efh,022h,0bdh,0c1h,0c2h,0ceh,022h,03ah,08bh,045h,04bh,0dah,050h	;912c   PR$="スチツホ":IFEKTHENPR$=PR$+"ヒ
	defb 052h,024h,0efh,050h,052h,024h,0f1h,022h,0cbh,000h	;913c
; Lo elegido
	defw 0914fh,2190	;9146   2190
	defb 08dh,00eh,0deh,008h,000h	;914a   GOSUB2270
; Lo elegido
	defw 0916bh,2200	;914f   2200
	defb 08bh,028h,046h,0eeh,0efh,011h,029h,0f3h,028h,046h,0f0h,014h,029h,0dah,041h,0efh	;9153   IF(F>=0)*(F<3)THENA=USR(F+48)
	defb 0ddh,028h,046h,0f1h,00fh,030h,029h,000h	;9163
; Lo elegido
	defw 09176h,2210	;916b   2210
	defb 08bh,046h,0f0h,014h,0dah,08eh,000h	;916f   IFF<3THENRETURN
; Cambia de chica
	defw 0918bh,2220	;9176   2220
	defb 08bh,04dh,024h,0efh,022h,0ceh,022h,0dah,041h,0efh,016h,03ah,053h,043h,0efh,041h	;917a   IFM$="ホ"THENA=5:SC=A
	defb 000h	;918a
; Cambia de chica
	defw 091a0h,2230	;918b   2230
	defb 08bh,04dh,024h,0efh,022h,0cbh,022h,0dah,041h,0efh,017h,03ah,053h,043h,0efh,041h	;918f   IFM$="ヒ"THENA=6:SC=A
	defb 000h	;919f
; Cambia de chica
	defw 091b5h,2240	;91a0   2240
	defb 08bh,04dh,024h,0efh,022h,0cch,022h,0dah,041h,0efh,018h,03ah,053h,043h,0efh,041h	;91a4   IFM$="フ"THENA=7:SC=A
	defb 000h	;91b4
; Otra orden
	defw 091bbh,2250	;91b5   2250
	defb 08eh,000h	;91b9   RETURN

; ===== LO ELEGIDO EN EL MENU =====
; La rutina que usan todos los verbos
	defw 091c7h,2260	;91bb   2260
	defb 08fh,02dh,02dh,02dh,073h,075h,062h,000h	;91bf   REM---sub

elige_y_contesta:
; Saca el menu y espera. F es cual, desde cero
	defw 091e6h,2270	;91c7   2270
	defb 08dh,00eh,03ah,00ch,03ah,046h,0efh,046h,0f2h,012h,03ah,04dh,024h,0efh,022h,022h	;91cb   GOSUB3130:F=F-1:M$="":IFCTHENF=-1:RETURN
	defb 03ah,08bh,043h,0dah,046h,0efh,0f2h,012h,03ah,08eh,000h	;91db
; Y M$, su letra
	defw 091fbh,2280	;91e6   2280
	defb 04dh,024h,0efh,0ffh,083h,028h,050h,052h,024h,02ch,046h,0f1h,012h,02ch,012h,029h	;91ea   M$=MID$(PR$,F+1,1)
	defb 000h	;91fa
; Ir al Le Blanc habiendo estado ya: directo a la puerta
	defw 09220h,2290	;91fb   2290
	defb 08bh,053h,043h,0f0h,0eeh,015h,0f6h,056h,043h,0efh,012h,0f6h,04dh,024h,0efh,022h	;91ff   IFSC<>4ANDVC=1ANDM$="ウ"ANDLKTHENA=4:SC=4:RETURN
	defb 0b3h,022h,0f6h,04ch,04bh,0dah,041h,0efh,015h,03ah,053h,043h,0efh,015h,03ah,08eh	;920f
	defb 000h	;921f
; Registrar el sosten tiene su mensaje
	defw 09243h,2300	;9220   2300
	defb 08bh,028h,056h,043h,0efh,013h,029h,0f3h,028h,053h,043h,0efh,016h,029h,0f3h,028h	;9224   IF(VC=2)*(SC=5)*(F=3)THENA=USR(113):RETURN
	defb 046h,0efh,014h,029h,0dah,041h,0efh,0ddh,028h,00fh,071h,029h,03ah,08eh,000h	;9234
; Lo que sigue es solo de COGER
	defw 09253h,2310	;9243   2310
	defb 08bh,020h,056h,043h,0f0h,0eeh,017h,0dah,00eh,038h,009h,000h	;9247   IF VC<>6THEN2360
; La foto ya estaba hecha
	defw 09287h,2320	;9253   2320
	defb 08bh,020h,053h,043h,0efh,012h,020h,0f6h,020h,04dh,024h,0efh,022h,0bfh,022h,020h	;9257   IF SC=1 AND M$="ソ" AND ST THENU$=USR1("クロキ「もう とりましたよ」"):RETURN
	defb 0f6h,020h,053h,054h,020h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0b8h,0dbh,0b7h	;9267
	defb 0a2h,0f3h,093h,020h,0e4h,0f8h,0efh,09ch,0e0h,0f6h,0a3h,022h,029h,03ah,08eh,000h	;9277
; Foto del muerto, sin folleto en la lista
	defw 092b3h,2330	;9287   2330
	defb 08bh,028h,053h,043h,0efh,012h,029h,0f3h,028h,046h,0efh,012h,029h,0f3h,028h,050h	;928b   IF(SC=1)*(F=1)*(PR$="ケソ")THENA=USR(18):ST=1:RETURN
	defb 052h,024h,0efh,022h,0b9h,0bfh,022h,029h,0dah,041h,0efh,0ddh,028h,00fh,012h,029h	;929b
	defb 03ah,053h,054h,0efh,012h,03ah,08eh,000h	;92ab
; El sosten, a Akemi y a Luna
	defw 092cfh,2340	;92b3   2340
	defb 08bh,028h,053h,043h,0efh,016h,029h,0f3h,028h,046h,0efh,013h,029h,0dah,041h,0efh	;92b7   IF(SC=5)*(F=2)THENA=USR(122):RETURN
	defb 0ddh,028h,00fh,07ah,029h,03ah,08eh,000h	;92c7
; El sosten, a Akemi y a Luna
	defw 092ebh,2350	;92cf   2350
	defb 08bh,028h,053h,043h,0efh,018h,029h,0f3h,028h,046h,0efh,013h,029h,0dah,041h,0efh	;92d3   IF(SC=7)*(F=2)THENA=USR(161):RETURN
	defb 0ddh,028h,00fh,0a1h,029h,03ah,08eh,000h	;92e3
; Mirar la postal: lo que acaba la cara
	defw 0930bh,2360	;92eb   2360
	defb 08bh,028h,056h,043h,0efh,018h,029h,0f3h,028h,053h,043h,0efh,01ah,029h,0f3h,028h	;92ef   IF(VC=7)*(SC=9)*(F=2)THENHH=1:RETURN
	defb 046h,0efh,013h,029h,0dah,048h,048h,0efh,012h,03ah,08eh,000h	;92ff
; Lo que sigue es solo de ENSENAR
	defw 0931ah,2370	;930b   2370
	defb 08bh,056h,043h,0f0h,0eeh,019h,0dah,00eh,060h,009h,000h	;930f   IFVC<>8THEN2400
; A la gente, la foto
	defw 09336h,2380	;931a   2380
	defb 08bh,028h,053h,043h,0efh,013h,029h,0f3h,028h,046h,0efh,012h,029h,0dah,041h,0efh	;931e   IF(SC=2)*(F=1)THENA=USR(47):RETURN
	defb 0ddh,028h,00fh,02fh,029h,03ah,08eh,000h	;932e
; Con el portero y la duena contesta la rutina del verbo
	defw 09347h,2390	;9336   2390
	defb 08bh,053h,043h,0efh,019h,0f7h,053h,043h,0efh,015h,0dah,08eh,000h	;933a   IFSC=8ORSC=4THENRETURN
; Y al llamar, tambien
	defw 09373h,2400	;9347   2400
	defb 08bh,028h,056h,043h,0efh,01ah,029h,0f3h,028h,028h,053h,043h,0efh,012h,029h,0f1h	;934b   IF(VC=9)*((SC=1)+(SC=4)+(SC=5)+(SC=6))THENRETURN
	defb 028h,053h,043h,0efh,015h,029h,0f1h,028h,053h,043h,0efh,016h,029h,0f1h,028h,053h	;935b
	defb 043h,0efh,017h,029h,029h,0dah,08eh,000h	;936b
; El mensaje que toca. Si devuelve un numero, es el sitio adonde se va
	defw 0938bh,2410	;9373   2410
	defb 041h,0efh,0ddh,028h,046h,0f1h,042h,041h,029h,03ah,08bh,041h,0dah,053h,043h,0efh	;9377   A=USR(F+BA):IFATHENSC=A:RETURN
	defb 041h,03ah,08eh,000h	;9387
; De la calle Sakae al Le Blanc
	defw 093b8h,2420	;938b   2420
	defb 08bh,028h,056h,043h,0efh,012h,029h,0f3h,028h,053h,043h,0efh,014h,029h,0f3h,028h	;938f   IF(VC=1)*(SC=3)*(F=3)THENA=4:SC=A:U$=USR1("|")
	defb 046h,0efh,014h,029h,0dah,041h,0efh,015h,03ah,053h,043h,0efh,041h,03ah,055h,024h	;939f
	defb 0efh,0ddh,012h,028h,022h,07ch,022h,029h,000h	;93af
; Lo que sigue es solo de REGISTRAR
	defw 093c7h,2430	;93b8   2430
	defb 08bh,056h,043h,0f0h,0eeh,013h,0dah,00eh,0c4h,009h,000h	;93bc   IFVC<>2THEN2500
; La ropa del muerto: aparece el folleto
	defw 093deh,2440	;93c7   2440
	defb 08bh,028h,053h,043h,0efh,012h,029h,0f3h,028h,046h,0efh,014h,029h,0dah,043h,054h	;93cb   IF(SC=1)*(F=3)THENCT=1
	defb 0efh,012h,000h	;93db
; El cadaver: le mataron de un tiro
	defw 093f5h,2450	;93de   2450
	defb 08bh,028h,053h,043h,0efh,012h,029h,0f3h,028h,046h,0efh,012h,029h,0dah,04bh,04bh	;93e2   IF(SC=1)*(F=1)THENKK=1
	defb 0efh,012h,000h	;93f2
; Cachear al portero, a Akemi y a Luna
	defw 0942dh,2460	;93f5   2460
	defb 08bh,028h,053h,043h,0efh,015h,029h,0f3h,028h,046h,0efh,012h,029h,0dah,055h,024h	;93f9   IF(SC=4)*(F=1)THENU$=USR1("|"):A=USR(83):U$=USR1("|"):A=USR(84)
	defb 0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,053h,029h	;9409
	defb 03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h	;9419
	defb 00fh,054h,029h,000h	;9429
; Cachear al portero, a Akemi y a Luna
	defw 09465h,2470	;942d   2470
	defb 08bh,028h,053h,043h,0efh,016h,029h,0f3h,028h,046h,0efh,013h,029h,0dah,055h,024h	;9431   IF(SC=5)*(F=2)THENU$=USR1("|"):A=USR(111):U$=USR1("|"):A=USR(112)
	defb 0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,06fh,029h	;9441
	defb 03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h	;9451
	defb 00fh,070h,029h,000h	;9461
; Cachear al portero, a Akemi y a Luna
	defw 0949dh,2480	;9465   2480
	defb 08bh,028h,053h,043h,0efh,018h,029h,0f3h,028h,046h,0efh,014h,029h,0dah,055h,024h	;9469   IF(SC=7)*(F=3)THENU$=USR1("|"):A=USR(151):U$=USR1("|"):A=USR(152)
	defb 0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,097h,029h	;9479
	defb 03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h	;9489
	defb 00fh,098h,029h,000h	;9499
; El bolso: aparece la postal
	defw 094b4h,2490	;949d   2490
	defb 08bh,028h,053h,043h,0efh,01ah,029h,0f3h,028h,046h,0efh,012h,029h,0dah,048h,054h	;94a1   IF(SC=9)*(F=1)THENHT=1
	defb 0efh,012h,000h	;94b1
; Lo que sigue es solo de BUSCAR
	defw 094c3h,2500	;94b4   2500
	defb 08bh,056h,043h,0f0h,0eeh,014h,0dah,00eh,0e2h,009h,000h	;94b8   IFVC<>3THEN2530
; Buscar a quien lo vio; y buscar el Le Blanc
	defw 094dah,2510	;94c3   2510
	defb 08bh,028h,053h,043h,0efh,012h,029h,0f3h,028h,046h,0efh,013h,029h,0dah,04bh,04bh	;94c7   IF(SC=1)*(F=2)THENKK=1
	defb 0efh,012h,000h	;94d7
; Buscar a quien lo vio; y buscar el Le Blanc
	defw 09503h,2520	;94da   2520
	defb 08bh,028h,053h,043h,0efh,014h,029h,0f3h,028h,04dh,024h,0efh,022h,0b3h,022h,029h	;94de   IF(SC=3)*(M$="ウ")THENA=4:SC=A:U$=USR1("|")
	defb 0dah,041h,0efh,015h,03ah,053h,043h,0efh,041h,03ah,055h,024h,0efh,0ddh,012h,028h	;94ee
	defb 022h,07ch,022h,029h,000h	;94fe
; La foto del muerto, hecha
	defw 09524h,2530	;9503   2530
	defb 08bh,028h,056h,043h,0efh,017h,029h,0f3h,028h,053h,043h,0efh,012h,029h,0f3h,028h	;9507   IF(VC=6)*(SC=1)*(M$="ソ")THENST=1
	defb 04dh,024h,0efh,022h,0bfh,022h,029h,0dah,053h,054h,0efh,012h,000h	;9517
; Luna ha visto la foto
	defw 09545h,2540	;9524   2540
	defb 08bh,028h,056h,043h,0efh,019h,029h,0f3h,028h,053h,043h,0efh,018h,029h,0f3h,028h	;9528   IF(VC=8)*(SC=7)*(M$="テ")THENRP=1
	defb 04dh,024h,0efh,022h,0c3h,022h,029h,0dah,052h,050h,0efh,012h,000h	;9538
; Akemi ha visto la placa
	defw 09566h,2550	;9545   2550
	defb 08bh,028h,056h,043h,0efh,019h,029h,0f3h,028h,053h,043h,0efh,016h,029h,0f3h,028h	;9549   IF(VC=8)*(SC=5)*(M$="ト")THENPT=1
	defb 04dh,024h,0efh,022h,0c4h,022h,029h,0dah,050h,054h,0efh,012h,000h	;9559
; Otra orden
	defw 0956ch,2560	;9566   2560
	defb 08eh,000h	;956a   RETURN

; ===== EL TELEFONO =====
; El verbo TELEFONEAR
	defw 09579h,2570	;956c   2570
	defb 08fh,02dh,02dh,02dh,0c3h,0deh,0ddh,0dch,000h	;9570   REM---デンワ

telefonear:
; A que numero? Olvida las teclas de antes
	defw 0959dh,2580	;9579   2580
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0b8h,0dbh,0b7h,0a2h,0e5h,0fdh,0eah,0deh,0fdh	;957d   U$=USR1("クロキ「なんばんに かけるんですか?」|")
	defb 0e6h,020h,096h,099h,0f9h,0fdh,0e3h,0deh,09dh,096h,03fh,0a3h,07ch,022h,029h,000h	;958d
; A que numero? Olvida las teclas de antes
	defw 095b0h,2590	;959d   2590
	defb 055h,0efh,0ddh,014h,028h,011h,029h,03ah,054h,04eh,024h,0efh,022h,022h,000h	;95a1   U=USR3(0):TN$=""
; Espera las cifras, hasta INTRO o diez
	defw 095beh,2600	;95b0   2600
	defb 053h,057h,0efh,013h,03ah,08dh,00eh,0bch,00ch,000h	;95b4   SW=2:GOSUB3260
; Se ha arrepentido
	defw 095c7h,2630	;95be   2630
	defb 08bh,043h,0dah,08eh,000h	;95c2   IFCTHENRETURN
; Cuantas cifras lleva
	defw 095e0h,2640	;95c7   2640
	defb 04ch,0efh,0ffh,092h,028h,054h,04eh,024h,029h,03ah,055h,024h,0efh,0ddh,012h,028h	;95cb   L=LEN(TN$):U$=USR1("|")
	defb 022h,07ch,022h,029h,000h	;95db
; Empieza por cero y es corto: comunica
	defw 09613h,2650	;95e0   2650
	defb 08bh,04ch,0f0h,01ah,020h,0f6h,020h,0ffh,081h,028h,054h,04eh,024h,02ch,012h,029h	;95e4   IFL<9 AND LEFT$(TN$,1)="0"THENU$=USR1("「プーップーッ」|"):GOTO2790
	defb 0efh,022h,030h,022h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0a2h,0cch,0dfh,0b0h	;95f4
	defb 0afh,0cch,0dfh,0b0h,0afh,0a3h,07ch,022h,029h,03ah,089h,00eh,0e6h,00ah,000h	;9604
; Demasiado largo: no existe
	defw 0963bh,2660	;9613   2660
	defb 08bh,028h,028h,04ch,0eeh,018h,029h,0f3h,028h,0ffh,081h,028h,054h,04eh,024h,02ch	;9617   IF((L>7)*(LEFT$(TN$,1)<>"0"))+(L>9)THEN2780
	defb 012h,029h,0f0h,0eeh,022h,030h,022h,029h,029h,0f1h,028h,04ch,0eeh,01ah,029h,0dah	;9627
	defb 00eh,0dch,00ah,000h	;9637
; Demasiado corto, y no es el 110
	defw 09657h,2670	;963b   2670
	defb 08bh,028h,04ch,0f0h,018h,029h,0f3h,028h,054h,04eh,024h,0f0h,0eeh,022h,031h,031h	;963f   IF(L<7)*(TN$<>"110")THEN2790
	defb 030h,022h,029h,0dah,00eh,0e6h,00ah,000h	;964f
; Da tono. El 486-8086 es el del folleto
	defw 09674h,2680	;9657   2680
	defb 08dh,00eh,05eh,00bh,03ah,08bh,054h,04eh,024h,0f0h,0eeh,022h,034h,038h,036h,038h	;965b   GOSUB2910:IFTN$<>"4868086"THEN2720
	defb 030h,038h,036h,022h,0dah,00eh,0a0h,00ah,000h	;966b
; El encargado de Le Blanc: por telefono no dice nada
	defw 09685h,2690	;9674   2690
	defb 041h,0efh,0ddh,028h,00fh,01bh,029h,03ah,08dh,00eh,0bah,00eh,000h	;9678   A=USR(27):GOSUB3770
; El encargado de Le Blanc: por telefono no dice nada
	defw 09696h,2700	;9685   2700
	defb 041h,0efh,0ddh,028h,00fh,01ch,029h,03ah,08dh,00eh,0bah,00eh,000h	;9689   A=USR(28):GOSUB3770
; El encargado de Le Blanc: por telefono no dice nada
	defw 096a4h,2710	;9696   2710
	defb 041h,0efh,0ddh,028h,00fh,01dh,029h,03ah,08eh,000h	;969a   A=USR(29):RETURN
; El 110, la policia: contesta el jefe superior
	defw 096bdh,2720	;96a4   2720
	defb 08bh,054h,04eh,024h,0efh,022h,031h,031h,030h,022h,0dah,041h,0efh,0ddh,028h,00fh	;96a8   IFTN$="110"THENA=USR(30):RETURN
	defb 01eh,029h,03ah,08eh,000h	;96b8
; Cualquier otro: suma la primera cifra y la ultima, y se queda con la de la derecha
	defw 096f5h,2740	;96bd   2740
	defb 054h,04eh,024h,0efh,0ffh,082h,028h,0ffh,093h,028h,0ffh,094h,028h,0ffh,081h,028h	;96c1   TN$=RIGHT$(STR$(VAL(LEFT$(TN$,1))+VAL(RIGHT$(TN$,1))),1):L=VAL(TN$)
	defb 054h,04eh,024h,02ch,012h,029h,029h,0f1h,0ffh,094h,028h,0ffh,082h,028h,054h,04eh	;96d1
	defb 024h,02ch,012h,029h,029h,029h,02ch,012h,029h,03ah,04ch,0efh,0ffh,094h,028h,054h	;96e1
	defb 04eh,024h,029h,000h	;96f1
; Con ella elige quien contesta
	defw 0970ch,2750	;96f5   2750
	defb 08ch,00eh,0d2h,00ah,03ah,082h,049h,0efh,011h,0d9h,04ch,03ah,087h,054h,04eh,024h	;96f9   RESTORE2770:FORI=0TOL:READTN$:NEXT
	defb 03ah,083h,000h	;9709
; Con ella elige quien contesta
	defw 0972ch,2760	;970c   2760
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0a2h,0cah,0b2h,020h,022h,0f1h,054h,04eh,024h	;9710   U$=USR1("「ハイ "+TN$):A=USR(31):RETURN
	defb 029h,03ah,041h,0efh,0ddh,028h,00fh,01fh,029h,03ah,08eh,000h	;9720
; Diez apellidos. Al menos cinco son de los autores, que firman al final de la cinta
	defw 0975dh,2770	;972c   2770
	defb 084h,0eeh,0f8h,092h,02ch,093h,094h,0e9h,02ch,0e9h,09eh,02ch,0f0h,0f4h,0e9h,02ch	;9730   DATAほりい,うえの,のせ,みやの,たにもと,はやさか,みとめ,もとやま,うえき,しおざき
	defb 0e0h,0e6h,0f3h,0e4h,02ch,0eah,0f4h,09bh,096h,02ch,0f0h,0e4h,0f2h,02ch,0f3h,0e4h	;9740
	defb 0f4h,0efh,02ch,093h,094h,097h,02ch,09ch,095h,09bh,0deh,097h,000h	;9750
; El numero marcado no existe
	defw 09795h,2780	;975d   2780
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0a2h,0b5h,0b6h,0b9h,0c6h,0c5h,08fh,0c0h,020h	;9761   U$=USR1("「オカケニナっタ デンワバンゴウハ ゲンザイ ツカワレテ オリマセン.」|")
	defb 0c3h,0deh,0ddh,0dch,0cah,0deh,0ddh,0bah,0deh,0b3h,0cah,020h,0b9h,0deh,0ddh,0bbh	;9771
	defb 0deh,0b2h,020h,0c2h,0b6h,0dch,0dah,0c3h,020h,0b5h,0d8h,0cfh,0beh,0ddh,02eh,0a3h	;9781
	defb 07ch,022h,029h,000h	;9791
; Cuatro pitidos, y Kuroki pide seriedad
	defw 097d6h,2790	;9795   2790
	defb 0c1h,022h,056h,031h,035h,04fh,04ch,046h,052h,034h,046h,052h,034h,046h,052h,034h	;9799   PLAY"V15OLFR4FR4FR4FR4":U$=USR1("クロキ「ボス まじめに やってくださいヨ」|"):GOTO2580
	defb 046h,052h,034h,022h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,0b8h,0dbh,0b7h,0a2h	;97a9
	defb 0ceh,0deh,0bdh,020h,0efh,09ch,0deh,0f2h,0e6h,020h,0f4h,08fh,0e3h,098h,0e0h,0deh	;97b9
	defb 09bh,092h,0d6h,0a3h,07ch,022h,029h,03ah,089h,00eh,014h,00ah,000h	;97c9

tono_de_llamada:
; Tres timbrazos, encendiendo y apagando la voz A
	defw 097fbh,2910	;97d6   2910
	defb 0c4h,011h,02ch,011h,03ah,0c4h,012h,02ch,012h,03ah,0c4h,019h,02ch,011h,03ah,0c4h	;97da   SOUND0,0:SOUND1,1:SOUND8,0:SOUND9,0:SOUND10,0:SOUND7,&HF8
	defb 01ah,02ch,011h,03ah,0c4h,00fh,00ah,02ch,011h,03ah,0c4h,018h,02ch,00ch,0f8h,000h	;97ea
	defb 000h	;97fa
; Tres timbrazos, encendiendo y apagando la voz A
	defw 09838h,2920	;97fb   2920
	defb 082h,049h,0efh,011h,0d9h,013h,03ah,082h,058h,0efh,011h,0d9h,00fh,019h,03ah,0c4h	;97ff   FORI=0TO2:FORX=0TO25:SOUND8,15:FORY=0TO12:NEXT Y:SOUND8,0:FOR Y=0 TO 12:NEXT Y:NEXT X
	defb 019h,02ch,00fh,00fh,03ah,082h,059h,0efh,011h,0d9h,00fh,00ch,03ah,083h,020h,059h	;980f
	defb 03ah,0c4h,019h,02ch,011h,03ah,082h,020h,059h,0efh,011h,020h,0d9h,020h,00fh,00ch	;981f
	defb 03ah,083h,020h,059h,03ah,083h,020h,058h,000h	;982f
; Tres timbrazos, encendiendo y apagando la voz A
	defw 0984fh,2930	;9838   2930
	defb 082h,05ah,0efh,011h,0d9h,01ch,084h,003h,03ah,083h,020h,05ah,03ah,083h,020h,049h	;983c   FORZ=0TO900:NEXT Z:NEXT I:RETURN
	defb 03ah,08eh,000h	;984c

; ===== LOS MENUS =====
; Que verbos valen
	defw 0985dh,2940	;984f   2940
	defb 08fh,02dh,02dh,02dh,056h,020h,053h,045h,054h,000h	;9853   REM---V SET

que_verbos_valen:
; Con las chicas no se mira ni se telefonea; en la pension no se pregunta ni se coge
	defw 0986dh,2950	;985d   2950
	defb 056h,0efh,012h,03ah,082h,049h,0efh,012h,0d9h,00fh,00ah,000h	;9861   V=1:FORI=1TO10
; Con las chicas no se mira ni se telefonea; en la pension no se pregunta ni se coge
	defw 09895h,2960	;986d   2960
	defb 08bh,028h,028h,053h,043h,0eeh,015h,029h,0f3h,028h,053h,043h,0f0h,019h,029h,029h	;9871   IF((SC>4)*(SC<8))*((I=7)+(I=10))THEN3010
	defb 0f3h,028h,028h,049h,0efh,018h,029h,0f1h,028h,049h,0efh,00fh,00ah,029h,029h,0dah	;9881
	defb 00eh,0c2h,00bh,000h	;9891
; Con las chicas no se mira ni se telefonea; en la pension no se pregunta ni se coge
	defw 098abh,2970	;9895   2970
	defb 08bh,028h,053h,043h,0efh,018h,029h,0f3h,028h,049h,0efh,01ah,029h,0dah,00eh,0c2h	;9899   IF(SC=7)*(I=9)THEN3010
	defb 00bh,000h	;98a9
; Con las chicas no se mira ni se telefonea; en la pension no se pregunta ni se coge
	defw 098ceh,2980	;98ab   2980
	defb 08bh,028h,053h,043h,0efh,019h,020h,0f7h,020h,053h,043h,0efh,01ah,029h,0f3h,028h	;98af   IF(SC=8 OR SC=9)*(I=5 OR I=6)THEN3010
	defb 049h,0efh,016h,020h,0f7h,020h,049h,0efh,017h,029h,0dah,00eh,0c2h,00bh,000h	;98bf
; Con las chicas no se mira ni se telefonea; en la pension no se pregunta ni se coge
	defw 098e9h,2990	;98ce   2990
	defb 08bh,053h,043h,0efh,01ah,020h,0f6h,028h,049h,0efh,015h,020h,0f7h,020h,049h,0efh	;98d2   IFSC=9 AND(I=4 OR I=8)THEN3010
	defb 019h,029h,0dah,00eh,0c2h,00bh,000h	;98e2
; Con las chicas no se mira ni se telefonea; en la pension no se pregunta ni se coge
	defw 098fbh,3000	;98e9   3000
	defb 056h,053h,028h,056h,029h,0efh,049h,03ah,056h,0efh,056h,0f1h,012h,000h	;98ed   VS(V)=I:V=V+1
; V, cuantos han quedado
	defw 09909h,3010	;98fb   3010
	defb 083h,03ah,056h,0efh,056h,0f2h,012h,03ah,08eh,000h	;98ff   NEXT:V=V-1:RETURN

menu_de_verbos:
; "`": borra la columna del menu
	defw 09918h,3020	;9909   3020
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;990d   U$=USR1("`")
; Un numero y el verbo en cada linea
	defw 09923h,3030	;9918   3030
	defb 082h,049h,0efh,012h,0d9h,056h,000h	;991c   FORI=1TOV
; Un numero y el verbo en cada linea
	defw 09947h,3040	;9923   3040
	defb 08bh,04ah,0efh,011h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,03ah	;9927   IFJ=0THENPRESET(152,I*8)::PRINT#1,RIGHT$(STR$(I),1)
	defb 091h,023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;9937
; Un numero y el verbo en cada linea
	defw 09967h,3050	;9947   3050
	defb 0c3h,028h,00fh,0a0h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;994b   PRESET(160,I*8):PRINT#1,":";V$(VS(I))
	defb 022h,03bh,056h,024h,028h,056h,053h,028h,049h,029h,029h,000h	;995b
; Un numero y el verbo en cada linea
	defw 0996dh,3060	;9967   3060
	defb 083h,000h	;996b   NEXT
; Con el mando, un asterisco en el primero
	defw 09989h,3070	;996d   3070
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;9971   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;9981
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 09992h,3080	;9989   3080
	defb 053h,057h,0efh,012h,000h	;998d   SW=1
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 099a0h,3090	;9992   3090
	defb 08bh,056h,0efh,00fh,00ah,0dah,00eh,026h,00ch,000h	;9996   IFV=10THEN3110
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 099b8h,3100	;99a0   3100
	defb 082h,049h,0efh,056h,0f1h,012h,0d9h,00fh,00ah,03ah,056h,053h,028h,049h,029h,0efh	;99a4   FORI=V+1TO10:VS(I)=0:NEXT
	defb 011h,03ah,083h,000h	;99b4
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 099beh,3110	;99b8   3110
	defb 08eh,000h	;99bc   RETURN
; El menu de cosas
	defw 099cbh,3120	;99be   3120
	defb 08fh,02dh,02dh,02dh,06fh,073h,065h,074h,000h	;99c2   REM---oset

menu_de_cosas:
; Cuantas hay
	defw 099ebh,3130	;99cb   3130
	defb 04fh,0efh,0ffh,092h,028h,050h,052h,024h,029h,03ah,082h,049h,0efh,012h,0d9h,00fh	;99cf   O=LEN(PR$):FORI=1TO10:OS(I)=0:NEXT
	defb 00ah,03ah,04fh,053h,028h,049h,029h,0efh,011h,03ah,083h,000h	;99df
; De cada letra, que cosa es
	defw 09a11h,3140	;99eb   3140
	defb 082h,049h,0efh,012h,0d9h,04fh,03ah,04fh,053h,028h,049h,029h,0efh,0ffh,095h,028h	;99ef   FORI=1TOO:OS(I)=ASC(MID$(PR$,I,1))-176:NEXT
	defb 0ffh,083h,028h,050h,052h,024h,02ch,049h,02ch,012h,029h,029h,0f2h,00fh,0b0h,03ah	;99ff
	defb 083h,000h	;9a0f
; Un numero y la cosa en cada linea
	defw 09a20h,3150	;9a11   3150
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;9a15   U$=USR1("`")
; Un numero y la cosa en cada linea
	defw 09a2bh,3160	;9a20   3160
	defb 082h,049h,0efh,012h,0d9h,04fh,000h	;9a24   FORI=1TOO
; Un numero y la cosa en cada linea
	defw 09a4eh,3170	;9a2b   3170
	defb 08bh,04ah,0efh,011h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h	;9a2f   IFJ=0THENPRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;9a3f
; Un numero y la cosa en cada linea
	defw 09a6eh,3180	;9a4e   3180
	defb 0c3h,028h,00fh,0a0h,02ch,019h,0f3h,049h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;9a52   PRESET(160,8*I):PRINT#1,":";O$(OS(I))
	defb 022h,03bh,04fh,024h,028h,04fh,053h,028h,049h,029h,029h,000h	;9a62
; Un numero y la cosa en cada linea
	defw 09a74h,3190	;9a6e   3190
	defb 083h,000h	;9a72   NEXT
; Con el mando, un asterisco en la primera
	defw 09a90h,3200	;9a74   3200
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;9a78   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;9a88
; SW a 0: es el menu de cosas
	defw 09a99h,3210	;9a90   3210
	defb 053h,057h,0efh,011h,000h	;9a94   SW=0
; Adonde? A quien? Que?
	defw 09ab8h,3220	;9a99   3220
	defb 08bh,056h,043h,0efh,012h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0e4h,0deh,09ah	;9a9d   IFVC=1THENU$=USR1("どこに? "):GOTO3250
	defb 0e6h,03fh,020h,022h,029h,03ah,089h,00eh,0b2h,00ch,000h	;9aad
; Adonde? A quien? Que?
	defw 09ad7h,3230	;9ab8   3230
	defb 08bh,056h,043h,0efh,01ah,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0e0h,0deh,0fah	;9abc   IFVC=9THENU$=USR1("だれを? "):GOTO3250
	defb 086h,03fh,020h,022h,029h,03ah,089h,00eh,0b2h,00ch,000h	;9acc
; Adonde? A quien? Que?
	defw 09aeah,3240	;9ad7   3240
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0e5h,0e6h,086h,03fh,020h,022h,029h,000h	;9adb   U$=USR1("なにを? ")

; ===== ESPERAR UNA TECLA =====

espera_respuesta:
; Olvida las teclas de antes
	defw 09af6h,3250	;9aea   3250
	defb 055h,0efh,0ddh,014h,028h,011h,029h,000h	;9aee   U=USR3(0)

hasta_que_elija:
; Hasta que haya algo elegido, o se arrepienta
	defw 09b0ah,3260	;9af6   3260
	defb 046h,0efh,011h,03ah,08dh,00eh,0dah,00ch,03ah,08bh,046h,0f1h,043h,0dah,08eh,000h	;9afa   F=0:GOSUB3290:IFF+CTHENRETURN
; Hasta que haya algo elegido, o se arrepienta
	defw 09b14h,3280	;9b0a   3280
	defb 089h,020h,00eh,0bch,00ch,000h	;9b0e   GOTO 3260

mira_teclado_y_mando:
; Con J se pasa al mando
	defw 09b27h,3290	;9b14   3290
	defb 08bh,028h,053h,057h,0f0h,0eeh,013h,029h,0f3h,04ah,0dah,00eh,08eh,00dh,000h	;9b18   IF(SW<>2)*JTHEN3470
; Mira el teclado
	defw 09b30h,3300	;9b27   3300
	defb 054h,04dh,0efh,011h,000h	;9b2b   TM=0
; Mira el teclado
	defw 09b44h,3310	;9b30   3310
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,022h,0dah,00eh,052h,00dh,000h	;9b34   I$=INKEY$:IFI$=""THEN3410
; J: a partir de ahora, con el mando
	defw 09b6ah,3320	;9b44   3320
	defb 08bh,053h,057h,0f0h,0eeh,013h,020h,0f6h,028h,049h,024h,0efh,022h,04ah,022h,0f7h	;9b48   IFSW<>2 AND(I$="J"ORI$="j")THENJ=1:GOTO 3430
	defb 049h,024h,0efh,022h,06ah,022h,029h,0dah,04ah,0efh,012h,03ah,089h,020h,00eh,066h	;9b58
	defb 00dh,000h	;9b68
; C: se arrepiente
	defw 09b8eh,3330	;9b6a   3330
	defb 08bh,049h,024h,0efh,022h,063h,022h,0f7h,049h,024h,0efh,022h,043h,022h,0dah,043h	;9b6e   IFI$="c"ORI$="C"THENC=1:U$=USR1("|"):RETURN
	defb 0efh,012h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08eh,000h	;9b7e
; INTRO acaba el numero de telefono
	defw 09ba8h,3332	;9b8e   3332
	defb 08bh,053h,057h,0efh,013h,0f6h,049h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0dah	;9b92   IFSW=2ANDI$=CHR$(13)THENF=1:RETURN
	defb 046h,0efh,012h,03ah,08eh,000h	;9ba2
; Solo valen las cifras; el 0 es el diez
	defw 09bc0h,3340	;9ba8   3340
	defb 08bh,049h,024h,0f0h,022h,030h,022h,0f7h,020h,049h,024h,0eeh,022h,039h,022h,0dah	;9bac   IFI$<"0"OR I$>"9"THEN3310
	defb 00eh,0eeh,00ch,000h	;9bbc
; Solo valen las cifras; el 0 es el diez
	defw 09bdch,3350	;9bc0   3350
	defb 08bh,053h,057h,0f0h,0eeh,013h,020h,0f6h,020h,049h,024h,0efh,022h,030h,022h,0dah	;9bc4   IFSW<>2 AND I$="0"THENI$="10"
	defb 049h,024h,0efh,022h,031h,030h,022h,000h	;9bd4
; Segun que menu sea
	defw 09bech,3360	;9bdc   3360
	defb 095h,053h,057h,089h,00eh,03eh,00dh,02ch,00eh,05dh,00dh,000h	;9be0   ONSWGOTO3390,3421
; La cosa elegida, y la escribe
	defw 09c06h,3370	;9bec   3370
	defb 046h,0efh,04fh,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;9bf0   F=OS(VAL(I$)):IFF=0THEN3410
	defb 011h,0dah,00eh,052h,00dh,000h	;9c00
; La cosa elegida, y la escribe
	defw 09c29h,3380	;9c06   3380
	defb 055h,024h,0efh,0ddh,012h,028h,04fh,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;9c0a   U$=USR1(O$(F)+"|"):F=VAL(I$):GOTO3420
	defb 03ah,046h,0efh,0ffh,094h,028h,049h,024h,029h,03ah,089h,00eh,05ch,00dh,000h	;9c1a
; El verbo elegido, y lo escribe
	defw 09c43h,3390	;9c29   3390
	defb 046h,0efh,056h,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;9c2d   F=VS(VAL(I$)):IFF=0THEN3410
	defb 011h,0dah,00eh,052h,00dh,000h	;9c3d
; El verbo elegido, y lo escribe
	defw 09c5dh,3400	;9c43   3400
	defb 055h,024h,0efh,0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;9c47   U$=USR1(V$(F)+"|"):GOTO3420
	defb 03ah,089h,00eh,05ch,00dh,000h	;9c57
; Ocho vueltas sin nada, y sale
	defw 09c73h,3410	;9c5d   3410
	defb 054h,04dh,0efh,054h,04dh,0f1h,012h,03ah,08bh,054h,04dh,0f0h,019h,0dah,00eh,0eeh	;9c61   TM=TM+1:IFTM<8THEN3310
	defb 00ch,000h	;9c71
; Listo
	defw 09c79h,3420	;9c73   3420
	defb 08eh,000h	;9c77   RETURN
; Otra cifra del telefono
	defw 09ca4h,3421	;9c79   3421
	defb 054h,04eh,024h,0efh,054h,04eh,024h,0f1h,049h,024h,03ah,055h,024h,0efh,0ddh,012h	;9c7d   TN$=TN$+I$:U$=USR1(I$):IFLEN(TN$)>10THENF=1:RETURN
	defb 028h,049h,024h,029h,03ah,08bh,0ffh,092h,028h,054h,04eh,024h,029h,0eeh,00fh,00ah	;9c8d
	defb 0dah,046h,0efh,012h,03ah,08eh,000h	;9c9d
; Otra cifra del telefono
	defw 09caah,3422	;9ca4   3422
	defb 08eh,000h	;9ca8   RETURN
; Tapa los numeros del menu
	defw 09cc3h,3430	;9caa   3430
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;9cae   LINE(152,0)-(159,119),1,BF
	defb 012h,02ch,042h,046h,000h	;9cbe
; El asterisco en el primero
	defw 09cdbh,3450	;9cc3   3450
	defb 053h,04ch,0efh,012h,03ah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h	;9cc7   SL=1:PRESET(152,8):PRINT#1,"*
	defb 02ch,022h,02ah,000h	;9cd7
; El asterisco en el primero
	defw 09ce3h,3470	;9cdb   3470
	defb 049h,0efh,011h,000h	;9cdf   I=0
; La palanca y el boton del mando 1
	defw 09cf7h,3480	;9ce3   3480
	defb 053h,0efh,0ffh,0a2h,028h,012h,029h,03ah,054h,0efh,0ffh,0a3h,028h,012h,029h,000h	;9ce7   S=STICK(1):T=STRIG(1)
; J: otra vez con el teclado
	defw 09d14h,3490	;9cf7   3490
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,04ah,022h,0f7h,020h,049h,024h	;9cfb   I$=INKEY$:IFI$="J"OR I$="j"THEN3700
	defb 0efh,022h,06ah,022h,0dah,00eh,074h,00eh,000h	;9d0b
; C o el segundo boton: se arrepiente
	defw 09d3eh,3495	;9d14   3495
	defb 08bh,049h,024h,0efh,022h,063h,022h,0f7h,049h,024h,0efh,022h,043h,022h,0f7h,0ffh	;9d18   IFI$="c"ORI$="C"ORSTRIG(3)THENC=1:U$=USR1("|"):RETURN
	defb 0a3h,028h,014h,029h,0dah,043h,0efh,012h,03ah,055h,024h,0efh,0ddh,012h,028h,022h	;9d28
	defb 07ch,022h,029h,03ah,08eh,000h	;9d38
; Nada, o solo la palanca
	defw 09d4dh,3500	;9d3e   3500
	defb 08bh,053h,0f1h,054h,0efh,011h,0dah,00eh,060h,00eh,000h	;9d42   IFS+T=0THEN3680
; Nada, o solo la palanca
	defw 09d5ah,3510	;9d4d   3510
	defb 08bh,054h,0efh,011h,0dah,00eh,0d4h,00dh,000h	;9d51   IFT=0THEN3540
; El boton: el que tiene el asterisco
	defw 09d7fh,3520	;9d5a   3520
	defb 08bh,053h,057h,0dah,020h,046h,0efh,056h,053h,028h,053h,04ch,029h,03ah,055h,024h	;9d5e   IFSWTHEN F=VS(SL):U$=USR1(V$(F)+"|"):RETURN
	defb 0efh,0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,08eh	;9d6e
	defb 000h	;9d7e
; El boton: el que tiene el asterisco
	defw 09da4h,3530	;9d7f   3530
	defb 046h,0efh,04fh,053h,028h,053h,04ch,029h,03ah,055h,024h,0efh,0ddh,012h,028h,04fh	;9d83   F=OS(SL):U$=USR1(O$(F)+"|"):F=SL:RETURN
	defb 024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,046h,0efh,053h,04ch,03ah,08eh	;9d93
	defb 000h	;9da3
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09dach,3540	;9da4   3540
	defb 03ah,08fh,0e6h,000h	;9da8   '
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09dbah,3550	;9dac   3550
	defb 08bh,053h,0f0h,0eeh,012h,0dah,00eh,01ah,00eh,000h	;9db0   IFS<>1THEN3610
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09dd3h,3560	;9dba   3560
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;9dbe   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;9dce
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09ddfh,3570	;9dd3   3570
	defb 053h,04ch,0efh,053h,04ch,0f2h,012h,000h	;9dd7   SL=SL-1
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09df3h,3580	;9ddf   3580
	defb 08bh,053h,04ch,0f0h,012h,020h,0f6h,020h,053h,057h,0dah,053h,04ch,0efh,056h,000h	;9de3   IFSL<1 AND SWTHENSL=V
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09e09h,3590	;9df3   3590
	defb 08bh,053h,04ch,0f0h,012h,020h,0f6h,020h,053h,057h,0efh,011h,0dah,053h,04ch,0efh	;9df7   IFSL<1 AND SW=0THENSL=O
	defb 04fh,000h	;9e07
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09e23h,3600	;9e09   3600
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;9e0d   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;9e1d
; Hacia abajo, lo mismo
	defw 09e31h,3610	;9e23   3610
	defb 08bh,053h,0f0h,0eeh,016h,0dah,00eh,056h,00eh,000h	;9e27   IFS<>5THEN3670
; Hacia abajo, lo mismo
	defw 09e4ah,3620	;9e31   3620
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;9e35   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;9e45
; Hacia abajo, lo mismo
	defw 09e56h,3630	;9e4a   3630
	defb 053h,04ch,0efh,053h,04ch,0f1h,012h,000h	;9e4e   SL=SL+1
; Hacia abajo, lo mismo
	defw 09e69h,3640	;9e56   3640
	defb 08bh,053h,04ch,0eeh,056h,0f6h,020h,053h,057h,0dah,053h,04ch,0efh,012h,000h	;9e5a   IFSL>VAND SWTHENSL=1
; Hacia abajo, lo mismo
	defw 09e7eh,3650	;9e69   3650
	defb 08bh,053h,04ch,0eeh,04fh,0f6h,020h,053h,057h,0efh,011h,0dah,053h,04ch,0efh,012h	;9e6d   IFSL>OAND SW=0THENSL=1
	defb 000h	;9e7d
; Hacia abajo, lo mismo
	defw 09e98h,3660	;9e7e   3660
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;9e82   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;9e92
; Cinco vueltas, y sale
	defw 09ea0h,3670	;9e98   3670
	defb 03ah,08fh,0e6h,000h	;9e9c   '
; Cinco vueltas, y sale
	defw 09eb3h,3680	;9ea0   3680
	defb 049h,0efh,049h,0f1h,012h,03ah,08bh,049h,0f0h,016h,0dah,00eh,098h,00dh,000h	;9ea4   I=I+1:IFI<5THEN3480
; Cinco vueltas, y sale
	defw 09eb9h,3690	;9eb3   3690
	defb 08eh,000h	;9eb7   RETURN
; Otra vez con los numeros
	defw 09ec1h,3700	;9eb9   3700
	defb 03ah,08fh,0e6h,000h	;9ebd   '
; Otra vez con los numeros
	defw 09edah,3710	;9ec1   3710
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;9ec5   LINE(152,0)-(159,119),1,BF
	defb 012h,02ch,042h,046h,000h	;9ed5
; Otra vez con los numeros
	defw 09eefh,3720	;9eda   3720
	defb 058h,0efh,04fh,03ah,08bh,053h,057h,0dah,058h,0efh,056h,03ah,089h,00eh,092h,00eh	;9ede   X=O:IFSWTHENX=V:GOTO3730
	defb 000h	;9eee
; Otra vez con los numeros
	defw 09efah,3730	;9eef   3730
	defb 082h,049h,0efh,012h,0d9h,058h,000h	;9ef3   FORI=1TOX
; Otra vez con los numeros
	defw 09f18h,3740	;9efa   3740
	defb 0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,0ffh,082h	;9efe   PRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;9f0e
; Otra vez con los numeros
	defw 09f27h,3750	;9f18   3750
	defb 083h,03ah,04ah,0efh,011h,03ah,089h,00eh,0dah,00ch,000h	;9f1c   NEXT:J=0:GOTO3290

; ===== ESPERAR Y LAS LISTAS =====
; Espera el boton
	defw 09f34h,3760	;9f27   3760
	defb 08fh,02dh,02dh,02dh,057h,041h,049h,054h,000h	;9f2b   REM---WAIT

espera_el_boton:
; "|" es un cambio de linea
	defw 09f53h,3770	;9f34   3770
	defb 0bdh,00fh,00fh,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,05bh,050h,055h,053h	;9f38   COLOR15:U$=USR1("|[PUSH SPACE]")
	defb 048h,020h,053h,050h,041h,043h,045h,05dh,022h,029h,000h	;9f48

boton_sin_letrero:
; La barra o el boton
	defw 09f6eh,3780	;9f53   3780
	defb 053h,0efh,0ffh,0a3h,028h,011h,029h,0f1h,0ffh,0a3h,028h,012h,029h,03ah,08bh,053h	;9f57   S=STRIG(0)+STRIG(1):IFS=0THEN3780
	defb 0efh,011h,0dah,00dh,052h,09fh,000h	;9f67
; La barra o el boton
	defw 09f7fh,3790	;9f6e   3790
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08eh,000h	;9f72   U$=USR1("|"):RETURN
; La barra o el boton
	defw 09f87h,3791	;9f7f   3791
	defb 03ah,08fh,0e6h,000h	;9f83   '
; La barra o el boton
	defw 09fa2h,3792	;9f87   3792
	defb 053h,0efh,0ffh,0a3h,028h,011h,029h,0f1h,0ffh,0a3h,028h,012h,029h,03ah,08bh,053h	;9f8b   S=STRIG(0)+STRIG(1):IFS=0THEN3780
	defb 0efh,011h,0dah,00eh,0c4h,00eh,000h	;9f9b
; La barra o el boton
	defw 09fa8h,3793	;9fa2   3793
	defb 08eh,000h	;9fa6   RETURN
; Los nombres de las cosas, en el orden de sus letras
	defw 09fc0h,3870	;9fa8   3870
	defb 08fh,02dh,02dh,02dh,020h,063h,06fh,06dh,020h,061h,072h,065h,061h,020h,063h,06ch	;9fac   REM--- com area clear
	defb 065h,061h,072h,000h	;9fbc
; Los nombres de las cosas, en el orden de sus letras
	defw 09fe8h,3880	;9fc0   3880
	defb 084h,0e0h,096h,0e0h,0deh,0e9h,0eah,0deh,0eah,0deh,02ch,09bh,096h,094h,0e4h,0deh	;9fc4   DATAたかだのばば,さかえどおり,ルブラン,はるみふとう,したい
	defb 095h,0f8h,02ch,0d9h,0cch,0deh,0d7h,0ddh,02ch,0eah,0f9h,0f0h,0ech,0e4h,093h,02ch	;9fd4
	defb 09ch,0e0h,092h,000h	;9fe4
; Los nombres de las cosas, en el orden de sus letras
	defw 0a012h,3890	;9fe8   3890
	defb 084h,09ch,092h,0fdh,02ch,09ch,0e0h,092h,0e9h,020h,093h,0fch,097h,0deh,02ch,09ch	;9fec   DATAしいん,したいの うわぎ,したいの ズボン,チラシ,もくげきしゃ
	defb 0e0h,092h,0e9h,020h,0bdh,0deh,0ceh,0deh,0ddh,02ch,0c1h,0d7h,0bch,02ch,0f3h,098h	;9ffc
	defb 099h,0deh,097h,09ch,08ch,000h	;a00c
; Los nombres de las cosas, en el orden de sus letras
	defw 0a038h,3900	;a012   3900
	defb 084h,0eah,0fdh,0e6h,0fdh,02ch,097h,08eh,093h,097h,02ch,0b6h,0deh,0b2h,0bch,0ach	;a016   DATAはんにん,きょうき,ガイシャのちじん,だんがん,しゃしん
	defb 0e9h,0e1h,09ch,0deh,0fdh,02ch,0e0h,0deh,0fdh,096h,0deh,0fdh,02ch,09ch,08ch,09ch	;a026
	defb 0fdh,000h	;a036
; Los nombres de las cosas, en el orden de sus letras
	defw 0a070h,3910	;a038   3910
	defb 084h,091h,0e0h,0f8h,0e9h,020h,0f6h,093h,09dh,02ch,0b6h,0deh,0b2h,0bch,0ach,0e9h	;a03c   DATAあたりの ようす,ガイシャの つま,したいのはっけんしゃ,ガイシャのしゃしん,けいさつ てちょう
	defb 020h,0e2h,0efh,02ch,09ch,0e0h,092h,0e9h,0eah,08fh,099h,0fdh,09ch,08ch,02ch,0b6h	;a04c
	defb 0deh,0b2h,0bch,0ach,0e9h,09ch,08ch,09ch,0fdh,02ch,099h,092h,09bh,0e2h,020h,0e3h	;a05c
	defb 0e1h,08eh,093h,000h	;a06c
; Los nombres de las cosas, en el orden de sus letras
	defw 0a0a7h,3920	;a070   3920
	defb 084h,0e0h,096h,0e0h,0deh,0f8h,08eh,096h,0fdh,02ch,0d9h,0cch,0deh,0d7h,0ddh,020h	;a074   DATAたかだりょかん,ルブラン てんない,みせの いりぐち,よびこみの ひと,ガイシャの こと
	defb 0e3h,0fdh,0e5h,092h,02ch,0f0h,09eh,0e9h,020h,092h,0f8h,098h,0deh,0e1h,02ch,0f6h	;a084
	defb 0ebh,0deh,09ah,0f0h,0e9h,020h,0ebh,0e4h,02ch,0b6h,0deh,0b2h,0bch,0ach,0e9h,020h	;a094
	defb 09ah,0e4h,000h	;a0a4
; Los nombres de las cosas, en el orden de sus letras
	defw 0a0c5h,3930	;a0a7   3930
	defb 084h,0b4h,0d0h,0b0h,0e9h,020h,09ah,0e4h,02ch,0b4h,0d0h,0b0h,02ch,0d9h,0c5h,02ch	;a0ab   DATAエミーの こと,エミー,ルナ,テーブル,アケミ
	defb 0c3h,0b0h,0cch,0deh,0d9h,02ch,0b1h,0b9h,0d0h,000h	;a0bb
; Los nombres de las cosas, en el orden de sus letras
	defw 0a0e9h,3940	;a0c5   3940
	defb 084h,0cbh,0deh,0b0h,0d9h,02ch,0d9h,0c5h,0e9h,020h,09ah,0e4h,02ch,0cch,0deh,0d7h	;a0c9   DATAビール,ルナの こと,ブラジャー,パンティー,おとこ
	defb 0bch,0deh,0ach,0b0h,02ch,0cah,0dfh,0ddh,0c3h,0a8h,0b0h,02ch,095h,0e4h,09ah,000h	;a0d9
; Los nombres de las cosas, en el orden de sus letras
	defw 0a10dh,3950	;a0e9   3950
	defb 084h,095h,096h,0f0h,02ch,0c0h,0c7h,0b7h,0e9h,020h,095h,097h,0f3h,0e9h,02ch,0edh	;a0ed   DATAおかみ,タヌキの おきもの,へやの なか,カバン,ハガキ
	defb 0f4h,0e9h,020h,0e5h,096h,02ch,0b6h,0cah,0deh,0ddh,02ch,0cah,0b6h,0deh,0b7h,000h	;a0fd
; Los diez verbos
	defw 0a13bh,3960	;a10d   3960
	defb 084h,092h,099h,02ch,09ch,0f7h,0edh,0deh,0fbh,02ch,09bh,096h,0deh,09eh,02ch,097h	;a111   DATAいけ,しらべろ,さがせ,ききこみ,きけ,とれ,みろ,みせろ,よべ,でんわ
	defb 097h,09ah,0f0h,02ch,097h,099h,02ch,0e4h,0fah,02ch,0f0h,0fbh,02ch,0f0h,09eh,0fbh	;a121
	defb 02ch,0f6h,0edh,0deh,02ch,0e3h,0deh,0fdh,0fch,000h	;a131

al_parar:
; Lo que haria CTRL y STOP: pitar
	defw 0a143h,10000	;a13b   10000
	defb 0c0h,03ah,08eh,000h	;a13f   BEEP:RETURN

musica_del_titulo:
; Las tres voces, tres compases por linea
	defw 0a19ch,20000	;a143   20000
	defb 0c1h,022h,074h,031h,033h,036h,06fh,034h,06ch,076h,031h,035h,065h,032h,02eh,066h	;a147   PLAY"t136o4lv15e2.fo5","t132v14    l8o3ao2ao3ao2ao3ao2ao3ao2a","t136l8v12o4cr8cr8cr8cr8
	defb 06fh,035h,022h,02ch,022h,074h,031h,033h,032h,076h,031h,034h,020h,020h,020h,020h	;a157
	defb 06ch,038h,06fh,033h,061h,06fh,032h,061h,06fh,033h,061h,06fh,032h,061h,06fh,033h	;a167
	defb 061h,06fh,032h,061h,06fh,033h,061h,06fh,032h,061h,022h,02ch,022h,074h,031h,033h	;a177
	defb 036h,06ch,038h,076h,031h,032h,06fh,034h,063h,072h,038h,063h,072h,038h,063h,072h	;a187
	defb 038h,063h,072h,038h,000h	;a197
; Las tres voces, tres compases por linea
	defw 0a1dbh,20010	;a19c   20010
	defb 0c1h,022h,074h,031h,033h,034h,065h,064h,06fh,034h,061h,036h,066h,036h,067h,036h	;a1a0   PLAY"t134edo4a6f6g6","o3ao2ao3ao2ao3ao2ao3ao2a","cr8cr8cr8cr8
	defb 022h,02ch,022h,06fh,033h,061h,06fh,032h,061h,06fh,033h,061h,06fh,032h,061h,06fh	;a1b0
	defb 033h,061h,06fh,032h,061h,06fh,033h,061h,06fh,032h,061h,022h,02ch,022h,063h,072h	;a1c0
	defb 038h,063h,072h,038h,063h,072h,038h,063h,072h,038h,000h	;a1d0
; Las tres voces, tres compases por linea
	defw 0a237h,20020	;a1db   20020
	defb 0c1h,022h,074h,031h,033h,038h,061h,02dh,032h,061h,031h,02eh,022h,02ch,022h,06fh	;a1df   PLAY"t138a-2a1.","o3bo2bo3bo2bo3bo2bo3bo2bo4d-o3d-o4d-o3d-o4d-o3d-o4d-o3d-","t138v14o4d1e1
	defb 033h,062h,06fh,032h,062h,06fh,033h,062h,06fh,032h,062h,06fh,033h,062h,06fh,032h	;a1ef
	defb 062h,06fh,033h,062h,06fh,032h,062h,06fh,034h,064h,02dh,06fh,033h,064h,02dh,06fh	;a1ff
	defb 034h,064h,02dh,06fh,033h,064h,02dh,06fh,034h,064h,02dh,06fh,033h,064h,02dh,06fh	;a20f
	defb 034h,064h,02dh,06fh,033h,064h,02dh,022h,02ch,022h,074h,031h,033h,038h,076h,031h	;a21f
	defb 034h,06fh,034h,064h,031h,065h,031h,000h	;a22f
; Las tres voces, tres compases por linea
	defw 0a265h,20030	;a237   20030
	defb 0c1h,022h,072h,034h,065h,032h,066h,022h,02ch,022h,06fh,034h,064h,06fh,033h,064h	;a23b   PLAY"r4e2f","o4do3do4do3do4do3do4do3d","g2f2
	defb 06fh,034h,064h,06fh,033h,064h,06fh,034h,064h,06fh,033h,064h,06fh,034h,064h,06fh	;a24b
	defb 033h,064h,022h,02ch,022h,067h,032h,066h,032h,000h	;a25b
; Las tres voces, tres compases por linea
	defw 0a29eh,20040	;a265   20040
	defb 0c1h,022h,074h,031h,033h,034h,06fh,035h,065h,064h,06fh,034h,061h,036h,066h,036h	;a269   PLAY"t134o5edo4a6f6g6","o4do3do4do3do4do3do4do3d","g2a2
	defb 067h,036h,022h,02ch,022h,06fh,034h,064h,06fh,033h,064h,06fh,034h,064h,06fh,033h	;a279
	defb 064h,06fh,034h,064h,06fh,033h,064h,06fh,034h,064h,06fh,033h,064h,022h,02ch,022h	;a289
	defb 067h,032h,061h,032h,000h	;a299
; Las tres voces, tres compases por linea
	defw 0a2e4h,20050	;a29e   20050
	defb 0c1h,022h,061h,02dh,031h,061h,02dh,031h,022h,02ch,022h,06fh,034h,065h,06fh,033h	;a2a2   PLAY"a-1a-1","o4eo3eo4eo3eo4eo3eo4eo3eo4v14e1","o5c2.c8c24d24c24o4b1
	defb 065h,06fh,034h,065h,06fh,033h,065h,06fh,034h,065h,06fh,033h,065h,06fh,034h,065h	;a2b2
	defb 06fh,033h,065h,06fh,034h,076h,031h,034h,065h,031h,022h,02ch,022h,06fh,035h,063h	;a2c2
	defb 032h,02eh,063h,038h,063h,032h,034h,064h,032h,034h,063h,032h,034h,06fh,034h,062h	;a2d2
	defb 031h,000h	;a2e2
; Ya
	defw 0a2eah,20060	;a2e4   20060
	defb 08eh,000h	;a2e8   RETURN

; No hay mas lineas
	defw 00000h	;a2ea

; Lo que habia en la memoria del autor: trozos de la primera version del programa, con su SAVE, y el cargador en BASIC
resto_1:
	defb 002h,049h,000h,00bh,000h,002h,053h,000h,000h,000h,002h,041h,000h,000h,000h,003h	;a2ec
	defb 056h,000h,024h,000h,001h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a2fc
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a30c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,04fh,000h,07eh,000h,001h,029h,000h	;a31c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a32c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a33c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a34c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a35c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a36c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a37c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a38c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,056h,053h,019h,000h	;a39c
	defb 001h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a3ac
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,04fh,053h,019h,000h,001h,00bh	;a3bc
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a3cc
	defb 000h,000h,000h,000h,000h,000h,000h,043h,043h,054h,031h,031h,031h,0edh,0a3h,0f6h	;a3dc
	defb 0a4h,000h,091h,0e2h,0ffh,000h,0deh,000h,000h,0e5h,0ffh,019h,080h,000h,000h,03ah	;a3ec
	defb 08fh,0e6h,073h,061h,076h,065h,022h,061h,063h,074h,031h,06dh,073h,078h,02eh,062h	;a3fc
	defb 061h,073h,000h,02bh,080h,001h,000h,092h,00fh,064h,02ch,00ch,0ffh,0a8h,03ah,0ach	;a40c
	defb 020h,041h,0f2h,05ah,000h,05ch,080h,002h,000h,03ah,08fh,0e6h,04fh,04eh,020h,053h	;a41c
	defb 054h,04fh,050h,020h,047h,04fh,053h,055h,042h,020h,031h,030h,030h,030h,030h,03ah	;a42c
	defb 053h,054h,04fh,050h,020h,04fh,04eh,03ah,050h,04fh,04bh,045h,020h,026h,048h,046h	;a43c
	defb 042h,042h,031h,02ch,030h,000h,070h,080h,005h,000h,082h,049h,0efh,012h,0d9h,00fh	;a44c
	defb 00ah,03ah,0cch,049h,02ch,022h,022h,03ah,083h,000h,091h,080h,028h,000h,086h,056h	;a45c
	defb 024h,028h,00fh,00ah,029h,02ch,04fh,024h,028h,00fh,028h,029h,02ch,056h,053h,028h	;a46c
	defb 00fh,00ah,029h,02ch,04fh,053h,028h,00fh,00ah,029h,000h,09eh,080h,029h,000h,097h	;a47c
	defb 020h,0ddh,011h,0efh,00ch,0c0h,0bah,000h,0abh,080h,02ah,000h,097h,020h,0ddh,012h	;a48c
	defb 0efh,00ch,0c3h,0bah,000h,0b8h,080h,02bh,000h,097h,020h,0ddh,013h,0efh,00ch,0c6h	;a49c
	defb 0bah,000h,0d0h,080h,02ch,000h,097h,020h,0ddh,014h,0efh,00ch,056h,001h,020h,03ah	;a4ac
	defb 03ah,08fh,0e6h,04bh,049h,04ch,042h,055h,046h,000h,0e7h,080h,082h,000h,0c5h,012h	;a4bc
	defb 03ah,0a0h,020h,00fh,020h,03ah,0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,03ah	;a4cc
	defb 000h,00fh,081h,08ch,000h,0d8h,020h,011h,02ch,015h,03ah,091h,022h,020h,020h,020h	;a4dc
	defb 020h,020h,03ch,03ch,020h,04ch,04fh,047h,020h,049h,000h,018h,078h,0f0h,070h,0e0h	;a4ec
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h	;a4fc
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a50c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a51c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a52c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,002h,001h,081h,080h,000h,000h	;a53c
	defb 000h,000h,080h,020h,080h,080h,0a0h,030h,020h,000h,000h,000h,000h,000h,000h,000h	;a54c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a55c
	defb 000h,000h,000h,000h,008h,002h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h	;a56c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,008h,000h,000h,000h	;a57c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,010h,010h,020h,060h,040h,061h	;a58c
	defb 041h,090h,080h,0c1h,0c0h,040h,030h,01ch,080h,018h,060h,0bch,02eh,01fh,01fh,01fh	;a59c
	defb 00bh,000h,000h,000h,000h,000h,000h,080h,080h,0e5h,0e5h,05fh,0e5h,05fh,0e5h,05fh	;a5ac
	defb 0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h	;a5bc
	defb 008h,0f3h,04dh,0fdh,092h,0f3h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h	;a5cc
	defb 042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh,0fdh	;a5dc
	defb 0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h	;a5ec
	defb 092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh,0fdh,092h,0f3h	;a5fc
	defb 010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,004h,0f3h,0c0h,004h,084h,002h,0c0h,0f1h	;a60c
	defb 010h,002h,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,0e5h,05fh,0e5h,05fh,0b1h,05fh	;a61c
	defb 026h,060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h	;a62c
	defb 04dh,0fdh,092h,0f3h,010h,0a0h,047h,002h,0c7h,0fch,080h,0a0h,004h,0f3h,0c0h,004h	;a63c
	defb 084h,002h,08bh,0f3h,091h,0e2h,0a4h,0a0h,080h,0a0h,008h,0f7h,04ch,01ah,036h,01ah	;a64c
	defb 05ch,0e8h,035h,035h,05fh,0a6h,0ffh,0e7h,016h,09ch,040h,0e8h,097h,001h,097h,032h	;a65c
	defb 025h,0f4h,073h,04ch,0f9h,000h,091h,048h,0aah,002h,0f9h,0a2h,001h,046h,08dh,000h	;a66c
	defb 000h,0beh,000h,0cbh,081h,065h,000h,000h,038h,020h,038h,020h,037h,020h,036h,020h	;a67c
	defb 035h,020h,034h,020h,033h,020h,032h,020h,031h,0b8h,034h,020h,034h,020h,033h,020h	;a68c
	defb 032h,020h,031h,032h,020h,031h,030h,020h,030h,020h,031h,030h,020h,039h,020h,038h	;a69c
	defb 020h,037h,020h,036h,020h,035h,020h,034h,020h,033h,020h,032h,020h,031h,0bfh,032h	;a6ac
	defb 020h,032h,020h,031h,0b9h,0bfh,036h,020h,031h,030h,020h,039h,020h,038h,020h,037h	;a6bc
	defb 020h,036h,020h,035h,020h,034h,020h,033h,020h,032h,020h,031h,0b9h,031h,020h,032h	;a6cc
	defb 020h,031h,0b9h,0bfh,036h,020h,031h,030h,020h,039h,0b8h,034h,031h,0edh,0a6h,0f6h	;a6dc
	defb 0a7h,000h,091h,0e2h,000h,000h,000h,000h,000h,000h,0ffh,014h,080h,064h,000h,03ah	;a6ec
	defb 08fh,0e6h,053h,041h,056h,045h,022h,04ch,04fh,041h,044h,045h,052h,000h,021h,080h	;a6fc
	defb 06eh,000h,092h,020h,00fh,014h,02ch,00ch,0ffh,0a5h,000h,03dh,080h,078h,000h,0c5h	;a70c
	defb 020h,012h,03ah,0a0h,020h,00fh,01eh,03ah,0bdh,020h,00fh,00fh,02ch,012h,02ch,012h	;a71c
	defb 03ah,09fh,03ah,0cch,020h,0ebh,000h,04ch,080h,082h,000h,0cfh,022h,046h,04fh,04eh	;a72c
	defb 054h,02eh,04fh,042h,04ah,000h,069h,080h,08ch,000h,0c9h,028h,018h,029h,0efh,011h	;a73c
	defb 03ah,0c9h,028h,016h,029h,0efh,00ch,000h,008h,03ah,0c9h,028h,017h,029h,0efh,00ch	;a74c
	defb 000h,00bh,000h,071h,080h,096h,000h,0c5h,020h,012h,000h,077h,080h,0a0h,000h,08ch	;a75c
	defb 000h,089h,080h,0aah,000h,082h,020h,049h,0efh,00ch,000h,0b0h,020h,0d9h,020h,00ch	;a76c
	defb 00ch,0b0h,000h,0a3h,080h,0b4h,000h,020h,087h,020h,044h,024h,03ah,098h,020h,049h	;a77c
	defb 02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h,029h,000h,0a9h,080h,0beh	;a78c
	defb 000h,083h,000h,0bch,080h,0c8h,000h,097h,020h,0ddh,0efh,00ch,000h,0b0h,03ah,041h	;a79c
	defb 0efh,0ddh,028h,011h,029h,000h,0c4h,080h,0d2h,000h,03ah,08fh,0e6h,000h,0e5h,080h	;a7ac
	defb 0dch,000h,0d8h,020h,016h,02ch,01ah,03ah,091h,022h,04ch,04fh,047h,020h,049h,04eh	;a7bc
	defb 020h,053h,04fh,046h,054h,020h,050h,052h,045h,053h,045h,04eh,054h,053h,000h,009h	;a7cc
	defb 081h,0e6h,000h,091h,020h,0dfh,014h,029h,03bh,022h,04fh,048h,04fh,054h,053h,055h	;a7dc
	defb 04bh,055h,020h,04eh,049h,020h,04bh,049h,059h,055h,000h,000h,000h,000h,0fch,000h	;a7ec
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a7fc
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a80c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a81c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a82c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a83c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a84c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a85c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a86c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a87c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a88c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a89c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8ac
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8bc
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8cc
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8dc
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8ec
	defb 000h,000h,000h,000h	;a8fc

; ===== LOS MENSAJES. Acaban en cero; el numero es el que usa el BASIC con USR =====
mensaje_0:
	defb 000h	;a900   vacio
mensaje_1:
	defb 02ah,032h,000h	;a901   devuelve 2: el sitio adonde se va
; 2: Solo con «calle Sakae»... En Chiba también hay una. ¿Cuál de ellas?
mensaje_2:
	defb 0a2h,0e0h,0e0h,0deh,020h,09bh,096h,094h,0e4h,0deh,095h,0f8h,0e0h,0deh,099h,0e3h	;a904   「ただ さかえどおりだけでは ちばにもあるし.. どこの さかえどおりですか?
	defb 0deh,0eah,020h,0e1h,0eah,0deh,0e6h,0f3h,091h,0f9h,09ch,02eh,02eh,020h,0e4h,0deh	;a914
	defb 09ah,0e9h,020h,09bh,096h,094h,0e4h,0deh,095h,0f8h,0e3h,0deh,09dh,096h,03fh,000h	;a924
; 3: No sé dónde está. Lo mejor será ir por la zona y buscar.
mensaje_3:
	defb 0a2h,0eah,0deh,09ch,08eh,096h,0deh,020h,0fch,096h,0f7h,0e5h,092h,0e9h,0e3h,0deh	;a934   「ばしょが わからないので、とりあえず その ちかくにいって さがしたほうが いいと おもいます
	defb 0a4h,0e4h,0f8h,091h,094h,09dh,0deh,020h,09fh,0e9h,020h,0e1h,096h,098h,0e6h,092h	;a944
	defb 08fh,0e3h,020h,09bh,096h,0deh,09ch,0e0h,0eeh,093h,096h,0deh,020h,092h,092h,0e4h	;a954
	defb 020h,095h,0f3h,092h,0efh,09dh,000h	;a964
; 4: Harumi es aquí...
mensaje_4:
	defb 0a2h,0eah,0f9h,0f0h,0eah,020h,09ah,09ah,0e3h,0deh,09dh,096h,0deh,02eh,02eh,000h	;a96b   「はるみは ここですが..
; 5: La víctima es un hombre de unos 50 años. Lleva muerto unos dos días.
mensaje_5:
	defb 0a2h,096h,0deh,092h,09ch,08ch,0eah,020h,035h,030h,09bh,092h,098h,0f7h,092h,0e9h	;a97b   「がいしゃは 50さいくらいの おとこで しご およそ ふつか というところです
	defb 020h,095h,0e4h,09ah,0e3h,0deh,020h,09ch,09ah,0deh,020h,095h,0f6h,09fh,020h,0ech	;a98b
	defb 0e2h,096h,020h,0e4h,092h,093h,0e4h,09ah,0fbh,0e3h,0deh,09dh,000h	;a99b
; 6: Lo echaron al mar, pero lo que lo mató fue una bala en el pecho.
mensaje_6:
	defb 0a2h,093h,0f0h,0e6h,020h,0e5h,099h,0deh,09ah,0efh,0fah,0e3h,020h,092h,0efh,09ch	;a9a8   「うみに なげこまれて いましたが ちょくせつの しいんは むねに うちこまれた だんがんでしょう
	defb 0e0h,096h,0deh,020h,0e1h,08eh,098h,09eh,0e2h,0e9h,020h,09ch,092h,0fdh,0eah,020h	;a9b8
	defb 0f1h,0e8h,0e6h,020h,093h,0e1h,09ah,0efh,0fah,0e0h,020h,0e0h,0deh,0fdh,096h,0deh	;a9c8
	defb 0fdh,0e3h,0deh,09ch,08eh,093h,000h	;a9d8
; 7: No lleva nada que diga quién es.
mensaje_7:
	defb 0a2h,0e4h,098h,0e6h,020h,0f0h,0f3h,0e4h,086h,020h,09ch,08eh,093h,0f2h,092h,09dh	;a9df   「とくに みもとを しょうめいするような ものは もっていません
	defb 0f9h,0f6h,093h,0e5h,020h,0f3h,0e9h,0eah,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh	;a9ef
	defb 000h	;a9ff
; 8: ¡Jefe! En el bolsillo había un folleto.
mensaje_8:
	defb 0a2h,0ceh,0deh,0bdh,020h,0ceh,0dfh,0b9h,0afh,0c4h,096h,0f7h,020h,0c1h,0d7h,0bch	;aa00   「ボス ポケットから チラシが でてきました
	defb 096h,0deh,020h,0e3h,0deh,0e3h,097h,0efh,09ch,0e0h,000h	;aa10
; 9: «Cabaret Le Blanc», dice. Es solo un folleto.
mensaje_9:
	defb 0a2h,0b7h,0ach,0cah,0deh,0dah,02dh,0a5h,0d9h,0cch,0deh,0d7h,0ddh,020h,0e4h,020h	;aa1b   「キャバレ-・ルブラン と ありますね.ただの チラシです
	defb 091h,0f8h,0efh,09dh,0e8h,02eh,0e0h,0e0h,0deh,0e9h,020h,0c1h,0d7h,0bch,0e3h,0deh	;aa2b
	defb 09dh,000h	;aa3b
; 10: Por aquí no pasa nadie. Casi seguro que no hubo testigos.
mensaje_10:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e6h,0eah,020h,0ebh,0e4h,0e4h,0deh,095h,0f8h,0f3h	;aa3d   「このあたりには ひとどおりもなく もくげきしゃの いた かのうせいは ほとんど ありません
	defb 0e5h,098h,020h,0f3h,098h,099h,0deh,097h,09ch,08ch,0e9h,020h,092h,0e0h,020h,096h	;aa4d
	defb 0e9h,093h,09eh,092h,0eah,020h,0eeh,0e4h,0fdh,0e4h,0deh,020h,091h,0f8h,0efh,09eh	;aa5d
	defb 0fdh,000h	;aa6d
; 11: Buscar al culpable es a lo que hemos venido, claro. Pero ¿cómo?
mensaje_11:
	defb 0a2h,0f3h,0e1h,0fbh,0fdh,020h,0eah,0fdh,0e6h,0fdh,086h,020h,09bh,096h,0deh,09dh	;aa6f   「もちろん はんにんを さがすのが もくてきですが.. でも どうやって?
	defb 0e9h,096h,0deh,020h,0f3h,098h,0e3h,097h,0e3h,0deh,09dh,096h,0deh,02eh,02eh,020h	;aa7f
	defb 0e3h,0deh,0f3h,020h,0e4h,0deh,093h,0f4h,08fh,0e3h,03fh,000h	;aa8f
; 12: El arma debió de ser una pistola del calibre 22, pero no sabemos dónde está.
mensaje_12:
	defb 0a2h,097h,08eh,093h,097h,0eah,020h,032h,032h,09ah,093h,099h,092h,0e9h,020h,0cbh	;aa9b   「きょうきは 22こうけいの ピストルだと おもわれますが それが どこにあるのか わかりません
	defb 0dfh,0bdh,0c4h,0d9h,0e0h,0deh,0e4h,020h,095h,0f3h,0fch,0fah,0efh,09dh,096h,0deh	;aaab
	defb 020h,09fh,0fah,096h,0deh,020h,0e4h,0deh,09ah,0e6h,091h,0f9h,0e9h,096h,020h,0fch	;aabb
	defb 096h,0f8h,0efh,09eh,0fdh,000h	;aacb
; 13: Mientras no sepamos quién es el muerto, no sé qué quiere que busque.
mensaje_13:
	defb 0a2h,0eeh,0e4h,099h,0e9h,020h,0f0h,0f3h,0e4h,096h,0deh,020h,0fch,096h,0f7h,0e5h	;aad1   「ほとけの みもとが わからないうちは さがせと いわれても..
	defb 092h,093h,0e1h,0eah,020h,09bh,096h,0deh,09eh,0e4h,020h,092h,0fch,0fah,0e3h,0f3h	;aae1
	defb 02eh,02eh,000h	;aaf1
; 14: Jefe, aquí solo hay policías.
mensaje_14:
	defb 0a2h,0ceh,0deh,0bdh,020h,09ah,09ah,0e6h,020h,092h,0f9h,0e9h,0eah,020h,09fh,093h	;aaf4   「ボス ここに いるのは そうさじん だけですよ
	defb 09bh,09ch,0deh,0fdh,020h,0e0h,0deh,099h,0e3h,0deh,09dh,0f6h,000h	;ab04
; 15: No hay a quien preguntar. Los muertos no hablan.
mensaje_15:
	defb 0a2h,097h,098h,0edh,0deh,097h,020h,091h,092h,0e3h,096h,0deh,020h,09ah,09ah,0e6h	;ab11   「きくべき あいてが ここには いません.したい は しゃべっては くれませんよ
	defb 0eah,020h,092h,0efh,09eh,0fdh,02eh,09ch,0e0h,092h,020h,0eah,020h,09ch,08ch,0edh	;ab21
	defb 0deh,08fh,0e3h,0eah,020h,098h,0fah,0efh,09eh,0fdh,0f6h,000h	;ab31
; 16: Sí, el folleto ya lo tengo.
mensaje_16:
	defb 0a2h,094h,094h,020h,0c1h,0d7h,0bch,0eah,020h,09dh,0e3h,0deh,0e6h,020h,0e3h,0e6h	;ab3d   「ええ チラシは すでに てにしています
	defb 09ch,0e3h,092h,0efh,09dh,000h	;ab4d
; 17: De eso se encarga el forense.
mensaje_17:
	defb 0a2h,09ch,0eeh,093h,096h,092h,0eeh,0deh,093h,0e9h,020h,0fah,0fdh,0e1h,08dh,093h	;ab53   「しほうかいぼうの れんちゅうが とりだして ほかんしておく はずです
	defb 096h,0deh,020h,0e4h,0f8h,0e0h,0deh,09ch,0e3h,020h,0eeh,096h,0fdh,09ch,0e3h,095h	;ab63
	defb 098h,020h,0eah,09dh,0deh,0e3h,0deh,09dh,000h	;ab73
; 18: ¡Ya entiendo! Le hacemos una foto de la cara y la vamos enseñando. ¡Allá va! ¡Clic!
mensaje_18:
	defb 0a2h,0e5h,0f9h,0eeh,0e4h,0deh,020h,09ch,0e0h,092h,0e9h,020h,096h,095h,09ch,0deh	;ab7c   「なるほど したいの かおじゃしんを とって それを ひとに みせてきくわけですね! では とります パチリ!
	defb 08ch,09ch,0fdh,086h,020h,0e4h,08fh,0e3h,020h,09fh,0fah,086h,020h,0ebh,0e4h,0e6h	;ab8c
	defb 020h,0f0h,09eh,0e3h,097h,098h,0fch,099h,0e3h,0deh,09dh,0e8h,021h,020h,0e3h,0deh	;ab9c
	defb 0eah,020h,0e4h,0f8h,0efh,09dh,020h,0cah,0dfh,0c1h,0d8h,021h,000h	;abac
; 19: Sí, llevo un rato mirándolo...
mensaje_19:
	defb 0a2h,094h,094h,020h,09bh,08fh,097h,096h,0f7h,020h,0f0h,0e3h,0efh,09dh,096h,0deh	;abb9   「ええ さっきから みてますが..
	defb 02eh,02eh,000h	;abc9
; 20: No hay ni un pescador. Es un sitio muy solitario.
mensaje_20:
	defb 0a2h,09ah,09ah,0eah,020h,0e2h,0f8h,0ebh,0deh,0e4h,020h,0e9h,020h,09dh,096h,0deh	;abcc   「ここは つりびと の すがたもなく ひじょうに さびしい ところです
	defb 0e0h,0f3h,0e5h,098h,020h,0ebh,09ch,0deh,08eh,093h,0e6h,020h,09bh,0ebh,0deh,09ch	;abdc
	defb 092h,020h,0e4h,09ah,0fbh,0e3h,0deh,09dh,000h	;abec
; 21: Entendido.
mensaje_21:
	defb 0a2h,0fch,096h,0f8h,0efh,09ch,0e0h,000h	;abf5   「わかりました
; 22: ENSEÑAR es para enseñarle algo a alguien. Si lo quiere ver usted, diga MIRAR.
mensaje_22:
	defb 0a2h,0f0h,09eh,0fbh,0eah,020h,0e0h,0deh,0fah,096h,0e6h,020h,0e5h,0e6h,096h,086h	;abfd   「みせろは だれかに なにかを みせるときの コマンドです.ボスが みたいときは ぼくに [みろ]と いってください
	defb 020h,0f0h,09eh,0f9h,0e4h,097h,0e9h,020h,0bah,0cfh,0ddh,0c4h,0deh,0e3h,0deh,09dh	;ac0d
	defb 02eh,0ceh,0deh,0bdh,096h,0deh,020h,0f0h,0e0h,092h,0e4h,097h,0eah,020h,0eeh,0deh	;ac1d
	defb 098h,0e6h,020h,05bh,0f0h,0fbh,05dh,0e4h,020h,092h,08fh,0e3h,098h,0e0h,0deh,09bh	;ac2d
	defb 092h,000h	;ac3d
; 23: No sé dónde está.
mensaje_23:
	defb 0a2h,0e4h,0deh,09ah,0e6h,092h,0f9h,0e9h,096h,020h,0fch,096h,0f8h,0efh,09eh,0fdh	;ac3f   「どこにいるのか わかりません
	defb 000h	;ac4f
; 24: Es el señor Takano, el que encontró el cadáver.
mensaje_24:
	defb 0a2h,09ch,0e0h,092h,086h,020h,0eah,08fh,099h,0fdh,09ch,0e0h,020h,0e0h,096h,0e9h	;ac50   「したいを はっけんした たかのさんです
	defb 09bh,0fdh,0e3h,0deh,09dh,000h	;ac60
; 25: Takano: Serían las diez de la mañana. Iba paseando y mirando el mar, y acabé aquí.
mensaje_25:
	defb 0e0h,096h,0e9h,09bh,0fdh,0a2h,099h,09bh,0e9h,020h,031h,030h,09ch,0deh,020h,09ah	;ac66   たかのさん「けさの 10じ ごろかなぁ、うみを みながら ふらふら あるいてたら こんなとこまで きちまってよ
	defb 0deh,0fbh,096h,0e5h,087h,0a4h,093h,0f0h,086h,020h,0f0h,0e5h,096h,0deh,0f7h,020h	;ac76
	defb 0ech,0f7h,0ech,0f7h,020h,091h,0f9h,092h,0e3h,0e0h,0f7h,020h,09ah,0fdh,0e5h,0e4h	;ac86
	defb 09ah,0efh,0e3h,0deh,020h,097h,0e1h,0efh,08fh,0e3h,0f6h,000h	;ac96
; 26: Takano: Al principio creí que flotaba una bolsa de basura grande. Miré bien ¡y tenía forma de persona! Me faltó tiempo para llamar a la policía. Y no sé más.
mensaje_26:
	defb 0e0h,096h,0e9h,09bh,0fdh,0a2h,09bh,092h,09ch,08eh,0eah,020h,095h,095h,097h,0e5h	;aca2   たかのさん「さいしょは おおきな ごみが うみに ういてるなぁと おもってたら よくみたら ひとの かたちを してるでねぇの!! んで あわてて けーさつに でんわしたんだ.オラが はなせるのは これくらいだなや
	defb 020h,09ah,0deh,0f0h,096h,0deh,020h,093h,0f0h,0e6h,020h,093h,092h,0e3h,0f9h,0e5h	;acb2
	defb 087h,0e4h,020h,095h,0f3h,08fh,0e3h,0e0h,0f7h,020h,0f6h,098h,0f0h,0e0h,0f7h,020h	;acc2
	defb 0ebh,0e4h,0e9h,020h,096h,0e0h,0e1h,086h,020h,09ch,0e3h,0f9h,0e3h,0deh,0e8h,08ah	;acd2
	defb 0e9h,021h,021h,020h,0fdh,0e3h,0deh,020h,091h,0fch,0e3h,0e3h,020h,099h,0b0h,09bh	;ace2
	defb 0e2h,0e6h,020h,0e3h,0deh,0fdh,0fch,09ch,0e0h,0fdh,0e0h,0deh,02eh,0b5h,0d7h,096h	;acf2
	defb 0deh,020h,0eah,0e5h,09eh,0f9h,0e9h,0eah,020h,09ah,0fah,098h,0f7h,092h,0e0h,0deh	;ad02
	defb 0e5h,0f4h,000h	;ad12
; 27: Le Blanc: Le Blanc, dígame. Ah, ¿la policía? Somos una casa honrada y de cuentas claras, aquí no hay nada raro...
mensaje_27:
	defb 0d9h,0cch,0deh,0d7h,0ddh,0a2h,0eah,092h,020h,0d9h,0cch,0deh,0d7h,0ddh,0e3h,0deh	;ad15   ルブラン「はい ルブランですが.あ こりゃ けーさつさんで? でも うちは めいろう かいけいが モットーで やましいことは なにも..
	defb 09dh,096h,0deh,02eh,091h,020h,09ah,0f8h,08ch,020h,099h,0b0h,09bh,0e2h,09bh,0fdh	;ad25
	defb 0e3h,0deh,03fh,020h,0e3h,0deh,0f3h,020h,093h,0e1h,0eah,020h,0f2h,092h,0fbh,093h	;ad35
	defb 020h,096h,092h,099h,092h,096h,0deh,020h,0d3h,0afh,0c4h,0b0h,0e3h,0deh,020h,0f4h	;ad45
	defb 0efh,09ch,092h,09ah,0e4h,0eah,020h,0e5h,0e6h,0f3h,02eh,02eh,000h	;ad55
; 28: Le Blanc: ¿Qué? ¿Un asesinato? ¿Que el muerto llevaba un folleto nuestro? Y yo qué quiere que le diga...
mensaje_28:
	defb 0d9h,0cch,0deh,0d7h,0ddh,0a2h,094h,0b0h,08fh,03fh,020h,09bh,0e2h,09ch,0deh,0fdh	;ad62   ルブラン「えーっ? さつじんじけん? ころされた ひとが うちの ビラを もってた? そんなこと いわれてもねぇ.
	defb 09ch,0deh,099h,0fdh,03fh,020h,09ah,0fbh,09bh,0fah,0e0h,020h,0ebh,0e4h,096h,0deh	;ad72
	defb 020h,093h,0e1h,0e9h,020h,0cbh,0deh,0d7h,086h,020h,0f3h,08fh,0e3h,0e0h,03fh,020h	;ad82
	defb 09fh,0fdh,0e5h,09ah,0e4h,020h,092h,0fch,0fah,0e3h,0f3h,0e8h,08ah,02eh,000h	;ad92
; 29: Le Blanc: Si viera una foto, a lo mejor me acordaba. Por teléfono no puedo decirle nada, señor policía. (Cuelga)
mensaje_29:
	defb 0d9h,0cch,0deh,0d7h,0ddh,0a2h,0e0h,0deh,092h,0e1h,020h,09fh,0e9h,0ebh,0e4h,0e9h	;ada1   ルブラン「だいち そのひとの しゃしんでも みれば なにか おもいだすかもしれませんが でんわじゃ なにも わかりませんよ けいじさん.(ガチャン)
	defb 020h,09ch,08ch,09ch,0fdh,0e3h,0deh,0f3h,020h,0f0h,0fah,0eah,0deh,020h,0e5h,0e6h	;adb1
	defb 096h,020h,095h,0f3h,092h,0e0h,0deh,09dh,096h,0f3h,09ch,0fah,0efh,09eh,0fdh,096h	;adc1
	defb 0deh,020h,0e3h,0deh,0fdh,0fch,09ch,0deh,08ch,020h,0e5h,0e6h,0f3h,020h,0fch,096h	;add1
	defb 0f8h,0efh,09eh,0fdh,0f6h,020h,099h,092h,09ch,0deh,09bh,0fdh,02eh,028h,0b6h,0deh	;ade1
	defb 0c1h,0ach,0ddh,029h,000h	;adf1
; 30: Jefe superior: Qué, ¿cómo va la investigación? ¡Ánimo, hombre! ¡Ja, ja, ja! (Cuelga)
mensaje_30:
	defb 099h,092h,09ch,09fh,093h,096h,0fdh,0a2h,0f4h,0b0h,020h,09fh,093h,09bh,0eah,020h	;adf6   けいしそうかん「やー そうさは すすんどるかねー? まあ がんばってくれよ わっはっはー(ガチャン)
	defb 09dh,09dh,0fdh,0e4h,0deh,0f9h,096h,0e8h,0b0h,03fh,020h,0efh,091h,020h,096h,0deh	;ae06
	defb 0fdh,0eah,0deh,08fh,0e3h,098h,0fah,0f6h,020h,0fch,08fh,0eah,08fh,0eah,0b0h,028h	;ae16
	defb 0b6h,0deh,0c1h,0ach,0ddh,029h,000h	;ae26
; 31: ... ¿Cómo? ¿La policía? ¿Un asesinato? ¡Y a mí qué me cuenta! ¡Déjeme en paz!
mensaje_31:
	defb 0e3h,0deh,09dh,096h,0deh,02eh,020h,094h,0a4h,099h,0b0h,09bh,0e2h,03fh,020h,09bh	;ae2d   ですが. え、けーさつ? さつじんじけん? うちには かんけーないでしょ! いいかげんにしてくださいよ!
	defb 0e2h,09ch,0deh,0fdh,09ch,0deh,099h,0fdh,03fh,020h,093h,0e1h,0e6h,0eah,020h,096h	;ae3d
	defb 0fdh,099h,0b0h,0e5h,092h,0e3h,0deh,09ch,08eh,021h,020h,092h,092h,096h,099h,0deh	;ae4d
	defb 0fdh,0e6h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0f6h,021h,000h	;ae5d
mensaje_32:
	defb 02ah,033h,000h	;ae69   devuelve 3: el sitio adonde se va
; 33: Creo que es la calle Sakae...
mensaje_33:
	defb 0a2h,0e0h,0ech,0deh,0fdh,020h,09bh,096h,094h,0e4h,0deh,095h,0f8h,0e0h,0deh,0e4h	;ae6c   「たぶん さかえどおりだと おもいますが..
	defb 020h,095h,0f3h,092h,0efh,09dh,096h,0deh,02eh,02eh,000h	;ae7c
; 34: Takadanobaba es aquí...
mensaje_34:
	defb 0a2h,0e0h,096h,0e0h,0deh,0e9h,0eah,0deh,0eah,0deh,0eah,020h,09ah,09ah,0e3h,0deh	;ae87   「たかだのばばは ここですが..
	defb 09dh,096h,0deh,02eh,02eh,000h	;ae97
mensaje_35:
	defb 02ah,031h,000h	;ae9d   devuelve 1: el sitio adonde se va
mensaje_36:
	defb 023h,009h,000h	;aea0   el mismo que el 9
mensaje_37:
	defb 023h,00bh,000h	;aea3   el mismo que el 11
mensaje_38:
	defb 023h,00ch,000h	;aea6   el mismo que el 12
mensaje_39:
	defb 023h,00dh,000h	;aea9   el mismo que el 13
mensaje_40:
	defb 023h,021h,000h	;aeac   el mismo que el 33
; 41: No he oído nada que tenga que ver con el caso.
mensaje_41:
	defb 0a2h,0e4h,098h,0e6h,020h,09ch,0deh,099h,0fdh,0e4h,020h,096h,0fdh,099h,092h,0e9h	;aeaf   「とくに じけんと かんけいのあるような はなしは きけませんでした
	defb 091h,0f9h,0f6h,093h,0e5h,020h,0eah,0e5h,09ch,0eah,020h,097h,099h,0efh,09eh,0fdh	;aebf
	defb 0e3h,0deh,09ch,0e0h,000h	;aecf
; 42: ¿Y a quién quiere que le pregunte, y qué?
mensaje_42:
	defb 0a2h,092h,08fh,0e0h,092h,020h,0e0h,0deh,0fah,0e6h,020h,0e5h,0e6h,086h,020h,097h	;aed4   「いったい だれに なにを きけって いうんですか?
	defb 099h,08fh,0e3h,020h,092h,093h,0fdh,0e3h,0deh,09dh,096h,03fh,000h	;aee4
; 43: Jefe, que no hemos venido de turismo. ¿Para qué quiere una foto de esto?
mensaje_43:
	defb 0a2h,0ceh,0deh,0bdh,020h,096h,0fdh,09ah,093h,086h,020h,09ch,0e6h,097h,0e0h,0fdh	;aef1   「ボス かんこうを しにきたんじゃないんですよ.こんなところを とって どうするんですか?
	defb 09ch,0deh,08ch,0e5h,092h,0fdh,0e3h,0deh,09dh,0f6h,02eh,09ah,0fdh,0e5h,0e4h,09ah	;af01
	defb 0fbh,086h,020h,0e4h,08fh,0e3h,020h,0e4h,0deh,093h,09dh,0f9h,0fdh,0e3h,0deh,09dh	;af11
	defb 096h,03fh,000h	;af21
mensaje_44:
	defb 023h,010h,000h	;af24   el mismo que el 16
mensaje_45:
	defb 023h,015h,000h	;af27   el mismo que el 21
; 46: Ya anochece. Delante de la estación está todo lleno de gente que vuelve a casa.
mensaje_46:
	defb 0a2h,09dh,0e3h,0deh,0e6h,020h,0f5h,093h,098h,0deh,0fah,02eh,020h,094h,097h,0efh	;af2a   「すでに ゆうぐれ. えきまえ は きたくするひとで ごったがえしています
	defb 094h,020h,0eah,020h,097h,0e0h,098h,09dh,0f9h,0ebh,0e4h,0e3h,0deh,020h,09ah,0deh	;af3a
	defb 08fh,0e0h,096h,0deh,094h,09ch,0e3h,092h,0efh,09dh,000h	;af4a
; 47: ¿Qué pretende, enseñársela a todo el que pase, como quien reparte propaganda?
mensaje_47:
	defb 0a2h,096h,0deh,092h,0e4h,093h,0e9h,020h,0cbh,0deh,0d7h,098h,0eah,0deh,0f8h,09ch	;af55   「がいとうの ビラくばりじゃあるまいし そんな てあたりしだいにみせて どうするきですか?
	defb 0deh,08ch,091h,0f9h,0efh,092h,09ch,020h,09fh,0fdh,0e5h,020h,0e3h,091h,0e0h,0f8h	;af65
	defb 09ch,0e0h,0deh,092h,0e6h,0f0h,09eh,0e3h,020h,0e4h,0deh,093h,09dh,0f9h,097h,0e3h	;af75
	defb 0deh,09dh,096h,03fh,000h	;af85
mensaje_48:
	defb 023h,017h,000h	;af8a   el mismo que el 23
mensaje_49:
	defb 023h,017h,000h	;af8d   el mismo que el 23
; 50: Ese hombre vive cerca de Harumi. No va a venir hasta aquí.
mensaje_50:
	defb 0a2h,096h,0fah,0eah,020h,0eah,0f9h,0f0h,0e1h,096h,098h,0e6h,020h,09dh,0fdh,0e3h	;af90   「かれは はるみちかくに すんでいます.こんなとこまでは きてくれないでしょう
	defb 0deh,092h,0efh,09dh,02eh,09ah,0fdh,0e5h,0e4h,09ah,0efh,0e3h,0deh,0eah,020h,097h	;afa0
	defb 0e3h,098h,0fah,0e5h,092h,0e3h,0deh,09ch,08eh,093h,000h	;afb0
mensaje_51:
	defb 0f2h,000h	;afbb   no lo pide nadie
; 52: La calle Sakae es esta...
mensaje_52:
	defb 0a2h,09bh,096h,094h,0e4h,0deh,095h,0f8h,0eah,020h,09ah,09ah,0e3h,0deh,09dh,096h	;afbd   「さかえどおりは ここですが
	defb 0deh,000h	;afcd
mensaje_53:
	defb 023h,022h,000h	;afcf   el mismo que el 34
mensaje_54:
	defb 02ah,031h,000h	;afd2   devuelve 1: el sitio adonde se va
; 55: ¡Ah, mire dónde estaba!
mensaje_55:
	defb 0a2h,0f4h,0b0h,020h,091h,0fdh,0e5h,0e4h,09ah,0fbh,0e6h,020h,091h,08fh,0e0h,000h	;afd5   「やー あんなところに あった
mensaje_56:
	defb 02ah,038h,000h	;afe5   devuelve 8: el sitio adonde se va
mensaje_57:
	defb 023h,009h,000h	;afe8   el mismo que el 9
mensaje_58:
	defb 023h,00bh,000h	;afeb   el mismo que el 11
mensaje_59:
	defb 023h,00ch,000h	;afee   el mismo que el 12
mensaje_60:
	defb 023h,00dh,000h	;aff1   el mismo que el 13
mensaje_61:
	defb 023h,037h,000h	;aff4   el mismo que el 55
; 62: He buscado y no lo encuentro. Habrá que ir preguntando a la gente.
mensaje_62:
	defb 0a2h,09bh,096h,0deh,09ch,0e0h,0e9h,0e3h,0deh,09dh,096h,0deh,020h,0f0h,0e2h,096h	;aff7   「さがしたのですが みつかりません. てあたりしだいに ひとに きくしか ありませんね
	defb 0f8h,0efh,09eh,0fdh,02eh,020h,0e3h,091h,0e0h,0f8h,09ch,0e0h,0deh,092h,0e6h,020h	;b007
	defb 0ebh,0e4h,0e6h,020h,097h,098h,09ch,096h,020h,091h,0f8h,0efh,09eh,0fdh,0e8h,000h	;b017
; 63: Dicen que el Le Blanc es bastante popular por aquí. Y que Emmy es muy mona, la número uno de la casa... je, je.
mensaje_63:
	defb 0a2h,0d9h,0cch,0deh,0d7h,0ddh,0eah,020h,09ah,0e9h,091h,0e0h,0f8h,0e3h,0deh,0eah	;b027   「ルブランは このあたりでは なかなか にんきのある みせらしいです.なかでも エミーちゃんがかわいくて おみせの No1だとか..むふふ
	defb 020h,0e5h,096h,0e5h,096h,020h,0e6h,0fdh,097h,0e9h,091h,0f9h,020h,0f0h,09eh,0f7h	;b037
	defb 09ch,092h,0e3h,0deh,09dh,02eh,0e5h,096h,0e3h,0deh,0f3h,020h,0b4h,0d0h,0b0h,0e1h	;b047
	defb 08ch,0fdh,096h,0deh,096h,0fch,092h,098h,0e3h,020h,095h,0f0h,09eh,0e9h,020h,04eh	;b057
	defb 06fh,031h,0e0h,0deh,0e4h,096h,02eh,02eh,0f1h,0ech,0ech,000h	;b067
; 64: Perdone, ¿hay por aquí una pensión Takada?
mensaje_64:
	defb 0a2h,09dh,0f0h,0efh,09eh,0fdh,020h,02eh,09ah,0e9h,0edh,0fdh,0e6h,020h,0e0h,096h	;b073   「すみません .このへんに たかだりょかんは ありませんか?
	defb 0e0h,0deh,0f8h,08eh,096h,0fdh,0eah,020h,091h,0f8h,0efh,09eh,0fdh,096h,03fh,000h	;b083
; 65: Peatón A: Ah, sí, a la vuelta de esa esquina.
mensaje_65:
	defb 0e2h,093h,09ah,093h,0e6h,0fdh,041h,0a2h,091h,091h,020h,09fh,0e9h,096h,0e4h,0deh	;b093   つうこうにんA「ああ そのかどを まがったとこですよ
	defb 086h,020h,0efh,096h,0deh,08fh,0e0h,0e4h,09ah,0e3h,0deh,09dh,0f6h,000h	;b0a3
mensaje_66:
	defb 023h,02ah,000h	;b0b1   el mismo que el 42
mensaje_67:
	defb 023h,02bh,000h	;b0b4   el mismo que el 43
mensaje_68:
	defb 023h,010h,000h	;b0b7   el mismo que el 16
; 69: Es una zona de cabarets. Aunque al lado de Kabukicho, en Shinjuku, se queda en poca cosa.
mensaje_69:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0eah,020h,0b7h,0ach,0cah,0deh,0dah,0b0h,0e5h,0e4h	;b0ba   「このあたりは キャバレーなどが たちならぶ かんらくがいです.でも しんじゅくの かぶきちょうよりは だいぶ おちますね
	defb 0deh,096h,0deh,020h,0e0h,0e1h,0e5h,0f7h,0ech,0deh,020h,096h,0fdh,0f7h,098h,096h	;b0ca
	defb 0deh,092h,0e3h,0deh,09dh,02eh,0e3h,0deh,0f3h,020h,09ch,0fdh,09ch,0deh,08dh,098h	;b0da
	defb 0e9h,020h,096h,0ech,0deh,097h,0e1h,08eh,093h,0f6h,0f8h,0eah,020h,0e0h,0deh,092h	;b0ea
	defb 0ech,0deh,020h,095h,0e1h,0efh,09dh,0e8h,000h	;b0fa
mensaje_70:
	defb 023h,015h,000h	;b103   el mismo que el 21
mensaje_71:
	defb 023h,02fh,000h	;b106   el mismo que el 47
mensaje_72:
	defb 023h,02fh,000h	;b109   el mismo que el 47
mensaje_73:
	defb 023h,017h,000h	;b10c   el mismo que el 23
mensaje_74:
	defb 023h,017h,000h	;b10f   el mismo que el 23
mensaje_75:
	defb 023h,032h,000h	;b112   el mismo que el 50
mensaje_76:
	defb 02ah,031h,000h	;b115   devuelve 1: el sitio adonde se va
mensaje_77:
	defb 02ah,035h,000h	;b118   devuelve 5: el sitio adonde se va
mensaje_78:
	defb 02ah,032h,000h	;b11b   devuelve 2: el sitio adonde se va
mensaje_79:
	defb 02ah,033h,000h	;b11e   devuelve 3: el sitio adonde se va
; 80: El Le Blanc es aquí...
mensaje_80:
	defb 0a2h,0d9h,0cch,0deh,0d7h,0ddh,0eah,020h,09ah,09ah,0e3h,0deh,09dh,096h,0deh,02eh	;b121   「ルブランは ここですが..
	defb 02eh,000h	;b131
; 81: La entrada de un cabaret corriente. No parece un club de socios ni nada así.
mensaje_81:
	defb 0a2h,09ah,0deh,098h,020h,0ech,0e2h,0b0h,0e9h,020h,0b7h,0ach,0cah,0deh,0dah,0b0h	;b133   「ごく ふつーの キャバレーの いりぐちで かいいんせいとかの ふんいきは ありません
	defb 0e9h,020h,092h,0f8h,098h,0deh,0e1h,0e3h,0deh,020h,096h,092h,092h,0fdh,09eh,092h	;b143
	defb 0e4h,096h,0e9h,020h,0ech,0fdh,092h,097h,0eah,020h,091h,0f8h,0efh,09eh,0fdh,000h	;b153
; 82: Déjeme que le registre la ropa.
mensaje_82:
	defb 0a2h,0e1h,08eh,08fh,0e4h,020h,092h,0ech,098h,086h,020h,09ch,0f7h,0edh,0deh,09bh	;b163   「ちょっと いふくを しらべさせてください
	defb 09eh,0e3h,098h,0e0h,0deh,09bh,092h,000h	;b173
; 83: Portero: ¡Ay, que me hace cosquillas! ¡Ji, ji, ji!
mensaje_83:
	defb 0f6h,0ebh,0deh,09ah,0f0h,0a2h,0ebh,08ch,087h,020h,098h,09dh,098h,0deh,08fh,0e0h	;b17b   よびこみ「ひゃぁ くすぐったい ふぇーっふぇっ
	defb 092h,020h,0ech,08ah,0b0h,08fh,0ech,08ah,08fh,000h	;b18b
; 84: Jefe, no lleva nada raro...
mensaje_84:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e5h,0e6h,0f3h,020h,096h,0fch,08fh,0e0h,0f3h,0e9h,0eah	;b195   「ボス なにも かわったものは もっていませんが..
	defb 020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;b1a5
mensaje_85:
	defb 023h,00bh,000h	;b1b2   el mismo que el 11
mensaje_86:
	defb 023h,00ch,000h	;b1b5   el mismo que el 12
mensaje_87:
	defb 023h,00dh,000h	;b1b8   el mismo que el 13
mensaje_88:
	defb 023h,03fh,000h	;b1bb   el mismo que el 63
; 89: Portero: Pues no conozco a nadie a quien quisieran matar...
mensaje_89:
	defb 0f6h,0ebh,0deh,09ah,0f0h,0a2h,09bh,091h,020h,09ah,0fbh,09bh,0fah,0f9h,0f6h,093h	;b1be   よびこみ「さあ ころされるような ひとは ちじんに こころあたりは ないが..
	defb 0e5h,020h,0ebh,0e4h,0eah,020h,0e1h,09ch,0deh,0fdh,0e6h,020h,09ah,09ah,0fbh,091h	;b1ce
	defb 0e0h,0f8h,0eah,020h,0e5h,092h,096h,0deh,02eh,02eh,000h	;b1de
; 90: Portero: Esa chica es un poco simple, pero tiene más conversación que las demás.
mensaje_90:
	defb 0f6h,0ebh,0deh,09ah,0f0h,0a2h,091h,0e9h,09ah,0eah,020h,0e1h,08eh,08fh,0e4h,020h	;b1e9   よびこみ「あのこは ちょっと あたまがよわいが ふつうの おんなのこより はなせるぜ
	defb 091h,0e0h,0efh,096h,0deh,0f6h,0fch,092h,096h,0deh,020h,0ech,0e2h,093h,0e9h,020h	;b1f9
	defb 095h,0fdh,0e5h,0e9h,09ah,0f6h,0f8h,020h,0eah,0e5h,09eh,0f9h,09eh,0deh,000h	;b209
; 91: Portero: Oiga, no me apunte con la cámara, señor policía. ¡Que lo deje, le digo!
mensaje_91:
	defb 0f6h,0ebh,0deh,09ah,0f0h,0a2h,099h,092h,09ch,0deh,09bh,0fdh,020h,0b6h,0d2h,0d7h	;b218   よびこみ「けいじさん カメラをむけるのは よしてくれよ おい!やめろったら!!
	defb 086h,0f1h,099h,0f9h,0e9h,0eah,020h,0f6h,09ch,0e3h,098h,0fah,0f6h,020h,095h,092h	;b228
	defb 021h,0f4h,0f2h,0fbh,08fh,0e0h,0f7h,021h,021h,000h	;b238
; 92: Como puede ver, no hay nada que llame la atención.
mensaje_92:
	defb 0a2h,0f0h,0e3h,0e9h,020h,0e4h,093h,0f8h,0e3h,0deh,09dh,02eh,0e4h,098h,0e6h,020h	;b242   「みての とうりです.とくに きになるところは ありませんが..
	defb 097h,0e6h,0e5h,0f9h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h,0efh,09eh,0fdh,096h,0deh	;b252
	defb 02eh,02eh,000h	;b262
; 93: Portero: Ah, de este me acuerdo. Lo atendió Luna.
mensaje_93:
	defb 0f6h,0ebh,0deh,09ah,0f0h,0a2h,091h,091h,020h,09ah,0e9h,0ebh,0e4h,0e5h,0f7h,020h	;b265   よびこみ「ああ このひとなら おぼえてます.たしか ルナちゃんが ついたひとだ
	defb 095h,0eeh,0deh,094h,0e3h,0efh,09dh,02eh,0e0h,09ch,096h,020h,0d9h,0c5h,0e1h,08ch	;b275
	defb 0fdh,096h,0deh,020h,0e2h,092h,0e0h,0ebh,0e4h,0e0h,0deh,000h	;b285
; 94: Portero: Anda, si son de la policía.
mensaje_94:
	defb 0f6h,0ebh,0deh,09ah,0f0h,0a2h,095h,08fh,020h,09ah,0f8h,08ch,020h,099h,0b0h,09bh	;b291   よびこみ「おっ こりゃ けーさつの かたで
	defb 0e2h,0e9h,020h,096h,0e0h,0e3h,0deh,000h	;b2a1
; 95: Portero: Hombre, a estas alturas me enseña eso. Si en cuanto le vi ya supe que era policía.
mensaje_95:
	defb 0f6h,0ebh,0deh,09ah,0f0h,0a2h,0f4h,0e0h,0deh,0e5h,0b0h,020h,092h,0efh,09bh,0f7h	;b2a9   よびこみ「やだなー いまさら そんなもの みせて.ひとめ みたときから けいじさんだって わかってましたよ
	defb 020h,09fh,0fdh,0e5h,0f3h,0e9h,020h,0f0h,09eh,0e3h,02eh,0ebh,0e4h,0f2h,020h,0f0h	;b2b9
	defb 0e0h,0e4h,097h,096h,0f7h,020h,099h,092h,09ch,0deh,09bh,0fdh,0e0h,0deh,08fh,0e3h	;b2c9
	defb 020h,0fch,096h,08fh,0e3h,0efh,09ch,0e0h,0f6h,000h	;b2d9
mensaje_96:
	defb 023h,017h,000h	;b2e3   el mismo que el 23
mensaje_97:
	defb 023h,017h,000h	;b2e6   el mismo que el 23
mensaje_98:
	defb 023h,032h,000h	;b2e9   el mismo que el 50
; 99: ¿Puede llamar a Luna?
mensaje_99:
	defb 0a2h,0d9h,0c5h,0e1h,08ch,0fdh,086h,020h,0f6h,0fdh,0e3h,0deh,098h,0fah,0efh,09dh	;b2ec   「ルナちゃんを よんでくれますか?
	defb 096h,03fh,000h	;b2fc
; 100: ¿Puede llamar a Emmy?
mensaje_100:
	defb 0a2h,0b4h,0d0h,0b0h,0e1h,08ch,0fdh,086h,020h,0f6h,0fdh,0e3h,0deh,098h,0fah,0efh	;b2ff   「エミーちゃんを よんでくれますか?
	defb 09dh,096h,03fh,000h	;b30f
; 101: Portero: Luna está dentro.
mensaje_101:
	defb 0f6h,0ebh,0deh,09ah,0f0h,0a2h,0d9h,0c5h,0e1h,08ch,0fdh,0e5h,0f7h,020h,0e5h,096h	;b313   よびこみ「ルナちゃんなら なかに いるよ
	defb 0e6h,020h,092h,0f9h,0f6h,000h	;b323
; 102: Portero: Emmy está dentro.
mensaje_102:
	defb 0f6h,0ebh,0deh,09ah,0f0h,0a2h,0b4h,0d0h,0b0h,0e1h,08ch,0fdh,0e5h,0f7h,020h,0e5h	;b329   よびこみ「エミーちゃんなら なかに いるよ
	defb 096h,0e6h,020h,092h,0f9h,0f6h,000h	;b339
; 103: Akemi: ¡Hola, soy Akemi! Uy, qué jovencito... Akemi se va a enamorar.
mensaje_103:
	defb 0b1h,0b9h,0d0h,0a2h,09ah,0fdh,0e6h,0e1h,0eah,020h,0b1h,0b9h,0d0h,0e3h,0deh,0b0h	;b340   アケミ「こんにちは アケミでーす.あら おにーさん おわかいのねっ アケミ ほれちゃいそ
	defb 09dh,02eh,091h,0f7h,020h,095h,0e6h,0b0h,09bh,0fdh,020h,095h,0fch,096h,092h,0e9h	;b350
	defb 0e8h,08fh,020h,0b1h,0b9h,0d0h,020h,0eeh,0fah,0e1h,08ch,092h,09fh,000h	;b360
mensaje_104:
	defb 02ah,033h,000h	;b36e   devuelve 3: el sitio adonde se va
mensaje_105:
	defb 02ah,034h,000h	;b371   devuelve 4: el sitio adonde se va
mensaje_106:
	defb 02ah,032h,000h	;b374   devuelve 2: el sitio adonde se va
mensaje_107:
	defb 02ah,031h,000h	;b377   devuelve 1: el sitio adonde se va
; 108: No veo nada especial...
mensaje_108:
	defb 0a2h,0e4h,098h,0e6h,020h,096h,0fch,08fh,0e0h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h	;b37a   「とくに かわったところは ありませんが..
	defb 0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;b38a
mensaje_109:
	defb 023h,06ch,000h	;b392   el mismo que el 108
; 110: Oye, déjame que te registre un momento.
mensaje_110:
	defb 0a2h,0e8h,094h,020h,0e1h,08eh,08fh,0e4h,020h,097h,0f0h,086h,020h,09ch,0f7h,0edh	;b395   「ねえ ちょっと きみを しらべさせて もらうよ
	defb 0deh,09bh,09eh,0e3h,020h,0f3h,0f7h,093h,0f6h,000h	;b3a5
; 111: Akemi: Ji, ji, qué cosquillas. Ay, ahí no. ¡Te digo que ahí no!
mensaje_111:
	defb 0b1h,0b9h,0d0h,0a2h,093h,0ech,020h,098h,09dh,098h,0deh,08fh,0e0h,092h,0fch,02eh	;b3af   アケミ「うふ くすぐったいわ.あ そこは だめ.だめったらぁ..あん
	defb 091h,020h,09fh,09ah,0eah,020h,0e0h,0deh,0f2h,02eh,0e0h,0deh,0f2h,08fh,0e0h,0f7h	;b3bf
	defb 087h,02eh,02eh,091h,0fdh,000h	;b3cf
; 112: Jefe, tenía un busto estupendo...
mensaje_112:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e5h,096h,0e5h,096h,020h,095h,092h,09ch,09fh,0b0h,0e5h	;b3d5   「ボス なかなか おいしそーな バストでした
	defb 020h,0cah,0deh,0bdh,0c4h,0e3h,0deh,09ch,0e0h,000h	;b3e5
; 113: Mmm... ¡qué rica! Jefe, no parece que lleve veneno.
mensaje_113:
	defb 0a2h,093h,0b0h,0fdh,020h,093h,0efh,092h,08fh,08fh,021h,020h,0ceh,0deh,0bdh,020h	;b3ef   「うーん うまいっっ! ボス べつに どくは はいってないようですよ
	defb 0edh,0deh,0e2h,0e6h,020h,0e4h,0deh,098h,0eah,020h,0eah,092h,08fh,0e3h,0e5h,092h	;b3ff
	defb 0f6h,093h,0e3h,0deh,09dh,0f6h,000h	;b40f
mensaje_114:
	defb 023h,00bh,000h	;b416   el mismo que el 11
mensaje_115:
	defb 023h,00ch,000h	;b419   el mismo que el 12
mensaje_116:
	defb 023h,00dh,000h	;b41c   el mismo que el 13
; 117: Jefe, cuando sea a una sola persona, ordene PREGUNTAR.
mensaje_117:
	defb 0a2h,0ceh,0deh,0bdh,020h,0ebh,0e4h,0f8h,086h,020h,091h,092h,0e3h,0e6h,09dh,0f9h	;b41f   「ボス ひとりを あいてにする ばあいは [きけ]と めいれいしてください
	defb 020h,0eah,0deh,091h,092h,0eah,020h,05bh,097h,099h,05dh,0e4h,020h,0f2h,092h,0fah	;b42f
	defb 092h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,000h	;b43f
; 118: Akemi: Anda, deja eso y vamos a hablar de cosas más divertidas.
mensaje_118:
	defb 0b1h,0b9h,0d0h,0a2h,0e8h,094h,020h,09fh,0fdh,0e5h,09ah,0e4h,0f6h,0f8h,020h,0f3h	;b448   アケミ「ねえ そんなことより もっと たのしい おはなしをしましょ
	defb 08fh,0e4h,020h,0e0h,0e9h,09ch,092h,020h,095h,0eah,0e5h,09ch,086h,09ch,0efh,09ch	;b458
	defb 08eh,000h	;b468
mensaje_119:
	defb 023h,076h,000h	;b46a   el mismo que el 118
mensaje_120:
	defb 023h,076h,000h	;b46d   el mismo que el 118
; 121: Akemi: Uy, fotos no, por favor.
mensaje_121:
	defb 0b1h,0b9h,0d0h,0a2h,091h,0f7h,020h,09ch,08ch,09ch,0fdh,0eah,020h,096h,0fdh,0edh	;b470   アケミ「あら しゃしんは かんべんね
	defb 0deh,0fdh,0e8h,000h	;b480
; 122: Jefe, ya se ha olvidado de a qué vinimos. En cuanto sale una chica, mire cómo se pone. Qué hombre.
mensaje_122:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e2h,092h,0e6h,020h,091h,0e5h,0e0h,0eah,020h,09ch,0deh	;b484   「ボス ついに あなたは じぶんの しめいを わすれましたね.ちょっと おんなのこが でてくると すぐこれなんだから..こまったもんです.
	defb 0ech,0deh,0fdh,0e9h,020h,09ch,0f2h,092h,086h,020h,0fch,09dh,0fah,0efh,09ch,0e0h	;b494
	defb 0e8h,02eh,0e1h,08eh,08fh,0e4h,020h,095h,0fdh,0e5h,0e9h,09ah,096h,0deh,020h,0e3h	;b4a4
	defb 0deh,0e3h,098h,0f9h,0e4h,020h,09dh,098h,0deh,09ah,0fah,0e5h,0fdh,0e0h,0deh,096h	;b4b4
	defb 0f7h,02eh,02eh,09ah,0efh,08fh,0e0h,0f3h,0fdh,0e3h,0deh,09dh,02eh,000h	;b4c4
; 123: Akemi: Vaya, qué señor más soso. ¿Es tu padre?
mensaje_123:
	defb 0b1h,0b9h,0d0h,0a2h,0edh,0b0h,020h,09ch,099h,0e0h,020h,095h,09ch,0deh,0b0h,09bh	;b4d2   アケミ「へー しけた おじーさん これ あなたの おとうさんなの?
	defb 0fdh,020h,09ah,0fah,020h,091h,0e5h,0e0h,0e9h,020h,095h,0e4h,093h,09bh,0fdh,0e5h	;b4e2
	defb 0e9h,03fh,000h	;b4f2
; 124: Akemi: Ah, ¿sois policías? Vaya... Conque era eso... ¡Largo! ¡Que os vayáis, he dicho!
mensaje_124:
	defb 0b1h,0b9h,0d0h,0a2h,091h,0f7h,020h,091h,0e5h,0e0h,0e0h,0e1h,020h,099h,092h,09ch	;b4f5   アケミ「あら あなたたち けいじなの? そう.. そうなの... かえってよ! かえってったら!
	defb 0deh,0e5h,0e9h,03fh,020h,09fh,093h,02eh,02eh,020h,09fh,093h,0e5h,0e9h,02eh,02eh	;b505
	defb 02eh,020h,096h,094h,08fh,0e3h,0f6h,021h,020h,096h,094h,08fh,0e3h,08fh,0e0h,0f7h	;b515
	defb 021h,000h	;b525
; 125: Akemi: ¡Iros ya! ¡No quiero saber nada!
mensaje_125:
	defb 0b1h,0b9h,0d0h,0a2h,096h,094h,08fh,0e3h,0f6h,020h,0f3h,093h,092h,0f4h,021h,021h	;b527   アケミ「かえってよ もういや!!
	defb 000h	;b537
mensaje_126:
	defb 02ah,036h,000h	;b538   devuelve 6: el sitio adonde se va
mensaje_127:
	defb 02ah,037h,000h	;b53b   devuelve 7: el sitio adonde se va
; 128: Emmy: Mucho gusto. Yo soy Emmy.
mensaje_128:
	defb 0b4h,0d0h,0b0h,0a2h,0cah,0bch,0deh,0d2h,0cfh,0bch,0c3h,020h,0b1h,0c0h,0bch,020h	;b53e   エミー「ハジメマシテ アタシ エミー ヨ
	defb 0b4h,0d0h,0b0h,020h,0d6h,000h	;b54e
mensaje_129:
	defb 02ah,033h,000h	;b554   devuelve 3: el sitio adonde se va
mensaje_130:
	defb 02ah,034h,000h	;b557   devuelve 4: el sitio adonde se va
mensaje_131:
	defb 02ah,032h,000h	;b55a   devuelve 2: el sitio adonde se va
mensaje_132:
	defb 02ah,031h,000h	;b55d   devuelve 1: el sitio adonde se va
; 133: Emmy: REGISTRAR es palabra difícil. Yo no entiendo.
mensaje_133:
	defb 0b4h,0d0h,0b0h,0a2h,0bch,0d7h,0cdh,0deh,0dbh,020h,0c5h,0ddh,0c3h,020h,0d1h,0bdh	;b560   エミー「シラベロ ナンテ ムズカシイコトバ ワカラナイワ
	defb 0deh,0b6h,0bch,0b2h,0bah,0c4h,0cah,0deh,020h,0dch,0b6h,0d7h,0c5h,0b2h,0dch,000h	;b570
; 134: Emmy: Tú eres un pervertido, ¿verdad?
mensaje_134:
	defb 0b4h,0d0h,0b0h,0a2h,0b1h,0c5h,0c0h,020h,0cdh,0ddh,0c0h,0b2h,0c5h,0ddh,0c3h,0deh	;b580   エミー「アナタ ヘンタイナンデショ
	defb 0bch,0aeh,000h	;b590
; 135: Emmy: Podrías contarme cosas de SONDEAR, ¿no?
mensaje_135:
	defb 0b4h,0d0h,0b0h,0a2h,0bah,0d0h,020h,0c6h,020h,0c2h,0b2h,0c3h,020h,0b5h,0bch,0b4h	;b593   エミー「コミ ニ ツイテ オシエテクレテモ イイデショ
	defb 0c3h,0b8h,0dah,0c3h,0d3h,020h,0b2h,0b2h,0c3h,0deh,0bch,0aeh,000h	;b5a3
; 136: Emmy: Contigo no quiero.
mensaje_136:
	defb 0b4h,0d0h,0b0h,0a2h,0b1h,0c5h,0c0h,0c4h,0bch,0deh,0ach,020h,0b2h,0d4h,000h	;b5b0   エミー「アナタトジャ イヤ
; 137: Emmy: ¡Hala! ¡No me digas!
mensaje_137:
	defb 0b4h,0d0h,0b0h,0a2h,0b4h,0b0h,020h,0b3h,0afh,0bfh,0b0h,000h	;b5bf   エミー「エー ウッソー
; 138: Emmy: Primero tengo que consultarlo con mi madre.
mensaje_138:
	defb 0b4h,0d0h,0b0h,0a2h,0cah,0cah,0c4h,020h,0bfh,0b3h,0c0h,0deh,0ddh,020h,0bch,0c3h	;b5cb   エミー「ハハト ソウダン シテカラ ニ シマス
	defb 0b6h,0d7h,020h,0c6h,020h,0bch,0cfh,0bdh,000h	;b5db
mensaje_139:
	defb 02ah,035h,000h	;b5e4   devuelve 5: el sitio adonde se va
mensaje_140:
	defb 02ah,037h,000h	;b5e7   devuelve 7: el sitio adonde se va
; 141: Luna: ¿Qué querrá de mí un policía?
mensaje_141:
	defb 0d9h,0c5h,0a2h,099h,092h,09ch,0deh,09bh,0fdh,096h,0deh,020h,091h,0e0h,09ch,0e6h	;b5ea   ルナ「けいじさんが あたしに なんの ようなのかしら
	defb 020h,0e5h,0fdh,0e9h,020h,0f6h,093h,0e5h,0e9h,096h,09ch,0f7h,000h	;b5fa
mensaje_142:
	defb 02ah,033h,000h	;b607   devuelve 3: el sitio adonde se va
mensaje_143:
	defb 02ah,034h,000h	;b60a   devuelve 4: el sitio adonde se va
mensaje_144:
	defb 02ah,032h,000h	;b60d   devuelve 2: el sitio adonde se va
mensaje_145:
	defb 02ah,031h,000h	;b610   devuelve 1: el sitio adonde se va
; 146: Creo que está por aquí cerca, pero ¿dónde?
mensaje_146:
	defb 0a2h,09ah,0e9h,020h,0e1h,096h,098h,0e0h,0deh,0e4h,020h,095h,0f3h,092h,0efh,09dh	;b613   「この ちかくだと おもいますが どこに あるのでしょうか..
	defb 096h,0deh,020h,0e4h,0deh,09ah,0e6h,020h,091h,0f9h,0e9h,0e3h,0deh,09ch,08eh,093h	;b623
	defb 096h,02eh,02eh,000h	;b633
mensaje_147:
	defb 023h,06ch,000h	;b637   el mismo que el 108
mensaje_148:
	defb 023h,06ch,000h	;b63a   el mismo que el 108
mensaje_149:
	defb 023h,071h,000h	;b63d   el mismo que el 113
; 150: Oye, déjame que te registre un momento.
mensaje_150:
	defb 0a2h,0e8h,094h,020h,0e1h,08eh,08fh,0e4h,020h,097h,0f0h,086h,020h,09ch,0f7h,0edh	;b640   「ねえ ちょっと きみを しらべさせて もらうよ
	defb 0deh,09bh,09eh,0e3h,020h,0f3h,0f7h,093h,0f6h,000h	;b650
; 151: Luna: ¡Señor policía! ¿Pero qué se cree que he hecho yo?
mensaje_151:
	defb 0d9h,0c5h,0a2h,099h,092h,09ch,0deh,09bh,0fdh,021h,020h,092h,08fh,0e0h,092h,020h	;b65a   ルナ「けいじさん! いったい わたしが なにをしたと いうんです!
	defb 0fch,0e0h,09ch,096h,0deh,020h,0e5h,0e6h,086h,09ch,0e0h,0e4h,020h,092h,093h,0fdh	;b66a
	defb 0e3h,0deh,09dh,021h,000h	;b67a
; 152: Jefe, no tiene marcas de pinchazos.
mensaje_152:
	defb 0a2h,0ceh,0deh,0bdh,020h,0bch,0ach,0cch,0deh,0e9h,020h,091h,0e4h,0e5h,0e4h,0deh	;b67f   「ボス シャブの あとなどは ありませんねぇ
	defb 0eah,020h,091h,0f8h,0efh,09eh,0fdh,0e8h,08ah,000h	;b68f
mensaje_153:
	defb 023h,00bh,000h	;b699   el mismo que el 11
mensaje_154:
	defb 023h,00ch,000h	;b69c   el mismo que el 12
mensaje_155:
	defb 023h,00dh,000h	;b69f   el mismo que el 13
mensaje_156:
	defb 023h,075h,000h	;b6a2   el mismo que el 117
; 157: Luna: No sé de qué asesinato me habla, pero de mi gente no ha desaparecido nadie.
mensaje_157:
	defb 0d9h,0c5h,0a2h,099h,092h,09ch,0deh,09bh,0fdh,020h,09bh,0e2h,09ch,0deh,0fdh,09ch	;b6a5   ルナ「けいじさん さつじんじけんか しりませんけど さいきん わたしの まわりに いなくなったひとなんて いなくてよ
	defb 0deh,099h,0fdh,096h,020h,09ch,0f8h,0efh,09eh,0fdh,099h,0e4h,0deh,020h,09bh,092h	;b6b5
	defb 097h,0fdh,020h,0fch,0e0h,09ch,0e9h,020h,0efh,0fch,0f8h,0e6h,020h,092h,0e5h,098h	;b6c5
	defb 0e5h,08fh,0e0h,0ebh,0e4h,0e5h,0fdh,0e3h,020h,092h,0e5h,098h,0e3h,0f6h,000h	;b6d5
; 158: Luna: Era muy pesado. ¡Me propuso ir a su pensión al acabar! ¡De eso nada!
mensaje_158:
	defb 0d9h,0c5h,0a2h,091h,0e9h,0ebh,0e4h,08fh,0e0h,0f7h,020h,09dh,09ah,0deh,098h,020h	;b6e4   ルナ「あのひとったら すごく しつこくて みせがおわってから おれの りょかんに こないかですって! じょうだんじゃないわっ!
	defb 09ch,0e2h,09ah,098h,0e3h,020h,0f0h,09eh,096h,0deh,095h,0fch,08fh,0e3h,096h,0f7h	;b6f4
	defb 020h,095h,0fah,0e9h,020h,0f8h,08eh,096h,0fdh,0e6h,020h,09ah,0e5h,092h,096h,0e3h	;b704
	defb 0deh,09dh,08fh,0e3h,021h,020h,09ch,0deh,08eh,093h,0e0h,0deh,0fdh,09ch,0deh,08ch	;b714
	defb 0e5h,092h,0fch,08fh,021h,000h	;b724
; 159: Luna: ¿Qué pensión? A ver... Ah, sí. Creo que dijo la pensión Takada.
mensaje_159:
	defb 0d9h,0c5h,0a2h,094h,08fh,03fh,020h,09fh,0e9h,020h,0f8h,08eh,096h,0fdh,03fh,020h	;b72a   ルナ「えっ? その りょかん? えっと..そう たしか たかだりょかんって いってたわね
	defb 094h,08fh,0e4h,02eh,02eh,09fh,093h,020h,0e0h,09ch,096h,020h,0e0h,096h,0e0h,0deh	;b73a
	defb 0f8h,08eh,096h,0fdh,08fh,0e3h,020h,092h,08fh,0e3h,0e0h,0fch,0e8h,000h	;b74a
; 160: Luna: ¡Fotos no!
mensaje_160:
	defb 0d9h,0c5h,0a2h,09ch,08ch,09ch,0fdh,0eah,020h,0f4h,0f2h,0e3h,08fh,021h,000h	;b758   ルナ「しゃしんは やめてっ!
; 161: Jefe, acuérdese de quién es antes de ordenar esas cosas. ¿No le da vergüenza?
mensaje_161:
	defb 0a2h,0ceh,0deh,0bdh,020h,09fh,0b0h,0f5h,0b0h,020h,09ah,0e4h,0eah,020h,0e0h,0e1h	;b767   「ボス そーゆー ことは たちばを かんがえて いってくださいよ.はずかしーと おもわないんですか?
	defb 0eah,0deh,086h,020h,096h,0fdh,096h,0deh,094h,0e3h,020h,092h,08fh,0e3h,098h,0e0h	;b777
	defb 0deh,09bh,092h,0f6h,02eh,0eah,09dh,0deh,096h,09ch,0b0h,0e4h,020h,095h,0f3h,0fch	;b787
	defb 0e5h,092h,0fdh,0e3h,0deh,09dh,096h,03fh,000h	;b797
; 162: Luna: ¡Anda! Este vino hace unos cinco días. Decía que pronto iba a cobrar un dineral, pero a la hora de pagar armó un lío en la puerta. Por eso me acuerdo.
mensaje_162:
	defb 0d9h,0c5h,0a2h,091h,0f7h,03fh,020h,035h,096h,020h,0eeh,0e4h,0deh,0efh,094h,0e6h	;b7a0   ルナ「あら? 5か ほどまえに みせにきた ひとだわ.もうすぐ たいきんが はいるって いってたのに おかんじょうの とき みせの でぐちで もめちゃって.. だから わたし おぼえてるの..
	defb 020h,0f0h,09eh,0e6h,097h,0e0h,020h,0ebh,0e4h,0e0h,0deh,0fch,02eh,0f3h,093h,09dh	;b7b0
	defb 098h,0deh,020h,0e0h,092h,097h,0fdh,096h,0deh,020h,0eah,092h,0f9h,08fh,0e3h,020h	;b7c0
	defb 092h,08fh,0e3h,0e0h,0e9h,0e6h,020h,095h,096h,0fdh,09ch,0deh,08eh,093h,0e9h,020h	;b7d0
	defb 0e4h,097h,020h,0f0h,09eh,0e9h,020h,0e3h,0deh,098h,0deh,0e1h,0e3h,0deh,020h,0f3h	;b7e0
	defb 0f2h,0e1h,08ch,08fh,0e3h,02eh,02eh,020h,0e0h,0deh,096h,0f7h,020h,0fch,0e0h,09ch	;b7f0
	defb 020h,095h,0eeh,0deh,094h,0e3h,0f9h,0e9h,02eh,02eh,000h	;b800
; 163: Luna: Déjelo. ¿Ahora me enseña eso? ¿Qué es, una amenaza?
mensaje_163:
	defb 0d9h,0c5h,0a2h,0f4h,0f2h,0e3h,0f6h,02eh,092h,0efh,09bh,0f7h,020h,09fh,0fdh,0e5h	;b80b   ルナ「やめてよ.いまさら そんなものみせて.おどしの つもり?
	defb 0f3h,0e9h,0f0h,09eh,0e3h,02eh,095h,0e4h,0deh,09ch,0e9h,020h,0e2h,0f3h,0f8h,03fh	;b81b
	defb 000h	;b82b
; 164: Hombre: Lo siento, ¿no podría esperar un poco más para cobrarme la habitación?
mensaje_164:
	defb 095h,0e4h,09ah,0a2h,09dh,0f0h,0efh,09eh,0fdh,020h,0f4h,0e4h,0deh,0e0h,0deh,092h	;b82c   おとこ「すみません やどだいを もうすこし まって もらえないでしょうか?
	defb 086h,020h,0f3h,093h,09dh,09ah,09ch,020h,0efh,08fh,0e3h,020h,0f3h,0f7h,094h,0e5h	;b83c
	defb 092h,0e3h,0deh,09ch,08eh,093h,096h,03fh,000h	;b84c
; 165: Dueña: ¡Pero qué dice! Huy, parece que viene alguien...
mensaje_165:
	defb 095h,096h,0f0h,0a2h,0e5h,0e6h,020h,0f5h,0b0h,0e3h,0fdh,0e9h,021h,020h,095h,0f4h	;b855   おかみ「なに ゆーてんの! おや だれか きたみたい..
	defb 020h,0e0h,0deh,0fah,096h,020h,097h,0e0h,0f0h,0e0h,092h,02eh,02eh,000h	;b865
; 166: Jefe, con lo que nos ha costado llegar hasta aquí, ¿dónde quiere ir sin averiguar nada?
mensaje_166:
	defb 0a2h,0ceh,0deh,0bdh,020h,0f4h,08fh,0e4h,020h,09ah,09ah,0efh,0e3h,0deh,097h,0e3h	;b873   「ボス やっと ここまできて なにも わからないうちに どこへいけと いうんですか?
	defb 020h,0e5h,0e6h,0f3h,020h,0fch,096h,0f7h,0e5h,092h,093h,0e1h,0e6h,020h,0e4h,0deh	;b883
	defb 09ah,0edh,092h,099h,0e4h,020h,092h,093h,0fdh,0e3h,0deh,09dh,096h,03fh,000h	;b893
; 167: No parece nadie fuera de lo normal...
mensaje_167:
	defb 0a2h,0e4h,098h,0e6h,020h,096h,0fch,08fh,0e0h,020h,09ch,0deh,0fdh,0ech,0deh,0e2h	;b8a2   「とくに かわった じんぶつとも おもえませんが..
	defb 0e4h,0f3h,020h,095h,0f3h,094h,0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;b8b2
mensaje_168:
	defb 023h,0a7h,000h	;b8c0   el mismo que el 167
; 169: Una figura de barro corriente.
mensaje_169:
	defb 0a2h,09ah,0deh,098h,020h,0ech,0e2h,093h,0e9h,020h,09eh,0e4h,0f3h,0e9h,0e9h,020h	;b8c3   「ごく ふつうの せとものの おきものです
	defb 095h,097h,0f3h,0e9h,0e3h,0deh,09dh,000h	;b8d3
mensaje_170:
	defb 023h,00bh,000h	;b8db   el mismo que el 11
mensaje_171:
	defb 023h,00ch,000h	;b8de   el mismo que el 12
mensaje_172:
	defb 023h,00dh,000h	;b8e1   el mismo que el 13
; 173: Es una pensión antigua y barata, donde la gente que viene a trabajar de lejos se queda largas temporadas.
mensaje_173:
	defb 0a2h,09ah,0e9h,020h,0f8h,08eh,096h,0fdh,0eah,020h,0ech,0f9h,098h,096h,0f7h,020h	;b8e4   「この りょかんは ふるくから あるもので もっぱら でかせぎの ひとなどが ながく とまる やすやどだと いうことです
	defb 091h,0f9h,0f3h,0e9h,0e3h,0deh,020h,0f3h,08fh,0eah,0dfh,0f7h,020h,0e3h,0deh,096h	;b8f4
	defb 09eh,097h,0deh,0e9h,020h,0ebh,0e4h,0e5h,0e4h,0deh,096h,0deh,020h,0e5h,096h,0deh	;b904
	defb 098h,020h,0e4h,0efh,0f9h,020h,0f4h,09dh,0f4h,0e4h,0deh,0e0h,0deh,0e4h,020h,092h	;b914
	defb 093h,09ah,0e4h,0e3h,0deh,09dh,000h	;b924
; 174: Ya lo ve usted...
mensaje_174:
	defb 0a2h,0f0h,0e3h,0e9h,020h,0e4h,095h,0f8h,0e3h,0deh,09dh,096h,0deh,02eh,02eh,000h	;b92b   「みての とおりですが..
; 175: Dueña: Ah, sí, este estuvo aquí. Pero hace unos tres días salió, dejó sus cosas y no ha vuelto. ¿Cómo? ¿Que lo han matado?
mensaje_175:
	defb 095h,096h,0f0h,0a2h,091h,091h,020h,09ah,0e9h,0ebh,0e4h,020h,0e0h,09ch,096h,0e6h	;b93b   おかみ「ああ このひと たしかに うちに とまってました.けど 3か ほどまえ にもつを おいたまま それっきりですわ. えー ころされたんですか!
	defb 020h,093h,0e1h,0e6h,020h,0e4h,0efh,08fh,0e3h,0efh,09ch,0e0h,02eh,099h,0e4h,0deh	;b94b
	defb 020h,033h,096h,020h,0eeh,0e4h,0deh,0efh,094h,020h,0e6h,0f3h,0e2h,086h,020h,095h	;b95b
	defb 092h,0e0h,0efh,0efh,020h,09fh,0fah,08fh,097h,0f8h,0e3h,0deh,09dh,0fch,02eh,020h	;b96b
	defb 094h,0b0h,020h,09ah,0fbh,09bh,0fah,0e0h,0fdh,0e3h,0deh,09dh,096h,021h,000h	;b97b
; 176: Dueña: Vaya, la policía. ¿Ha pasado algo?
mensaje_176:
	defb 095h,096h,0f0h,0a2h,095h,0f4h,020h,099h,092h,09ch,0deh,09bh,0fdh,02eh,020h,0e3h	;b98a   おかみ「おや けいじさん. で なにか じけんですか?
	defb 0deh,020h,0e5h,0e6h,096h,020h,09ch,0deh,099h,0fdh,0e3h,0deh,09dh,096h,03fh,000h	;b99a
mensaje_177:
	defb 023h,017h,000h	;b9aa   el mismo que el 23
mensaje_178:
	defb 023h,017h,000h	;b9ad   el mismo que el 23
mensaje_179:
	defb 023h,032h,000h	;b9b0   el mismo que el 50
mensaje_180:
	defb 0f3h,000h	;b9b3   no lo pide nadie
; 181: Dueña: Esta era su habitación. Mire, ahí dejó hasta el bolso.
mensaje_181:
	defb 095h,096h,0f0h,0a2h,09ah,09ah,096h,0deh,020h,091h,0e9h,0ebh,0e4h,0e9h,020h,0e4h	;b9b5   おかみ「ここが あのひとの とまってた へやです. ほら かばんも おきっぱなしで..
	defb 0efh,08fh,0e3h,0e0h,020h,0edh,0f4h,0e3h,0deh,09dh,02eh,020h,0eeh,0f7h,020h,096h	;b9c5
	defb 0eah,0deh,0fdh,0f3h,020h,095h,097h,08fh,0eah,0dfh,0e5h,09ch,0e3h,0deh,02eh,02eh	;b9d5
	defb 000h	;b9e5
mensaje_182:
	defb 023h,0a6h,000h	;b9e6   el mismo que el 166
; 183: No veo nada raro...
mensaje_183:
	defb 0a2h,0e5h,0e6h,0f3h,020h,096h,0fch,08fh,0e0h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h	;b9e9   「なにも かわったところは ありませんが..
	defb 0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;b9f9
; 184: ¿Eh? Había una postal dentro.
mensaje_184:
	defb 0a2h,095h,0f4h,03fh,020h,0eah,096h,0deh,097h,096h,0deh,020h,0eah,092h,08fh,0e3h	;ba01   「おや? はがきが はいってました
	defb 0efh,09ch,0e0h,000h	;ba11
; 185: Parece una reclamación de una financiera, de las de intereses altos.
mensaje_185:
	defb 0a2h,0e4h,0deh,093h,0f4h,0f7h,020h,09bh,0f7h,097h,0fdh,096h,0f7h,0e9h,020h,0e4h	;ba15   「どうやら さらきんからの とくそくじょうの ようですね
	defb 098h,09fh,098h,09ch,0deh,08eh,093h,0e9h,020h,0f6h,093h,0e3h,0deh,09dh,0e8h,000h	;ba25
mensaje_186:
	defb 023h,00bh,000h	;ba35   el mismo que el 11
mensaje_187:
	defb 023h,00ch,000h	;ba38   el mismo que el 12
mensaje_188:
	defb 023h,00dh,000h	;ba3b   el mismo que el 13
; 189: Ya lo ve usted... No parece que haya nada de interés.
mensaje_189:
	defb 0a2h,0f0h,0e3h,0e9h,020h,0e4h,095h,0f8h,0e3h,0deh,09dh,096h,0deh,02eh,02eh,020h	;ba3e   「みての とおりですが.. べつに これといったものは ないようですよ
	defb 0edh,0deh,0e2h,0e6h,020h,09ah,0fah,0e4h,092h,08fh,0e0h,0f3h,0e9h,0eah,020h,0e5h	;ba4e
	defb 092h,0f6h,093h,0e3h,0deh,09dh,0f6h,000h	;ba5e
mensaje_190:
	defb 023h,0bdh,000h	;ba66   el mismo que el 189
; 191: ¡Jefe, mire! ¡Una dirección y un nombre! ¡P-por fin podemos empezar a investigar! ¡La historia empieza ahora!
mensaje_191:
	defb 0a2h,0ceh,0deh,0bdh,020h,0f0h,0e3h,098h,0e0h,0deh,09bh,092h,021h,020h,09ch,0deh	;ba69   「ボス みてください! じゅうしょと なまえです! こ、これで やっと そうさを はじめられますね! ものがたりは これからです!
	defb 08dh,093h,09ch,08eh,0e4h,020h,0e5h,0efh,094h,0e3h,0deh,09dh,021h,020h,09ah,0a4h	;ba79
	defb 09ah,0fah,0e3h,0deh,020h,0f4h,08fh,0e4h,020h,09fh,093h,09bh,086h,020h,0eah,09ch	;ba89
	defb 0deh,0f2h,0f7h,0fah,0efh,09dh,0e8h,021h,020h,0f3h,0e9h,096h,0deh,0e0h,0f8h,0eah	;ba99
	defb 020h,09ah,0fah,096h,0f7h,0e3h,0deh,09dh,021h,000h	;baa9
mensaje_192:
	defb 023h,017h,000h	;bab3   el mismo que el 23
mensaje_193:
	defb 023h,017h,000h	;bab6   el mismo que el 23
mensaje_194:
	defb 023h,032h,000h	;bab9   el mismo que el 50
mensaje_195:
	defb 0f9h,000h	;babc   no lo pide nadie
mensaje_196:
	defb 0ffh,0ffh	;babe   no lo pide nadie

; ===== EL CODIGO MAQUINA =====
lbc6bh:	equ 0x0bc6b

entrada_creditos:
	jp escribe_mensaje	;bac0

entrada_fin:
	jp escribe_cadena	;bac3

entrada_imagen_final:
	jp dibuja	;bac6

; El mensaje numero N, que llega como entero del BASIC
escribe_mensaje:
	push hl	;bac9   ; donde esta el argumento: ahi se dejara el resultado
	inc hl	;baca   ; el entero empieza dos bytes mas alla
	inc hl	;bacb
	push hl	;bacc
	ld b,(hl)	;bacd   ; que mensaje

busca_mensaje:
	ld hl,0a900h	;bace   ; el primero

busca_mensaje_2:
	ld a,(hl)	;bad1
	or a	;bad2   ; un cero acaba cada mensaje
	inc hl	;bad3
	jr z,busca_mensaje_3	;bad4
	jr busca_mensaje_2	;bad6

busca_mensaje_3:
	djnz busca_mensaje_2	;bad8   ; todavia no es este
	ld a,(hl)	;bada
	cp 02ah	;badb   ; "*": no es un texto, es un numero para el BASIC
	jr z,es_un_numero	;badd
	cp 023h	;badf   ; "#": es el mismo que otro
	jr nz,es_un_texto	;bae1
	inc hl	;bae3
	ld a,(hl)	;bae4
	ld b,a	;bae5   ; el numero del otro
	jr busca_mensaje	;bae6

es_un_numero:
	inc hl	;bae8
	ld a,(hl)	;bae9
	sub 030h	;baea   ; de letra a numero
	jr devuelve_al_basic	;baec

es_un_texto:
	cp 0a2h	;baee   ; empieza por comillas: habla el ayudante
	jr nz,escribe_el_texto	;baf0
	push hl	;baf2
	ld hl,0bc5eh	;baf3   ; su nombre delante
	xor a	;baf6   ; sin cerrar las comillas
	call escribe_hasta_el_cero	;baf7
	pop hl	;bafa

escribe_el_texto:
	call pita_sin_estropear	;bafb   ; un solo sonido a la vez
	scf	;bafe   ; al final, cierra las comillas
	call escribe_hasta_el_cero	;baff
	xor a	;bb02   ; devuelve cero

devuelve_al_basic:
	pop hl	;bb03
	ld (hl),a	;bb04   ; el resultado, byte bajo
	inc hl	;bb05
	xor a	;bb06
	ld (hl),a	;bb07   ; y byte alto
	pop hl	;bb08
	ret	;bb09

; Escribe hasta un cero; con acarreo, cierra las comillas
escribe_hasta_el_cero:
	push af	;bb0a   ; si hay que cerrar las comillas

escribe_hasta_el_cero_2:
	ld a,(hl)	;bb0b
	or a	;bb0c   ; el final
	jr z,cierra_las_comillas	;bb0d
	call L_BB19	;bb0f
	inc hl	;bb12
	jr escribe_hasta_el_cero_2	;bb13

cierra_las_comillas:
	pop af	;bb15
	ret nc	;bb16   ; no hacia falta
	ld a,0a3h	;bb17   ; las de cerrar

L_BB19:
	push de	;bb19

; Escribe una letra en la pantalla de dibujos
escribe_una_letra:
	push hl	;bb1a
	push af	;bb1b
	ld hl,(0bc5ch)	;bb1c   ; columna y linea del texto
	ld h,000h	;bb1f   ; la columna
	sla l	;bb21   ; por ocho puntos
	rl h	;bb23
	sla l	;bb25   ; por ocho
	rl h	;bb27
	sla l	;bb29   ; en total
	rl h	;bb2b
	ld (0fcb7h),hl	;bb2d   ; donde escribira la BIOS, X
	ld hl,(0bc5dh)	;bb30   ; columna y linea del texto
	ld h,000h	;bb33   ; la linea
	sla l	;bb35   ; por ocho puntos
	rl h	;bb37
	sla l	;bb39   ; por ocho
	rl h	;bb3b
	sla l	;bb3d   ; en total
	rl h	;bb3f
	ld (0fcb9h),hl	;bb41   ; y la Y
	call 0008dh	;bb44   ; escribe una letra en la pantalla de dibujos
	call avanza_el_cursor	;bb47
	pop af	;bb4a
	pop hl	;bb4b
	pop de	;bb4c
	ret	;bb4d

avanza_el_cursor:
	ld a,(0bc5ch)	;bb4e   ; columna y linea del texto
	inc a	;bb51
	ld (0bc5ch),a	;bb52   ; columna y linea del texto
	cp 01fh	;bb55   ; no cabe otra en la linea
	jr nz,cursor_avanzado	;bb57
	ld a,001h	;bb59   ; a la primera columna
	ld (0bc5ch),a	;bb5b   ; columna y linea del texto
	ld a,(0bc5dh)	;bb5e   ; columna y linea del texto
	inc a	;bb61
	ld (0bc5dh),a	;bb62   ; columna y linea del texto
	cp 017h	;bb65   ; ni otra linea en la pantalla
	jr nz,cursor_avanzado	;bb67
	call sube_una_linea	;bb69
	ld a,016h	;bb6c   ; se queda en la ultima
	ld (0bc5dh),a	;bb6e   ; columna y linea del texto

cursor_avanzado:
	ret	;bb71

; Sube una linea todo el texto
sube_una_linea:
	push bc	;bb72   ; no estropea nada
	push de	;bb73
	push hl	;bb74
	push af	;bb75
	ld hl,(0f3cbh)	;bb76   ; donde estan los dibujos en la VRAM
	call sube_una_linea_2	;bb79
	pop af	;bb7c
	pop hl	;bb7d
	pop de	;bb7e
	pop bc	;bb7f   ; todo como estaba
	ret	;bb80

sube_una_linea_2:
	ld de,01100h	;bb81   ; la segunda linea del texto
	add hl,de	;bb84
	push hl	;bb85
	ld de,00100h	;bb86   ; a la primera
	or a	;bb89
	sbc hl,de	;bb8a
	ex de,hl	;bb8c
	pop hl	;bb8d
	ld c,007h	;bb8e   ; siete lineas

sube_una_linea_3:
	ld b,000h	;bb90   ; de 256 bytes

sube_una_linea_4:
	call 0004ah	;bb92   ; de la VRAM
	ex de,hl	;bb95
	call 0004dh	;bb96   ; a la VRAM, byte a byte: por eso tarda
	ex de,hl	;bb99
	inc de	;bb9a
	inc hl	;bb9b
	djnz sube_una_linea_4	;bb9c
	dec c	;bb9e
	jr nz,sube_una_linea_3	;bb9f
	ret	;bba1

; El texto que llega del BASIC, con cuatro letras especiales
escribe_cadena:
	call pita_sin_estropear	;bba2   ; un solo sonido a la vez
	cp 003h	;bba5   ; si no es un texto, nada
	ret nz	;bba7
	push de	;bba8
	push af	;bba9
	ex de,hl	;bbaa
	ld b,(hl)	;bbab   ; cuanto mide
	inc hl	;bbac
	ld a,(hl)	;bbad
	inc hl	;bbae
	ld h,(hl)	;bbaf   ; y donde esta
	ld l,a	;bbb0

letra_de_la_cadena:
	ld a,(hl)	;bbb1
	cp 07ch	;bbb2   ; "|": a la linea siguiente
	jr nz,no_es_cambio_de_linea	;bbb4
	ld a,01eh	;bbb6   ; como si estuviera en la ultima columna
	ld (0bc5ch),a	;bbb8   ; columna y linea del texto
	call avanza_el_cursor	;bbbb
	jr otra_letra	;bbbe

no_es_cambio_de_linea:
	cp 07eh	;bbc0   ; "~": limpia la zona del texto
	jr nz,no_es_limpiar	;bbc2
	call limpia_el_texto	;bbc4
	jr otra_letra	;bbc7

no_es_limpiar:
	cp 060h	;bbc9   ; "`": limpia el menu
	jr nz,no_es_limpiar_el_menu	;bbcb
	call limpia_el_menu	;bbcd
	jr otra_letra	;bbd0

no_es_limpiar_el_menu:
	cp 05fh	;bbd2   ; "_": detras van la columna y la linea
	jr nz,letra_corriente	;bbd4
	inc hl	;bbd6
	ld a,(hl)	;bbd7
	ld (0bc5ch),a	;bbd8   ; la columna
	dec b	;bbdb
	jr z,fin_de_la_cadena	;bbdc
	inc hl	;bbde
	ld a,(hl)	;bbdf
	ld (0bc5dh),a	;bbe0   ; la linea
	dec b	;bbe3
	jr z,fin_de_la_cadena	;bbe4
	jr otra_letra	;bbe6

letra_corriente:
	call L_BB19	;bbe8

otra_letra:
	inc hl	;bbeb
	djnz letra_de_la_cadena	;bbec   ; hasta acabar

fin_de_la_cadena:
	pop af	;bbee
	pop de	;bbef
	ret	;bbf0

; Limpia los ocho renglones de abajo
limpia_el_texto:
	push bc	;bbf1
	push de	;bbf2
	push hl	;bbf3
	push af	;bbf4
	ld hl,(0f3cbh)	;bbf5   ; donde estan los dibujos en la VRAM
	ld de,01000h	;bbf8   ; el ultimo tercio
	add hl,de	;bbfb
	ld bc,00800h	;bbfc   ; entero
	xor a	;bbff
	call 00056h	;bc00   ; llena un trozo de VRAM con A
	ld a,(0f3e9h)	;bc03   ; el color de la letra
	sla a	;bc06   ; a la mitad alta
	sla a	;bc08   ; cuatro
	sla a	;bc0a   ; veces
	sla a	;bc0c   ; en total
	ld b,a	;bc0e
	ld a,(0f3eah)	;bc0f   ; y el del fondo
	and 00fh	;bc12
	or b	;bc14
	ld hl,(0f3c9h)	;bc15   ; donde estan los colores en la VRAM
	ld de,01000h	;bc18   ; el ultimo tercio
	add hl,de	;bc1b
	ld bc,00800h	;bc1c
	call 00056h	;bc1f   ; llena un trozo de VRAM con A
	ld a,001h	;bc22   ; primera columna
	ld (0bc5ch),a	;bc24   ; columna y linea del texto
	ld a,010h	;bc27   ; linea 16
	ld (0bc5dh),a	;bc29   ; columna y linea del texto
	pop af	;bc2c
	pop hl	;bc2d
	pop de	;bc2e
	pop bc	;bc2f
	ret	;bc30

; Limpia la columna del menu
limpia_el_menu:
	push bc	;bc31
	push de	;bc32
	push hl	;bc33
	push af	;bc34
	ld hl,(0f3cbh)	;bc35   ; donde estan los dibujos en la VRAM
	ld de,00090h	;bc38   ; desde la columna 18
	add hl,de	;bc3b
	ld c,010h	;bc3c   ; dieciseis lineas

limpia_el_menu_2:
	ld b,070h	;bc3e   ; catorce letras

limpia_el_menu_3:
	xor a	;bc40   ; un cero: nada dibujado
	call 0004dh	;bc41   ; escribe un byte en la VRAM
	inc hl	;bc44
	djnz limpia_el_menu_3	;bc45
	add hl,de	;bc47   ; hasta la linea siguiente
	dec c	;bc48
	jr nz,limpia_el_menu_2	;bc49
	pop af	;bc4b
	pop hl	;bc4c
	pop de	;bc4d
	pop bc	;bc4e
	ret	;bc4f

; Un pitido de la BIOS, sin perder los registros
pita_sin_estropear:
	push bc	;bc50   ; la BIOS los cambia todos
	push de	;bc51
	push hl	;bc52
	push af	;bc53
	call 000c0h	;bc54   ; el pitido
	pop af	;bc57
	pop hl	;bc58
	pop de	;bc59
	pop bc	;bc5a   ; y aqui vuelven
	ret	;bc5b

; Columna y linea del texto
cursor:
	defb 000h,000h	;bc5c

; Kuroki
nombre_del_ayudante:
	defb 0b8h,0dbh,0b7h,000h	;bc5e

; Una lista de ordenes, cuya direccion llega del BASIC
dibuja:
	cp 002h	;bc62   ; si no es un entero, nada
	ret nz	;bc64
	inc hl	;bc65   ; el entero empieza dos bytes mas alla
	inc hl	;bc66
	ld a,(hl)	;bc67
	inc hl	;bc68
	ld h,(hl)	;bc69   ; donde esta la lista
	ld l,a	;bc6a

L_BC6B:
	ld de,lbc6bh	;bc6b
	push de	;bc6e   ; al acabar cada orden se vuelve aqui
	ld a,(hl)	;bc6f
	inc hl	;bc70
	cp 0ffh	;bc71   ; el final
	jr nz,que_orden_es	;bc73
	pop de	;bc75   ; fuera la vuelta
	ret	;bc76

que_orden_es:
	cp 0feh	;bc77   ; una linea
	jr z,linea	;bc79
	cp 0fdh	;bc7b   ; un punto
	jr z,punto	;bc7d
	cp 0fch	;bc7f   ; cambiar de color
	jr z,cambia_de_color	;bc81
	cp 0fbh	;bc83   ; un rectangulo lleno
	jr z,rectangulo_lleno	;bc85
	cp 0fah	;bc87   ; un rectangulo
	jr z,rectangulo	;bc89
	cp 0f9h	;bc8b   ; rellenar
	jr z,rellena	;bc8d
	ld bc,(0bd0ah)	;bc8f   ; cualquier otra cosa: otra linea desde donde quedo
	ld de,(0bd0ch)	;bc93   ; la X y la Y de antes
	call punto_de_partida	;bc97
	dec hl	;bc9a   ; lo leido ya era la X
	call lee_un_punto	;bc9b
	jp 058fch	;bc9e   ; la rutina del BASIC para LINE

linea:
	call lee_un_punto	;bca1
	call punto_de_partida	;bca4
	call lee_un_punto	;bca7
	jp 058fch	;bcaa   ; la rutina del BASIC para LINE

punto:
	call lee_un_punto	;bcad
	jp 057f5h	;bcb0   ; la del BASIC para PSET

cambia_de_color:
	ld a,(hl)	;bcb3
	inc hl	;bcb4
	ld (0bd0eh),a	;bcb5   ; la X, la Y y el color de la ultima orden
	call 0011ah	;bcb8   ; el color de dibujar
	ret	;bcbb

rectangulo_lleno:
	call lee_un_punto	;bcbc
	call punto_de_partida	;bcbf
	ld (0fcb7h),bc	;bcc2   ; la X
	ld (0fcb9h),de	;bcc6   ; la Y
	call lee_un_punto	;bcca
	jp 05912h	;bccd   ; la del BASIC para LINE con BF

rectangulo:
	call lee_un_punto	;bcd0
	call punto_de_partida	;bcd3
	call lee_un_punto	;bcd6
	jp 058c1h	;bcd9   ; la del BASIC para LINE con B

rellena:
	call lee_un_punto	;bcdc
	ld a,(hl)	;bcdf
	call 0011ah	;bce0   ; el color
	inc hl	;bce3
	call 00129h	;bce4   ; y el mismo para el borde
	call 059e3h	;bce7   ; la rutina del BASIC para PAINT
	ld a,(0bd0eh)	;bcea   ; otra vez el color de antes
	jp 0011ah	;bced   ; el color de dibujar

; Lee X e Y de la lista
lee_un_punto:
	ld b,000h	;bcf0   ; X
	ld c,(hl)	;bcf2
	inc hl	;bcf3
	ld d,000h	;bcf4   ; Y
	ld e,(hl)	;bcf6
	inc hl	;bcf7
	ld (0bd0ah),bc	;bcf8   ; la X, la Y y el color de la ultima orden
	ld (0bd0ch),de	;bcfc   ; la X, la Y y el color de la ultima orden
	ret	;bd00

; Deja el punto donde lo busca el BASIC
punto_de_partida:
	ld (0fcb3h),bc	;bd01   ; la X de partida
	ld (0fcb5h),de	;bd05   ; la Y de partida
	ret	;bd09

; La X, la Y y el color de la ultima orden
punto_y_color:
	defb 000h,000h,000h,000h,000h	;bd0a

; Casi todo, FFh
resto_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bd0f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bd1f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bd2f
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bd3f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bd4f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bd5f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bd6f
	defb 040h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bd7f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bd8f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bd9f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bdaf
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bdbf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bdcf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bddf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bdef
	defb 0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bdff
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;be0f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;be1f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;be2f
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;be3f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;be4f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;be5f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;be6f
	defb 064h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;be7f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;be8f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;be9f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;beaf
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bebf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;becf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bedf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;beef
	defb 0ech,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;beff
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bf0f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bf1f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bf2f
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bf3f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bf4f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bf5f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bf6f
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bf7f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bf8f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bf9f
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;bfaf
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bfbf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bfcf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bfdf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;bfef
	defb 0f4h	;bfff

; ===== LOS DIBUJOS: listas de ordenes, que empiezan todas con su color =====

; El puerto de Harumi: han sacado del agua a un hombre
dibujo_c000:
	defb 0fch,005h	;c000   color 5
	defb 0fah,008h,008h,08fh,023h	;c002   rectangulo lleno de 8,8 a 143,35
	defb 0fch,00eh	;c007   color 14
	defb 0fah,008h,01fh,08fh,077h	;c009   rectangulo lleno de 8,31 a 143,119
	defb 0feh,008h,015h,050h,00fh	;c00e   linea de 8,21 a 80,15
	defb 08fh,01fh	;c013   sigue hasta 143,31
	defb 008h,01fh	;c015   sigue hasta 8,31
	defb 008h,015h	;c017   sigue hasta 8,21
	defb 0f9h,046h,014h,00eh	;c019   rellena desde 70,20 con el color 14
	defb 0fch,00bh	;c01d   color 11
	defb 0feh,070h,030h,070h,037h	;c01f   linea de 112,48 a 112,55
	defb 079h,038h	;c024   sigue hasta 121,56
	defb 079h,034h	;c026   sigue hasta 121,52
	defb 070h,030h	;c028   sigue hasta 112,48
	defb 0f9h,073h,035h,00bh	;c02a   rellena desde 115,53 con el color 11
	defb 0fch,005h	;c02e   color 5
	defb 0feh,05fh,042h,066h,048h	;c030   linea de 95,66 a 102,72
	defb 06ch,049h	;c035   sigue hasta 108,73
	defb 074h,04dh	;c037   sigue hasta 116,77
	defb 07fh,053h	;c039   sigue hasta 127,83
	defb 08fh,053h	;c03b   sigue hasta 143,83
	defb 08fh,040h	;c03d   sigue hasta 143,64
	defb 07dh,039h	;c03f   sigue hasta 125,57
	defb 079h,038h	;c041   sigue hasta 121,56
	defb 071h,034h	;c043   sigue hasta 113,52
	defb 06fh,034h	;c045   sigue hasta 111,52
	defb 05fh,036h	;c047   sigue hasta 95,54
	defb 05fh,042h	;c049   sigue hasta 95,66
	defb 0f9h,06eh,03ch,005h	;c04b   rellena desde 110,60 con el color 5
	defb 0fch,008h	;c04f   color 8
	defb 0feh,040h,031h,03fh,033h	;c051   linea de 64,49 a 63,51
	defb 042h,035h	;c056   sigue hasta 66,53
	defb 045h,03ah	;c058   sigue hasta 69,58
	defb 049h,03dh	;c05a   sigue hasta 73,61
	defb 05fh,042h	;c05c   sigue hasta 95,66
	defb 064h,03ah	;c05e   sigue hasta 100,58
	defb 069h,036h	;c060   sigue hasta 105,54
	defb 06fh,034h	;c062   sigue hasta 111,52
	defb 06fh,02fh	;c064   sigue hasta 111,47
	defb 067h,02dh	;c066   sigue hasta 103,45
	defb 05dh,02ah	;c068   sigue hasta 93,42
	defb 054h,02ah	;c06a   sigue hasta 84,42
	defb 040h,02ah	;c06c   sigue hasta 64,42
	defb 040h,031h	;c06e   sigue hasta 64,49
	defb 0f9h,050h,032h,008h	;c070   rellena desde 80,50 con el color 8
	defb 0fch,00bh	;c074   color 11
	defb 0fah,047h,028h,04fh,02ch	;c076   rectangulo lleno de 71,40 a 79,44
	defb 0fch,00fh	;c07b   color 15
	defb 0feh,038h,029h,040h,031h	;c07d   linea de 56,41 a 64,49
	defb 04ch,027h	;c082   sigue hasta 76,39
	defb 054h,028h	;c084   sigue hasta 84,40
	defb 04ah,01eh	;c086   sigue hasta 74,30
	defb 038h,029h	;c088   sigue hasta 56,41
	defb 0f9h,046h,023h,00fh	;c08a   rellena desde 70,35 con el color 15
	defb 0fch,007h	;c08e   color 7
	defb 0feh,008h,077h,00ah,06eh	;c090   linea de 8,119 a 10,110
	defb 00bh,059h	;c095   sigue hasta 11,89
	defb 008h,05bh	;c097   sigue hasta 8,91
	defb 008h,048h	;c099   sigue hasta 8,72
	defb 00eh,043h	;c09b   sigue hasta 14,67
	defb 012h,041h	;c09d   sigue hasta 18,65
	defb 019h,044h	;c09f   sigue hasta 25,68
	defb 02bh,046h	;c0a1   sigue hasta 43,70
	defb 034h,047h	;c0a3   sigue hasta 52,71
	defb 036h,04bh	;c0a5   sigue hasta 54,75
	defb 037h,052h	;c0a7   sigue hasta 55,82
	defb 038h,055h	;c0a9   sigue hasta 56,85
	defb 03bh,054h	;c0ab   sigue hasta 59,84
	defb 03eh,056h	;c0ad   sigue hasta 62,86
	defb 03eh,05bh	;c0af   sigue hasta 62,91
	defb 03ah,069h	;c0b1   sigue hasta 58,105
	defb 038h,06bh	;c0b3   sigue hasta 56,107
	defb 035h,06ah	;c0b5   sigue hasta 53,106
	defb 030h,064h	;c0b7   sigue hasta 48,100
	defb 02fh,06fh	;c0b9   sigue hasta 47,111
	defb 030h,077h	;c0bb   sigue hasta 48,119
	defb 008h,077h	;c0bd   sigue hasta 8,119
	defb 0f9h,01eh,050h,007h	;c0bf   rellena desde 30,80 con el color 7
	defb 0fch,001h	;c0c3   color 1
	defb 0feh,019h,044h,017h,03dh	;c0c5   linea de 25,68 a 23,61
	defb 017h,036h	;c0ca   sigue hasta 23,54
	defb 018h,02eh	;c0cc   sigue hasta 24,46
	defb 01ch,029h	;c0ce   sigue hasta 28,41
	defb 022h,027h	;c0d0   sigue hasta 34,39
	defb 02ch,029h	;c0d2   sigue hasta 44,41
	defb 031h,02fh	;c0d4   sigue hasta 49,47
	defb 030h,036h	;c0d6   sigue hasta 48,54
	defb 02bh,046h	;c0d8   sigue hasta 43,70
	defb 019h,044h	;c0da   sigue hasta 25,68
	defb 0f9h,01eh,032h,001h	;c0dc   rellena desde 30,50 con el color 1
	defb 0fch,005h	;c0e0   color 5
	defb 0feh,030h,064h,031h,057h	;c0e2   linea de 48,100 a 49,87
	defb 0fch,003h	;c0e7   color 3
	defb 0feh,037h,077h,038h,069h	;c0e9   linea de 55,119 a 56,105
	defb 038h,04eh	;c0ee   sigue hasta 56,78
	defb 041h,04ah	;c0f0   sigue hasta 65,74
	defb 04fh,048h	;c0f2   sigue hasta 79,72
	defb 055h,049h	;c0f4   sigue hasta 85,73
	defb 04fh,048h	;c0f6   sigue hasta 79,72
	defb 055h,049h	;c0f8   sigue hasta 85,73
	defb 05ch,04ch	;c0fa   sigue hasta 92,76
	defb 063h,04dh	;c0fc   sigue hasta 99,77
	defb 067h,051h	;c0fe   sigue hasta 103,81
	defb 068h,05fh	;c100   sigue hasta 104,95
	defb 069h,066h	;c102   sigue hasta 105,102
	defb 067h,06dh	;c104   sigue hasta 103,109
	defb 064h,071h	;c106   sigue hasta 100,113
	defb 061h,070h	;c108   sigue hasta 97,112
	defb 05dh,06bh	;c10a   sigue hasta 93,107
	defb 059h,077h	;c10c   sigue hasta 89,119
	defb 037h,077h	;c10e   sigue hasta 55,119
	defb 0f9h,046h,050h,003h	;c110   rellena desde 70,80 con el color 3
	defb 0fch,001h	;c114   color 1
	defb 0feh,04ah,047h,04ah,03dh	;c116   linea de 74,71 a 74,61
	defb 04ch,036h	;c11b   sigue hasta 76,54
	defb 04eh,033h	;c11d   sigue hasta 78,51
	defb 053h,030h	;c11f   sigue hasta 83,48
	defb 05ah,030h	;c121   sigue hasta 90,48
	defb 060h,034h	;c123   sigue hasta 96,52
	defb 063h,039h	;c125   sigue hasta 99,57
	defb 063h,03dh	;c127   sigue hasta 99,61
	defb 061h,041h	;c129   sigue hasta 97,65
	defb 05bh,04ah	;c12b   sigue hasta 91,74
	defb 055h,049h	;c12d   sigue hasta 85,73
	defb 04fh,048h	;c12f   sigue hasta 79,72
	defb 04ah,047h	;c131   sigue hasta 74,71
	defb 0f9h,050h,03ch,001h	;c133   rellena desde 80,60 con el color 1
	defb 0fch,00ah	;c137   color 10
	defb 0feh,071h,077h,072h,06dh	;c139   linea de 113,119 a 114,109
	defb 073h,062h	;c13e   sigue hasta 115,98
	defb 076h,058h	;c140   sigue hasta 118,88
	defb 079h,055h	;c142   sigue hasta 121,85
	defb 07fh,053h	;c144   sigue hasta 127,83
	defb 08fh,051h	;c146   sigue hasta 143,81
	defb 08fh,077h	;c148   sigue hasta 143,119
	defb 071h,077h	;c14a   sigue hasta 113,119
	defb 0f9h,082h,05ah,00ah	;c14c   rellena desde 130,90 con el color 10
	defb 0fch,001h	;c150   color 1
	defb 0feh,07ch,053h,07ah,04ch	;c152   linea de 124,83 a 122,76
	defb 078h,043h	;c157   sigue hasta 120,67
	defb 07ah,03dh	;c159   sigue hasta 122,61
	defb 07dh,03dh	;c15b   sigue hasta 125,61
	defb 084h,037h	;c15d   sigue hasta 132,55
	defb 08bh,038h	;c15f   sigue hasta 139,56
	defb 08fh,03ch	;c161   sigue hasta 143,60
	defb 08fh,051h	;c163   sigue hasta 143,81
	defb 07fh,053h	;c165   sigue hasta 127,83
	defb 0f9h,082h,03ch,001h	;c167   rellena desde 130,60 con el color 1
	defb 0fch,00dh	;c16b   color 13
	defb 0feh,080h,021h,080h,010h	;c16d   linea de 128,33 a 128,16
	defb 088h,00bh	;c172   sigue hasta 136,11
	defb 08fh,009h	;c174   sigue hasta 143,9
	defb 08fh,023h	;c176   sigue hasta 143,35
	defb 089h,023h	;c178   sigue hasta 137,35
	defb 080h,021h	;c17a   sigue hasta 128,33
	defb 0f9h,087h,014h,00dh	;c17c   rellena desde 135,20 con el color 13
	defb 0fch,00ch	;c180   color 12
	defb 0feh,05dh,06bh,060h,063h	;c182   linea de 93,107 a 96,99
	defb 0fch,00bh	;c187   color 11
	defb 0feh,07ch,077h,07ah,06eh	;c189   linea de 124,119 a 122,110
	defb 079h,066h	;c18e   sigue hasta 121,102
	defb 0fch,001h	;c190   color 1
	defb 0feh,071h,03bh,071h,03eh	;c192   linea de 113,59 a 113,62
	defb 078h,043h	;c197   sigue hasta 120,67
	defb 0fch,00ch	;c199   color 12
	defb 0feh,03eh,056h,03ah,069h	;c19b   linea de 62,86 a 58,105
	defb 0fch,00eh	;c1a0   color 14
	defb 0feh,05dh,02ch,06dh,031h	;c1a2   linea de 93,44 a 109,49
	defb 06fh,034h	;c1a7   sigue hasta 111,52
	defb 0feh,047h,025h,04ch,028h	;c1a9   linea de 71,37 a 76,40
	defb 0ffh	;c1ae   fin

; El señor Takano, que lo encontró
dibujo_c1af:
	defb 0fch,007h	;c1af   color 7
	defb 0fah,008h,008h,08fh,077h	;c1b1   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00bh	;c1b6   color 11
	defb 0feh,027h,077h,02ch,069h	;c1b8   linea de 39,119 a 44,105
	defb 02eh,063h	;c1bd   sigue hasta 46,99
	defb 030h,058h	;c1bf   sigue hasta 48,88
	defb 036h,052h	;c1c1   sigue hasta 54,82
	defb 03ah,04fh	;c1c3   sigue hasta 58,79
	defb 03eh,04fh	;c1c5   sigue hasta 62,79
	defb 045h,04fh	;c1c7   sigue hasta 69,79
	defb 048h,04dh	;c1c9   sigue hasta 72,77
	defb 047h,049h	;c1cb   sigue hasta 71,73
	defb 042h,048h	;c1cd   sigue hasta 66,72
	defb 03dh,045h	;c1cf   sigue hasta 61,69
	defb 03ah,040h	;c1d1   sigue hasta 58,64
	defb 038h,03ch	;c1d3   sigue hasta 56,60
	defb 035h,03ch	;c1d5   sigue hasta 53,60
	defb 030h,035h	;c1d7   sigue hasta 48,53
	defb 030h,033h	;c1d9   sigue hasta 48,51
	defb 02ch,02dh	;c1db   sigue hasta 44,45
	defb 02ah,023h	;c1dd   sigue hasta 42,35
	defb 02bh,01ah	;c1df   sigue hasta 43,26
	defb 030h,015h	;c1e1   sigue hasta 48,21
	defb 039h,00fh	;c1e3   sigue hasta 57,15
	defb 043h,00bh	;c1e5   sigue hasta 67,11
	defb 04fh,00ah	;c1e7   sigue hasta 79,10
	defb 058h,010h	;c1e9   sigue hasta 88,16
	defb 05ch,016h	;c1eb   sigue hasta 92,22
	defb 05fh,021h	;c1ed   sigue hasta 95,33
	defb 060h,023h	;c1ef   sigue hasta 96,35
	defb 061h,02dh	;c1f1   sigue hasta 97,45
	defb 05fh,02fh	;c1f3   sigue hasta 95,47
	defb 05fh,038h	;c1f5   sigue hasta 95,56
	defb 05bh,041h	;c1f7   sigue hasta 91,65
	defb 059h,044h	;c1f9   sigue hasta 89,68
	defb 05bh,047h	;c1fb   sigue hasta 91,71
	defb 062h,047h	;c1fd   sigue hasta 98,71
	defb 06ah,046h	;c1ff   sigue hasta 106,70
	defb 071h,044h	;c201   sigue hasta 113,68
	defb 07ah,049h	;c203   sigue hasta 122,73
	defb 081h,058h	;c205   sigue hasta 129,88
	defb 085h,064h	;c207   sigue hasta 133,100
	defb 089h,06ch	;c209   sigue hasta 137,108
	defb 08ch,077h	;c20b   sigue hasta 140,119
	defb 039h,077h	;c20d   sigue hasta 57,119
	defb 039h,06ch	;c20f   sigue hasta 57,108
	defb 036h,077h	;c211   sigue hasta 54,119
	defb 027h,077h	;c213   sigue hasta 39,119
	defb 0fah,037h,019h,055h,032h	;c215   rectangulo lleno de 55,25 a 85,50
	defb 0fah,041h,032h,055h,041h	;c21a   rectangulo lleno de 65,50 a 85,65
	defb 0fah,03ch,055h,078h,077h	;c21f   rectangulo lleno de 60,85 a 120,119
	defb 0f9h,03ch,014h,00bh	;c224   rellena desde 60,20 con el color 11
	defb 0fch,00fh	;c228   color 15
	defb 0feh,039h,077h,039h,067h	;c22a   linea de 57,119 a 57,103
	defb 03bh,05bh	;c22f   sigue hasta 59,91
	defb 03eh,051h	;c231   sigue hasta 62,81
	defb 045h,04fh	;c233   sigue hasta 69,79
	defb 044h,054h	;c235   sigue hasta 68,84
	defb 044h,05ch	;c237   sigue hasta 68,92
	defb 049h,060h	;c239   sigue hasta 73,96
	defb 053h,05fh	;c23b   sigue hasta 83,95
	defb 05bh,056h	;c23d   sigue hasta 91,86
	defb 060h,04eh	;c23f   sigue hasta 96,78
	defb 062h,047h	;c241   sigue hasta 98,71
	defb 06ah,046h	;c243   sigue hasta 106,70
	defb 068h,04fh	;c245   sigue hasta 104,79
	defb 069h,05ah	;c247   sigue hasta 105,90
	defb 06bh,05fh	;c249   sigue hasta 107,95
	defb 06fh,061h	;c24b   sigue hasta 111,97
	defb 073h,06ah	;c24d   sigue hasta 115,106
	defb 077h,077h	;c24f   sigue hasta 119,119
	defb 039h,077h	;c251   sigue hasta 57,119
	defb 0f9h,046h,064h,00fh	;c253   rellena desde 70,100 con el color 15
	defb 0fch,001h	;c257   color 1
	defb 0feh,030h,033h,02ch,02dh	;c259   linea de 48,51 a 44,45
	defb 029h,023h	;c25e   sigue hasta 41,35
	defb 02bh,01ah	;c260   sigue hasta 43,26
	defb 030h,015h	;c262   sigue hasta 48,21
	defb 039h,00fh	;c264   sigue hasta 57,15
	defb 043h,00bh	;c266   sigue hasta 67,11
	defb 04fh,00ah	;c268   sigue hasta 79,10
	defb 058h,010h	;c26a   sigue hasta 88,16
	defb 05ch,016h	;c26c   sigue hasta 92,22
	defb 05fh,021h	;c26e   sigue hasta 95,33
	defb 05dh,021h	;c270   sigue hasta 93,33
	defb 05dh,02ah	;c272   sigue hasta 93,42
	defb 05bh,023h	;c274   sigue hasta 91,35
	defb 058h,021h	;c276   sigue hasta 88,33
	defb 058h,01fh	;c278   sigue hasta 88,31
	defb 053h,019h	;c27a   sigue hasta 83,25
	defb 04eh,01ah	;c27c   sigue hasta 78,26
	defb 048h,01eh	;c27e   sigue hasta 72,30
	defb 044h,020h	;c280   sigue hasta 68,32
	defb 041h,020h	;c282   sigue hasta 65,32
	defb 037h,021h	;c284   sigue hasta 55,33
	defb 033h,025h	;c286   sigue hasta 51,37
	defb 032h,02ch	;c288   sigue hasta 50,44
	defb 035h,035h	;c28a   sigue hasta 53,53
	defb 031h,031h	;c28c   sigue hasta 49,49
	defb 030h,033h	;c28e   sigue hasta 48,51
	defb 0f9h,03ch,014h,001h	;c290   rellena desde 60,20 con el color 1
	defb 0f9h,05ch,022h,001h	;c294   rellena desde 92,34 con el color 1
	defb 0feh,035h,02fh,036h,02dh	;c298   linea de 53,47 a 54,45
	defb 03bh,02ch	;c29d   sigue hasta 59,44
	defb 042h,02bh	;c29f   sigue hasta 66,43
	defb 042h,02dh	;c2a1   sigue hasta 66,45
	defb 039h,02fh	;c2a3   sigue hasta 57,47
	defb 036h,031h	;c2a5   sigue hasta 54,49
	defb 035h,02fh	;c2a7   sigue hasta 53,47
	defb 0f9h,03ch,02dh,001h	;c2a9   rellena desde 60,45 con el color 1
	defb 0feh,04bh,027h,04dh,025h	;c2ad   linea de 75,39 a 77,37
	defb 057h,022h	;c2b2   sigue hasta 87,34
	defb 059h,024h	;c2b4   sigue hasta 89,36
	defb 053h,026h	;c2b6   sigue hasta 83,38
	defb 04ch,029h	;c2b8   sigue hasta 76,41
	defb 04bh,027h	;c2ba   sigue hasta 75,39
	defb 0f9h,053h,025h,001h	;c2bc   rellena desde 83,37 con el color 1
	defb 0feh,03bh,032h,042h,030h	;c2c0   linea de 59,50 a 66,48
	defb 0feh,03eh,032h,03fh,033h	;c2c5   linea de 62,50 a 63,51
	defb 041h,032h	;c2ca   sigue hasta 65,50
	defb 040h,031h	;c2cc   sigue hasta 64,49
	defb 0feh,04eh,02ch,057h,029h	;c2ce   linea de 78,44 a 87,41
	defb 0feh,052h,02bh,053h,02ch	;c2d3   linea de 82,43 a 83,44
	defb 055h,02bh	;c2d8   sigue hasta 85,43
	defb 054h,02ah	;c2da   sigue hasta 84,42
	defb 0feh,04bh,03bh,04fh,03ah	;c2dc   linea de 75,59 a 79,58
	defb 0feh,04ah,040h,051h,03dh	;c2e1   linea de 74,64 a 81,61
	defb 054h,03eh	;c2e6   sigue hasta 84,62
	defb 051h,040h	;c2e8   sigue hasta 81,64
	defb 04dh,042h	;c2ea   sigue hasta 77,66
	defb 04ah,042h	;c2ec   sigue hasta 74,66
	defb 04ah,040h	;c2ee   sigue hasta 74,64
	defb 0ffh	;c2f0   fin

; El folleto del Le Blanc: «2.000 yenes, sin límite de tiempo»
dibujo_c2f1:
	defb 0fch,00fh	;c2f1   color 15
	defb 0fah,008h,008h,08fh,077h	;c2f3   rectangulo lleno de 8,8 a 143,119
	defb 0fch,001h	;c2f8   color 1
	defb 0feh,011h,026h,01ch,01fh	;c2fa   linea de 17,38 a 28,31
	defb 0feh,012h,02bh,01dh,024h	;c2ff   linea de 18,43 a 29,36
	defb 0feh,015h,01ch,01bh,02ch	;c304   linea de 21,28 a 27,44
	defb 0feh,020h,025h,026h,021h	;c309   linea de 32,37 a 38,33
	defb 024h,024h	;c30e   sigue hasta 36,36
	defb 0feh,021h,021h,025h,028h	;c310   linea de 33,33 a 37,40
	defb 0feh,029h,019h,02dh,022h	;c315   linea de 41,25 a 45,34
	defb 0feh,030h,01dh,033h,020h	;c31a   linea de 48,29 a 51,32
	defb 0feh,02fh,014h,02fh,018h	;c31f   linea de 47,20 a 47,24
	defb 0feh,032h,014h,032h,018h	;c324   linea de 50,20 a 50,24
	defb 0feh,038h,014h,03bh,01bh	;c329   linea de 56,20 a 59,27
	defb 03fh,017h	;c32e   sigue hasta 63,23
	defb 0feh,043h,012h,04ch,00dh	;c330   linea de 67,18 a 76,13
	defb 0fch,008h	;c335   color 8
	defb 0feh,018h,036h,017h,048h	;c337   linea de 24,54 a 23,72
	defb 01dh,046h	;c33c   sigue hasta 29,70
	defb 01dh,035h	;c33e   sigue hasta 29,53
	defb 018h,036h	;c340   sigue hasta 24,54
	defb 0f9h,01bh,03ch,008h	;c342   rellena desde 27,60 con el color 8
	defb 0feh,022h,038h,026h,042h	;c346   linea de 34,56 a 38,66
	defb 030h,03bh	;c34b   sigue hasta 48,59
	defb 02eh,037h	;c34d   sigue hasta 46,55
	defb 029h,03ah	;c34f   sigue hasta 41,58
	defb 027h,035h	;c351   sigue hasta 39,53
	defb 022h,038h	;c353   sigue hasta 34,56
	defb 0f9h,028h,03ch,008h	;c355   rellena desde 40,60 con el color 8
	defb 0feh,032h,02ch,032h,031h	;c359   linea de 50,44 a 50,49
	defb 03ah,02eh	;c35e   sigue hasta 58,46
	defb 03ah,03ah	;c360   sigue hasta 58,58
	defb 03fh,038h	;c362   sigue hasta 63,56
	defb 03fh,024h	;c364   sigue hasta 63,36
	defb 032h,02ch	;c366   sigue hasta 50,44
	defb 0f9h,03ch,02dh,008h	;c368   rellena desde 60,45 con el color 8
	defb 0fah,03bh,01fh,03eh,023h	;c36c   rectangulo lleno de 59,31 a 62,35
	defb 0fah,040h,01eh,042h,022h	;c371   rectangulo lleno de 64,30 a 66,34
	defb 0feh,047h,021h,047h,025h	;c376   linea de 71,33 a 71,37
	defb 051h,01fh	;c37b   sigue hasta 81,31
	defb 051h,01bh	;c37d   sigue hasta 81,27
	defb 047h,021h	;c37f   sigue hasta 71,33
	defb 0f9h,04bh,022h,008h	;c381   rellena desde 75,34 con el color 8
	defb 0feh,046h,029h,046h,02eh	;c385   linea de 70,41 a 70,46
	defb 04fh,029h	;c38a   sigue hasta 79,41
	defb 04fh,02eh	;c38c   sigue hasta 79,46
	defb 054h,02bh	;c38e   sigue hasta 84,43
	defb 054h,021h	;c390   sigue hasta 84,33
	defb 046h,029h	;c392   sigue hasta 70,41
	defb 0f9h,050h,028h,008h	;c394   rellena desde 80,40 con el color 8
	defb 0feh,059h,019h,05ah,01dh	;c398   linea de 89,25 a 90,29
	defb 061h,019h	;c39d   sigue hasta 97,25
	defb 061h,016h	;c39f   sigue hasta 97,22
	defb 059h,019h	;c3a1   sigue hasta 89,25
	defb 0f9h,05fh,019h,008h	;c3a3   rellena desde 95,25 con el color 8
	defb 0feh,05ah,023h,05dh,026h	;c3a7   linea de 90,35 a 93,38
	defb 06bh,01ah	;c3ac   sigue hasta 107,26
	defb 069h,017h	;c3ae   sigue hasta 105,23
	defb 05ah,023h	;c3b0   sigue hasta 90,35
	defb 0f9h,061h,020h,008h	;c3b2   rellena desde 97,32 con el color 8
	defb 0fch,001h	;c3b6   color 1
	defb 0feh,013h,052h,01ah,052h	;c3b8   linea de 19,82 a 26,82
	defb 0feh,017h,050h,017h,057h	;c3bd   linea de 23,80 a 23,87
	defb 017h,053h	;c3c2   sigue hasta 23,83
	defb 014h,056h	;c3c4   sigue hasta 20,86
	defb 0feh,01ah,054h,01eh,054h	;c3c6   linea de 26,84 a 30,84
	defb 0feh,020h,051h,020h,055h	;c3cb   linea de 32,81 a 32,85
	defb 0feh,022h,051h,022h,055h	;c3d0   linea de 34,81 a 34,85
	defb 026h,054h	;c3d5   sigue hasta 38,84
	defb 0feh,027h,052h,029h,050h	;c3d7   linea de 39,82 a 41,80
	defb 02ch,051h	;c3dc   sigue hasta 44,81
	defb 029h,056h	;c3de   sigue hasta 41,86
	defb 0feh,029h,053h,02bh,054h	;c3e0   linea de 41,83 a 43,84
	defb 0feh,02eh,053h,031h,051h	;c3e5   linea de 46,83 a 49,81
	defb 0feh,030h,052h,030h,055h	;c3ea   linea de 48,82 a 48,85
	defb 0feh,035h,051h,033h,055h	;c3ef   linea de 53,81 a 51,85
	defb 037h,054h	;c3f4   sigue hasta 55,84
	defb 0feh,037h,053h,038h,055h	;c3f6   linea de 55,83 a 56,85
	defb 0feh,03eh,04dh,03fh,051h	;c3fb   linea de 62,77 a 63,81
	defb 041h,04dh	;c400   sigue hasta 65,77
	defb 03dh,057h	;c402   sigue hasta 61,87
	defb 0feh,03ch,051h,041h,051h	;c404   linea de 60,81 a 65,81
	defb 0feh,03ch,053h,041h,053h	;c409   linea de 60,83 a 65,83
	defb 0feh,044h,04eh,047h,04dh	;c40e   linea de 68,78 a 71,77
	defb 048h,051h	;c413   sigue hasta 72,81
	defb 042h,054h	;c415   sigue hasta 66,84
	defb 048h,054h	;c417   sigue hasta 72,84
	defb 0feh,04ch,04fh,04ah,052h	;c419   linea de 76,79 a 74,82
	defb 04ch,054h	;c41e   sigue hasta 76,84
	defb 04fh,051h	;c420   sigue hasta 79,81
	defb 04eh,04fh	;c422   sigue hasta 78,79
	defb 04ch,04fh	;c424   sigue hasta 76,79
	defb 0feh,051h,050h,050h,053h	;c426   linea de 81,80 a 80,83
	defb 053h,054h	;c42b   sigue hasta 83,84
	defb 055h,050h	;c42d   sigue hasta 85,80
	defb 051h,050h	;c42f   sigue hasta 81,80
	defb 0feh,057h,050h,056h,053h	;c431   linea de 87,80 a 86,83
	defb 059h,054h	;c436   sigue hasta 89,84
	defb 05bh,050h	;c438   sigue hasta 91,80
	defb 057h,050h	;c43a   sigue hasta 87,80
	defb 0feh,068h,040h,06ch,02fh	;c43c   linea de 104,64 a 108,47
	defb 076h,022h	;c441   sigue hasta 118,34
	defb 07ch,020h	;c443   sigue hasta 124,32
	defb 082h,022h	;c445   sigue hasta 130,34
	defb 086h,026h	;c447   sigue hasta 134,38
	defb 08dh,029h	;c449   sigue hasta 141,41
	defb 08fh,031h	;c44b   sigue hasta 143,49
	defb 08ch,03dh	;c44d   sigue hasta 140,61
	defb 081h,04ch	;c44f   sigue hasta 129,76
	defb 068h,040h	;c451   sigue hasta 104,64
	defb 0f9h,06fh,037h,001h	;c453   rellena desde 111,55 con el color 1
	defb 0fch,00bh	;c457   color 11
	defb 0feh,060h,05dh,080h,05dh	;c459   linea de 96,93 a 128,93
	defb 080h,04bh	;c45e   sigue hasta 128,75
	defb 079h,046h	;c460   sigue hasta 121,70
	defb 07dh,045h	;c462   sigue hasta 125,69
	defb 082h,041h	;c464   sigue hasta 130,65
	defb 085h,03bh	;c466   sigue hasta 133,59
	defb 072h,032h	;c468   sigue hasta 114,50
	defb 070h,03ah	;c46a   sigue hasta 112,58
	defb 070h,040h	;c46c   sigue hasta 112,64
	defb 071h,045h	;c46e   sigue hasta 113,69
	defb 06ch,044h	;c470   sigue hasta 108,68
	defb 068h,044h	;c472   sigue hasta 104,68
	defb 064h,04bh	;c474   sigue hasta 100,75
	defb 060h,05dh	;c476   sigue hasta 96,93
	defb 0f9h,06fh,058h,00bh	;c478   rellena desde 111,88 con el color 11
	defb 0fch,008h	;c47c   color 8
	defb 0feh,067h,05dh,06ch,04ch	;c47e   linea de 103,93 a 108,76
	defb 07bh,050h	;c483   sigue hasta 123,80
	defb 079h,05dh	;c485   sigue hasta 121,93
	defb 067h,05dh	;c487   sigue hasta 103,93
	defb 0f9h,06eh,055h,008h	;c489   rellena desde 110,85 con el color 8
	defb 0feh,072h,044h,06fh,04ch	;c48d   linea de 114,68 a 111,76
	defb 079h,04fh	;c492   sigue hasta 121,79
	defb 07ch,048h	;c494   sigue hasta 124,72
	defb 0fch,001h	;c496   color 1
	defb 0fdh,077h,038h	;c498   punto en 119,56
	defb 0fdh,07eh,03bh	;c49b   punto en 126,59
	defb 0feh,075h,03dh,075h,042h	;c49e   linea de 117,61 a 117,66
	defb 077h,043h	;c4a3   sigue hasta 119,67
	defb 07ah,040h	;c4a5   sigue hasta 122,64
	defb 075h,03dh	;c4a7   sigue hasta 117,61
	defb 0feh,01bh,05ch,01dh,05eh	;c4a9   linea de 27,92 a 29,94
	defb 0feh,019h,05eh,021h,05eh	;c4ae   linea de 25,94 a 33,94
	defb 0fbh,01bh,060h,01fh,062h	;c4b3   rectangulo de 27,96 a 31,98
	defb 0feh,019h,069h,019h,064h	;c4b8   linea de 25,105 a 25,100
	defb 021h,064h	;c4bd   sigue hasta 33,100
	defb 021h,069h	;c4bf   sigue hasta 33,105
	defb 0fbh,01bh,066h,01fh,068h	;c4c1   rectangulo de 27,102 a 31,104
	defb 0fbh,024h,060h,02ch,068h	;c4c6   rectangulo de 36,96 a 44,104
	defb 0feh,024h,064h,02ch,064h	;c4cb   linea de 36,100 a 44,100
	defb 0feh,028h,060h,028h,068h	;c4d0   linea de 40,96 a 40,104
	defb 0feh,035h,05eh,02fh,05eh	;c4d5   linea de 53,94 a 47,94
	defb 02fh,064h	;c4da   sigue hasta 47,100
	defb 037h,064h	;c4dc   sigue hasta 55,100
	defb 037h,069h	;c4de   sigue hasta 55,105
	defb 036h,069h	;c4e0   sigue hasta 54,105
	defb 0feh,02fh,060h,035h,060h	;c4e2   linea de 47,96 a 53,96
	defb 0feh,02fh,062h,035h,062h	;c4e7   linea de 47,98 a 53,98
	defb 0feh,032h,05eh,032h,064h	;c4ec   linea de 50,94 a 50,100
	defb 0feh,02fh,067h,035h,067h	;c4f1   linea de 47,103 a 53,103
	defb 0feh,03ah,061h,03dh,061h	;c4f6   linea de 58,97 a 61,97
	defb 0feh,03ch,060h,03ch,066h	;c4fb   linea de 60,96 a 60,102
	defb 0feh,03ah,066h,03dh,066h	;c500   linea de 58,102 a 61,102
	defb 0fbh,03fh,05eh,044h,062h	;c505   rectangulo de 63,94 a 68,98
	defb 0feh,03fh,060h,044h,060h	;c50a   linea de 63,96 a 68,96
	defb 0feh,03eh,064h,046h,064h	;c50f   linea de 62,100 a 70,100
	defb 0feh,040h,064h,03eh,067h	;c514   linea de 64,100 a 62,103
	defb 0feh,03fh,066h,046h,066h	;c519   linea de 63,102 a 70,102
	defb 045h,069h	;c51e   sigue hasta 69,105
	defb 044h,069h	;c520   sigue hasta 68,105
	defb 0feh,03fh,068h,042h,068h	;c522   linea de 63,104 a 66,104
	defb 0feh,017h,06fh,01ch,06fh	;c527   linea de 23,111 a 28,111
	defb 0feh,01ah,06eh,01bh,071h	;c52c   linea de 26,110 a 27,113
	defb 018h,072h	;c531   sigue hasta 24,114
	defb 017h,074h	;c533   sigue hasta 23,116
	defb 01ch,075h	;c535   sigue hasta 28,117
	defb 0feh,01eh,070h,022h,070h	;c537   linea de 30,112 a 34,112
	defb 022h,075h	;c53c   sigue hasta 34,117
	defb 0feh,021h,06eh,01fh,075h	;c53e   linea de 33,110 a 31,117
	defb 0feh,023h,06eh,024h,071h	;c543   linea de 35,110 a 36,113
	defb 0feh,027h,06eh,029h,06fh	;c548   linea de 39,110 a 41,111
	defb 0feh,026h,071h,02ah,071h	;c54d   linea de 38,113 a 42,113
	defb 025h,075h	;c552   sigue hasta 37,117
	defb 027h,073h	;c554   sigue hasta 39,115
	defb 029h,075h	;c556   sigue hasta 41,117
	defb 02ch,073h	;c558   sigue hasta 44,115
	defb 0feh,02eh,06eh,02eh,072h	;c55a   linea de 46,110 a 46,114
	defb 0feh,030h,070h,02eh,075h	;c55f   linea de 48,112 a 46,117
	defb 032h,075h	;c564   sigue hasta 50,117
	defb 0feh,031h,06eh,031h,070h	;c566   linea de 49,110 a 49,112
	defb 0feh,033h,06eh,033h,070h	;c56b   linea de 51,110 a 51,112
	defb 0feh,035h,06fh,039h,06fh	;c570   linea de 53,111 a 57,111
	defb 0feh,037h,06eh,037h,075h	;c575   linea de 55,110 a 55,117
	defb 035h,075h	;c57a   sigue hasta 53,117
	defb 034h,072h	;c57c   sigue hasta 52,114
	defb 038h,072h	;c57e   sigue hasta 56,114
	defb 03ah,073h	;c580   sigue hasta 58,115
	defb 039h,075h	;c582   sigue hasta 57,117
	defb 0feh,03ah,06eh,03ah,071h	;c584   linea de 58,110 a 58,113
	defb 0feh,03dh,06eh,03dh,071h	;c589   linea de 61,110 a 61,113
	defb 0feh,040h,06eh,040h,072h	;c58e   linea de 64,110 a 64,114
	defb 03eh,075h	;c593   sigue hasta 62,117
	defb 0ffh	;c595   fin

; La estación de Takadanobaba
dibujo_c596:
	defb 0fch,00eh	;c596   color 14
	defb 0fah,008h,008h,08fh,077h	;c598   rectangulo lleno de 8,8 a 143,119
	defb 0fch,007h	;c59d   color 7
	defb 0fah,008h,008h,016h,027h	;c59f   rectangulo lleno de 8,8 a 22,39
	defb 0fah,016h,008h,08fh,012h	;c5a4   rectangulo lleno de 22,8 a 143,18
	defb 0fch,00ch	;c5a9   color 12
	defb 0fah,022h,015h,035h,025h	;c5ab   rectangulo lleno de 34,21 a 53,37
	defb 0fah,037h,015h,04bh,025h	;c5b0   rectangulo lleno de 55,21 a 75,37
	defb 0fah,04dh,015h,061h,025h	;c5b5   rectangulo lleno de 77,21 a 97,37
	defb 0fah,063h,015h,076h,025h	;c5ba   rectangulo lleno de 99,21 a 118,37
	defb 0fah,078h,015h,08ch,025h	;c5bf   rectangulo lleno de 120,21 a 140,37
	defb 0fch,001h	;c5c4   color 1
	defb 0feh,008h,027h,08fh,027h	;c5c6   linea de 8,39 a 143,39
	defb 0fah,025h,02ah,05ch,041h	;c5cb   rectangulo lleno de 37,42 a 92,65
	defb 0feh,008h,041h,064h,041h	;c5d0   linea de 8,65 a 100,65
	defb 0fch,005h	;c5d5   color 5
	defb 0fah,064h,02dh,08fh,031h	;c5d7   rectangulo lleno de 100,45 a 143,49
	defb 0fch,006h	;c5dc   color 6
	defb 0fah,064h,031h,072h,03dh	;c5de   rectangulo lleno de 100,49 a 114,61
	defb 0fch,005h	;c5e3   color 5
	defb 0fah,064h,03eh,08fh,048h	;c5e5   rectangulo lleno de 100,62 a 143,72
	defb 0fch,001h	;c5ea   color 1
	defb 0fah,072h,031h,08fh,03dh	;c5ec   rectangulo lleno de 114,49 a 143,61
	defb 0fbh,008h,051h,08fh,053h	;c5f1   rectangulo de 8,81 a 143,83
	defb 0fch,00fh	;c5f6   color 15
	defb 0feh,022h,053h,008h,06ah	;c5f8   linea de 34,83 a 8,106
	defb 008h,077h	;c5fd   sigue hasta 8,119
	defb 010h,077h	;c5ff   sigue hasta 16,119
	defb 011h,076h	;c601   sigue hasta 17,118
	defb 07bh,076h	;c603   sigue hasta 123,118
	defb 07dh,077h	;c605   sigue hasta 125,119
	defb 08fh,077h	;c607   sigue hasta 143,119
	defb 08fh,072h	;c609   sigue hasta 143,114
	defb 069h,052h	;c60b   sigue hasta 105,82
	defb 05fh,052h	;c60d   sigue hasta 95,82
	defb 064h,05ah	;c60f   sigue hasta 100,90
	defb 026h,05ah	;c611   sigue hasta 38,90
	defb 02bh,053h	;c613   sigue hasta 43,83
	defb 022h,053h	;c615   sigue hasta 34,83
	defb 0feh,023h,05eh,019h,06ah	;c617   linea de 35,94 a 25,106
	defb 072h,06ah	;c61c   sigue hasta 114,106
	defb 068h,05eh	;c61e   sigue hasta 104,94
	defb 023h,05eh	;c620   sigue hasta 35,94
	defb 0f9h,01eh,05ah,00fh	;c622   rellena desde 30,90 con el color 15
	defb 0fah,008h,044h,029h,04ah	;c626   rectangulo lleno de 8,68 a 41,74
	defb 0fah,024h,04ah,027h,04fh	;c62b   rectangulo lleno de 36,74 a 39,79
	defb 0fah,01ah,04ah,01dh,04fh	;c630   rectangulo lleno de 26,74 a 29,79
	defb 0fah,010h,04ah,013h,04fh	;c635   rectangulo lleno de 16,74 a 19,79
	defb 0fah,008h,04ah,009h,04fh	;c63a   rectangulo lleno de 8,74 a 9,79
	defb 0fch,00eh	;c63f   color 14
	defb 0feh,02bh,017h,02bh,018h	;c641   linea de 43,23 a 43,24
	defb 0feh,026h,019h,031h,019h	;c646   linea de 38,25 a 49,25
	defb 0fbh,029h,01bh,02eh,01dh	;c64b   rectangulo de 41,27 a 46,29
	defb 0feh,026h,024h,026h,01fh	;c650   linea de 38,36 a 38,31
	defb 031h,01fh	;c655   sigue hasta 49,31
	defb 031h,024h	;c657   sigue hasta 49,36
	defb 0fbh,029h,021h,02fh,023h	;c659   rectangulo de 41,33 a 47,35
	defb 0fbh,03ch,018h,046h,022h	;c65e   rectangulo de 60,24 a 70,34
	defb 0feh,03ch,01dh,045h,01dh	;c663   linea de 60,29 a 69,29
	defb 0feh,041h,018h,041h,022h	;c668   linea de 65,24 a 65,34
	defb 0feh,05bh,017h,053h,017h	;c66d   linea de 91,23 a 83,23
	defb 053h,01dh	;c672   sigue hasta 83,29
	defb 05dh,01dh	;c674   sigue hasta 93,29
	defb 05ch,023h	;c676   sigue hasta 92,35
	defb 05bh,023h	;c678   sigue hasta 91,35
	defb 0feh,053h,019h,05ah,019h	;c67a   linea de 83,25 a 90,25
	defb 0feh,053h,01bh,05ah,01bh	;c67f   linea de 83,27 a 90,27
	defb 0feh,057h,017h,057h,01dh	;c684   linea de 87,23 a 87,29
	defb 0feh,052h,021h,05ah,021h	;c689   linea de 82,33 a 90,33
	defb 0feh,067h,018h,067h,020h	;c68e   linea de 103,24 a 103,32
	defb 0feh,066h,01bh,069h,01bh	;c693   linea de 102,27 a 105,27
	defb 0feh,066h,020h,069h,020h	;c698   linea de 102,32 a 105,32
	defb 0fbh,06bh,017h,072h,01bh	;c69d   rectangulo de 107,23 a 114,27
	defb 0feh,06bh,019h,072h,019h	;c6a2   linea de 107,25 a 114,25
	defb 0feh,06ah,01dh,074h,01dh	;c6a7   linea de 106,29 a 116,29
	defb 0feh,06dh,01dh,06ah,021h	;c6ac   linea de 109,29 a 106,33
	defb 06ch,01fh	;c6b1   sigue hasta 108,31
	defb 073h,01fh	;c6b3   sigue hasta 115,31
	defb 071h,023h	;c6b5   sigue hasta 113,35
	defb 070h,023h	;c6b7   sigue hasta 112,35
	defb 0feh,06ch,021h,071h,021h	;c6b9   linea de 108,33 a 113,33
	defb 0feh,081h,017h,07ch,017h	;c6be   linea de 129,23 a 124,23
	defb 07ch,01dh	;c6c3   sigue hasta 124,29
	defb 081h,01dh	;c6c5   sigue hasta 129,29
	defb 081h,022h	;c6c7   sigue hasta 129,34
	defb 080h,022h	;c6c9   sigue hasta 128,34
	defb 0feh,07ch,019h,081h,019h	;c6cb   linea de 124,25 a 129,25
	defb 0feh,07ch,01bh,081h,01bh	;c6d0   linea de 124,27 a 129,27
	defb 0feh,07fh,017h,07fh,01dh	;c6d5   linea de 127,23 a 127,29
	defb 0feh,07bh,020h,07fh,020h	;c6da   linea de 123,32 a 127,32
	defb 0fbh,083h,017h,088h,01bh	;c6df   rectangulo de 131,23 a 136,27
	defb 0feh,083h,01bh,083h,022h	;c6e4   linea de 131,27 a 131,34
	defb 0feh,083h,01dh,086h,021h	;c6e9   linea de 131,29 a 134,33
	defb 089h,022h	;c6ee   sigue hasta 137,34
	defb 0ffh	;c6f0   fin

; La calle Sakae
dibujo_c6f1:
	defb 0fch,007h	;c6f1   color 7
	defb 0fah,008h,008h,08fh,077h	;c6f3   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00fh	;c6f8   color 15
	defb 0fah,008h,041h,08fh,077h	;c6fa   rectangulo lleno de 8,65 a 143,119
	defb 0fch,00ah	;c6ff   color 10
	defb 0fah,008h,032h,08fh,041h	;c701   rectangulo lleno de 8,50 a 143,65
	defb 0fch,00bh	;c706   color 11
	defb 0feh,008h,032h,03fh,032h	;c708   linea de 8,50 a 63,50
	defb 03fh,049h	;c70d   sigue hasta 63,73
	defb 038h,04eh	;c70f   sigue hasta 56,78
	defb 008h,04eh	;c711   sigue hasta 8,78
	defb 008h,032h	;c713   sigue hasta 8,50
	defb 0fah,008h,032h,038h,04eh	;c715   rectangulo lleno de 8,50 a 56,78
	defb 0f9h,03ch,03ch,00bh	;c71a   rellena desde 60,60 con el color 11
	defb 0fch,001h	;c71e   color 1
	defb 0fah,042h,03ch,045h,041h	;c720   rectangulo lleno de 66,60 a 69,65
	defb 0fch,00fh	;c725   color 15
	defb 0fah,008h,03eh,03eh,040h	;c727   rectangulo lleno de 8,62 a 62,64
	defb 0fch,00eh	;c72c   color 14
	defb 0feh,008h,014h,037h,014h	;c72e   linea de 8,20 a 55,20
	defb 037h,04eh	;c733   sigue hasta 55,78
	defb 030h,055h	;c735   sigue hasta 48,85
	defb 008h,055h	;c737   sigue hasta 8,85
	defb 008h,014h	;c739   sigue hasta 8,20
	defb 0fah,008h,014h,030h,055h	;c73b   rectangulo lleno de 8,20 a 48,85
	defb 0f9h,032h,03ch,00eh	;c740   rellena desde 50,60 con el color 14
	defb 0fch,00fh	;c744   color 15
	defb 0feh,032h,051h,032h,049h	;c746   linea de 50,81 a 50,73
	defb 035h,048h	;c74b   sigue hasta 53,72
	defb 035h,04eh	;c74d   sigue hasta 53,78
	defb 032h,051h	;c74f   sigue hasta 50,81
	defb 0f9h,034h,04bh,00fh	;c751   rellena desde 52,75 con el color 15
	defb 0fch,00ah	;c755   color 10
	defb 0feh,008h,008h,02fh,008h	;c757   linea de 8,8 a 47,8
	defb 02fh,055h	;c75c   sigue hasta 47,85
	defb 020h,064h	;c75e   sigue hasta 32,100
	defb 008h,064h	;c760   sigue hasta 8,100
	defb 008h,008h	;c762   sigue hasta 8,8
	defb 0fah,008h,008h,020h,064h	;c764   rectangulo lleno de 8,8 a 32,100
	defb 0fah,01eh,008h,02fh,055h	;c769   rectangulo lleno de 30,8 a 47,85
	defb 0f9h,023h,05ah,00ah	;c76e   rellena desde 35,90 con el color 10
	defb 0fch,00fh	;c772   color 15
	defb 0feh,020h,010h,02fh,013h	;c774   linea de 32,16 a 47,19
	defb 02fh,018h	;c779   sigue hasta 47,24
	defb 020h,016h	;c77b   sigue hasta 32,22
	defb 020h,010h	;c77d   sigue hasta 32,16
	defb 0f9h,028h,014h,00fh	;c77f   rellena desde 40,20 con el color 15
	defb 0feh,020h,03dh,02fh,03dh	;c783   linea de 32,61 a 47,61
	defb 02fh,040h	;c788   sigue hasta 47,64
	defb 020h,043h	;c78a   sigue hasta 32,67
	defb 020h,03dh	;c78c   sigue hasta 32,61
	defb 0f9h,028h,040h,00fh	;c78e   rellena desde 40,64 con el color 15
	defb 0fch,008h	;c792   color 8
	defb 0fah,030h,00bh,033h,014h	;c794   rectangulo lleno de 48,11 a 51,20
	defb 0fch,005h	;c799   color 5
	defb 0fah,030h,018h,033h,01eh	;c79b   rectangulo lleno de 48,24 a 51,30
	defb 0fch,00eh	;c7a0   color 14
	defb 0fah,048h,018h,08fh,04bh	;c7a2   rectangulo lleno de 72,24 a 143,75
	defb 0fch,00fh	;c7a7   color 15
	defb 0fah,04bh,014h,08fh,017h	;c7a9   rectangulo lleno de 75,20 a 143,23
	defb 0feh,04bh,014h,04fh,013h	;c7ae   linea de 75,20 a 79,19
	defb 08fh,013h	;c7b3   sigue hasta 143,19
	defb 0feh,04dh,00eh,04dh,014h	;c7b5   linea de 77,14 a 77,20
	defb 0fah,04ch,03fh,04eh,040h	;c7ba   rectangulo lleno de 76,63 a 78,64
	defb 0feh,04ch,042h,04eh,042h	;c7bf   linea de 76,66 a 78,66
	defb 0feh,04dh,040h,04dh,04ch	;c7c4   linea de 77,64 a 77,76
	defb 0fch,00bh	;c7c9   color 11
	defb 0feh,050h,00eh,050h,052h	;c7cb   linea de 80,14 a 80,82
	defb 058h,059h	;c7d0   sigue hasta 88,89
	defb 08fh,059h	;c7d2   sigue hasta 143,89
	defb 08fh,00ah	;c7d4   sigue hasta 143,10
	defb 058h,00ah	;c7d6   sigue hasta 88,10
	defb 050h,00eh	;c7d8   sigue hasta 80,14
	defb 0fah,058h,00ah,08fh,059h	;c7da   rectangulo lleno de 88,10 a 143,89
	defb 0f9h,055h,046h,00bh	;c7df   rellena desde 85,70 con el color 11
	defb 0fch,00ah	;c7e3   color 10
	defb 0feh,058h,008h,058h,059h	;c7e5   linea de 88,8 a 88,89
	defb 06fh,065h	;c7ea   sigue hasta 111,101
	defb 08fh,065h	;c7ec   sigue hasta 143,101
	defb 08fh,008h	;c7ee   sigue hasta 143,8
	defb 058h,008h	;c7f0   sigue hasta 88,8
	defb 0fah,06fh,008h,08fh,065h	;c7f2   rectangulo lleno de 111,8 a 143,101
	defb 0fah,058h,008h,06fh,059h	;c7f7   rectangulo lleno de 88,8 a 111,89
	defb 0f9h,069h,05fh,00ah	;c7fc   rellena desde 105,95 con el color 10
	defb 0fch,00eh	;c800   color 14
	defb 0feh,008h,065h,01fh,065h	;c802   linea de 8,101 a 31,101
	defb 018h,06eh	;c807   sigue hasta 24,110
	defb 008h,06eh	;c809   sigue hasta 8,110
	defb 008h,065h	;c80b   sigue hasta 8,101
	defb 0f9h,014h,069h,00eh	;c80d   rellena desde 20,105 con el color 14
	defb 0feh,06fh,065h,079h,06eh	;c811   linea de 111,101 a 121,110
	defb 08fh,06eh	;c816   sigue hasta 143,110
	defb 08fh,065h	;c818   sigue hasta 143,101
	defb 06fh,065h	;c81a   sigue hasta 111,101
	defb 0f9h,082h,069h,00eh	;c81c   rellena desde 130,105 con el color 14
	defb 0fch,00fh	;c820   color 15
	defb 0fah,008h,05ah,018h,061h	;c822   rectangulo lleno de 8,90 a 24,97
	defb 0fah,008h,062h,00bh,06bh	;c827   rectangulo lleno de 8,98 a 11,107
	defb 0fah,012h,062h,016h,06bh	;c82c   rectangulo lleno de 18,98 a 22,107
	defb 0fah,07ah,05ah,08fh,061h	;c831   rectangulo lleno de 122,90 a 143,97
	defb 0fah,07fh,062h,083h,06bh	;c836   rectangulo lleno de 127,98 a 131,107
	defb 0fah,08ah,062h,08eh,06bh	;c83b   rectangulo lleno de 138,98 a 142,107
	defb 0fch,003h	;c840   color 3
	defb 0fah,065h,015h,06bh,03ah	;c842   rectangulo lleno de 101,21 a 107,58
	defb 0fch,008h	;c847   color 8
	defb 0feh,05bh,008h,05bh,010h	;c849   linea de 91,8 a 91,16
	defb 06ch,00eh	;c84e   sigue hasta 108,14
	defb 06ch,008h	;c850   sigue hasta 108,8
	defb 05bh,008h	;c852   sigue hasta 91,8
	defb 0f9h,064h,00ch,008h	;c854   rellena desde 100,12 con el color 8
	defb 0fch,001h	;c858   color 1
	defb 0feh,05ch,05bh,05ch,045h	;c85a   linea de 92,91 a 92,69
	defb 06bh,045h	;c85f   sigue hasta 107,69
	defb 06bh,063h	;c861   sigue hasta 107,99
	defb 05ch,05bh	;c863   sigue hasta 92,91
	defb 0f9h,064h,050h,001h	;c865   rellena desde 100,80 con el color 1
	defb 0fch,002h	;c869   color 2
	defb 0fah,05ah,03eh,06ch,044h	;c86b   rectangulo lleno de 90,62 a 108,68
	defb 0fch,001h	;c870   color 1
	defb 0feh,01fh,008h,01fh,065h	;c872   linea de 31,8 a 31,101
	defb 0feh,070h,008h,070h,01eh	;c877   linea de 112,8 a 112,30
	defb 0fch,00fh	;c87c   color 15
	defb 0fah,01bh,01dh,01fh,065h	;c87e   rectangulo lleno de 27,29 a 31,101
	defb 0fah,070h,01dh,074h,065h	;c883   rectangulo lleno de 112,29 a 116,101
	defb 0fah,01bh,01dh,06fh,034h	;c888   rectangulo lleno de 27,29 a 111,52
	defb 0fch,001h	;c88d   color 1
	defb 0feh,027h,025h,031h,025h	;c88f   linea de 39,37 a 49,37
	defb 0feh,02ch,022h,030h,029h	;c894   linea de 44,34 a 48,41
	defb 02ah,02ah	;c899   sigue hasta 42,42
	defb 028h,02dh	;c89b   sigue hasta 40,45
	defb 02ah,02fh	;c89d   sigue hasta 42,47
	defb 030h,030h	;c89f   sigue hasta 48,48
	defb 0feh,034h,028h,03ch,028h	;c8a1   linea de 52,40 a 60,40
	defb 03dh,02bh	;c8a6   sigue hasta 61,43
	defb 03bh,030h	;c8a8   sigue hasta 59,48
	defb 0feh,038h,022h,036h,030h	;c8aa   linea de 56,34 a 54,48
	defb 0feh,03ch,024h,03eh,028h	;c8af   linea de 60,36 a 62,40
	defb 0feh,045h,021h,046h,025h	;c8b4   linea de 69,33 a 70,37
	defb 0feh,041h,027h,04ah,027h	;c8b9   linea de 65,39 a 74,39
	defb 041h,030h	;c8be   sigue hasta 65,48
	defb 046h,02dh	;c8c0   sigue hasta 70,45
	defb 04ah,030h	;c8c2   sigue hasta 74,48
	defb 0feh,053h,022h,059h,022h	;c8c4   linea de 83,34 a 89,34
	defb 057h,025h	;c8c9   sigue hasta 87,37
	defb 055h,023h	;c8cb   sigue hasta 85,35
	defb 0feh,054h,02dh,054h,025h	;c8cd   linea de 84,45 a 84,37
	defb 059h,025h	;c8d2   sigue hasta 89,37
	defb 059h,02dh	;c8d4   sigue hasta 89,45
	defb 0fbh,054h,027h,059h,02ah	;c8d6   rectangulo de 84,39 a 89,42
	defb 0feh,057h,025h,057h,02ch	;c8db   linea de 87,37 a 87,44
	defb 0feh,04eh,024h,051h,025h	;c8e0   linea de 78,36 a 81,37
	defb 0feh,04dh,027h,051h,027h	;c8e5   linea de 77,39 a 81,39
	defb 04eh,02eh	;c8ea   sigue hasta 78,46
	defb 050h,02dh	;c8ec   sigue hasta 80,45
	defb 054h,030h	;c8ee   sigue hasta 84,48
	defb 05dh,02dh	;c8f0   sigue hasta 93,45
	defb 0feh,061h,022h,061h,029h	;c8f2   linea de 97,34 a 97,41
	defb 0feh,066h,022h,066h,02ch	;c8f7   linea de 102,34 a 102,44
	defb 062h,030h	;c8fc   sigue hasta 98,48
	defb 0ffh	;c8fe   fin

; El portero del Le Blanc
dibujo_c8ff:
	defb 0fch,00fh	;c8ff   color 15
	defb 0fah,008h,008h,08fh,077h	;c901   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00bh	;c906   color 11
	defb 0feh,053h,047h,055h,044h	;c908   linea de 83,71 a 85,68
	defb 053h,042h	;c90d   sigue hasta 83,66
	defb 051h,03eh	;c90f   sigue hasta 81,62
	defb 051h,031h	;c911   sigue hasta 81,49
	defb 053h,02dh	;c913   sigue hasta 83,45
	defb 059h,020h	;c915   sigue hasta 89,32
	defb 05eh,01eh	;c917   sigue hasta 94,30
	defb 062h,01eh	;c919   sigue hasta 98,30
	defb 074h,027h	;c91b   sigue hasta 116,39
	defb 077h,02bh	;c91d   sigue hasta 119,43
	defb 077h,031h	;c91f   sigue hasta 119,49
	defb 072h,03bh	;c921   sigue hasta 114,59
	defb 06eh,040h	;c923   sigue hasta 110,64
	defb 06ch,041h	;c925   sigue hasta 108,65
	defb 069h,044h	;c927   sigue hasta 105,68
	defb 067h,046h	;c929   sigue hasta 103,70
	defb 060h,048h	;c92b   sigue hasta 96,72
	defb 05eh,04ch	;c92d   sigue hasta 94,76
	defb 053h,047h	;c92f   sigue hasta 83,71
	defb 0f9h,05ah,032h,00bh	;c931   rellena desde 90,50 con el color 11
	defb 0fch,001h	;c935   color 1
	defb 0feh,02bh,077h,018h,06dh	;c937   linea de 43,119 a 24,109
	defb 018h,05eh	;c93c   sigue hasta 24,94
	defb 02ah,065h	;c93e   sigue hasta 42,101
	defb 039h,045h	;c940   sigue hasta 57,69
	defb 040h,044h	;c942   sigue hasta 64,68
	defb 04eh,045h	;c944   sigue hasta 78,69
	defb 053h,046h	;c946   sigue hasta 83,70
	defb 04dh,062h	;c948   sigue hasta 77,98
	defb 060h,049h	;c94a   sigue hasta 96,73
	defb 065h,04bh	;c94c   sigue hasta 101,75
	defb 073h,052h	;c94e   sigue hasta 115,82
	defb 077h,055h	;c950   sigue hasta 119,85
	defb 077h,05bh	;c952   sigue hasta 119,91
	defb 076h,06ah	;c954   sigue hasta 118,106
	defb 073h,077h	;c956   sigue hasta 115,119
	defb 02bh,077h	;c958   sigue hasta 43,119
	defb 0f9h,03ch,050h,001h	;c95a   rellena desde 60,80 con el color 1
	defb 0fch,00bh	;c95e   color 11
	defb 0feh,017h,05eh,017h,059h	;c960   linea de 23,94 a 23,89
	defb 015h,057h	;c965   sigue hasta 21,87
	defb 014h,059h	;c967   sigue hasta 20,89
	defb 00dh,052h	;c969   sigue hasta 13,82
	defb 00ch,054h	;c96b   sigue hasta 12,84
	defb 00ah,054h	;c96d   sigue hasta 10,84
	defb 00ah,05ah	;c96f   sigue hasta 10,90
	defb 00eh,062h	;c971   sigue hasta 14,98
	defb 015h,066h	;c973   sigue hasta 21,102
	defb 017h,06ah	;c975   sigue hasta 23,106
	defb 017h,05eh	;c977   sigue hasta 23,94
	defb 0f9h,00fh,05ah,00bh	;c979   rellena desde 15,90 con el color 11
	defb 0feh,051h,06ah,04fh,067h	;c97d   linea de 81,106 a 79,103
	defb 047h,064h	;c982   sigue hasta 71,100
	defb 048h,067h	;c984   sigue hasta 72,103
	defb 03fh,066h	;c986   sigue hasta 63,102
	defb 03dh,067h	;c988   sigue hasta 61,103
	defb 03dh,06bh	;c98a   sigue hasta 61,107
	defb 049h,072h	;c98c   sigue hasta 73,114
	defb 04fh,072h	;c98e   sigue hasta 79,114
	defb 051h,06ah	;c990   sigue hasta 81,106
	defb 0f9h,046h,06bh,00bh	;c992   rellena desde 70,107 con el color 11
	defb 0fch,001h	;c996   color 1
	defb 0feh,053h,02ch,053h,02bh	;c998   linea de 83,44 a 83,43
	defb 059h,020h	;c99d   sigue hasta 89,32
	defb 05eh,01eh	;c99f   sigue hasta 94,30
	defb 062h,01eh	;c9a1   sigue hasta 98,30
	defb 074h,027h	;c9a3   sigue hasta 116,39
	defb 077h,02bh	;c9a5   sigue hasta 119,43
	defb 077h,031h	;c9a7   sigue hasta 119,49
	defb 072h,03bh	;c9a9   sigue hasta 114,59
	defb 06fh,03bh	;c9ab   sigue hasta 111,59
	defb 072h,035h	;c9ad   sigue hasta 114,53
	defb 071h,02fh	;c9af   sigue hasta 113,47
	defb 071h,02fh	;c9b1   sigue hasta 113,47
	defb 06eh,02dh	;c9b3   sigue hasta 110,45
	defb 069h,02dh	;c9b5   sigue hasta 105,45
	defb 063h,02bh	;c9b7   sigue hasta 99,43
	defb 060h,027h	;c9b9   sigue hasta 96,39
	defb 05ch,026h	;c9bb   sigue hasta 92,38
	defb 057h,028h	;c9bd   sigue hasta 87,40
	defb 053h,02ch	;c9bf   sigue hasta 83,44
	defb 0f9h,064h,028h,001h	;c9c1   rellena desde 100,40 con el color 1
	defb 0feh,059h,02ch,05bh,02ch	;c9c5   linea de 89,44 a 91,44
	defb 05eh,02dh	;c9ca   sigue hasta 94,45
	defb 060h,02fh	;c9cc   sigue hasta 96,47
	defb 0feh,066h,032h,06ah,032h	;c9ce   linea de 102,50 a 106,50
	defb 06dh,034h	;c9d3   sigue hasta 109,52
	defb 06dh,035h	;c9d5   sigue hasta 109,53
	defb 0feh,059h,031h,05ch,031h	;c9d7   linea de 89,49 a 92,49
	defb 05eh,033h	;c9dc   sigue hasta 94,51
	defb 0feh,065h,036h,068h,036h	;c9de   linea de 101,54 a 104,54
	defb 06ah,039h	;c9e3   sigue hasta 106,57
	defb 0feh,05dh,03ah,05fh,03bh	;c9e5   linea de 93,58 a 95,59
	defb 0feh,059h,03dh,05fh,040h	;c9ea   linea de 89,61 a 95,64
	defb 0fch,009h	;c9ef   color 9
	defb 0fah,009h,011h,04fh,03dh	;c9f1   rectangulo lleno de 9,17 a 79,61
	defb 0fch,00fh	;c9f6   color 15
	defb 0feh,015h,01bh,015h,023h	;c9f8   linea de 21,27 a 21,35
	defb 013h,02ah	;c9fd   sigue hasta 19,42
	defb 00ch,034h	;c9ff   sigue hasta 12,52
	defb 017h,023h	;ca01   sigue hasta 23,35
	defb 01ah,01bh	;ca03   sigue hasta 26,27
	defb 015h,01bh	;ca05   sigue hasta 21,27
	defb 0feh,01ch,01bh,01ch,031h	;ca07   linea de 28,27 a 28,49
	defb 024h,026h	;ca0c   sigue hasta 36,38
	defb 01dh,02bh	;ca0e   sigue hasta 29,43
	defb 01dh,01bh	;ca10   sigue hasta 29,27
	defb 0f9h,016h,01ch,00fh	;ca12   rellena desde 22,28 con el color 15
	defb 0f9h,01eh,02ch,00fh	;ca16   rellena desde 30,44 con el color 15
	defb 0feh,022h,01bh,022h,01ch	;ca1a   linea de 34,27 a 34,28
	defb 02eh,01ch	;ca1f   sigue hasta 46,28
	defb 02ch,024h	;ca21   sigue hasta 44,36
	defb 025h,02eh	;ca23   sigue hasta 37,46
	defb 02eh,024h	;ca25   sigue hasta 46,36
	defb 031h,01bh	;ca27   sigue hasta 49,27
	defb 022h,01bh	;ca29   sigue hasta 34,27
	defb 0fbh,030h,016h,031h,019h	;ca2b   rectangulo de 48,22 a 49,25
	defb 0fbh,033h,016h,034h,019h	;ca30   rectangulo de 51,22 a 52,25
	defb 0f9h,02fh,01dh,00fh	;ca35   rellena desde 47,29 con el color 15
	defb 0fah,035h,01bh,03dh,01ch	;ca39   rectangulo lleno de 53,27 a 61,28
	defb 0fah,034h,01fh,03eh,020h	;ca3e   rectangulo lleno de 52,31 a 62,32
	defb 0feh,03ah,020h,039h,023h	;ca43   linea de 58,32 a 57,35
	defb 035h,02ch	;ca48   sigue hasta 53,44
	defb 039h,027h	;ca4a   sigue hasta 57,39
	defb 03bh,024h	;ca4c   sigue hasta 59,36
	defb 03eh,020h	;ca4e   sigue hasta 62,32
	defb 0feh,035h,02ch,032h,02fh	;ca50   linea de 53,44 a 50,47
	defb 02eh,031h	;ca55   sigue hasta 46,49
	defb 0f9h,03bh,020h,00fh	;ca57   rellena desde 59,32 con el color 15
	defb 0fah,042h,01eh,047h,01fh	;ca5b   rectangulo lleno de 66,30 a 71,31
	defb 0feh,03dh,02ch,041h,02ah	;ca60   linea de 61,44 a 65,42
	defb 047h,026h	;ca65   sigue hasta 71,38
	defb 04dh,021h	;ca67   sigue hasta 77,33
	defb 04ah,026h	;ca69   sigue hasta 74,38
	defb 044h,02bh	;ca6b   sigue hasta 68,43
	defb 03dh,02fh	;ca6d   sigue hasta 61,47
	defb 03dh,02ch	;ca6f   sigue hasta 61,44
	defb 0feh,04dh,021h,04eh,01fh	;ca71   linea de 77,33 a 78,31
	defb 0f9h,03eh,02dh,00fh	;ca76   rellena desde 62,45 con el color 15
	defb 0f9h,03bh,022h,00fh	;ca7a   rellena desde 59,34 con el color 15
	defb 0ffh	;ca7e   fin

; Akemi
dibujo_ca7f:
	defb 0fch,005h	;ca7f   color 5
	defb 0fah,008h,008h,08fh,077h	;ca81   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00dh	;ca86   color 13
	defb 0feh,008h,03bh,014h,03bh	;ca88   linea de 8,59 a 20,59
	defb 045h,03eh	;ca8d   sigue hasta 69,62
	defb 06bh,041h	;ca8f   sigue hasta 107,65
	defb 084h,049h	;ca91   sigue hasta 132,73
	defb 08bh,04eh	;ca93   sigue hasta 139,78
	defb 08bh,062h	;ca95   sigue hasta 139,98
	defb 086h,077h	;ca97   sigue hasta 134,119
	defb 008h,077h	;ca99   sigue hasta 8,119
	defb 008h,03bh	;ca9b   sigue hasta 8,59
	defb 0fah,008h,049h,084h,077h	;ca9d   rectangulo lleno de 8,73 a 132,119
	defb 0f9h,00ah,041h,00dh	;caa2   rellena desde 10,65 con el color 13
	defb 0f9h,087h,050h,00dh	;caa6   rellena desde 135,80 con el color 13
	defb 0fch,00eh	;caaa   color 14
	defb 0feh,008h,060h,026h,060h	;caac   linea de 8,96 a 38,96
	defb 030h,060h	;cab1   sigue hasta 48,96
	defb 03ah,069h	;cab3   sigue hasta 58,105
	defb 038h,072h	;cab5   sigue hasta 56,114
	defb 032h,075h	;cab7   sigue hasta 50,117
	defb 029h,077h	;cab9   sigue hasta 41,119
	defb 008h,077h	;cabb   sigue hasta 8,119
	defb 008h,060h	;cabd   sigue hasta 8,96
	defb 0f9h,014h,064h,00eh	;cabf   rellena desde 20,100 con el color 14
	defb 0fch,00bh	;cac3   color 11
	defb 0feh,040h,02ch,03fh,031h	;cac5   linea de 64,44 a 63,49
	defb 043h,036h	;caca   sigue hasta 67,54
	defb 043h,038h	;cacc   sigue hasta 67,56
	defb 045h,03dh	;cace   sigue hasta 69,61
	defb 049h,040h	;cad0   sigue hasta 73,64
	defb 04ch,042h	;cad2   sigue hasta 76,66
	defb 04fh,043h	;cad4   sigue hasta 79,67
	defb 050h,043h	;cad6   sigue hasta 80,67
	defb 050h,044h	;cad8   sigue hasta 80,68
	defb 04ah,044h	;cada   sigue hasta 74,68
	defb 048h,046h	;cadc   sigue hasta 72,70
	defb 040h,04dh	;cade   sigue hasta 64,77
	defb 031h,056h	;cae0   sigue hasta 49,86
	defb 02eh,05bh	;cae2   sigue hasta 46,91
	defb 030h,062h	;cae4   sigue hasta 48,98
	defb 037h,06ah	;cae6   sigue hasta 55,106
	defb 038h,072h	;cae8   sigue hasta 56,114
	defb 03ah,077h	;caea   sigue hasta 58,119
	defb 03eh,077h	;caec   sigue hasta 62,119
	defb 03eh,075h	;caee   sigue hasta 62,117
	defb 03fh,076h	;caf0   sigue hasta 63,118
	defb 040h,071h	;caf2   sigue hasta 64,113
	defb 03ch,068h	;caf4   sigue hasta 60,104
	defb 03bh,060h	;caf6   sigue hasta 59,96
	defb 038h,05ch	;caf8   sigue hasta 56,92
	defb 042h,057h	;cafa   sigue hasta 66,87
	defb 042h,059h	;cafc   sigue hasta 66,89
	defb 044h,05eh	;cafe   sigue hasta 68,94
	defb 043h,06dh	;cb00   sigue hasta 67,109
	defb 041h,077h	;cb02   sigue hasta 65,119
	defb 062h,077h	;cb04   sigue hasta 98,119
	defb 06ch,077h	;cb06   sigue hasta 108,119
	defb 06eh,068h	;cb08   sigue hasta 110,104
	defb 06eh,04dh	;cb0a   sigue hasta 110,77
	defb 06ch,048h	;cb0c   sigue hasta 108,72
	defb 069h,044h	;cb0e   sigue hasta 105,68
	defb 066h,043h	;cb10   sigue hasta 102,67
	defb 063h,043h	;cb12   sigue hasta 99,67
	defb 05fh,042h	;cb14   sigue hasta 95,66
	defb 05bh,041h	;cb16   sigue hasta 91,65
	defb 05ah,03fh	;cb18   sigue hasta 90,63
	defb 059h,03ah	;cb1a   sigue hasta 89,58
	defb 05bh,035h	;cb1c   sigue hasta 91,53
	defb 05dh,033h	;cb1e   sigue hasta 93,51
	defb 05eh,02eh	;cb20   sigue hasta 94,46
	defb 040h,02ch	;cb22   sigue hasta 64,44
	defb 0f9h,050h,03ch,00bh	;cb24   rellena desde 80,60 con el color 11
	defb 0fch,001h	;cb28   color 1
	defb 0feh,040h,02ch,047h,030h	;cb2a   linea de 64,44 a 71,48
	defb 04dh,030h	;cb2f   sigue hasta 77,48
	defb 04fh,02fh	;cb31   sigue hasta 79,47
	defb 054h,031h	;cb33   sigue hasta 84,49
	defb 058h,031h	;cb35   sigue hasta 88,49
	defb 05bh,030h	;cb37   sigue hasta 91,48
	defb 05ch,02eh	;cb39   sigue hasta 92,46
	defb 05eh,02eh	;cb3b   sigue hasta 94,46
	defb 05dh,033h	;cb3d   sigue hasta 93,51
	defb 05bh,035h	;cb3f   sigue hasta 91,53
	defb 059h,03ah	;cb41   sigue hasta 89,58
	defb 05ah,03fh	;cb43   sigue hasta 90,63
	defb 05bh,041h	;cb45   sigue hasta 91,65
	defb 05fh,042h	;cb47   sigue hasta 95,66
	defb 066h,043h	;cb49   sigue hasta 102,67
	defb 069h,044h	;cb4b   sigue hasta 105,68
	defb 06ch,048h	;cb4d   sigue hasta 108,72
	defb 06bh,041h	;cb4f   sigue hasta 107,65
	defb 068h,039h	;cb51   sigue hasta 104,57
	defb 066h,030h	;cb53   sigue hasta 102,48
	defb 064h,020h	;cb55   sigue hasta 100,32
	defb 062h,018h	;cb57   sigue hasta 98,24
	defb 05bh,010h	;cb59   sigue hasta 91,16
	defb 054h,00eh	;cb5b   sigue hasta 84,14
	defb 04eh,00fh	;cb5d   sigue hasta 78,15
	defb 049h,011h	;cb5f   sigue hasta 73,17
	defb 03fh,013h	;cb61   sigue hasta 63,19
	defb 038h,018h	;cb63   sigue hasta 56,24
	defb 033h,022h	;cb65   sigue hasta 51,34
	defb 033h,02bh	;cb67   sigue hasta 51,43
	defb 037h,032h	;cb69   sigue hasta 55,50
	defb 040h,035h	;cb6b   sigue hasta 64,53
	defb 043h,035h	;cb6d   sigue hasta 67,53
	defb 03fh,031h	;cb6f   sigue hasta 63,49
	defb 040h,02ch	;cb71   sigue hasta 64,44
	defb 0f9h,046h,01eh,001h	;cb73   rellena desde 70,30 con el color 1
	defb 0fch,00bh	;cb77   color 11
	defb 0feh,03fh,031h,043h,036h	;cb79   linea de 63,49 a 67,54
	defb 043h,038h	;cb7e   sigue hasta 67,56
	defb 04bh,038h	;cb80   sigue hasta 75,56
	defb 04bh,031h	;cb82   sigue hasta 75,49
	defb 03fh,031h	;cb84   sigue hasta 63,49
	defb 0f9h,046h,033h,00bh	;cb86   rellena desde 70,51 con el color 11
	defb 0feh,058h,031h,05bh,030h	;cb8a   linea de 88,49 a 91,48
	defb 05ch,02eh	;cb8f   sigue hasta 92,46
	defb 05eh,02eh	;cb91   sigue hasta 94,46
	defb 05dh,033h	;cb93   sigue hasta 93,51
	defb 05bh,035h	;cb95   sigue hasta 91,53
	defb 059h,03ah	;cb97   sigue hasta 89,58
	defb 05ah,03fh	;cb99   sigue hasta 90,63
	defb 05bh,041h	;cb9b   sigue hasta 91,65
	defb 05fh,042h	;cb9d   sigue hasta 95,66
	defb 063h,042h	;cb9f   sigue hasta 99,66
	defb 066h,043h	;cba1   sigue hasta 102,67
	defb 069h,044h	;cba3   sigue hasta 105,68
	defb 06ch,048h	;cba5   sigue hasta 108,72
	defb 058h,048h	;cba7   sigue hasta 88,72
	defb 058h,031h	;cba9   sigue hasta 88,49
	defb 0f9h,05ah,046h,00bh	;cbab   rellena desde 90,70 con el color 11
	defb 0f9h,05ch,032h,00bh	;cbaf   rellena desde 92,50 con el color 11
	defb 0f9h,05ah,040h,00bh	;cbb3   rellena desde 90,64 con el color 11
	defb 0f9h,063h,043h,00bh	;cbb7   rellena desde 99,67 con el color 11
	defb 0f9h,059h,03eh,00bh	;cbbb   rellena desde 89,62 con el color 11
	defb 0f9h,059h,041h,00bh	;cbbf   rellena desde 89,65 con el color 11
	defb 0fch,001h	;cbc3   color 1
	defb 0feh,045h,033h,046h,032h	;cbc5   linea de 69,51 a 70,50
	defb 047h,032h	;cbca   sigue hasta 71,50
	defb 048h,032h	;cbcc   sigue hasta 72,50
	defb 048h,035h	;cbce   sigue hasta 72,53
	defb 047h,035h	;cbd0   sigue hasta 71,53
	defb 047h,032h	;cbd2   sigue hasta 71,50
	defb 0feh,04fh,03ch,04dh,03ch	;cbd4   linea de 79,60 a 77,60
	defb 0fch,00dh	;cbd9   color 13
	defb 0feh,04eh,043h,054h,03fh	;cbdb   linea de 78,67 a 84,63
	defb 0fch,009h	;cbe0   color 9
	defb 0feh,041h,077h,043h,06dh	;cbe2   linea de 65,119 a 67,109
	defb 044h,05eh	;cbe7   sigue hasta 68,94
	defb 042h,057h	;cbe9   sigue hasta 66,87
	defb 042h,053h	;cbeb   sigue hasta 66,83
	defb 04ch,04ah	;cbed   sigue hasta 76,74
	defb 04fh,051h	;cbef   sigue hasta 79,81
	defb 05ah,04ch	;cbf1   sigue hasta 90,76
	defb 060h,043h	;cbf3   sigue hasta 96,67
	defb 05ah,04ch	;cbf5   sigue hasta 90,76
	defb 05eh,052h	;cbf7   sigue hasta 94,82
	defb 063h,056h	;cbf9   sigue hasta 99,86
	defb 065h,062h	;cbfb   sigue hasta 101,98
	defb 065h,067h	;cbfd   sigue hasta 101,103
	defb 063h,070h	;cbff   sigue hasta 99,112
	defb 062h,077h	;cc01   sigue hasta 98,119
	defb 041h,077h	;cc03   sigue hasta 65,119
	defb 0f9h,050h,05ah,009h	;cc05   rellena desde 80,90 con el color 9
	defb 0ffh	;cc09   fin

; Emmy
dibujo_cc0a:
	defb 0fch,00fh	;cc0a   color 15
	defb 0fah,008h,008h,08fh,077h	;cc0c   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00bh	;cc11   color 11
	defb 0fah,01fh,015h,07ah,077h	;cc13   rectangulo lleno de 31,21 a 122,119
	defb 0fch,001h	;cc18   color 1
	defb 0feh,010h,077h,012h,06eh	;cc1a   linea de 16,119 a 18,110
	defb 017h,064h	;cc1f   sigue hasta 23,100
	defb 01eh,056h	;cc21   sigue hasta 30,86
	defb 01fh,04dh	;cc23   sigue hasta 31,77
	defb 01eh,048h	;cc25   sigue hasta 30,72
	defb 018h,03eh	;cc27   sigue hasta 24,62
	defb 00eh,032h	;cc29   sigue hasta 14,50
	defb 008h,022h	;cc2b   sigue hasta 8,34
	defb 008h,008h	;cc2d   sigue hasta 8,8
	defb 08fh,008h	;cc2f   sigue hasta 143,8
	defb 08fh,048h	;cc31   sigue hasta 143,72
	defb 08ch,057h	;cc33   sigue hasta 140,87
	defb 08ch,066h	;cc35   sigue hasta 140,102
	defb 08fh,077h	;cc37   sigue hasta 143,119
	defb 06eh,077h	;cc39   sigue hasta 110,119
	defb 06bh,075h	;cc3b   sigue hasta 107,117
	defb 068h,071h	;cc3d   sigue hasta 104,113
	defb 067h,065h	;cc3f   sigue hasta 103,101
	defb 068h,05dh	;cc41   sigue hasta 104,93
	defb 06bh,057h	;cc43   sigue hasta 107,87
	defb 06dh,052h	;cc45   sigue hasta 109,82
	defb 06fh,052h	;cc47   sigue hasta 111,82
	defb 076h,04ah	;cc49   sigue hasta 118,74
	defb 079h,042h	;cc4b   sigue hasta 121,66
	defb 078h,03ch	;cc4d   sigue hasta 120,60
	defb 075h,03ah	;cc4f   sigue hasta 117,58
	defb 073h,03ch	;cc51   sigue hasta 115,60
	defb 06fh,048h	;cc53   sigue hasta 111,72
	defb 070h,03fh	;cc55   sigue hasta 112,63
	defb 070h,036h	;cc57   sigue hasta 112,54
	defb 06dh,033h	;cc59   sigue hasta 109,51
	defb 066h,02ch	;cc5b   sigue hasta 102,44
	defb 060h,023h	;cc5d   sigue hasta 96,35
	defb 05dh,019h	;cc5f   sigue hasta 93,25
	defb 05ch,025h	;cc61   sigue hasta 92,37
	defb 05eh,02fh	;cc63   sigue hasta 94,47
	defb 050h,027h	;cc65   sigue hasta 80,39
	defb 049h,020h	;cc67   sigue hasta 73,32
	defb 045h,017h	;cc69   sigue hasta 69,23
	defb 045h,022h	;cc6b   sigue hasta 69,34
	defb 049h,02bh	;cc6d   sigue hasta 73,43
	defb 04fh,033h	;cc6f   sigue hasta 79,51
	defb 047h,034h	;cc71   sigue hasta 71,52
	defb 040h,031h	;cc73   sigue hasta 64,49
	defb 039h,02ah	;cc75   sigue hasta 57,42
	defb 035h,020h	;cc77   sigue hasta 53,32
	defb 034h,018h	;cc79   sigue hasta 52,24
	defb 031h,01ah	;cc7b   sigue hasta 49,26
	defb 02eh,02eh	;cc7d   sigue hasta 46,46
	defb 030h,032h	;cc7f   sigue hasta 48,50
	defb 02bh,034h	;cc81   sigue hasta 43,52
	defb 026h,033h	;cc83   sigue hasta 38,51
	defb 029h,03bh	;cc85   sigue hasta 41,59
	defb 02bh,047h	;cc87   sigue hasta 43,71
	defb 02ch,055h	;cc89   sigue hasta 44,85
	defb 02eh,05ch	;cc8b   sigue hasta 46,92
	defb 034h,063h	;cc8d   sigue hasta 52,99
	defb 042h,06dh	;cc8f   sigue hasta 66,109
	defb 042h,075h	;cc91   sigue hasta 66,117
	defb 03eh,077h	;cc93   sigue hasta 62,119
	defb 010h,077h	;cc95   sigue hasta 16,119
	defb 0f9h,014h,014h,001h	;cc97   rellena desde 20,20 con el color 1
	defb 0fch,001h	;cc9b   color 1
	defb 0feh,045h,053h,047h,055h	;cc9d   linea de 69,83 a 71,85
	defb 0fch,001h	;cca2   color 1
	defb 0feh,042h,06dh,047h,06fh	;cca4   linea de 66,109 a 71,111
	defb 04ah,070h	;cca9   sigue hasta 74,112
	defb 053h,06ch	;ccab   sigue hasta 83,108
	defb 05dh,067h	;ccad   sigue hasta 93,103
	defb 0fch,008h	;ccaf   color 8
	defb 0feh,044h,05dh,046h,05bh	;ccb1   linea de 68,93 a 70,91
	defb 048h,05ch	;ccb6   sigue hasta 72,92
	defb 04ah,05bh	;ccb8   sigue hasta 74,91
	defb 04fh,05eh	;ccba   sigue hasta 79,94
	defb 04ch,060h	;ccbc   sigue hasta 76,96
	defb 049h,061h	;ccbe   sigue hasta 73,97
	defb 046h,061h	;ccc0   sigue hasta 70,97
	defb 044h,05dh	;ccc2   sigue hasta 68,93
	defb 0f9h,048h,05fh,008h	;ccc4   rellena desde 72,95 con el color 8
	defb 0fch,001h	;ccc8   color 1
	defb 0feh,030h,037h,032h,035h	;ccca   linea de 48,55 a 50,53
	defb 037h,035h	;cccf   sigue hasta 55,53
	defb 03bh,037h	;ccd1   sigue hasta 59,55
	defb 03dh,03ah	;ccd3   sigue hasta 61,58
	defb 0feh,037h,038h,034h,03ah	;ccd5   linea de 55,56 a 52,58
	defb 034h,03eh	;ccda   sigue hasta 52,62
	defb 035h,040h	;ccdc   sigue hasta 53,64
	defb 037h,041h	;ccde   sigue hasta 55,65
	defb 039h,042h	;cce0   sigue hasta 57,66
	defb 03bh,041h	;cce2   sigue hasta 59,65
	defb 03dh,03fh	;cce4   sigue hasta 61,63
	defb 03dh,03ch	;cce6   sigue hasta 61,60
	defb 03ch,039h	;cce8   sigue hasta 60,57
	defb 03ah,038h	;ccea   sigue hasta 58,56
	defb 036h,038h	;ccec   sigue hasta 54,56
	defb 0f9h,037h,03ch,001h	;ccee   rellena desde 55,60 con el color 1
	defb 0feh,059h,036h,05bh,034h	;ccf2   linea de 89,54 a 91,52
	defb 05dh,033h	;ccf7   sigue hasta 93,51
	defb 062h,034h	;ccf9   sigue hasta 98,52
	defb 067h,037h	;ccfb   sigue hasta 103,55
	defb 067h,039h	;ccfd   sigue hasta 103,57
	defb 0feh,063h,036h,060h,037h	;ccff   linea de 99,54 a 96,55
	defb 05fh,03ah	;cd04   sigue hasta 95,58
	defb 05fh,03dh	;cd06   sigue hasta 95,61
	defb 061h,03fh	;cd08   sigue hasta 97,63
	defb 064h,040h	;cd0a   sigue hasta 100,64
	defb 067h,03fh	;cd0c   sigue hasta 103,63
	defb 068h,03dh	;cd0e   sigue hasta 104,61
	defb 068h,039h	;cd10   sigue hasta 104,57
	defb 063h,036h	;cd12   sigue hasta 99,54
	defb 0f9h,064h,03ch,001h	;cd14   rellena desde 100,60 con el color 1
	defb 0ffh	;cd18   fin

; Luna
dibujo_cd19:
	defb 0fch,003h	;cd19   color 3
	defb 0fah,008h,008h,08fh,077h	;cd1b   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00bh	;cd20   color 11
	defb 0feh,024h,077h,028h,073h	;cd22   linea de 36,119 a 40,115
	defb 02ch,06eh	;cd27   sigue hasta 44,110
	defb 031h,066h	;cd29   sigue hasta 49,102
	defb 035h,061h	;cd2b   sigue hasta 53,97
	defb 039h,05ch	;cd2d   sigue hasta 57,92
	defb 03bh,059h	;cd2f   sigue hasta 59,89
	defb 03eh,055h	;cd31   sigue hasta 62,85
	defb 039h,054h	;cd33   sigue hasta 57,84
	defb 034h,050h	;cd35   sigue hasta 52,80
	defb 033h,04ah	;cd37   sigue hasta 51,74
	defb 031h,051h	;cd39   sigue hasta 49,81
	defb 031h,056h	;cd3b   sigue hasta 49,86
	defb 02fh,050h	;cd3d   sigue hasta 47,80
	defb 02fh,04ch	;cd3f   sigue hasta 47,76
	defb 030h,043h	;cd41   sigue hasta 48,67
	defb 02fh,03ch	;cd43   sigue hasta 47,60
	defb 02eh,033h	;cd45   sigue hasta 46,51
	defb 02ch,02ah	;cd47   sigue hasta 44,42
	defb 02ch,020h	;cd49   sigue hasta 44,32
	defb 030h,015h	;cd4b   sigue hasta 48,21
	defb 034h,00eh	;cd4d   sigue hasta 52,14
	defb 039h,008h	;cd4f   sigue hasta 57,8
	defb 05ch,008h	;cd51   sigue hasta 92,8
	defb 062h,00eh	;cd53   sigue hasta 98,14
	defb 066h,017h	;cd55   sigue hasta 102,23
	defb 06ah,027h	;cd57   sigue hasta 106,39
	defb 06ch,02fh	;cd59   sigue hasta 108,47
	defb 072h,036h	;cd5b   sigue hasta 114,54
	defb 077h,043h	;cd5d   sigue hasta 119,67
	defb 07ah,04eh	;cd5f   sigue hasta 122,78
	defb 07bh,053h	;cd61   sigue hasta 123,83
	defb 07eh,057h	;cd63   sigue hasta 126,87
	defb 080h,05ch	;cd65   sigue hasta 128,92
	defb 081h,05fh	;cd67   sigue hasta 129,95
	defb 081h,063h	;cd69   sigue hasta 129,99
	defb 084h,066h	;cd6b   sigue hasta 132,102
	defb 085h,072h	;cd6d   sigue hasta 133,114
	defb 087h,077h	;cd6f   sigue hasta 135,119
	defb 024h,077h	;cd71   sigue hasta 36,119
	defb 0fah,039h,043h,077h,077h	;cd73   rectangulo lleno de 57,67 a 119,119
	defb 0fah,039h,008h,05ch,042h	;cd78   rectangulo lleno de 57,8 a 92,66
	defb 0f9h,032h,028h,00bh	;cd7d   rellena desde 50,40 con el color 11
	defb 0f9h,064h,01eh,00bh	;cd81   rellena desde 100,30 con el color 11
	defb 0f9h,032h,06eh,00bh	;cd85   rellena desde 50,110 con el color 11
	defb 0f9h,07dh,064h,00bh	;cd89   rellena desde 125,100 con el color 11
	defb 0fch,00fh	;cd8d   color 15
	defb 0feh,024h,077h,028h,073h	;cd8f   linea de 36,119 a 40,115
	defb 02ch,06eh	;cd94   sigue hasta 44,110
	defb 031h,066h	;cd96   sigue hasta 49,102
	defb 035h,061h	;cd98   sigue hasta 53,97
	defb 039h,05ch	;cd9a   sigue hasta 57,92
	defb 03bh,059h	;cd9c   sigue hasta 59,89
	defb 03dh,057h	;cd9e   sigue hasta 61,87
	defb 040h,055h	;cda0   sigue hasta 64,85
	defb 046h,05ah	;cda2   sigue hasta 70,90
	defb 04fh,05eh	;cda4   sigue hasta 79,94
	defb 056h,05dh	;cda6   sigue hasta 86,93
	defb 060h,059h	;cda8   sigue hasta 96,89
	defb 066h,057h	;cdaa   sigue hasta 102,87
	defb 073h,052h	;cdac   sigue hasta 115,82
	defb 079h,051h	;cdae   sigue hasta 121,81
	defb 080h,053h	;cdb0   sigue hasta 128,83
	defb 084h,05bh	;cdb2   sigue hasta 132,91
	defb 086h,065h	;cdb4   sigue hasta 134,101
	defb 08ah,077h	;cdb6   sigue hasta 138,119
	defb 024h,077h	;cdb8   sigue hasta 36,119
	defb 0fah,034h,063h,081h,077h	;cdba   rectangulo lleno de 52,99 a 129,119
	defb 0f9h,046h,05fh,00fh	;cdbf   rellena desde 70,95 con el color 15
	defb 0f9h,02dh,073h,00fh	;cdc3   rellena desde 45,115 con el color 15
	defb 0f9h,083h,06eh,00fh	;cdc7   rellena desde 131,110 con el color 15
	defb 0fch,001h	;cdcb   color 1
	defb 0feh,03eh,055h,039h,054h	;cdcd   linea de 62,85 a 57,84
	defb 034h,050h	;cdd2   sigue hasta 52,80
	defb 033h,04ah	;cdd4   sigue hasta 51,74
	defb 031h,051h	;cdd6   sigue hasta 49,81
	defb 031h,056h	;cdd8   sigue hasta 49,86
	defb 02fh,050h	;cdda   sigue hasta 47,80
	defb 02fh,04ch	;cddc   sigue hasta 47,76
	defb 030h,043h	;cdde   sigue hasta 48,67
	defb 02fh,03ch	;cde0   sigue hasta 47,60
	defb 02eh,033h	;cde2   sigue hasta 46,51
	defb 02ch,02ah	;cde4   sigue hasta 44,42
	defb 02ch,020h	;cde6   sigue hasta 44,32
	defb 030h,015h	;cde8   sigue hasta 48,21
	defb 034h,00eh	;cdea   sigue hasta 52,14
	defb 039h,008h	;cdec   sigue hasta 57,8
	defb 05ch,008h	;cdee   sigue hasta 92,8
	defb 062h,00eh	;cdf0   sigue hasta 98,14
	defb 066h,017h	;cdf2   sigue hasta 102,23
	defb 06ah,027h	;cdf4   sigue hasta 106,39
	defb 06ch,02fh	;cdf6   sigue hasta 108,47
	defb 072h,036h	;cdf8   sigue hasta 114,54
	defb 077h,043h	;cdfa   sigue hasta 119,67
	defb 07ah,04fh	;cdfc   sigue hasta 122,79
	defb 075h,04fh	;cdfe   sigue hasta 117,79
	defb 06eh,04eh	;ce00   sigue hasta 110,78
	defb 067h,04ch	;ce02   sigue hasta 103,76
	defb 063h,04ah	;ce04   sigue hasta 99,74
	defb 061h,048h	;ce06   sigue hasta 97,72
	defb 05fh,043h	;ce08   sigue hasta 95,67
	defb 062h,03ch	;ce0a   sigue hasta 98,60
	defb 063h,035h	;ce0c   sigue hasta 99,53
	defb 067h,031h	;ce0e   sigue hasta 103,49
	defb 067h,02ah	;ce10   sigue hasta 103,42
	defb 065h,029h	;ce12   sigue hasta 101,41
	defb 063h,031h	;ce14   sigue hasta 99,49
	defb 060h,023h	;ce16   sigue hasta 96,35
	defb 05dh,021h	;ce18   sigue hasta 93,33
	defb 058h,01dh	;ce1a   sigue hasta 88,29
	defb 056h,018h	;ce1c   sigue hasta 86,24
	defb 052h,01fh	;ce1e   sigue hasta 82,31
	defb 050h,023h	;ce20   sigue hasta 80,35
	defb 052h,01fh	;ce22   sigue hasta 82,31
	defb 052h,019h	;ce24   sigue hasta 82,25
	defb 04dh,021h	;ce26   sigue hasta 77,33
	defb 047h,026h	;ce28   sigue hasta 71,38
	defb 043h,028h	;ce2a   sigue hasta 67,40
	defb 03dh,02ah	;ce2c   sigue hasta 61,42
	defb 03ah,02dh	;ce2e   sigue hasta 58,45
	defb 038h,031h	;ce30   sigue hasta 56,49
	defb 03bh,036h	;ce32   sigue hasta 59,54
	defb 03fh,03eh	;ce34   sigue hasta 63,62
	defb 040h,041h	;ce36   sigue hasta 64,65
	defb 043h,044h	;ce38   sigue hasta 67,68
	defb 04ah,048h	;ce3a   sigue hasta 74,72
	defb 04dh,04fh	;ce3c   sigue hasta 77,79
	defb 049h,052h	;ce3e   sigue hasta 73,82
	defb 043h,055h	;ce40   sigue hasta 67,85
	defb 040h,056h	;ce42   sigue hasta 64,86
	defb 03fh,055h	;ce44   sigue hasta 63,85
	defb 03eh,055h	;ce46   sigue hasta 62,85
	defb 0f9h,03ch,014h,001h	;ce48   rellena desde 60,20 con el color 1
	defb 0f9h,06eh,04bh,001h	;ce4c   rellena desde 110,75 con el color 1
	defb 0feh,049h,048h,04eh,04ah	;ce50   linea de 73,72 a 78,74
	defb 053h,04bh	;ce55   sigue hasta 83,75
	defb 059h,049h	;ce57   sigue hasta 89,73
	defb 05dh,046h	;ce59   sigue hasta 93,70
	defb 0feh,04dh,04fh,04eh,054h	;ce5b   linea de 77,79 a 78,84
	defb 0feh,03fh,030h,041h,02eh	;ce60   linea de 63,48 a 65,46
	defb 043h,02dh	;ce65   sigue hasta 67,45
	defb 047h,02dh	;ce67   sigue hasta 71,45
	defb 0feh,051h,02ah,054h,028h	;ce69   linea de 81,42 a 84,40
	defb 058h,027h	;ce6e   sigue hasta 88,39
	defb 05bh,028h	;ce70   sigue hasta 91,40
	defb 0feh,041h,033h,042h,031h	;ce72   linea de 65,51 a 66,49
	defb 045h,030h	;ce77   sigue hasta 69,48
	defb 048h,031h	;ce79   sigue hasta 72,49
	defb 0fdh,053h,02dh	;ce7b   punto en 83,45
	defb 0fdh,054h,02ch	;ce7e   punto en 84,44
	defb 0feh,055h,02bh,059h,02bh	;ce81   linea de 85,43 a 89,43
	defb 0fdh,05ah,02ch	;ce86   punto en 90,44
	defb 0feh,04eh,039h,04fh,03ah	;ce89   linea de 78,57 a 79,58
	defb 050h,03ah	;ce8e   sigue hasta 80,58
	defb 0feh,04eh,040h,056h,03eh	;ce90   linea de 78,64 a 86,62
	defb 055h,041h	;ce95   sigue hasta 85,65
	defb 052h,042h	;ce97   sigue hasta 82,66
	defb 04eh,041h	;ce99   sigue hasta 78,65
	defb 04eh,040h	;ce9b   sigue hasta 78,64
	defb 0ffh	;ce9d   fin

; La pensión Takada
dibujo_ce9e:
	defb 0fch,00fh	;ce9e   color 15
	defb 0fah,008h,008h,08fh,077h	;cea0   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00eh	;cea5   color 14
	defb 0fah,008h,014h,05eh,077h	;cea7   rectangulo lleno de 8,20 a 94,119
	defb 0fch,00ah	;ceac   color 10
	defb 0feh,066h,077h,068h,070h	;ceae   linea de 102,119 a 104,112
	defb 066h,06dh	;ceb3   sigue hasta 102,109
	defb 066h,06ah	;ceb5   sigue hasta 102,106
	defb 063h,069h	;ceb7   sigue hasta 99,105
	defb 063h,05fh	;ceb9   sigue hasta 99,95
	defb 066h,057h	;cebb   sigue hasta 102,87
	defb 06ah,04fh	;cebd   sigue hasta 106,79
	defb 06ah,04dh	;cebf   sigue hasta 106,77
	defb 06ch,045h	;cec1   sigue hasta 108,69
	defb 06eh,03dh	;cec3   sigue hasta 110,61
	defb 06fh,03bh	;cec5   sigue hasta 111,59
	defb 071h,03bh	;cec7   sigue hasta 113,59
	defb 074h,03ch	;cec9   sigue hasta 116,60
	defb 07ch,03dh	;cecb   sigue hasta 124,61
	defb 07eh,03bh	;cecd   sigue hasta 126,59
	defb 080h,03bh	;cecf   sigue hasta 128,59
	defb 082h,03eh	;ced1   sigue hasta 130,62
	defb 081h,041h	;ced3   sigue hasta 129,65
	defb 082h,044h	;ced5   sigue hasta 130,68
	defb 083h,047h	;ced7   sigue hasta 131,71
	defb 083h,04ch	;ced9   sigue hasta 131,76
	defb 084h,04eh	;cedb   sigue hasta 132,78
	defb 088h,054h	;cedd   sigue hasta 136,84
	defb 089h,058h	;cedf   sigue hasta 137,88
	defb 08ah,05bh	;cee1   sigue hasta 138,91
	defb 089h,05fh	;cee3   sigue hasta 137,95
	defb 085h,067h	;cee5   sigue hasta 133,103
	defb 088h,077h	;cee7   sigue hasta 136,119
	defb 066h,077h	;cee9   sigue hasta 102,119
	defb 0f9h,06eh,046h,00ah	;ceeb   rellena desde 110,70 con el color 10
	defb 0fch,00fh	;ceef   color 15
	defb 0feh,06fh,052h,06ch,055h	;cef1   linea de 111,82 a 108,85
	defb 06bh,058h	;cef6   sigue hasta 107,88
	defb 06ch,05ch	;cef8   sigue hasta 108,92
	defb 06ah,060h	;cefa   sigue hasta 106,96
	defb 069h,066h	;cefc   sigue hasta 105,102
	defb 069h,06bh	;cefe   sigue hasta 105,107
	defb 06dh,06fh	;cf00   sigue hasta 109,111
	defb 079h,06eh	;cf02   sigue hasta 121,110
	defb 07eh,06bh	;cf04   sigue hasta 126,107
	defb 080h,067h	;cf06   sigue hasta 128,103
	defb 07fh,065h	;cf08   sigue hasta 127,101
	defb 080h,062h	;cf0a   sigue hasta 128,98
	defb 07eh,05dh	;cf0c   sigue hasta 126,93
	defb 07fh,05ah	;cf0e   sigue hasta 127,90
	defb 07fh,055h	;cf10   sigue hasta 127,85
	defb 07ch,052h	;cf12   sigue hasta 124,82
	defb 076h,053h	;cf14   sigue hasta 118,83
	defb 06fh,052h	;cf16   sigue hasta 111,82
	defb 0f9h,06eh,05ah,00fh	;cf18   rellena desde 110,90 con el color 15
	defb 0fch,00eh	;cf1c   color 14
	defb 0feh,070h,066h,073h,068h	;cf1e   linea de 112,102 a 115,104
	defb 0feh,073h,065h,070h,068h	;cf23   linea de 115,101 a 112,104
	defb 0fch,00fh	;cf28   color 15
	defb 0feh,071h,041h,06fh,042h	;cf2a   linea de 113,65 a 111,66
	defb 06fh,044h	;cf2f   sigue hasta 111,68
	defb 071h,045h	;cf31   sigue hasta 113,69
	defb 073h,045h	;cf33   sigue hasta 115,69
	defb 075h,044h	;cf35   sigue hasta 117,68
	defb 075h,042h	;cf37   sigue hasta 117,66
	defb 073h,041h	;cf39   sigue hasta 115,65
	defb 071h,041h	;cf3b   sigue hasta 113,65
	defb 0f9h,072h,043h,00fh	;cf3d   rellena desde 114,67 con el color 15
	defb 0feh,07ah,041h,078h,042h	;cf41   linea de 122,65 a 120,66
	defb 078h,044h	;cf46   sigue hasta 120,68
	defb 07ah,045h	;cf48   sigue hasta 122,69
	defb 07ch,045h	;cf4a   sigue hasta 124,69
	defb 07eh,044h	;cf4c   sigue hasta 126,68
	defb 07eh,042h	;cf4e   sigue hasta 126,66
	defb 07ch,041h	;cf50   sigue hasta 124,65
	defb 07ah,041h	;cf52   sigue hasta 122,65
	defb 0f9h,07bh,042h,00fh	;cf54   rellena desde 123,66 con el color 15
	defb 0feh,073h,04bh,07ah,04bh	;cf58   linea de 115,75 a 122,75
	defb 079h,04ch	;cf5d   sigue hasta 121,76
	defb 074h,04ch	;cf5f   sigue hasta 116,76
	defb 0feh,06ah,04eh,06fh,052h	;cf61   linea de 106,78 a 111,82
	defb 0feh,07ch,053h,083h,04dh	;cf66   linea de 124,83 a 131,77
	defb 0fch,00eh	;cf6b   color 14
	defb 0fdh,072h,043h	;cf6d   punto en 114,67
	defb 0fdh,07bh,043h	;cf70   punto en 123,67
	defb 0fch,00dh	;cf73   color 13
	defb 0fah,028h,03ch,05eh,05ah	;cf75   rectangulo lleno de 40,60 a 94,90
	defb 0fch,001h	;cf7a   color 1
	defb 0feh,027h,03bh,05eh,03bh	;cf7c   linea de 39,59 a 94,59
	defb 0feh,027h,05bh,05eh,05bh	;cf81   linea de 39,91 a 94,91
	defb 0feh,027h,05fh,05eh,05fh	;cf86   linea de 39,95 a 94,95
	defb 0feh,02eh,02dh,02dh,02ch	;cf8b   linea de 46,45 a 45,44
	defb 02dh,029h	;cf90   sigue hasta 45,41
	defb 030h,027h	;cf92   sigue hasta 48,39
	defb 038h,027h	;cf94   sigue hasta 56,39
	defb 03bh,02ah	;cf96   sigue hasta 59,42
	defb 03bh,02dh	;cf98   sigue hasta 59,45
	defb 02dh,02dh	;cf9a   sigue hasta 45,45
	defb 0f9h,032h,02ah,001h	;cf9c   rellena desde 50,42 con el color 1
	defb 0fch,00bh	;cfa0   color 11
	defb 0feh,02eh,02eh,03bh,02eh	;cfa2   linea de 46,46 a 59,46
	defb 03ah,031h	;cfa7   sigue hasta 58,49
	defb 038h,034h	;cfa9   sigue hasta 56,52
	defb 038h,036h	;cfab   sigue hasta 56,54
	defb 032h,036h	;cfad   sigue hasta 50,54
	defb 030h,035h	;cfaf   sigue hasta 48,53
	defb 02eh,032h	;cfb1   sigue hasta 46,50
	defb 02eh,02eh	;cfb3   sigue hasta 46,46
	defb 0f9h,032h,032h,00bh	;cfb5   rellena desde 50,50 con el color 11
	defb 0fch,001h	;cfb9   color 1
	defb 0fdh,030h,02fh	;cfbb   punto en 48,47
	defb 0fdh,034h,02fh	;cfbe   punto en 52,47
	defb 0feh,031h,033h,034h,033h	;cfc1   linea de 49,51 a 52,51
	defb 0feh,02ch,06eh,029h,070h	;cfc6   linea de 44,110 a 41,112
	defb 033h,070h	;cfcb   sigue hasta 51,112
	defb 033h,06eh	;cfcd   sigue hasta 51,110
	defb 02ch,06eh	;cfcf   sigue hasta 44,110
	defb 0f9h,02dh,06fh,001h	;cfd1   rellena desde 45,111 con el color 1
	defb 0feh,036h,06eh,035h,070h	;cfd5   linea de 54,110 a 53,112
	defb 03eh,070h	;cfda   sigue hasta 62,112
	defb 03eh,06eh	;cfdc   sigue hasta 62,110
	defb 036h,06eh	;cfde   sigue hasta 54,110
	defb 0f9h,038h,06fh,001h	;cfe0   rellena desde 56,111 con el color 1
	defb 0fch,00fh	;cfe4   color 15
	defb 0feh,030h,04eh,030h,056h	;cfe6   linea de 48,78 a 48,86
	defb 02eh,05fh	;cfeb   sigue hasta 46,95
	defb 02ch,06dh	;cfed   sigue hasta 44,109
	defb 033h,06eh	;cfef   sigue hasta 51,110
	defb 035h,066h	;cff1   sigue hasta 53,102
	defb 036h,06eh	;cff3   sigue hasta 54,110
	defb 03eh,06eh	;cff5   sigue hasta 62,110
	defb 03eh,05bh	;cff7   sigue hasta 62,91
	defb 03dh,051h	;cff9   sigue hasta 61,81
	defb 039h,049h	;cffb   sigue hasta 57,73
	defb 030h,04eh	;cffd   sigue hasta 48,78
	defb 0f9h,037h,055h,00fh	;cfff   rellena desde 55,85 con el color 15
	defb 0fch,009h	;d003   color 9
	defb 0feh,032h,036h,02eh,039h	;d005   linea de 50,54 a 46,57
	defb 02dh,048h	;d00a   sigue hasta 45,72
	defb 030h,04eh	;d00c   sigue hasta 48,78
	defb 039h,04eh	;d00e   sigue hasta 57,78
	defb 03dh,051h	;d010   sigue hasta 61,81
	defb 03fh,04bh	;d012   sigue hasta 63,75
	defb 03fh,03eh	;d014   sigue hasta 63,62
	defb 03ch,038h	;d016   sigue hasta 60,56
	defb 038h,036h	;d018   sigue hasta 56,54
	defb 032h,036h	;d01a   sigue hasta 50,54
	defb 0f9h,034h,041h,009h	;d01c   rellena desde 52,65 con el color 9
	defb 0feh,00ah,03dh,00ch,036h	;d020   linea de 10,61 a 12,54
	defb 016h,036h	;d025   sigue hasta 22,54
	defb 018h,039h	;d027   sigue hasta 24,57
	defb 00ah,03dh	;d029   sigue hasta 10,61
	defb 0f9h,00fh,039h,009h	;d02b   rellena desde 15,57 con el color 9
	defb 0fch,001h	;d02f   color 1
	defb 0feh,008h,03eh,008h,02ah	;d031   linea de 8,62 a 8,42
	defb 00bh,026h	;d036   sigue hasta 11,38
	defb 00fh,024h	;d038   sigue hasta 15,36
	defb 014h,025h	;d03a   sigue hasta 20,37
	defb 019h,027h	;d03c   sigue hasta 25,39
	defb 01bh,02bh	;d03e   sigue hasta 27,43
	defb 018h,031h	;d040   sigue hasta 24,49
	defb 00eh,031h	;d042   sigue hasta 14,49
	defb 00eh,036h	;d044   sigue hasta 14,54
	defb 00ch,036h	;d046   sigue hasta 12,54
	defb 00ah,03dh	;d048   sigue hasta 10,61
	defb 008h,03eh	;d04a   sigue hasta 8,62
	defb 0f9h,00fh,02ah,001h	;d04c   rellena desde 15,42 con el color 1
	defb 0fch,00bh	;d050   color 11
	defb 0feh,010h,036h,010h,02eh	;d052   linea de 16,54 a 16,46
	defb 016h,02eh	;d057   sigue hasta 22,46
	defb 018h,02dh	;d059   sigue hasta 24,45
	defb 018h,031h	;d05b   sigue hasta 24,49
	defb 016h,036h	;d05d   sigue hasta 22,54
	defb 010h,036h	;d05f   sigue hasta 16,54
	defb 0f9h,014h,032h,00bh	;d061   rellena desde 20,50 con el color 11
	defb 0fch,001h	;d065   color 1
	defb 0fdh,013h,030h	;d067   punto en 19,48
	defb 0fdh,016h,030h	;d06a   punto en 22,48
	defb 0fch,003h	;d06d   color 3
	defb 0fah,04bh,014h,05eh,03ah	;d06f   rectangulo lleno de 75,20 a 94,58
	defb 0fch,001h	;d074   color 1
	defb 0feh,008h,077h,027h,05fh	;d076   linea de 8,119 a 39,95
	defb 027h,036h	;d07b   sigue hasta 39,54
	defb 01fh,036h	;d07d   sigue hasta 31,54
	defb 008h,03eh	;d07f   sigue hasta 8,62
	defb 0feh,008h,014h,05eh,014h	;d081   linea de 8,20 a 94,20
	defb 05eh,077h	;d086   sigue hasta 94,119
	defb 0feh,008h,015h,05eh,015h	;d088   linea de 8,21 a 94,21
	defb 0feh,027h,036h,008h,046h	;d08d   linea de 39,54 a 8,70
	defb 0ffh	;d092   fin

; La habitación de la víctima
dibujo_d093:
	defb 0fch,00fh	;d093   color 15
	defb 0fah,008h,008h,08fh,077h	;d095   rectangulo lleno de 8,8 a 143,119
	defb 0fch,005h	;d09a   color 5
	defb 0feh,043h,008h,043h,024h	;d09c   linea de 67,8 a 67,36
	defb 05dh,02bh	;d0a1   sigue hasta 93,43
	defb 05dh,008h	;d0a3   sigue hasta 93,8
	defb 043h,008h	;d0a5   sigue hasta 67,8
	defb 0f9h,050h,014h,005h	;d0a7   rellena desde 80,20 con el color 5
	defb 0feh,05fh,008h,05fh,02ch	;d0ab   linea de 95,8 a 95,44
	defb 07eh,034h	;d0b0   sigue hasta 126,52
	defb 07eh,008h	;d0b2   sigue hasta 126,8
	defb 05fh,008h	;d0b4   sigue hasta 95,8
	defb 0f9h,064h,01eh,005h	;d0b6   rellena desde 100,30 con el color 5
	defb 0fch,00fh	;d0ba   color 15
	defb 0feh,050h,012h,044h,028h	;d0bc   linea de 80,18 a 68,40
	defb 04ah,02ah	;d0c1   sigue hasta 74,42
	defb 053h,01ch	;d0c3   sigue hasta 83,28
	defb 0feh,06fh,018h,061h,02fh	;d0c5   linea de 111,24 a 97,47
	defb 06bh,031h	;d0ca   sigue hasta 107,49
	defb 072h,025h	;d0cc   sigue hasta 114,37
	defb 0fch,001h	;d0ce   color 1
	defb 0feh,02bh,008h,02bh,031h	;d0d0   linea de 43,8 a 43,49
	defb 008h,04dh	;d0d5   sigue hasta 8,77
	defb 02bh,031h	;d0d7   sigue hasta 43,49
	defb 08fh,050h	;d0d9   sigue hasta 143,80
	defb 0feh,023h,077h,048h,052h	;d0db   linea de 35,119 a 72,82
	defb 04ch,051h	;d0e0   sigue hasta 76,81
	defb 059h,053h	;d0e2   sigue hasta 89,83
	defb 069h,059h	;d0e4   sigue hasta 105,89
	defb 081h,065h	;d0e6   sigue hasta 129,101
	defb 082h,067h	;d0e8   sigue hasta 130,103
	defb 077h,077h	;d0ea   sigue hasta 119,119
	defb 0feh,04ch,051h,058h,047h	;d0ec   linea de 76,81 a 88,71
	defb 068h,04bh	;d0f1   sigue hasta 104,75
	defb 06ah,04ah	;d0f3   sigue hasta 106,74
	defb 07ah,04fh	;d0f5   sigue hasta 122,79
	defb 07bh,053h	;d0f7   sigue hasta 123,83
	defb 088h,05ah	;d0f9   sigue hasta 136,90
	defb 081h,065h	;d0fb   sigue hasta 129,101
	defb 0feh,068h,04bh,064h,04fh	;d0fd   linea de 104,75 a 100,79
	defb 063h,053h	;d102   sigue hasta 99,83
	defb 073h,05ah	;d104   sigue hasta 115,90
	defb 075h,05ah	;d106   sigue hasta 117,90
	defb 07bh,053h	;d108   sigue hasta 123,83
	defb 0feh,079h,052h,074h,057h	;d10a   linea de 121,82 a 116,87
	defb 0feh,024h,008h,024h,037h	;d10f   linea de 36,8 a 36,55
	defb 0feh,011h,008h,011h,046h	;d114   linea de 17,8 a 17,70
	defb 0feh,00eh,008h,00eh,048h	;d119   linea de 14,8 a 14,72
	defb 0fch,008h	;d11e   color 8
	defb 0feh,024h,025h,024h,02fh	;d120   linea de 36,37 a 36,47
	defb 011h,03ch	;d125   sigue hasta 17,60
	defb 011h,02fh	;d127   sigue hasta 17,47
	defb 024h,025h	;d129   sigue hasta 36,37
	defb 0f9h,019h,02dh,008h	;d12b   rellena desde 25,45 con el color 8
	defb 0feh,00eh,030h,00eh,03dh	;d12f   linea de 14,48 a 14,61
	defb 008h,042h	;d134   sigue hasta 8,66
	defb 008h,033h	;d136   sigue hasta 8,51
	defb 00eh,030h	;d138   sigue hasta 14,48
	defb 0f9h,00ah,037h,008h	;d13a   rellena desde 10,55 con el color 8
	defb 0fch,00ch	;d13e   color 12
	defb 0feh,02eh,077h,04ah,059h	;d140   linea de 46,119 a 74,89
	defb 04fh,058h	;d145   sigue hasta 79,88
	defb 05eh,05ch	;d147   sigue hasta 94,92
	defb 074h,067h	;d149   sigue hasta 116,103
	defb 076h,06ah	;d14b   sigue hasta 118,106
	defb 075h,06fh	;d14d   sigue hasta 117,111
	defb 06fh,077h	;d14f   sigue hasta 111,119
	defb 02eh,077h	;d151   sigue hasta 46,119
	defb 0f9h,050h,064h,00ch	;d153   rellena desde 80,100 con el color 12
	defb 0fch,00dh	;d157   color 13
	defb 0feh,02bh,047h,01dh,04eh	;d159   linea de 43,71 a 29,78
	defb 01bh,059h	;d15e   sigue hasta 27,89
	defb 026h,05fh	;d160   sigue hasta 38,95
	defb 02bh,05dh	;d162   sigue hasta 43,93
	defb 036h,053h	;d164   sigue hasta 54,83
	defb 034h,04bh	;d166   sigue hasta 52,75
	defb 032h,048h	;d168   sigue hasta 50,72
	defb 02bh,046h	;d16a   sigue hasta 43,70
	defb 0f9h,02dh,055h,00dh	;d16c   rellena desde 45,85 con el color 13
	defb 0fch,00fh	;d170   color 15
	defb 0feh,02dh,048h,021h,04fh	;d172   linea de 45,72 a 33,79
	defb 020h,056h	;d177   sigue hasta 32,86
	defb 0feh,030h,048h,024h,050h	;d179   linea de 48,72 a 36,80
	defb 024h,05dh	;d17e   sigue hasta 36,93
	defb 024h,050h	;d180   sigue hasta 36,80
	defb 01dh,04dh	;d182   sigue hasta 29,77
	defb 0fch,00dh	;d184   color 13
	defb 0feh,01dh,04eh,021h,044h	;d186   linea de 29,78 a 33,68
	defb 028h,042h	;d18b   sigue hasta 40,66
	defb 02bh,047h	;d18d   sigue hasta 43,71
	defb 0feh,025h,050h,027h,045h	;d18f   linea de 37,80 a 39,69
	defb 02ch,042h	;d194   sigue hasta 44,66
	defb 032h,048h	;d196   sigue hasta 50,72
	defb 0ffh	;d198   fin

; La postal: Bunkichi Masuda, de Kushiro
dibujo_d199:
	defb 0fch,00ah	;d199   color 10
	defb 0fah,008h,008h,08fh,077h	;d19b   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00fh	;d1a0   color 15
	defb 0feh,02eh,008h,008h,061h	;d1a2   linea de 46,8 a 8,97
	defb 008h,077h	;d1a7   sigue hasta 8,119
	defb 06bh,077h	;d1a9   sigue hasta 107,119
	defb 08fh,018h	;d1ab   sigue hasta 143,24
	defb 065h,008h	;d1ad   sigue hasta 101,8
	defb 02eh,008h	;d1af   sigue hasta 46,8
	defb 0fah,02ch,010h,06bh,077h	;d1b1   rectangulo lleno de 44,16 a 107,119
	defb 0f9h,014h,05ah,00fh	;d1b6   rellena desde 20,90 con el color 15
	defb 0f9h,082h,028h,00fh	;d1ba   rellena desde 130,40 con el color 15
	defb 0f9h,03ch,009h,00fh	;d1be   rellena desde 60,9 con el color 15
	defb 0fch,001h	;d1c2   color 1
	defb 0feh,071h,021h,075h,023h	;d1c4   linea de 113,33 a 117,35
	defb 0feh,077h,020h,073h,027h	;d1c9   linea de 119,32 a 115,39
	defb 0feh,070h,027h,075h,027h	;d1ce   linea de 112,39 a 117,39
	defb 0feh,079h,025h,07eh,025h	;d1d3   linea de 121,37 a 126,37
	defb 0feh,07bh,021h,077h,029h	;d1d8   linea de 123,33 a 119,41
	defb 07ch,02bh	;d1dd   sigue hasta 124,43
	defb 0feh,06dh,02bh,070h,02dh	;d1df   linea de 109,43 a 112,45
	defb 0feh,06ch,02eh,06fh,030h	;d1e4   linea de 108,46 a 111,48
	defb 0feh,06bh,033h,06eh,033h	;d1e9   linea de 107,51 a 110,51
	defb 0feh,074h,02bh,071h,02fh	;d1ee   linea de 116,43 a 113,47
	defb 0feh,073h,02dh,079h,02fh	;d1f3   linea de 115,45 a 121,47
	defb 0feh,074h,030h,070h,035h	;d1f8   linea de 116,48 a 112,53
	defb 074h,037h	;d1fd   sigue hasta 116,55
	defb 077h,032h	;d1ff   sigue hasta 119,50
	defb 074h,030h	;d201   sigue hasta 116,48
	defb 0feh,071h,032h,077h,035h	;d203   linea de 113,50 a 119,53
	defb 0feh,075h,031h,072h,036h	;d208   linea de 117,49 a 114,54
	defb 0feh,070h,038h,070h,03ah	;d20d   linea de 112,56 a 112,58
	defb 0feh,075h,039h,072h,03bh	;d212   linea de 117,57 a 114,59
	defb 0feh,06dh,039h,075h,03dh	;d217   linea de 109,57 a 117,61
	defb 0feh,070h,03ah,06dh,03bh	;d21c   linea de 112,58 a 109,59
	defb 06ah,041h	;d221   sigue hasta 106,65
	defb 070h,044h	;d223   sigue hasta 112,68
	defb 073h,03eh	;d225   sigue hasta 115,62
	defb 06dh,03bh	;d227   sigue hasta 109,59
	defb 0feh,06ch,03dh,072h,040h	;d229   linea de 108,61 a 114,64
	defb 0feh,06bh,03fh,071h,042h	;d22e   linea de 107,63 a 113,66
	defb 0feh,068h,037h,06ah,03bh	;d233   linea de 104,55 a 106,59
	defb 0feh,066h,03bh,06ah,03dh	;d238   linea de 102,59 a 106,61
	defb 065h,03fh	;d23d   sigue hasta 101,63
	defb 06ch,045h	;d23f   sigue hasta 108,69
	defb 073h,046h	;d241   sigue hasta 115,70
	defb 0feh,060h,04ah,067h,045h	;d243   linea de 96,74 a 103,69
	defb 068h,04ah	;d248   sigue hasta 104,74
	defb 0feh,063h,048h,068h,049h	;d24a   linea de 99,72 a 104,73
	defb 0feh,062h,04ah,067h,04ch	;d24f   linea de 98,74 a 103,76
	defb 0feh,066h,049h,063h,04eh	;d254   linea de 102,73 a 99,78
	defb 0feh,062h,04bh,061h,04eh	;d259   linea de 98,75 a 97,78
	defb 0feh,066h,04dh,064h,04fh	;d25e   linea de 102,77 a 100,79
	defb 0feh,060h,04eh,065h,050h	;d263   linea de 96,78 a 101,80
	defb 0feh,06bh,048h,067h,050h	;d268   linea de 107,72 a 103,80
	defb 0feh,06dh,04ah,069h,050h	;d26d   linea de 109,74 a 105,80
	defb 0feh,070h,049h,06ah,053h	;d272   linea de 112,73 a 106,83
	defb 0feh,05fh,051h,05eh,055h	;d277   linea de 95,81 a 94,85
	defb 062h,057h	;d27c   sigue hasta 98,87
	defb 063h,053h	;d27e   sigue hasta 99,83
	defb 05fh,051h	;d280   sigue hasta 95,81
	defb 0feh,060h,056h,05dh,05ch	;d282   linea de 96,86 a 93,92
	defb 0feh,05fh,059h,061h,05ah	;d287   linea de 95,89 a 97,90
	defb 0feh,05dh,058h,05bh,05ch	;d28c   linea de 93,88 a 91,92
	defb 060h,05dh	;d291   sigue hasta 96,93
	defb 0feh,064h,056h,067h,053h	;d293   linea de 100,86 a 103,83
	defb 06bh,055h	;d298   sigue hasta 107,85
	defb 061h,05ah	;d29a   sigue hasta 97,90
	defb 0feh,065h,055h,06bh,05ch	;d29c   linea de 101,85 a 107,92
	defb 0feh,065h,059h,063h,05eh	;d2a1   linea de 101,89 a 99,94
	defb 067h,060h	;d2a6   sigue hasta 103,96
	defb 069h,05ah	;d2a8   sigue hasta 105,90
	defb 065h,059h	;d2aa   sigue hasta 101,89
	defb 0feh,05fh,060h,060h,063h	;d2ac   linea de 95,96 a 96,99
	defb 05ch,06ch	;d2b1   sigue hasta 92,108
	defb 0feh,059h,061h,064h,065h	;d2b3   linea de 89,97 a 100,101
	defb 0feh,058h,068h,05ah,064h	;d2b8   linea de 88,104 a 90,100
	defb 062h,067h	;d2bd   sigue hasta 98,103
	defb 061h,06ch	;d2bf   sigue hasta 97,108
	defb 0feh,05bh,021h,064h,024h	;d2c1   linea de 91,33 a 100,36
	defb 0feh,062h,021h,05bh,029h	;d2c6   linea de 98,33 a 91,41
	defb 0feh,05fh,024h,061h,02bh	;d2cb   linea de 95,36 a 97,43
	defb 0feh,05ah,02dh,057h,033h	;d2d0   linea de 90,45 a 87,51
	defb 0feh,05dh,02eh,05bh,032h	;d2d5   linea de 93,46 a 91,50
	defb 0feh,060h,02fh,05ch,037h	;d2da   linea de 96,47 a 92,55
	defb 0feh,053h,036h,051h,03ch	;d2df   linea de 83,54 a 81,60
	defb 055h,03dh	;d2e4   sigue hasta 85,61
	defb 058h,038h	;d2e6   sigue hasta 88,56
	defb 053h,036h	;d2e8   sigue hasta 83,54
	defb 0feh,055h,037h,053h,03dh	;d2ea   linea de 85,55 a 83,61
	defb 0feh,052h,039h,05ch,03dh	;d2ef   linea de 82,57 a 92,61
	defb 059h,03ch	;d2f4   sigue hasta 89,60
	defb 057h,041h	;d2f6   sigue hasta 87,65
	defb 0feh,050h,041h,04dh,048h	;d2f8   linea de 80,65 a 77,72
	defb 0feh,054h,044h,051h,046h	;d2fd   linea de 84,68 a 81,70
	defb 051h,049h	;d302   sigue hasta 81,73
	defb 054h,04ah	;d304   sigue hasta 84,74
	defb 057h,049h	;d306   sigue hasta 87,73
	defb 057h,046h	;d308   sigue hasta 87,70
	defb 054h,044h	;d30a   sigue hasta 84,68
	defb 0feh,04fh,04eh,04dh,052h	;d30c   linea de 79,78 a 77,82
	defb 0feh,049h,060h,04dh,055h	;d311   linea de 73,96 a 77,85
	defb 045h,059h	;d316   sigue hasta 69,89
	defb 04fh,05dh	;d318   sigue hasta 79,93
	defb 0feh,03dh,01ch,042h,01eh	;d31a   linea de 61,28 a 66,30
	defb 0feh,042h,01ah,03eh,022h	;d31f   linea de 66,26 a 62,34
	defb 0feh,03ch,022h,042h,022h	;d324   linea de 60,34 a 66,34
	defb 0feh,048h,018h,048h,01ch	;d329   linea de 72,24 a 72,28
	defb 0feh,04dh,019h,04bh,01dh	;d32e   linea de 77,25 a 75,29
	defb 0feh,045h,01ch,043h,021h	;d333   linea de 69,28 a 67,33
	defb 04bh,024h	;d338   sigue hasta 75,36
	defb 04dh,01fh	;d33a   sigue hasta 77,31
	defb 045h,01ch	;d33c   sigue hasta 69,28
	defb 0feh,04ah,01dh,047h,022h	;d33e   linea de 74,29 a 71,34
	defb 0feh,044h,01eh,04dh,021h	;d343   linea de 68,30 a 77,33
	defb 0feh,043h,023h,041h,028h	;d348   linea de 67,35 a 65,40
	defb 047h,02ah	;d34d   sigue hasta 71,42
	defb 049h,026h	;d34f   sigue hasta 73,38
	defb 043h,023h	;d351   sigue hasta 67,35
	defb 0feh,042h,026h,048h,028h	;d353   linea de 66,38 a 72,40
	defb 0feh,03bh,02ch,038h,033h	;d358   linea de 59,44 a 56,51
	defb 042h,037h	;d35d   sigue hasta 66,55
	defb 046h,02fh	;d35f   sigue hasta 70,47
	defb 03bh,02ch	;d361   sigue hasta 59,44
	defb 0feh,041h,02dh,03dh,035h	;d363   linea de 65,45 a 61,53
	defb 0feh,03ah,02fh,044h,033h	;d368   linea de 58,47 a 68,51
	defb 0feh,03ah,03ch,03bh,041h	;d36d   linea de 58,60 a 59,65
	defb 0feh,032h,03eh,041h,044h	;d372   linea de 50,62 a 65,68
	defb 0feh,03dh,043h,031h,049h	;d377   linea de 61,67 a 49,73
	defb 0feh,035h,03fh,03ah,04bh	;d37c   linea de 53,63 a 58,75
	defb 0feh,02eh,04fh,039h,053h	;d381   linea de 46,79 a 57,83
	defb 0feh,034h,04eh,032h,054h	;d386   linea de 52,78 a 50,84
	defb 0feh,02fh,053h,037h,056h	;d38b   linea de 47,83 a 55,86
	defb 0feh,02eh,056h,02ch,05bh	;d390   linea de 46,86 a 44,91
	defb 033h,05eh	;d395   sigue hasta 51,94
	defb 035h,059h	;d397   sigue hasta 53,89
	defb 02eh,056h	;d399   sigue hasta 46,86
	defb 0feh,021h,061h,027h,063h	;d39b   linea de 33,97 a 39,99
	defb 0feh,026h,060h,020h,06fh	;d3a0   linea de 38,96 a 32,111
	defb 0feh,01ch,06ah,024h,066h	;d3a5   linea de 28,106 a 36,102
	defb 026h,069h	;d3aa   sigue hasta 38,105
	defb 0feh,02fh,060h,02dh,064h	;d3ac   linea de 47,96 a 45,100
	defb 0feh,033h,061h,030h,065h	;d3b1   linea de 51,97 a 48,101
	defb 0feh,02bh,064h,033h,066h	;d3b6   linea de 43,100 a 51,102
	defb 0feh,029h,067h,031h,069h	;d3bb   linea de 41,103 a 49,105
	defb 0feh,028h,06ah,031h,06ch	;d3c0   linea de 40,106 a 49,108
	defb 0feh,02eh,065h,028h,073h	;d3c5   linea de 46,101 a 40,115
	defb 0feh,027h,06ch,029h,06fh	;d3ca   linea de 39,108 a 41,111
	defb 024h,070h	;d3cf   sigue hasta 36,112
	defb 0feh,030h,06fh,02bh,070h	;d3d1   linea de 48,111 a 43,112
	defb 02fh,075h	;d3d6   sigue hasta 47,117
	defb 0fch,003h	;d3d8   color 3
	defb 0feh,04ah,008h,047h,00fh	;d3da   linea de 74,8 a 71,15
	defb 050h,012h	;d3df   sigue hasta 80,18
	defb 055h,008h	;d3e1   sigue hasta 85,8
	defb 0feh,059h,008h,054h,013h	;d3e3   linea de 89,8 a 84,19
	defb 05ch,017h	;d3e8   sigue hasta 92,23
	defb 061h,00bh	;d3ea   sigue hasta 97,11
	defb 059h,008h	;d3ec   sigue hasta 89,8
	defb 0feh,063h,00ch,05eh,018h	;d3ee   linea de 99,12 a 94,24
	defb 067h,01bh	;d3f3   sigue hasta 103,27
	defb 06ch,010h	;d3f5   sigue hasta 108,16
	defb 063h,00ch	;d3f7   sigue hasta 99,12
	defb 0feh,06ch,016h,070h,018h	;d3f9   linea de 108,22 a 112,24
	defb 0feh,075h,014h,073h,01ah	;d3fe   linea de 117,20 a 115,26
	defb 078h,01ch	;d403   sigue hasta 120,28
	defb 07ah,016h	;d405   sigue hasta 122,22
	defb 075h,014h	;d407   sigue hasta 117,20
	defb 0feh,07dh,017h,07ah,01dh	;d409   linea de 125,23 a 122,29
	defb 07fh,01fh	;d40e   sigue hasta 127,31
	defb 082h,019h	;d410   sigue hasta 130,25
	defb 07dh,017h	;d412   sigue hasta 125,23
	defb 0ffh	;d414   fin

; El título
dibujo_d415:
	defb 0fch,00eh	;d415   color 14
	defb 0fah,008h,008h,0f7h,089h	;d417   rectangulo lleno de 8,8 a 247,137
	defb 0fch,007h	;d41c   color 7
	defb 0fah,008h,089h,0f7h,0b7h	;d41e   rectangulo lleno de 8,137 a 247,183
	defb 0fch,005h	;d423   color 5
	defb 0feh,099h,089h,09bh,087h	;d425   linea de 153,137 a 155,135
	defb 0a9h,083h	;d42a   sigue hasta 169,131
	defb 0b4h,082h	;d42c   sigue hasta 180,130
	defb 0c7h,07ch	;d42e   sigue hasta 199,124
	defb 0cfh,078h	;d430   sigue hasta 207,120
	defb 0dah,079h	;d432   sigue hasta 218,121
	defb 0ech,074h	;d434   sigue hasta 236,116
	defb 0f7h,070h	;d436   sigue hasta 247,112
	defb 0f7h,09bh	;d438   sigue hasta 247,155
	defb 0f3h,099h	;d43a   sigue hasta 243,153
	defb 0e5h,094h	;d43c   sigue hasta 229,148
	defb 0d8h,092h	;d43e   sigue hasta 216,146
	defb 0ceh,092h	;d440   sigue hasta 206,146
	defb 0c8h,08fh	;d442   sigue hasta 200,143
	defb 0b8h,08bh	;d444   sigue hasta 184,139
	defb 0ach,089h	;d446   sigue hasta 172,137
	defb 099h,089h	;d448   sigue hasta 153,137
	defb 0f9h,0c8h,08bh,005h	;d44a   rellena desde 200,139 con el color 5
	defb 0fch,004h	;d44e   color 4
	defb 0feh,0f7h,076h,0ech,07ah	;d450   linea de 247,118 a 236,122
	defb 0efh,080h	;d455   sigue hasta 239,128
	defb 0e7h,088h	;d457   sigue hasta 231,136
	defb 0dch,08ah	;d459   sigue hasta 220,138
	defb 0d2h,088h	;d45b   sigue hasta 210,136
	defb 0d3h,08ch	;d45d   sigue hasta 211,140
	defb 0d0h,08ch	;d45f   sigue hasta 208,140
	defb 0c8h,08fh	;d461   sigue hasta 200,143
	defb 0d6h,092h	;d463   sigue hasta 214,146
	defb 0e5h,094h	;d465   sigue hasta 229,148
	defb 0f3h,099h	;d467   sigue hasta 243,153
	defb 0f7h,09bh	;d469   sigue hasta 247,155
	defb 0f7h,076h	;d46b   sigue hasta 247,118
	defb 0f9h,0f0h,08ch,004h	;d46d   rellena desde 240,140 con el color 4
	defb 0fch,00fh	;d471   color 15
	defb 0feh,085h,0b7h,091h,0b1h	;d473   linea de 133,183 a 145,177
	defb 09bh,0aah	;d478   sigue hasta 155,170
	defb 0a2h,0abh	;d47a   sigue hasta 162,171
	defb 0bch,0a1h	;d47c   sigue hasta 188,161
	defb 0e0h,0a1h	;d47e   sigue hasta 224,161
	defb 0e3h,09eh	;d480   sigue hasta 227,158
	defb 0e6h,09eh	;d482   sigue hasta 230,158
	defb 0e9h,09ah	;d484   sigue hasta 233,154
	defb 0f0h,098h	;d486   sigue hasta 240,152
	defb 0f1h,097h	;d488   sigue hasta 241,151
	defb 0f7h,096h	;d48a   sigue hasta 247,150
	defb 0f7h,0b7h	;d48c   sigue hasta 247,183
	defb 085h,0b7h	;d48e   sigue hasta 133,183
	defb 0f9h,0d2h,0abh,00fh	;d490   rellena desde 210,171 con el color 15
	defb 0fch,005h	;d494   color 5
	defb 0fah,09dh,082h,09eh,086h	;d496   rectangulo lleno de 157,130 a 158,134
	defb 0fah,09ch,080h,09fh,082h	;d49b   rectangulo lleno de 156,128 a 159,130
	defb 0fch,008h	;d4a0   color 8
	defb 0fdh,09eh,07fh	;d4a2   punto en 158,127
	defb 09dh,07fh	;d4a5   sigue hasta 157,127
	defb 0fch,00ah	;d4a7   color 10
	defb 0feh,0c5h,098h,0c2h,0a0h	;d4a9   linea de 197,152 a 194,160
	defb 0c0h,0b0h	;d4ae   sigue hasta 192,176
	defb 0c2h,0b2h	;d4b0   sigue hasta 194,178
	defb 0c5h,0b1h	;d4b2   sigue hasta 197,177
	defb 0c6h,0a8h	;d4b4   sigue hasta 198,168
	defb 0c7h,0a1h	;d4b6   sigue hasta 199,161
	defb 0cah,09ah	;d4b8   sigue hasta 202,154
	defb 0c5h,098h	;d4ba   sigue hasta 197,152
	defb 0f9h,0c6h,09dh,00ah	;d4bc   rellena desde 198,157 con el color 10
	defb 0f9h,0c1h,0b0h,00ah	;d4c0   rellena desde 193,176 con el color 10
	defb 0feh,0c9h,08bh,0ceh,095h	;d4c4   linea de 201,139 a 206,149
	defb 0d1h,09ah	;d4c9   sigue hasta 209,154
	defb 0d7h,0a5h	;d4cb   sigue hasta 215,165
	defb 0dbh,0a7h	;d4cd   sigue hasta 219,167
	defb 0ddh,0a5h	;d4cf   sigue hasta 221,165
	defb 0d8h,09ch	;d4d1   sigue hasta 216,156
	defb 0d3h,093h	;d4d3   sigue hasta 211,147
	defb 0ceh,088h	;d4d5   sigue hasta 206,136
	defb 0c9h,08bh	;d4d7   sigue hasta 201,139
	defb 0f9h,0cah,08bh,00ah	;d4d9   rellena desde 202,139 con el color 10
	defb 0f9h,0d7h,0a0h,00ah	;d4dd   rellena desde 215,160 con el color 10
	defb 0f9h,0cdh,08fh,00ah	;d4e1   rellena desde 205,143 con el color 10
	defb 0fch,00fh	;d4e5   color 15
	defb 0feh,008h,08ch,029h,08dh	;d4e7   linea de 8,140 a 41,141
	defb 01ch,08eh	;d4ec   sigue hasta 28,142
	defb 010h,090h	;d4ee   sigue hasta 16,144
	defb 008h,092h	;d4f0   sigue hasta 8,146
	defb 008h,08ch	;d4f2   sigue hasta 8,140
	defb 0f9h,00ah,08eh,00fh	;d4f4   rellena desde 10,142 con el color 15
	defb 0feh,01ch,092h,025h,090h	;d4f8   linea de 28,146 a 37,144
	defb 047h,090h	;d4fd   sigue hasta 71,144
	defb 03bh,095h	;d4ff   sigue hasta 59,149
	defb 035h,093h	;d501   sigue hasta 53,147
	defb 023h,094h	;d503   sigue hasta 35,148
	defb 01ch,092h	;d505   sigue hasta 28,146
	defb 0f9h,028h,092h,00fh	;d507   rellena desde 40,146 con el color 15
	defb 0feh,032h,08ch,04eh,08ch	;d50b   linea de 50,140 a 78,140
	defb 045h,08ch	;d510   sigue hasta 69,140
	defb 040h,08eh	;d512   sigue hasta 64,142
	defb 032h,08ch	;d514   sigue hasta 50,140
	defb 0f9h,040h,08dh,00fh	;d516   rellena desde 64,141 con el color 15
	defb 0feh,008h,095h,021h,099h	;d51a   linea de 8,149 a 33,153
	defb 030h,09ah	;d51f   sigue hasta 48,154
	defb 04ch,098h	;d521   sigue hasta 76,152
	defb 051h,09ah	;d523   sigue hasta 81,154
	defb 049h,09ah	;d525   sigue hasta 73,154
	defb 02eh,0a0h	;d527   sigue hasta 46,160
	defb 022h,0a3h	;d529   sigue hasta 34,163
	defb 008h,0a5h	;d52b   sigue hasta 8,165
	defb 008h,095h	;d52d   sigue hasta 8,149
	defb 0f9h,014h,0a0h,00fh	;d52f   rellena desde 20,160 con el color 15
	defb 0feh,04bh,08fh,04ch,08eh	;d533   linea de 75,143 a 76,142
	defb 059h,08eh	;d538   sigue hasta 89,142
	defb 05dh,090h	;d53a   sigue hasta 93,144
	defb 053h,090h	;d53c   sigue hasta 83,144
	defb 04bh,08fh	;d53e   sigue hasta 75,143
	defb 0f9h,053h,08fh,00fh	;d540   rellena desde 83,143 con el color 15
	defb 0feh,008h,0a8h,00fh,0a7h	;d544   linea de 8,168 a 15,167
	defb 014h,0aah	;d549   sigue hasta 20,170
	defb 010h,0abh	;d54b   sigue hasta 16,171
	defb 01eh,0b3h	;d54d   sigue hasta 30,179
	defb 01ah,0b7h	;d54f   sigue hasta 26,183
	defb 008h,0b7h	;d551   sigue hasta 8,183
	defb 008h,0a8h	;d553   sigue hasta 8,168
	defb 0f9h,00ah,0b4h,00fh	;d555   rellena desde 10,180 con el color 15
	defb 0feh,027h,0b7h,023h,0b0h	;d559   linea de 39,183 a 35,176
	defb 01eh,0afh	;d55e   sigue hasta 30,175
	defb 023h,0adh	;d560   sigue hasta 35,173
	defb 028h,0aah	;d562   sigue hasta 40,170
	defb 02eh,0aah	;d564   sigue hasta 46,170
	defb 030h,0afh	;d566   sigue hasta 48,175
	defb 02ah,0afh	;d568   sigue hasta 42,175
	defb 02dh,0b3h	;d56a   sigue hasta 45,179
	defb 036h,0b7h	;d56c   sigue hasta 54,183
	defb 027h,0b7h	;d56e   sigue hasta 39,183
	defb 0f9h,028h,0adh,00fh	;d570   rellena desde 40,173 con el color 15
	defb 0feh,01fh,0a1h,02bh,0a4h	;d574   linea de 31,161 a 43,164
	defb 03eh,0a1h	;d579   sigue hasta 62,161
	defb 04fh,0a2h	;d57b   sigue hasta 79,162
	defb 031h,0a7h	;d57d   sigue hasta 49,167
	defb 01fh,0a1h	;d57f   sigue hasta 31,161
	defb 0f9h,031h,0a6h,00fh	;d581   rellena desde 49,166 con el color 15
	defb 0feh,038h,0b5h,03bh,0b3h	;d585   linea de 56,181 a 59,179
	defb 03fh,0b3h	;d58a   sigue hasta 63,179
	defb 03eh,0b5h	;d58c   sigue hasta 62,181
	defb 038h,0b5h	;d58e   sigue hasta 56,181
	defb 0f9h,03ch,0b4h,00fh	;d590   rellena desde 60,180 con el color 15
	defb 0feh,04bh,0b7h,046h,0b1h	;d594   linea de 75,183 a 70,177
	defb 04fh,0b1h	;d599   sigue hasta 79,177
	defb 060h,0b3h	;d59b   sigue hasta 96,179
	defb 067h,0b7h	;d59d   sigue hasta 103,183
	defb 04bh,0b7h	;d59f   sigue hasta 75,183
	defb 0f9h,04bh,0b4h,00fh	;d5a1   rellena desde 75,180 con el color 15
	defb 0feh,061h,0adh,062h,0afh	;d5a5   linea de 97,173 a 98,175
	defb 070h,0b4h	;d5aa   sigue hasta 112,180
	defb 07fh,0b1h	;d5ac   sigue hasta 127,177
	defb 072h,0aeh	;d5ae   sigue hasta 114,174
	defb 061h,0adh	;d5b0   sigue hasta 97,173
	defb 0f9h,06eh,0b2h,00fh	;d5b2   rellena desde 110,178 con el color 15
	defb 0feh,047h,09eh,061h,09bh	;d5b6   linea de 71,158 a 97,155
	defb 081h,09ch	;d5bb   sigue hasta 129,156
	defb 074h,09fh	;d5bd   sigue hasta 116,159
	defb 05fh,0a0h	;d5bf   sigue hasta 95,160
	defb 047h,09eh	;d5c1   sigue hasta 71,158
	defb 0f9h,05fh,09eh,00fh	;d5c3   rellena desde 95,158 con el color 15
	defb 0feh,037h,0a8h,040h,0aeh	;d5c7   linea de 55,168 a 64,174
	defb 059h,0adh	;d5cc   sigue hasta 89,173
	defb 046h,0a7h	;d5ce   sigue hasta 70,167
	defb 037h,0a8h	;d5d0   sigue hasta 55,168
	defb 0f9h,046h,0aah,00fh	;d5d2   rellena desde 70,170 con el color 15
	defb 0feh,068h,0aah,07ah,0abh	;d5d6   linea de 104,170 a 122,171
	defb 07fh,0aeh	;d5db   sigue hasta 127,174
	defb 08fh,0aeh	;d5dd   sigue hasta 143,174
	defb 07ah,0a5h	;d5df   sigue hasta 122,165
	defb 06dh,0a6h	;d5e1   sigue hasta 109,166
	defb 068h,0aah	;d5e3   sigue hasta 104,170
	defb 0f9h,077h,0a9h,00fh	;d5e5   rellena desde 119,169 con el color 15
	defb 0feh,042h,096h,04ah,092h	;d5e9   linea de 66,150 a 74,146
	defb 063h,092h	;d5ee   sigue hasta 99,146
	defb 073h,095h	;d5f0   sigue hasta 115,149
	defb 042h,096h	;d5f2   sigue hasta 66,150
	defb 0f9h,04bh,095h,00fh	;d5f4   rellena desde 75,149 con el color 15
	defb 0feh,066h,08fh,06dh,08eh	;d5f8   linea de 102,143 a 109,142
	defb 089h,08eh	;d5fd   sigue hasta 137,142
	defb 073h,091h	;d5ff   sigue hasta 115,145
	defb 066h,08fh	;d601   sigue hasta 102,143
	defb 0f9h,06eh,08fh,00fh	;d603   rellena desde 110,143 con el color 15
	defb 0feh,090h,08fh,095h,08fh	;d607   linea de 144,143 a 149,143
	defb 0feh,07fh,0a1h,08ah,099h	;d60c   linea de 127,161 a 138,153
	defb 098h,09bh	;d611   sigue hasta 152,155
	defb 089h,0a2h	;d613   sigue hasta 137,162
	defb 07fh,0a1h	;d615   sigue hasta 127,161
	defb 0f9h,089h,09eh,00fh	;d617   rellena desde 137,158 con el color 15
	defb 0feh,09ch,09bh,0a7h,098h	;d61b   linea de 156,155 a 167,152
	defb 0beh,099h	;d620   sigue hasta 190,153
	defb 0afh,09eh	;d622   sigue hasta 175,158
	defb 0a4h,09bh	;d624   sigue hasta 164,155
	defb 09ch,09bh	;d626   sigue hasta 156,155
	defb 0f9h,0afh,09bh,00fh	;d628   rellena desde 175,155 con el color 15
	defb 0feh,086h,0a7h,09ah,09eh	;d62c   linea de 134,167 a 154,158
	defb 0adh,0a0h	;d631   sigue hasta 173,160
	defb 0b9h,0a0h	;d633   sigue hasta 185,160
	defb 0a5h,0a5h	;d635   sigue hasta 165,165
	defb 091h,0a7h	;d637   sigue hasta 145,167
	defb 086h,0a7h	;d639   sigue hasta 134,167
	defb 0f9h,09bh,0a2h,00fh	;d63b   rellena desde 155,162 con el color 15
	defb 0fch,00fh	;d63f   color 15
	defb 0fah,00ch,039h,027h,03fh	;d641   rectangulo lleno de 12,57 a 39,63
	defb 0fah,01ch,032h,021h,05ah	;d646   rectangulo lleno de 28,50 a 33,90
	defb 0feh,019h,03fh,017h,043h	;d64b   linea de 25,63 a 23,67
	defb 014h,048h	;d650   sigue hasta 20,72
	defb 010h,04ch	;d652   sigue hasta 16,76
	defb 00eh,04eh	;d654   sigue hasta 14,78
	defb 00ch,050h	;d656   sigue hasta 12,80
	defb 00fh,055h	;d658   sigue hasta 15,85
	defb 011h,054h	;d65a   sigue hasta 17,84
	defb 013h,052h	;d65c   sigue hasta 19,82
	defb 015h,050h	;d65e   sigue hasta 21,80
	defb 018h,04ch	;d660   sigue hasta 24,76
	defb 01ah,049h	;d662   sigue hasta 26,73
	defb 01ch,045h	;d664   sigue hasta 28,69
	defb 01ch,03fh	;d666   sigue hasta 28,63
	defb 019h,03fh	;d668   sigue hasta 25,63
	defb 0f9h,014h,04dh,00fh	;d66a   rellena desde 20,77 con el color 15
	defb 0fah,029h,039h,044h,03fh	;d66e   rectangulo lleno de 41,57 a 68,63
	defb 0fah,034h,032h,039h,05ah	;d673   rectangulo lleno de 52,50 a 57,90
	defb 0feh,02eh,043h,02dh,048h	;d678   linea de 46,67 a 45,72
	defb 02bh,04dh	;d67d   sigue hasta 43,77
	defb 029h,051h	;d67f   sigue hasta 41,81
	defb 028h,053h	;d681   sigue hasta 40,83
	defb 02ch,056h	;d683   sigue hasta 44,86
	defb 02eh,053h	;d685   sigue hasta 46,83
	defb 030h,04eh	;d687   sigue hasta 48,78
	defb 032h,049h	;d689   sigue hasta 50,73
	defb 033h,044h	;d68b   sigue hasta 51,68
	defb 02eh,043h	;d68d   sigue hasta 46,67
	defb 0f9h,02dh,050h,00fh	;d68f   rellena desde 45,80 con el color 15
	defb 0feh,03bh,044h,03bh,048h	;d693   linea de 59,68 a 59,72
	defb 03ch,04ch	;d698   sigue hasta 60,76
	defb 03eh,052h	;d69a   sigue hasta 62,82
	defb 041h,056h	;d69c   sigue hasta 65,86
	defb 045h,053h	;d69e   sigue hasta 69,83
	defb 042h,04eh	;d6a0   sigue hasta 66,78
	defb 040h,048h	;d6a2   sigue hasta 64,72
	defb 03fh,043h	;d6a4   sigue hasta 63,67
	defb 03bh,044h	;d6a6   sigue hasta 59,68
	defb 0f9h,03dh,048h,00fh	;d6a8   rellena desde 61,72 con el color 15
	defb 0fah,046h,041h,061h,047h	;d6ac   rectangulo lleno de 70,65 a 97,71
	defb 0feh,063h,037h,067h,042h	;d6b1   linea de 99,55 a 103,66
	defb 06ch,040h	;d6b6   sigue hasta 108,64
	defb 068h,035h	;d6b8   sigue hasta 104,53
	defb 063h,037h	;d6ba   sigue hasta 99,55
	defb 0f9h,068h,03bh,00fh	;d6bc   rellena desde 104,59 con el color 15
	defb 0feh,06bh,034h,06fh,03fh	;d6c0   linea de 107,52 a 111,63
	defb 074h,03dh	;d6c5   sigue hasta 116,61
	defb 070h,032h	;d6c7   sigue hasta 112,50
	defb 06ch,034h	;d6c9   sigue hasta 108,52
	defb 0f9h,06eh,036h,00fh	;d6cb   rellena desde 110,54 con el color 15
	defb 0feh,078h,035h,078h,040h	;d6cf   linea de 120,53 a 120,64
	defb 077h,045h	;d6d4   sigue hasta 119,69
	defb 076h,048h	;d6d6   sigue hasta 118,72
	defb 073h,04bh	;d6d8   sigue hasta 115,75
	defb 070h,04eh	;d6da   sigue hasta 112,78
	defb 06eh,04fh	;d6dc   sigue hasta 110,79
	defb 06ch,051h	;d6de   sigue hasta 108,81
	defb 067h,052h	;d6e0   sigue hasta 103,82
	defb 06ah,05ah	;d6e2   sigue hasta 106,90
	defb 06eh,058h	;d6e4   sigue hasta 110,88
	defb 071h,056h	;d6e6   sigue hasta 113,86
	defb 075h,053h	;d6e8   sigue hasta 117,83
	defb 078h,050h	;d6ea   sigue hasta 120,80
	defb 07ah,04ch	;d6ec   sigue hasta 122,76
	defb 07dh,045h	;d6ee   sigue hasta 125,69
	defb 07eh,03dh	;d6f0   sigue hasta 126,61
	defb 07eh,035h	;d6f2   sigue hasta 126,53
	defb 079h,035h	;d6f4   sigue hasta 121,53
	defb 0f9h,078h,046h,00fh	;d6f6   rellena desde 120,70 con el color 15
	defb 0feh,086h,032h,085h,037h	;d6fa   linea de 134,50 a 133,55
	defb 083h,03ch	;d6ff   sigue hasta 131,60
	defb 080h,041h	;d701   sigue hasta 128,65
	defb 083h,045h	;d703   sigue hasta 131,69
	defb 087h,041h	;d705   sigue hasta 135,65
	defb 08ah,03ch	;d707   sigue hasta 138,60
	defb 08ch,036h	;d709   sigue hasta 140,54
	defb 08dh,032h	;d70b   sigue hasta 141,50
	defb 086h,032h	;d70d   sigue hasta 134,50
	defb 0f9h,087h,03bh,00fh	;d70f   rellena desde 135,59 con el color 15
	defb 0fah,08ah,036h,09ah,03ch	;d713   rectangulo lleno de 138,54 a 154,60
	defb 0feh,094h,03ch,094h,042h	;d718   linea de 148,60 a 148,66
	defb 093h,045h	;d71d   sigue hasta 147,69
	defb 090h,04ch	;d71f   sigue hasta 144,76
	defb 089h,051h	;d721   sigue hasta 137,81
	defb 082h,054h	;d723   sigue hasta 130,84
	defb 080h,054h	;d725   sigue hasta 128,84
	defb 083h,05ah	;d727   sigue hasta 131,90
	defb 086h,05ah	;d729   sigue hasta 134,90
	defb 08ch,057h	;d72b   sigue hasta 140,87
	defb 092h,053h	;d72d   sigue hasta 146,83
	defb 096h,04fh	;d72f   sigue hasta 150,79
	defb 098h,04ch	;d731   sigue hasta 152,76
	defb 09ah,043h	;d733   sigue hasta 154,67
	defb 09ah,03ch	;d735   sigue hasta 154,60
	defb 0f9h,096h,047h,00fh	;d737   rellena desde 150,71 con el color 15
	defb 0feh,0a0h,033h,09eh,038h	;d73b   linea de 160,51 a 158,56
	defb 09dh,03fh	;d740   sigue hasta 157,63
	defb 09dh,04dh	;d742   sigue hasta 157,77
	defb 09eh,051h	;d744   sigue hasta 158,81
	defb 09fh,056h	;d746   sigue hasta 159,86
	defb 0a1h,05ah	;d748   sigue hasta 161,90
	defb 0a6h,057h	;d74a   sigue hasta 166,87
	defb 0a3h,051h	;d74c   sigue hasta 163,81
	defb 0a2h,049h	;d74e   sigue hasta 162,73
	defb 0a2h,03fh	;d750   sigue hasta 162,63
	defb 0a3h,03ah	;d752   sigue hasta 163,58
	defb 0a5h,034h	;d754   sigue hasta 165,52
	defb 0a0h,033h	;d756   sigue hasta 160,51
	defb 0f9h,0a0h,03ch,00fh	;d758   rellena desde 160,60 con el color 15
	defb 0fah,0a7h,038h,0b4h,03eh	;d75c   rectangulo lleno de 167,56 a 180,62
	defb 0feh,0b4h,038h,0b7h,037h	;d761   linea de 180,56 a 183,55
	defb 0b7h,03ch	;d766   sigue hasta 183,60
	defb 0b6h,03dh	;d768   sigue hasta 182,61
	defb 0b4h,03eh	;d76a   sigue hasta 180,62
	defb 0b4h,038h	;d76c   sigue hasta 180,56
	defb 0f9h,0b5h,03bh,00fh	;d76e   rellena desde 181,59 con el color 15
	defb 0feh,0a6h,04eh,0a7h,054h	;d772   linea de 166,78 a 167,84
	defb 0a9h,057h	;d777   sigue hasta 169,87
	defb 0ach,059h	;d779   sigue hasta 172,89
	defb 0b6h,059h	;d77b   sigue hasta 182,89
	defb 0b8h,057h	;d77d   sigue hasta 184,87
	defb 0b7h,052h	;d77f   sigue hasta 183,82
	defb 0b5h,053h	;d781   sigue hasta 181,83
	defb 0adh,053h	;d783   sigue hasta 173,83
	defb 0ach,051h	;d785   sigue hasta 172,81
	defb 0abh,04dh	;d787   sigue hasta 171,77
	defb 0a6h,04eh	;d789   sigue hasta 166,78
	defb 0f9h,0afh,055h,00fh	;d78b   rellena desde 175,85 con el color 15
	defb 0feh,0bah,037h,0c1h,03bh	;d78f   linea de 186,55 a 193,59
	defb 0c4h,037h	;d794   sigue hasta 196,55
	defb 0bdh,032h	;d796   sigue hasta 189,50
	defb 0bah,037h	;d798   sigue hasta 186,55
	defb 0f9h,0beh,037h,00fh	;d79a   rellena desde 190,55 con el color 15
	defb 0feh,0bah,044h,0c0h,047h	;d79e   linea de 186,68 a 192,71
	defb 0c3h,042h	;d7a3   sigue hasta 195,66
	defb 0bch,03eh	;d7a5   sigue hasta 188,62
	defb 0bah,044h	;d7a7   sigue hasta 186,68
	defb 0f9h,0beh,044h,00fh	;d7a9   rellena desde 190,68 con el color 15
	defb 0feh,0bfh,04bh,0beh,050h	;d7ad   linea de 191,75 a 190,80
	defb 0bah,056h	;d7b2   sigue hasta 186,86
	defb 0beh,05ah	;d7b4   sigue hasta 190,90
	defb 0c1h,056h	;d7b6   sigue hasta 193,86
	defb 0c2h,051h	;d7b8   sigue hasta 194,81
	defb 0c3h,04dh	;d7ba   sigue hasta 195,77
	defb 0bfh,04bh	;d7bc   sigue hasta 191,75
	defb 0f9h,0beh,055h,00fh	;d7be   rellena desde 190,85 con el color 15
	defb 0fah,0cah,032h,0cfh,03ch	;d7c2   rectangulo lleno de 202,50 a 207,60
	defb 0feh,0c3h,033h,0c6h,03bh	;d7c7   linea de 195,51 a 198,59
	defb 0cah,039h	;d7cc   sigue hasta 202,57
	defb 0c7h,032h	;d7ce   sigue hasta 199,50
	defb 0c3h,033h	;d7d0   sigue hasta 195,51
	defb 0f9h,0c5h,036h,00fh	;d7d2   rellena desde 197,54 con el color 15
	defb 0feh,0d3h,032h,0d1h,037h	;d7d6   linea de 211,50 a 209,55
	defb 0d0h,03ah	;d7db   sigue hasta 208,58
	defb 0d4h,03bh	;d7dd   sigue hasta 212,59
	defb 0d5h,038h	;d7df   sigue hasta 213,56
	defb 0d6h,035h	;d7e1   sigue hasta 214,53
	defb 0d3h,032h	;d7e3   sigue hasta 211,50
	defb 0f9h,0d3h,037h,00fh	;d7e5   rellena desde 211,55 con el color 15
	defb 0fah,0c3h,03ch,0c8h,05ah	;d7e9   rectangulo lleno de 195,60 a 200,90
	defb 0fah,0c8h,03ch,0d0h,040h	;d7ee   rectangulo lleno de 200,60 a 208,64
	defb 0fah,0d1h,03ch,0d5h,054h	;d7f3   rectangulo lleno de 209,60 a 213,84
	defb 0feh,0d0h,054h,0cfh,055h	;d7f8   linea de 208,84 a 207,85
	defb 0cch,055h	;d7fd   sigue hasta 204,85
	defb 0cdh,05ah	;d7ff   sigue hasta 205,90
	defb 0d3h,05ah	;d801   sigue hasta 211,90
	defb 0d5h,057h	;d803   sigue hasta 213,87
	defb 0d5h,055h	;d805   sigue hasta 213,85
	defb 0f9h,0ceh,057h,00fh	;d807   rellena desde 206,87 con el color 15
	defb 0fah,0c8h,044h,0d1h,049h	;d80b   rectangulo lleno de 200,68 a 209,73
	defb 0fah,0c8h,04ch,0d1h,051h	;d810   rectangulo lleno de 200,76 a 209,81
	defb 0feh,0d8h,036h,0d7h,03ah	;d815   linea de 216,54 a 215,58
	defb 0dch,03ah	;d81a   sigue hasta 220,58
	defb 0ddh,037h	;d81c   sigue hasta 221,55
	defb 0d8h,036h	;d81e   sigue hasta 216,54
	defb 0f9h,0dah,037h,00fh	;d820   rellena desde 218,55 con el color 15
	defb 0fah,0d7h,039h,0dch,050h	;d824   rectangulo lleno de 215,57 a 220,80
	defb 0feh,0dch,03eh,0dfh,03bh	;d829   linea de 220,62 a 223,59
	defb 0e2h,039h	;d82e   sigue hasta 226,57
	defb 0e5h,038h	;d830   sigue hasta 229,56
	defb 0eah,038h	;d832   sigue hasta 234,56
	defb 0edh,039h	;d834   sigue hasta 237,57
	defb 0f0h,03bh	;d836   sigue hasta 240,59
	defb 0f2h,03eh	;d838   sigue hasta 242,62
	defb 0f4h,041h	;d83a   sigue hasta 244,65
	defb 0f4h,04ah	;d83c   sigue hasta 244,74
	defb 0f2h,04dh	;d83e   sigue hasta 242,77
	defb 0f0h,050h	;d840   sigue hasta 240,80
	defb 0edh,051h	;d842   sigue hasta 237,81
	defb 0eah,051h	;d844   sigue hasta 234,81
	defb 0e5h,051h	;d846   sigue hasta 229,81
	defb 0e2h,050h	;d848   sigue hasta 226,80
	defb 0dfh,04dh	;d84a   sigue hasta 223,77
	defb 0ddh,04ah	;d84c   sigue hasta 221,74
	defb 0e0h,047h	;d84e   sigue hasta 224,71
	defb 0e2h,049h	;d850   sigue hasta 226,73
	defb 0e4h,04bh	;d852   sigue hasta 228,75
	defb 0eah,04bh	;d854   sigue hasta 234,75
	defb 0ech,04bh	;d856   sigue hasta 236,75
	defb 0eeh,049h	;d858   sigue hasta 238,73
	defb 0efh,045h	;d85a   sigue hasta 239,69
	defb 0eeh,041h	;d85c   sigue hasta 238,65
	defb 0ech,03fh	;d85e   sigue hasta 236,63
	defb 0eah,03eh	;d860   sigue hasta 234,62
	defb 0e5h,03eh	;d862   sigue hasta 229,62
	defb 0e3h,03eh	;d864   sigue hasta 227,62
	defb 0e1h,03fh	;d866   sigue hasta 225,63
	defb 0dfh,040h	;d868   sigue hasta 223,64
	defb 0deh,043h	;d86a   sigue hasta 222,67
	defb 0ddh,045h	;d86c   sigue hasta 221,69
	defb 0dch,048h	;d86e   sigue hasta 220,72
	defb 0f9h,0e1h,03ch,00fh	;d870   rellena desde 225,60 con el color 15
	defb 0fah,0e5h,032h,0eah,051h	;d874   rectangulo lleno de 229,50 a 234,81
	defb 0feh,0e5h,051h,0e3h,053h	;d879   linea de 229,81 a 227,83
	defb 0e1h,054h	;d87e   sigue hasta 225,84
	defb 0deh,055h	;d880   sigue hasta 222,85
	defb 0e2h,05ah	;d882   sigue hasta 226,90
	defb 0e6h,059h	;d884   sigue hasta 230,89
	defb 0e9h,056h	;d886   sigue hasta 233,86
	defb 0eah,053h	;d888   sigue hasta 234,83
	defb 0eah,051h	;d88a   sigue hasta 234,81
	defb 0f9h,0e6h,055h,00fh	;d88c   rellena desde 230,85 con el color 15
	defb 0ffh	;d890   fin

; Mas memoria del autor: un pedazo del MSX-DOS, con sus mensajes (Terminate batch file...)
resto_3:
	defb 009h,0ebh,02ah,0f4h,0a5h,0ebh,07eh,0b3h,04fh,023h,07eh,0b2h,047h,0e1h,07eh,0b1h	;d891
	defb 077h,023h,07eh,0b0h,077h,02bh,0c3h,00bh,068h,0e1h,023h,023h,05eh,023h,056h,0ebh	;d8a1
	defb 022h,0fah,0a5h,0ebh,0c3h,054h,066h,0d1h,0c3h,038h,066h,03ah,002h,0a6h,0c9h,0afh	;d8b1
	defb 032h,005h,0a6h,021h,000h,000h,022h,00ah,0a6h,02ah,086h,0a9h,0ebh,021h,0e8h,0ffh	;d8c1
	defb 019h,0ebh,02ah,084h,0a9h,07bh,095h,07ah,09ch,0dah,05eh,069h,021h,002h,000h,019h	;d8d1
	defb 07eh,023h,066h,06fh,022h,006h,0a6h,0d5h,05dh,054h,023h,023h,023h,023h,07eh,0e6h	;d8e1
	defb 080h,0cah,05ah,069h,0d5h,02ah,00ah,0a6h,022h,00ah,0a6h,07dh,0b4h,0cah,0c6h,068h	;d8f1
	defb 0e5h,02ah,006h,0a6h,0ebh,0e1h,0e5h,001h,00ch,000h,009h,07eh,023h,066h,06fh,0cdh	;d901
	defb 08dh,04fh,0ebh,0c1h,021h,00dh,0e3h,0aah,086h,028h,002h,09fh,0e2h,06ch,0e3h,009h	;d911
	defb 0c9h,048h,0d7h,06fh,0d4h,062h,000h,038h,05bh,000h,0c7h,07eh,02ah,00ah,0a6h,04dh	;d921
	defb 044h,0feh,061h,0cah,0deh,068h,0feh,060h,0cah,0f6h,068h,0c3h,04ch,069h,021h,00ch	;d931
	defb 000h,019h,036h,000h,023h,036h,000h,021h,00eh,000h,019h,071h,023h,070h,0ebh,022h	;d941
	defb 00ah,0a6h,0ebh,0c3h,04ch,069h,021h,00eh,000h,019h,0c5h,07eh,023h,066h,06fh,022h	;d951
	defb 008h,0a6h,001h,00ch,000h,009h,0c1h,07eh,023h,0b6h,0c2h,04ch,069h,02ah,008h,0a6h	;d961
	defb 079h,0bdh,0c2h,017h,069h,078h,0bch,0cah,02dh,069h,021h,00ch,000h,009h,036h,0feh	;d971
	defb 023h,036h,0ffh,021h,00eh,000h,009h,04eh,023h,046h,0c3h,00dh,069h,0e5h,001h,00eh	;d981
	defb 000h,009h,04eh,023h,046h,069h,060h,022h,00ah,0a6h,021h,008h,000h,019h,036h,056h	;d991
	defb 0e1h,001h,008h,000h,009h,036h,057h,03eh,001h,032h,005h,0a6h,021h,002h,000h,019h	;d9a1
	defb 07eh,023h,066h,06fh,022h,006h,0a6h,0c3h,088h,068h,0d1h,0c3h,06dh,068h,03ah,005h	;d9b1
	defb 0a6h,0c9h,032h,00ch,0a6h,0cdh,0e3h,059h,02ah,084h,0a9h,0ebh,02ah,086h,0a9h,07bh	;d9c1
	defb 095h,07ah,09ch,0d0h,06bh,062h,0d5h,05eh,023h,056h,0ebh,022h,00dh,0a6h,0ebh,021h	;d9d1
	defb 004h,000h,019h,07eh,0e6h,080h,0cah,0eah,069h,021h,008h,000h,019h,07eh,0d5h,0feh	;d9e1
	defb 05ch,0cah,09eh,069h,021h,008h,000h,019h,07eh,0feh,061h,0c2h,0deh,069h,021h,000h	;d9f1
	defb 000h,000h,000h,000h,000h,0c3h,0b9h,0dbh,09bh,0dah,09bh,0dah,09bh,0dah,09bh,0dah	;da01
	defb 008h,0dbh,000h,0c7h,024h,008h,0fch,02fh,000h,001h,000h,000h,000h,000h,000h,000h	;da11
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,041h	;da21
	defb 055h,054h,04fh,045h,058h,045h,043h,042h,041h,054h,000h,000h,000h,000h,000h,000h	;da31
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da41
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da51
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da61
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da71
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da81
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c6h,041h,0cbh,079h,020h,05bh	;da91
	defb 032h,0aah,0ddh,021h,051h,0ddh,011h,09ch,0ddh,079h,0cbh,047h,001h,004h,000h,028h	;daa1
	defb 003h,021h,055h,0ddh,0edh,0b0h,0feh,00ah,011h,075h,0ddh,0f5h,028h,011h,0e6h,0feh	;dab1
	defb 011h,059h,0ddh,028h,00ah,0feh,002h,011h,069h,0ddh,028h,003h,011h,08eh,0ddh,0cdh	;dac1
	defb 0c9h,0f1h,011h,095h,0ddh,0cdh,0c9h,0f1h,0f1h,00eh,002h,0c8h,011h,0aeh,0ddh,0cdh	;dad1
	defb 0c9h,0f1h,0cdh,045h,054h,0f5h,0cdh,083h,051h,0f1h,0e6h,05fh,00eh,000h,0feh,049h	;dae1
	defb 0c8h,00ch,0feh,052h,0c8h,00ch,0feh,041h,0c8h,018h,0e1h,032h,04dh,0ddh,011h,03ch	;daf1
	defb 0ddh,0cdh,0c9h,0f1h,00eh,002h,0c9h,0cdh,068h,0f3h,0fbh,031h,000h,0e0h,03eh,003h	;db01
	defb 0cdh,05dh,053h,03ah,019h,0dah,0b7h,028h,017h,011h,0d9h,0dch,0cdh,0c9h,0f1h,0cdh	;db11
	defb 045h,054h,0e6h,05fh,0feh,04eh,028h,008h,0feh,059h,020h,0edh,0afh,032h,019h,0dah	;db21
	defb 0cdh,06bh,0f3h,0fbh,0c3h,000h,000h,031h,000h,0e0h,0cdh,068h,0f3h,0fbh,021h,003h	;db31
	defb 0e0h,022h,001h,000h,021h,006h,0dah,022h,006h,000h,03eh,0c3h,032h,000h,000h,032h	;db41
	defb 005h,000h,0cdh,0a9h,050h,02ah,013h,0dah,0edh,04bh,015h,0dah,011h,000h,000h,07eh	;db51
	defb 023h,083h,05fh,07eh,023h,08ah,057h,00bh,078h,0b1h,020h,0f3h,02ah,017h,0dah,0edh	;db61
	defb 052h,020h,008h,02ah,013h,0dah,0cdh,06bh,0f3h,0fbh,0e9h,011h,05bh,0e0h,0cdh,062h	;db71
	defb 044h,0b7h,028h,00bh,011h,0f8h,0dch,0cdh,0c9h,0f1h,0cdh,04eh,054h,018h,0ech,021h	;db81
	defb 000h,000h,022h,07ch,0e0h,022h,07eh,0e0h,023h,022h,069h,0e0h,021h,000h,001h,022h	;db91
	defb 03dh,0f2h,011h,05bh,0e0h,021h,000h,0d9h,0cdh,0b2h,047h,0b7h,028h,0d6h,0cdh,06bh	;dba1
	defb 0f3h,0fbh,0c3h,000h,001h,0afh,047h,0c9h,03eh,001h,032h,006h,0f3h,079h,0feh,031h	;dbb1
	defb 030h,0f3h,0edh,073h,004h,0f3h,031h,000h,0e0h,0feh,011h,020h,004h,0edh,053h,007h	;dbc1
	defb 0f3h,0feh,012h,020h,004h,0edh,05bh,007h,0f3h,0e5h,021h,012h,0dch,0e3h,0e5h,021h	;dbd1
	defb 046h,0dch,006h,000h,009h,009h,009h,07eh,023h,046h,023h,066h,068h,0e3h,032h,0c5h	;dbe1
	defb 0ddh,0b7h,028h,018h,0e5h,0ebh,022h,0c6h,0ddh,011h,0c8h,0ddh,006h,000h,04fh,03ch	;dbf1
	defb 020h,004h,07eh,04fh,003h,003h,0edh,0b0h,0e1h,011h,0c8h,0ddh,0cdh,068h,0f3h,0fbh	;dc01
	defb 0c9h,0f5h,0cdh,06bh,0f3h,0fbh,03ah,0c5h,0ddh,0b7h,028h,015h,04fh,006h,000h,0e5h	;dc11
	defb 0edh,05bh,0c6h,0ddh,021h,0c8h,0ddh,03ch,020h,004h,01ah,04fh,003h,003h,0edh,0b0h	;dc21
	defb 0e1h,03ah,006h,0f3h,0b7h,028h,008h,0f1h,06fh,060h,0edh,07bh,004h,0f3h,0c9h,0f1h	;dc31
	defb 0edh,07bh,004h,0f3h,0c9h,000h,000h,000h,000h,045h,054h,000h,0a7h,053h,000h,06eh	;dc41
	defb 054h,000h,074h,054h,000h,065h,054h,000h,054h,054h,000h,062h,054h,000h,04eh,054h	;dc51
	defb 000h,0c9h,0f1h,0ffh,0e0h,050h,000h,03ch,054h,000h,0efh,041h,000h,09fh,050h,000h	;dc61
	defb 0d5h,050h,020h,062h,044h,020h,06fh,045h,00fh,0b8h,04fh,00fh,006h,050h,020h,06ch	;dc71
	defb 043h,021h,075h,047h,021h,07dh,047h,020h,01dh,046h,020h,092h,043h,000h,04eh,050h	;dc81
	defb 000h,0c4h,050h,000h,058h,050h,000h,05dh,050h,000h,0b6h,0dbh,000h,0b6h,0dbh,000h	;dc91
	defb 0b6h,0dbh,000h,0b6h,0dbh,000h,0b6h,0dbh,024h,088h,047h,024h,093h,047h,024h,01eh	;dca1
	defb 050h,024h,0c8h,050h,000h,0b6h,0dbh,025h,0beh,047h,025h,0b2h,047h,024h,0d1h,047h	;dcb1
	defb 000h,0b6h,0dbh,000h,03ch,055h,000h,052h,055h,000h,0dbh,055h,000h,0e6h,055h,000h	;dcc1
	defb 0ffh,055h,000h,0bah,046h,000h,020h,047h,00dh,00ah,054h,065h,072h,06dh,069h,06eh	;dcd1
	defb 061h,074h,065h,020h,062h,061h,074h,063h,068h,020h,066h,069h,06ch,065h,020h,028h	;dce1
	defb 059h,02fh,04eh,029h,03fh,020h,024h,00dh,00ah,049h,06eh,073h,065h,072h,074h,020h	;dcf1
	defb 044h,04fh,053h,020h,064h,069h,073h,06bh,020h,069h,06eh,020h,064h,065h,066h,061h	;dd01
	defb 075h,06ch,074h,020h,064h,072h,069h,076h,065h,00dh,00ah,061h,06eh,064h,020h,073h	;dd11
	defb 074h,072h,069h,06bh,065h,020h,061h,06eh,079h,020h,06bh,065h,079h,020h,077h,068h	;dd21
	defb 065h,06eh,020h,072h,065h,061h,064h,079h,00dh,00ah,024h,00dh,00ah,042h,061h,064h	;dd31
	defb 020h,046h,041h,054h,02ch,020h,064h,072h,069h,076h,065h,020h,041h,00dh,00ah,024h	;dd41
	defb 072h,065h,061h,064h,077h,072h,069h,074h,00dh,00ah,057h,072h,069h,074h,065h,020h	;dd51
	defb 070h,072h,06fh,074h,065h,063h,074h,024h,00dh,00ah,04eh,06fh,074h,020h,072h,065h	;dd61
	defb 061h,064h,079h,024h,00dh,00ah,055h,06eh,073h,075h,070h,070h,06fh,072h,074h,065h	;dd71
	defb 064h,020h,06dh,065h,064h,069h,061h,020h,074h,079h,070h,065h,024h,00dh,00ah,044h	;dd81
	defb 069h,073h,06bh,024h,020h,065h,072h,072h,06fh,072h,020h,072h,065h,061h,064h,069h	;dd91
	defb 06eh,067h,020h,064h,072h,069h,076h,065h,020h,041h,00dh,00ah,024h,041h,062h,06fh	;dda1
	defb 072h,074h,02ch,020h,052h,065h,074h,072h,079h,02ch,020h,049h,067h,06eh,06fh,072h	;ddb1
	defb 065h,03fh,020h,024h,000h,057h,0d7h,080h,005h,062h,061h,073h,069h,063h,00dh,0e1h	;ddc1
	defb 07bh,0b2h,0cah,03bh,067h,079h,0e6h,0c0h,0feh,0c0h,0c2h,015h,067h,021h,008h,000h	;ddd1
	defb 019h,036h,037h,0c3h,01bh,067h,021h,008h,000h,019h,036h,03dh,021h,00ah,000h,019h	;dde1
	defb 03ah,004h,0a6h,077h,021h,009h,000h,019h,0d5h,071h,02ah,0feh,0a5h,0cdh,0b2h,04ah	;ddf1
	defb 0e1h,0cdh,0a9h,048h,03eh,001h,032h,002h,0a6h,0c3h,0e6h,067h,0c5h,001h,008h,000h	;de01
	defb 009h,036h,054h,02ah,0feh,0a5h,022h,0feh,0a5h,001h,008h,000h,009h,036h,055h,03ah	;de11
	defb 004h,0a6h,0c1h,0c5h,02ah,0feh,0a5h,032h,004h,0a6h,0b9h,0cah,0a8h,067h,079h,0e6h	;de21
	defb 03fh,0feh,007h,0c2h,0a8h,067h,03ah,004h,0a6h,04fh,0e6h,001h,0cah,0a8h,067h,0c5h	;de31
	defb 0e5h,02ah,0f6h,0a5h,0ebh,079h,0e6h,03eh,0f6h,000h,000h,000h,000h,000h,000h,000h	;de41
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de51
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de61
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de71
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de81
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de91
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;dea1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;deb1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;dec1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ded1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;dee1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0e5h	;def1
	defb 05fh,0b1h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h	;df01
	defb 0a8h,047h,002h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h	;df11
	defb 0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h	;df21
	defb 0a8h,047h,002h,0c7h,0fch,080h,0a8h,024h,012h,0aeh,00ch,002h,00dh,0c0h,0f1h,010h	;df31
	defb 002h,0a8h,0a8h,0f3h,008h,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h	;df41
	defb 0f3h,010h,0a8h,047h,002h,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h	;df51
	defb 0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h	;df61
	defb 0a0h,047h,002h,0c7h,0fch,080h,0a0h,004h,0f3h,0c0h,004h,084h,002h,08bh,0f3h,091h	;df71
	defb 0e2h,0a4h,0a0h,066h,0e0h,01dh,084h,0f3h,06bh,042h,000h,024h,06bh,01dh,084h,0dbh	;df81
	defb 062h,0f3h,062h,001h,046h,000h,000h,000h,000h,000h,000h,0e5h,05fh,0e5h,05fh,0e5h	;df91
	defb 05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h	;dfa1
	defb 0a8h,008h,0f3h,05ch,00fh,09dh,00dh,001h,000h,03fh,001h,07fh,004h,0ech,0fbh,0e1h	;dfb1
	defb 0fbh,05eh,00dh,0e8h,00ch,09fh,000h,000h,000h,0a8h,0a8h,0fch,000h,003h,000h,09fh	;dfc1
	defb 000h,054h,000h,0ffh,000h,0aah,001h,0deh,0f3h,085h,00dh,042h,00dh,081h,00ah,02bh	;dfd1
	defb 009h,0d3h,008h,042h,00dh,009h,00dh,047h,0d7h,00dh,0e3h,0aah,082h,06ch,002h,09fh	;dfe1
	defb 0e2h,06ch,0e3h,009h,0c9h,048h,0d7h,06fh,0d4h,062h,024h,016h,0dch,062h,024h,0c3h	;dff1
	defb 038h,0dbh,0c3h,038h,0dbh,0c3h,00fh,0e0h,0c3h,02ch,0e0h,0c3h,043h,0e0h,0edh,073h	;e001
	defb 004h,0f3h,031h,000h,0e0h,0cdh,068h,0f3h,0fbh,0cdh,034h,040h,0f5h,0cdh,06bh,0f3h	;e011
	defb 0fbh,0f1h,0edh,07bh,004h,0f3h,03eh,000h,0c8h,03dh,0c9h,0edh,073h,004h,0f3h,031h	;e021
	defb 000h,0e0h,0cdh,068h,0f3h,0fbh,0cdh,078h,040h,0cdh,06bh,0f3h,0fbh,0edh,07bh,004h	;e031
	defb 0f3h,0c9h,079h,0edh,073h,004h,0f3h,031h,000h,0e0h,0cdh,068h,0f3h,0fbh,0cdh,08fh	;e041
	defb 040h,0cdh,06bh,0f3h,0fbh,0edh,07bh,004h,0f3h,0c9h,000h,043h,04fh,04dh,04dh,041h	;e051
	defb 04eh,066h,0e0h,06fh,0e1h,000h,091h,0e2h,0ffh,000h,080h,000h,000h,000h,0ffh,014h	;e061
	defb 080h,064h,000h,03ah,08fh,0e6h,053h,041h,056h,045h,022h,04ch,04fh,041h,044h,045h	;e071
	defb 052h,000h,021h,080h,06eh,000h,092h,020h,00fh,014h,02ch,00ch,0ffh,0a5h,000h,03dh	;e081
	defb 080h,078h,000h,0c5h,020h,012h,03ah,0a0h,020h,00fh,01eh,03ah,0bdh,020h,00fh,00fh	;e091
	defb 02ch,012h,02ch,012h,03ah,09fh,03ah,0cch,020h,0ebh,000h,04ch,080h,082h,000h,0cfh	;e0a1
	defb 022h,046h,04fh,04eh,054h,02eh,04fh,042h,04ah,000h,069h,080h,08ch,000h,0c9h,028h	;e0b1
	defb 018h,029h,0efh,011h,03ah,0c9h,028h,016h,029h,0efh,00ch,000h,008h,03ah,0c9h,028h	;e0c1
	defb 017h,029h,0efh,00ch,000h,00bh,000h,071h,080h,096h,000h,0c5h,020h,012h,000h,077h	;e0d1
	defb 080h,0a0h,000h,08ch,000h,089h,080h,0aah,000h,082h,020h,049h,0efh,00ch,000h,0b0h	;e0e1
	defb 020h,0d9h,020h,00ch,00ch,0b0h,000h,0a3h,080h,0b4h,000h,020h,087h,020h,044h,024h	;e0f1
	defb 03ah,098h,020h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h,029h	;e101
	defb 000h,0a9h,080h,0beh,000h,083h,000h,0bch,080h,0c8h,000h,097h,020h,0ddh,0efh,00ch	;e111
	defb 000h,0b0h,03ah,041h,0efh,0ddh,028h,011h,029h,000h,0c4h,080h,0d2h,000h,03ah,08fh	;e121
	defb 0e6h,000h,0e5h,080h,0dch,000h,0d8h,020h,016h,02ch,01ah,03ah,091h,022h,04ch,04fh	;e131
	defb 047h,020h,049h,04eh,020h,053h,04fh,046h,054h,020h,050h,052h,045h,053h,045h,04eh	;e141
	defb 054h,053h,000h,009h,081h,0e6h,000h,091h,020h,0dfh,014h,029h,03bh,022h,04fh,048h	;e151
	defb 04fh,054h,053h,055h,04bh,055h,020h,04eh,049h,020h,04bh,049h,059h,055h,000h,05fh	;e161
	defb 0b1h,05fh,026h,060h,042h,000h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h	;e171
	defb 008h,0f3h,04dh,0fdh,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,004h,0f3h	;e181
	defb 0c0h,004h,084h,002h,038h,000h,000h,000h,0a8h,0a8h,0fch,000h,003h,000h,038h,000h	;e191
	defb 054h,0aah,0fch,000h,003h,000h,0b7h,000h,092h,0f3h,054h,0aah,0d6h,0e1h,0fdh,0e5h	;e1a1
	defb 0ddh,0e5h,0e5h,0d5h,0c5h,0f5h,0d9h,008h,0f5h,0e5h,02ah,0d8h,0e1h,07dh,0b4h,0e1h	;e1b1
	defb 0ddh,021h,038h,000h,0fdh,02ah,0c0h,0fch,020h,023h,0f1h,0edh,073h,0d8h,0e1h,031h	;e1c1
	defb 0afh,0e1h,0cdh,01ch,000h,0f3h,031h,000h,000h,0e5h,021h,000h,000h,022h,0d8h,0e1h	;e1d1
	defb 0e1h,008h,0d9h,0f1h,0c1h,0d1h,0e1h,0ddh,0e1h,0fdh,0e1h,0fbh,0c9h,0f1h,0cdh,01ch	;e1e1
	defb 000h,018h,0eeh,0cdh,0c2h,0e2h,0fah,004h,0e2h,0dbh,0a8h,057h,0a1h,0b0h,0cdh,080h	;e1f1
	defb 0f3h,07bh,0c9h,0cdh,011h,0e3h,0cah,01ah,0e3h,0e5h,0cdh,0e7h,0e2h,0e3h,0c5h,0cdh	;e201
	defb 0f4h,0e1h,018h,021h,0d5h,0cdh,0c2h,0e2h,0fah,025h,0e2h,0d1h,0dbh,0a8h,057h,0a1h	;e211
	defb 0b0h,0c3h,085h,0f3h,0cdh,011h,0e3h,0cah,020h,0e3h,0e3h,0e5h,0cdh,0e7h,0e2h,0d1h	;e221
	defb 0e3h,0c5h,0cdh,015h,0e2h,0c1h,0e3h,0f5h,078h,0e6h,03fh,0b1h,0cdh,046h,000h,0f1h	;e231
	defb 0e1h,0c9h,0e3h,0f5h,0d5h,07eh,0f5h,0fdh,0e1h,023h,05eh,023h,056h,023h,0d5h,0ddh	;e241
	defb 0e1h,0d1h,0f1h,0e3h,0d9h,008h,0fdh,0e5h,0f1h,0ddh,0e5h,0e1h,0cdh,0c2h,0e2h,0fah	;e251
	defb 06ch,0e2h,0dbh,0a8h,0f5h,0a1h,0b0h,0d9h,0c3h,08ch,0f3h,0cdh,011h,0e3h,0cah,028h	;e261
	defb 0e3h,0cdh,0e7h,0e2h,0f5h,0fdh,0e1h,07ah,0feh,009h,0d2h,0c9h,06eh,0f7h,086h,0a7h	;e271
	defb 06ah,0e5h,0c3h,0f4h,06eh,07ah,0feh,009h,0d2h,095h,06eh,0f7h,086h,0e7h,069h,0c9h	;e281
	defb 000h,06fh,068h,06fh,073h,061h,076h,065h,072h,06fh,062h,06ah,000h,000h,001h,000h	;e291
	defb 068h,000h,000h,000h,03dh,00bh,000h,000h,040h,03ch,00ch,001h,00ch,001h,000h,000h	;e2a1
	defb 000h,068h,000h,000h,000h,07dh,0a4h,0b2h,021h,0c5h,0fch,009h,077h,0e1h,079h,018h	;e2b1
	defb 0dah,0f3h,0f5h,07ch,007h,007h,0e6h,003h,05fh,01ch,03eh,0c0h,007h,007h,01dh,020h	;e2c1
	defb 0fbh,05fh,02fh,04fh,0f1h,0f5h,0e6h,003h,047h,004h,03eh,0abh,0c6h,055h,010h,0fch	;e2d1
	defb 057h,0a3h,047h,0f1h,0a7h,0c9h,0f5h,07ah,0e6h,0c0h,04fh,0f1h,0f5h,057h,0dbh,0a8h	;e2e1
	defb 047h,0e6h,03fh,0b1h,0f5h,07ah,00fh,00fh,0e6h,003h,057h,014h,03eh,0abh,0c6h,055h	;e2f1
	defb 015h,020h,0fbh,0a3h,057h,07bh,02fh,067h,0f1h,0cdh,03bh,000h,0f1h,0e6h,003h,0c9h	;e301
	defb 014h,015h,0c0h,047h,07bh,0feh,003h,078h,0c9h,0cdh,045h,0e3h,05eh,018h,005h,0d1h	;e311
	defb 0cdh,045h,0e3h,073h,078h,018h,02bh,0cdh,03dh,0e3h,0e5h,0c5h,008h,0d9h,0cdh,098h	;e321
	defb 0f3h,0d9h,008h,0c1h,0cdh,025h,0e3h,0e1h,070h,008h,0d9h,0c9h,0cdh,045h,0e3h,021h	;e331
	defb 0c5h,0fch,072h,0c9h,00fh,00fh,0e6h,003h,057h,03ah,0ffh,0ffh,02fh,047h,0e6h,0fch	;e341
	defb 0b2h,057h,032h,0ffh,0ffh,07bh,0c9h,018h,006h,0f5h,03ah,042h,0f3h,018h,004h,0f5h	;e351
	defb 03ah,048h,0f3h,0e5h,0d5h,0c5h,026h,040h,0cdh,024h,000h,0c1h,0d1h,0e1h,0f1h,0c9h	;e361
	defb 0f5h,0e5h,0d5h,0c5h,0cdh,02dh,040h,0f5h,026h,040h,03ah,042h,0f3h,0cdh,024h,000h	;e371
	defb 0f1h,0c1h,0d1h,0e1h,0edh,0b0h,0e5h,0d5h,0c5h,026h,040h,0cdh,024h,000h,0c1h,0d1h	;e381
	defb 0e1h,0f1h,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e391
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e3a1
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	;e3b1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e3c1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e3d1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e3e1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,052h,0ffh	;e3f1
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e401
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e411
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e421
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	;e431
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e441
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e451
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e461
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bfh,0ffh	;e471
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e481
	defb 0ffh,0ffh,0ffh,0ffh,096h,0e0h,0ffh,0fbh,0c6h,05eh,04dh,059h,002h,001h,059h,0f3h	;e491
	defb 092h,0f3h,010h,0a0h,047h,002h,0c7h,0fch,080h,0a0h,000h,0f3h,0cfh,0feh,09dh,062h	;e4a1
	defb 023h,07dh,000h,000h,00bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	;e4b1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e4c1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e4d1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e4e1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0ffh	;e4f1
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e501
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e511
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e521
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	;e531
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e541
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e551
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e561
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,083h,0e5h	;e571
	defb 08ch,0e6h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e581
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e591
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e5a1
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	;e5b1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e5c1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e5d1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e5e1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,032h,0ffh	;e5f1
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e601
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e611
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e621
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	;e631
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e641
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e651
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e661
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0beh,0ffh	;e671
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	;e681
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e691
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e6a1
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	;e6b1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e6c1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e6d1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e6e1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,062h,0ffh	;e6f1
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e701
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e711
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e721
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	;e731
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e741
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e751
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e761
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh	;e771
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e781
	defb 0ffh,0ffh,0ffh,0ffh,000h,0f8h,0ffh,0ffh,003h,040h,000h,0ffh,06fh,000h,007h,080h	;e791
	defb 000h,009h,0a0h,000h,00bh,0f0h,0ffh,00dh,0f0h,0ffh,00fh,000h,001h,011h,020h,001h	;e7a1
	defb 013h,040h,001h,015h,060h,001h,0ffh,08fh,001h,019h,0a0h,001h,01bh,0c0h,001h,01dh	;e7b1
	defb 0e0h,001h,01fh,0f0h,0ffh,021h,020h,002h,023h,040h,002h,025h,060h,002h,027h,0f0h	;e7c1
	defb 0ffh,029h,0a0h,002h,02bh,0c0h,002h,02dh,0e0h,002h,02fh,0f0h,0ffh,031h,020h,003h	;e7d1
	defb 033h,040h,003h,0fbh,060h,003h,037h,080h,003h,039h,0a0h,003h,03bh,0c0h,003h,0ffh	;e7e1
	defb 0efh,003h,03fh,000h,004h,041h,020h,004h,043h,040h,004h,045h,0f0h,0ffh,047h	;e7f1
