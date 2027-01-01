; ==========================================================================
; Okhotsk ni Kiyu (ASCII, 1985) - escena3
; Generado por tools/genera.py. Da los 26.624 bytes que carga la cinta, de 8000h a E7FFh.
; ==========================================================================

	org 08000h

	defb 000h	;8000   asi empieza siempre un programa BASIC

; ===== EL PROGRAMA BASIC: 308 lineas. En limpio, src/escena3.lst =====

; ===== EL ARRANQUE =====
; La orden con la que el autor lo grababa: act3msx.bas
	defw 08019h,1	;8001   1
	defb 03ah,08fh,0e6h,073h,061h,076h,065h,022h,061h,063h,074h,033h,06dh,073h,078h,02eh	;8005   'save"act3msx.bas
	defb 062h,061h,073h,000h	;8015
; Reserva la memoria desde A600h para los mensajes, el codigo y los dibujos
	defw 0802ch,10	;8019   10
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0a5h,03ah,0ach,020h,041h,0f2h,05ah,000h	;801d   CLEAR300,&HA5FF:DEFINT A-Z
; CTRL y STOP no paran el programa: solo pita
	defw 08046h,25	;802c   25
	defb 095h,020h,090h,020h,08dh,020h,00eh,010h,027h,03ah,090h,020h,095h,03ah,098h,020h	;8030   ON STOP GOSUB 10000:STOP ON:POKE &HFBB1,0
	defb 00ch,0b1h,0fbh,02ch,011h,000h	;8040
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 08053h,30	;8046   30
	defb 097h,020h,0ddh,011h,0efh,00ch,000h,0c2h,000h	;804a   DEF USR0=&HC200
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 08060h,40	;8053   40
	defb 097h,020h,0ddh,012h,0efh,00ch,003h,0c2h,000h	;8057   DEF USR1=&HC203
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 0806dh,50	;8060   50
	defb 097h,020h,0ddh,013h,0efh,00ch,006h,0c2h,000h	;8064   DEF USR2=&HC206
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 0807ah,60	;806d   60
	defb 097h,020h,0ddh,014h,0efh,00ch,056h,001h,000h	;8071   DEF USR3=&H156
; La pantalla de dibujos, y un canal para escribir en ella
	defw 0808bh,70	;807a   70
	defb 0c5h,013h,03ah,0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,000h	;807e   SCREEN2:COLOR15,1,1:CLS
; La pantalla de dibujos, y un canal para escribir en ella
	defw 080a1h,80	;808b   80
	defb 0b0h,022h,047h,052h,050h,03ah,022h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h	;808f   OPEN"GRP:"FOR OUTPUT AS #1
	defb 012h,000h	;809f
; "~": limpia la zona del texto
	defw 080b0h,90	;80a1   90
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07eh,022h,029h,000h	;80a5   U$=USR1("~")
; Los menus
	defw 080d1h,100	;80b0   100
	defb 086h,056h,024h,028h,00fh,00ah,029h,02ch,04fh,024h,028h,00fh,037h,029h,02ch,056h	;80b4   DIMV$(10),O$(55),VS(10),OS(10)
	defb 053h,028h,00fh,00ah,029h,02ch,04fh,053h,028h,00fh,00ah,029h,000h	;80c4
; Los cincuenta y dos nombres de cosas y los diez verbos
	defw 080ebh,110	;80d1   110
	defb 08ch,00eh,0a4h,00bh,03ah,082h,049h,0efh,012h,0d9h,00fh,034h,03ah,087h,04fh,024h	;80d5   RESTORE2980:FORI=1TO52:READO$(I):NEXT
	defb 028h,049h,029h,03ah,083h,000h	;80e5
; Los cincuenta y dos nombres de cosas y los diez verbos
	defw 08100h,120	;80eb   120
	defb 082h,049h,0efh,012h,0d9h,00fh,00ah,03ah,087h,056h,024h,028h,049h,029h,03ah,083h	;80ef   FORI=1TO10:READV$(I):NEXT
	defb 000h	;80ff
; Se empieza en Shiretoko Goko, ante el cuarto muerto
	defw 08109h,130	;8100   130
	defb 053h,043h,0efh,012h,000h	;8104   SC=1

; ===== CADA SITIO =====
; Donde esta el dibujo de este sitio
	defw 08133h,140	;8109   140
	defb 059h,0efh,011h,03ah,08ch,00eh,0a0h,000h,03ah,082h,049h,0efh,012h,0d9h,053h,043h	;810d   Y=0:RESTORE160:FORI=1TOSC:READI$:NEXT:PA=VAL("&h"+I$)
	defb 03ah,087h,049h,024h,03ah,083h,03ah,050h,041h,0efh,0ffh,094h,028h,022h,026h,068h	;811d
	defb 022h,0f1h,049h,024h,029h,000h	;812d
; El lago Mashu, sin Makiko, si ya se ha hablado con ella
	defw 08147h,150	;8133   150
	defb 08bh,053h,043h,0efh,01ah,0f6h,04dh,049h,0dah,050h,041h,0efh,00ch,0adh,0d8h,000h	;8137   IFSC=9ANDMITHENPA=&HD8AD
; Los dibujos. El doce no lleva: por ahi no se pasa
	defw 08193h,160	;8147   160
	defb 084h,043h,035h,030h,030h,02ch,043h,038h,043h,044h,02ch,043h,041h,030h,046h,02ch	;814b   DATAC500,C8CD,CA0F,CB8B,CCD8,CE61,D345,D514,D703,D96C,DAB4,,DC5E,DDC4,DF06
	defb 043h,042h,038h,042h,02ch,043h,043h,044h,038h,02ch,043h,045h,036h,031h,02ch,044h	;815b
	defb 033h,034h,035h,02ch,044h,035h,031h,034h,02ch,044h,037h,030h,033h,02ch,044h,039h	;816b
	defb 036h,043h,02ch,044h,041h,042h,034h,02ch,02ch,044h,043h,035h,045h,02ch,044h,044h	;817b
	defb 043h,034h,02ch,044h,046h,030h,036h,000h	;818b
; Lo dibuja, y mira que verbos valen
	defw 081a5h,170	;8193   170
	defb 055h,0efh,0ddh,013h,028h,050h,041h,029h,03ah,08dh,00eh,07ah,008h,000h	;8197   U=USR2(PA):GOSUB2170
; Shun dice donde estais
	defw 081d5h,180	;81a5   180
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08bh,053h,043h,0efh,012h	;81a9   U$=USR1("|"):IFSC=1THENU$=USR1("シュン「しれとこごこ です」|")
	defb 0dah,055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,09ch,0fah,0e4h,09ah	;81b9
	defb 09ah,0deh,09ah,020h,0e3h,0deh,09dh,0a3h,07ch,022h,029h,000h	;81c9
; Shun dice donde estais
	defw 081f9h,190	;81d5   190
	defb 08bh,053h,043h,0efh,016h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh	;81d9   IFSC=5THENU$=USR1("シュン「おみやげや です」|")
	defb 0a2h,095h,0f0h,0f4h,099h,0deh,0f4h,020h,0e3h,0deh,09dh,0a3h,07ch,022h,029h,000h	;81e9
; Shun dice donde estais
	defw 08223h,200	;81f9   200
	defb 08bh,053h,043h,0efh,01ah,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh	;81fd   IFSC=9THENU$=USR1("シュン「ましゅうこです」|"):IFMITHEN250
	defb 0a2h,0efh,09ch,08dh,093h,09ah,0e3h,0deh,09dh,0a3h,07ch,022h,029h,03ah,08bh,04dh	;820d
	defb 049h,0dah,00eh,0fah,000h,000h	;821d
; El mensaje de llegada
	defw 08240h,210	;8223   210
	defb 08ch,00eh,0fah,000h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,058h,03ah	;8227   RESTORE250:FORI=1TOSC:READX:NEXT:A=USR(X)
	defb 083h,03ah,041h,0efh,0ddh,028h,058h,029h,000h	;8237
; Con las seis pistas del caso, el encargado de la Marimoya sabe ya algo nuevo: el doce es el once, otra vez
	defw 0827bh,220	;8240   220
	defb 08bh,053h,043h,0efh,00fh,00bh,0f6h,04dh,04bh,0f3h,04dh,049h,0f3h,04bh,04dh,0f3h	;8244   IFSC=11ANDMK*MI*KM*UK*SM*M5THENU$=USR1("|"):A=USR(146):SC=12:GOTO260
	defb 055h,04bh,0f3h,053h,04dh,0f3h,04dh,035h,0dah,055h,024h,0efh,0ddh,012h,028h,022h	;8254
	defb 07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,092h,029h,03ah,053h,043h,0efh,00fh	;8264
	defb 00ch,03ah,089h,00eh,004h,001h,000h	;8274
; Y alguno lleva un segundo mensaje
	defw 082a9h,230	;827b   230
	defb 08bh,053h,043h,0efh,016h,0f7h,053h,043h,0efh,017h,0f7h,053h,043h,0efh,01ah,0f7h	;827f   IFSC=5ORSC=6ORSC=9ORSC=11THENU$=USR1("|"):A=USR(X+1)
	defb 053h,043h,0efh,00fh,00bh,0dah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h	;828f
	defb 03ah,041h,0efh,0ddh,028h,058h,0f1h,012h,029h,000h	;829f
; Y alguno lleva un segundo mensaje
	defw 082b9h,240	;82a9   240
	defb 08bh,053h,043h,0efh,00fh,00bh,0dah,04dh,04bh,0efh,012h,000h	;82ad   IFSC=11THENMK=1
; Que mensaje en cada sitio
	defw 082efh,250	;82b9   250
	defb 084h,031h,02ch,032h,032h,02ch,034h,030h,02ch,035h,031h,02ch,036h,036h,02ch,038h	;82bd   DATA1,22,40,51,66,86,106,112,117,133,138,138,155,162
	defb 036h,02ch,031h,030h,036h,02ch,031h,031h,032h,02ch,031h,031h,037h,02ch,031h,033h	;82cd
	defb 033h,02ch,031h,033h,038h,02ch,031h,033h,038h,02ch,031h,035h,035h,02ch,031h,036h	;82dd
	defb 032h,000h	;82ed

; ===== LA PREGUNTA =====
; "Jefe?": espera un verbo
	defw 082f8h,260	;82ef   260
	defb 08dh,00eh,0c0h,008h,000h	;82f3   GOSUB2240
; "Jefe?": espera un verbo
	defw 0831ch,270	;82f8   270
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,0ceh,0deh,0bdh,03fh,020h,022h,029h,03ah	;82fc   U$=USR1("|ボス? "):C=0:GOSUB2460:IFCTHEN260
	defb 043h,0efh,011h,03ah,08dh,00eh,09ch,009h,03ah,08bh,043h,0dah,00eh,004h,001h,000h	;830c
; El verbo elegido
	defw 08325h,280	;831c   280
	defb 056h,043h,0efh,046h,000h	;8320   VC=F
; A la rutina de cada verbo
	defw 08355h,290	;8325   290
	defb 095h,056h,043h,08dh,00eh,054h,001h,02ch,00eh,0d6h,001h,02ch,00eh,0e4h,002h,02ch	;8329   ONVCGOSUB340,470,740,900,930,1370,1560,1680,1930,2110
	defb 00eh,084h,003h,02ch,00eh,0a2h,003h,02ch,00eh,05ah,005h,02ch,00eh,018h,006h,02ch	;8339
	defb 00eh,090h,006h,02ch,00eh,08ah,007h,02ch,00eh,03eh,008h,000h	;8349
; Se ha arrepentido
	defw 08360h,300	;8355   300
	defb 08bh,043h,0dah,00eh,004h,001h,000h	;8359   IFCTHEN260
; En Todowara cuenta cuantos verbos distintos se han usado
	defw 08373h,310	;8360   310
	defb 08bh,053h,043h,0efh,00fh,00dh,0dah,046h,028h,056h,043h,029h,0efh,012h,000h	;8364   IFSC=13THENF(VC)=1
; A otro sitio, o a por otra orden
	defw 0838bh,320	;8373   320
	defb 08bh,04dh,056h,0dah,053h,043h,0efh,04dh,056h,03ah,04dh,056h,0efh,011h,03ah,089h	;8377   IFMVTHENSC=MV:MV=0:GOTO140
	defb 00eh,08ch,000h,000h	;8387
; A otro sitio, o a por otra orden
	defw 08394h,330	;838b   330
	defb 089h,00eh,004h,001h,000h	;838f   GOTO260

; ===== IR =====

ir:
; De Todowara no se va uno asi como asi
	defw 083a9h,340	;8394   340
	defb 08bh,053h,043h,0efh,00fh,00dh,0dah,041h,0efh,0ddh,028h,00fh,09ch,029h,03ah,08eh	;8398   IFSC=13THENA=USR(156):RETURN
	defb 000h	;83a8
; Los sitios de siempre y los que se hayan descubierto
	defw 083c1h,350	;83a9   350
	defb 08ch,00eh,0cch,001h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,050h,052h	;83ad   RESTORE460:FORI=1TOSC:READPR$:NEXT
	defb 024h,03ah,083h,000h	;83bd
; Los sitios de siempre y los que se hayan descubierto
	defw 083e0h,360	;83c1   360
	defb 08bh,04bh,030h,0f3h,028h,053h,043h,0eeh,013h,0f6h,053h,043h,0f0h,017h,029h,0dah	;83c5   IFK0*(SC>2ANDSC<6)THENPR$=PR$+"カ
	defb 050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0b6h,000h	;83d5
; Los sitios de siempre y los que se hayan descubierto
	defw 08412h,370	;83e0   370
	defb 08bh,04bh,031h,0f3h,028h,053h,043h,0efh,014h,0f7h,053h,043h,0efh,016h,0f7h,053h	;83e4   IFK1*(SC=3ORSC=5ORSC=6 OR(SC>7ANDSC<13))THENPR$=PR$+"キ
	defb 043h,0efh,017h,020h,0f7h,028h,053h,043h,0eeh,018h,0f6h,053h,043h,0f0h,00fh,00dh	;83f4
	defb 029h,029h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0b7h,000h	;8404
; Los sitios de siempre y los que se hayan descubierto
	defw 0843eh,380	;8412   380
	defb 08bh,04bh,032h,0f3h,028h,053h,043h,0efh,013h,0f7h,053h,043h,0efh,014h,020h,0f7h	;8416   IFK2*(SC=2ORSC=3 OR(SC>4ANDSC<8))THENPR$=PR$+"ク
	defb 028h,053h,043h,0eeh,015h,0f6h,053h,043h,0f0h,019h,029h,029h,0dah,050h,052h,024h	;8426
	defb 0efh,050h,052h,024h,0f1h,022h,0b8h,000h	;8436
; Los sitios de siempre y los que se hayan descubierto
	defw 0845eh,390	;843e   390
	defb 08bh,04bh,034h,0f3h,028h,053h,043h,0eeh,018h,0f6h,053h,043h,0f0h,00fh,00bh,029h	;8442   IFK4*(SC>7ANDSC<11)THENPR$=PR$+"サ
	defb 0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0bbh,000h	;8452
; Los sitios de siempre y los que se hayan descubierto
	defw 0848bh,400	;845e   400
	defb 08bh,04bh,033h,0f3h,028h,053h,043h,0efh,014h,0f7h,053h,043h,0efh,015h,020h,0f7h	;8462   IFK3*(SC=3ORSC=4 OR(SC>6ANDSC<13))THENPR$=PR$+"シ
	defb 028h,053h,043h,0eeh,017h,0f6h,053h,043h,0f0h,00fh,00dh,029h,029h,0dah,050h,052h	;8472
	defb 024h,0efh,050h,052h,024h,0f1h,022h,0bch,000h	;8482
; El elegido. El doce, Notsuke, es el trece
	defw 08499h,410	;848b   410
	defb 08dh,00eh,024h,009h,03ah,08bh,043h,0dah,08eh,000h	;848f   GOSUB2340:IFCTHENRETURN
; El elegido. El doce, Notsuke, es el trece
	defw 084c5h,420	;8499   420
	defb 04dh,056h,0efh,0ffh,095h,028h,0ffh,083h,028h,050h,052h,024h,02ch,0ffh,094h,028h	;849d   MV=ASC(MID$(PR$,VAL(I$),1))-176:IFMV=12THENMV=13
	defb 049h,024h,029h,02ch,012h,029h,029h,0f2h,00fh,0b0h,03ah,08bh,04dh,056h,0efh,00fh	;84ad
	defb 00ch,0dah,04dh,056h,0efh,00fh,00dh,000h	;84bd
; De los demas se sale sin mas
	defw 084d8h,430	;84c5   430
	defb 08bh,053h,043h,0f0h,0eeh,01ah,0f7h,04dh,049h,0f0h,0eeh,011h,0dah,08eh,000h	;84c9   IFSC<>9ORMI<>0THENRETURN
; Al irse del lago, Makiko le llama... y se queda en nada
	defw 08505h,440	;84d8   440
	defb 041h,0efh,0ddh,028h,00fh,080h,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch	;84dc   A=USR(128):U$=USR1("|"):A=USR(129):FOR U=0 TO 3000:NEXT
	defb 022h,029h,03ah,041h,0efh,0ddh,028h,00fh,081h,029h,03ah,082h,020h,055h,0efh,011h	;84ec
	defb 020h,0d9h,020h,01ch,0b8h,00bh,03ah,083h,000h	;84fc
; Al irse del lago, Makiko le llama... y se queda en nada
	defw 0854ch,450	;8505   450
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh	;8509   U$=USR1("|"):A=USR(130):U$=USR1("|"):A=USR(131):FORI=0TO800:NEXT:U$=USR1("|"):MI=1:RETURN
	defb 082h,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh	;8519
	defb 0ddh,028h,00fh,083h,029h,03ah,082h,049h,0efh,011h,0d9h,01ch,020h,003h,03ah,083h	;8529
	defb 03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,04dh,049h,0efh,012h	;8539
	defb 03ah,08eh,000h	;8549
; Que sitios se ofrecen desde cada uno
	defw 0857dh,460	;854c   460
	defb 084h,020h,0b2h,02ch,0b1h,0b3h,02ch,0b2h,0b4h,0b5h,02ch,0b2h,0b3h,02ch,0b3h,0b4h	;8550   DATA イ,アウ,イエオ,イウ,ウエ,イウオ,ウ,ウケコ,ウクコ,ウクケ,ウクケコ,ウクケコ
	defb 02ch,0b2h,0b3h,0b5h,02ch,0b3h,02ch,0b3h,0b9h,0bah,02ch,0b3h,0b8h,0bah,02ch,0b3h	;8560
	defb 0b8h,0b9h,02ch,0b3h,0b8h,0b9h,0bah,02ch,0b3h,0b8h,0b9h,0bah,000h	;8570

; ===== REGISTRAR =====

registrar:
; Las cosas de cada sitio y el mensaje de la primera. En el lago, ademas, Makiko
	defw 085aeh,470	;857d   470
	defb 08ch,00eh,0d0h,002h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,050h,052h	;8581   RESTORE720:FORI=1TOSC:READPR$,BA:NEXT:IFSC=9ANDMI=0THENPR$=PR$+"て
	defb 024h,02ch,042h,041h,03ah,083h,03ah,08bh,053h,043h,0efh,01ah,0f6h,04dh,049h,0efh	;8591
	defb 011h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0e3h,000h	;85a1
; En Shiretoko Goko: el cadaver, la causa y la ropa; al ver la causa aparece la media
	defw 085bdh,480	;85ae   480
	defb 08bh,053h,043h,0f0h,0eeh,012h,0dah,00eh,012h,002h,000h	;85b2   IFSC<>1THEN530
; En Shiretoko Goko: el cadaver, la causa y la ropa; al ver la causa aparece la media
	defw 085d0h,490	;85bd   490
	defb 08bh,053h,031h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0c1h,000h	;85c1   IFS1THENPR$=PR$+"チ
; En Shiretoko Goko: el cadaver, la causa y la ropa; al ver la causa aparece la media
	defw 085deh,500	;85d0   500
	defb 08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;85d4   GOSUB2130:IFCTHENRETURN
; En Shiretoko Goko: el cadaver, la causa y la ropa; al ver la causa aparece la media
	defw 085f5h,510	;85de   510
	defb 041h,0efh,0ddh,028h,046h,0f1h,012h,029h,03ah,08bh,046h,0f0h,014h,0dah,053h,031h	;85e2   A=USR(F+1):IFF<3THENS1=1
	defb 0efh,012h,000h	;85f2
; Ya
	defw 085fbh,520	;85f5   520
	defb 08eh,000h	;85f9   RETURN
; En la pension Kagaya: el registro de huespedes lleva una direccion falsa de Hakodate
	defw 0860ah,530	;85fb   530
	defb 08bh,053h,043h,0f0h,0eeh,017h,0dah,00eh,044h,002h,000h	;85ff   IFSC<>6THEN580
; En la pension Kagaya: el registro de huespedes lleva una direccion falsa de Hakodate
	defw 0861dh,540	;860a   540
	defb 08bh,059h,054h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0ddh,000h	;860e   IFYTTHENPR$=PR$+"ン
; En la pension Kagaya: el registro de huespedes lleva una direccion falsa de Hakodate
	defw 0862bh,550	;861d   550
	defb 08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;8621   GOSUB2130:IFCTHENRETURN
; En la pension Kagaya: el registro de huespedes lleva una direccion falsa de Hakodate
	defw 08639h,560	;862b   560
	defb 08bh,046h,0efh,014h,0dah,04bh,031h,0efh,012h,000h	;862f   IFF=3THENK1=1
; En la pension Kagaya: el registro de huespedes lleva una direccion falsa de Hakodate
	defw 08649h,570	;8639   570
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,057h,029h,03ah,08eh,000h	;863d   A=USR(F+87):RETURN
; En el lago Kussharo
	defw 08659h,580	;8649   580
	defb 08bh,053h,043h,0f0h,0eeh,00fh,00ah,0dah,00eh,08ah,002h,000h	;864d   IFSC<>10THEN650
; En el lago Kussharo
	defw 08667h,590	;8659   590
	defb 08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;865d   GOSUB2130:IFCTHENRETURN
; En el lago Kussharo
	defw 08672h,600	;8667   600
	defb 08bh,046h,0efh,012h,0dah,08eh,000h	;866b   IFF=1THENRETURN
; El cartel de los marigoke, el musgo redondo que flota en la orilla, escrito encima del dibujo. Es la pista que resuelve un crimen
	defw 0869eh,610	;8672   610
	defb 055h,0efh,0ddh,013h,028h,00ch,05ah,0dah,029h,03ah,0bdh,012h,03ah,0c2h,028h,00fh	;8676   U=USR2(&HDA5A):COLOR1:PSET(44,36),15:PRINT#1,"- マリゴケ -
	defb 02ch,02ch,00fh,024h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch,022h,02dh,020h	;8686
	defb 0cfh,0d8h,0bah,0deh,0b9h,020h,02dh,000h	;8696
; El cartel de los marigoke, el musgo redondo que flota en la orilla, escrito encima del dibujo. Es la pista que resuelve un crimen
	defw 086dfh,620	;869e   620
	defb 0c2h,028h,00fh,020h,02ch,00fh,030h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch	;86a2   PSET(32,48),15:PRINT#1," なみうちぎわを ちゅ":PSET(32,56),15:PRINT#1,"ういしてみましょう.ちゃ
	defb 022h,020h,0e5h,0f0h,093h,0e1h,097h,0deh,0fch,086h,020h,0e1h,08dh,022h,03ah,0c2h	;86b2
	defb 028h,00fh,020h,02ch,00fh,038h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch,022h	;86c2
	defb 093h,092h,09ch,0e3h,0f0h,0efh,09ch,08eh,093h,02eh,0e1h,08ch,000h	;86d2
; El cartel de los marigoke, el musgo redondo que flota en la orilla, escrito encima del dibujo. Es la pista que resuelve un crimen
	defw 08741h,630	;86df   630
	defb 0c2h,028h,00fh,020h,02ch,00fh,040h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch	;86e3   PSET(32,64),15:PRINT#1,"いろの まるいコケ が":PSET(32,72),15:PRINT#1,"ただよっていること が":PSET(32,80),15:PRINT#1,"あります.これを マリゴ
	defb 022h,092h,0fbh,0e9h,020h,0efh,0f9h,092h,0bah,0b9h,020h,096h,0deh,022h,03ah,0c2h	;86f3
	defb 028h,00fh,020h,02ch,00fh,048h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch,022h	;8703
	defb 0e0h,0e0h,0deh,0f6h,08fh,0e3h,092h,0f9h,09ah,0e4h,020h,096h,0deh,022h,03ah,0c2h	;8713
	defb 028h,00fh,020h,02ch,00fh,050h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch,022h	;8723
	defb 091h,0f8h,0efh,09dh,02eh,09ah,0fah,086h,020h,0cfh,0d8h,0bah,0deh,000h	;8733
; El cartel de los marigoke, el musgo redondo que flota en la orilla, escrito encima del dibujo. Es la pista que resuelve un crimen
	defw 08777h,640	;8741   640
	defb 0c2h,028h,00fh,020h,02ch,00fh,058h,029h,03ah,091h,023h,012h,02ch,022h,0b9h,0e4h	;8745   PSET(32,88):PRINT#1,"ケと いいます.":COLOR15:KM=1:GOSUB 2950:U=USR2(PA):RETURN
	defb 020h,092h,092h,0efh,09dh,02eh,022h,03ah,0bdh,00fh,00fh,03ah,04bh,04dh,0efh,012h	;8755
	defb 03ah,08dh,020h,00eh,086h,00bh,03ah,055h,0efh,0ddh,013h,028h,050h,041h,029h,03ah	;8765
	defb 08eh,000h	;8775
; En la posada Marimoya
	defw 0878eh,650	;8777   650
	defb 08bh,053h,043h,0f0h,0eeh,00fh,00bh,0f6h,053h,043h,0f0h,0eeh,00fh,00ch,0dah,00eh	;877b   IFSC<>11ANDSC<>12THEN680
	defb 0a8h,002h,000h	;878b
; En la posada Marimoya
	defw 087a4h,660	;878e   660
	defb 08dh,00eh,052h,008h,03ah,08bh,043h,0efh,011h,0dah,041h,0efh,0ddh,028h,00fh,059h	;8792   GOSUB2130:IFC=0THENA=USR(89)
	defb 029h,000h	;87a2
; Ya
	defw 087aah,670	;87a4   670
	defb 08eh,000h	;87a8   RETURN
; En los demas, la rutina comun
	defw 087bah,680	;87aa   680
	defb 08bh,053h,043h,0f0h,0eeh,00fh,00dh,0dah,00eh,052h,008h,000h	;87ae   IFSC<>13THEN2130
; EN TODOWARA: cuando se han probado ocho verbos distintos, el cuerpo se mueve: no estaba muerta. Y al hospital
	defw 087d6h,690	;87ba   690
	defb 059h,0efh,011h,03ah,082h,049h,0efh,012h,0d9h,00fh,00ah,03ah,08bh,046h,028h,049h	;87be   Y=0:FORI=1TO10:IFF(I)THENY=Y+1
	defb 029h,0dah,059h,0efh,059h,0f1h,012h,000h	;87ce
; EN TODOWARA: cuando se han probado ocho verbos distintos, el cuerpo se mueve: no estaba muerta. Y al hospital
	defw 087f9h,700	;87d6   700
	defb 083h,03ah,08bh,059h,0efh,019h,0dah,04dh,056h,0efh,00fh,00eh,03ah,041h,0efh,0ddh	;87da   NEXT:IFY=8THENMV=14:A=USR(161):GOSUB2950:GOTO320
	defb 028h,00fh,0a1h,029h,03ah,08dh,00eh,086h,00bh,03ah,089h,00eh,040h,001h,000h	;87ea
; EN TODOWARA: cuando se han probado ocho verbos distintos, el cuerpo se mueve: no estaba muerta. Y al hospital
	defw 08802h,710	;87f9   710
	defb 089h,00eh,052h,008h,000h	;87fd   GOTO2130
; Las cosas y los mensajes
	defw 0883ch,720	;8802   720
	defb 084h,0beh,0bfh,0c0h,02ch,030h,02ch,0c6h,0c7h,02ch,032h,033h,02ch,0d1h,0b5h,02ch	;8806   DATAセソタ,0,ニヌ,23,ムオ,41,ヤユ,52,モリ,68,ワナ,0,ム,89,ちつ,171,ち,119
	defb 034h,031h,02ch,0d4h,0d5h,02ch,035h,032h,02ch,0d3h,0d8h,02ch,036h,038h,02ch,0dch	;8816
	defb 0c5h,02ch,030h,02ch,0d1h,02ch,038h,039h,02ch,0e1h,0e2h,02ch,031h,037h,031h,02ch	;8826
	defb 0e1h,02ch,031h,031h,039h,000h	;8836
; Las cosas y los mensajes
	defw 08858h,730	;883c   730
	defb 084h,0e1h,0e4h,02ch,031h,033h,034h,02ch,0c5h,0deh,02ch,030h,02ch,0c5h,0deh,02ch	;8840   DATAちと,134,ナ゛,0,ナ゛,0,セ,157
	defb 030h,02ch,0beh,02ch,031h,035h,037h,000h	;8850

; ===== BUSCAR =====

buscar:
; En Goko y en el aparcamiento va aparte
	defw 0886eh,740	;8858   740
	defb 08bh,053h,043h,0f0h,014h,0dah,095h,053h,043h,089h,00eh,070h,003h,02ch,00eh,07ah	;885c   IFSC<3THENONSCGOTO880,890
	defb 003h,000h	;886c
; La mujer del pelo largo, el coche y lo que haya en cada sitio
	defw 0887fh,750	;886e   750
	defb 042h,041h,0efh,011h,03ah,050h,052h,024h,0efh,022h,0d2h,0c8h,000h	;8872   BA=0:PR$="メネ
; La mujer del pelo largo, el coche y lo que haya en cada sitio
	defw 08894h,760	;887f   760
	defb 08bh,053h,043h,0efh,016h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0d9h	;8883   IFSC=5THENPR$=PR$+"ル
	defb 000h	;8893
; La mujer del pelo largo, el coche y lo que haya en cada sitio
	defw 088a9h,770	;8894   770
	defb 08bh,053h,043h,0efh,018h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0e0h	;8898   IFSC=7THENPR$=PR$+"た
	defb 000h	;88a8
; La mujer del pelo largo, el coche y lo que haya en cada sitio
	defw 088bch,780	;88a9   780
	defb 08bh,04bh,035h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0bbh,000h	;88ad   IFK5THENPR$=PR$+"サ
; La mujer del pelo largo, el coche y lo que haya en cada sitio
	defw 088cah,790	;88bc   790
	defb 08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;88c0   GOSUB2130:IFCTHENRETURN
; Lo que contesta. En Hakodate, la calle del registro no existe
	defw 088e0h,800	;88ca   800
	defb 08bh,04dh,024h,0efh,022h,0c8h,022h,0dah,041h,0efh,0ddh,028h,00fh,02ch,029h,03ah	;88ce   IFM$="ネ"THENA=USR(44):RETURN
	defb 08eh,000h	;88de
; Lo que contesta. En Hakodate, la calle del registro no existe
	defw 088f1h,810	;88e0   810
	defb 08bh,04dh,024h,0f0h,0eeh,022h,0d2h,022h,0dah,00eh,048h,003h,000h	;88e4   IFM$<>"メ"THEN840
; Lo que contesta. En Hakodate, la calle del registro no existe
	defw 08903h,820	;88f1   820
	defb 08bh,04bh,032h,0dah,041h,0efh,0ddh,028h,00fh,02bh,029h,03ah,08eh,000h	;88f5   IFK2THENA=USR(43):RETURN
; Lo que contesta. En Hakodate, la calle del registro no existe
	defw 08911h,830	;8903   830
	defb 041h,0efh,0ddh,028h,00fh,02dh,029h,03ah,08eh,000h	;8907   A=USR(45):RETURN
; Lo que contesta. En Hakodate, la calle del registro no existe
	defw 08927h,840	;8911   840
	defb 08bh,04dh,024h,0efh,022h,0d9h,022h,0dah,041h,0efh,0ddh,028h,00fh,046h,029h,03ah	;8915   IFM$="ル"THENA=USR(70):RETURN
	defb 08eh,000h	;8925
; Lo que contesta. En Hakodate, la calle del registro no existe
	defw 08942h,850	;8927   850
	defb 08bh,04dh,024h,0efh,022h,0e0h,022h,0dah,041h,0efh,0ddh,028h,00fh,06ch,029h,03ah	;892b   IFM$="た"THENA=USR(108):UK=1:RETURN
	defb 055h,04bh,0efh,012h,03ah,08eh,000h	;893b
; La posada Marimoya: se encuentra en el lago Akan
	defw 08962h,860	;8942   860
	defb 08bh,04dh,024h,0efh,022h,0bbh,022h,0f6h,053h,043h,0efh,019h,0dah,041h,0efh,0ddh	;8946   IFM$="サ"ANDSC=8THENA=USR(113):K4=1:RETURN
	defb 028h,00fh,071h,029h,03ah,04bh,034h,0efh,012h,03ah,08eh,000h	;8956
; La posada Marimoya: se encuentra en el lago Akan
	defw 08970h,870	;8962   870
	defb 041h,0efh,0ddh,028h,00fh,079h,029h,03ah,08eh,000h	;8966   A=USR(121):RETURN
; En Goko y en el aparcamiento
	defw 08987h,880	;8970   880
	defb 050h,052h,024h,0efh,022h,0c2h,0c3h,022h,03ah,042h,041h,0efh,017h,03ah,089h,00eh	;8974   PR$="ツテ":BA=6:GOTO2130
	defb 052h,008h,000h	;8984
; En Goko y en el aparcamiento
	defw 089a0h,890	;8987   890
	defb 050h,052h,024h,0efh,022h,0c8h,0c2h,0c3h,022h,03ah,042h,041h,0efh,00fh,019h,03ah	;898b   PR$="ネツテ":BA=25:GOTO2130
	defb 089h,00eh,052h,008h,000h	;899b

; ===== SONDEAR =====

sondear:
; En el lago, si Makiko ya se ha ido, no hay nadie
	defw 089b7h,900	;89a0   900
	defb 08bh,053h,043h,0efh,01ah,0f6h,04dh,049h,0dah,041h,0efh,0ddh,028h,00fh,084h,029h	;89a4   IFSC=9ANDMITHENA=USR(132):RETURN
	defb 03ah,08eh,000h	;89b4
; Un mensaje por sitio
	defw 089d6h,910	;89b7   910
	defb 08ch,00eh,098h,003h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,041h,03ah	;89bb   RESTORE920:FORI=1TOSC:READA:NEXT:A=USR(A):RETURN
	defb 083h,03ah,041h,0efh,0ddh,028h,041h,029h,03ah,08eh,000h	;89cb
; Un mensaje por sitio
	defw 08a05h,920	;89d6   920
	defb 084h,038h,02ch,032h,038h,02ch,034h,036h,02ch,032h,038h,02ch,032h,038h,02ch,032h	;89da   DATA8,28,46,28,28,28,109,114,28,136,28,28,136
	defb 038h,02ch,031h,030h,039h,02ch,031h,031h,034h,02ch,032h,038h,02ch,031h,033h,036h	;89ea
	defb 02ch,032h,038h,02ch,032h,038h,02ch,031h,033h,036h,000h	;89fa

; ===== PREGUNTAR =====

preguntar:
; Segun donde este
	defw 08a45h,930	;8a05   930
	defb 095h,053h,043h,089h,00eh,0ach,003h,02ch,00eh,0b6h,003h,02ch,00eh,0deh,003h,02ch	;8a09   ONSCGOTO940,950,990,1000,1050,1100,1140,1160,1170,1200,1210,1220,1200,1270
	defb 00eh,0e8h,003h,02ch,00eh,01ah,004h,02ch,00eh,04ch,004h,02ch,00eh,074h,004h,02ch	;8a19
	defb 00eh,088h,004h,02ch,00eh,092h,004h,02ch,00eh,0b0h,004h,02ch,00eh,0bah,004h,02ch	;8a29
	defb 00eh,0c4h,004h,02ch,00eh,0b0h,004h,02ch,00eh,0f6h,004h,000h	;8a39
; No hay a quien
	defw 08a52h,940	;8a45   940
	defb 041h,0efh,0ddh,028h,01ah,029h,03ah,08eh,000h	;8a49   A=USR(9):RETURN
; A la del puesto: si ya ha reconocido al muerto, habla de la pareja y de donde venian
	defw 08a6bh,950	;8a52   950
	defb 050h,052h,024h,0efh,022h,0c9h,0cah,022h,03ah,08bh,04dh,031h,0dah,050h,052h,024h	;8a56   PR$="ノハ":IFM1THENPR$="ハヒ
	defb 0efh,022h,0cah,0cbh,000h	;8a66
; A la del puesto: si ya ha reconocido al muerto, habla de la pareja y de donde venian
	defw 08a7eh,960	;8a6b   960
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;8a6f   BA=0:GOSUB2130:IFCTHENRETURN
; A la del puesto: si ya ha reconocido al muerto, habla de la pareja y de donde venian
	defw 08aa1h,970	;8a7e   970
	defb 08bh,04dh,031h,0dah,041h,0efh,0ddh,028h,046h,0f1h,00fh,01dh,029h,03ah,08bh,046h	;8a82   IFM1THENA=USR(F+29):IFF=2THENK2=1:RETURN ELSE RETURN
	defb 0efh,013h,0dah,04bh,032h,0efh,012h,03ah,08eh,020h,03ah,0a1h,020h,08eh,000h	;8a92
; A la del puesto: si ya ha reconocido al muerto, habla de la pareja y de donde venian
	defw 08ab1h,980	;8aa1   980
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,01ch,029h,03ah,08eh,000h	;8aa5   A=USR(F+28):RETURN
; Para la gente en general esta SONDEAR
	defw 08af4h,990	;8ab1   990
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,0ech,0e4h,098h,0e3h,092h	;8ab5   U$=USR1("シュン「ふとくていたすうの ひとを あいてにする ばあいは 'ききこみ'と めいれいしてください」"):RETURN
	defb 0e0h,09dh,093h,0e9h,020h,0ebh,0e4h,086h,020h,091h,092h,0e3h,0e6h,09dh,0f9h,020h	;8ac5
	defb 0eah,0deh,091h,092h,0eah,020h,027h,097h,097h,09ah,0f0h,027h,0e4h,020h,0f2h,092h	;8ad5
	defb 0fah,092h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a3h,022h,029h,03ah,08eh,000h	;8ae5
; Al marinero: por el muerto y, luego, por Todowara
	defw 08b0fh,1000	;8af4   1000
	defb 050h,052h,024h,0efh,022h,0d2h,022h,03ah,08bh,04bh,036h,0dah,050h,052h,024h,0efh	;8af8   PR$="メ":IFK6THENPR$=PR$+"ヨ
	defb 050h,052h,024h,0f1h,022h,0d6h,000h	;8b08
; Al marinero: por el muerto y, luego, por Todowara
	defw 08b22h,1010	;8b0f   1010
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;8b13   BA=0:GOSUB2130:IFCTHENRETURN
; Al marinero: por el muerto y, luego, por Todowara
	defw 08b3ah,1020	;8b22   1020
	defb 08bh,046h,0efh,013h,0dah,041h,0efh,0ddh,028h,00fh,038h,029h,03ah,04bh,033h,0efh	;8b26   IFF=2THENA=USR(56):K3=1:RETURN
	defb 012h,03ah,08eh,000h	;8b36
; Al marinero: por el muerto y, luego, por Todowara
	defw 08b51h,1030	;8b3a   1030
	defb 08bh,04dh,032h,0dah,041h,0efh,0ddh,028h,00fh,037h,029h,03ah,04bh,036h,0efh,012h	;8b3e   IFM2THENA=USR(55):K6=1:RETURN
	defb 03ah,08eh,000h	;8b4e
; Al marinero: por el muerto y, luego, por Todowara
	defw 08b5fh,1040	;8b51   1040
	defb 041h,0efh,0ddh,028h,00fh,036h,029h,03ah,08eh,000h	;8b55   A=USR(54):RETURN
; Al de la tienda de recuerdos: les llevo un oso de madera a la pension Kagaya
	defw 08b7ah,1050	;8b5f   1050
	defb 050h,052h,024h,0efh,022h,0d2h,022h,03ah,08bh,04bh,037h,0dah,050h,052h,024h,0efh	;8b63   PR$="メ":IFK7THENPR$=PR$+"レ
	defb 050h,052h,024h,0f1h,022h,0dah,000h	;8b73
; Al de la tienda de recuerdos: les llevo un oso de madera a la pension Kagaya
	defw 08b8dh,1060	;8b7a   1060
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;8b7e   BA=0:GOSUB2130:IFCTHENRETURN
; Al de la tienda de recuerdos: les llevo un oso de madera a la pension Kagaya
	defw 08ba5h,1070	;8b8d   1070
	defb 08bh,046h,0efh,013h,0dah,041h,0efh,0ddh,028h,00fh,049h,029h,03ah,04bh,030h,0efh	;8b91   IFF=2THENA=USR(73):K0=1:RETURN
	defb 012h,03ah,08eh,000h	;8ba1
; Al de la tienda de recuerdos: les llevo un oso de madera a la pension Kagaya
	defw 08bbch,1080	;8ba5   1080
	defb 08bh,04dh,033h,0dah,041h,0efh,0ddh,028h,00fh,048h,029h,03ah,04bh,037h,0efh,012h	;8ba9   IFM3THENA=USR(72):K7=1:RETURN
	defb 03ah,08eh,000h	;8bb9
; Al de la tienda de recuerdos: les llevo un oso de madera a la pension Kagaya
	defw 08bcah,1090	;8bbc   1090
	defb 041h,0efh,0ddh,028h,00fh,047h,029h,03ah,08eh,000h	;8bc0   A=USR(71):RETURN
; A la duena de la Kagaya: saca el registro
	defw 08be5h,1100	;8bca   1100
	defb 050h,052h,024h,0efh,022h,0d2h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,052h	;8bce   PR$="メ":BA=0:GOSUB2130:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;8bde
; A la duena de la Kagaya: saca el registro
	defw 08c17h,1110	;8be5   1110
	defb 08bh,059h,054h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,095h,096h,0f0h,0a2h,09bh	;8be9   IFYTTHENU$=USR1("おかみ「さあ..どういうひとだったかと きかれても..」"):RETURN
	defb 091h,02eh,02eh,0e4h,0deh,093h,092h,093h,0ebh,0e4h,0e0h,0deh,08fh,0e0h,096h,0e4h	;8bf9
	defb 020h,097h,096h,0fah,0e3h,0f3h,02eh,02eh,0a3h,022h,029h,03ah,08eh,000h	;8c09
; A la duena de la Kagaya: saca el registro
	defw 08c2eh,1120	;8c17   1120
	defb 08bh,04dh,034h,0dah,041h,0efh,0ddh,028h,00fh,05ch,029h,03ah,059h,054h,0efh,012h	;8c1b   IFM4THENA=USR(92):YT=1:RETURN
	defb 03ah,08eh,000h	;8c2b
; A la duena de la Kagaya: saca el registro
	defw 08c3ch,1130	;8c2e   1130
	defb 041h,0efh,0ddh,028h,00fh,05bh,029h,03ah,08eh,000h	;8c32   A=USR(91):RETURN
; En Hakodate, por el barrio de Hotaru
	defw 08c57h,1140	;8c3c   1140
	defb 050h,052h,024h,0efh,022h,0e0h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,052h	;8c40   PR$="た":BA=0:GOSUB2130:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;8c50
; En Hakodate, por el barrio de Hotaru
	defw 08c6ah,1150	;8c57   1150
	defb 041h,0efh,0ddh,028h,00fh,06ch,029h,03ah,055h,04bh,0efh,012h,03ah,08eh,000h	;8c5b   A=USR(108):UK=1:RETURN
; Al fotografo del lago Akan
	defw 08c81h,1160	;8c6a   1160
	defb 050h,052h,024h,0efh,022h,0d2h,022h,03ah,042h,041h,0efh,00fh,073h,03ah,089h,00eh	;8c6e   PR$="メ":BA=115:GOTO2130
	defb 052h,008h,000h	;8c7e
; A Makiko: Shun se pone nervioso
	defw 08c8dh,1170	;8c81   1170
	defb 08bh,04dh,049h,0dah,00eh,084h,003h,000h	;8c85   IFMITHEN900
; A Makiko: Shun se pone nervioso
	defw 08ca8h,1180	;8c8d   1180
	defb 050h,052h,024h,0efh,022h,0d2h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,052h	;8c91   PR$="メ":BA=0:GOSUB2130:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;8ca1
; A Makiko: Shun se pone nervioso
	defw 08ccbh,1190	;8ca8   1190
	defb 041h,0efh,0ddh,028h,00fh,07ah,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch	;8cac   A=USR(122):U$=USR1("|"):PRINT:A=USR(123):RETURN
	defb 022h,029h,03ah,091h,03ah,041h,0efh,0ddh,028h,00fh,07bh,029h,03ah,08eh,000h	;8cbc
; Emmy contesta cualquier cosa
	defw 08cd9h,1200	;8ccb   1200
	defb 041h,0efh,0ddh,028h,00fh,088h,029h,03ah,08eh,000h	;8ccf   A=USR(136):RETURN
; En la Marimoya, antes
	defw 08cf1h,1210	;8cd9   1210
	defb 050h,052h,024h,0efh,022h,0d2h,0e2h,022h,03ah,042h,041h,0efh,00fh,08ch,03ah,089h	;8cdd   PR$="メつ":BA=140:GOTO2130
	defb 00eh,052h,008h,000h	;8ced
; Y despues: el fotografo ha dejado la foto de la mujer. Es la foto B
	defw 08d0dh,1220	;8cf1   1220
	defb 050h,052h,024h,0efh,022h,0d2h,0e2h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;8cf5   PR$="メつ":BA=0:GOSUB2130:IFCTHENRETURN
	defb 052h,008h,03ah,08bh,043h,0dah,08eh,000h	;8d05
; Y despues: el fotografo ha dejado la foto de la mujer. Es la foto B
	defw 08d20h,1230	;8d0d   1230
	defb 08bh,046h,0efh,013h,0dah,041h,0efh,0ddh,028h,00fh,08dh,029h,03ah,08eh,000h	;8d11   IFF=2THENA=USR(141):RETURN
; Y despues: el fotografo ha dejado la foto de la mujer. Es la foto B
	defw 08d2ch,1240	;8d20   1240
	defb 08bh,050h,032h,0dah,00eh,0ech,004h,000h	;8d24   IFP2THEN1260
; Y despues: el fotografo ha dejado la foto de la mujer. Es la foto B
	defw 08d59h,1250	;8d2c   1250
	defb 041h,0efh,0ddh,028h,00fh,093h,029h,03ah,08dh,00eh,086h,00bh,03ah,041h,0efh,0ddh	;8d30   A=USR(147):GOSUB2950:A=USR(148):GOSUB2950:A=USR(149):P2=1:RETURN
	defb 028h,00fh,094h,029h,03ah,08dh,00eh,086h,00bh,03ah,041h,0efh,0ddh,028h,00fh,095h	;8d40
	defb 029h,03ah,050h,032h,0efh,012h,03ah,08eh,000h	;8d50
; Y despues: el fotografo ha dejado la foto de la mujer. Es la foto B
	defw 08da0h,1260	;8d59   1260
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0eah,0deh,0fdh,0e4h,093h,0a2h,099h,092h,09ch	;8d5d   U$=USR1("ばんとう「けいじさんに しゃしん わたしたでしょ? あれ いじょうのことは わたしも わかりませんよ」"):RETURN
	defb 0deh,09bh,0fdh,0e6h,020h,09ch,08ch,09ch,0fdh,020h,0fch,0e0h,09ch,0e0h,0e3h,0deh	;8d6d
	defb 09ch,08eh,03fh,020h,091h,0fah,020h,092h,09ch,0deh,08eh,093h,0e9h,09ah,0e4h,0eah	;8d7d
	defb 020h,0fch,0e0h,09ch,0f3h,020h,0fch,096h,0f8h,0efh,09eh,0fdh,0f6h,0a3h,022h,029h	;8d8d
	defb 03ah,08eh,000h	;8d9d

; ===== EN EL HOSPITAL =====
; Tres preguntas a Tokuko Ono: por que le mato, por que un nombre falso, y los otros tres muertos
	defw 08dd2h,1270	;8da0   1270
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,0e4h,0deh,093h,09ch,0e3h	;8da4   U$=USR1("シュン「どうして ころしたのか?」"):GOSUB2950:A=USR(163):GOSUB2950
	defb 020h,09ah,0fbh,09ch,0e0h,0e9h,096h,03fh,0a3h,022h,029h,03ah,08dh,00eh,086h,00bh	;8db4
	defb 03ah,041h,0efh,0ddh,028h,00fh,0a3h,029h,03ah,08dh,00eh,086h,00bh,000h	;8dc4
; Tres preguntas a Tokuko Ono: por que le mato, por que un nombre falso, y los otros tres muertos
	defw 08e08h,1280	;8dd2   1280
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,0e5h,09eh,0deh,020h,097h	;8dd6   U$=USR1("シュン「なぜ ぎめいを つかったのか?」"):GOSUB2950:A=USR(164):GOSUB2950
	defb 0deh,0f2h,092h,086h,020h,0e2h,096h,08fh,0e0h,0e9h,096h,03fh,0a3h,022h,029h,03ah	;8de6
	defb 08dh,00eh,086h,00bh,03ah,041h,0efh,0ddh,028h,00fh,0a4h,029h,03ah,08dh,00eh,086h	;8df6
	defb 00bh,000h	;8e06
; Tres preguntas a Tokuko Ono: por que le mato, por que un nombre falso, y los otros tres muertos
	defw 08e43h,1290	;8e08   1290
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,0efh,09dh,0e0h,0deh,0a4h	;8e0c   U$=USR1("シュン「ますだ、いいじま、しらき まで なぜ ころした?"):GOSUB2950:A=USR(165)
	defb 092h,092h,09ch,0deh,0efh,0a4h,09ch,0f7h,097h,020h,0efh,0e3h,0deh,020h,0e5h,09eh	;8e1c
	defb 0deh,020h,09ah,0fbh,09ch,0e0h,03fh,022h,029h,03ah,08dh,00eh,086h,00bh,03ah,041h	;8e2c
	defb 0efh,0ddh,028h,00fh,0a5h,029h,000h	;8e3c
; Fuera de la habitacion, Shun repasa el caso
	defw 08e56h,1300	;8e43   1300
	defb 08dh,00eh,086h,00bh,03ah,055h,0efh,0ddh,013h,028h,00ch,006h,0dfh,029h,000h	;8e47   GOSUB2950:U=USR2(&HDF06)
; Fuera de la habitacion, Shun repasa el caso
	defw 08e71h,1310	;8e56   1310
	defb 082h,049h,0efh,00fh,0a6h,0d9h,00fh,0aah,03ah,041h,0efh,0ddh,028h,049h,029h,03ah	;8e5a   FORI=166TO170:A=USR(I):GOSUB2950:NEXT
	defb 08dh,00eh,086h,00bh,03ah,083h,000h	;8e6a
; La contrasena de la escena 4, disimulada, y un reto: podra con el culpable?
	defw 08e87h,1320	;8e71   1320
	defb 0c5h,012h,03ah,0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,03ah,0a0h,020h,00fh	;8e75   SCREEN1:COLOR15,1,1:CLS:WIDTH 32
	defb 020h,000h	;8e85
; La contrasena de la escena 4, disimulada, y un reto: podra con el culpable?
	defw 08eadh,1330	;8e87   1330
	defb 0d8h,016h,02ch,016h,03ah,091h,022h,05bh,050h,041h,053h,053h,057h,04fh,052h,044h	;8e8b   LOCATE5,5:PRINT"[PASSWORD = ";:A$="し♠<ぇっくう
	defb 020h,03dh,020h,022h,03bh,03ah,041h,024h,0efh,022h,09ch,080h,03ch,08ah,08fh,098h	;8e9b
	defb 093h,000h	;8eab
; La contrasena de la escena 4, disimulada, y un reto: podra con el culpable?
	defw 08ed2h,1340	;8ead   1340
	defb 082h,049h,0efh,012h,0d9h,018h,03ah,091h,0ffh,096h,028h,0ffh,095h,028h,0ffh,083h	;8eb1   FORI=1TO7:PRINTCHR$(ASC(MID$(A$,I,1))+96);:NEXT
	defb 028h,041h,024h,02ch,049h,02ch,012h,029h,029h,0f1h,00fh,060h,029h,03bh,03ah,083h	;8ec1
	defb 000h	;8ed1
; La contrasena de la escena 4, disimulada, y un reto: podra con el culpable?
	defw 08efdh,1350	;8ed2   1350
	defb 091h,022h,05dh,022h,03ah,091h,03ah,091h,022h,020h,020h,097h,0f0h,0eah,020h,0eah	;8ed6   PRINT"]":PRINT:PRINT"  きみは はんにんを つきとめることが できるか!?
	defb 0fdh,0e6h,0fdh,086h,020h,0e2h,097h,0e4h,0f2h,0f9h,09ah,0e4h,096h,0deh,020h,0e3h	;8ee6
	defb 0deh,097h,0f9h,096h,021h,03fh,000h	;8ef6
; Y aqui se queda
	defw 08f06h,1360	;8efd   1360
	defb 089h,00eh,050h,005h,000h	;8f01   GOTO1360

; ===== COGER =====

coger:
; Sin camara no hay fotos
	defw 08f1ah,1370	;8f06   1370
	defb 08bh,053h,043h,0f0h,018h,0f6h,053h,043h,0f0h,0eeh,014h,0dah,00eh,078h,005h,000h	;8f0a   IFSC<7ANDSC<>3THEN1400
; Sin camara no hay fotos
	defw 08f2ch,1380	;8f1a   1380
	defb 08bh,043h,042h,0dah,041h,0efh,0ddh,028h,00fh,06eh,029h,03ah,08eh,000h	;8f1e   IFCBTHENA=USR(110):RETURN
; El estado de la gente, el mar de Ojotsk, el catalejo de cien yenes y la fiesta de Monbetsu
	defw 08f3ah,1390	;8f2c   1390
	defb 041h,0efh,0ddh,028h,00fh,02fh,029h,03ah,08eh,000h	;8f30   A=USR(47):RETURN
; Segun donde este
	defw 08f50h,1400	;8f3a   1400
	defb 095h,053h,043h,089h,00eh,082h,005h,02ch,02ch,02ch,00eh,0beh,005h,02ch,00eh,0dch	;8f3e   ONSCGOTO1410,,,1470,1500
	defb 005h,000h	;8f4e
; En Goko: la foto A, del muerto; la media, no
	defw 08f6bh,1410	;8f50   1410
	defb 050h,052h,024h,0efh,022h,0c4h,022h,03ah,08bh,053h,031h,0dah,050h,052h,024h,0efh	;8f54   PR$="ト":IFS1THENPR$=PR$+"チ
	defb 050h,052h,024h,0f1h,022h,0c1h,000h	;8f64
; En Goko: la foto A, del muerto; la media, no
	defw 08f7eh,1420	;8f6b   1420
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;8f6f   BA=0:GOSUB2130:IFCTHENRETURN
; En Goko: la foto A, del muerto; la media, no
	defw 08f91h,1430	;8f7e   1430
	defb 08bh,046h,0efh,013h,0dah,041h,0efh,0ddh,028h,00fh,00bh,029h,03ah,08eh,000h	;8f82   IFF=2THENA=USR(11):RETURN
; En Goko: la foto A, del muerto; la media, no
	defw 08fb2h,1440	;8f91   1440
	defb 08bh,050h,031h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,0f3h	;8f95   IFP1THENU$=USR1("シュン「もう とりました」"):RETURN
	defb 093h,020h,0e4h,0f8h,0efh,09ch,0e0h,0a3h,022h,029h,03ah,08eh,000h	;8fa5
; En Goko: la foto A, del muerto; la media, no
	defw 08fc2h,1450	;8fb2   1450
	defb 08bh,046h,0efh,012h,0f6h,043h,042h,0dah,00eh,064h,005h,000h	;8fb6   IFF=1ANDCBTHEN1380
; En Goko: la foto A, del muerto; la media, no
	defw 08fd5h,1460	;8fc2   1460
	defb 041h,0efh,0ddh,028h,00fh,00ah,029h,03ah,050h,031h,0efh,012h,03ah,08eh,000h	;8fc6   A=USR(10):P1=1:RETURN
; Una foto al marinero: la camara acaba en el suelo y se rompe
	defw 08ff0h,1470	;8fd5   1470
	defb 050h,052h,024h,0efh,022h,0c4h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,052h	;8fd9   PR$="ト":BA=0:GOSUB2130:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;8fe9
; Una foto al marinero: la camara acaba en el suelo y se rompe
	defw 08ffch,1480	;8ff0   1480
	defb 08bh,043h,042h,0dah,00eh,064h,005h,000h	;8ff4   IFCBTHEN1380
; Una foto al marinero: la camara acaba en el suelo y se rompe
	defw 0902fh,1490	;8ffc   1490
	defb 041h,0efh,0ddh,028h,00fh,039h,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch	;9000   A=USR(57):U$=USR1("|"):A=USR(58):GOSUB2950:A=USR(59):CB=1:RETURN
	defb 022h,029h,03ah,041h,0efh,0ddh,028h,00fh,03ah,029h,03ah,08dh,00eh,086h,00bh,03ah	;9010
	defb 041h,0efh,0ddh,028h,00fh,03bh,029h,03ah,043h,042h,0efh,012h,03ah,08eh,000h	;9020
; En la tienda no dejan hacer fotos
	defw 0904bh,1500	;902f   1500
	defb 050h,052h,024h,0efh,022h,0c4h,0dbh,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;9033   PR$="トロ":BA=0:GOSUB2130:IFCTHENRETURN
	defb 052h,008h,03ah,08bh,043h,0dah,08eh,000h	;9043
; En la tienda no dejan hacer fotos
	defw 0905ah,1510	;904b   1510
	defb 095h,046h,089h,00eh,0f0h,005h,02ch,00eh,004h,006h,000h	;904f   ONFGOTO1520,1540
; En la tienda no dejan hacer fotos
	defw 09066h,1520	;905a   1520
	defb 08bh,043h,042h,0dah,00eh,064h,005h,000h	;905e   IFCBTHEN1380
; En la tienda no dejan hacer fotos
	defw 09074h,1530	;9066   1530
	defb 041h,0efh,0ddh,028h,00fh,04ah,029h,03ah,08eh,000h	;906a   A=USR(74):RETURN
; El banderin: 300 yenes
	defw 090a0h,1540	;9074   1540
	defb 08bh,050h,042h,0efh,011h,0dah,041h,0efh,0ddh,028h,00fh,04bh,029h,03ah,055h,024h	;9078   IFPB=0THENA=USR(75):U$=USR1("|"):A=USR(76):PB=1:RETURN
	defb 0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,04ch,029h	;9088
	defb 03ah,050h,042h,0efh,012h,03ah,08eh,000h	;9098
; Y otro, y otro... Shun lleva la cuenta
	defw 090efh,1550	;90a0   1550
	defb 050h,042h,0efh,050h,042h,0f1h,012h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,0bch	;90a4   PB=PB+1:U$=USR1("シュン「また かうんですか? これで"+STR$(PB)+"まいめ ですよ.ボスも かわったひとですね」"):RETURN
	defb 0adh,0ddh,0a2h,0efh,0e0h,020h,096h,093h,0fdh,0e3h,0deh,09dh,096h,03fh,020h,09ah	;90b4
	defb 0fah,0e3h,0deh,022h,0f1h,0ffh,093h,028h,050h,042h,029h,0f1h,022h,0efh,092h,0f2h	;90c4
	defb 020h,0e3h,0deh,09dh,0f6h,02eh,0ceh,0deh,0bdh,0f3h,020h,096h,0fch,08fh,0e0h,0ebh	;90d4
	defb 0e4h,0e3h,0deh,09dh,0e8h,0a3h,022h,029h,03ah,08eh,000h	;90e4

; ===== MIRAR =====

mirar:
; Segun donde este
	defw 09125h,1560	;90ef   1560
	defb 095h,053h,043h,089h,00eh,022h,006h,02ch,00eh,02ch,006h,02ch,00eh,0d6h,001h,02ch	;90f3   ONSCGOTO1570,1580,470,470,1590,470,1610,1610,1620,1660,,,1670
	defb 00eh,0d6h,001h,02ch,00eh,036h,006h,02ch,00eh,0d6h,001h,02ch,00eh,04ah,006h,02ch	;9103
	defb 00eh,04ah,006h,02ch,00eh,054h,006h,02ch,00eh,07ch,006h,02ch,02ch,02ch,00eh,086h	;9113
	defb 006h,000h	;9123
; El cadaver, el puesto, la tienda y el banderin
	defw 0913dh,1570	;9125   1570
	defb 050h,052h,024h,0efh,022h,0beh,0c5h,022h,03ah,042h,041h,0efh,00fh,00ch,03ah,089h	;9129   PR$="セナ":BA=12:GOTO2130
	defb 00eh,052h,008h,000h	;9139
; El cadaver, el puesto, la tienda y el banderin
	defw 09156h,1580	;913d   1580
	defb 050h,052h,024h,0efh,022h,0c6h,0c7h,0c5h,022h,03ah,042h,041h,0efh,00fh,020h,03ah	;9141   PR$="ニヌナ":BA=32:GOTO2130
	defb 089h,00eh,052h,008h,000h	;9151
; El cadaver, el puesto, la tienda y el banderin
	defw 09174h,1590	;9156   1590
	defb 050h,052h,024h,0efh,022h,0d3h,0d8h,022h,03ah,08bh,050h,042h,0eeh,011h,0dah,050h	;915a   PR$="モリ":IFPB>0THENPR$=PR$+"ロ
	defb 052h,024h,0efh,050h,052h,024h,0f1h,022h,0dbh,000h	;916a
; El cadaver, el puesto, la tienda y el banderin
	defw 09183h,1600	;9174   1600
	defb 042h,041h,0efh,00fh,04dh,03ah,089h,00eh,052h,008h,000h	;9178   BA=77:GOTO2130
; Los lagos; el agua, clara como los ojos de Makiko
	defw 09191h,1610	;9183   1610
	defb 041h,0efh,0ddh,028h,00fh,06fh,029h,03ah,08eh,000h	;9187   A=USR(111):RETURN
; Los lagos; el agua, clara como los ojos de Makiko
	defw 0919dh,1620	;9191   1620
	defb 08bh,04dh,049h,0dah,00eh,04ah,006h,000h	;9195   IFMITHEN1610
; Los lagos; el agua, clara como los ojos de Makiko
	defw 091b9h,1630	;919d   1630
	defb 050h,052h,024h,0efh,022h,0e1h,0e3h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;91a1   PR$="ちて":BA=0:GOSUB2130:IFCTHENRETURN
	defb 052h,008h,03ah,08bh,043h,0dah,08eh,000h	;91b1
; Los lagos; el agua, clara como los ojos de Makiko
	defw 091dfh,1640	;91b9   1640
	defb 08bh,046h,0efh,012h,0dah,041h,0efh,0ddh,028h,00fh,07ch,029h,03ah,055h,024h,0efh	;91bd   IFF=1THENA=USR(124):U$=USR1("|"):A=USR(125):RETURN
	defb 0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,07dh,029h,03ah	;91cd
	defb 08eh,000h	;91dd
; Los lagos; el agua, clara como los ojos de Makiko
	defw 091edh,1650	;91df   1650
	defb 041h,0efh,0ddh,028h,00fh,07eh,029h,03ah,08eh,000h	;91e3   A=USR(126):RETURN
; Los lagos; el agua, clara como los ojos de Makiko
	defw 091fbh,1660	;91ed   1660
	defb 041h,0efh,0ddh,028h,00fh,089h,029h,03ah,08eh,000h	;91f1   A=USR(137):RETURN
; Los lagos; el agua, clara como los ojos de Makiko
	defw 09212h,1670	;91fb   1670
	defb 050h,052h,024h,0efh,022h,0beh,022h,03ah,042h,041h,0efh,00fh,09eh,03ah,089h,00eh	;91ff   PR$="セ":BA=158:GOTO2130
	defb 052h,008h,000h	;920f

; ===== ENSENAR =====

ensenar:
; Las fotos que se tengan: Masuda, Iijima, Shiraki, la A y la B
	defw 09234h,1680	;9212   1680
	defb 042h,041h,0efh,011h,03ah,050h,052h,024h,0efh,022h,0cdh,0ceh,0cfh,022h,03ah,08bh	;9216   BA=0:PR$="ヘホマ":IFP1THENPR$=PR$+"ミ
	defb 050h,031h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0d0h,000h	;9226
; Las fotos que se tengan: Masuda, Iijima, Shiraki, la A y la B
	defw 09242h,1690	;9234   1690
	defb 08bh,053h,043h,0efh,01ah,0dah,00eh,04eh,007h,000h	;9238   IFSC=9THEN1870
; Las fotos que se tengan: Masuda, Iijima, Shiraki, la A y la B
	defw 09255h,1700	;9242   1700
	defb 08bh,050h,032h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0d7h,000h	;9246   IFP2THENPR$=PR$+"ラ
; Las fotos que se tengan: Masuda, Iijima, Shiraki, la A y la B
	defw 0926eh,1710	;9255   1710
	defb 08bh,053h,043h,0efh,012h,0f7h,053h,043h,0efh,018h,0dah,041h,0efh,0ddh,028h,00fh	;9259   IFSC=1ORSC=7THENA=USR(14):RETURN
	defb 00eh,029h,03ah,08eh,000h	;9269
; Las fotos que se tengan: Masuda, Iijima, Shiraki, la A y la B
	defw 09289h,1720	;926e   1720
	defb 08bh,053h,043h,0efh,00fh,00ah,0f7h,053h,043h,0efh,00fh,00dh,0dah,041h,0efh,0ddh	;9272   IFSC=10ORSC=13THENA=USR(136):RETURN
	defb 028h,00fh,088h,029h,03ah,08eh,000h	;9282
; Las fotos que se tengan: Masuda, Iijima, Shiraki, la A y la B
	defw 092aah,1730	;9289   1730
	defb 08bh,053h,043h,0efh,014h,0dah,041h,0efh,0ddh,028h,00fh,030h,029h,03ah,08dh,00eh	;928d   IFSC=3THENA=USR(48):GOSUB2950:A=USR(49):RETURN
	defb 086h,00bh,03ah,041h,0efh,0ddh,028h,00fh,031h,029h,03ah,08eh,000h	;929d
; Las fotos que se tengan: Masuda, Iijima, Shiraki, la A y la B
	defw 092b8h,1740	;92aa   1740
	defb 08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;92ae   GOSUB2130:IFCTHENRETURN
; Segun donde este
	defw 092e1h,1750	;92b8   1750
	defb 095h,053h,043h,089h,02ch,00eh,0e0h,006h,02ch,02ch,00eh,008h,007h,02ch,00eh,01ch	;92bc   ONSCGOTO,1760,,1800,1820,1840,,1860,,,1900,1920
	defb 007h,02ch,00eh,030h,007h,02ch,02ch,00eh,044h,007h,02ch,02ch,02ch,00eh,06ch,007h	;92cc
	defb 02ch,00eh,080h,007h,000h	;92dc
; A la del puesto
	defw 0931ah,1760	;92e1   1760
	defb 08bh,046h,0efh,016h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0b5h,0cah,0deh,0bbh	;92e5   IFF=5THENU$=USR1("オバサン「あ このひとですよ.カップルの おんなのひとのほう..」"):RETURN
	defb 0ddh,0a2h,091h,020h,09ah,0e9h,0ebh,0e4h,0e3h,0deh,09dh,0f6h,02eh,0b6h,0afh,0cch	;92f5
	defb 0dfh,0d9h,0e9h,020h,095h,0fdh,0e5h,0e9h,0ebh,0e4h,0e9h,0eeh,093h,02eh,02eh,0a3h	;9305
	defb 022h,029h,03ah,08eh,000h	;9315
; A la del puesto
	defw 09345h,1770	;931a   1770
	defb 08bh,046h,0efh,015h,0f6h,04dh,031h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0b5h	;931e   IFF=4ANDM1THENU$=USR1("オバサン「ころされた ひとですね」"):RETURN
	defb 0cah,0deh,0bbh,0ddh,0a2h,09ah,0fbh,09bh,0fah,0e0h,020h,0ebh,0e4h,0e3h,0deh,09dh	;932e
	defb 0e8h,0a3h,022h,029h,03ah,08eh,000h	;933e
; A la del puesto
	defw 0935dh,1780	;9345   1780
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,023h,029h,03ah,08bh,046h,0efh,015h,0dah,04dh	;9349   A=USR(F+35):IFF=4THENM1=1
	defb 031h,0efh,012h,000h	;9359
; Ya
	defw 09363h,1790	;935d   1790
	defb 08eh,000h	;9361   RETURN
; Al marinero: el muerto estuvo ahi el dia antes, solo
	defw 0937bh,1800	;9363   1800
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,03ch,029h,03ah,08bh,046h,0efh,016h,0dah,04dh	;9367   A=USR(F+60):IFF=5THENM2=1
	defb 032h,0efh,012h,000h	;9377
; Ya
	defw 09381h,1810	;937b   1810
	defb 08eh,000h	;937f   RETURN
; Al de la tienda: venia con una mujer
	defw 09399h,1820	;9381   1820
	defb 041h,0efh,0ddh,028h,00fh,04fh,0f1h,046h,029h,03ah,08bh,046h,0efh,015h,0dah,04dh	;9385   A=USR(79+F):IFF=4THENM3=1
	defb 033h,0efh,012h,000h	;9395
; Ya
	defw 0939fh,1830	;9399   1830
	defb 08eh,000h	;939d   RETURN
; A la duena de la Kagaya
	defw 093b7h,1840	;939f   1840
	defb 041h,0efh,0ddh,028h,00fh,05ch,0f1h,046h,029h,03ah,08bh,046h,0efh,015h,0dah,04dh	;93a3   A=USR(92+F):IFF=4THENM4=1
	defb 034h,0efh,012h,000h	;93b3
; Ya
	defw 093bdh,1850	;93b7   1850
	defb 08eh,000h	;93bb   RETURN
; Al fotografo
	defw 093d0h,1860	;93bd   1860
	defb 041h,0efh,0ddh,028h,00fh,074h,029h,03ah,053h,04dh,0efh,012h,03ah,08eh,000h	;93c1   A=USR(116):SM=1:RETURN
; A Makiko
	defw 093dch,1870	;93d0   1870
	defb 08bh,04dh,049h,0dah,00eh,084h,003h,000h	;93d4   IFMITHEN900
; A Makiko
	defw 093eah,1880	;93dc   1880
	defb 08dh,00eh,052h,008h,03ah,08bh,043h,0dah,08eh,000h	;93e0   GOSUB2130:IFCTHENRETURN
; En Susukino no
	defw 093f8h,1890	;93ea   1890
	defb 041h,0efh,0ddh,028h,00fh,07fh,029h,03ah,08eh,000h	;93ee   A=USR(127):RETURN
; En la Marimoya. Shiraki no fue, pero unos mafiosos preguntaron por el
	defw 09410h,1900	;93f8   1900
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,08dh,029h,03ah,08bh,046h,0efh,014h,0dah,04dh	;93fc   A=USR(F+141):IFF=3THENM5=1
	defb 035h,0efh,012h,000h	;940c
; Ya
	defw 09416h,1910	;9410   1910
	defb 08eh,000h	;9414   RETURN
; La foto B: era ella
	defw 09426h,1920	;9416   1920
	defb 041h,0efh,0ddh,028h,00fh,095h,0f1h,046h,029h,03ah,08eh,000h	;941a   A=USR(149+F):RETURN

; ===== LLAMAR A ALGUIEN =====

llamar:
; En Todowara, a la policia del distrito
	defw 0945ch,1930	;9426   1930
	defb 08bh,053h,043h,0efh,00fh,00dh,0dah,041h,0efh,0ddh,028h,00fh,09fh,029h,03ah,082h	;942a   IFSC=13THENA=USR(159):FOR U=0 TO 3000:NEXT:U$=USR1("|"):A=USR(160):RETURN
	defb 020h,055h,0efh,011h,020h,0d9h,020h,01ch,0b8h,00bh,03ah,083h,03ah,055h,024h,0efh	;943a
	defb 0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,0a0h,029h,03ah	;944a
	defb 08eh,000h	;945a
; Aqui no hay a quien
	defw 0947ah,1940	;945c   1940
	defb 08bh,053h,043h,0efh,015h,0f7h,053h,043h,0efh,016h,0f7h,053h,043h,0eeh,017h,0dah	;9460   IFSC=4ORSC=5ORSC>6THENA=USR(85):RETURN
	defb 041h,0efh,0ddh,028h,00fh,055h,029h,03ah,08eh,000h	;9470
; En la pension: al encargado o a una geisha, si ya se sabe de la pareja
	defw 0948dh,1950	;947a   1950
	defb 08bh,053h,043h,0efh,012h,0f7h,053h,043h,0efh,013h,0dah,00eh,00ch,008h,000h	;947e   IFSC=1ORSC=2THEN2060
; En la pension: al encargado o a una geisha, si ya se sabe de la pareja
	defw 094bbh,1960	;948d   1960
	defb 08bh,04dh,034h,0efh,011h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,0bch,0adh	;9491   IFM4=0THENU$=USR1("|シュン「だれを よべと いうんですか?」"):RETURN
	defb 0ddh,0a2h,0e0h,0deh,0fah,086h,020h,0f6h,0edh,0deh,0e4h,020h,092h,093h,0fdh,0e3h	;94a1
	defb 0deh,09dh,096h,03fh,0a3h,022h,029h,03ah,08eh,000h	;94b1
; En la pension: al encargado o a una geisha, si ya se sabe de la pareja
	defw 094d7h,1970	;94bb   1970
	defb 050h,052h,024h,0efh,022h,0deh,0dfh,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;94bf   PR$="゛゜":BA=0:GOSUB2130:IFCTHENRETURN
	defb 052h,008h,03ah,08bh,043h,0dah,08eh,000h	;94cf
; En la pension: al encargado o a una geisha, si ya se sabe de la pareja
	defw 094e4h,1980	;94d7   1980
	defb 08bh,046h,0efh,013h,0dah,00eh,0dah,007h,000h	;94db   IFF=2THEN2010
; El encargado, con su dibujo: les oyo discutir, y la mujer nombro la Marimoya
	defw 09502h,1990	;94e4   1990
	defb 058h,0efh,050h,041h,03ah,050h,041h,0efh,00ch,01bh,0d2h,03ah,055h,0efh,0ddh,013h	;94e8   X=PA:PA=&HD21B:U=USR2(PA):K5=1
	defb 028h,050h,041h,029h,03ah,04bh,035h,0efh,012h,000h	;94f8
; El encargado, con su dibujo: les oyo discutir, y la mujer nombro la Marimoya
	defw 09530h,2000	;9502   2000
	defb 041h,0efh,0ddh,028h,00fh,062h,029h,03ah,08dh,00eh,086h,00bh,03ah,041h,0efh,0ddh	;9506   A=USR(98):GOSUB2950:A=USR(99):GOSUB2950:PA=X:U=USR2(PA):RETURN
	defb 028h,00fh,063h,029h,03ah,08dh,00eh,086h,00bh,03ah,050h,041h,0efh,058h,03ah,055h	;9516
	defb 0efh,0ddh,013h,028h,050h,041h,029h,03ah,08eh,000h	;9526
; La geisha, con el suyo
	defw 09549h,2010	;9530   2010
	defb 058h,0efh,050h,041h,03ah,050h,041h,0efh,00ch,0ach,0cfh,03ah,055h,0efh,0ddh,013h	;9534   X=PA:PA=&HCFAC:U=USR2(PA)
	defb 028h,050h,041h,029h,000h	;9544
; Y una musica de fiesta
	defw 0956ah,2020	;9549   2020
	defb 050h,052h,024h,0efh,022h,053h,030h,04dh,039h,039h,039h,039h,054h,031h,038h,030h	;954d   PR$="S0M9999T180LO":PLAYPR$,PR$
	defb 04ch,04fh,022h,03ah,0c1h,050h,052h,024h,02ch,050h,052h,024h,000h	;955d
; Y una musica de fiesta
	defw 095b6h,2030	;956a   2030
	defb 0c1h,022h,052h,042h,047h,047h,04ch,038h,047h,02dh,047h,02dh,047h,047h,02dh,045h	;956e   PLAY"RBGGL8G-G-GG-E4C4E4EEEG-16E16CEG-4.BB4B4","O3BOEEECCO3BAOCO3A2..OE2..
	defb 034h,043h,034h,045h,034h,045h,045h,045h,047h,02dh,031h,036h,045h,031h,036h,043h	;957e
	defb 045h,047h,02dh,034h,02eh,042h,042h,034h,042h,034h,022h,02ch,022h,04fh,033h,042h	;958e
	defb 04fh,045h,045h,045h,043h,043h,04fh,033h,042h,041h,04fh,043h,04fh,033h,041h,032h	;959e
	defb 02eh,02eh,04fh,045h,032h,02eh,02eh,000h	;95ae
; Espera a que acabe
	defw 095c7h,2035	;95b6   2035
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,0f3h,007h,000h	;95ba   IF PLAY(0) THEN 2035
; Shun bebe, baila y se arrepiente: tres horas perdidas
	defw 095f0h,2040	;95c7   2040
	defb 082h,049h,0efh,00fh,064h,0d9h,00fh,069h,03ah,041h,0efh,0ddh,028h,049h,029h,03ah	;95cb   FORI=100TO105:A=USR(I):GOSUB2950:NEXT:PA=X:U=USR2(PA)
	defb 08dh,00eh,086h,00bh,03ah,083h,03ah,050h,041h,0efh,058h,03ah,055h,0efh,0ddh,013h	;95db
	defb 028h,050h,041h,029h,000h	;95eb
; Ya
	defw 095f6h,2050	;95f0   2050
	defb 08eh,000h	;95f4   RETURN
; En Goko: a los recien casados que encontraron el cuerpo
	defw 09611h,2060	;95f6   2060
	defb 050h,052h,024h,0efh,022h,0cch,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,052h	;95fa   PR$="フ":BA=0:GOSUB2130:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;960a
; En Goko: a los recien casados que encontraron el cuerpo
	defw 09623h,2070	;9611   2070
	defb 08bh,048h,059h,0dah,041h,0efh,0ddh,028h,00fh,014h,029h,03ah,08eh,000h	;9615   IFHYTHENA=USR(20):RETURN
; En Goko: a los recien casados que encontraron el cuerpo
	defw 0963ch,2080	;9623   2080
	defb 058h,0efh,050h,041h,03ah,050h,041h,0efh,00ch,0b8h,0c6h,03ah,055h,0efh,0ddh,013h	;9627   X=PA:PA=&HC6B8:U=USR2(PA)
	defb 028h,050h,041h,029h,000h	;9637
; En Goko: a los recien casados que encontraron el cuerpo
	defw 0965eh,2090	;963c   2090
	defb 082h,049h,0efh,00fh,00fh,0d9h,00fh,011h,03ah,041h,0efh,0ddh,028h,049h,029h,03ah	;9640   FORI=15TO17:A=USR(I):GOSUB2950:NEXT:A=USR(I)
	defb 08dh,00eh,086h,00bh,03ah,083h,03ah,041h,0efh,0ddh,028h,049h,029h,000h	;9650
; En Goko: a los recien casados que encontraron el cuerpo
	defw 09692h,2100	;965e   2100
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,0f5h,0f0h,09ah,0a2h,094h,094h,020h,091h	;9662   U$=USR1("|ゆみこ「ええ あなた」"):GOSUB2950:PA=X:HY=1:U=USR2(PA):RETURN
	defb 0e5h,0e0h,0a3h,022h,029h,03ah,08dh,00eh,086h,00bh,03ah,050h,041h,0efh,058h,03ah	;9672
	defb 048h,059h,0efh,012h,03ah,055h,0efh,0ddh,013h,028h,050h,041h,029h,03ah,08eh,000h	;9682

telefonear:
; El verbo TELEFONEAR: aqui no hay telefono, o no hace falta
	defw 096ach,2110	;9692   2110
	defb 08bh,053h,043h,0efh,012h,0f7h,053h,043h,0efh,00fh,00dh,0dah,041h,0efh,0ddh,028h	;9696   IFSC=1ORSC=13THENA=USR(21):RETURN
	defb 00fh,015h,029h,03ah,08eh,000h	;96a6
; El verbo TELEFONEAR: aqui no hay telefono, o no hace falta
	defw 096bah,2120	;96ac   2120
	defb 041h,0efh,0ddh,028h,00fh,023h,029h,03ah,08eh,000h	;96b0   A=USR(35):RETURN

; ===== LO ELEGIDO EN EL MENU =====

elige_y_contesta:
; Saca el menu, y el mensaje que toca
	defw 096c8h,2130	;96ba   2130
	defb 08dh,00eh,024h,009h,03ah,08bh,043h,0dah,08eh,000h	;96be   GOSUB2340:IFCTHENRETURN
; Saca el menu, y el mensaje que toca
	defw 096dbh,2140	;96c8   2140
	defb 04dh,024h,0efh,0ffh,083h,028h,050h,052h,024h,02ch,046h,02ch,012h,029h,000h	;96cc   M$=MID$(PR$,F,1)
; Saca el menu, y el mensaje que toca
	defw 096e7h,2150	;96db   2150
	defb 08bh,042h,041h,0efh,011h,0dah,08eh,000h	;96df   IFBA=0THENRETURN
; O el mensaje que toca
	defw 096f9h,2160	;96e7   2160
	defb 041h,0efh,0ddh,028h,042h,041h,0f2h,012h,0f1h,046h,029h,03ah,08eh,000h	;96eb   A=USR(BA-1+F):RETURN

que_verbos_valen:
; En el hospital, solo PREGUNTAR
	defw 09712h,2170	;96f9   2170
	defb 08bh,053h,043h,0efh,00fh,00eh,0dah,056h,0efh,012h,03ah,056h,053h,028h,012h,029h	;96fd   IFSC=14THENV=1:VS(1)=5:RETURN
	defb 0efh,016h,03ah,08eh,000h	;970d
; Todos, menos COGER, BUSCAR, MIRAR o LLAMAR donde no pegan
	defw 09722h,2180	;9712   2180
	defb 056h,0efh,011h,03ah,082h,049h,0efh,012h,0d9h,00fh,00ah,000h	;9716   V=0:FORI=1TO10
; Todos, menos COGER, BUSCAR, MIRAR o LLAMAR donde no pegan
	defw 09741h,2190	;9722   2190
	defb 08bh,049h,0efh,017h,020h,0f6h,028h,053h,043h,0efh,013h,0f7h,053h,043h,0efh,017h	;9726   IFI=6 AND(SC=2ORSC=6ORSC>9)THEN2230
	defb 0f7h,053h,043h,0eeh,01ah,029h,0dah,00eh,0b6h,008h,000h	;9736
; Todos, menos COGER, BUSCAR, MIRAR o LLAMAR donde no pegan
	defw 09754h,2200	;9741   2200
	defb 08bh,049h,0efh,014h,0f6h,053h,043h,0eeh,00fh,00ah,0dah,00eh,0b6h,008h,000h	;9745   IFI=3ANDSC>10THEN2230
; Todos, menos COGER, BUSCAR, MIRAR o LLAMAR donde no pegan
	defw 09775h,2210	;9754   2210
	defb 08bh,028h,049h,0efh,018h,0f7h,049h,0efh,01ah,029h,0f3h,028h,053h,043h,0efh,00fh	;9758   IF(I=7ORI=9)*(SC=11ORSC=12)THEN2230
	defb 00bh,0f7h,053h,043h,0efh,00fh,00ch,029h,0dah,00eh,0b6h,008h,000h	;9768
; Todos, menos COGER, BUSCAR, MIRAR o LLAMAR donde no pegan
	defw 09787h,2220	;9775   2220
	defb 056h,0efh,056h,0f1h,012h,03ah,056h,053h,028h,056h,029h,0efh,049h,000h	;9779   V=V+1:VS(V)=I
; Todos, menos COGER, BUSCAR, MIRAR o LLAMAR donde no pegan
	defw 0978fh,2230	;9787   2230
	defb 083h,03ah,08eh,000h	;978b   NEXT:RETURN

; ===== LOS MENUS Y EL TECLADO =====

menu_de_verbos:
; Un numero y la cosa en cada linea
	defw 0979eh,2240	;978f   2240
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;9793   U$=USR1("`")
; Un numero y el verbo en cada linea
	defw 097a9h,2250	;979e   2250
	defb 082h,049h,0efh,012h,0d9h,056h,000h	;97a2   FORI=1TOV
; Un numero y la cosa en cada linea
	defw 097cdh,2260	;97a9   2260
	defb 08bh,04ah,0efh,011h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h	;97ad   IFJ=0THENPRESET(152,I*8):PRINT #1,RIGHT$(STR$(I),1)
	defb 020h,023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;97bd
; Un numero y el verbo en cada linea
	defw 097edh,2270	;97cd   2270
	defb 0c3h,028h,00fh,0a0h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;97d1   PRESET(160,I*8):PRINT#1,":";V$(VS(I))
	defb 022h,03bh,056h,024h,028h,056h,053h,028h,049h,029h,029h,000h	;97e1
; Un numero y la cosa en cada linea
	defw 097f3h,2280	;97ed   2280
	defb 083h,000h	;97f1   NEXT
; Con el mando, un asterisco en la primera
	defw 0980fh,2290	;97f3   2290
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;97f7   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;9807
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 0981fh,2300	;980f   2300
	defb 0d8h,04dh,058h,02ch,04dh,059h,03ah,053h,057h,0efh,012h,000h	;9813   LOCATEMX,MY:SW=1
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 0982dh,2310	;981f   2310
	defb 08bh,056h,0efh,00fh,00ah,0dah,00eh,01ah,009h,000h	;9823   IFV=10THEN2330
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 09845h,2320	;982d   2320
	defb 082h,049h,0efh,056h,0f1h,012h,0d9h,00fh,00ah,03ah,056h,053h,028h,049h,029h,0efh	;9831   FORI=V+1TO10:VS(I)=0:NEXT
	defb 011h,03ah,083h,000h	;9841
; Ya
	defw 0984bh,2330	;9845   2330
	defb 08eh,000h	;9849   RETURN

menu_de_cosas:
; Cuantas hay; diez como mucho
	defw 09876h,2340	;984b   2340
	defb 04fh,0efh,0ffh,092h,028h,050h,052h,024h,029h,03ah,082h,049h,0efh,012h,0d9h,00fh	;984f   O=LEN(PR$):FORI=1TO10:OS(I)=0:NEXT:IFO>10THENO=10
	defb 00ah,03ah,04fh,053h,028h,049h,029h,0efh,011h,03ah,083h,03ah,08bh,04fh,0eeh,00fh	;985f
	defb 00ah,0dah,04fh,0efh,00fh,00ah,000h	;986f
; De cada letra, que cosa es
	defw 0989ch,2350	;9876   2350
	defb 082h,049h,0efh,012h,0d9h,04fh,03ah,04fh,053h,028h,049h,029h,0efh,0ffh,095h,028h	;987a   FORI=1TOO:OS(I)=ASC(MID$(PR$,I,1))-176:NEXT
	defb 0ffh,083h,028h,050h,052h,024h,02ch,049h,02ch,012h,029h,029h,0f2h,00fh,0b0h,03ah	;988a
	defb 083h,000h	;989a
; Un numero y la cosa en cada linea
	defw 098abh,2360	;989c   2360
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;98a0   U$=USR1("`")
; Un numero y la cosa en cada linea
	defw 098b6h,2370	;98ab   2370
	defb 082h,049h,0efh,012h,0d9h,04fh,000h	;98af   FORI=1TOO
; Un numero y la cosa en cada linea
	defw 098dbh,2380	;98b6   2380
	defb 08bh,020h,04ah,0efh,011h,020h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h	;98ba   IF J=0 THENPRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 03ah,091h,023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h	;98ca
	defb 000h	;98da
; El nombre de la cosa
	defw 098fbh,2390	;98db   2390
	defb 0c3h,028h,00fh,0a0h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;98df   PRESET(160,I*8):PRINT#1,":";O$(OS(I))
	defb 022h,03bh,04fh,024h,028h,04fh,053h,028h,049h,029h,029h,000h	;98ef
; Un numero y la cosa en cada linea
	defw 09901h,2400	;98fb   2400
	defb 083h,000h	;98ff   NEXT
; Con el mando, un asterisco en la primera
	defw 0991dh,2410	;9901   2410
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;9905   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;9915
; SW a 0: es el menu de cosas
	defw 0992dh,2420	;991d   2420
	defb 0d8h,04dh,058h,02ch,04dh,059h,03ah,053h,057h,0efh,011h,000h	;9921   LOCATEMX,MY:SW=0
; Adonde? A quien? Que?
	defw 0994ch,2430	;992d   2430
	defb 08bh,056h,043h,0efh,012h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0e4h,0deh,09ah	;9931   IFVC=1THENU$=USR1("どこに? "):GOTO2460
	defb 0e6h,03fh,020h,022h,029h,03ah,089h,00eh,09ch,009h,000h	;9941
; Adonde? A quien? Que?
	defw 0996bh,2440	;994c   2440
	defb 08bh,056h,043h,0efh,01ah,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0e0h,0deh,0fah	;9950   IFVC=9THENU$=USR1("だれを? "):GOTO2460
	defb 086h,03fh,020h,022h,029h,03ah,089h,00eh,09ch,009h,000h	;9960
; Adonde? A quien? Que?
	defw 0997eh,2450	;996b   2450
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0e5h,0e6h,086h,03fh,020h,022h,029h,000h	;996f   U$=USR1("なにを? ")

espera_respuesta:
; Olvida las teclas de antes
	defw 0998ah,2460	;997e   2460
	defb 055h,0efh,0ddh,014h,028h,011h,029h,000h	;9982   U=USR3(0)
; Nada elegido todavia
	defw 099a2h,2470	;998a   2470
	defb 046h,0efh,011h,03ah,043h,0efh,011h,03ah,08dh,00eh,0bah,009h,03ah,08bh,046h,0f1h	;998e   F=0:C=0:GOSUB2490:IFF+CTHENRETURN
	defb 043h,0dah,08eh,000h	;999e
; Hasta que haya algo elegido, o se arrepienta
	defw 099abh,2480	;99a2   2480
	defb 089h,00eh,0a6h,009h,000h	;99a6   GOTO2470

mira_teclado_y_mando:
; Con J se pasa al mando
	defw 099b6h,2490	;99ab   2490
	defb 08bh,04ah,0dah,00eh,064h,00ah,000h	;99af   IFJTHEN2660
; Mira el teclado
	defw 099bfh,2500	;99b6   2500
	defb 054h,04dh,0efh,011h,000h	;99ba   TM=0
; Mira el teclado
	defw 099d3h,2510	;99bf   2510
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,022h,0dah,00eh,032h,00ah,000h	;99c3   I$=INKEY$:IFI$=""THEN2610
; J: a partir de ahora, con el mando
	defw 099efh,2520	;99d3   2520
	defb 08bh,049h,024h,0efh,022h,04ah,022h,0f7h,049h,024h,0efh,022h,06ah,022h,0dah,04ah	;99d7   IFI$="J"ORI$="j"THENJ=1:GOTO2630
	defb 0efh,012h,03ah,089h,00eh,046h,00ah,000h	;99e7
; C: se arrepiente
	defw 09a13h,2530	;99ef   2530
	defb 08bh,049h,024h,0efh,022h,063h,022h,0f7h,049h,024h,0efh,022h,043h,022h,0dah,043h	;99f3   IFI$="c"ORI$="C"THENC=1:U$=USR1("|"):RETURN
	defb 0efh,012h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08eh,000h	;9a03
; Solo valen las cifras; el 0 es el diez
	defw 09a2ah,2540	;9a13   2540
	defb 08bh,049h,024h,0f0h,022h,030h,022h,0f7h,049h,024h,0eeh,022h,039h,022h,0dah,00eh	;9a17   IFI$<"0"ORI$>"9"THEN2510
	defb 0ceh,009h,000h	;9a27
; El 0 es el diez. Verbos o cosas
	defw 09a3eh,2550	;9a2a   2550
	defb 08bh,049h,024h,0efh,022h,030h,022h,0dah,049h,024h,0efh,022h,031h,030h,022h,000h	;9a2e   IFI$="0"THENI$="10"
; El 0 es el diez. Verbos o cosas
	defw 09a4ah,2560	;9a3e   2560
	defb 08bh,053h,057h,0dah,00eh,01eh,00ah,000h	;9a42   IFSWTHEN2590
; La cosa elegida, y la escribe
	defw 09a64h,2570	;9a4a   2570
	defb 046h,0efh,04fh,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;9a4e   F=OS(VAL(I$)):IFF=0THEN2610
	defb 011h,0dah,00eh,032h,00ah,000h	;9a5e
; La cosa elegida, y la escribe
	defw 09a84h,2580	;9a64   2580
	defb 055h,024h,0efh,0ddh,012h,028h,04fh,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;9a68   U$=USR1(O$(F)+"|"):F=VAL(I$):RETURN
	defb 03ah,046h,0efh,0ffh,094h,028h,049h,024h,029h,03ah,08eh,000h	;9a78
; El verbo elegido, y lo escribe
	defw 09a9eh,2590	;9a84   2590
	defb 046h,0efh,056h,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;9a88   F=VS(VAL(I$)):IFF=0THEN2610
	defb 011h,0dah,00eh,032h,00ah,000h	;9a98
; El verbo elegido, y lo escribe
	defw 09ab8h,2600	;9a9e   2600
	defb 055h,024h,0efh,0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;9aa2   U$=USR1(V$(F)+"|"):GOTO2620
	defb 03ah,089h,00eh,03ch,00ah,000h	;9ab2
; Ocho vueltas sin nada, y sale
	defw 09aceh,2610	;9ab8   2610
	defb 054h,04dh,0efh,054h,04dh,0f1h,012h,03ah,08bh,054h,04dh,0f0h,019h,0dah,00eh,0ceh	;9abc   TM=TM+1:IFTM<8THEN2510
	defb 009h,000h	;9acc
; Ya
	defw 09ad4h,2620	;9ace   2620
	defb 08eh,000h	;9ad2   RETURN
; Otra vez con los numeros
	defw 09aedh,2630	;9ad4   2630
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;9ad8   LINE(152,0)-(159,119),1,BF
	defb 012h,02ch,042h,046h,000h	;9ae8
; La barra o el boton
	defw 09af5h,2640	;9aed   2640
	defb 03ah,08fh,0e6h,000h	;9af1   '
; El asterisco en el primero
	defw 09b0dh,2650	;9af5   2650
	defb 053h,04ch,0efh,012h,03ah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h	;9af9   SL=1:PRESET(152,8):PRINT#1,"*
	defb 02ch,022h,02ah,000h	;9b09
; El asterisco en el primero
	defw 09b15h,2660	;9b0d   2660
	defb 049h,0efh,011h,000h	;9b11   I=0
; La palanca y el boton del mando 1
	defw 09b29h,2670	;9b15   2670
	defb 053h,0efh,0ffh,0a2h,028h,012h,029h,03ah,054h,0efh,0ffh,0a3h,028h,012h,029h,000h	;9b19   S=STICK(1):T=STRIG(1)
; J: otra vez con el teclado
	defw 09b45h,2680	;9b29   2680
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,04ah,022h,0f7h,049h,024h,0efh	;9b2d   I$=INKEY$:IFI$="J"ORI$="j"THEN2900
	defb 022h,06ah,022h,0dah,00eh,054h,00bh,000h	;9b3d
; C o el segundo boton: se arrepiente
	defw 09b6fh,2690	;9b45   2690
	defb 08bh,049h,024h,0efh,022h,063h,022h,0f7h,049h,024h,0efh,022h,043h,022h,0f7h,0ffh	;9b49   IFI$="c"ORI$="C"ORSTRIG(3)THENC=1:U$=USR1("|"):RETURN
	defb 0a3h,028h,014h,029h,0dah,043h,0efh,012h,03ah,055h,024h,0efh,0ddh,012h,028h,022h	;9b59
	defb 07ch,022h,029h,03ah,08eh,000h	;9b69
; Nada, o solo la palanca
	defw 09b7eh,2700	;9b6f   2700
	defb 08bh,053h,0f1h,054h,0efh,011h,0dah,00eh,040h,00bh,000h	;9b73   IFS+T=0THEN2880
; Nada, o solo la palanca
	defw 09b8bh,2710	;9b7e   2710
	defb 08bh,054h,0efh,011h,0dah,00eh,0b4h,00ah,000h	;9b82   IFT=0THEN2740
; El boton: el que tiene el asterisco
	defw 09bafh,2720	;9b8b   2720
	defb 08bh,053h,057h,0dah,046h,0efh,056h,053h,028h,053h,04ch,029h,03ah,055h,024h,0efh	;9b8f   IFSWTHENF=VS(SL):U$=USR1(V$(F)+"|"):RETURN
	defb 0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,08eh,000h	;9b9f
; La cosa que tiene el asterisco
	defw 09bddh,2730	;9baf   2730
	defb 046h,0efh,04fh,053h,028h,053h,04ch,029h,03ah,055h,024h,0efh,0ddh,012h,028h,04fh	;9bb3   F=OS(SL):U$=USR1(O$(F)+"|"):F=SL:I$=STR$(F):RETURN
	defb 024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,046h,0efh,053h,04ch,03ah,049h	;9bc3
	defb 024h,0efh,0ffh,093h,028h,046h,029h,03ah,08eh,000h	;9bd3
; La barra o el boton
	defw 09be5h,2740	;9bdd   2740
	defb 03ah,08fh,0e6h,000h	;9be1   '
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09bf3h,2750	;9be5   2750
	defb 08bh,053h,0f0h,0eeh,012h,0dah,00eh,0fah,00ah,000h	;9be9   IFS<>1THEN2810
; Hacia abajo, lo mismo
	defw 09c0ch,2760	;9bf3   2760
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;9bf7   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;9c07
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09c18h,2770	;9c0c   2770
	defb 053h,04ch,0efh,053h,04ch,0f2h,012h,000h	;9c10   SL=SL-1
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09c2ah,2780	;9c18   2780
	defb 08bh,053h,04ch,0f0h,012h,0f6h,053h,057h,0dah,053h,04ch,0efh,056h,000h	;9c1c   IFSL<1ANDSWTHENSL=V
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09c3eh,2790	;9c2a   2790
	defb 08bh,053h,04ch,0f0h,012h,0f6h,053h,057h,0efh,011h,0dah,053h,04ch,0efh,04fh,000h	;9c2e   IFSL<1ANDSW=0THENSL=O
; Hacia abajo, lo mismo
	defw 09c58h,2800	;9c3e   2800
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;9c42   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;9c52
; Hacia abajo, lo mismo
	defw 09c66h,2810	;9c58   2810
	defb 08bh,053h,0f0h,0eeh,016h,0dah,00eh,036h,00bh,000h	;9c5c   IFS<>5THEN2870
; Hacia abajo, lo mismo
	defw 09c7fh,2820	;9c66   2820
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;9c6a   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;9c7a
; Hacia abajo, lo mismo
	defw 09c8bh,2830	;9c7f   2830
	defb 053h,04ch,0efh,053h,04ch,0f1h,012h,000h	;9c83   SL=SL+1
; Hacia abajo, lo mismo
	defw 09c9dh,2840	;9c8b   2840
	defb 08bh,053h,04ch,0eeh,056h,0f6h,053h,057h,0dah,053h,04ch,0efh,012h,000h	;9c8f   IFSL>VANDSWTHENSL=1
; Hacia abajo, lo mismo
	defw 09cb1h,2850	;9c9d   2850
	defb 08bh,053h,04ch,0eeh,04fh,0f6h,053h,057h,0efh,011h,0dah,053h,04ch,0efh,012h,000h	;9ca1   IFSL>OANDSW=0THENSL=1
; Hacia abajo, lo mismo
	defw 09ccbh,2860	;9cb1   2860
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;9cb5   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;9cc5
; Recupera el sitio de la pantalla
	defw 09cd6h,2870	;9ccb   2870
	defb 0d8h,04dh,058h,02ch,04dh,059h,000h	;9ccf   LOCATEMX,MY
; Cinco vueltas, y sale
	defw 09ce9h,2880	;9cd6   2880
	defb 049h,0efh,049h,0f1h,012h,03ah,08bh,049h,0f0h,016h,0dah,00eh,06eh,00ah,000h	;9cda   I=I+1:IFI<5THEN2670
; Ya
	defw 09cefh,2890	;9ce9   2890
	defb 08eh,000h	;9ced   RETURN
; Otra vez con los numeros
	defw 09d08h,2900	;9cef   2900
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;9cf3   LINE(152,0)-(159,119),1,BF
	defb 012h,02ch,042h,046h,000h	;9d03
; Otra vez con los numeros
	defw 09d1dh,2910	;9d08   2910
	defb 058h,0efh,04fh,03ah,08bh,053h,057h,0dah,058h,0efh,056h,03ah,089h,00eh,068h,00bh	;9d0c   X=O:IFSWTHENX=V:GOTO2920
	defb 000h	;9d1c
; Otra vez con los numeros
	defw 09d28h,2920	;9d1d   2920
	defb 082h,049h,0efh,012h,0d9h,058h,000h	;9d21   FORI=1TOX
; Otra vez con los numeros
	defw 09d46h,2930	;9d28   2930
	defb 0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,0ffh,082h	;9d2c   PRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;9d3c
; Otra vez con los numeros
	defw 09d55h,2940	;9d46   2940
	defb 083h,03ah,04ah,0efh,011h,03ah,089h,00eh,0bah,009h,000h	;9d4a   NEXT:J=0:GOTO2490

espera_el_boton:
; El letrero de apretar la barra
	defw 09d70h,2950	;9d55   2950
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,05bh,050h,055h,053h,048h,020h,053h,050h	;9d59   U$=USR1("|[PUSH SPACE]")
	defb 041h,043h,045h,05dh,022h,029h,000h	;9d69
; La barra o el boton
	defw 09d8bh,2960	;9d70   2960
	defb 053h,0efh,0ffh,0a3h,028h,011h,029h,0f1h,0ffh,0a3h,028h,012h,029h,03ah,08bh,053h	;9d74   S=STRIG(0)+STRIG(1):IFS=0THEN2960
	defb 0efh,011h,0dah,00eh,090h,00bh,000h	;9d84
; La barra o el boton
	defw 09d9ch,2970	;9d8b   2970
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08eh,000h	;9d8f   U$=USR1("|"):RETURN
; Los trece sitios
	defw 09ddbh,2980	;9d9c   2980
	defb 084h,09ch,0fah,0e4h,09ah,09ah,0deh,09ah,02ch,0e1h,08dh,093h,09ch,08ch,09ch,0deh	;9da0   DATAしれとこごこ,ちゅうしゃじょう,ウトロの まち,ウトロこう,おみやげや,かがやりょかん,はこだての まち
	defb 08eh,093h,02ch,0b3h,0c4h,0dbh,0e9h,020h,0efh,0e1h,02ch,0b3h,0c4h,0dbh,09ah,093h	;9db0
	defb 02ch,095h,0f0h,0f4h,099h,0deh,0f4h,02ch,096h,096h,0deh,0f4h,0f8h,08eh,096h,0fdh	;9dc0
	defb 02ch,0eah,09ah,0e0h,0deh,0e3h,0e9h,020h,0efh,0e1h,000h	;9dd0
; Los trece sitios
	defw 09e17h,2990	;9ddb   2990
	defb 084h,091h,096h,0fdh,09ah,02ch,0efh,09ch,08dh,093h,09ah,02ch,098h,08fh,09ch,08ch	;9ddf   DATAあかんこ,ましゅうこ,くっしゃろこ,まりもや,のつけ はんとう,びょういん,したい,しいん,したいの ふく
	defb 0fbh,09ah,02ch,0efh,0f8h,0f3h,0f4h,02ch,0e9h,0e2h,099h,020h,0eah,0fdh,0e4h,093h	;9def
	defb 02ch,0ebh,0deh,08eh,093h,092h,0fdh,02ch,09ch,0e0h,092h,02ch,09ch,092h,0fdh,02ch	;9dff
	defb 09ch,0e0h,092h,0e9h,020h,0ech,098h,000h	;9e0f
; Y los nombres de las demas cosas
	defw 09e56h,3000	;9e17   3000
	defb 084h,0bdh,0c4h,0afh,0b7h,0ddh,0b8h,0deh,02ch,0f3h,098h,099h,0deh,097h,09ch,08ch	;9e1b   DATAストッキング,もくげきしゃ,きょうき,しゃしん,あたりの ようす,ばいてん,オバサン,ガイシャAのクルマ
	defb 02ch,097h,08eh,093h,097h,02ch,09ch,08ch,09ch,0fdh,02ch,091h,0e0h,0f8h,0e9h,020h	;9e2b
	defb 0f6h,093h,09dh,02ch,0eah,0deh,092h,0e3h,0fdh,02ch,0b5h,0cah,0deh,0bbh,0ddh,02ch	;9e3b
	defb 0b6h,0deh,0b2h,0bch,0ach,041h,0e9h,0b8h,0d9h,0cfh,000h	;9e4b
; Y los nombres de las demas cosas
	defw 09e99h,3010	;9e56   3010
	defb 084h,0b6h,0deh,0b2h,0bch,0ach,020h,041h,0e9h,09ah,0e4h,02ch,091h,0f4h,09ch,092h	;9e5a   DATAガイシャ Aのこと,あやしいひとのこと,カップルのこと,したいのはっけんしゃ,ますだのしゃしん,いいじまのしゃしん
	defb 0ebh,0e4h,0e9h,09ah,0e4h,02ch,0b6h,0afh,0cch,0dfh,0d9h,0e9h,09ah,0e4h,02ch,09ch	;9e6a
	defb 0e0h,092h,0e9h,0eah,08fh,099h,0fdh,09ch,08ch,02ch,0efh,09dh,0e0h,0deh,0e9h,09ch	;9e7a
	defb 08ch,09ch,0fdh,02ch,092h,092h,09ch,0deh,0efh,0e9h,09ch,08ch,09ch,0fdh,000h	;9e8a
; Y los nombres de las demas cosas
	defw 09ed4h,3020	;9e99   3020
	defb 084h,09ch,0f7h,097h,0e9h,09ch,08ch,09ch,0fdh,02ch,09ch,08ch,09ch,0fdh,041h,02ch	;9e9d   DATAしらきのしゃしん,しゃしんA,まちなみ,はんにんらしい ひと,みせのひと,ふね,せんいん,トドワラのこと
	defb 0efh,0e1h,0e5h,0f0h,02ch,0eah,0fdh,0e6h,0fdh,0f7h,09ch,092h,020h,0ebh,0e4h,02ch	;9ead
	defb 0f0h,09eh,0e9h,0ebh,0e4h,02ch,0ech,0e8h,02ch,09eh,0fdh,092h,0fdh,02ch,0c4h,0c4h	;9ebd
	defb 0deh,0dch,0d7h,0e9h,09ah,0e4h,000h	;9ecd
; Y los nombres de las demas cosas
	defw 09f13h,3030	;9ed4   3030
	defb 084h,020h,042h,09ah,0e9h,020h,09ch,08ch,09ch,0fdh,02ch,0f0h,09eh,0e9h,020h,0e5h	;9ed8   DATA Bこの しゃしん,みせの なか,なにか オミヤゲ,りょかんのこと,ペナント,おかみ,やどちょう,ばんとう
	defb 096h,02ch,0e5h,0e6h,096h,020h,0b5h,0d0h,0d4h,0b9h,0deh,02ch,0f8h,08eh,096h,0fdh	;9ee8
	defb 0e9h,09ah,0e4h,02ch,0cdh,0dfh,0c5h,0ddh,0c4h,02ch,095h,096h,0f0h,02ch,0f4h,0e4h	;9ef8
	defb 0deh,0e1h,08eh,093h,02ch,0eah,0deh,0fdh,0e4h,093h,000h	;9f08
; Y los nombres de las demas cosas
	defw 09f3ch,3040	;9f13   3040
	defb 084h,0b9h,0deh,0b2h,0bch,0ach,02ch,0eeh,0e0h,0f9h,0efh,0e1h,02ch,0f0h,09dh,0deh	;9f17   DATAゲイシャ,ほたるまち,みずうみ,かんこうきゃく,まきこ,かんばん
	defb 093h,0f0h,02ch,096h,0fdh,09ah,093h,097h,08ch,098h,02ch,0efh,097h,09ah,02ch,096h	;9f27
	defb 0fdh,0eah,0deh,0fdh,000h	;9f37
; Los diez verbos
	defw 09f6ah,3050	;9f3c   3050
	defb 084h,092h,099h,02ch,09ch,0f7h,0edh,0deh,0fbh,02ch,09bh,096h,0deh,09eh,02ch,097h	;9f40   DATAいけ,しらべろ,さがせ,ききこみ,きけ,とれ,みろ,みせろ,よべ,でんわ
	defb 097h,09ah,0f0h,02ch,097h,099h,02ch,0e4h,0fah,02ch,0f0h,0fbh,02ch,0f0h,09eh,0fbh	;9f50
	defb 02ch,0f6h,0edh,0deh,02ch,0e3h,0deh,0fdh,0fch,000h	;9f60

al_parar:
; Lo que haria CTRL y STOP: pitar
	defw 09f72h,10000	;9f6a   10000
	defb 0c0h,03ah,08eh,000h	;9f6e   BEEP:RETURN

; No hay mas lineas
	defw 00000h	;9f72

; Memoria del autor: el nombre de sus ficheros (ACT3MSX.BAS) y el principio del programa, repetido
resto_1:
	defb 008h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ch,000h,089h,09fh,010h	;9f74
	defb 027h,0c0h,03ah,08eh,000h,000h,000h,0fch,000h,095h,09fh,010h,027h,0c0h,03ah,08eh	;9f84
	defb 000h,000h,000h,002h,041h,000h,000h,000h,003h,055h,000h,001h,0cfh,080h,002h,049h	;9f94
	defb 000h,002h,000h,002h,053h,043h,001h,000h,002h,059h,000h,000h,000h,003h,049h,000h	;9fa4
	defb 004h,06fh,081h,002h,050h,041h,000h,0c5h,002h,055h,000h,000h,000h,003h,056h,000h	;9fb4
	defb 024h,000h,001h,00bh,000h,000h,000h,000h,002h,064h,09fh,005h,067h,09fh,004h,06dh	;9fc4
	defb 09fh,004h,072h,09fh,002h,077h,09fh,002h,07ah,09fh,002h,07dh,09fh,003h,080h,09fh	;9fd4
	defb 003h,084h,09fh,004h,088h,09fh,003h,04fh,000h,0abh,000h,001h,038h,000h,000h,000h	;9fe4
	defb 000h,007h,0c4h,09dh,009h,0cch,09dh,007h,0d6h,09dh,005h,0deh,09dh,006h,0e4h,09dh	;9ff4
	defb 008h,0ebh,09dh,009h,0f4h,09dh,004h,003h,09eh,005h,008h,09eh,006h,00eh,09eh,004h	;a004
	defb 015h,09eh,008h,01ah,09eh,006h,023h,09eh,003h,02ah,09eh,003h,02eh,09eh,007h,032h	;a014
	defb 09eh,007h,03fh,09eh,007h,047h,09eh,004h,04fh,09eh,004h,054h,09eh,008h,059h,09eh	;a024
	defb 005h,062h,09eh,005h,068h,09eh,00ah,06eh,09eh,00ah,07eh,09eh,009h,089h,09eh,008h	;a034
	defb 093h,09eh,00ah,09ch,09eh,009h,0a7h,09eh,00ah,0b1h,09eh,008h,0c1h,09eh,005h,0cah	;a044
	defb 09eh,004h,0d0h,09eh,00ah,0d5h,09eh,005h,0e0h,09eh,002h,0e6h,09eh,004h,0e9h,09eh	;a054
	defb 008h,0eeh,09eh,008h,0fdh,09eh,006h,006h,09fh,009h,00dh,09fh,007h,017h,09fh,005h	;a064
	defb 01fh,09fh,003h,025h,09fh,006h,029h,09fh,005h,030h,09fh,005h,03bh,09fh,005h,041h	;a074
	defb 09fh,005h,047h,09fh,007h,04dh,09fh,003h,055h,09fh,005h,059h,09fh,000h,000h,000h	;a084
	defb 000h,000h,000h,000h,000h,000h,002h,056h,053h,019h,000h,001h,00bh,000h,000h,000h	;a094
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a0a4
	defb 000h,000h,000h,000h,002h,04fh,053h,019h,000h,001h,00bh,000h,000h,000h,000h,000h	;a0b4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a0c4
	defb 000h,000h,000h,04fh,053h,019h,000h,001h,00bh,000h,000h,000h,000h,000h,000h,000h	;a0d4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a0e4
	defb 000h,005h,047h,09fh,007h,04dh,09fh,003h,055h,09fh,005h,059h,09fh,000h,000h,000h	;a0f4
	defb 000h,000h,000h,000h,000h,000h,002h,056h,053h,019h,000h,001h,00bh,000h,000h,000h	;a104
	defb 001h,000h,002h,000h,003h,000h,004h,000h,005h,000h,007h,000h,008h,000h,009h,000h	;a114
	defb 00ah,000h,000h,000h,002h,04fh,053h,019h,000h,001h,00bh,000h,000h,000h,02eh,000h	;a124
	defb 02fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a134
	defb 000h,000h,048h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a144
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a154
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a164
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,052h,0ffh,0ffh,0ffh,0ffh	;a174
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a184
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a194
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a1a4
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	;a1b4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a1c4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a1d4
	defb 000h,000h,000h,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h	;a1e4
	defb 0a8h,047h,002h,0c7h,0fch,080h,0a8h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h	;a1f4
	defb 05fh,026h,060h,042h,007h,092h,0f3h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0e5h,05fh,0e5h	;a204
	defb 05fh,0e5h,05fh,0b1h,05fh,026h,060h,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h	;a214
	defb 007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh,0fdh,092h	;a224
	defb 0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,004h,0f3h,0c0h,004h,084h,002h,0c0h	;a234
	defb 0f1h,010h,002h,0a8h,0a8h,080h,0a8h,004h,0f3h,0c7h,0fch,042h,007h,082h,004h,022h	;a244
	defb 0fbh,0c0h,004h,084h,002h,0c0h,0f1h,010h,002h,0a8h,0a8h,0f3h,008h,0e5h,05fh,0e5h	;a254
	defb 05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h,0a8h,047h	;a264
	defb 002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h,0a0h,047h,002h,0c7h	;a274
	defb 0fch,080h,0a0h,024h,012h,0aeh,00ch,002h,00dh,08bh,0f3h,091h,0e2h,0a4h,0a0h,080h	;a284
	defb 0a0h,008h,0f7h,04ch,01ah,036h,01ah,05ch,0e8h,0a8h,0a8h,09eh,0a2h,0ffh,0e7h,03fh	;a294
	defb 05dh,040h,0e8h,097h,003h,097h,032h,025h,0f4h,073h,04ch,077h,000h,091h,048h,0aah	;a2a4
	defb 008h,077h,09fh,001h,046h,000h,000h,000h,020h,032h,034h,020h,034h,020h,033h,020h	;a2b4
	defb 032h,020h,031h,0cdh,0ceh,0cfh,0d0h,038h,020h,031h,030h,020h,039h,020h,038h,020h	;a2c4
	defb 037h,020h,036h,020h,035h,020h,034h,020h,033h,020h,032h,020h,031h,033h,020h,034h	;a2d4
	defb 020h,033h,020h,032h,020h,031h,0b2h,0b4h,0b5h,0b8h,031h,020h,031h,030h,020h,039h	;a2e4
	defb 020h,038h,020h,037h,020h,036h,020h,035h,020h,034h,020h,033h,020h,039h,020h,039h	;a2f4
	defb 020h,038h,020h,037h,020h,036h,020h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0e5h,05fh,0e5h	;a304
	defb 05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h	;a314
	defb 05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h	;a324
	defb 0fch,080h,0a8h,008h,0f3h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h	;a334
	defb 007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,0e5h,05fh,0e5h	;a344
	defb 05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h	;a354
	defb 0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,004h	;a364
	defb 0f3h,0c0h,004h,084h,002h,0c0h,0f1h,010h,002h,0a8h,0a8h,0f3h,008h,0e5h,05fh,0e5h	;a374
	defb 05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h	;a384
	defb 0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,024h	;a394
	defb 012h,0aeh,00ch,002h,00dh,000h,002h,000h,004h,010h,001h,001h,001h,09ch,0e2h,075h	;a3a4
	defb 045h,0fch,068h,0edh,0a3h,096h,09fh,092h,0f3h,010h,0a0h,0edh,0a3h,097h,09fh,0f3h	;a3b4
	defb 06bh,042h,000h,024h,06bh,097h,09fh,0dbh,062h,0f3h,062h,001h,046h,000h,000h,000h	;a3c4
	defb 04dh,053h,047h,033h,041h,043h,054h,033h,04dh,053h,058h,02eh,042h,041h,053h,026h	;a3d4
	defb 068h,043h,035h,030h,030h,0edh,0a3h,0f6h,0a4h,000h,091h,0e2h,000h,000h,000h,000h	;a3e4
	defb 000h,000h,0ffh,019h,080h,001h,000h,03ah,08fh,0e6h,073h,061h,076h,065h,022h,061h	;a3f4
	defb 063h,074h,033h,06dh,073h,078h,02eh,062h,061h,073h,000h,02ch,080h,00ah,000h,092h	;a404
	defb 01ch,02ch,001h,02ch,00ch,0ffh,0a5h,03ah,0ach,020h,041h,0f2h,05ah,000h,038h,080h	;a414
	defb 014h,000h,041h,0efh,0ddh,012h,028h,011h,029h,000h,069h,080h,019h,000h,03ah,08fh	;a424
	defb 0e6h,04fh,04eh,020h,053h,054h,04fh,050h,020h,047h,04fh,053h,055h,042h,020h,031h	;a434
	defb 030h,030h,030h,030h,03ah,053h,054h,04fh,050h,020h,04fh,04eh,03ah,050h,04fh,04bh	;a444
	defb 045h,020h,026h,048h,046h,042h,042h,031h,02ch,030h,000h,076h,080h,01eh,000h,097h	;a454
	defb 020h,0ddh,011h,0efh,00ch,000h,0c2h,000h,083h,080h,028h,000h,097h,020h,0ddh,012h	;a464
	defb 0efh,00ch,003h,0c2h,000h,090h,080h,032h,000h,097h,020h,0ddh,013h,0efh,00ch,006h	;a474
	defb 0c2h,000h,09dh,080h,03ch,000h,097h,020h,0ddh,014h,0efh,00ch,056h,001h,000h,0aeh	;a484
	defb 080h,046h,000h,0c5h,013h,03ah,0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,000h	;a494
	defb 0c4h,080h,050h,000h,0b0h,022h,047h,052h,050h,03ah,022h,082h,020h,09ch,0b3h,020h	;a4a4
	defb 041h,053h,020h,023h,012h,000h,0d3h,080h,05ah,000h,055h,024h,0efh,0ddh,012h,028h	;a4b4
	defb 022h,07eh,022h,029h,000h,0f4h,080h,064h,000h,086h,056h,024h,028h,00fh,00ah,029h	;a4c4
	defb 02ch,04fh,024h,028h,00fh,037h,029h,02ch,056h,053h,028h,00fh,00ah,029h,02ch,04fh	;a4d4
	defb 053h,028h,00fh,00ah,029h,000h,00eh,081h,06eh,000h,08ch,00eh,0a4h,00bh,03ah,082h	;a4e4
	defb 049h,0efh,000h,000h,000h,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a4f4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a504
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a514
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a524
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a534
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a544
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a554
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a564
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a574
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a584
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a594
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5a4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5b4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5c4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5d4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5e4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh	;a5f4

; ===== LOS MENSAJES. Acaban en cero; el numero es el que usa el BASIC con USR =====
mensaje_0:
	defb 000h	;a600   vacio
; 1: Con este van cuatro muertos. ¿Qué está pasando en este caso?
mensaje_1:
	defb 0a2h,09ah,0fah,0e3h,0deh,034h,0e6h,0fdh,0f2h,0e9h,020h,09ch,0e0h,092h,0e3h,0deh	;a601   「これで4にんめの したいです.この じけんは いったい どうなっているんでしょうか?
	defb 09dh,02eh,09ah,0e9h,020h,09ch,0deh,099h,0fdh,0eah,020h,092h,08fh,0e0h,092h,020h	;a611
	defb 0e4h,0deh,093h,0e5h,08fh,0e3h,092h,0f9h,0fdh,0e3h,0deh,09ch,08eh,093h,096h,03fh	;a621
	defb 000h	;a631
; 2: Tiene una media de mujer atada al cuello. Es un hombre de unos 30 años.
mensaje_2:
	defb 0a2h,098h,0ebh,0deh,0e6h,020h,095h,0fdh,0e5h,0f3h,0e9h,0e9h,020h,0bdh,0c4h,0afh	;a632   「くびに おんなものの ストッキングが まかれています.30さいくらいの おとこです
	defb 0b7h,0ddh,0b8h,0deh,096h,0deh,020h,0efh,096h,0fah,0e3h,092h,0efh,09dh,02eh,033h	;a642
	defb 030h,09bh,092h,098h,0f7h,092h,0e9h,020h,095h,0e4h,09ah,0e3h,0deh,09dh,000h	;a652
; 3: Casi como en el puerto de Abashiri: le apretaron el cuello con la media y le metieron la cara en el agua.
mensaje_3:
	defb 0a2h,091h,0eah,0deh,09ch,0f8h,09ah,093h,0e9h,0e4h,097h,0e4h,020h,0eeh,0eeh,0deh	;a661   「あばしりこうのときと ほぼおなじてぐちですね.ストッキングで くびをしめながら みずのなかに かおを おしこんで ころしたようです
	defb 095h,0e5h,09ch,0deh,0e3h,098h,0deh,0e1h,0e3h,0deh,09dh,0e8h,02eh,0bdh,0c4h,0afh	;a671
	defb 0b7h,0ddh,0b8h,0deh,0e3h,0deh,020h,098h,0ebh,0deh,086h,09ch,0f2h,0e5h,096h,0deh	;a681
	defb 0f7h,020h,0f0h,09dh,0deh,0e9h,0e5h,096h,0e6h,020h,096h,095h,086h,020h,095h,09ch	;a691
	defb 09ah,0fdh,0e3h,0deh,020h,09ah,0fbh,09ch,0e0h,0f6h,093h,0e3h,0deh,09dh,000h	;a6a1
; 4: En los bolsillos no hay nada que diga quién es.
mensaje_4:
	defb 0a2h,0ceh,0dfh,0b9h,0afh,0c4h,0e6h,020h,0f0h,0f3h,0e4h,096h,0deh,0fch,096h,0f9h	;a6b0   「ポケットに みもとがわかるようなものは はいっていません
	defb 0f6h,093h,0e5h,0f3h,0e9h,0eah,020h,0eah,092h,08fh,0e3h,092h,0efh,09eh,0fdh,000h	;a6c0
; 5: Una media corriente, no creo que nos diga gran cosa. Pero es la primera vez que dejan el arma. ¿Tendría prisa el asesino?
mensaje_5:
	defb 0a2h,09ah,0deh,098h,0ech,0e2h,093h,0e9h,0bdh,0c4h,0afh,0b7h,0ddh,0b8h,0deh,0e3h	;a6d0   「ごくふつうのストッキングで たいした てがかりには ならないとおもいます.しかし ころしに つかわれたものが のこされていたのは これがはじめてです.はんにんも あせっているのでしょうか..
	defb 0deh,020h,0e0h,092h,09ch,0e0h,020h,0e3h,096h,0deh,096h,0f8h,0e6h,0eah,020h,0e5h	;a6e0
	defb 0f7h,0e5h,092h,0e4h,095h,0f3h,092h,0efh,09dh,02eh,09ch,096h,09ch,020h,09ah,0fbh	;a6f0
	defb 09ch,0e6h,020h,0e2h,096h,0fch,0fah,0e0h,0f3h,0e9h,096h,0deh,020h,0e9h,09ah,09bh	;a700
	defb 0fah,0e3h,092h,0e0h,0e9h,0eah,020h,09ah,0fah,096h,0deh,0eah,09ch,0deh,0f2h,0e3h	;a710
	defb 0e3h,0deh,09dh,02eh,0eah,0fdh,0e6h,0fdh,0f3h,020h,091h,09eh,08fh,0e3h,092h,0f9h	;a720
	defb 0e9h,0e3h,0deh,09ch,08eh,093h,096h,02eh,02eh,000h	;a730
; 6: No creo que nadie viera el crimen, pero quizá alguien del aparcamiento viera con quién iba.
mensaje_6:
	defb 0a2h,09ah,0fbh,09ch,0e9h,020h,099h,0deh,0fdh,0eah,0deh,086h,020h,0f0h,0e0h,0ebh	;a73a   「ころしの げんばを みたひとが いるとは おもえませんが ガイシャと いっしょに いたものを みたひとが ちゅうしゃじょうのほうに いるかもしれませんね
	defb 0e4h,096h,0deh,020h,092h,0f9h,0e4h,0eah,020h,095h,0f3h,094h,0efh,09eh,0fdh,096h	;a74a
	defb 0deh,020h,0b6h,0deh,0b2h,0bch,0ach,0e4h,020h,092h,08fh,09ch,08eh,0e6h,020h,092h	;a75a
	defb 0e0h,0f3h,0e9h,086h,020h,0f0h,0e0h,0ebh,0e4h,096h,0deh,020h,0e1h,08dh,093h,09ch	;a76a
	defb 08ch,09ch,0deh,08eh,093h,0e9h,0eeh,093h,0e6h,020h,092h,0f9h,096h,0f3h,09ch,0fah	;a77a
	defb 0efh,09eh,0fdh,0e8h,000h	;a78a
; 7: El arma es la media del cuello. No hay nada que buscar.
mensaje_7:
	defb 0a2h,097h,08eh,093h,097h,0eah,020h,09ch,0e0h,092h,0e9h,020h,098h,0ebh,0deh,0e6h	;a78f   「きょうきは したいの くびに まかれた ストッキングです.さがすまでも ありません
	defb 020h,0efh,096h,0fah,0e0h,020h,0bdh,0c4h,0afh,0b7h,0ddh,0b8h,0deh,0e3h,0deh,09dh	;a79f
	defb 02eh,09bh,096h,0deh,09dh,0efh,0e3h,0deh,0f3h,020h,091h,0f8h,0efh,09eh,0fdh,000h	;a7af
; 8: Aquí solo hay gente de la policía.
mensaje_8:
	defb 0a2h,09ah,09ah,0e6h,092h,0f9h,0e9h,0eah,020h,099h,092h,09bh,0e2h,096h,0fdh,099h	;a7bf   「ここにいるのは けいさつかんけいしゃ だけです
	defb 092h,09ch,08ch,020h,0e0h,0deh,099h,0e3h,0deh,09dh,000h	;a7cf
; 9: ¿A quién le pregunto?
mensaje_9:
	defb 0a2h,0e0h,0deh,0fah,0e6h,020h,097h,099h,0e4h,020h,092h,093h,0e9h,0e3h,0deh,09dh	;a7da   「だれに きけと いうのですか?
	defb 096h,03fh,000h	;a7ea
; 10: Entendido, la hago. Como no sabemos cómo se llama, recuérdela como «foto A».
mensaje_10:
	defb 0a2h,0fch,096h,0f8h,0efh,09ch,0e0h,02eh,0e3h,0deh,0eah,020h,0e4h,0f8h,0efh,09dh	;a7ed   「わかりました.では とります.いまのところ なまえがわからないので'しゃしんA'と おぼえておいてください
	defb 02eh,092h,0efh,0e9h,0e4h,09ah,0fbh,020h,0e5h,0efh,094h,096h,0deh,0fch,096h,0f7h	;a7fd
	defb 0e5h,092h,0e9h,0e3h,0deh,027h,09ch,08ch,09ch,0fdh,041h,027h,0e4h,020h,095h,0eeh	;a80d
	defb 0deh,094h,0e3h,095h,092h,0e3h,098h,0e0h,0deh,09bh,092h,000h	;a81d
; 11: Eso es para el laboratorio. Las pruebas no se tocan.
mensaje_11:
	defb 0a2h,09fh,0fah,0eah,020h,0b6h,0ddh,0bch,0b7h,0e6h,020h,0efh,0fch,09ch,0efh,09dh	;a829   「それは カンシキに まわします. しょうこひんの しぶつかは できませんよ
	defb 02eh,020h,09ch,08eh,093h,09ah,0ebh,0fdh,0e9h,020h,09ch,0ech,0deh,0e2h,096h,0eah	;a839
	defb 020h,0e3h,0deh,097h,0efh,09eh,0fdh,0f6h,000h	;a849
; 12: Por la rigidez, lleva muerto dos días.
mensaje_12:
	defb 0a2h,09ch,0e0h,092h,0e9h,020h,09ah,093h,0e1h,08eh,098h,09ch,0deh,08eh,093h,0e0h	;a852   「したいの こうちょくじょうたい からいって しご2カ というところです
	defb 092h,020h,096h,0f7h,092h,08fh,0e3h,020h,09ch,09ah,0deh,032h,0b6h,020h,0e4h,092h	;a862
	defb 093h,0e4h,09ah,0fbh,0e3h,0deh,09dh,000h	;a872
; 13: No es como en verano: ahora no hay casi nadie.
mensaje_13:
	defb 0a2h,0e5h,0e2h,0e9h,020h,096h,0fdh,09ah,093h,0bch,0b0h,0bdh,0deh,0ddh,0e4h,020h	;a87a   「なつの かんこうシーズンと ちがって いまは ひとかげもなく おとずれるひとは まばらです
	defb 0e1h,096h,0deh,08fh,0e3h,020h,092h,0efh,0eah,020h,0ebh,0e4h,096h,099h,0deh,0f3h	;a88a
	defb 0e5h,098h,020h,095h,0e4h,09dh,0deh,0fah,0f9h,0ebh,0e4h,0eah,020h,0efh,0eah,0deh	;a89a
	defb 0f7h,0e3h,0deh,09dh,000h	;a8aa
; 14: ENSEÑAR es para enseñarle algo a alguien. Si lo quiere ver usted, ordene MIRAR.
mensaje_14:
	defb 0a2h,0f0h,09eh,0fbh,0eah,020h,0e0h,0deh,0fah,096h,0e6h,020h,0e5h,0e6h,096h,086h	;a8af   「みせろは だれかに なにかをみせる コマンドです.ボスがみたいときは 'みろ'と めいれいしてください
	defb 0f0h,09eh,0f9h,020h,0bah,0cfh,0ddh,0c4h,0deh,0e3h,0deh,09dh,02eh,0ceh,0deh,0bdh	;a8bf
	defb 096h,0deh,0f0h,0e0h,092h,0e4h,097h,0eah,020h,027h,0f0h,0fbh,027h,0e4h,020h,0f2h	;a8cf
	defb 092h,0fah,092h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,000h	;a8df
; 15: Son Kazuo Nakano y su mujer, Yumiko, los que encontraron el cadáver.
mensaje_15:
	defb 0a2h,09ch,0e0h,092h,086h,020h,0eah,08fh,099h,0fdh,09ch,0e0h,020h,0e5h,096h,0e9h	;a8ea   「したいを はっけんした なかの・かずおさんと つまの ゆみこさんです
	defb 0a5h,096h,09dh,0deh,095h,09bh,0fdh,0e4h,020h,0e2h,0efh,0e9h,020h,0f5h,0f0h,09ah	;a8fa
	defb 09bh,0fdh,0e3h,0deh,09dh,000h	;a90a
; 16: Nakano: Sí, estamos de viaje de novios. Menudo susto al encontrarlo. Qué mala pata...
mensaje_16:
	defb 0e5h,096h,0e9h,0a2h,094h,094h,020h,09ch,0fdh,09ah,0fdh,0f8h,08eh,09ah,093h,0e3h	;a910   なかの「ええ しんこんりょこうで きたんですけどね みつけたときは あせりましたよ.まったく ついてないとゆーか..
	defb 0deh,020h,097h,0e0h,0fdh,0e3h,0deh,09dh,099h,0e4h,0deh,0e8h,020h,0f0h,0e2h,099h	;a920
	defb 0e0h,0e4h,097h,0eah,020h,091h,09eh,0f8h,0efh,09ch,0e0h,0f6h,02eh,0efh,08fh,0e0h	;a930
	defb 098h,020h,0e2h,092h,0e3h,0e5h,092h,0e4h,0f5h,0b0h,096h,02eh,02eh,000h	;a940
; 17: Yumiko: ¡Ya te dije yo que fuéramos a Hawái!
mensaje_17:
	defb 0f5h,0f0h,09ah,0a2h,0e0h,0deh,096h,0f7h,020h,091h,0e0h,09ch,096h,0deh,020h,09ch	;a94e   ゆみこ「だから あたしが しんこんりょこうは ハワイにしよって いったじゃないっ!
	defb 0fdh,09ah,0fdh,0f8h,08eh,09ah,093h,0eah,020h,0cah,0dch,0b2h,0e6h,09ch,0f6h,08fh	;a95e
	defb 0e3h,020h,092h,08fh,0e0h,09ch,0deh,08ch,0e5h,092h,08fh,021h,000h	;a96e
; 18: Nakano: Perdona, Yumiko... Señor policía, ¿podemos irnos ya? Vamos, Yumiko.
mensaje_18:
	defb 0e5h,096h,0e9h,0a2h,09ah,0deh,0f2h,0fdh,0f6h,02eh,02eh,0f5h,0f0h,09ah,02eh,02eh	;a97b   なかの「ごめんよ..ゆみこ...けいじさん もういいでしょう.いこう ゆみこ
	defb 02eh,099h,092h,09ch,0deh,09bh,0fdh,020h,0f3h,093h,092h,092h,0e3h,0deh,09ch,08eh	;a98b
	defb 093h,02eh,092h,09ah,093h,020h,0f5h,0f0h,09ah,000h	;a99b
mensaje_19:
	defb 0f2h,000h	;a9a5   no lo pide nadie
; 20: Esos dos no saben nada. Si insistimos, se van a hartar.
mensaje_20:
	defb 0a2h,091h,0e9h,020h,0ech,0e0h,0f8h,0eah,020h,0e5h,0e6h,0f3h,020h,09ch,0f7h,0e5h	;a9a7   「あの ふたりは なにも しらないようです.あんまり しつこいと いやがられますよ
	defb 092h,0f6h,093h,0e3h,0deh,09dh,02eh,091h,0fdh,0efh,0f8h,020h,09ch,0e2h,09ah,092h	;a9b7
	defb 0e4h,020h,092h,0f4h,096h,0deh,0f7h,0fah,0efh,09dh,0f6h,000h	;a9c7
; 21: Por aquí no veo ningún teléfono.
mensaje_21:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e6h,020h,0e3h,0deh,0fdh,0fch,0eah,020h,0f0h,091h	;a9d3   「このあたりに でんわは みあたりません
	defb 0e0h,0f8h,0efh,09eh,0fdh,000h	;a9e3
; 22: Es el puesto del aparcamiento. Hay una señora atendiendo.
mensaje_22:
	defb 0a2h,0e1h,08dh,093h,09ch,08ch,09ch,0deh,08eh,093h,0e9h,020h,0eah,0deh,092h,0e3h	;a9e9   「ちゅうしゃじょうの ばいてんです. みせのひとがいます
	defb 0fdh,0e3h,0deh,09dh,02eh,020h,0f0h,09eh,0e9h,0ebh,0e4h,096h,0deh,092h,0efh,09dh	;a9f9
	defb 000h	;aa09
; 23: Venden leche y guiso caliente. Nada sospechoso.
mensaje_23:
	defb 0a2h,097h,0deh,08dh,093h,0e6h,08dh,093h,0f4h,020h,095h,0e3h,0deh,0fdh,086h,093h	;aa0a   「ぎゅうにゅうや おでんをうっています.とくに あやしいところは ありません
	defb 08fh,0e3h,092h,0efh,09dh,02eh,0e4h,098h,0e6h,020h,091h,0f4h,09ch,092h,0e4h,09ah	;aa1a
	defb 0fbh,0eah,020h,091h,0f8h,0efh,09eh,0fdh,000h	;aa2a
; 24: Una señora con cara de buena persona. Nada raro.
mensaje_24:
	defb 0a2h,0ebh,0e4h,0e9h,020h,0f6h,09bh,09fh,093h,0e5h,0b5h,0cah,0deh,0bbh,0ddh,0e3h	;aa33   「ひとの よさそうなオバサンで ふしんなところは ありません
	defb 0deh,020h,0ech,09ch,0fdh,0e5h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h,0efh,09eh,0fdh	;aa43
	defb 000h	;aa53
; 25: Solo están nuestro coche y el de la pareja. El asesino ya se habrá ido.
mensaje_25:
	defb 0a2h,0b8h,0d9h,0cfh,0eah,020h,0fch,0fah,0fch,0fah,0e9h,0e4h,020h,0b6h,0afh,0cch	;aa54   「クルマは われわれのと カップルのだけです.もう はんにんが のっていったのではないでしょうか
	defb 0dfh,0d9h,0e9h,0e0h,0deh,099h,0e3h,0deh,09dh,02eh,0f3h,093h,020h,0eah,0fdh,0e6h	;aa64
	defb 0fdh,096h,0deh,020h,0e9h,08fh,0e3h,092h,08fh,0e0h,0e9h,0e3h,0deh,0eah,0e5h,092h	;aa74
	defb 0e3h,0deh,09ch,08eh,093h,096h,000h	;aa84
; 26: Solo está esa señora. ¿Le preguntamos algo?
mensaje_26:
	defb 0a2h,09ah,09ah,0e6h,0eah,020h,091h,0e9h,0b5h,0cah,0deh,0bbh,0ddh,09ch,096h,020h	;aa8b   「ここには あのオバサンしか いませんが なにか きいてみますか
	defb 092h,0efh,09eh,0fdh,096h,0deh,020h,0e5h,0e6h,096h,020h,097h,092h,0e3h,0f0h,0efh	;aa9b
	defb 09dh,096h,000h	;aaab
mensaje_27:
	defb 023h,007h,000h	;aaae   el mismo que el 7
; 28: Cuando está claro a quién, ordene PREGUNTAR.
mensaje_28:
	defb 0a2h,097h,098h,0ebh,0e4h,096h,0deh,020h,0eah,08fh,097h,0f8h,09ch,0e3h,092h,0f9h	;aab1   「きくひとが はっきりしているときは 'きけ'と めいれいしてください
	defb 0e4h,097h,0eah,020h,027h,097h,099h,027h,0e4h,020h,0f2h,092h,0fah,092h,09ch,0e3h	;aac1
	defb 098h,0e0h,0deh,09bh,092h,000h	;aad1
; 29: Señora: A mí me da miedo y no he ido a verlo. ¿Pasó por mi puesto? Pero ¿cuál sería de todos?
mensaje_29:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,091h,0e0h,09ch,08ch,020h,09ah,0fch,092h,096h,0f7h	;aad7   オバサン「あたしゃ こわいから みにいってないけど そのひと うちに よっていったんですか? だけど いったい どのひとがそうなのか..?
	defb 020h,0f0h,0e6h,092h,08fh,0e3h,0e5h,092h,099h,0e4h,0deh,020h,09fh,0e9h,0ebh,0e4h	;aae7
	defb 020h,093h,0e1h,0e6h,020h,0f6h,08fh,0e3h,092h,08fh,0e0h,0fdh,0e3h,0deh,09dh,096h	;aaf7
	defb 03fh,020h,0e0h,0deh,099h,0e4h,0deh,020h,092h,08fh,0e0h,092h,020h,0e4h,0deh,0e9h	;ab07
	defb 0ebh,0e4h,096h,0deh,09fh,093h,0e5h,0e9h,096h,02eh,02eh,03fh,000h	;ab17
; 30: Señora: No he visto a nadie sospechoso.
mensaje_30:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,0e4h,098h,0e6h,020h,091h,0f4h,09ch,092h,0f6h,093h	;ab24   オバサン「とくに あやしいようなひとは みてませんねぇ
	defb 0e5h,0ebh,0e4h,0eah,020h,0f0h,0e3h,0efh,09eh,0fdh,0e8h,08ah,000h	;ab34
; 31: Señora: Ah, decían que venían del lago Akan. Ella tendría 24 o 25 años, con el pelo largo.
mensaje_31:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,091h,091h,020h,0e5h,0fdh,0e3h,0deh,0f3h,020h,091h	;ab41   オバサン「ああ なんでも あかんこのほうを まわってきて ここにきたとか..おんなのひとは 24、5くらいの かみの ながいひとでしたよ
	defb 096h,0fdh,09ah,0e9h,0eeh,093h,086h,020h,0efh,0fch,08fh,0e3h,097h,0e3h,020h,09ah	;ab51
	defb 09ah,0e6h,097h,0e0h,0e4h,096h,02eh,02eh,095h,0fdh,0e5h,0e9h,0ebh,0e4h,0eah,020h	;ab61
	defb 032h,034h,0a4h,035h,098h,0f7h,092h,0e9h,020h,096h,0f0h,0e9h,020h,0e5h,096h,0deh	;ab71
	defb 092h,0ebh,0e4h,0e3h,0deh,09ch,0e0h,0f6h,000h	;ab81
mensaje_32:
	defb 023h,017h,000h	;ab8a   el mismo que el 23
mensaje_33:
	defb 023h,018h,000h	;ab8d   el mismo que el 24
; 34: El aparcamiento es enorme. Si el asesino se fue sin pasar por el puesto, no me extraña que la señora no lo viera.
mensaje_34:
	defb 0a2h,0efh,0fch,0f8h,0eah,020h,0e4h,0e3h,0f3h,0ebh,0fbh,092h,020h,0e1h,08dh,093h	;ab90   「まわりは とてもひろい ちゅうしゃじょうです.はんにんが ばいてんに よらずに こっそりと かえったとしたら オバサンが きづかないのも うなずけます
	defb 09ch,08ch,09ch,0deh,08eh,093h,0e3h,0deh,09dh,02eh,0eah,0fdh,0e6h,0fdh,096h,0deh	;aba0
	defb 020h,0eah,0deh,092h,0e3h,0fdh,0e6h,020h,0f6h,0f7h,09dh,0deh,0e6h,020h,09ah,08fh	;abb0
	defb 09fh,0f8h,0e4h,020h,096h,094h,08fh,0e0h,0e4h,09ch,0e0h,0f7h,020h,0b5h,0cah,0deh	;abc0
	defb 0bbh,0ddh,096h,0deh,020h,097h,0e2h,0deh,096h,0e5h,092h,0e9h,0f3h,020h,093h,0e5h	;abd0
	defb 09dh,0deh,099h,0efh,09dh,000h	;abe0
; 35: De momento no veo por qué llamar por teléfono.
mensaje_35:
	defb 0a2h,092h,0efh,0e9h,0e4h,09ah,0fbh,020h,0e3h,0deh,0fdh,0fch,086h,096h,099h,0f9h	;abe6   「いまのところ でんわをかける ひつようせいは ないように おもわれますが
	defb 020h,0ebh,0e2h,0f6h,093h,09eh,092h,0eah,020h,0e5h,092h,0f6h,093h,0e6h,020h,095h	;abf6
	defb 0f3h,0fch,0fah,0efh,09dh,096h,0deh,000h	;ac06
; 36: Señora: Pues no me suena...
mensaje_36:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09bh,087h,020h,0f0h,095h,0eeh,0deh,094h,020h,091h	;ac0e   オバサン「さぁ みおぼえ ありませんが..
	defb 0f8h,0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;ac1e
mensaje_37:
	defb 023h,024h,000h	;ac27   el mismo que el 36
mensaje_38:
	defb 023h,024h,000h	;ac2a   el mismo que el 36
; 39: Señora: ¡Ay! ¿Han matado a este? Con lo bien que se llevaba la pareja...
mensaje_39:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,094h,0b0h,021h,020h,09ah,0e9h,0ebh,0e4h,096h,0deh	;ac2d   オバサン「えー! このひとが ころされたんですか? なかのよさそうな カップルだったのに..
	defb 020h,09ah,0fbh,09bh,0fah,0e0h,0fdh,0e3h,0deh,09dh,096h,03fh,020h,0e5h,096h,0e9h	;ac3d
	defb 0f6h,09bh,09fh,093h,0e5h,020h,0b6h,0afh,0cch,0dfh,0d9h,0e0h,0deh,08fh,0e0h,0e9h	;ac4d
	defb 0e6h,02eh,02eh,000h	;ac5d
; 40: Es Utoro, un pueblo a media península de Shiretoko.
mensaje_40:
	defb 0a2h,09ch,0fah,0e4h,09ah,0eah,0fdh,0e4h,093h,0e9h,020h,0e5h,096h,0eeh,0e4h,0deh	;ac61   「しれとこはんとうの なかほどにある ウトロの まちです
	defb 0e6h,091h,0f9h,020h,0b3h,0c4h,0dbh,0e9h,020h,0efh,0e1h,0e3h,0deh,09dh,000h	;ac71
; 41: El pueblo se ve triste. Será porque no es temporada.
mensaje_41:
	defb 0a2h,0e4h,0deh,09ah,0e4h,0e5h,098h,020h,09bh,0ebh,0deh,09ch,099h,0deh,0e5h,020h	;ac80   「どことなく さびしげな まちなみです. シーズン・オフだからかも しれませんが..
	defb 0efh,0e1h,0e5h,0f0h,0e3h,0deh,09dh,02eh,020h,0bch,0b0h,0bdh,0deh,0ddh,0a5h,0b5h	;ac90
	defb 0cch,0e0h,0deh,096h,0f7h,096h,0f3h,020h,09ch,0fah,0efh,09eh,0fdh,096h,0deh,02eh	;aca0
	defb 02eh,000h	;acb0
; 42: Por fuera no se ve nada raro...
mensaje_42:
	defb 0a2h,09fh,0e4h,096h,0f7h,020h,0f0h,0e0h,0e4h,09ah,0fbh,020h,0edh,0deh,0e2h,0e6h	;acb2   「そとから みたところ べつに かわったところは ありませんが..
	defb 020h,096h,0fch,08fh,0e0h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h,0efh,09eh,0fdh,096h	;acc2
	defb 0deh,02eh,02eh,000h	;acd2
; 43: Solo sabemos que es una mujer de pelo largo, ¿cómo la buscamos?
mensaje_43:
	defb 0a2h,096h,0f0h,0e9h,0e5h,096h,0deh,092h,020h,09ch,0deh,08eh,09eh,092h,0e4h,09ch	;acd6   「かみのながい じょせいとしか わからないのに さがせといわれても..
	defb 096h,020h,0fch,096h,0f7h,0e5h,092h,0e9h,0e6h,020h,09bh,096h,0deh,09eh,0e4h,092h	;ace6
	defb 0fch,0fah,0e3h,0f3h,02eh,02eh,000h	;acf6
; 44: No sabemos ni el color ni la forma del coche. ¿Cómo lo busco?
mensaje_44:
	defb 0a2h,0b8h,0d9h,0cfh,0e9h,020h,092h,0fbh,0f3h,020h,096h,0e0h,0e1h,0f3h,020h,0fch	;acfd   「クルマの いろも かたちも わかってなくて どうやって さがすのですか?
	defb 096h,08fh,0e3h,0e5h,098h,0e3h,020h,0e4h,0deh,093h,0f4h,08fh,0e3h,020h,09bh,096h	;ad0d
	defb 0deh,09dh,0e9h,0e3h,0deh,09dh,096h,03fh,000h	;ad1d
; 45: Sin saber nada, no se puede buscar.
mensaje_45:
	defb 0a2h,0e5h,0e6h,0f3h,020h,0fch,096h,0f7h,0e5h,092h,0e9h,0e6h,020h,09bh,096h,0deh	;ad26   「なにも わからないのに さがすのは ムリです
	defb 09dh,0e9h,0eah,020h,0d1h,0d8h,0e3h,0deh,09dh,000h	;ad36
; 46: Esta es la tienda de recuerdos más grande del pueblo. Casi todos los turistas pasan por aquí.
mensaje_46:
	defb 0a2h,09ah,09ah,0e9h,020h,0f0h,09eh,096h,0deh,020h,0efh,0e1h,092h,0e1h,0eah,0deh	;ad40   「ここの みせが まちいちばんの みやげやで たいていの かんこうきゃくが ここに くるとのことです
	defb 0fdh,0e9h,020h,0f0h,0f4h,099h,0deh,0f4h,0e3h,0deh,020h,0e0h,092h,0e3h,092h,0e9h	;ad50
	defb 020h,096h,0fdh,09ah,093h,097h,08ch,098h,096h,0deh,020h,09ah,09ah,0e6h,020h,098h	;ad60
	defb 0f9h,0e4h,0e9h,09ah,0e4h,0e3h,0deh,09dh,000h	;ad70
; 47: No veo nada que fotografiar.
mensaje_47:
	defb 0a2h,09ah,09ah,0e6h,0eah,020h,0e4h,0f9h,0f6h,093h,0e5h,0f3h,0e9h,0eah,020h,0f0h	;ad79   「ここには とるようなものは みあたりませんが
	defb 091h,0e0h,0f8h,0efh,09eh,0fdh,096h,0deh,000h	;ad89
; 48: He enseñado las fotos a la gente de aquí, y solo han reconocido la de Shiraki: «¿No es uno que andaba vendiendo por aquí poco después de la guerra?».
mensaje_48:
	defb 0a2h,0e4h,095h,0f8h,09dh,096h,0deh,0f8h,0e9h,020h,09ch,0deh,0f3h,0e4h,0e9h,0ebh	;ad92   「とおりすがりの じもとのひとに しゃしんを みせたところ しらきの しゃしんだけに はんのうして 'このひとは せんご まもなく このあたりで ぎょうしょうしてた ひとじゃないか'と はなして くれました
	defb 0e4h,0e6h,020h,09ch,08ch,09ch,0fdh,086h,020h,0f0h,09eh,0e0h,0e4h,09ah,0fbh,020h	;ada2
	defb 09ch,0f7h,097h,0e9h,020h,09ch,08ch,09ch,0fdh,0e0h,0deh,099h,0e6h,020h,0eah,0fdh	;adb2
	defb 0e9h,093h,09ch,0e3h,020h,027h,09ah,0e9h,0ebh,0e4h,0eah,020h,09eh,0fdh,09ah,0deh	;adc2
	defb 020h,0efh,0f3h,0e5h,098h,020h,09ah,0e9h,091h,0e0h,0f8h,0e3h,0deh,020h,097h,0deh	;add2
	defb 08eh,093h,09ch,08eh,093h,09ch,0e3h,0e0h,020h,0ebh,0e4h,09ch,0deh,08ch,0e5h,092h	;ade2
	defb 096h,027h,0e4h,020h,0eah,0e5h,09ch,0e3h,020h,098h,0fah,0efh,09ch,0e0h,000h	;adf2
; 49: Dicen que aquel vendedor, un buen día, se hizo con un dineral y se fue a Tokio.
mensaje_49:
	defb 0a2h,0e5h,0fdh,0e3h,0deh,0f3h,020h,09fh,0e9h,020h,097h,0deh,08eh,093h,09ch,08eh	;ae01   「なんでも その ぎょうしょうにんは あるひ とつぜん たいきんをつかみ とうきょうに でていったとか...
	defb 093h,0e6h,0fdh,0eah,020h,091h,0f9h,0ebh,020h,0e4h,0e2h,09eh,0deh,0fdh,020h,0e0h	;ae11
	defb 092h,097h,0fdh,086h,0e2h,096h,0f0h,020h,0e4h,093h,097h,08eh,093h,0e6h,020h,0e3h	;ae21
	defb 0deh,0e3h,092h,08fh,0e0h,0e4h,096h,02eh,02eh,02eh,000h	;ae31
; 50: Jefe, ¿no será más rápido ir a la tienda que llamarle?
mensaje_50:
	defb 0a2h,0ceh,0deh,0bdh,020h,0f6h,0ebh,0deh,0e0h,0deh,09dh,0f6h,0f8h,020h,0f0h,09eh	;ae3c   「ボス よびだすより みせに いったほうが はやいのでは?
	defb 0e6h,020h,092h,08fh,0e0h,0eeh,093h,096h,0deh,020h,0eah,0f4h,092h,0e9h,0e3h,0deh	;ae4c
	defb 0eah,03fh,000h	;ae5c
; 51: El puerto de Utoro. Hay un hombre, parece un marinero.
mensaje_51:
	defb 0a2h,0b3h,0c4h,0dbh,09ah,093h,0e3h,0deh,09dh,02eh,09eh,0fdh,092h,0fdh,0e4h,020h	;ae5f   「ウトロこうです.せんいんと おもわれる おとこがいます
	defb 095h,0f3h,0fch,0fah,0f9h,020h,095h,0e4h,09ah,096h,0deh,092h,0efh,09dh,000h	;ae6f
; 52: El barco de turistas que va al cabo Shiretoko. Ahora no sale: no es temporada.
mensaje_52:
	defb 0a2h,09ch,0fah,0e4h,09ah,0f0h,09bh,097h,020h,0efh,0e3h,0deh,092h,098h,020h,096h	;ae7e   「しれとこみさき までいく かんこうせんです.いまは シーズン・オフなので やすみだそうですが..
	defb 0fdh,09ah,093h,09eh,0fdh,0e3h,0deh,09dh,02eh,092h,0efh,0eah,020h,0bch,0b0h,0bdh	;ae8e
	defb 0deh,0ddh,0a5h,0b5h,0cch,0e5h,0e9h,0e3h,0deh,020h,0f4h,09dh,0f0h,0e0h,0deh,09fh	;ae9e
	defb 093h,0e3h,0deh,09dh,096h,0deh,02eh,02eh,000h	;aeae
; 53: Cara tiene, pero no parece mala persona.
mensaje_53:
	defb 0a2h,096h,095h,0eah,020h,091h,0efh,0f8h,020h,0f6h,098h,091h,0f8h,0efh,09eh,0fdh	;aeb7   「かおは あまり よくありませんが さほど わるいおとこにも みえません
	defb 096h,0deh,020h,09bh,0eeh,0e4h,0deh,020h,0fch,0f9h,092h,095h,0e4h,09ah,0e6h,0f3h	;aec7
	defb 020h,0f0h,094h,0efh,09eh,0fdh,000h	;aed7
; 54: Marinero: Qué me cuenta. No sé de quién me habla, señor policía.
mensaje_54:
	defb 09eh,0fdh,092h,0fdh,0a2h,0fdh,0e5h,09ah,0e4h,092h,08fh,0e3h,0f6h,0b0h,020h,0e0h	;aede   せんいん「んなこといってよー だれのことか さっぱり わかんねーよ けいじさん
	defb 0deh,0fah,0e9h,09ah,0e4h,096h,020h,09bh,08fh,0eah,0dfh,0f8h,020h,0fch,096h,0fdh	;aeee
	defb 0e8h,0b0h,0f6h,020h,099h,092h,09ch,0deh,09bh,0fdh,000h	;aefe
; 55: Marinero: Quería ir al cabo. Le dije que el barco no salía y me preguntó cómo se iba a ver Todowara.
mensaje_55:
	defb 09eh,0fdh,092h,0fdh,0a2h,0e0h,09ch,096h,020h,0f0h,09bh,097h,0e6h,092h,097h,0e0h	;af09   せんいん「たしか みさきにいきたいって いってきて でも ふねがやすみだってわかると トドワラを みるには どこへいけばいいのかとか いってたなあ
	defb 092h,08fh,0e3h,020h,092h,08fh,0e3h,097h,0e3h,020h,0e3h,0deh,0f3h,020h,0ech,0e8h	;af19
	defb 096h,0deh,0f4h,09dh,0f0h,0e0h,0deh,08fh,0e3h,0fch,096h,0f9h,0e4h,020h,0c4h,0c4h	;af29
	defb 0deh,0dch,0d7h,086h,020h,0f0h,0f9h,0e6h,0eah,020h,0e4h,0deh,09ah,0edh,092h,099h	;af39
	defb 0eah,0deh,092h,092h,0e9h,096h,0e4h,096h,020h,092h,08fh,0e3h,0e0h,0e5h,091h,000h	;af49
; 56: Marinero: Está en la península de Notsuke. Es como un cementerio de árboles. Pero ese hombre estaba muy triste. Espero que no fuera a matarse...
mensaje_56:
	defb 09eh,0fdh,092h,0fdh,0a2h,0e9h,0e2h,099h,0eah,0fdh,0e4h,093h,020h,0e6h,091h,0f9h	;af59   せんいん「のつけはんとう にある きの はかばみてえなとこだよ.でも あのひと みょうに さびしそうだったな まさか じさつでも しなきゃいいけど..
	defb 020h,097h,0e9h,020h,0eah,096h,0eah,0deh,0f0h,0e3h,094h,0e5h,0e4h,09ah,0e0h,0deh	;af69
	defb 0f6h,02eh,0e3h,0deh,0f3h,020h,091h,0e9h,0ebh,0e4h,020h,0f0h,08eh,093h,0e6h,020h	;af79
	defb 09bh,0ebh,0deh,09ch,09fh,093h,0e0h,0deh,08fh,0e0h,0e5h,020h,0efh,09bh,096h,020h	;af89
	defb 09ch,0deh,09bh,0e2h,0e3h,0deh,0f3h,020h,09ch,0e5h,097h,08ch,092h,092h,099h,0e4h	;af99
	defb 0deh,02eh,02eh,000h	;afa9
; 57: Marinero: ¡Eh! ¡Qué hace! ¡Quite!
mensaje_57:
	defb 09eh,0fdh,092h,0fdh,0a2h,0e5h,0e6h,09dh,0fdh,0e0h,0deh,0f6h,021h,020h,0f4h,0f2h	;afad   せんいん「なにすんだよ! やめろよ!!
	defb 0fbh,0f6h,021h,021h,000h	;afbd
; 58: ¡CRASH!
mensaje_58:
	defb 0b6h,0deh,0c1h,0ach,0ddh,021h,021h,021h,000h	;afc2   ガチャン!!!
; 59: Vaya, la cámara se ha caído y se ha roto. Por eso no me gusta ir apuntando a la gente. A nadie le hace gracia que un policía le saque fotos porque sí.
mensaje_59:
	defb 0a2h,091h,091h,020h,0b6h,0d2h,0d7h,096h,0deh,095h,0e1h,0e3h,020h,09ah,0fch,0fah	;afcb   「ああ カメラがおちて こわれてしまいました.だから むやみに ひとに カメラをむけるのは いやだったんですよ.いみもなく けいじに カメラを むけられては だれだって いいきは しませんよ
	defb 0e3h,09ch,0efh,092h,0efh,09ch,0e0h,02eh,0e0h,0deh,096h,0f7h,020h,0f1h,0f4h,0f0h	;afdb
	defb 0e6h,020h,0ebh,0e4h,0e6h,020h,0b6h,0d2h,0d7h,086h,0f1h,099h,0f9h,0e9h,0eah,020h	;afeb
	defb 092h,0f4h,0e0h,0deh,08fh,0e0h,0fdh,0e3h,0deh,09dh,0f6h,02eh,092h,0f0h,0f3h,0e5h	;affb
	defb 098h,020h,099h,092h,09ch,0deh,0e6h,020h,0b6h,0d2h,0d7h,086h,020h,0f1h,099h,0f7h	;b00b
	defb 0fah,0e3h,0eah,020h,0e0h,0deh,0fah,0e0h,0deh,08fh,0e3h,020h,092h,092h,097h,0eah	;b01b
	defb 020h,09ch,0efh,09eh,0fdh,0f6h,000h	;b02b
; 60: La cámara está rota, ya no sirve.
mensaje_60:
	defb 0a2h,0f3h,093h,020h,0b6h,0d2h,0d7h,0eah,020h,09ah,0fch,0fah,0e3h,0e3h,020h,0e2h	;b032   「もう カメラは こわれてて つかえません
	defb 096h,094h,0efh,09eh,0fdh,000h	;b042
; 61: Marinero: No, a este no lo he visto nunca.
mensaje_61:
	defb 09eh,0fdh,092h,0fdh,0a2h,09bh,091h,020h,09ah,0fdh,0e5h,0ebh,0e4h,0eah,020h,0f0h	;b048   せんいん「さあ こんなひとは みたことないね
	defb 0e0h,09ah,0e4h,0e5h,092h,0e8h,000h	;b058
mensaje_62:
	defb 023h,03dh,000h	;b05f   el mismo que el 61
mensaje_63:
	defb 023h,03dh,000h	;b062   el mismo que el 61
mensaje_64:
	defb 023h,03dh,000h	;b065   el mismo que el 61
; 65: Marinero: Ah, este vino ayer. Iba solo.
mensaje_65:
	defb 09eh,0fdh,092h,0fdh,0a2h,095h,08fh,020h,09ah,0e9h,0ebh,0e4h,0e5h,0f7h,020h,097h	;b068   せんいん「おっ このひとなら きのう ここにきたよ. ひとりだったな
	defb 0e9h,093h,020h,09ah,09ah,0e6h,097h,0e0h,0f6h,02eh,020h,0ebh,0e4h,0f8h,0e0h,0deh	;b078
	defb 08fh,0e0h,0e5h,000h	;b088
; 66: Ahí está el de la tienda.
mensaje_66:
	defb 0a2h,0f0h,09eh,0e9h,0ebh,0e4h,096h,0deh,020h,092h,0efh,09dh,000h	;b08c   「みせのひとが います
; 67: Hombre: Bienvenidos.
mensaje_67:
	defb 095h,0e4h,09ah,0a2h,0eah,092h,020h,092h,0f7h,08fh,09ch,08ch,092h,000h	;b099   おとこ「はい いらっしゃい
; 68: Lleva el traje tradicional ainu. Nada más de particular.
mensaje_68:
	defb 0a2h,0b1h,0b2h,0c7h,0e9h,020h,0f0h,0fdh,09fh,0deh,098h,092h,09ch,08eh,093h,086h	;b0a7   「アイヌの みんぞくいしょうを きていますが とくに かわったところは ありません
	defb 020h,097h,0e3h,092h,0efh,09dh,096h,0deh,020h,0e4h,098h,0e6h,020h,096h,0fch,08fh	;b0b7
	defb 0e0h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h,0efh,09eh,0fdh,000h	;b0c7
; 69: Una tienda de recuerdos corriente. ¿Quiere comprar algo?
mensaje_69:
	defb 0a2h,09ah,0deh,098h,020h,0ech,0e2h,093h,0e9h,020h,0f0h,0f4h,099h,0deh,0f4h,0e3h	;b0d3   「ごく ふつうの みやげやです.なにか かわれる おつもりですか?
	defb 0deh,09dh,02eh,0e5h,0e6h,096h,020h,096h,0fch,0fah,0f9h,020h,095h,0e2h,0f3h,0f8h	;b0e3
	defb 0e3h,0deh,09dh,096h,03fh,000h	;b0f3
; 70: Hay un banderín que pone Utoro. Seguro que a alguien le hace ilusión.
mensaje_70:
	defb 0a2h,0b3h,0c4h,0dbh,0e4h,096h,096h,0fah,0e0h,020h,0cdh,0dfh,0c5h,0ddh,0c4h,096h	;b0f9   「ウトロとかかれた ペナントがあります.これなんか ひとにあげると よろこばれると おもいますが
	defb 0deh,091h,0f8h,0efh,09dh,02eh,09ah,0fah,0e5h,0fdh,096h,020h,0ebh,0e4h,0e6h,091h	;b109
	defb 099h,0deh,0f9h,0e4h,020h,0f6h,0fbh,09ah,0eah,0deh,0fah,0f9h,0e4h,020h,095h,0f3h	;b119
	defb 092h,0efh,09dh,096h,0deh,000h	;b129
; 71: Hombre: Vaya, ¿un asesinato en Goko? Pero mis clientes son todos buena gente, ninguno haría algo así.
mensaje_71:
	defb 095h,0e4h,09ah,0a2h,0edh,08ah,0b0h,020h,09ah,0deh,09ah,0e3h,0deh,020h,09bh,0e2h	;b12f   おとこ「へぇー ごこで さつじんじけんが..でも うちにくる おきゃくさんは みんな いいひとで そんなことするひとは きませんでしたよ
	defb 09ch,0deh,0fdh,09ch,0deh,099h,0fdh,096h,0deh,02eh,02eh,0e3h,0deh,0f3h,020h,093h	;b13f
	defb 0e1h,0e6h,098h,0f9h,020h,095h,097h,08ch,098h,09bh,0fdh,0eah,020h,0f0h,0fdh,0e5h	;b14f
	defb 020h,092h,092h,0ebh,0e4h,0e3h,0deh,020h,09fh,0fdh,0e5h,09ah,0e4h,09dh,0f9h,0ebh	;b15f
	defb 0e4h,0eah,020h,097h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0f6h,000h	;b16f
; 72: Hombre: Compró un oso de madera bastante grande, y se lo llevé yo a la pensión.
mensaje_72:
	defb 095h,0e4h,09ah,0a2h,0e1h,08eh,08fh,0e4h,020h,095h,095h,097h,0e5h,020h,098h,0efh	;b17c   おとこ「ちょっと おおきな くまの おきものを かってね.わたしが りょかんまで とどけたんだ
	defb 0e9h,020h,095h,097h,0f3h,0e9h,086h,020h,096h,08fh,0e3h,0e8h,02eh,0fch,0e0h,09ch	;b18c
	defb 096h,0deh,020h,0f8h,08eh,096h,0fdh,0efh,0e3h,0deh,020h,0e4h,0e4h,0deh,099h,0e0h	;b19c
	defb 0fdh,0e0h,0deh,000h	;b1ac
; 73: Hombre: Era la pensión Kagaya. Pero ¿él? ¿No se equivocan, señor policía?
mensaje_73:
	defb 095h,0e4h,09ah,0a2h,0e0h,09ch,096h,020h,096h,096h,0deh,0f4h,0f8h,08eh,096h,0fdh	;b1b0   おとこ「たしか かがやりょかんだったな.でも あのひとがねー.けいじさん なにかの まちがいじゃ?
	defb 0e0h,0deh,08fh,0e0h,0e5h,02eh,0e3h,0deh,0f3h,020h,091h,0e9h,0ebh,0e4h,096h,0deh	;b1c0
	defb 0e8h,0b0h,02eh,099h,092h,09ch,0deh,09bh,0fdh,020h,0e5h,0e6h,096h,0e9h,020h,0efh	;b1d0
	defb 0e1h,096h,0deh,092h,09ch,0deh,08ch,03fh,000h	;b1e0
; 74: Hombre: Lo siento, dentro de la tienda no se pueden hacer fotos.
mensaje_74:
	defb 095h,0e4h,09ah,0a2h,0fch,0f9h,092h,099h,0e4h,0deh,020h,0e3h,0fdh,0e5h,092h,0eah	;b1e9   おとこ「わるいけど てんないは さつえいきんしなんだ
	defb 020h,09bh,0e2h,094h,092h,097h,0fdh,09ch,0e5h,0fdh,0e0h,0deh,000h	;b1f9
; 75: Hombre: ¡Oh, señor policía, qué buen ojo! El banderín son 300 yenes. ¡Muchas gracias!
mensaje_75:
	defb 095h,0e4h,09ah,0a2h,095h,0b0h,08fh,0e4h,020h,099h,092h,09ch,0deh,09bh,0fdh,021h	;b206   おとこ「おーっと けいじさん! さすが めがたかい! そのぺナントは 300エン.まいどありー
	defb 020h,09bh,09dh,096h,0deh,020h,0f2h,096h,0deh,0e0h,096h,092h,021h,020h,09fh,0e9h	;b216
	defb 0edh,0dfh,0c5h,0ddh,0c4h,0eah,020h,033h,030h,030h,0b4h,0ddh,02eh,0efh,092h,0e4h	;b226
	defb 0deh,091h,0f8h,0b0h,000h	;b236
; 76: Jefe, ¿y para qué lo ha comprado?
mensaje_76:
	defb 0a2h,0ceh,0deh,0bdh,020h,09ah,0fdh,0e5h,0e9h,096h,08fh,0e3h,020h,0e4h,0deh,0b0h	;b23b   「ボス こんなのかって どーするんです?
	defb 09dh,0f9h,0fdh,0e3h,0deh,09dh,03fh,000h	;b24b
mensaje_77:
	defb 023h,044h,000h	;b253   el mismo que el 68
mensaje_78:
	defb 023h,045h,000h	;b256   el mismo que el 69
; 79: Nada, un banderín corriente. Pero, con franqueza, comprarse un banderín en un viaje de trabajo... Jefe, qué triste es usted.
mensaje_79:
	defb 0a2h,0edh,0deh,0e2h,0e6h,02eh,02eh,0ech,0e2h,093h,0e9h,0cdh,0dfh,0c5h,0ddh,0c4h	;b259   「べつに..ふつうのペナントです.しかし はっきりいって しゅっちょうさきで ペナントかうなんて..ボスも なかなか くらいひとですね
	defb 0e3h,0deh,09dh,02eh,09ch,096h,09ch,020h,0eah,08fh,097h,0f8h,092h,08fh,0e3h,020h	;b269
	defb 09ch,08dh,08fh,0e1h,08eh,093h,09bh,097h,0e3h,0deh,020h,0cdh,0dfh,0c5h,0ddh,0c4h	;b279
	defb 096h,093h,0e5h,0fdh,0e3h,02eh,02eh,0ceh,0deh,0bdh,0f3h,020h,0e5h,096h,0e5h,096h	;b289
	defb 020h,098h,0f7h,092h,0ebh,0e4h,0e3h,0deh,09dh,0e8h,000h	;b299
; 80: Hombre: Anda, este es clavado a Gen, el de Sapporo. ¿Es otro? Ah, bueno.
mensaje_80:
	defb 095h,0e4h,09ah,0a2h,091h,0fah,03fh,020h,09ah,0fah,0eah,020h,0bbh,0afh,0ceh,0dfh	;b2a4   おとこ「あれ? これは サッポロの ゲンさんに そっくりだ.え? べつじん? そうですか
	defb 0dbh,0e9h,020h,0b9h,0deh,0ddh,09bh,0fdh,0e6h,020h,09fh,08fh,098h,0f8h,0e0h,0deh	;b2b4
	defb 02eh,094h,03fh,020h,0edh,0deh,0e2h,09ch,0deh,0fdh,03fh,020h,09fh,093h,0e3h,0deh	;b2c4
	defb 09dh,096h,000h	;b2d4
; 81: Hombre: Últimamente no viene casi nadie, así que me acuerdo de todos. Este no ha venido.
mensaje_81:
	defb 095h,0e4h,09ah,0a2h,09ah,09ah,09ch,0eah,0deh,0f7h,098h,020h,0cbh,0cfh,0e0h,0deh	;b2d7   おとこ「ここしばらく ヒマだったから たいていの きゃくは おぼえてるが こんなひとは こなかったな
	defb 08fh,0e0h,096h,0f7h,020h,0e0h,092h,0e3h,092h,0e9h,020h,097h,08ch,098h,0eah,020h	;b2e7
	defb 095h,0eeh,0deh,094h,0e3h,0f9h,096h,0deh,020h,09ah,0fdh,0e5h,0ebh,0e4h,0eah,020h	;b2f7
	defb 09ah,0e5h,096h,08fh,0e0h,0e5h,000h	;b307
mensaje_82:
	defb 023h,051h,000h	;b30e   el mismo que el 81
; 83: Hombre: Ah, este sí que vino. Y venía con una mujer.
mensaje_83:
	defb 095h,0e4h,09ah,0a2h,091h,0b0h,020h,09ah,0e9h,0ebh,0e4h,0e5h,0f7h,020h,097h,0efh	;b311   おとこ「あー このひとなら きましたよ.そーいえば おんなのひとも いっしょだったな
	defb 09ch,0e0h,0f6h,02eh,09fh,0b0h,092h,094h,0eah,0deh,020h,095h,0fdh,0e5h,0e9h,0ebh	;b321
	defb 0e4h,0f3h,020h,092h,08fh,09ch,08eh,0e0h,0deh,08fh,0e0h,0e5h,000h	;b331
; 84: Hombre: Sí, es la mujer que iba con el muerto.
mensaje_84:
	defb 095h,0e4h,09ah,0a2h,094h,094h,020h,09ah,0fbh,09bh,0fah,0e0h,08fh,0e3h,092h,093h	;b33e   おとこ「ええ ころされたっていうひとの つれのじょせいです
	defb 0ebh,0e4h,0e9h,020h,0e2h,0fah,0e9h,09ch,0deh,08eh,09eh,092h,0e3h,0deh,09dh,000h	;b34e
; 85: ¿Y a quién quiere que llame aquí?
mensaje_85:
	defb 0a2h,09ah,0fdh,0e5h,0e4h,09ah,0fbh,0edh,020h,0e0h,0deh,0fah,086h,020h,0f6h,0edh	;b35e   「こんなところへ だれを よべというんですか?
	defb 0deh,0e4h,092h,093h,0fdh,0e3h,0deh,09dh,096h,03fh,000h	;b36e
; 86: Es la pensión Kagaya.
mensaje_86:
	defb 0a2h,096h,096h,0deh,0f4h,0f8h,08eh,096h,0fdh,020h,0e3h,0deh,09dh,000h	;b379   「かがやりょかん です
; 87: Dueña: Bienvenidos, qué pronto llegan... ¿Cómo? ¿La policía? Ah...
mensaje_87:
	defb 095h,096h,0f0h,0a2h,0efh,091h,020h,095h,0eah,0f4h,092h,020h,095h,0e2h,097h,0e3h	;b387   おかみ「まあ おはやい おつきで..えっ けいじさん? はぁ..
	defb 0deh,02eh,02eh,094h,08fh,020h,099h,092h,09ch,0deh,09bh,0fdh,03fh,020h,0eah,087h	;b397
	defb 02eh,02eh,000h	;b3a7
; 88: Parece una señora de armas tomar.
mensaje_88:
	defb 0a2h,097h,0e9h,020h,0e2h,0f6h,09fh,093h,0e5h,020h,0b5h,0cah,0deh,0bbh,0ddh,0e3h	;b3aa   「きの つよそうな オバサンですね
	defb 0deh,09dh,0e8h,000h	;b3ba
; 89: No hay nada especial.
mensaje_89:
	defb 0a2h,0e4h,098h,0e6h,020h,096h,0fch,08fh,0e0h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h	;b3be   「とくに かわったところは ありません
	defb 0efh,09eh,0fdh,000h	;b3ce
; 90: ¡Aquí está, jefe! Con letra de mujer: Tatsuo Shiraki y su esposa, Ikumi Shiraki. Dirección: Hotarumachi, Hakodate. ¿Tendrá que ver con el Shiraki de Abashiri?
mensaje_90:
	defb 0a2h,0ceh,0deh,0bdh,020h,091h,0f8h,0efh,09ch,0e0h,02eh,09ch,0deh,08eh,09eh,092h	;b3d2   「ボス ありました.じょせいの じで しらき・たつおに つまの しらき・いくみ.じゅうしょは はこだてし・ほたるまち..あばしりで ころされた しらきと かんけいがあるのでしょうか?
	defb 0e9h,020h,09ch,0deh,0e3h,0deh,020h,09ch,0f7h,097h,0a5h,0e0h,0e2h,095h,0e6h,020h	;b3e2
	defb 0e2h,0efh,0e9h,020h,09ch,0f7h,097h,0a5h,092h,098h,0f0h,02eh,09ch,0deh,08dh,093h	;b3f2
	defb 09ch,08eh,0eah,020h,0eah,09ah,0e0h,0deh,0e3h,09ch,0a5h,0eeh,0e0h,0f9h,0efh,0e1h	;b402
	defb 02eh,02eh,091h,0eah,0deh,09ch,0f8h,0e3h,0deh,020h,09ah,0fbh,09bh,0fah,0e0h,020h	;b412
	defb 09ch,0f7h,097h,0e4h,020h,096h,0fdh,099h,092h,096h,0deh,091h,0f9h,0e9h,0e3h,0deh	;b422
	defb 09ch,08eh,093h,096h,03fh,000h	;b432
; 91: Jefe, a ver si le coge ya el tranquillo a investigar.
mensaje_91:
	defb 0a2h,0ceh,0deh,0bdh,020h,092h,092h,096h,099h,0deh,0fdh,0e6h,020h,09fh,093h,09bh	;b438   「ボス いいかげんに そうさのコツを おぼえてくださいよ
	defb 0e9h,0bah,0c2h,086h,020h,095h,0eeh,0deh,094h,0e3h,098h,0e0h,0deh,09bh,092h,0f6h	;b448
	defb 000h	;b458
; 92: Dueña: ¿La mujer que venía con él? Creo que eran matrimonio. Ahora le traigo el registro... Aquí está. Shiraki no sé qué...
mensaje_92:
	defb 095h,096h,0f0h,0a2h,092h,08fh,09ch,08eh,0e6h,0e4h,0efh,08fh,0e0h,020h,095h,0fdh	;b459   おかみ「いっしょにとまった おんなのひとの ことですか? ふうふとか..いま やどちょうを もってきますから.. はい これです.たしか しらき なんとかって..
	defb 0e5h,0e9h,0ebh,0e4h,0e9h,020h,09ah,0e4h,0e3h,0deh,09dh,096h,03fh,020h,0ech,093h	;b469
	defb 0ech,0e4h,096h,02eh,02eh,092h,0efh,020h,0f4h,0e4h,0deh,0e1h,08eh,093h,086h,020h	;b479
	defb 0f3h,08fh,0e3h,097h,0efh,09dh,096h,0f7h,02eh,02eh,020h,0eah,092h,020h,09ah,0fah	;b489
	defb 0e3h,0deh,09dh,02eh,0e0h,09ch,096h,020h,09ch,0f7h,097h,020h,0e5h,0fdh,0e4h,096h	;b499
	defb 08fh,0e3h,02eh,02eh,000h	;b4a9
; 93: Dueña: Pues... ¿quién es?
mensaje_93:
	defb 095h,096h,0f0h,0a2h,09bh,091h,02eh,02eh,0e0h,0deh,0fah,0e5h,0fdh,0e3h,0deh,09dh	;b4ae   おかみ「さあ..だれなんですか これ?
	defb 096h,020h,09ah,0fah,03fh,000h	;b4be
mensaje_94:
	defb 023h,05dh,000h	;b4c4   el mismo que el 93
mensaje_95:
	defb 023h,05dh,000h	;b4c7   el mismo que el 93
; 96: Dueña: Ah, este estuvo aquí. Con una mujer, los dos.
mensaje_96:
	defb 095h,096h,0f0h,0a2h,091h,091h,020h,09ah,0e9h,0ebh,0e4h,0e5h,0f7h,020h,093h,0e1h	;b4ca   おかみ「ああ このひとなら うちに とまりました.おんなのひとと ふたりで..
	defb 0e6h,020h,0e4h,0efh,0f8h,0efh,09ch,0e0h,02eh,095h,0fdh,0e5h,0e9h,0ebh,0e4h,0e4h	;b4da
	defb 020h,0ech,0e0h,0f8h,0e3h,0deh,02eh,02eh,000h	;b4ea
; 97: Dueña: Es la que venía con el muerto.
mensaje_97:
	defb 095h,096h,0f0h,0a2h,09ah,0e9h,0ebh,0e4h,0eah,020h,09ah,0fbh,09bh,0fah,0e0h,08fh	;b4f3   おかみ「このひとは ころされたっていうひとの おつれさんですね
	defb 0e3h,092h,093h,0ebh,0e4h,0e9h,020h,095h,0e2h,0fah,09bh,0fdh,0e3h,0deh,09dh,0e8h	;b503
	defb 000h	;b513
; 98: Encargado: ¿Los dos que estuvieron? Cómo no me voy a acordar. Montaron una bronca tremenda en plena noche.
mensaje_98:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,094h,08fh,020h,093h,0e1h,0e6h,020h,0e4h,0efh,08fh	;b514   ばんとう「えっ うちに とまった ふたりのことですか? そりゃあ おぼえてますよ.よなかに ものすごい ケンカを しましてねぇー
	defb 0e0h,020h,0ech,0e0h,0f8h,0e9h,09ah,0e4h,0e3h,0deh,09dh,096h,03fh,020h,09fh,0f8h	;b524
	defb 08ch,091h,020h,095h,0eeh,0deh,094h,0e3h,0efh,09dh,0f6h,02eh,0f6h,0e5h,096h,0e6h	;b534
	defb 020h,0f3h,0e9h,09dh,09ah,0deh,092h,020h,0b9h,0ddh,0b6h,086h,020h,09ch,0efh,09ch	;b544
	defb 0e3h,0e8h,08ah,0b0h,000h	;b554
; 99: Encargado: Ella lloraba a gritos: «¡En la Marimoya hiciste lo mismo!». No sé de qué iba la cosa.
mensaje_99:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,095h,0fdh,0e5h,0e9h,0eeh,093h,096h,0deh,020h,0fch	;b559   ばんとう「おんなのほうが わんわんないてたみたいで 'あなたは まりもやでも そうでした'とか さけんでいて..わたしにゃ なんのことやら さっぱり わかりませんがね
	defb 0fdh,0fch,0fdh,0e5h,092h,0e3h,0e0h,0f0h,0e0h,092h,0e3h,0deh,020h,027h,091h,0e5h	;b569
	defb 0e0h,0eah,020h,0efh,0f8h,0f3h,0f4h,0e3h,0deh,0f3h,020h,09fh,093h,0e3h,0deh,09ch	;b579
	defb 0e0h,027h,0e4h,096h,020h,09bh,099h,0fdh,0e3h,0deh,092h,0e3h,02eh,02eh,0fch,0e0h	;b589
	defb 09ch,0e6h,08ch,020h,0e5h,0fdh,0e9h,09ah,0e4h,0f4h,0f7h,020h,09bh,08fh,0eah,0dfh	;b599
	defb 0f8h,020h,0fch,096h,0f8h,0efh,09eh,0fdh,096h,0deh,0e8h,000h	;b5a9
; 100: ♪ Aaa, korya korya ♪
mensaje_100:
	defb 0a2h,0b1h,0b0h,020h,0bah,0d8h,0ach,0bah,0d8h,0ach,000h	;b5b5   「アー コリャコリャ
; 101: Geisha: Tómese una.
mensaje_101:
	defb 0b9h,0deh,0b2h,0bch,0ach,0a2h,0efh,08fh,020h,095h,0ebh,0e4h,0e2h,020h,092h,096h	;b5c0   ゲイシャ「まっ おひとつ いかがん?
	defb 096h,0deh,0fdh,03fh,000h	;b5d0
; 102: Ah, gracias. ¡Uy, que se sale!
mensaje_102:
	defb 0a2h,091h,020h,0e4h,0deh,095h,0f3h,02eh,02eh,095h,0b0h,08fh,0e4h,08fh,0e4h,08fh	;b5d5   「あ どおも..おーっとっとっと
	defb 0e4h,000h	;b5e5
; 103: Geisha: ¿Usted no bebe?
mensaje_103:
	defb 0b9h,0deh,0b2h,0bch,0ach,0a2h,091h,0f7h,020h,095h,0e9h,0f0h,0e6h,020h,0e5h,0f7h	;b5e7   ゲイシャ「あら おのみに ならないの?
	defb 0e5h,092h,0e9h,03fh,000h	;b5f7
; 104: No, que estoy de servicio... ¡Jefe! ¿No está bebiendo mucho? ¿Cómo hemos acabado así? ¡Por llamar usted a una geisha sin venir a cuento!
mensaje_104:
	defb 0a2h,092h,0f4h,020h,097h,0fdh,0f1h,0e1h,08dh,093h,0e3h,0deh,09dh,096h,0f7h,02eh	;b5fc   「いや きんむちゅうですから..あっ ボス そんなにのんで だいじょうぶですか? でも どーして こんなことに なったんでしょう.ボスが いみもなく げいしゃなんか よぶからですよ!
	defb 02eh,091h,08fh,020h,0ceh,0deh,0bdh,020h,09fh,0fdh,0e5h,0e6h,0e9h,0fdh,0e3h,0deh	;b60c
	defb 020h,0e0h,0deh,092h,09ch,0deh,08eh,093h,0ech,0deh,0e3h,0deh,09dh,096h,03fh,020h	;b61c
	defb 0e3h,0deh,0f3h,020h,0e4h,0deh,0b0h,09ch,0e3h,020h,09ah,0fdh,0e5h,09ah,0e4h,0e6h	;b62c
	defb 020h,0e5h,08fh,0e0h,0fdh,0e3h,0deh,09ch,08eh,093h,02eh,0ceh,0deh,0bdh,096h,0deh	;b63c
	defb 020h,092h,0f0h,0f3h,0e5h,098h,020h,099h,0deh,092h,09ch,08ch,0e5h,0fdh,096h,020h	;b64c
	defb 0f6h,0ech,0deh,096h,0f7h,0e3h,0deh,09dh,0f6h,021h,000h	;b65c
; 105: Ay, han pasado tres horas. Espero que no nos pese haber perdido tanto tiempo.
mensaje_105:
	defb 0a2h,091h,0b0h,091h,020h,0f3h,093h,020h,033h,09ch,0deh,096h,0fdh,0f3h,020h,0e0h	;b667   「あーあ もう 3じかんも たってしまった..この じかんのロスが そうさに ししょうを きたさなければいいんですが..
	defb 08fh,0e3h,09ch,0efh,08fh,0e0h,02eh,02eh,09ah,0e9h,020h,09ch,0deh,096h,0fdh,0e9h	;b677
	defb 0dbh,0bdh,096h,0deh,020h,09fh,093h,09bh,0e6h,020h,09ch,09ch,08eh,093h,086h,020h	;b687
	defb 097h,0e0h,09bh,0e5h,099h,0fah,0eah,0deh,092h,092h,0fdh,0e3h,0deh,09dh,096h,0deh	;b697
	defb 02eh,02eh,000h	;b6a7
; 106: La ciudad de Hakodate.
mensaje_106:
	defb 0a2h,0eah,09ah,0e0h,0deh,0e3h,0e9h,020h,0efh,0e1h,0e3h,0deh,09dh,000h	;b6aa   「はこだての まちです
mensaje_107:
	defb 023h,059h,000h	;b6b8   el mismo que el 89
; 108: Jefe, resulta que ese barrio no existe. Esos dos dieron una dirección falsa.
mensaje_108:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e5h,0fdh,0e4h,020h,09fh,0fdh,0e5h,0efh,0e1h,0eah,020h	;b6bb   「ボス なんと そんなまちは ないようですよ.あの ふたり じゅうしょを いつわっていたんですね
	defb 0e5h,092h,0f6h,093h,0e3h,0deh,09dh,0f6h,02eh,091h,0e9h,020h,0ech,0e0h,0f8h,020h	;b6cb
	defb 09ch,0deh,08dh,093h,09ch,08eh,086h,020h,092h,0e2h,0fch,08fh,0e3h,092h,0e0h,0fdh	;b6db
	defb 0e3h,0deh,09dh,0e8h,000h	;b6eb
; 109: He preguntado a mucha gente. Calamares hotaru sí conocen; un barrio Hotaru, no.
mensaje_109:
	defb 0a2h,092h,0fbh,0fdh,0e5h,0ebh,0e4h,0e6h,020h,097h,092h,0e3h,0f0h,0efh,09ch,0e0h	;b6f0   「いろんなひとに きいてみましたが ほたるイカは しってても ほたるまちは しらないそうです
	defb 096h,0deh,020h,0eeh,0e0h,0f9h,0b2h,0b6h,0eah,020h,09ch,08fh,0e3h,0e3h,0f3h,020h	;b700
	defb 0eeh,0e0h,0f9h,0efh,0e1h,0eah,020h,09ch,0f7h,0e5h,092h,09fh,093h,0e3h,0deh,09dh	;b710
	defb 000h	;b720
; 110: ¿Una foto? Si la cámara está rota...
mensaje_110:
	defb 0a2h,09ch,08ch,09ch,0fdh,086h,0e4h,0fah,0e4h,020h,092h,093h,0e9h,0e3h,0deh,09dh	;b721   「しゃしんをとれと いうのですか? でも カメラは こわれています
	defb 096h,03fh,020h,0e3h,0deh,0f3h,020h,0b6h,0d2h,0d7h,0eah,020h,09ah,0fch,0fah,0e3h	;b731
	defb 092h,0efh,09dh,000h	;b741
; 111: Es el paisaje que ve...
mensaje_111:
	defb 0a2h,0f0h,0e3h,0e9h,0e4h,095h,0f8h,0e9h,020h,099h,09ch,097h,0e3h,0deh,09dh,096h	;b745   「みてのとおりの けしきですが..
	defb 0deh,02eh,02eh,000h	;b755
; 112: El lago Akan. Hay gente que se hace fotos vestida con el traje ainu.
mensaje_112:
	defb 0a2h,091h,096h,0fdh,09ah,0e3h,0deh,09dh,02eh,0b1h,0b2h,0c7h,0e9h,020h,0f0h,0fdh	;b759   「あかんこです.アイヌの みんぞくいしょうをきて きねんしゃしんをとる ひとたちがいます
	defb 09fh,0deh,098h,092h,09ch,08eh,093h,086h,097h,0e3h,020h,097h,0e8h,0fdh,09ch,08ch	;b769
	defb 09ch,0fdh,086h,0e4h,0f9h,020h,0ebh,0e4h,0e0h,0e1h,096h,0deh,092h,0efh,09dh,000h	;b779
; 113: He encontrado una pensión que se llama Marimoya.
mensaje_113:
	defb 0a2h,0efh,0f8h,0f3h,0f4h,020h,0e4h,092h,093h,020h,096h,0fdh,09ah,093h,0f8h,08eh	;b789   「まりもや という かんこうりょかんを みつけました
	defb 096h,0fdh,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,000h	;b799
; 114: El fotógrafo se quejaba de que, fuera de temporada, casi no tiene clientes.
mensaje_114:
	defb 0a2h,0bch,0b0h,0bdh,0deh,0ddh,0a5h,0b5h,0cch,0e3h,0deh,020h,097h,08ch,098h,096h	;b7a4   「シーズン・オフで きゃくが めっきり すくなくなったと しゃしんやが ボヤいて いました
	defb 0deh,020h,0f2h,08fh,097h,0f8h,020h,09dh,098h,0e5h,098h,0e5h,08fh,0e0h,0e4h,020h	;b7b4
	defb 09ch,08ch,09ch,0fdh,0f4h,096h,0deh,020h,0ceh,0deh,0d4h,092h,0e3h,020h,092h,0efh	;b7c4
	defb 09ch,0e0h,000h	;b7d4
; 115: Fotógrafo: ¿De qué me habla? No le entiendo.
mensaje_115:
	defb 09ch,08ch,09ch,0fdh,0f4h,0a2h,0e5h,0fdh,0e9h,09ah,0e4h,0e3h,0deh,09dh,03fh,020h	;b7d7   しゃしんや「なんのことです? さっぱり わかりませんや
	defb 09bh,08fh,0eah,0dfh,0f8h,020h,0fch,096h,0f8h,0efh,09eh,0fdh,0f4h,000h	;b7e7
; 116: Fotógrafo: Hago fotos a tanta gente que no me quedo con las caras. Siento no poder ayudar.
mensaje_116:
	defb 09ch,08ch,09ch,0fdh,0f4h,0a2h,0efh,092h,0e6h,0e1h,020h,092h,0fbh,0fdh,0e5h,0ebh	;b7f5   しゃしんや「まいにち いろんなひとを とってるから いちいち かおなんて おぼえてませんよ.すみませんねー やくにたてなくて
	defb 0e4h,086h,020h,0e4h,08fh,0e3h,0f9h,096h,0f7h,020h,092h,0e1h,092h,0e1h,020h,096h	;b805
	defb 095h,0e5h,0fdh,0e3h,020h,095h,0eeh,0deh,094h,0e3h,0efh,09eh,0fdh,0f6h,02eh,09dh	;b815
	defb 0f0h,0efh,09eh,0fdh,0e8h,0b0h,020h,0f4h,098h,0e6h,0e0h,0e3h,0e5h,098h,0e3h,000h	;b825
; 117: Vaya, nos volvemos a ver. Era usted Makiko, ¿verdad?
mensaje_117:
	defb 0a2h,0f4h,091h,020h,0efh,0e0h,020h,095h,091h,092h,09ch,0efh,09ch,0e0h,0e8h,02eh	;b835   「やあ また おあいしましたね.たしか まきこさん..?
	defb 0e0h,09ch,096h,020h,0efh,097h,09ah,09bh,0fdh,02eh,02eh,03fh,000h	;b845
; 118: Makiko: Ah, el policía del otro día...
mensaje_118:
	defb 0efh,097h,09ah,0a2h,091h,0f7h,020h,09ah,0e9h,0efh,094h,0e9h,020h,099h,092h,09ch	;b852   まきこ「あら このまえの けいじさん..
	defb 0deh,09bh,0fdh,02eh,02eh,000h	;b862
; 119: En medio del lago se ve la isla Kamuishu.
mensaje_119:
	defb 0a2h,0f0h,09dh,0deh,093h,0f0h,0e9h,020h,0e1h,08dh,093h,095h,093h,0e6h,020h,0b6h	;b868   「みずうみの ちゅうおうに カムイッシュの しまがみえます
	defb 0d1h,0b2h,0afh,0bch,0adh,0e9h,020h,09ch,0efh,096h,0deh,0f0h,094h,0efh,09dh,000h	;b878
; 120: No hace falta registrarla. Ella no es capaz de cometer un crimen.
mensaje_120:
	defb 0a2h,09ch,0f7h,0edh,0deh,0f9h,0efh,0e3h,0deh,0f3h,091h,0f8h,0efh,09eh,0fdh,02eh	;b888   「しらべるまでもありません.かのじょは はんざいを おこせるような ひとではないとおもいます
	defb 096h,0e9h,09ch,0deh,08eh,0eah,020h,0eah,0fdh,09bh,0deh,092h,086h,020h,095h,09ah	;b898
	defb 09eh,0f9h,0f6h,093h,0e5h,020h,0ebh,0e4h,0e3h,0deh,0eah,0e5h,092h,0e4h,095h,0f3h	;b8a8
	defb 092h,0efh,09dh,000h	;b8b8
; 121: Por aquí no hay nada que se llame así.
mensaje_121:
	defb 0a2h,09fh,093h,092h,093h,020h,0e5h,0efh,094h,0e9h,0f3h,0e9h,0eah,020h,09ah,0e9h	;b8bc   「そういう なまえのものは このへんには ないようです
	defb 0edh,0fdh,0e6h,0eah,020h,0e5h,092h,0f6h,093h,0e3h,0deh,09dh,000h	;b8cc
; 122: Makiko: ¿Que una mujer ha matado a alguien? ¿Y sospechan de mí?
mensaje_122:
	defb 0efh,097h,09ah,0a2h,0efh,091h,020h,095h,0fdh,0e5h,0e9h,0ebh,0e4h,096h,0deh,020h	;b8d9   まきこ「まあ おんなのひとが さつじんを..? それで わたしが あやしいと..?
	defb 09bh,0e2h,09ch,0deh,0fdh,086h,02eh,02eh,03fh,020h,09fh,0fah,0e3h,0deh,020h,0fch	;b8e9
	defb 0e0h,09ch,096h,0deh,020h,091h,0f4h,09ch,092h,0e4h,02eh,02eh,03fh,000h	;b8f9
; 123: ¡N-no, qué va!
mensaje_123:
	defb 0a2h,0e4h,0a4h,0e4h,0fdh,0e3h,0deh,0f3h,091h,0f8h,0efh,09eh,0fdh,08fh,021h,000h	;b907   「と、とんでもありませんっ!
; 124: El lago es transparente... como los ojos de Makiko...
mensaje_124:
	defb 0a2h,0f0h,09dh,0deh,093h,0f0h,0eah,020h,09dh,0f0h,097h,08fh,0e3h,092h,0efh,09dh	;b917   「みずうみは すみきっています..まるで まきこさんの ひとみのようだ..
	defb 02eh,02eh,0efh,0f9h,0e3h,0deh,020h,0efh,097h,09ah,09bh,0fdh,0e9h,020h,0ebh,0e4h	;b927
	defb 0f0h,0e9h,0f6h,093h,0e0h,0deh,02eh,02eh,000h	;b937
; 125: Makiko: ¡Ay, qué cosas tiene, señor policía!
mensaje_125:
	defb 0efh,097h,09ah,0a2h,0f4h,0e0h,0deh,08fh,020h,099h,092h,09ch,0deh,09bh,0fdh,08fh	;b940   まきこ「やだっ けいじさんったら..
	defb 0e0h,0f7h,02eh,02eh,000h	;b950
; 126: Sí, llevo un rato mirando...
mensaje_126:
	defb 0a2h,094h,094h,020h,09bh,08fh,097h,096h,0f7h,020h,0f0h,0e3h,092h,0efh,09dh,02eh	;b955   「ええ さっきから みています..
	defb 02eh,000h	;b965
; 127: Makiko: Ah... ¿este es el hombre al que han matado? Pobre...
mensaje_127:
	defb 0efh,097h,09ah,0a2h,0efh,091h,02eh,02eh,09ah,0e9h,0ebh,0e4h,096h,0deh,020h,09ah	;b967   まきこ「まあ..このひとが ころされたの..かわいそうに..
	defb 0fbh,09bh,0fah,0e0h,0e9h,02eh,02eh,096h,0fch,092h,09fh,093h,0e6h,02eh,02eh,000h	;b977
; 128: Makiko: Ah, señor policía, espere...
mensaje_128:
	defb 0efh,097h,09ah,0a2h,091h,08fh,020h,099h,092h,09ch,0deh,09bh,0fdh,020h,0e1h,08eh	;b987   まきこ「あっ けいじさん ちょっと..
	defb 08fh,0e4h,02eh,02eh,000h	;b997
; 129: ¿Pasa algo?
mensaje_129:
	defb 0a2h,0e4h,0deh,093h,096h,09ch,0efh,09ch,0e0h,03fh,000h	;b99c   「どうかしました?
; 130: Makiko: Ah... no, nada. Mucho ánimo con la investigación.
mensaje_130:
	defb 0efh,097h,09ah,0a2h,091h,020h,092h,094h,020h,0e5h,0fdh,0e3h,0deh,0f3h,0e5h,092h	;b9a7   まきこ「あ いえ なんでもないんです.そうさ がんばってくださいね
	defb 0fdh,0e3h,0deh,09dh,02eh,09fh,093h,09bh,020h,096h,0deh,0fdh,0eah,0deh,08fh,0e3h	;b9b7
	defb 098h,0e0h,0deh,09bh,092h,0e8h,000h	;b9c7
; 131: ¡SÍ!
mensaje_131:
	defb 0a2h,0cah,0b2h,0afh,021h,000h	;b9ce   「ハイッ!
; 132: Pero si no hay nadie.
mensaje_132:
	defb 0a2h,09fh,0fdh,0e5h,09ah,0e4h,092h,08fh,0e3h,0f3h,020h,0e0h,0deh,0fah,0f3h,092h	;b9d4   「そんなこといっても だれもいませんよ
	defb 0efh,09eh,0fdh,0f6h,000h	;b9e4
; 133: Es el lago Kussharo.
mensaje_133:
	defb 0a2h,098h,08fh,09ch,08ch,0fbh,09ah,020h,0e3h,0deh,09dh,000h	;b9e9   「くっしゃろこ です
; 134: En el agua flota algo redondo, como un alga.
mensaje_134:
	defb 0a2h,0f0h,09dh,0deh,0e9h,0e5h,096h,0e6h,020h,0efh,0f9h,092h,027h,0f3h,027h,0e9h	;b9f5   「みずのなかに まるい'も'のようなものが ういています
	defb 0f6h,093h,0e5h,0f3h,0e9h,096h,0deh,020h,093h,092h,0e3h,092h,0efh,09dh,000h	;ba05
; 135: El cartel dice esto.
mensaje_135:
	defb 0a2h,09ah,0b0h,0f5h,093h,020h,096h,0fdh,0eah,0deh,0fdh,0e3h,0deh,09dh,000h	;ba14   「こーゆう かんばんです
; 136: Por aquí no hay nadie más que nosotros.
mensaje_136:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e6h,0eah,020h,0ceh,0deh,0b8h,0e0h,0e1h,092h,096h	;ba23   「このあたりには ボクたちいがい だれもいませんが..
	defb 0deh,092h,020h,0e0h,0deh,0fah,0f3h,092h,0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;ba33
; 137: Ya lo ve usted...
mensaje_137:
	defb 0a2h,0f0h,0e3h,0e9h,020h,0e4h,095h,0f8h,0e3h,0deh,09dh,096h,0deh,000h	;ba43   「みての とおりですが
; 138: La pensión Marimoya.
mensaje_138:
	defb 0a2h,0efh,0f8h,0f3h,0f4h,0f8h,08eh,096h,0fdh,020h,0e3h,0deh,09dh,000h	;ba51   「まりもやりょかん です
; 139: Encargado: ¡Pareja, por aquí! Ah, ¿no? ¿La policía?
mensaje_139:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,094h,0b0h,020h,095h,0ech,0e0h,0f8h,09bh,0fdh,020h	;ba5f   ばんとう「えー おふたりさん ごあんないー.え ちがうの? けいじさん?
	defb 09ah,0deh,091h,0fdh,0e5h,092h,0b0h,02eh,094h,020h,0e1h,096h,0deh,093h,0e9h,03fh	;ba6f
	defb 020h,099h,092h,09ch,0deh,09bh,0fdh,03fh,000h	;ba7f
; 140: Encargado: ¿Un matrimonio Shiraki? Sí, estuvieron aquí. Pero en esta casa no nos metemos en la vida de los clientes; solo le puedo decir que durmieron aquí.
mensaje_140:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,091h,091h,020h,09ch,0f7h,097h,09bh,0fdh,0e4h,096h	;ba88   ばんとう「ああ しらきさんとかいう ごふうふ? たしかに うちに とまりましたけど.でも おきゃくさんのことを せんさくしないのが うちの しゅぎで とまったとしか おこたえできませんねぇ
	defb 092h,093h,020h,09ah,0deh,0ech,093h,0ech,03fh,020h,0e0h,09ch,096h,0e6h,020h,093h	;ba98
	defb 0e1h,0e6h,020h,0e4h,0efh,0f8h,0efh,09ch,0e0h,099h,0e4h,0deh,02eh,0e3h,0deh,0f3h	;baa8
	defb 020h,095h,097h,08ch,098h,09bh,0fdh,0e9h,09ah,0e4h,086h,020h,09eh,0fdh,09bh,098h	;bab8
	defb 09ch,0e5h,092h,0e9h,096h,0deh,020h,093h,0e1h,0e9h,020h,09ch,08dh,097h,0deh,0e3h	;bac8
	defb 0deh,020h,0e4h,0efh,08fh,0e0h,0e4h,09ch,096h,020h,095h,09ah,0e0h,094h,0e3h,0deh	;bad8
	defb 097h,0efh,09eh,0fdh,0e8h,08ah,000h	;bae8
; 141: Encargado: Ahora que lo dice, el otro día vino una tropa con pinta de mafiosos. ¿Tendrá que ver?
mensaje_141:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,09fh,093h,092h,094h,0eah,0deh,020h,09ah,0e5h,092h	;baef   ばんとう「そういえば こないだ ヤクザみたいなのが おおぜいきて とまっていきましたが なにか じけんと かんけいあるんですかね?
	defb 0e0h,0deh,020h,0d4h,0b8h,0bbh,0deh,0f0h,0e0h,092h,0e5h,0e9h,096h,0deh,020h,095h	;baff
	defb 095h,09eh,0deh,092h,097h,0e3h,020h,0e4h,0efh,08fh,0e3h,092h,097h,0efh,09ch,0e0h	;bb0f
	defb 096h,0deh,020h,0e5h,0e6h,096h,020h,09ch,0deh,099h,0fdh,0e4h,020h,096h,0fdh,099h	;bb1f
	defb 092h,091h,0f9h,0fdh,0e3h,0deh,09dh,096h,0e8h,03fh,000h	;bb2f
; 142: Encargado: No conozco a este hombre.
mensaje_142:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,09ah,0fdh,0e5h,0ebh,0e4h,0eah,020h,09ch,0f8h,0efh	;bb3a   ばんとう「こんなひとは しりませんが..
	defb 09eh,0fdh,096h,0deh,02eh,02eh,000h	;bb4a
mensaje_143:
	defb 023h,08eh,000h	;bb51   el mismo que el 142
; 144: Encargado: Ah, este. Los mafiosos también enseñaban su foto y preguntaban si había venido. Como no, les dije que no.
mensaje_144:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,091h,091h,020h,09ah,0e9h,0ebh,0e4h,02eh,0d4h,0b8h	;bb54   ばんとう「ああ このひと.ヤクザみたいな ひとたちも このひとの しゃしんみせて ここにこなかったかって..きてないので そう こたえましたがね
	defb 0bbh,0deh,0f0h,0e0h,092h,0e5h,020h,0ebh,0e4h,0e0h,0e1h,0f3h,020h,09ah,0e9h,0ebh	;bb64
	defb 0e4h,0e9h,020h,09ch,08ch,09ch,0fdh,0f0h,09eh,0e3h,020h,09ah,09ah,0e6h,09ah,0e5h	;bb74
	defb 096h,08fh,0e0h,096h,08fh,0e3h,02eh,02eh,097h,0e3h,0e5h,092h,0e9h,0e3h,0deh,020h	;bb84
	defb 09fh,093h,020h,09ah,0e0h,094h,0efh,09ch,0e0h,096h,0deh,0e8h,000h	;bb94
; 145: Encargado: Este es el marido de los Shiraki. ¿Que lo han matado? Cuánto lo siento.
mensaje_145:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,09ah,0fah,0eah,020h,09ch,0f7h,097h,09bh,0fdh,020h	;bba1   ばんとう「これは しらきさん とかいう ふうふの だんなさんですね. えっ ころされた? それは おきのどくに..
	defb 0e4h,096h,092h,093h,020h,0ech,093h,0ech,0e9h,020h,0e0h,0deh,0fdh,0e5h,09bh,0fdh	;bbb1
	defb 0e3h,0deh,09dh,0e8h,02eh,020h,094h,08fh,020h,09ah,0fbh,09bh,0fah,0e0h,03fh,020h	;bbc1
	defb 09fh,0fah,0eah,020h,095h,097h,0e9h,0e4h,0deh,098h,0e6h,02eh,02eh,000h	;bbd1
; 146: Encargado: ¡Pareja, por aquí! Ah, el policía del otro día...
mensaje_146:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,094h,0b0h,020h,095h,0ech,0e0h,0f8h,09bh,0fdh,020h	;bbdf   ばんとう「えー おふたりさん ごあんないー.ありゃ このまえの けいじさん..
	defb 09ah,0deh,091h,0fdh,0e5h,092h,0b0h,02eh,091h,0f8h,08ch,020h,09ah,0e9h,0efh,094h	;bbef
	defb 0e9h,020h,099h,092h,09ch,0deh,09bh,0fdh,02eh,02eh,000h	;bbff
; 147: Encargado: ¡Ah, sí! Esta mañana ha venido el fotógrafo y ha dejado una foto de ella.
mensaje_147:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,091h,08fh,020h,09fh,093h,0e0h,0deh,02eh,099h,09bh	;bc0a   ばんとう「あっ そうだ.けさ しゃしんやがきて そのひとの しゃしんを おいていったんです.
	defb 020h,09ch,08ch,09ch,0fdh,0f4h,096h,0deh,097h,0e3h,020h,09fh,0e9h,0ebh,0e4h,0e9h	;bc1a
	defb 020h,09ch,08ch,09ch,0fdh,086h,020h,095h,092h,0e3h,092h,08fh,0e0h,0fdh,0e3h,0deh	;bc2a
	defb 09dh,02eh,000h	;bc3a
; 148: Encargado: Se la iba a mandar por correo, pero la dirección era falsa. Como creía que seguían aquí, la ha traído.
mensaje_148:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,0e5h,0fdh,0e3h,0deh,0f3h,020h,091h,0e4h,0e3h,0deh	;bc3d   ばんとう「なんでも あとでおくるということで とったらしいんですが ウソの じゅうしょだったとかで..まだ うちに とまってるとおもって もってきたんですよ
	defb 095h,098h,0f9h,0e4h,092h,093h,09ah,0e4h,0e3h,0deh,020h,0e4h,08fh,0e0h,0f7h,09ch	;bc4d
	defb 092h,0fdh,0e3h,0deh,09dh,096h,0deh,020h,0b3h,0bfh,0e9h,020h,09ch,0deh,08dh,093h	;bc5d
	defb 09ch,08eh,0e0h,0deh,08fh,0e0h,0e4h,096h,0e3h,0deh,02eh,02eh,0efh,0e0h,0deh,020h	;bc6d
	defb 093h,0e1h,0e6h,020h,0e4h,0efh,08fh,0e3h,0f9h,0e4h,095h,0f3h,08fh,0e3h,020h,0f3h	;bc7d
	defb 08fh,0e3h,097h,0e0h,0fdh,0e3h,0deh,09dh,0f6h,000h	;bc8d
; 149: ¡Jefe, por fin tenemos una foto de la mujer! La llamaremos «foto B».
mensaje_149:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e5h,0fdh,0e4h,096h,020h,095h,0fdh,0e5h,0e9h,020h,09ch	;bc97   「ボス なんとか おんなの しゃしんが てに はいりました.これを'Bこのしゃしん'とします
	defb 08ch,09ch,0fdh,096h,0deh,020h,0e3h,0e6h,020h,0eah,092h,0f8h,0efh,09ch,0e0h,02eh	;bca7
	defb 09ah,0fah,086h,027h,042h,09ah,0e9h,09ch,08ch,09ch,0fdh,027h,0e4h,09ch,0efh,09dh	;bcb7
	defb 000h	;bcc7
mensaje_150:
	defb 023h,08eh,000h	;bcc8   el mismo que el 142
mensaje_151:
	defb 023h,08eh,000h	;bccb   el mismo que el 142
mensaje_152:
	defb 023h,090h,000h	;bcce   el mismo que el 144
; 153: Encargado: Sí, este es el muerto, ¿no?
mensaje_153:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,094h,094h,020h,09ah,0e9h,0ebh,0e4h,096h,0deh,020h	;bcd1   ばんとう「ええ このひとが ころされたんでしょ
	defb 09ah,0fbh,09bh,0fah,0e0h,0fdh,0e3h,0deh,09ch,08eh,000h	;bce1
; 154: Encargado: Esta es la que iba con ese hombre al que mataron, seguro.
mensaje_154:
	defb 0eah,0deh,0fdh,0e4h,093h,0a2h,0e0h,09ch,096h,0e6h,020h,09ah,0e9h,0ebh,0e4h,0eah	;bcec   ばんとう「たしかに このひとは ころされたとかいう おとこと いっしょでしたよ
	defb 020h,09ah,0fbh,09bh,0fah,0e0h,0e4h,096h,092h,093h,020h,095h,0e4h,09ah,0e4h,020h	;bcfc
	defb 092h,08fh,09ch,08eh,0e3h,0deh,09ch,0e0h,0f6h,000h	;bd0c
; 155: Esto es Todowara. ¡Ah! ¡Hay una mujer muerta! Después de tanto viaje, hemos llegado tarde...
mensaje_155:
	defb 0a2h,0c4h,0c4h,0deh,0dch,0d7h,0e3h,0deh,09dh,02eh,091h,08fh,020h,09ch,0deh,08eh	;bd16   「トドワラです.あっ じょせいが しんでいます! せっかく ここまできたのに おそかったか..
	defb 09eh,092h,096h,0deh,020h,09ch,0fdh,0e3h,0deh,092h,0efh,09dh,021h,020h,09eh,08fh	;bd26
	defb 096h,098h,020h,09ah,09ah,0efh,0e3h,0deh,097h,0e0h,0e9h,0e6h,020h,095h,09fh,096h	;bd36
	defb 08fh,0e0h,096h,02eh,02eh,000h	;bd46
; 156: ¿Adónde quiere ir dejando aquí el cadáver?
mensaje_156:
	defb 0a2h,09ch,0e0h,092h,086h,020h,09ah,0e9h,0efh,0efh,0e6h,09ch,0e3h,020h,0e4h,0deh	;bd4c   「したいを このままにして どこへいけと いうんですか?
	defb 09ah,0edh,092h,099h,0e4h,020h,092h,093h,0fdh,0e3h,0deh,09dh,096h,03fh,000h	;bd5c
; 157: Alrededor hay somníferos. Se los habrá tomado para matarse.
mensaje_157:
	defb 0a2h,0efh,0fch,0f8h,0e6h,020h,09dh,092h,0f0h,0fdh,0f4h,098h,096h,0deh,020h,095h	;bd6b   「まわりに すいみんやくが おちています.たぶん これをのんで じさつを はかったのでしょう
	defb 0e1h,0e3h,092h,0efh,09dh,02eh,0e0h,0ech,0deh,0fdh,020h,09ah,0fah,086h,0e9h,0fdh	;bd7b
	defb 0e3h,0deh,020h,09ch,0deh,09bh,0e2h,086h,020h,0eah,096h,08fh,0e0h,0e9h,0e3h,0deh	;bd8b
	defb 09ch,08eh,093h,000h	;bd9b
; 158: No hay duda: es la mujer B, la que iba con el muerto de Goko.
mensaje_158:
	defb 0a2h,0e0h,09ch,096h,0e6h,020h,09ah,0deh,09ah,0e3h,0deh,020h,09ah,0fbh,09bh,0fah	;bd9f   「たしかに ごこで ころされた おとこと いっしょにいた Bこに まちがいありません
	defb 0e0h,020h,095h,0e4h,09ah,0e4h,020h,092h,08fh,09ch,08eh,0e6h,092h,0e0h,020h,042h	;bdaf
	defb 09ah,0e6h,020h,0efh,0e1h,096h,0deh,092h,091h,0f8h,0efh,09eh,0fdh,000h	;bdbf
; 159: Llamo por la radio del coche a la policía de la zona.
mensaje_159:
	defb 0a2h,0eah,092h,020h,0e3h,0deh,0eah,020h,0b8h,0d9h,0cfh,0e9h,020h,0f1h,09eh,0fdh	;bdcd   「はい では クルマの むせんで しょかつのものを よびましょう
	defb 0e3h,0deh,020h,09ch,08eh,096h,0e2h,0e9h,0f3h,0e9h,086h,020h,0f6h,0ebh,0deh,0efh	;bddd
	defb 09ch,08eh,093h,000h	;bded
; 160: Dicen que vienen enseguida.
mensaje_160:
	defb 0a2h,09dh,098h,0deh,0e6h,020h,098h,0f9h,09fh,093h,0e3h,0deh,09dh,000h	;bdf1   「すぐに くるそうです
; 161: ¡Ah! ¡El cadáver ha gemido! ¡No estaba muerta! ¡Eh, aguante! ¡Aguante!
mensaje_161:
	defb 0a2h,091h,08fh,021h,020h,092h,0efh,020h,09ch,0e0h,092h,096h,0deh,020h,093h,0f2h	;bdff   「あっ! いま したいが うめきごえを あげました.まだ しんでいなかったのです!! おい きみ しっかりしろ! しっかりするんだ!!
	defb 097h,09ah,0deh,094h,086h,020h,091h,099h,0deh,0efh,09ch,0e0h,02eh,0efh,0e0h,0deh	;be0f
	defb 020h,09ch,0fdh,0e3h,0deh,092h,0e5h,096h,08fh,0e0h,0e9h,0e3h,0deh,09dh,021h,021h	;be1f
	defb 020h,095h,092h,020h,097h,0f0h,020h,09ch,08fh,096h,0f8h,09ch,0fbh,021h,020h,09ch	;be2f
	defb 08fh,096h,0f8h,09dh,0f9h,0fdh,0e0h,0deh,021h,021h,000h	;be3f
; 162: La mujer se ha salvado. Shiraki era un nombre falso: se llama Tokuko Ono y tiene 25 años. El muerto de Goko era Kunio Imochi, de 30, oficinista de Sapporo.
mensaje_162:
	defb 0a2h,095h,0fdh,0e5h,0eah,020h,092h,0e9h,0e1h,086h,020h,0e4h,0f8h,0e4h,0f2h,0efh	;be4a   「おんなは いのちを とりとめました.しらき というのは やはり ぎめいで ほんみょうは おの・とくこ 25さいです.ごこで ころされた おとこは いもち・くにお 30さい.さっぽろの かいしゃいん ということです
	defb 09ch,0e0h,02eh,09ch,0f7h,097h,020h,0e4h,092h,093h,0e9h,0eah,020h,0f4h,0eah,0f8h	;be5a
	defb 020h,097h,0deh,0f2h,092h,0e3h,0deh,020h,0eeh,0fdh,0f0h,08eh,093h,0eah,020h,095h	;be6a
	defb 0e9h,0a5h,0e4h,098h,09ah,020h,032h,035h,09bh,092h,0e3h,0deh,09dh,02eh,09ah,0deh	;be7a
	defb 09ah,0e3h,0deh,020h,09ah,0fbh,09bh,0fah,0e0h,020h,095h,0e4h,09ah,0eah,020h,092h	;be8a
	defb 0f3h,0e1h,0a5h,098h,0e6h,095h,020h,033h,030h,09bh,092h,02eh,09bh,08fh,0eeh,0dfh	;be9a
	defb 0fbh,0e9h,020h,096h,092h,09ch,08ch,092h,0fdh,020h,0e4h,092h,093h,09ah,0e4h,0e3h	;beaa
	defb 0deh,09dh,000h	;beba
; 163: Tokuko: Jugó conmigo y luego quiso dejarme tirada. Y si no llego a matarlo, quizá me mataba él a mí. No podía perdonárselo.
mensaje_163:
	defb 0e4h,098h,09ah,0a2h,091h,0e9h,0ebh,0e4h,020h,091h,0e0h,09ch,086h,020h,09bh,0fdh	;bebd   とくこ「あのひと あたしを さんざん もてあそんだうえ すてようとしたんです.それに ころさなければ あたしが ころされていたかも しれません.どうしても ゆるせなかったんです
	defb 09bh,0deh,0fdh,020h,0f3h,0e3h,091h,09fh,0fdh,0e0h,0deh,093h,094h,020h,09dh,0e3h	;becd
	defb 0f6h,093h,0e4h,09ch,0e0h,0fdh,0e3h,0deh,09dh,02eh,09fh,0fah,0e6h,020h,09ah,0fbh	;bedd
	defb 09bh,0e5h,099h,0fah,0eah,0deh,020h,091h,0e0h,09ch,096h,0deh,020h,09ah,0fbh,09bh	;beed
	defb 0fah,0e3h,092h,0e0h,096h,0f3h,020h,09ch,0fah,0efh,09eh,0fdh,02eh,0e4h,0deh,093h	;befd
	defb 09ch,0e3h,0f3h,020h,0f5h,0f9h,09eh,0e5h,096h,08fh,0e0h,0fdh,0e3h,0deh,09dh,000h	;bf0d
; 164: Tokuko: Lo de Shiraki fue idea suya. Supongo que sabía lo de los asesinatos de Hokkaido y pensó que, con ese nombre, podría matarme y despistar a la policía.
mensaje_164:
	defb 0e4h,098h,09ah,0a2h,091h,0e9h,0ebh,0e4h,096h,0deh,020h,09ch,0f7h,097h,020h,0e4h	;bf1d   とくこ「あのひとが しらき という なまえを つかおうと いいだしました.たぶん いま ほっかいどうで おきている いちれんの さつじんじけんをしって そのなまえを つかえば あたしを ころしても けいさつを けむに まけると おもったのでしょう
	defb 092h,093h,020h,0e5h,0efh,094h,086h,020h,0e2h,096h,095h,093h,0e4h,020h,092h,092h	;bf2d
	defb 0e0h,0deh,09ch,0efh,09ch,0e0h,02eh,0e0h,0ech,0deh,0fdh,020h,092h,0efh,020h,0eeh	;bf3d
	defb 08fh,096h,092h,0e4h,0deh,093h,0e3h,0deh,020h,095h,097h,0e3h,092h,0f9h,020h,092h	;bf4d
	defb 0e1h,0fah,0fdh,0e9h,020h,09bh,0e2h,09ch,0deh,0fdh,09ch,0deh,099h,0fdh,086h,09ch	;bf5d
	defb 08fh,0e3h,020h,09fh,0e9h,0e5h,0efh,094h,086h,020h,0e2h,096h,094h,0eah,0deh,020h	;bf6d
	defb 091h,0e0h,09ch,086h,020h,09ah,0fbh,09ch,0e3h,0f3h,020h,099h,092h,09bh,0e2h,086h	;bf7d
	defb 020h,099h,0f1h,0e6h,020h,0efh,099h,0f9h,0e4h,020h,095h,0f3h,08fh,0e0h,0e9h,0e3h	;bf8d
	defb 0deh,09ch,08eh,093h,000h	;bf9d
; 165: Tokuko: Sé lo de esos crímenes. Pero a esos tres no los he visto en mi vida. ¡De verdad! ¡Créame!
mensaje_165:
	defb 0e4h,098h,09ah,0a2h,09fh,0e9h,020h,09ch,0deh,099h,0fdh,0eah,020h,09ch,08fh,0e3h	;bfa2   とくこ「その じけんは しっています.でも その 3にんとは あたし あったことも ありません.ほんとうですっ! しんじてください!
	defb 092h,0efh,09dh,02eh,0e3h,0deh,0f3h,020h,09fh,0e9h,020h,033h,0e6h,0fdh,0e4h,0eah	;bfb2
	defb 020h,091h,0e0h,09ch,020h,091h,08fh,0e0h,09ah,0e4h,0f3h,020h,091h,0f8h,0efh,09eh	;bfc2
	defb 0fdh,02eh,0eeh,0fdh,0e4h,093h,0e3h,0deh,09dh,08fh,021h,020h,09ch,0fdh,09ch,0deh	;bfd2
	defb 0e3h,098h,0e0h,0deh,09bh,092h,021h,000h	;bfe2
; 166: Hemos salido de la habitación. Jefe, creo que Tokuko dice la verdad.
mensaje_166:
	defb 0a2h,0ebh,0deh,08eh,093h,09ch,0e2h,086h,020h,0e3h,0deh,0efh,09ch,0e0h,02eh,0ceh	;bfea   「びょうしつを でました.ボス とくこの いうことは ほんとうでしょう.
	defb 0deh,0bdh,020h,0e4h,098h,09ah,0e9h,020h,092h,093h,09ah,0e4h,0eah,020h,0eeh,0fdh	;bffa
	defb 0e4h,093h,0e3h,0deh,09ch,08eh,093h,02eh,000h	;c00a
; 167: Los otros tres aparecieron en el mar, y este en un lago. Y dejaron pistas. Lo de Goko era demasiado sencillo.
mensaje_167:
	defb 0a2h,0eeh,096h,0e9h,020h,099h,0deh,0fdh,0eah,0deh,0eah,020h,09dh,0edh,0deh,0e3h	;c013   「ほかの げんばは すべて うみ なのに みずうみだったこと.げんばに てがかりが のこされていたこと.などを かんがえると ごこの じけんは カンタンすぎました.
	defb 020h,093h,0f0h,020h,0e5h,0e9h,0e6h,020h,0f0h,09dh,0deh,093h,0f0h,0e0h,0deh,08fh	;c023
	defb 0e0h,09ah,0e4h,02eh,099h,0deh,0fdh,0eah,0deh,0e6h,020h,0e3h,096h,0deh,096h,0f8h	;c033
	defb 096h,0deh,020h,0e9h,09ah,09bh,0fah,0e3h,092h,0e0h,09ah,0e4h,02eh,0e5h,0e4h,0deh	;c043
	defb 086h,020h,096h,0fdh,096h,0deh,094h,0f9h,0e4h,020h,09ah,0deh,09ah,0e9h,020h,09ch	;c053
	defb 0deh,099h,0fdh,0eah,020h,0b6h,0ddh,0c0h,0ddh,09dh,097h,0deh,0efh,09ch,0e0h,02eh	;c063
	defb 000h	;c073
; 168: Pero entonces, jefe, ¿quién mató a los otros tres? ¿O hay un asesino distinto para cada uno, como en Goko?
mensaje_168:
	defb 0a2h,09ch,096h,09ch,020h,0ceh,0deh,0bdh,020h,0eeh,096h,0e9h,020h,033h,0e6h,0fdh	;c074   「しかし ボス ほかの 3にんを やったのは だれなんでしょう? あるいは ごこの じけんのように ひとつづつ べつの はんにんが いるんでしょうか..
	defb 086h,020h,0f4h,08fh,0e0h,0e9h,0eah,020h,0e0h,0deh,0fah,0e5h,0fdh,0e3h,0deh,09ch	;c084
	defb 08eh,093h,03fh,020h,091h,0f9h,092h,0eah,020h,09ah,0deh,09ah,0e9h,020h,09ch,0deh	;c094
	defb 099h,0fdh,0e9h,0f6h,093h,0e6h,020h,0ebh,0e4h,0e2h,0e2h,0deh,0e2h,020h,0edh,0deh	;c0a4
	defb 0e2h,0e9h,020h,0eah,0fdh,0e6h,0fdh,096h,0deh,020h,092h,0f9h,0fdh,0e3h,0deh,09ch	;c0b4
	defb 08eh,093h,096h,02eh,02eh,000h	;c0c4
; 169: Masuda, en la bahía de Tokio. Iijima, muerto en Kitahama; Masuda lo chantajeaba. Y Shiraki, en el puerto de Abashiri, al que buscaban unos mafiosos.
mensaje_169:
	defb 0a2h,0e4h,093h,097h,08eh,093h,0fch,0fdh,0e9h,020h,0efh,09dh,0e0h,0deh,02eh,097h	;c0ca   「とうきょうわんの ますだ.きたはまで ころされた いいじま.かれは ますだに おどされていたらしい..そして あばしりこうの しらき.しらきも また ヤクザに おわれていた.
	defb 0e0h,0eah,0efh,0e3h,0deh,020h,09ah,0fbh,09bh,0fah,0e0h,020h,092h,092h,09ch,0deh	;c0da
	defb 0efh,02eh,096h,0fah,0eah,020h,0efh,09dh,0e0h,0deh,0e6h,020h,095h,0e4h,0deh,09bh	;c0ea
	defb 0fah,0e3h,092h,0e0h,0f7h,09ch,092h,02eh,02eh,09fh,09ch,0e3h,020h,091h,0eah,0deh	;c0fa
	defb 09ch,0f8h,09ah,093h,0e9h,020h,09ch,0f7h,097h,02eh,09ch,0f7h,097h,0f3h,020h,0efh	;c10a
	defb 0e0h,020h,0d4h,0b8h,0bbh,0deh,0e6h,020h,095h,0fch,0fah,0e3h,092h,0e0h,02eh,000h	;c11a
; 170: Y hemos oído muchas más cosas en muchos sitios. Ordénelo todo en la cabeza una vez más, ¡y dé con el verdadero culpable!
mensaje_170:
	defb 0a2h,09fh,0e9h,0eeh,096h,020h,092h,0fbh,0fdh,0e5h,020h,0eah,0deh,09ch,08eh,0e3h	;c12a   「そのほか いろんな ばしょで いろんな はなしを ききました.もういちど あたまのなかで せいりしてみてください.そして しんはんにんを つきとめるのです!
	defb 0deh,020h,092h,0fbh,0fdh,0e5h,020h,0eah,0e5h,09ch,086h,020h,097h,097h,0efh,09ch	;c13a
	defb 0e0h,02eh,0f3h,093h,092h,0e1h,0e4h,0deh,020h,091h,0e0h,0efh,0e9h,0e5h,096h,0e3h	;c14a
	defb 0deh,020h,09eh,092h,0f8h,09ch,0e3h,0f0h,0e3h,098h,0e0h,0deh,09bh,092h,02eh,09fh	;c15a
	defb 09ch,0e3h,020h,09ch,0fdh,0eah,0fdh,0e6h,0fdh,086h,020h,0e2h,097h,0e4h,0f2h,0f9h	;c16a
	defb 0e9h,0e3h,0deh,09dh,021h,000h	;c17a
; 171: El agua está tan fría que no sé cómo no se hiela.
mensaje_171:
	defb 0a2h,0f0h,09dh,0deh,0eah,020h,0e4h,0e3h,0f3h,0e2h,0f2h,0e0h,098h,020h,09ah,095h	;c180   「みずは とてもつめたく こおっていないのが ふしぎなくらいです
	defb 08fh,0e3h,092h,0e5h,092h,0e9h,096h,0deh,020h,0ech,09ch,097h,0deh,0e5h,098h,0f7h	;c190
	defb 092h,0e3h,0deh,09dh,000h	;c1a0
mensaje_172:
	defb 023h,059h,000h	;c1a5   el mismo que el 89
mensaje_173:
	defb 037h,0f9h,04bh,039h,008h,0fch,00dh,0feh,073h,067h,073h,061h,06fh,056h,076h,056h	;c1a8   no lo pide nadie
	defb 07ch,05dh,07eh,063h,07fh,06eh,080h,077h,068h,077h,068h,067h,073h,067h,0f9h,078h	;c1b8
	defb 064h,00dh,0fch,00ah,0feh,06fh,056h,06bh,050h,067h,04bh,067h,04ah,06ch,04bh,06ch	;c1c8
	defb 049h,068h,044h,06ah,043h,072h,047h,074h,04ah,076h,056h,06fh,056h,0f9h,06eh,050h	;c1d8
	defb 00ah,0fch,001h,0feh,040h,077h,041h,06dh,049h,05bh,05ah,05dh,060h,05dh,06bh,062h	;c1e8
	defb 073h,06ah,07dh,077h,040h,077h,0f9h,064h	;c1f8

; ===== EL CODIGO MAQUINA =====
lc3a9h:	equ 0x0c3a9

entrada_creditos:
	jp escribe_mensaje	;c200

entrada_fin:
	jp escribe_cadena	;c203

entrada_imagen_final:
	jp dibuja	;c206

; El mensaje numero N, que llega como entero del BASIC
escribe_mensaje:
	push hl	;c209   ; donde esta el argumento: ahi se dejara el resultado
	inc hl	;c20a   ; el entero empieza dos bytes mas alla
	inc hl	;c20b
	push hl	;c20c
	ld b,(hl)	;c20d   ; que mensaje

busca_mensaje:
	ld hl,0a600h	;c20e   ; el primero

busca_mensaje_2:
	ld a,(hl)	;c211
	or a	;c212   ; un cero acaba cada mensaje
	inc hl	;c213
	jr z,busca_mensaje_3	;c214
	jr busca_mensaje_2	;c216

busca_mensaje_3:
	djnz busca_mensaje_2	;c218   ; todavia no es este
	ld a,(hl)	;c21a
	cp 02ah	;c21b   ; "*": no es un texto, es un numero para el BASIC
	jr z,es_un_numero	;c21d
	cp 023h	;c21f   ; "#": es el mismo que otro
	jr nz,es_un_texto	;c221
	inc hl	;c223
	ld a,(hl)	;c224
	ld b,a	;c225   ; el numero del otro
	jr busca_mensaje	;c226

es_un_numero:
	inc hl	;c228
	ld a,(hl)	;c229
	sub 030h	;c22a   ; de letra a numero
	jr devuelve_al_basic	;c22c

es_un_texto:
	cp 0a2h	;c22e   ; empieza por comillas: habla el ayudante
	jr nz,escribe_el_texto	;c230
	push hl	;c232
	ld hl,0c39ch	;c233   ; su nombre delante
	xor a	;c236   ; sin cerrar las comillas
	call escribe_hasta_el_cero	;c237
	pop hl	;c23a

escribe_el_texto:
	call pita_sin_estropear	;c23b   ; un solo sonido a la vez
	scf	;c23e   ; al final, cierra las comillas
	call escribe_hasta_el_cero	;c23f
	xor a	;c242   ; devuelve cero

devuelve_al_basic:
	pop hl	;c243
	ld (hl),a	;c244   ; el resultado, byte bajo
	inc hl	;c245
	xor a	;c246
	ld (hl),a	;c247   ; y byte alto
	pop hl	;c248
	ret	;c249

; Escribe hasta un cero; con acarreo, cierra las comillas
escribe_hasta_el_cero:
	push af	;c24a   ; si hay que cerrar las comillas

escribe_hasta_el_cero_2:
	ld a,(hl)	;c24b
	or a	;c24c   ; el final
	jr z,cierra_las_comillas	;c24d
	call escribe_una_letra	;c24f
	inc hl	;c252
	jr escribe_hasta_el_cero_2	;c253

cierra_las_comillas:
	pop af	;c255
	ret nc	;c256   ; no hacia falta
	ld a,0a3h	;c257   ; las de cerrar

; Escribe una letra en la pantalla de dibujos
escribe_una_letra:
	push hl	;c259
	push af	;c25a
	ld hl,(0c39ah)	;c25b   ; columna y linea del texto
	ld h,000h	;c25e   ; la columna
	sla l	;c260   ; por ocho puntos
	rl h	;c262
	sla l	;c264   ; por ocho
	rl h	;c266
	sla l	;c268   ; en total
	rl h	;c26a
	ld (0fcb7h),hl	;c26c   ; donde escribira la BIOS, X
	ld hl,(0c39bh)	;c26f   ; columna y linea del texto
	ld h,000h	;c272   ; la linea
	sla l	;c274   ; por ocho puntos
	rl h	;c276
	sla l	;c278   ; por ocho
	rl h	;c27a
	sla l	;c27c   ; en total
	rl h	;c27e
	ld (0fcb9h),hl	;c280   ; y la Y
	call 0008dh	;c283   ; escribe una letra en la pantalla de dibujos
	call avanza_el_cursor	;c286
	pop af	;c289
	pop hl	;c28a
	ret	;c28b

avanza_el_cursor:
	ld a,(0c39ah)	;c28c   ; columna y linea del texto
	inc a	;c28f
	ld (0c39ah),a	;c290   ; columna y linea del texto
	cp 01fh	;c293   ; no cabe otra en la linea
	jr nz,cursor_avanzado	;c295
	ld a,001h	;c297   ; a la primera columna
	ld (0c39ah),a	;c299   ; columna y linea del texto
	ld a,(0c39bh)	;c29c   ; columna y linea del texto
	inc a	;c29f
	ld (0c39bh),a	;c2a0   ; columna y linea del texto
	cp 017h	;c2a3   ; ni otra linea en la pantalla
	jr nz,cursor_avanzado	;c2a5
	call sube_una_linea	;c2a7
	ld a,016h	;c2aa   ; se queda en la ultima
	ld (0c39bh),a	;c2ac   ; columna y linea del texto

cursor_avanzado:
	ret	;c2af

; Sube una linea todo el texto
sube_una_linea:
	push bc	;c2b0   ; no estropea nada
	push de	;c2b1
	push hl	;c2b2
	push af	;c2b3
	ld hl,(0f3cbh)	;c2b4   ; donde estan los dibujos en la VRAM
	call sube_una_linea_2	;c2b7
	pop af	;c2ba
	pop hl	;c2bb
	pop de	;c2bc
	pop bc	;c2bd   ; todo como estaba
	ret	;c2be

sube_una_linea_2:
	ld de,01100h	;c2bf   ; la segunda linea del texto
	add hl,de	;c2c2
	push hl	;c2c3
	ld de,00100h	;c2c4   ; a la primera
	or a	;c2c7
	sbc hl,de	;c2c8
	ex de,hl	;c2ca
	pop hl	;c2cb
	ld c,007h	;c2cc   ; siete lineas

sube_una_linea_3:
	ld b,000h	;c2ce   ; de 256 bytes

sube_una_linea_4:
	call 0004ah	;c2d0   ; de la VRAM
	ex de,hl	;c2d3
	call 0004dh	;c2d4   ; a la VRAM, byte a byte: por eso tarda
	ex de,hl	;c2d7
	inc de	;c2d8
	inc hl	;c2d9
	djnz sube_una_linea_4	;c2da
	dec c	;c2dc
	jr nz,sube_una_linea_3	;c2dd
	ret	;c2df

; El texto que llega del BASIC, con cuatro letras especiales
escribe_cadena:
	call pita_sin_estropear	;c2e0   ; un solo sonido a la vez
	cp 003h	;c2e3   ; si no es un texto, nada
	ret nz	;c2e5
	push de	;c2e6
	push af	;c2e7
	ex de,hl	;c2e8
	ld b,(hl)	;c2e9   ; cuanto mide
	inc hl	;c2ea
	ld a,(hl)	;c2eb
	inc hl	;c2ec
	ld h,(hl)	;c2ed   ; y donde esta
	ld l,a	;c2ee

letra_de_la_cadena:
	ld a,(hl)	;c2ef
	cp 07ch	;c2f0   ; "|": a la linea siguiente
	jr nz,no_es_cambio_de_linea	;c2f2
	ld a,01eh	;c2f4   ; como si estuviera en la ultima columna
	ld (0c39ah),a	;c2f6   ; columna y linea del texto
	call avanza_el_cursor	;c2f9
	jr otra_letra	;c2fc

no_es_cambio_de_linea:
	cp 07eh	;c2fe   ; "~": limpia la zona del texto
	jr nz,no_es_limpiar	;c300
	call limpia_el_texto	;c302
	jr otra_letra	;c305

no_es_limpiar:
	cp 060h	;c307   ; "`": limpia el menu
	jr nz,no_es_limpiar_el_menu	;c309
	call limpia_el_menu	;c30b
	jr otra_letra	;c30e

no_es_limpiar_el_menu:
	cp 05fh	;c310   ; "_": detras van la columna y la linea
	jr nz,letra_corriente	;c312
	inc hl	;c314
	ld a,(hl)	;c315
	ld (0c39ah),a	;c316   ; la columna
	dec b	;c319
	jr z,fin_de_la_cadena	;c31a
	inc hl	;c31c
	ld a,(hl)	;c31d
	ld (0c39bh),a	;c31e   ; la linea
	dec b	;c321
	jr z,fin_de_la_cadena	;c322
	jr otra_letra	;c324

letra_corriente:
	call escribe_una_letra	;c326

otra_letra:
	inc hl	;c329
	djnz letra_de_la_cadena	;c32a   ; hasta acabar

fin_de_la_cadena:
	pop af	;c32c
	pop de	;c32d
	ret	;c32e

; Limpia los ocho renglones de abajo
limpia_el_texto:
	push bc	;c32f
	push de	;c330
	push hl	;c331
	push af	;c332
	ld hl,(0f3cbh)	;c333   ; donde estan los dibujos en la VRAM
	ld de,01000h	;c336   ; el ultimo tercio
	add hl,de	;c339
	ld bc,00800h	;c33a   ; entero
	xor a	;c33d
	call 00056h	;c33e   ; llena un trozo de VRAM con A
	ld a,(0f3e9h)	;c341   ; el color de la letra
	sla a	;c344   ; a la mitad alta
	sla a	;c346   ; cuatro
	sla a	;c348   ; veces
	sla a	;c34a   ; en total
	ld b,a	;c34c
	ld a,(0f3eah)	;c34d   ; y el del fondo
	and 00fh	;c350
	or b	;c352
	ld hl,(0f3c9h)	;c353   ; donde estan los colores en la VRAM
	ld de,01000h	;c356   ; el ultimo tercio
	add hl,de	;c359
	ld bc,00800h	;c35a
	call 00056h	;c35d   ; llena un trozo de VRAM con A
	ld a,001h	;c360   ; primera columna
	ld (0c39ah),a	;c362   ; columna y linea del texto
	ld a,010h	;c365   ; linea 16
	ld (0c39bh),a	;c367   ; columna y linea del texto
	pop af	;c36a
	pop hl	;c36b
	pop de	;c36c
	pop bc	;c36d
	ret	;c36e

; Limpia la columna del menu
limpia_el_menu:
	push bc	;c36f
	push de	;c370
	push hl	;c371
	push af	;c372
	ld hl,(0f3cbh)	;c373   ; donde estan los dibujos en la VRAM
	ld de,00090h	;c376   ; desde la columna 18
	add hl,de	;c379
	ld c,010h	;c37a   ; dieciseis lineas

limpia_el_menu_2:
	ld b,070h	;c37c   ; catorce letras

limpia_el_menu_3:
	xor a	;c37e   ; un cero: nada dibujado
	call 0004dh	;c37f   ; escribe un byte en la VRAM
	inc hl	;c382
	djnz limpia_el_menu_3	;c383
	add hl,de	;c385   ; hasta la linea siguiente
	dec c	;c386
	jr nz,limpia_el_menu_2	;c387
	pop af	;c389
	pop hl	;c38a
	pop de	;c38b
	pop bc	;c38c
	ret	;c38d

; Un pitido de la BIOS, sin perder los registros
pita_sin_estropear:
	push bc	;c38e   ; la BIOS los cambia todos
	push de	;c38f
	push hl	;c390
	push af	;c391
	call 000c0h	;c392   ; el pitido
	pop af	;c395
	pop hl	;c396
	pop de	;c397
	pop bc	;c398   ; y aqui vuelven
	ret	;c399

; Columna y linea del texto
cursor:
	defb 001h,010h	;c39a

; Shun
nombre_del_ayudante:
	defb 0bch,0adh,0ddh,000h	;c39c

; Una lista de ordenes, cuya direccion llega del BASIC
dibuja:
	cp 002h	;c3a0   ; si no es un entero, nada
	ret nz	;c3a2
	inc hl	;c3a3   ; el entero empieza dos bytes mas alla
	inc hl	;c3a4
	ld a,(hl)	;c3a5
	inc hl	;c3a6
	ld h,(hl)	;c3a7   ; donde esta la lista
	ld l,a	;c3a8

L_C3A9:
	ld de,lc3a9h	;c3a9
	push de	;c3ac   ; al acabar cada orden se vuelve aqui
	ld a,(hl)	;c3ad
	inc hl	;c3ae
	cp 0ffh	;c3af   ; el final
	jr nz,que_orden_es	;c3b1
	pop de	;c3b3   ; fuera la vuelta
	ret	;c3b4

que_orden_es:
	cp 0feh	;c3b5   ; una linea
	jr z,linea	;c3b7
	cp 0fdh	;c3b9   ; un punto
	jr z,punto	;c3bb
	cp 0fch	;c3bd   ; cambiar de color
	jr z,cambia_de_color	;c3bf
	cp 0fbh	;c3c1   ; un rectangulo lleno
	jr z,rectangulo_lleno	;c3c3
	cp 0fah	;c3c5   ; un rectangulo
	jr z,rectangulo	;c3c7
	cp 0f9h	;c3c9   ; rellenar
	jr z,rellena	;c3cb
	ld bc,(0c448h)	;c3cd   ; cualquier otra cosa: otra linea desde donde quedo
	ld de,(0c44ah)	;c3d1   ; la X y la Y de antes
	call punto_de_partida	;c3d5
	dec hl	;c3d8   ; lo leido ya era la X
	call lee_un_punto	;c3d9
	jp 058fch	;c3dc   ; la rutina del BASIC para LINE

linea:
	call lee_un_punto	;c3df
	call punto_de_partida	;c3e2
	call lee_un_punto	;c3e5
	jp 058fch	;c3e8   ; la rutina del BASIC para LINE

punto:
	call lee_un_punto	;c3eb
	jp 057f5h	;c3ee   ; la del BASIC para PSET

cambia_de_color:
	ld a,(hl)	;c3f1
	inc hl	;c3f2
	ld (0c44ch),a	;c3f3   ; la X, la Y y el color de la ultima orden
	call 0011ah	;c3f6   ; el color de dibujar
	ret	;c3f9

rectangulo_lleno:
	call lee_un_punto	;c3fa
	call punto_de_partida	;c3fd
	ld (0fcb7h),bc	;c400   ; la X
	ld (0fcb9h),de	;c404   ; la Y
	call lee_un_punto	;c408
	jp 05912h	;c40b   ; la del BASIC para LINE con BF

rectangulo:
	call lee_un_punto	;c40e
	call punto_de_partida	;c411
	call lee_un_punto	;c414
	jp 058c1h	;c417   ; la del BASIC para LINE con B

rellena:
	call lee_un_punto	;c41a
	ld a,(hl)	;c41d
	call 0011ah	;c41e   ; el color
	inc hl	;c421
	call 00129h	;c422   ; y el mismo para el borde
	call 059e3h	;c425   ; la rutina del BASIC para PAINT
	ld a,(0c44ch)	;c428   ; otra vez el color de antes
	jp 0011ah	;c42b   ; el color de dibujar

; Lee X e Y de la lista
lee_un_punto:
	ld b,000h	;c42e   ; X
	ld c,(hl)	;c430
	inc hl	;c431
	ld d,000h	;c432   ; Y
	ld e,(hl)	;c434
	inc hl	;c435
	ld (0c448h),bc	;c436   ; la X, la Y y el color de la ultima orden
	ld (0c44ah),de	;c43a   ; la X, la Y y el color de la ultima orden
	ret	;c43e

; Deja el punto donde lo busca el BASIC
punto_de_partida:
	ld (0fcb3h),bc	;c43f   ; la X de partida
	ld (0fcb5h),de	;c443   ; la Y de partida
	ret	;c447

; La X, la Y y el color de la ultima orden
punto_y_color:
	defb 03ch,000h,032h,000h,00dh	;c448

; Un trozo de datos que no usa nadie
resto_2:
	defb 055h,077h,0fah,073h,052h,078h,077h,0fch,003h,0feh,068h,029h,063h,02eh,067h,031h	;c44d
	defb 06eh,031h,071h,02eh,070h,02ch,06dh,029h,068h,029h,0f9h,069h,02dh,003h,0ffh,0fch	;c45d
	defb 00ch,0fah,008h,008h,08fh,077h,0fch,007h,0feh,03ch,008h,04bh,00eh,05eh,016h,070h	;c46d
	defb 00dh,086h,008h,03ch,008h,0f9h,05ah,00ah,007h,0fch,003h,0feh,008h,02dh,019h,02dh	;c47d
	defb 025h,02bh,025h,020h,034h,01fh,03ch,022h,04bh,028h,054h,021h,05bh,023h,064h,02ah	;c48d
	defb 075h,029h,07ah,026h,08fh,02eh,008h,02eh,008h,02dh,0f9h,025h,02ch,003h,0fah,008h	;c49d
	defb 02fh,08fh,077h,0fch,00ah,0fah,008h,039h,08fh,077h,0fch,005h,0feh,08fh,039h,046h	;c4ad
	defb 039h,040h,03bh,040h,03eh,048h,044h,05fh,04dh,085h,058h,08fh,05ah,08fh,039h,0fah	;c4bd
	defb 04bh,03bh,08fh,042h,0f9h,045h,03dh,005h,0fch,002h,0feh,008h,032h,022h,033h,02eh	;c4cd
	defb 02fh,035h,027h,037h,01fh,034h,016h,037h,00dh,033h,008h,008h,008h,008h,032h,0fah	;c4dd
	defb 00ah,00ah,02ah,02ch,0f9h,009h,00ah,002h,0fch,00dh,0feh,008h,061h,00dh,057h,010h	;c4ed
	defb 049h,012h,033h	;c4fd

; ===== LOS DIBUJOS: listas de ordenes, que empiezan todas con su color =====

; Shiretoko Goko: el cuarto muerto
dibujo_c500:
	defb 0fch,007h	;c500   color 7
	defb 0fah,008h,008h,08fh,077h	;c502   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ch	;c507   color 12
	defb 0feh,008h,00fh,00eh,00dh	;c509   linea de 8,15 a 14,13
	defb 040h,014h	;c50e   sigue hasta 64,20
	defb 056h,015h	;c510   sigue hasta 86,21
	defb 063h,00dh	;c512   sigue hasta 99,13
	defb 082h,016h	;c514   sigue hasta 130,22
	defb 08fh,013h	;c516   sigue hasta 143,19
	defb 08fh,01ah	;c518   sigue hasta 143,26
	defb 008h,01ah	;c51a   sigue hasta 8,26
	defb 008h,00fh	;c51c   sigue hasta 8,15
	defb 0f9h,014h,014h,00ch	;c51e   rellena desde 20,20 con el color 12
	defb 0fah,008h,01bh,08fh,077h	;c522   rectangulo lleno de 8,27 a 143,119
	defb 0fch,005h	;c527   color 5
	defb 0fah,008h,032h,08fh,077h	;c529   rectangulo lleno de 8,50 a 143,119
	defb 0fch,00ah	;c52e   color 10
	defb 0feh,008h,034h,01bh,03ah	;c530   linea de 8,52 a 27,58
	defb 020h,03dh	;c535   sigue hasta 32,61
	defb 02dh,03dh	;c537   sigue hasta 45,61
	defb 03eh,03fh	;c539   sigue hasta 62,63
	defb 04bh,044h	;c53b   sigue hasta 75,68
	defb 04ch,048h	;c53d   sigue hasta 76,72
	defb 04bh,04ah	;c53f   sigue hasta 75,74
	defb 03ah,051h	;c541   sigue hasta 58,81
	defb 04bh,065h	;c543   sigue hasta 75,101
	defb 05ch,068h	;c545   sigue hasta 92,104
	defb 06dh,077h	;c547   sigue hasta 109,119
	defb 008h,077h	;c549   sigue hasta 8,119
	defb 008h,034h	;c54b   sigue hasta 8,52
	defb 0fah,008h,046h,032h,077h	;c54d   rectangulo lleno de 8,70 a 50,119
	defb 0f9h,00fh,03ch,00ah	;c552   rellena desde 15,60 con el color 10
	defb 0fch,00dh	;c556   color 13
	defb 0feh,03ch,01ch,044h,01ch	;c558   linea de 60,28 a 68,28
	defb 0fch,004h	;c55d   color 4
	defb 0feh,023h,045h,024h,02dh	;c55f   linea de 35,69 a 36,45
	defb 021h,02ah	;c564   sigue hasta 33,42
	defb 022h,022h	;c566   sigue hasta 34,34
	defb 024h,01ah	;c568   sigue hasta 36,26
	defb 027h,019h	;c56a   sigue hasta 39,25
	defb 02fh,019h	;c56c   sigue hasta 47,25
	defb 040h,018h	;c56e   sigue hasta 64,24
	defb 03fh,01bh	;c570   sigue hasta 63,27
	defb 030h,01eh	;c572   sigue hasta 48,30
	defb 031h,027h	;c574   sigue hasta 49,39
	defb 02fh,02ah	;c576   sigue hasta 47,42
	defb 030h,045h	;c578   sigue hasta 48,69
	defb 023h,045h	;c57a   sigue hasta 35,69
	defb 0f9h,028h,028h,004h	;c57c   rellena desde 40,40 con el color 4
	defb 0fch,005h	;c580   color 5
	defb 0feh,029h,032h,029h,042h	;c582   linea de 41,50 a 41,66
	defb 0fch,00bh	;c587   color 11
	defb 0feh,027h,018h,027h,014h	;c589   linea de 39,24 a 39,20
	defb 030h,014h	;c58e   sigue hasta 48,20
	defb 02fh,018h	;c590   sigue hasta 47,24
	defb 027h,018h	;c592   sigue hasta 39,24
	defb 0f9h,02bh,016h,00bh	;c594   rellena desde 43,22 con el color 11
	defb 0fch,00ch	;c598   color 12
	defb 0fdh,02ah,015h	;c59a   punto en 42,21
	defb 0fdh,02dh,015h	;c59d   punto en 45,21
	defb 0fch,004h	;c5a0   color 4
	defb 0feh,027h,013h,028h,00fh	;c5a2   linea de 39,19 a 40,15
	defb 02ch,00eh	;c5a7   sigue hasta 44,14
	defb 030h,010h	;c5a9   sigue hasta 48,16
	defb 031h,011h	;c5ab   sigue hasta 49,17
	defb 030h,013h	;c5ad   sigue hasta 48,19
	defb 027h,013h	;c5af   sigue hasta 39,19
	defb 0f9h,02bh,012h,004h	;c5b1   rellena desde 43,18 con el color 4
	defb 0fch,00dh	;c5b5   color 13
	defb 0feh,01ch,04ah,031h,03dh	;c5b7   linea de 28,74 a 49,61
	defb 046h,00bh	;c5bc   sigue hasta 70,11
	defb 049h,00ch	;c5be   sigue hasta 73,12
	defb 051h,00ah	;c5c0   sigue hasta 81,10
	defb 049h,01dh	;c5c2   sigue hasta 73,29
	defb 03eh,040h	;c5c4   sigue hasta 62,64
	defb 03dh,044h	;c5c6   sigue hasta 61,68
	defb 041h,04ah	;c5c8   sigue hasta 65,74
	defb 036h,04ah	;c5ca   sigue hasta 54,74
	defb 035h,049h	;c5cc   sigue hasta 53,73
	defb 032h,04ah	;c5ce   sigue hasta 50,74
	defb 01ch,04ah	;c5d0   sigue hasta 28,74
	defb 0f9h,03ch,032h,00dh	;c5d2   rellena desde 60,50 con el color 13
	defb 0fch,00fh	;c5d6   color 15
	defb 0feh,018h,051h,018h,055h	;c5d8   linea de 24,81 a 24,85
	defb 027h,058h	;c5dd   sigue hasta 39,88
	defb 037h,05eh	;c5df   sigue hasta 55,94
	defb 02fh,062h	;c5e1   sigue hasta 47,98
	defb 022h,05dh	;c5e3   sigue hasta 34,93
	defb 01eh,05fh	;c5e5   sigue hasta 30,95
	defb 028h,069h	;c5e7   sigue hasta 40,105
	defb 032h,069h	;c5e9   sigue hasta 50,105
	defb 043h,063h	;c5eb   sigue hasta 67,99
	defb 04bh,065h	;c5ed   sigue hasta 75,101
	defb 054h,064h	;c5ef   sigue hasta 84,100
	defb 05ah,05fh	;c5f1   sigue hasta 90,95
	defb 053h,057h	;c5f3   sigue hasta 83,87
	defb 048h,053h	;c5f5   sigue hasta 72,83
	defb 041h,050h	;c5f7   sigue hasta 65,80
	defb 03ah,050h	;c5f9   sigue hasta 58,80
	defb 027h,051h	;c5fb   sigue hasta 39,81
	defb 01bh,050h	;c5fd   sigue hasta 27,80
	defb 018h,051h	;c5ff   sigue hasta 24,81
	defb 0f9h,046h,05ah,00fh	;c601   rellena desde 70,90 con el color 15
	defb 0fch,001h	;c605   color 1
	defb 0feh,028h,051h,028h,05ch	;c607   linea de 40,81 a 40,92
	defb 02fh,05fh	;c60c   sigue hasta 47,95
	defb 037h,05dh	;c60e   sigue hasta 55,93
	defb 03ah,05ah	;c610   sigue hasta 58,90
	defb 03ah,051h	;c612   sigue hasta 58,81
	defb 034h,04fh	;c614   sigue hasta 52,79
	defb 02bh,04eh	;c616   sigue hasta 43,78
	defb 028h,051h	;c618   sigue hasta 40,81
	defb 0f9h,032h,055h,001h	;c61a   rellena desde 50,85 con el color 1
	defb 0fch,00bh	;c61e   color 11
	defb 0feh,018h,051h,00fh,054h	;c620   linea de 24,81 a 15,84
	defb 00fh,057h	;c625   sigue hasta 15,87
	defb 018h,055h	;c627   sigue hasta 24,85
	defb 018h,051h	;c629   sigue hasta 24,81
	defb 0f9h,012h,054h,00bh	;c62b   rellena desde 18,84 con el color 11
	defb 0feh,022h,05ch,01bh,05ah	;c62f   linea de 34,92 a 27,90
	defb 01bh,05ch	;c634   sigue hasta 27,92
	defb 01eh,05fh	;c636   sigue hasta 30,95
	defb 022h,05ch	;c638   sigue hasta 34,92
	defb 0f9h,01eh,05dh,00bh	;c63a   rellena desde 30,93 con el color 11
	defb 0fch,004h	;c63e   color 4
	defb 0feh,05fh,077h,065h,057h	;c640   linea de 95,119 a 101,87
	defb 069h,04eh	;c645   sigue hasta 105,78
	defb 075h,04bh	;c647   sigue hasta 117,75
	defb 077h,047h	;c649   sigue hasta 119,71
	defb 087h,047h	;c64b   sigue hasta 135,71
	defb 089h,049h	;c64d   sigue hasta 137,73
	defb 08fh,04ah	;c64f   sigue hasta 143,74
	defb 08fh,077h	;c651   sigue hasta 143,119
	defb 05fh,077h	;c653   sigue hasta 95,119
	defb 0fah,06eh,050h,08fh,077h	;c655   rectangulo lleno de 110,80 a 143,119
	defb 0f9h,064h,06eh,004h	;c65a   rellena desde 100,110 con el color 4
	defb 0fch,00bh	;c65e   color 11
	defb 0feh,077h,047h,072h,047h	;c660   linea de 119,71 a 114,71
	defb 06eh,039h	;c665   sigue hasta 110,57
	defb 071h,033h	;c667   sigue hasta 113,51
	defb 089h,033h	;c669   sigue hasta 137,51
	defb 089h,03bh	;c66b   sigue hasta 137,59
	defb 087h,047h	;c66d   sigue hasta 135,71
	defb 077h,047h	;c66f   sigue hasta 119,71
	defb 0f9h,078h,03ch,00bh	;c671   rellena desde 120,60 con el color 11
	defb 0fch,001h	;c675   color 1
	defb 0feh,071h,033h,074h,03ch	;c677   linea de 113,51 a 116,60
	defb 077h,038h	;c67c   sigue hasta 119,56
	defb 07ah,03ah	;c67e   sigue hasta 122,58
	defb 078h,03fh	;c680   sigue hasta 120,63
	defb 077h,03fh	;c682   sigue hasta 119,63
	defb 07ah,047h	;c684   sigue hasta 122,71
	defb 087h,047h	;c686   sigue hasta 135,71
	defb 089h,03bh	;c688   sigue hasta 137,59
	defb 089h,033h	;c68a   sigue hasta 137,51
	defb 071h,033h	;c68c   sigue hasta 113,51
	defb 0f9h,082h,03ch,001h	;c68e   rellena desde 130,60 con el color 1
	defb 0fch,004h	;c692   color 4
	defb 0feh,06eh,033h,089h,033h	;c694   linea de 110,51 a 137,51
	defb 08bh,02dh	;c699   sigue hasta 139,45
	defb 089h,028h	;c69b   sigue hasta 137,40
	defb 080h,026h	;c69d   sigue hasta 128,38
	defb 074h,026h	;c69f   sigue hasta 116,38
	defb 06fh,029h	;c6a1   sigue hasta 111,41
	defb 070h,030h	;c6a3   sigue hasta 112,48
	defb 06eh,033h	;c6a5   sigue hasta 110,51
	defb 0f9h,078h,02dh,004h	;c6a7   rellena desde 120,45 con el color 4
	defb 0fch,007h	;c6ab   color 7
	defb 0feh,075h,04bh,08ah,04bh	;c6ad   linea de 117,75 a 138,75
	defb 0feh,06dh,05fh,06ch,077h	;c6b2   linea de 109,95 a 108,119
	defb 0ffh	;c6b7   fin

; Los recién casados
dibujo_c6b8:
	defb 0fch,002h	;c6b8   color 2
	defb 0fah,008h,008h,08fh,077h	;c6ba   rectangulo lleno de 8,8 a 143,119
	defb 0fch,001h	;c6bf   color 1
	defb 0feh,06eh,04fh,063h,047h	;c6c1   linea de 110,79 a 99,71
	defb 05fh,045h	;c6c6   sigue hasta 95,69
	defb 05ah,03bh	;c6c8   sigue hasta 90,59
	defb 05ah,034h	;c6ca   sigue hasta 90,52
	defb 063h,027h	;c6cc   sigue hasta 99,39
	defb 06ah,019h	;c6ce   sigue hasta 106,25
	defb 074h,011h	;c6d0   sigue hasta 116,17
	defb 07ch,00fh	;c6d2   sigue hasta 124,15
	defb 084h,011h	;c6d4   sigue hasta 132,17
	defb 089h,016h	;c6d6   sigue hasta 137,22
	defb 08fh,016h	;c6d8   sigue hasta 143,22
	defb 08fh,01ah	;c6da   sigue hasta 143,26
	defb 08fh,041h	;c6dc   sigue hasta 143,65
	defb 08fh,046h	;c6de   sigue hasta 143,70
	defb 08fh,04bh	;c6e0   sigue hasta 143,75
	defb 08fh,04fh	;c6e2   sigue hasta 143,79
	defb 06eh,04fh	;c6e4   sigue hasta 110,79
	defb 0fah,06eh,01bh,08fh,04eh	;c6e6   rectangulo lleno de 110,27 a 143,78
	defb 0f9h,05fh,037h,001h	;c6eb   rellena desde 95,55 con el color 1
	defb 0fch,008h	;c6ef   color 8
	defb 0feh,052h,077h,053h,055h	;c6f1   linea de 82,119 a 83,85
	defb 059h,051h	;c6f6   sigue hasta 89,81
	defb 05ah,04dh	;c6f8   sigue hasta 90,77
	defb 05dh,049h	;c6fa   sigue hasta 93,73
	defb 063h,047h	;c6fc   sigue hasta 99,71
	defb 06ah,045h	;c6fe   sigue hasta 106,69
	defb 085h,048h	;c700   sigue hasta 133,72
	defb 08eh,04bh	;c702   sigue hasta 142,75
	defb 08fh,04fh	;c704   sigue hasta 143,79
	defb 08fh,053h	;c706   sigue hasta 143,83
	defb 08fh,061h	;c708   sigue hasta 143,97
	defb 08fh,06fh	;c70a   sigue hasta 143,111
	defb 08ch,077h	;c70c   sigue hasta 140,119
	defb 052h,077h	;c70e   sigue hasta 82,119
	defb 0fah,05fh,050h,08ch,077h	;c710   rectangulo lleno de 95,80 a 140,119
	defb 0f9h,05ah,055h,008h	;c715   rellena desde 90,85 con el color 8
	defb 0fch,00bh	;c719   color 11
	defb 0feh,06ah,045h,069h,041h	;c71b   linea de 106,69 a 105,65
	defb 069h,02eh	;c720   sigue hasta 105,46
	defb 06ch,02dh	;c722   sigue hasta 108,45
	defb 06fh,02eh	;c724   sigue hasta 111,46
	defb 075h,02eh	;c726   sigue hasta 117,46
	defb 07bh,02ah	;c728   sigue hasta 123,42
	defb 080h,023h	;c72a   sigue hasta 128,35
	defb 080h,02ch	;c72c   sigue hasta 128,44
	defb 084h,033h	;c72e   sigue hasta 132,51
	defb 08bh,037h	;c730   sigue hasta 139,55
	defb 08dh,03ch	;c732   sigue hasta 141,60
	defb 085h,048h	;c734   sigue hasta 133,72
	defb 081h,04bh	;c736   sigue hasta 129,75
	defb 078h,04dh	;c738   sigue hasta 120,77
	defb 072h,04ch	;c73a   sigue hasta 114,76
	defb 06eh,04ah	;c73c   sigue hasta 110,74
	defb 06ah,045h	;c73e   sigue hasta 106,69
	defb 0f9h,078h,03ch,00bh	;c740   rellena desde 120,60 con el color 11
	defb 0fch,001h	;c744   color 1
	defb 0feh,06eh,033h,06dh,034h	;c746   linea de 110,51 a 109,52
	defb 06dh,037h	;c74b   sigue hasta 109,55
	defb 06eh,038h	;c74d   sigue hasta 110,56
	defb 0feh,070h,033h,06fh,034h	;c74f   linea de 112,51 a 111,52
	defb 06fh,037h	;c754   sigue hasta 111,55
	defb 070h,038h	;c756   sigue hasta 112,56
	defb 0fah,075h,036h,076h,037h	;c758   rectangulo lleno de 117,54 a 118,55
	defb 0fah,080h,039h,081h,03ah	;c75d   rectangulo lleno de 128,57 a 129,58
	defb 0feh,086h,03ah,086h,03ch	;c762   linea de 134,58 a 134,60
	defb 084h,03eh	;c767   sigue hasta 132,62
	defb 0feh,088h,03ch,088h,03eh	;c769   linea de 136,60 a 136,62
	defb 086h,03fh	;c76e   sigue hasta 134,63
	defb 0feh,070h,041h,073h,040h	;c770   linea de 112,65 a 115,64
	defb 075h,043h	;c775   sigue hasta 117,67
	defb 078h,042h	;c777   sigue hasta 120,66
	defb 07ah,044h	;c779   sigue hasta 122,68
	defb 07ch,043h	;c77b   sigue hasta 124,67
	defb 07eh,045h	;c77d   sigue hasta 126,69
	defb 0fch,00bh	;c77f   color 11
	defb 0feh,082h,057h,07bh,052h	;c781   linea de 130,87 a 123,82
	defb 076h,051h	;c786   sigue hasta 118,81
	defb 072h,053h	;c788   sigue hasta 114,83
	defb 074h,056h	;c78a   sigue hasta 116,86
	defb 074h,05ch	;c78c   sigue hasta 116,92
	defb 079h,05fh	;c78e   sigue hasta 121,95
	defb 082h,057h	;c790   sigue hasta 130,87
	defb 0f9h,078h,05ah,00bh	;c792   rellena desde 120,90 con el color 11
	defb 0fch,006h	;c796   color 6
	defb 0feh,008h,077h,008h,056h	;c798   linea de 8,119 a 8,86
	defb 00ch,04eh	;c79d   sigue hasta 12,78
	defb 015h,047h	;c79f   sigue hasta 21,71
	defb 01fh,046h	;c7a1   sigue hasta 31,70
	defb 03bh,045h	;c7a3   sigue hasta 59,69
	defb 043h,045h	;c7a5   sigue hasta 67,69
	defb 04ah,047h	;c7a7   sigue hasta 74,71
	defb 054h,053h	;c7a9   sigue hasta 84,83
	defb 05bh,060h	;c7ab   sigue hasta 91,96
	defb 05bh,072h	;c7ad   sigue hasta 91,114
	defb 057h,077h	;c7af   sigue hasta 87,119
	defb 008h,077h	;c7b1   sigue hasta 8,119
	defb 0fah,014h,050h,04bh,077h	;c7b3   rectangulo lleno de 20,80 a 75,119
	defb 0f9h,00ah,064h,006h	;c7b8   rellena desde 10,100 con el color 6
	defb 0fch,001h	;c7bc   color 1
	defb 0feh,019h,032h,012h,02ch	;c7be   linea de 25,50 a 18,44
	defb 016h,018h	;c7c3   sigue hasta 22,24
	defb 02dh,008h	;c7c5   sigue hasta 45,8
	defb 036h,008h	;c7c7   sigue hasta 54,8
	defb 03eh,010h	;c7c9   sigue hasta 62,16
	defb 044h,00eh	;c7cb   sigue hasta 68,14
	defb 04ah,015h	;c7cd   sigue hasta 74,21
	defb 04ch,01eh	;c7cf   sigue hasta 76,30
	defb 049h,02dh	;c7d1   sigue hasta 73,45
	defb 045h,032h	;c7d3   sigue hasta 69,50
	defb 019h,032h	;c7d5   sigue hasta 25,50
	defb 0fah,01eh,019h,045h,032h	;c7d7   rectangulo lleno de 30,25 a 69,50
	defb 0f9h,019h,01eh,001h	;c7dc   rellena desde 25,30 con el color 1
	defb 0fch,00bh	;c7e0   color 11
	defb 0feh,019h,032h,01bh,030h	;c7e2   linea de 25,50 a 27,48
	defb 01bh,028h	;c7e7   sigue hasta 27,40
	defb 024h,026h	;c7e9   sigue hasta 36,38
	defb 02fh,023h	;c7eb   sigue hasta 47,35
	defb 03ah,01dh	;c7ed   sigue hasta 58,29
	defb 041h,028h	;c7ef   sigue hasta 65,40
	defb 041h,031h	;c7f1   sigue hasta 65,49
	defb 043h,030h	;c7f3   sigue hasta 67,48
	defb 045h,032h	;c7f5   sigue hasta 69,50
	defb 045h,035h	;c7f7   sigue hasta 69,53
	defb 041h,039h	;c7f9   sigue hasta 65,57
	defb 041h,03eh	;c7fb   sigue hasta 65,62
	defb 03bh,044h	;c7fd   sigue hasta 59,68
	defb 031h,049h	;c7ff   sigue hasta 49,73
	defb 02ch,049h	;c801   sigue hasta 44,73
	defb 022h,045h	;c803   sigue hasta 34,69
	defb 01bh,03eh	;c805   sigue hasta 27,62
	defb 01bh,038h	;c807   sigue hasta 27,56
	defb 019h,036h	;c809   sigue hasta 25,54
	defb 019h,032h	;c80b   sigue hasta 25,50
	defb 0fah,01eh,02ah,03fh,03dh	;c80d   rectangulo lleno de 30,42 a 63,61
	defb 0f9h,02dh,046h,00bh	;c812   rellena desde 45,70 con el color 11
	defb 0f9h,037h,023h,00bh	;c816   rellena desde 55,35 con el color 11
	defb 0fch,001h	;c81a   color 1
	defb 0fbh,01dh,026h,02ch,031h	;c81c   rectangulo de 29,38 a 44,49
	defb 0fbh,031h,026h,03fh,031h	;c821   rectangulo de 49,38 a 63,49
	defb 0feh,021h,02dh,023h,02ah	;c826   linea de 33,45 a 35,42
	defb 026h,02ah	;c82b   sigue hasta 38,42
	defb 028h,02dh	;c82d   sigue hasta 40,45
	defb 0feh,035h,02dh,037h,02ah	;c82f   linea de 53,45 a 55,42
	defb 03ah,02ah	;c834   sigue hasta 58,42
	defb 03bh,02dh	;c836   sigue hasta 59,45
	defb 0feh,01bh,02ch,01dh,02ch	;c838   linea de 27,44 a 29,44
	defb 0feh,02ch,02ch,031h,02ch	;c83d   linea de 44,44 a 49,44
	defb 0feh,03fh,02ch,041h,02ch	;c842   linea de 63,44 a 65,44
	defb 0fch,008h	;c847   color 8
	defb 0feh,026h,038h,026h,03ah	;c849   linea de 38,56 a 38,58
	defb 029h,03ch	;c84e   sigue hasta 41,60
	defb 033h,03ch	;c850   sigue hasta 51,60
	defb 037h,03ah	;c852   sigue hasta 55,58
	defb 037h,038h	;c854   sigue hasta 55,56
	defb 026h,038h	;c856   sigue hasta 38,56
	defb 0f9h,02dh,039h,008h	;c858   rellena desde 45,57 con el color 8
	defb 0fch,002h	;c85c   color 2
	defb 0feh,00eh,077h,011h,06dh	;c85e   linea de 14,119 a 17,109
	defb 011h,077h	;c863   sigue hasta 17,119
	defb 00eh,077h	;c865   sigue hasta 14,119
	defb 0f9h,010h,076h,002h	;c867   rellena desde 16,118 con el color 2
	defb 0fch,008h	;c86b   color 8
	defb 0feh,044h,068h,044h,072h	;c86d   linea de 68,104 a 68,114
	defb 04dh,077h	;c872   sigue hasta 77,119
	defb 05fh,077h	;c874   sigue hasta 95,119
	defb 05fh,06bh	;c876   sigue hasta 95,107
	defb 048h,063h	;c878   sigue hasta 72,99
	defb 044h,068h	;c87a   sigue hasta 68,104
	defb 0f9h,046h,06eh,008h	;c87c   rellena desde 70,110 con el color 8
	defb 0fch,00bh	;c880   color 11
	defb 0feh,050h,06eh,050h,076h	;c882   linea de 80,110 a 80,118
	defb 054h,077h	;c887   sigue hasta 84,119
	defb 05ch,077h	;c889   sigue hasta 92,119
	defb 05fh,074h	;c88b   sigue hasta 95,116
	defb 05fh,06dh	;c88d   sigue hasta 95,109
	defb 05bh,06bh	;c88f   sigue hasta 91,107
	defb 05ah,06ah	;c891   sigue hasta 90,106
	defb 055h,06bh	;c893   sigue hasta 85,107
	defb 050h,06eh	;c895   sigue hasta 80,110
	defb 0f9h,052h,072h,00bh	;c897   rellena desde 82,114 con el color 11
	defb 0fch,00fh	;c89b   color 15
	defb 0fah,033h,057h,036h,063h	;c89d   rectangulo lleno de 51,87 a 54,99
	defb 0fah,03eh,057h,041h,063h	;c8a2   rectangulo lleno de 62,87 a 65,99
	defb 0feh,037h,057h,03ah,05ah	;c8a7   linea de 55,87 a 58,90
	defb 03dh,057h	;c8ac   sigue hasta 61,87
	defb 03dh,05bh	;c8ae   sigue hasta 61,91
	defb 03ah,05fh	;c8b0   sigue hasta 58,95
	defb 037h,05bh	;c8b2   sigue hasta 55,91
	defb 037h,057h	;c8b4   sigue hasta 55,87
	defb 0f9h,03ah,05ch,00fh	;c8b6   rellena desde 58,92 con el color 15
	defb 0fch,00eh	;c8ba   color 14
	defb 0feh,083h,059h,084h,059h	;c8bc   linea de 131,89 a 132,89
	defb 08ch,065h	;c8c1   sigue hasta 140,101
	defb 0feh,079h,05fh,077h,061h	;c8c3   linea de 121,95 a 119,97
	defb 07dh,06fh	;c8c8   sigue hasta 125,111
	defb 081h,077h	;c8ca   sigue hasta 129,119
	defb 0ffh	;c8cc   fin

; El puesto del aparcamiento
dibujo_c8cd:
	defb 0fch,007h	;c8cd   color 7
	defb 0fah,008h,008h,08fh,077h	;c8cf   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ch	;c8d4   color 12
	defb 0fah,008h,064h,08fh,077h	;c8d6   rectangulo lleno de 8,100 a 143,119
	defb 0fch,00ah	;c8db   color 10
	defb 0fah,008h,00fh,069h,01dh	;c8dd   rectangulo lleno de 8,15 a 105,29
	defb 0fah,008h,01eh,067h,077h	;c8e2   rectangulo lleno de 8,30 a 103,119
	defb 0fch,00eh	;c8e7   color 14
	defb 0fah,008h,02fh,04fh,077h	;c8e9   rectangulo lleno de 8,47 a 79,119
	defb 0fch,001h	;c8ee   color 1
	defb 0feh,008h,01eh,066h,01eh	;c8f0   linea de 8,30 a 102,30
	defb 0feh,04fh,02fh,04fh,077h	;c8f5   linea de 79,47 a 79,119
	defb 0fch,003h	;c8fa   color 3
	defb 0feh,008h,025h,052h,025h	;c8fc   linea de 8,37 a 82,37
	defb 056h,02eh	;c901   sigue hasta 86,46
	defb 008h,02eh	;c903   sigue hasta 8,46
	defb 008h,025h	;c905   sigue hasta 8,37
	defb 0f9h,01eh,028h,003h	;c907   rellena desde 30,40 con el color 3
	defb 0fch,00fh	;c90b   color 15
	defb 0fah,008h,050h,027h,077h	;c90d   rectangulo lleno de 8,80 a 39,119
	defb 0fah,034h,050h,04eh,077h	;c912   rectangulo lleno de 52,80 a 78,119
	defb 0feh,034h,050h,02dh,064h	;c917   linea de 52,80 a 45,100
	defb 02dh,077h	;c91c   sigue hasta 45,119
	defb 034h,077h	;c91e   sigue hasta 52,119
	defb 034h,050h	;c920   sigue hasta 52,80
	defb 0f9h,032h,064h,00fh	;c922   rellena desde 50,100 con el color 15
	defb 0fch,001h	;c926   color 1
	defb 0feh,019h,050h,011h,064h	;c928   linea de 25,80 a 17,100
	defb 0feh,027h,050h,020h,064h	;c92d   linea de 39,80 a 32,100
	defb 0feh,03eh,050h,038h,065h	;c932   linea de 62,80 a 56,101
	defb 046h,065h	;c937   sigue hasta 70,101
	defb 04ah,050h	;c939   sigue hasta 74,80
	defb 0feh,00dh,050h,008h,05ch	;c93b   linea de 13,80 a 8,92
	defb 0fch,00dh	;c940   color 13
	defb 0fah,008h,065h,020h,077h	;c942   rectangulo lleno de 8,101 a 32,119
	defb 0fah,02dh,065h,04fh,077h	;c947   rectangulo lleno de 45,101 a 79,119
	defb 0fch,008h	;c94c   color 8
	defb 0feh,057h,077h,054h,06fh	;c94e   linea de 87,119 a 84,111
	defb 052h,05fh	;c953   sigue hasta 82,95
	defb 053h,053h	;c955   sigue hasta 83,83
	defb 055h,04dh	;c957   sigue hasta 85,77
	defb 05bh,04bh	;c959   sigue hasta 91,75
	defb 05fh,04ch	;c95b   sigue hasta 95,76
	defb 06fh,04ch	;c95d   sigue hasta 111,76
	defb 077h,04bh	;c95f   sigue hasta 119,75
	defb 07dh,04eh	;c961   sigue hasta 125,78
	defb 07fh,059h	;c963   sigue hasta 127,89
	defb 07bh,069h	;c965   sigue hasta 123,105
	defb 076h,077h	;c967   sigue hasta 118,119
	defb 057h,077h	;c969   sigue hasta 87,119
	defb 0fah,05ah,055h,078h,06eh	;c96b   rectangulo lleno de 90,85 a 120,110
	defb 0f9h,055h,05ah,008h	;c970   rellena desde 85,90 con el color 8
	defb 0fch,001h	;c974   color 1
	defb 0feh,05ch,03dh,058h,03dh	;c976   linea de 92,61 a 88,61
	defb 058h,030h	;c97b   sigue hasta 88,48
	defb 05ah,025h	;c97d   sigue hasta 90,37
	defb 060h,021h	;c97f   sigue hasta 96,33
	defb 067h,021h	;c981   sigue hasta 103,33
	defb 072h,022h	;c983   sigue hasta 114,34
	defb 07ch,027h	;c985   sigue hasta 124,39
	defb 07fh,02fh	;c987   sigue hasta 127,47
	defb 07eh,037h	;c989   sigue hasta 126,55
	defb 07ah,03fh	;c98b   sigue hasta 122,63
	defb 05ch,03dh	;c98d   sigue hasta 92,61
	defb 0fah,05fh,028h,077h,03ch	;c98f   rectangulo lleno de 95,40 a 119,60
	defb 0f9h,05ah,032h,001h	;c994   rellena desde 90,50 con el color 1
	defb 0fch,00bh	;c998   color 11
	defb 0feh,064h,04bh,065h,04ah	;c99a   linea de 100,75 a 101,74
	defb 05fh,047h	;c99f   sigue hasta 95,71
	defb 05dh,043h	;c9a1   sigue hasta 93,67
	defb 05dh,039h	;c9a3   sigue hasta 93,57
	defb 061h,030h	;c9a5   sigue hasta 97,48
	defb 067h,029h	;c9a7   sigue hasta 103,41
	defb 06dh,030h	;c9a9   sigue hasta 109,48
	defb 077h,037h	;c9ab   sigue hasta 119,55
	defb 077h,03ch	;c9ad   sigue hasta 119,60
	defb 07ah,03ch	;c9af   sigue hasta 122,60
	defb 07ah,03eh	;c9b1   sigue hasta 122,62
	defb 077h,041h	;c9b3   sigue hasta 119,65
	defb 073h,047h	;c9b5   sigue hasta 115,71
	defb 06dh,04ah	;c9b7   sigue hasta 109,74
	defb 06dh,04bh	;c9b9   sigue hasta 109,75
	defb 064h,04bh	;c9bb   sigue hasta 100,75
	defb 0f9h,064h,03ch,00bh	;c9bd   rellena desde 100,60 con el color 11
	defb 0fch,001h	;c9c1   color 1
	defb 0feh,061h,03ah,062h,038h	;c9c3   linea de 97,58 a 98,56
	defb 064h,038h	;c9c8   sigue hasta 100,56
	defb 065h,03ah	;c9ca   sigue hasta 101,58
	defb 0feh,06dh,03ah,06eh,038h	;c9cc   linea de 109,58 a 110,56
	defb 070h,038h	;c9d1   sigue hasta 112,56
	defb 071h,03ah	;c9d3   sigue hasta 113,58
	defb 0fch,008h	;c9d5   color 8
	defb 0feh,064h,042h,064h,045h	;c9d7   linea de 100,66 a 100,69
	defb 066h,047h	;c9dc   sigue hasta 102,71
	defb 069h,047h	;c9de   sigue hasta 105,71
	defb 06ch,045h	;c9e0   sigue hasta 108,69
	defb 06dh,043h	;c9e2   sigue hasta 109,67
	defb 064h,042h	;c9e4   sigue hasta 100,66
	defb 0f9h,069h,045h,008h	;c9e6   rellena desde 105,69 con el color 8
	defb 0fch,00fh	;c9ea   color 15
	defb 0feh,05fh,077h,05ah,05fh	;c9ec   linea de 95,119 a 90,95
	defb 05fh,058h	;c9f1   sigue hasta 95,88
	defb 060h,04ch	;c9f3   sigue hasta 96,76
	defb 05fh,058h	;c9f5   sigue hasta 95,88
	defb 06fh,058h	;c9f7   sigue hasta 111,88
	defb 070h,04ch	;c9f9   sigue hasta 112,76
	defb 06fh,058h	;c9fb   sigue hasta 111,88
	defb 074h,05fh	;c9fd   sigue hasta 116,95
	defb 06ch,077h	;c9ff   sigue hasta 108,119
	defb 05fh,077h	;ca01   sigue hasta 95,119
	defb 0f9h,064h,064h,00fh	;ca03   rellena desde 100,100 con el color 15
	defb 0fch,00eh	;ca07   color 14
	defb 0fah,061h,060h,06dh,067h	;ca09   rectangulo lleno de 97,96 a 109,103
	defb 0ffh	;ca0e   fin

; Utoro
dibujo_ca0f:
	defb 0fch,007h	;ca0f   color 7
	defb 0fah,008h,008h,08fh,077h	;ca11   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ch	;ca16   color 12
	defb 0feh,041h,01ch,052h,015h	;ca18   linea de 65,28 a 82,21
	defb 06ch,008h	;ca1d   sigue hasta 108,8
	defb 082h,008h	;ca1f   sigue hasta 130,8
	defb 08fh,011h	;ca21   sigue hasta 143,17
	defb 08fh,028h	;ca23   sigue hasta 143,40
	defb 041h,028h	;ca25   sigue hasta 65,40
	defb 041h,01ch	;ca27   sigue hasta 65,28
	defb 0fah,05ah,019h,08fh,028h	;ca29   rectangulo lleno de 90,25 a 143,40
	defb 0f9h,050h,01eh,00ch	;ca2e   rellena desde 80,30 con el color 12
	defb 0fch,00fh	;ca32   color 15
	defb 0fah,008h,041h,08fh,077h	;ca34   rectangulo lleno de 8,65 a 143,119
	defb 0fch,00eh	;ca39   color 14
	defb 0feh,03ch,022h,04fh,022h	;ca3b   linea de 60,34 a 79,34
	defb 04fh,028h	;ca40   sigue hasta 79,40
	defb 05ah,028h	;ca42   sigue hasta 90,40
	defb 05ah,01fh	;ca44   sigue hasta 90,31
	defb 07ah,01fh	;ca46   sigue hasta 122,31
	defb 07ah,028h	;ca48   sigue hasta 122,40
	defb 08fh,028h	;ca4a   sigue hasta 143,40
	defb 08fh,041h	;ca4c   sigue hasta 143,65
	defb 03ch,041h	;ca4e   sigue hasta 60,65
	defb 03ch,022h	;ca50   sigue hasta 60,34
	defb 0fah,03ch,02ah,08fh,041h	;ca52   rectangulo lleno de 60,42 a 143,65
	defb 0f9h,046h,025h,00eh	;ca57   rellena desde 70,37 con el color 14
	defb 0fch,00bh	;ca5b   color 11
	defb 0feh,008h,049h,053h,049h	;ca5d   linea de 8,73 a 83,73
	defb 029h,077h	;ca62   sigue hasta 41,119
	defb 008h,077h	;ca64   sigue hasta 8,119
	defb 008h,049h	;ca66   sigue hasta 8,73
	defb 0fah,008h,04bh,029h,077h	;ca68   rectangulo lleno de 8,75 a 41,119
	defb 0f9h,03ch,050h,00bh	;ca6d   rellena desde 60,80 con el color 11
	defb 0feh,08fh,049h,078h,049h	;ca71   linea de 143,73 a 120,73
	defb 08fh,071h	;ca76   sigue hasta 143,113
	defb 08fh,049h	;ca78   sigue hasta 143,73
	defb 0f9h,082h,050h,00bh	;ca7a   rellena desde 130,80 con el color 11
	defb 0fch,001h	;ca7e   color 1
	defb 0fah,048h,030h,057h,041h	;ca80   rectangulo lleno de 72,48 a 87,65
	defb 0fah,063h,030h,074h,041h	;ca85   rectangulo lleno de 99,48 a 116,65
	defb 0fah,07dh,037h,083h,041h	;ca8a   rectangulo lleno de 125,55 a 131,65
	defb 0fch,00fh	;ca8f   color 15
	defb 0feh,008h,008h,03fh,008h	;ca91   linea de 8,8 a 63,8
	defb 03fh,054h	;ca96   sigue hasta 63,84
	defb 030h,05ah	;ca98   sigue hasta 48,90
	defb 030h,023h	;ca9a   sigue hasta 48,35
	defb 008h,01eh	;ca9c   sigue hasta 8,30
	defb 008h,008h	;ca9e   sigue hasta 8,8
	defb 0fah,008h,008h,03fh,01eh	;caa0   rectangulo lleno de 8,8 a 63,30
	defb 0fah,033h,023h,03fh,054h	;caa5   rectangulo lleno de 51,35 a 63,84
	defb 0f9h,032h,057h,00fh	;caaa   rellena desde 50,87 con el color 15
	defb 0f9h,031h,023h,00fh	;caae   rellena desde 49,35 con el color 15
	defb 0fch,009h	;cab2   color 9
	defb 0feh,024h,008h,03bh,00dh	;cab4   linea de 36,8 a 59,13
	defb 03bh,020h	;cab9   sigue hasta 59,32
	defb 008h,016h	;cabb   sigue hasta 8,22
	defb 008h,008h	;cabd   sigue hasta 8,8
	defb 024h,008h	;cabf   sigue hasta 36,8
	defb 0f9h,01eh,014h,009h	;cac1   rellena desde 30,20 con el color 9
	defb 0fch,00eh	;cac5   color 14
	defb 0feh,008h,01eh,02fh,023h	;cac7   linea de 8,30 a 47,35
	defb 02fh,05ah	;cacc   sigue hasta 47,90
	defb 008h,06ch	;cace   sigue hasta 8,108
	defb 008h,01eh	;cad0   sigue hasta 8,30
	defb 0fah,00fh,023h,02fh,05bh	;cad2   rectangulo lleno de 15,35 a 47,91
	defb 0f9h,00dh,028h,00eh	;cad7   rellena desde 13,40 con el color 14
	defb 0fch,003h	;cadb   color 3
	defb 0feh,008h,04dh,01ch,04dh	;cadd   linea de 8,77 a 28,77
	defb 01ch,062h	;cae2   sigue hasta 28,98
	defb 008h,06ch	;cae4   sigue hasta 8,108
	defb 008h,04dh	;cae6   sigue hasta 8,77
	defb 0f9h,014h,05ah,003h	;cae8   rellena desde 20,90 con el color 3
	defb 0fch,00dh	;caec   color 13
	defb 0feh,02bh,05dh,029h,054h	;caee   linea de 43,93 a 41,84
	defb 029h,04ch	;caf3   sigue hasta 41,76
	defb 02ah,044h	;caf5   sigue hasta 42,68
	defb 025h,039h	;caf7   sigue hasta 37,57
	defb 028h,037h	;caf9   sigue hasta 40,55
	defb 02ah,039h	;cafb   sigue hasta 42,57
	defb 02bh,033h	;cafd   sigue hasta 43,51
	defb 02ah,02fh	;caff   sigue hasta 42,47
	defb 02eh,02fh	;cb01   sigue hasta 46,47
	defb 033h,02eh	;cb03   sigue hasta 51,46
	defb 038h,02fh	;cb05   sigue hasta 56,47
	defb 03bh,02fh	;cb07   sigue hasta 59,47
	defb 03ah,033h	;cb09   sigue hasta 58,51
	defb 03ch,038h	;cb0b   sigue hasta 60,56
	defb 03eh,034h	;cb0d   sigue hasta 62,52
	defb 041h,035h	;cb0f   sigue hasta 65,53
	defb 03ch,042h	;cb11   sigue hasta 60,66
	defb 03dh,045h	;cb13   sigue hasta 61,69
	defb 03eh,04eh	;cb15   sigue hasta 62,78
	defb 03dh,054h	;cb17   sigue hasta 61,84
	defb 03bh,05dh	;cb19   sigue hasta 59,93
	defb 02bh,05dh	;cb1b   sigue hasta 43,93
	defb 0f9h,032h,046h,00dh	;cb1d   rellena desde 50,70 con el color 13
	defb 0fch,00fh	;cb21   color 15
	defb 0fdh,030h,035h	;cb23   punto en 48,53
	defb 0fdh,037h,035h	;cb26   punto en 55,53
	defb 0fch,009h	;cb29   color 9
	defb 0feh,030h,038h,033h,03ch	;cb2b   linea de 48,56 a 51,60
	defb 034h,03ch	;cb30   sigue hasta 52,60
	defb 037h,038h	;cb32   sigue hasta 55,56
	defb 030h,038h	;cb34   sigue hasta 48,56
	defb 0f9h,033h,03ah,009h	;cb36   rellena desde 51,58 con el color 9
	defb 0fch,001h	;cb3a   color 1
	defb 0feh,030h,040h,033h,041h	;cb3c   linea de 48,64 a 51,65
	defb 036h,040h	;cb41   sigue hasta 54,64
	defb 033h,042h	;cb43   sigue hasta 51,66
	defb 030h,040h	;cb45   sigue hasta 48,64
	defb 0feh,013h,00ch,019h,00eh	;cb47   linea de 19,12 a 25,14
	defb 0feh,018h,00bh,016h,014h	;cb4c   linea de 24,11 a 22,20
	defb 0feh,017h,010h,014h,012h	;cb51   linea de 23,16 a 20,18
	defb 0feh,01dh,00fh,021h,010h	;cb56   linea de 29,15 a 33,16
	defb 0feh,01eh,011h,020h,012h	;cb5b   linea de 30,17 a 32,18
	defb 0feh,01ch,013h,020h,015h	;cb60   linea de 28,19 a 32,21
	defb 0feh,025h,011h,02ah,011h	;cb65   linea de 37,17 a 42,17
	defb 029h,013h	;cb6a   sigue hasta 41,19
	defb 0feh,027h,00fh,027h,016h	;cb6c   linea de 39,15 a 39,22
	defb 0feh,02fh,010h,02ch,013h	;cb71   linea de 47,16 a 44,19
	defb 0feh,02eh,012h,031h,013h	;cb76   linea de 46,18 a 49,19
	defb 0feh,030h,013h,02eh,017h	;cb7b   linea de 48,19 a 46,23
	defb 0feh,032h,011h,032h,013h	;cb80   linea de 50,17 a 50,19
	defb 0feh,034h,011h,034h,013h	;cb85   linea de 52,17 a 52,19
	defb 0ffh	;cb8a   fin

; El puerto de Utoro
dibujo_cb8b:
	defb 0fch,007h	;cb8b   color 7
	defb 0fah,008h,008h,08fh,032h	;cb8d   rectangulo lleno de 8,8 a 143,50
	defb 0fch,005h	;cb92   color 5
	defb 0fah,008h,032h,08fh,05ah	;cb94   rectangulo lleno de 8,50 a 143,90
	defb 0fch,00eh	;cb99   color 14
	defb 0fah,008h,05ah,08fh,077h	;cb9b   rectangulo lleno de 8,90 a 143,119
	defb 0fch,00ch	;cba0   color 12
	defb 0feh,08fh,00dh,083h,00bh	;cba2   linea de 143,13 a 131,11
	defb 06fh,00dh	;cba7   sigue hasta 111,13
	defb 04fh,01ch	;cba9   sigue hasta 79,28
	defb 02dh,018h	;cbab   sigue hasta 45,24
	defb 008h,021h	;cbad   sigue hasta 8,33
	defb 008h,031h	;cbaf   sigue hasta 8,49
	defb 08fh,031h	;cbb1   sigue hasta 143,49
	defb 08fh,00dh	;cbb3   sigue hasta 143,13
	defb 0fah,06eh,014h,08fh,031h	;cbb5   rectangulo lleno de 110,20 a 143,49
	defb 0fah,00dh,025h,06eh,031h	;cbba   rectangulo lleno de 13,37 a 110,49
	defb 0f9h,02dh,01eh,00ch	;cbbf   rellena desde 45,30 con el color 12
	defb 0fch,00fh	;cbc3   color 15
	defb 0feh,021h,031h,018h,026h	;cbc5   linea de 33,49 a 24,38
	defb 023h,026h	;cbca   sigue hasta 35,38
	defb 028h,021h	;cbcc   sigue hasta 40,33
	defb 025h,01eh	;cbce   sigue hasta 37,30
	defb 039h,01eh	;cbd0   sigue hasta 57,30
	defb 042h,021h	;cbd2   sigue hasta 66,33
	defb 057h,021h	;cbd4   sigue hasta 87,33
	defb 05ah,019h	;cbd6   sigue hasta 90,25
	defb 057h,021h	;cbd8   sigue hasta 87,33
	defb 057h,026h	;cbda   sigue hasta 87,38
	defb 055h,031h	;cbdc   sigue hasta 85,49
	defb 021h,031h	;cbde   sigue hasta 33,49
	defb 0fah,02bh,025h,054h,031h	;cbe0   rectangulo lleno de 43,37 a 84,49
	defb 0f9h,028h,028h,00fh	;cbe5   rellena desde 40,40 con el color 15
	defb 0fch,001h	;cbe9   color 1
	defb 0fah,03eh,023h,044h,026h	;cbeb   rectangulo lleno de 62,35 a 68,38
	defb 0fah,047h,023h,04dh,026h	;cbf0   rectangulo lleno de 71,35 a 77,38
	defb 0fah,050h,023h,056h,026h	;cbf5   rectangulo lleno de 80,35 a 86,38
	defb 0fch,008h	;cbfa   color 8
	defb 0fah,023h,029h,056h,02ah	;cbfc   rectangulo lleno de 35,41 a 86,42
	defb 0fch,00eh	;cc01   color 14
	defb 0fah,034h,02eh,08fh,032h	;cc03   rectangulo lleno de 52,46 a 143,50
	defb 0fch,001h	;cc08   color 1
	defb 0feh,053h,03dh,079h,043h	;cc0a   linea de 83,61 a 121,67
	defb 07fh,043h	;cc0f   sigue hasta 127,67
	defb 07fh,03dh	;cc11   sigue hasta 127,61
	defb 080h,038h	;cc13   sigue hasta 128,56
	defb 080h,034h	;cc15   sigue hasta 128,52
	defb 07eh,030h	;cc17   sigue hasta 126,48
	defb 079h,02bh	;cc19   sigue hasta 121,43
	defb 072h,027h	;cc1b   sigue hasta 114,39
	defb 068h,026h	;cc1d   sigue hasta 104,38
	defb 05fh,029h	;cc1f   sigue hasta 95,41
	defb 05bh,02dh	;cc21   sigue hasta 91,45
	defb 059h,032h	;cc23   sigue hasta 89,50
	defb 053h,03dh	;cc25   sigue hasta 83,61
	defb 0f9h,064h,032h,001h	;cc27   rellena desde 100,50 con el color 1
	defb 0fch,00bh	;cc2b   color 11
	defb 0feh,038h,077h,03ah,070h	;cc2d   linea de 56,119 a 58,112
	defb 040h,066h	;cc32   sigue hasta 64,102
	defb 049h,05bh	;cc34   sigue hasta 73,91
	defb 051h,059h	;cc36   sigue hasta 81,89
	defb 059h,058h	;cc38   sigue hasta 89,88
	defb 05ch,053h	;cc3a   sigue hasta 92,83
	defb 059h,051h	;cc3c   sigue hasta 89,81
	defb 054h,04ch	;cc3e   sigue hasta 84,76
	defb 053h,044h	;cc40   sigue hasta 83,68
	defb 056h,03ch	;cc42   sigue hasta 86,60
	defb 05bh,03ah	;cc44   sigue hasta 91,58
	defb 05ah,03ch	;cc46   sigue hasta 90,60
	defb 064h,03ah	;cc48   sigue hasta 100,58
	defb 063h,03eh	;cc4a   sigue hasta 99,62
	defb 06dh,03bh	;cc4c   sigue hasta 109,59
	defb 06eh,03fh	;cc4e   sigue hasta 110,63
	defb 078h,03bh	;cc50   sigue hasta 120,59
	defb 078h,044h	;cc52   sigue hasta 120,68
	defb 07fh,044h	;cc54   sigue hasta 127,68
	defb 07eh,046h	;cc56   sigue hasta 126,70
	defb 07bh,04bh	;cc58   sigue hasta 123,75
	defb 076h,04bh	;cc5a   sigue hasta 118,75
	defb 074h,04dh	;cc5c   sigue hasta 116,77
	defb 06dh,052h	;cc5e   sigue hasta 109,82
	defb 068h,054h	;cc60   sigue hasta 104,84
	defb 067h,058h	;cc62   sigue hasta 103,88
	defb 071h,059h	;cc64   sigue hasta 113,89
	defb 076h,05ch	;cc66   sigue hasta 118,92
	defb 07ch,077h	;cc68   sigue hasta 124,119
	defb 038h,077h	;cc6a   sigue hasta 56,119
	defb 0f9h,064h,046h,00bh	;cc6c   rellena desde 100,70 con el color 11
	defb 0fch,001h	;cc70   color 1
	defb 0feh,05dh,03dh,060h,041h	;cc72   linea de 93,61 a 96,65
	defb 0feh,069h,043h,072h,042h	;cc77   linea de 105,67 a 114,66
	defb 0feh,05ah,049h,05eh,049h	;cc7c   linea de 90,73 a 94,73
	defb 062h,04bh	;cc81   sigue hasta 98,75
	defb 064h,04eh	;cc83   sigue hasta 100,78
	defb 0fch,00fh	;cc85   color 15
	defb 0feh,046h,077h,049h,06eh	;cc87   linea de 70,119 a 73,110
	defb 04dh,062h	;cc8c   sigue hasta 77,98
	defb 051h,059h	;cc8e   sigue hasta 81,89
	defb 059h,058h	;cc90   sigue hasta 89,88
	defb 056h,05eh	;cc92   sigue hasta 86,94
	defb 057h,061h	;cc94   sigue hasta 87,97
	defb 05eh,061h	;cc96   sigue hasta 94,97
	defb 064h,05dh	;cc98   sigue hasta 100,93
	defb 069h,059h	;cc9a   sigue hasta 105,89
	defb 071h,059h	;cc9c   sigue hasta 113,89
	defb 06eh,05ch	;cc9e   sigue hasta 110,92
	defb 06dh,064h	;cca0   sigue hasta 109,100
	defb 06fh,069h	;cca2   sigue hasta 111,105
	defb 070h,077h	;cca4   sigue hasta 112,119
	defb 046h,077h	;cca6   sigue hasta 70,119
	defb 0f9h,05ah,06eh,00fh	;cca8   rellena desde 90,110 con el color 15
	defb 0feh,05bh,02dh,059h,032h	;ccac   linea de 91,45 a 89,50
	defb 07fh,03dh	;ccb1   sigue hasta 127,61
	defb 081h,03fh	;ccb3   sigue hasta 129,63
	defb 083h,03ch	;ccb5   sigue hasta 131,60
	defb 080h,03ah	;ccb7   sigue hasta 128,58
	defb 085h,039h	;ccb9   sigue hasta 133,57
	defb 085h,036h	;ccbb   sigue hasta 133,54
	defb 080h,038h	;ccbd   sigue hasta 128,56
	defb 05bh,02dh	;ccbf   sigue hasta 91,45
	defb 0f9h,064h,032h,00fh	;ccc1   rellena desde 100,50 con el color 15
	defb 0f9h,084h,038h,00fh	;ccc5   rellena desde 132,56 con el color 15
	defb 0fch,001h	;ccc9   color 1
	defb 0fdh,06eh,048h	;cccb   punto en 110,72
	defb 0fdh,071h,049h	;ccce   punto en 113,73
	defb 0fdh,058h,043h	;ccd1   punto en 88,67
	defb 0fdh,05bh,042h	;ccd4   punto en 91,66
	defb 0ffh	;ccd7   fin

; La tienda de recuerdos, con su banderín
dibujo_ccd8:
	defb 0fch,003h	;ccd8   color 3
	defb 0fah,008h,008h,08fh,077h	;ccda   rectangulo lleno de 8,8 a 143,119
	defb 0fch,008h	;ccdf   color 8
	defb 0feh,010h,077h,00dh,06eh	;cce1   linea de 16,119 a 13,110
	defb 00ch,05bh	;cce6   sigue hasta 12,91
	defb 00ah,05bh	;cce8   sigue hasta 10,91
	defb 00ah,050h	;ccea   sigue hasta 10,80
	defb 00ch,04ah	;ccec   sigue hasta 12,74
	defb 010h,041h	;ccee   sigue hasta 16,65
	defb 01fh,03ch	;ccf0   sigue hasta 31,60
	defb 040h,03ch	;ccf2   sigue hasta 64,60
	defb 04ch,03eh	;ccf4   sigue hasta 76,62
	defb 052h,044h	;ccf6   sigue hasta 82,68
	defb 053h,04dh	;ccf8   sigue hasta 83,77
	defb 054h,05bh	;ccfa   sigue hasta 84,91
	defb 053h,05bh	;ccfc   sigue hasta 83,91
	defb 051h,06ah	;ccfe   sigue hasta 81,106
	defb 04eh,077h	;cd00   sigue hasta 78,119
	defb 010h,077h	;cd02   sigue hasta 16,119
	defb 0fah,014h,046h,04bh,077h	;cd04   rectangulo lleno de 20,70 a 75,119
	defb 0f9h,00fh,064h,008h	;cd09   rellena desde 15,100 con el color 8
	defb 0fch,001h	;cd0d   color 1
	defb 0feh,024h,03ch,01ch,035h	;cd0f   linea de 36,60 a 28,53
	defb 01dh,019h	;cd14   sigue hasta 29,25
	defb 023h,015h	;cd16   sigue hasta 35,21
	defb 02ah,012h	;cd18   sigue hasta 42,18
	defb 030h,011h	;cd1a   sigue hasta 48,17
	defb 03bh,012h	;cd1c   sigue hasta 59,18
	defb 042h,015h	;cd1e   sigue hasta 66,21
	defb 047h,019h	;cd20   sigue hasta 71,25
	defb 047h,031h	;cd22   sigue hasta 71,49
	defb 043h,03ah	;cd24   sigue hasta 67,58
	defb 043h,037h	;cd26   sigue hasta 67,55
	defb 040h,03ch	;cd28   sigue hasta 64,60
	defb 03ch,040h	;cd2a   sigue hasta 60,64
	defb 03ch,03eh	;cd2c   sigue hasta 60,62
	defb 02fh,043h	;cd2e   sigue hasta 47,67
	defb 028h,040h	;cd30   sigue hasta 40,64
	defb 024h,03ch	;cd32   sigue hasta 36,60
	defb 0f9h,032h,032h,001h	;cd34   rellena desde 50,50 con el color 1
	defb 0fch,00bh	;cd38   color 11
	defb 0feh,022h,023h,023h,029h	;cd3a   linea de 34,35 a 35,41
	defb 023h,02eh	;cd3f   sigue hasta 35,46
	defb 027h,030h	;cd41   sigue hasta 39,48
	defb 02eh,02fh	;cd43   sigue hasta 46,47
	defb 031h,030h	;cd45   sigue hasta 49,48
	defb 034h,02fh	;cd47   sigue hasta 52,47
	defb 03bh,031h	;cd49   sigue hasta 59,49
	defb 03fh,02eh	;cd4b   sigue hasta 63,46
	defb 040h,029h	;cd4d   sigue hasta 64,41
	defb 041h,023h	;cd4f   sigue hasta 65,35
	defb 022h,023h	;cd51   sigue hasta 34,35
	defb 0f9h,032h,028h,00bh	;cd53   rellena desde 50,40 con el color 11
	defb 0fch,00fh	;cd57   color 15
	defb 0fah,01bh,019h,048h,022h	;cd59   rectangulo lleno de 27,25 a 72,34
	defb 0fch,008h	;cd5e   color 8
	defb 0fah,022h,01ch,025h,020h	;cd60   rectangulo lleno de 34,28 a 37,32
	defb 0fah,02ch,01ch,02fh,020h	;cd65   rectangulo lleno de 44,28 a 47,32
	defb 0fah,036h,01ch,039h,020h	;cd6a   rectangulo lleno de 54,28 a 57,32
	defb 0fah,040h,01ch,043h,020h	;cd6f   rectangulo lleno de 64,28 a 67,32
	defb 0fch,001h	;cd74   color 1
	defb 0feh,025h,026h,028h,024h	;cd76   linea de 37,38 a 40,36
	defb 02dh,026h	;cd7b   sigue hasta 45,38
	defb 025h,026h	;cd7d   sigue hasta 37,38
	defb 0f9h,028h,025h,001h	;cd7f   rellena desde 40,37 con el color 1
	defb 0feh,036h,026h,03ch,024h	;cd83   linea de 54,38 a 60,36
	defb 03fh,026h	;cd88   sigue hasta 63,38
	defb 036h,026h	;cd8a   sigue hasta 54,38
	defb 0f9h,03ch,025h,001h	;cd8c   rellena desde 60,37 con el color 1
	defb 0feh,027h,02bh,028h,029h	;cd90   linea de 39,43 a 40,41
	defb 02bh,029h	;cd95   sigue hasta 43,41
	defb 02ch,02bh	;cd97   sigue hasta 44,43
	defb 0feh,037h,02bh,038h,029h	;cd99   linea de 55,43 a 56,41
	defb 03bh,029h	;cd9e   sigue hasta 59,41
	defb 03ch,02bh	;cda0   sigue hasta 60,43
	defb 0feh,02eh,02ch,02eh,031h	;cda2   linea de 46,44 a 46,49
	defb 034h,031h	;cda7   sigue hasta 52,49
	defb 034h,02dh	;cda9   sigue hasta 52,45
	defb 0fch,00bh	;cdab   color 11
	defb 0feh,00fh,077h,00dh,06eh	;cdad   linea de 15,119 a 13,110
	defb 00ch,05bh	;cdb2   sigue hasta 12,91
	defb 017h,05bh	;cdb4   sigue hasta 23,91
	defb 018h,06ch	;cdb6   sigue hasta 24,108
	defb 01ch,077h	;cdb8   sigue hasta 28,119
	defb 00fh,077h	;cdba   sigue hasta 15,119
	defb 0f9h,014h,06eh,00bh	;cdbc   rellena desde 20,110 con el color 11
	defb 0feh,041h,077h,044h,06ah	;cdc0   linea de 65,119 a 68,106
	defb 047h,05bh	;cdc5   sigue hasta 71,91
	defb 053h,05bh	;cdc7   sigue hasta 83,91
	defb 051h,06ah	;cdc9   sigue hasta 81,106
	defb 04eh,077h	;cdcb   sigue hasta 78,119
	defb 041h,077h	;cdcd   sigue hasta 65,119
	defb 0f9h,04bh,06eh,00bh	;cdcf   rellena desde 75,110 con el color 11
	defb 0fch,00ch	;cdd3   color 12
	defb 0fah,02eh,043h,031h,077h	;cdd5   rectangulo lleno de 46,67 a 49,119
	defb 0fch,00ah	;cdda   color 10
	defb 0feh,058h,012h,058h,029h	;cddc   linea de 88,18 a 88,41
	defb 07dh,01fh	;cde1   sigue hasta 125,31
	defb 058h,012h	;cde3   sigue hasta 88,18
	defb 0f9h,064h,01eh,00ah	;cde5   rellena desde 100,30 con el color 10
	defb 0fch,005h	;cde9   color 5
	defb 0feh,05ah,017h,05ah,023h	;cdeb   linea de 90,23 a 90,35
	defb 063h,021h	;cdf0   sigue hasta 99,33
	defb 063h,01ah	;cdf2   sigue hasta 99,26
	defb 05ah,017h	;cdf4   sigue hasta 90,23
	defb 0f9h,05fh,01eh,005h	;cdf6   rellena desde 95,30 con el color 5
	defb 0feh,067h,01ch,06ch,01ch	;cdfa   linea de 103,28 a 108,28
	defb 0feh,067h,01fh,06fh,01fh	;cdff   linea de 103,31 a 111,31
	defb 0fch,00fh	;ce04   color 15
	defb 0fah,060h,04eh,08fh,077h	;ce06   rectangulo lleno de 96,78 a 143,119
	defb 0fch,001h	;ce0b   color 1
	defb 0feh,060h,04eh,07ah,068h	;ce0d   linea de 96,78 a 122,104
	defb 07ah,077h	;ce12   sigue hasta 122,119
	defb 07ah,068h	;ce14   sigue hasta 122,104
	defb 08fh,068h	;ce16   sigue hasta 143,104
	defb 0fch,00dh	;ce18   color 13
	defb 0feh,06bh,053h,06dh,047h	;ce1a   linea de 107,83 a 109,71
	defb 06fh,046h	;ce1f   sigue hasta 111,70
	defb 072h,046h	;ce21   sigue hasta 114,70
	defb 073h,053h	;ce23   sigue hasta 115,83
	defb 070h,055h	;ce25   sigue hasta 112,85
	defb 06bh,053h	;ce27   sigue hasta 107,83
	defb 0f9h,06eh,050h,00dh	;ce29   rellena desde 110,80 con el color 13
	defb 0feh,079h,05fh,07bh,053h	;ce2d   linea de 121,95 a 123,83
	defb 080h,053h	;ce32   sigue hasta 128,83
	defb 081h,060h	;ce34   sigue hasta 129,96
	defb 07ch,062h	;ce36   sigue hasta 124,98
	defb 079h,05fh	;ce38   sigue hasta 121,95
	defb 0f9h,07dh,05ah,00dh	;ce3a   rellena desde 125,90 con el color 13
	defb 0feh,080h,052h,081h,046h	;ce3e   linea de 128,82 a 129,70
	defb 084h,045h	;ce43   sigue hasta 132,69
	defb 087h,046h	;ce45   sigue hasta 135,70
	defb 087h,052h	;ce47   sigue hasta 135,82
	defb 084h,055h	;ce49   sigue hasta 132,85
	defb 080h,052h	;ce4b   sigue hasta 128,82
	defb 0f9h,082h,050h,00dh	;ce4d   rellena desde 130,80 con el color 13
	defb 0feh,08ch,053h,089h,060h	;ce51   linea de 140,83 a 137,96
	defb 08fh,061h	;ce56   sigue hasta 143,97
	defb 08fh,053h	;ce58   sigue hasta 143,83
	defb 08ch,053h	;ce5a   sigue hasta 140,83
	defb 0f9h,08ch,05eh,00dh	;ce5c   rellena desde 140,94 con el color 13
	defb 0ffh	;ce60   fin

; La pensión Kagaya
dibujo_ce61:
	defb 0fch,00ah	;ce61   color 10
	defb 0fah,008h,008h,08fh,077h	;ce63   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00eh	;ce68   color 14
	defb 0feh,008h,06ah,030h,05ch	;ce6a   linea de 8,106 a 48,92
	defb 08fh,05ch	;ce6f   sigue hasta 143,92
	defb 08fh,077h	;ce71   sigue hasta 143,119
	defb 008h,077h	;ce73   sigue hasta 8,119
	defb 008h,06ah	;ce75   sigue hasta 8,106
	defb 0fah,032h,05fh,08fh,077h	;ce77   rectangulo lleno de 50,95 a 143,119
	defb 0f9h,01eh,06eh,00eh	;ce7c   rellena desde 30,110 con el color 14
	defb 0fch,00fh	;ce80   color 15
	defb 0feh,017h,077h,030h,064h	;ce82   linea de 23,119 a 48,100
	defb 078h,064h	;ce87   sigue hasta 120,100
	defb 08fh,077h	;ce89   sigue hasta 143,119
	defb 017h,077h	;ce8b   sigue hasta 23,119
	defb 0fah,032h,068h,078h,077h	;ce8d   rectangulo lleno de 50,104 a 120,119
	defb 0f9h,02dh,06eh,00fh	;ce92   rellena desde 45,110 con el color 15
	defb 0fch,006h	;ce96   color 6
	defb 0fah,030h,046h,08fh,05ch	;ce98   rectangulo lleno de 48,70 a 143,92
	defb 0feh,078h,05ch,08fh,05ch	;ce9d   linea de 120,92 a 143,92
	defb 08fh,066h	;cea2   sigue hasta 143,102
	defb 078h,05ch	;cea4   sigue hasta 120,92
	defb 0f9h,087h,05fh,006h	;cea6   rellena desde 135,95 con el color 6
	defb 0fch,001h	;ceaa   color 1
	defb 0feh,02fh,008h,02fh,05ch	;ceac   linea de 47,8 a 47,92
	defb 0fch,00dh	;ceb1   color 13
	defb 0fah,078h,03ch,08fh,045h	;ceb3   rectangulo lleno de 120,60 a 143,69
	defb 0fah,07dh,032h,08fh,03ah	;ceb8   rectangulo lleno de 125,50 a 143,58
	defb 0fah,082h,028h,08fh,030h	;cebd   rectangulo lleno de 130,40 a 143,48
	defb 0fah,087h,01eh,08fh,026h	;cec2   rectangulo lleno de 135,30 a 143,38
	defb 0fah,08ch,014h,08fh,01ch	;cec7   rectangulo lleno de 140,20 a 143,28
	defb 0fch,001h	;cecc   color 1
	defb 0feh,077h,008h,077h,045h	;cece   linea de 119,8 a 119,69
	defb 0fch,003h	;ced3   color 3
	defb 0feh,047h,04fh,046h,051h	;ced5   linea de 71,79 a 70,81
	defb 046h,057h	;ceda   sigue hasta 70,87
	defb 049h,059h	;cedc   sigue hasta 73,89
	defb 065h,059h	;cede   sigue hasta 101,89
	defb 068h,055h	;cee0   sigue hasta 104,85
	defb 068h,050h	;cee2   sigue hasta 104,80
	defb 064h,04ch	;cee4   sigue hasta 100,76
	defb 04ah,04ch	;cee6   sigue hasta 74,76
	defb 047h,04fh	;cee8   sigue hasta 71,79
	defb 0f9h,050h,050h,003h	;ceea   rellena desde 80,80 con el color 3
	defb 0fch,005h	;ceee   color 5
	defb 0feh,04ch,03bh,046h,03fh	;cef0   linea de 76,59 a 70,63
	defb 046h,044h	;cef5   sigue hasta 70,68
	defb 04eh,053h	;cef7   sigue hasta 78,83
	defb 054h,051h	;cef9   sigue hasta 84,81
	defb 053h,04ch	;cefb   sigue hasta 83,76
	defb 059h,04ch	;cefd   sigue hasta 89,76
	defb 057h,052h	;ceff   sigue hasta 87,82
	defb 05ch,054h	;cf01   sigue hasta 92,84
	defb 064h,04ch	;cf03   sigue hasta 100,76
	defb 068h,046h	;cf05   sigue hasta 104,70
	defb 069h,042h	;cf07   sigue hasta 105,66
	defb 067h,03eh	;cf09   sigue hasta 103,62
	defb 061h,03bh	;cf0b   sigue hasta 97,59
	defb 04ch,03bh	;cf0d   sigue hasta 76,59
	defb 0f9h,050h,046h,005h	;cf0f   rellena desde 80,70 con el color 5
	defb 0fch,001h	;cf13   color 1
	defb 0feh,04ch,034h,04ah,02ch	;cf15   linea de 76,52 a 74,44
	defb 04ah,028h	;cf1a   sigue hasta 74,40
	defb 050h,022h	;cf1c   sigue hasta 80,34
	defb 053h,021h	;cf1e   sigue hasta 83,33
	defb 059h,021h	;cf20   sigue hasta 89,33
	defb 05ah,01fh	;cf22   sigue hasta 90,31
	defb 05ch,01eh	;cf24   sigue hasta 92,30
	defb 060h,01eh	;cf26   sigue hasta 96,30
	defb 063h,021h	;cf28   sigue hasta 99,33
	defb 062h,025h	;cf2a   sigue hasta 98,37
	defb 065h,029h	;cf2c   sigue hasta 101,41
	defb 065h,02eh	;cf2e   sigue hasta 101,46
	defb 062h,034h	;cf30   sigue hasta 98,52
	defb 04ch,034h	;cf32   sigue hasta 76,52
	defb 0f9h,050h,028h,001h	;cf34   rellena desde 80,40 con el color 1
	defb 0fch,00bh	;cf38   color 11
	defb 0feh,04ch,034h,04eh,031h	;cf3a   linea de 76,52 a 78,49
	defb 062h,031h	;cf3f   sigue hasta 98,49
	defb 062h,03ah	;cf41   sigue hasta 98,58
	defb 061h,03ch	;cf43   sigue hasta 97,60
	defb 060h,03eh	;cf45   sigue hasta 96,62
	defb 05ah,040h	;cf47   sigue hasta 90,64
	defb 053h,040h	;cf49   sigue hasta 83,64
	defb 04eh,03eh	;cf4b   sigue hasta 78,62
	defb 04ch,03bh	;cf4d   sigue hasta 76,59
	defb 04ch,034h	;cf4f   sigue hasta 76,52
	defb 0f9h,055h,037h,00bh	;cf51   rellena desde 85,55 con el color 11
	defb 0feh,050h,030h,050h,02eh	;cf55   linea de 80,48 a 80,46
	defb 0feh,05fh,030h,05fh,02eh	;cf5a   linea de 95,48 a 95,46
	defb 0feh,058h,02eh,058h,030h	;cf5f   linea de 88,46 a 88,48
	defb 0feh,04eh,053h,051h,059h	;cf64   linea de 78,83 a 81,89
	defb 053h,059h	;cf69   sigue hasta 83,89
	defb 053h,051h	;cf6b   sigue hasta 83,81
	defb 04eh,053h	;cf6d   sigue hasta 78,83
	defb 0f9h,051h,055h,00bh	;cf6f   rellena desde 81,85 con el color 11
	defb 0feh,057h,052h,056h,059h	;cf73   linea de 87,82 a 86,89
	defb 057h,059h	;cf78   sigue hasta 87,89
	defb 05ch,054h	;cf7a   sigue hasta 92,84
	defb 057h,052h	;cf7c   sigue hasta 87,82
	defb 0f9h,059h,055h,00bh	;cf7e   rellena desde 89,85 con el color 11
	defb 0fch,001h	;cf82   color 1
	defb 0feh,050h,036h,051h,033h	;cf84   linea de 80,54 a 81,51
	defb 053h,033h	;cf89   sigue hasta 83,51
	defb 054h,036h	;cf8b   sigue hasta 84,54
	defb 0feh,05ah,036h,05bh,033h	;cf8d   linea de 90,54 a 91,51
	defb 05dh,033h	;cf92   sigue hasta 93,51
	defb 05eh,036h	;cf94   sigue hasta 94,54
	defb 0fch,009h	;cf96   color 9
	defb 0feh,051h,039h,052h,03ch	;cf98   linea de 81,57 a 82,60
	defb 054h,03eh	;cf9d   sigue hasta 84,62
	defb 059h,03eh	;cf9f   sigue hasta 89,62
	defb 05ch,03ch	;cfa1   sigue hasta 92,60
	defb 05dh,039h	;cfa3   sigue hasta 93,57
	defb 051h,039h	;cfa5   sigue hasta 81,57
	defb 0f9h,055h,03ch,009h	;cfa7   rellena desde 85,60 con el color 9
	defb 0ffh	;cfab   fin

; La fiesta con la geisha
dibujo_cfac:
	defb 0fch,00eh	;cfac   color 14
	defb 0fah,008h,008h,08fh,077h	;cfae   rectangulo lleno de 8,8 a 143,119
	defb 0fch,002h	;cfb3   color 2
	defb 0fah,008h,041h,08fh,077h	;cfb5   rectangulo lleno de 8,65 a 143,119
	defb 0fch,00ah	;cfba   color 10
	defb 0feh,008h,018h,010h,01bh	;cfbc   linea de 8,24 a 16,27
	defb 017h,017h	;cfc1   sigue hasta 23,23
	defb 01eh,01bh	;cfc3   sigue hasta 30,27
	defb 027h,017h	;cfc5   sigue hasta 39,23
	defb 02fh,01bh	;cfc7   sigue hasta 47,27
	defb 037h,017h	;cfc9   sigue hasta 55,23
	defb 03fh,01ah	;cfcb   sigue hasta 63,26
	defb 03fh,04ah	;cfcd   sigue hasta 63,74
	defb 037h,04fh	;cfcf   sigue hasta 55,79
	defb 02fh,04ah	;cfd1   sigue hasta 47,74
	defb 027h,04fh	;cfd3   sigue hasta 39,79
	defb 01eh,04ah	;cfd5   sigue hasta 30,74
	defb 017h,04fh	;cfd7   sigue hasta 23,79
	defb 010h,04ah	;cfd9   sigue hasta 16,74
	defb 008h,04fh	;cfdb   sigue hasta 8,79
	defb 008h,018h	;cfdd   sigue hasta 8,24
	defb 0fah,008h,021h,038h,046h	;cfdf   rectangulo lleno de 8,33 a 56,70
	defb 0f9h,014h,01dh,00ah	;cfe4   rellena desde 20,29 con el color 10
	defb 0fch,001h	;cfe8   color 1
	defb 0feh,020h,05ah,01ah,069h	;cfea   linea de 32,90 a 26,105
	defb 01ah,075h	;cfef   sigue hasta 26,117
	defb 01eh,075h	;cff1   sigue hasta 30,117
	defb 01eh,070h	;cff3   sigue hasta 30,112
	defb 021h,06eh	;cff5   sigue hasta 33,110
	defb 046h,06eh	;cff7   sigue hasta 70,110
	defb 048h,070h	;cff9   sigue hasta 72,112
	defb 048h,075h	;cffb   sigue hasta 72,117
	defb 04eh,075h	;cffd   sigue hasta 78,117
	defb 04eh,069h	;cfff   sigue hasta 78,105
	defb 047h,05ah	;d001   sigue hasta 71,90
	defb 020h,05ah	;d003   sigue hasta 32,90
	defb 0f9h,032h,064h,001h	;d005   rellena desde 50,100 con el color 1
	defb 0fch,005h	;d009   color 5
	defb 0feh,023h,05ch,020h,056h	;d00b   linea de 35,92 a 32,86
	defb 025h,047h	;d010   sigue hasta 37,71
	defb 02eh,045h	;d012   sigue hasta 46,69
	defb 039h,045h	;d014   sigue hasta 57,69
	defb 042h,047h	;d016   sigue hasta 66,71
	defb 047h,052h	;d018   sigue hasta 71,82
	defb 045h,059h	;d01a   sigue hasta 69,89
	defb 02dh,059h	;d01c   sigue hasta 45,89
	defb 023h,05ch	;d01e   sigue hasta 35,92
	defb 0f9h,032h,050h,005h	;d020   rellena desde 50,80 con el color 5
	defb 0fch,001h	;d024   color 1
	defb 0feh,028h,03eh,025h,037h	;d026   linea de 40,62 a 37,55
	defb 025h,032h	;d02b   sigue hasta 37,50
	defb 027h,02ah	;d02d   sigue hasta 39,42
	defb 02dh,029h	;d02f   sigue hasta 45,41
	defb 032h,025h	;d031   sigue hasta 50,37
	defb 03ch,026h	;d033   sigue hasta 60,38
	defb 042h,02dh	;d035   sigue hasta 66,45
	defb 044h,034h	;d037   sigue hasta 68,52
	defb 041h,03bh	;d039   sigue hasta 65,59
	defb 03fh,03eh	;d03b   sigue hasta 63,62
	defb 028h,03eh	;d03d   sigue hasta 40,62
	defb 0f9h,032h,032h,001h	;d03f   rellena desde 50,50 con el color 1
	defb 0fch,00bh	;d043   color 11
	defb 0feh,02eh,045h,02ah,041h	;d045   linea de 46,69 a 42,65
	defb 02ah,039h	;d04a   sigue hasta 42,57
	defb 02fh,030h	;d04c   sigue hasta 47,48
	defb 035h,035h	;d04e   sigue hasta 53,53
	defb 03dh,037h	;d050   sigue hasta 61,55
	defb 03dh,041h	;d052   sigue hasta 61,65
	defb 039h,045h	;d054   sigue hasta 57,69
	defb 033h,046h	;d056   sigue hasta 51,70
	defb 02eh,045h	;d058   sigue hasta 46,69
	defb 0f9h,032h,03ch,00bh	;d05a   rellena desde 50,60 con el color 11
	defb 0feh,02ch,052h,02fh,04dh	;d05e   linea de 44,82 a 47,77
	defb 031h,04fh	;d063   sigue hasta 49,79
	defb 02fh,059h	;d065   sigue hasta 47,89
	defb 02dh,059h	;d067   sigue hasta 45,89
	defb 02ch,052h	;d069   sigue hasta 44,82
	defb 0f9h,02fh,052h,00bh	;d06b   rellena desde 47,82 con el color 11
	defb 0feh,039h,050h,037h,04dh	;d06f   linea de 57,80 a 55,77
	defb 035h,051h	;d074   sigue hasta 53,81
	defb 036h,059h	;d076   sigue hasta 54,89
	defb 039h,059h	;d078   sigue hasta 57,89
	defb 039h,050h	;d07a   sigue hasta 57,80
	defb 0f9h,037h,052h,00bh	;d07c   rellena desde 55,82 con el color 11
	defb 0fch,004h	;d080   color 4
	defb 0feh,02dh,046h,02fh,04ah	;d082   linea de 45,70 a 47,74
	defb 033h,047h	;d087   sigue hasta 51,71
	defb 037h,04ah	;d089   sigue hasta 55,74
	defb 03bh,046h	;d08b   sigue hasta 59,70
	defb 0fch,001h	;d08d   color 1
	defb 0feh,02dh,039h,02eh,038h	;d08f   linea de 45,57 a 46,56
	defb 030h,038h	;d094   sigue hasta 48,56
	defb 031h,039h	;d096   sigue hasta 49,57
	defb 0feh,036h,039h,037h,038h	;d098   linea de 54,57 a 55,56
	defb 039h,038h	;d09d   sigue hasta 57,56
	defb 03ah,039h	;d09f   sigue hasta 58,57
	defb 0fch,008h	;d0a1   color 8
	defb 0feh,030h,03eh,037h,03eh	;d0a3   linea de 48,62 a 55,62
	defb 033h,042h	;d0a8   sigue hasta 51,66
	defb 030h,03eh	;d0aa   sigue hasta 48,62
	defb 0f9h,032h,03fh,008h	;d0ac   rellena desde 50,63 con el color 8
	defb 0fch,00eh	;d0b0   color 14
	defb 0fah,028h,061h,02eh,067h	;d0b2   rectangulo lleno de 40,97 a 46,103
	defb 0fah,02ah,05dh,02dh,061h	;d0b7   rectangulo lleno de 42,93 a 45,97
	defb 0feh,039h,061h,037h,063h	;d0bc   linea de 57,97 a 55,99
	defb 039h,066h	;d0c1   sigue hasta 57,102
	defb 043h,065h	;d0c3   sigue hasta 67,101
	defb 045h,063h	;d0c5   sigue hasta 69,99
	defb 042h,061h	;d0c7   sigue hasta 66,97
	defb 039h,061h	;d0c9   sigue hasta 57,97
	defb 0f9h,03ch,064h,00eh	;d0cb   rellena desde 60,100 con el color 14
	defb 0fch,00dh	;d0cf   color 13
	defb 0feh,054h,020h,052h,027h	;d0d1   linea de 84,32 a 82,39
	defb 052h,031h	;d0d6   sigue hasta 82,49
	defb 055h,039h	;d0d8   sigue hasta 85,57
	defb 05dh,03dh	;d0da   sigue hasta 93,61
	defb 063h,03eh	;d0dc   sigue hasta 99,62
	defb 064h,046h	;d0de   sigue hasta 100,70
	defb 066h,054h	;d0e0   sigue hasta 102,84
	defb 06ah,05fh	;d0e2   sigue hasta 106,95
	defb 06dh,064h	;d0e4   sigue hasta 109,100
	defb 071h,064h	;d0e6   sigue hasta 113,100
	defb 077h,061h	;d0e8   sigue hasta 119,97
	defb 079h,062h	;d0ea   sigue hasta 121,98
	defb 082h,05eh	;d0ec   sigue hasta 130,94
	defb 086h,05eh	;d0ee   sigue hasta 134,94
	defb 08fh,05eh	;d0f0   sigue hasta 143,94
	defb 077h,040h	;d0f2   sigue hasta 119,64
	defb 07ah,03dh	;d0f4   sigue hasta 122,61
	defb 07dh,038h	;d0f6   sigue hasta 125,56
	defb 07dh,033h	;d0f8   sigue hasta 125,51
	defb 07ah,02dh	;d0fa   sigue hasta 122,45
	defb 075h,02ah	;d0fc   sigue hasta 117,42
	defb 067h,029h	;d0fe   sigue hasta 103,41
	defb 060h,028h	;d100   sigue hasta 96,40
	defb 059h,024h	;d102   sigue hasta 89,36
	defb 054h,020h	;d104   sigue hasta 84,32
	defb 0f9h,064h,032h,00dh	;d106   rellena desde 100,50 con el color 13
	defb 0fch,001h	;d10a   color 1
	defb 0feh,064h,017h,065h,01ah	;d10c   linea de 100,23 a 101,26
	defb 077h,027h	;d111   sigue hasta 119,39
	defb 080h,027h	;d113   sigue hasta 128,39
	defb 081h,023h	;d115   sigue hasta 129,35
	defb 081h,01eh	;d117   sigue hasta 129,30
	defb 07fh,019h	;d119   sigue hasta 127,25
	defb 079h,015h	;d11b   sigue hasta 121,21
	defb 079h,011h	;d11d   sigue hasta 121,17
	defb 072h,00eh	;d11f   sigue hasta 114,14
	defb 06ch,011h	;d121   sigue hasta 108,17
	defb 066h,014h	;d123   sigue hasta 102,20
	defb 064h,017h	;d125   sigue hasta 100,23
	defb 0f9h,073h,014h,001h	;d127   rellena desde 115,20 con el color 1
	defb 0fch,00fh	;d12b   color 15
	defb 0feh,051h,01eh,054h,012h	;d12d   linea de 81,30 a 84,18
	defb 04dh,013h	;d132   sigue hasta 77,19
	defb 045h,016h	;d134   sigue hasta 69,22
	defb 041h,01ah	;d136   sigue hasta 65,26
	defb 04eh,022h	;d138   sigue hasta 78,34
	defb 051h,01eh	;d13a   sigue hasta 81,30
	defb 0f9h,04bh,019h,00fh	;d13c   rellena desde 75,25 con el color 15
	defb 0fch,00bh	;d140   color 11
	defb 0feh,065h,01ah,062h,01fh	;d142   linea de 101,26 a 98,31
	defb 060h,022h	;d147   sigue hasta 96,34
	defb 060h,028h	;d149   sigue hasta 96,40
	defb 064h,02ah	;d14b   sigue hasta 100,42
	defb 067h,02dh	;d14d   sigue hasta 103,45
	defb 06ch,02eh	;d14f   sigue hasta 108,46
	defb 071h,02ch	;d151   sigue hasta 113,44
	defb 075h,02ah	;d153   sigue hasta 117,42
	defb 077h,028h	;d155   sigue hasta 119,40
	defb 079h,028h	;d157   sigue hasta 121,40
	defb 07bh,025h	;d159   sigue hasta 123,37
	defb 07ah,023h	;d15b   sigue hasta 122,35
	defb 078h,023h	;d15d   sigue hasta 120,35
	defb 079h,020h	;d15f   sigue hasta 121,32
	defb 078h,01ch	;d161   sigue hasta 120,28
	defb 075h,01ah	;d163   sigue hasta 117,26
	defb 070h,017h	;d165   sigue hasta 112,23
	defb 06bh,016h	;d167   sigue hasta 107,22
	defb 068h,018h	;d169   sigue hasta 104,24
	defb 065h,01ah	;d16b   sigue hasta 101,26
	defb 0f9h,06eh,01eh,00bh	;d16d   rellena desde 110,30 con el color 11
	defb 0feh,054h,020h,052h,01dh	;d171   linea de 84,32 a 82,29
	defb 051h,01eh	;d176   sigue hasta 81,30
	defb 04eh,01eh	;d178   sigue hasta 78,30
	defb 04dh,01fh	;d17a   sigue hasta 77,31
	defb 04eh,022h	;d17c   sigue hasta 78,34
	defb 04eh,025h	;d17e   sigue hasta 78,37
	defb 050h,025h	;d180   sigue hasta 80,37
	defb 052h,027h	;d182   sigue hasta 82,39
	defb 054h,020h	;d184   sigue hasta 84,32
	defb 0f9h,050h,022h,00bh	;d186   rellena desde 80,34 con el color 11
	defb 0feh,065h,03dh,05fh,043h	;d18a   linea de 101,61 a 95,67
	defb 060h,046h	;d18f   sigue hasta 96,70
	defb 065h,046h	;d191   sigue hasta 101,70
	defb 069h,043h	;d193   sigue hasta 105,67
	defb 065h,03dh	;d195   sigue hasta 101,61
	defb 0f9h,062h,043h,00bh	;d197   rellena desde 98,67 con el color 11
	defb 0feh,071h,064h,072h,06ah	;d19b   linea de 113,100 a 114,106
	defb 06fh,073h	;d1a0   sigue hasta 111,115
	defb 077h,06eh	;d1a2   sigue hasta 119,110
	defb 077h,069h	;d1a4   sigue hasta 119,105
	defb 076h,062h	;d1a6   sigue hasta 118,98
	defb 071h,064h	;d1a8   sigue hasta 113,100
	defb 0f9h,074h,069h,00bh	;d1aa   rellena desde 116,105 con el color 11
	defb 0feh,086h,05eh,08fh,062h	;d1ae   linea de 134,94 a 143,98
	defb 08fh,05eh	;d1b3   sigue hasta 143,94
	defb 08ah,058h	;d1b5   sigue hasta 138,88
	defb 086h,05bh	;d1b7   sigue hasta 134,91
	defb 0f9h,08ch,05eh,00bh	;d1b9   rellena desde 140,94 con el color 11
	defb 0fch,001h	;d1bd   color 1
	defb 0feh,068h,01ch,06ah,01ch	;d1bf   linea de 104,28 a 106,28
	defb 06bh,01dh	;d1c4   sigue hasta 107,29
	defb 0feh,070h,01eh,072h,01eh	;d1c6   linea de 112,30 a 114,30
	defb 073h,020h	;d1cb   sigue hasta 115,32
	defb 0fch,008h	;d1cd   color 8
	defb 0feh,067h,022h,066h,025h	;d1cf   linea de 103,34 a 102,37
	defb 067h,028h	;d1d4   sigue hasta 103,40
	defb 06fh,028h	;d1d6   sigue hasta 111,40
	defb 072h,025h	;d1d8   sigue hasta 114,37
	defb 070h,023h	;d1da   sigue hasta 112,35
	defb 06dh,024h	;d1dc   sigue hasta 109,36
	defb 068h,024h	;d1de   sigue hasta 104,36
	defb 067h,022h	;d1e0   sigue hasta 103,34
	defb 0f9h,069h,027h,008h	;d1e2   rellena desde 105,39 con el color 8
	defb 0fch,00fh	;d1e6   color 15
	defb 0feh,071h,02eh,06ah,034h	;d1e8   linea de 113,46 a 106,52
	defb 062h,039h	;d1ed   sigue hasta 98,57
	defb 065h,03dh	;d1ef   sigue hasta 101,61
	defb 0feh,06ah,043h,06ch,045h	;d1f1   linea de 106,67 a 108,69
	defb 071h,044h	;d1f6   sigue hasta 113,68
	defb 077h,040h	;d1f8   sigue hasta 119,64
	defb 0feh,01ah,069h,04eh,069h	;d1fa   linea de 26,105 a 78,105
	defb 0fch,008h	;d1ff   color 8
	defb 0feh,04ah,016h,048h,017h	;d201   linea de 74,22 a 72,23
	defb 048h,01ah	;d206   sigue hasta 72,26
	defb 04ah,01bh	;d208   sigue hasta 74,27
	defb 04bh,01ch	;d20a   sigue hasta 75,28
	defb 04dh,01bh	;d20c   sigue hasta 77,27
	defb 04fh,01ah	;d20e   sigue hasta 79,26
	defb 04fh,017h	;d210   sigue hasta 79,23
	defb 04dh,016h	;d212   sigue hasta 77,22
	defb 04ah,016h	;d214   sigue hasta 74,22
	defb 0f9h,04bh,019h,008h	;d216   rellena desde 75,25 con el color 8
	defb 0ffh	;d21a   fin

; El encargado de la Kagaya
dibujo_d21b:
	defb 0fch,00eh	;d21b   color 14
	defb 0fah,008h,008h,08fh,077h	;d21d   rectangulo lleno de 8,8 a 143,119
	defb 0fch,001h	;d222   color 1
	defb 0feh,028h,077h,03ah,053h	;d224   linea de 40,119 a 58,83
	defb 047h,04fh	;d229   sigue hasta 71,79
	defb 066h,04fh	;d22b   sigue hasta 102,79
	defb 074h,054h	;d22d   sigue hasta 116,84
	defb 080h,077h	;d22f   sigue hasta 128,119
	defb 028h,077h	;d231   sigue hasta 40,119
	defb 0f9h,050h,064h,001h	;d233   rellena desde 80,100 con el color 1
	defb 0fch,00ah	;d237   color 10
	defb 0feh,033h,077h,03fh,058h	;d239   linea de 51,119 a 63,88
	defb 047h,04fh	;d23e   sigue hasta 71,79
	defb 066h,04fh	;d240   sigue hasta 102,79
	defb 06bh,058h	;d242   sigue hasta 107,88
	defb 070h,062h	;d244   sigue hasta 112,98
	defb 073h,077h	;d246   sigue hasta 115,119
	defb 033h,077h	;d248   sigue hasta 51,119
	defb 0f9h,050h,064h,00ah	;d24a   rellena desde 80,100 con el color 10
	defb 0fch,00fh	;d24e   color 15
	defb 0feh,043h,077h,04ah,057h	;d250   linea de 67,119 a 74,87
	defb 04eh,04fh	;d255   sigue hasta 78,79
	defb 05eh,04fh	;d257   sigue hasta 94,79
	defb 062h,053h	;d259   sigue hasta 98,83
	defb 067h,05dh	;d25b   sigue hasta 103,93
	defb 069h,077h	;d25d   sigue hasta 105,119
	defb 043h,077h	;d25f   sigue hasta 67,119
	defb 0f9h,050h,064h,00fh	;d261   rellena desde 80,100 con el color 15
	defb 0fch,00bh	;d265   color 11
	defb 0feh,048h,05dh,04eh,051h	;d267   linea de 72,93 a 78,81
	defb 04eh,04ch	;d26c   sigue hasta 78,76
	defb 045h,048h	;d26e   sigue hasta 69,72
	defb 040h,041h	;d270   sigue hasta 64,65
	defb 03eh,03bh	;d272   sigue hasta 62,59
	defb 03bh,03ah	;d274   sigue hasta 59,58
	defb 039h,036h	;d276   sigue hasta 57,54
	defb 039h,02fh	;d278   sigue hasta 57,47
	defb 03ah,02eh	;d27a   sigue hasta 58,46
	defb 03bh,024h	;d27c   sigue hasta 59,36
	defb 03eh,01eh	;d27e   sigue hasta 62,30
	defb 03fh,01eh	;d280   sigue hasta 63,30
	defb 043h,018h	;d282   sigue hasta 67,24
	defb 04ah,014h	;d284   sigue hasta 74,20
	defb 054h,012h	;d286   sigue hasta 84,18
	defb 05dh,013h	;d288   sigue hasta 93,19
	defb 064h,015h	;d28a   sigue hasta 100,21
	defb 06ah,019h	;d28c   sigue hasta 106,25
	defb 06ch,01dh	;d28e   sigue hasta 108,29
	defb 06dh,01dh	;d290   sigue hasta 109,29
	defb 072h,026h	;d292   sigue hasta 114,38
	defb 072h,02dh	;d294   sigue hasta 114,45
	defb 074h,030h	;d296   sigue hasta 116,48
	defb 074h,037h	;d298   sigue hasta 116,55
	defb 06fh,03bh	;d29a   sigue hasta 111,59
	defb 06eh,041h	;d29c   sigue hasta 110,65
	defb 068h,048h	;d29e   sigue hasta 104,72
	defb 062h,04bh	;d2a0   sigue hasta 98,75
	defb 062h,051h	;d2a2   sigue hasta 98,81
	defb 067h,05eh	;d2a4   sigue hasta 103,94
	defb 05ah,062h	;d2a6   sigue hasta 90,98
	defb 053h,062h	;d2a8   sigue hasta 83,98
	defb 048h,05dh	;d2aa   sigue hasta 72,93
	defb 0f9h,050h,032h,00bh	;d2ac   rellena desde 80,50 con el color 11
	defb 0fch,001h	;d2b0   color 1
	defb 0feh,03eh,01eh,03bh,024h	;d2b2   linea de 62,30 a 59,36
	defb 03ah,02eh	;d2b7   sigue hasta 58,46
	defb 03ch,02dh	;d2b9   sigue hasta 60,45
	defb 03eh,030h	;d2bb   sigue hasta 62,48
	defb 042h,01eh	;d2bd   sigue hasta 66,30
	defb 03eh,01eh	;d2bf   sigue hasta 62,30
	defb 0f9h,041h,01fh,001h	;d2c1   rellena desde 65,31 con el color 1
	defb 0feh,068h,01dh,06fh,030h	;d2c5   linea de 104,29 a 111,48
	defb 072h,02dh	;d2ca   sigue hasta 114,45
	defb 072h,026h	;d2cc   sigue hasta 114,38
	defb 06dh,01dh	;d2ce   sigue hasta 109,29
	defb 068h,01dh	;d2d0   sigue hasta 104,29
	defb 0f9h,06dh,026h,001h	;d2d2   rellena desde 109,38 con el color 1
	defb 0feh,04dh,021h,060h,021h	;d2d6   linea de 77,33 a 96,33
	defb 0feh,04dh,025h,061h,025h	;d2db   linea de 77,37 a 97,37
	defb 0feh,03eh,030h,048h,030h	;d2e0   linea de 62,48 a 72,48
	defb 048h,02eh	;d2e5   sigue hasta 72,46
	defb 04ah,02bh	;d2e7   sigue hasta 74,43
	defb 04eh,029h	;d2e9   sigue hasta 78,41
	defb 052h,02ah	;d2eb   sigue hasta 82,42
	defb 054h,02ch	;d2ed   sigue hasta 84,44
	defb 055h,030h	;d2ef   sigue hasta 85,48
	defb 058h,030h	;d2f1   sigue hasta 88,48
	defb 059h,02ch	;d2f3   sigue hasta 89,44
	defb 05ch,029h	;d2f5   sigue hasta 92,41
	defb 061h,029h	;d2f7   sigue hasta 97,41
	defb 065h,02eh	;d2f9   sigue hasta 101,46
	defb 065h,030h	;d2fb   sigue hasta 101,48
	defb 06fh,030h	;d2fd   sigue hasta 111,48
	defb 0feh,048h,030h,04ah,034h	;d2ff   linea de 72,48 a 74,52
	defb 04dh,036h	;d304   sigue hasta 77,54
	defb 051h,036h	;d306   sigue hasta 81,54
	defb 054h,034h	;d308   sigue hasta 84,52
	defb 055h,030h	;d30a   sigue hasta 85,48
	defb 058h,030h	;d30c   sigue hasta 88,48
	defb 059h,034h	;d30e   sigue hasta 89,52
	defb 05dh,036h	;d310   sigue hasta 93,54
	defb 060h,036h	;d312   sigue hasta 96,54
	defb 064h,035h	;d314   sigue hasta 100,53
	defb 065h,032h	;d316   sigue hasta 101,50
	defb 065h,030h	;d318   sigue hasta 101,48
	defb 0fdh,045h,038h	;d31a   punto en 69,56
	defb 0fdh,047h,03ah	;d31d   punto en 71,58
	defb 0fdh,062h,039h	;d320   punto en 98,57
	defb 0fdh,065h,03ah	;d323   punto en 101,58
	defb 0feh,051h,03dh,05bh,03dh	;d326   linea de 81,61 a 91,61
	defb 0fdh,052h,030h	;d32b   punto en 82,48
	defb 0fdh,05bh,030h	;d32e   punto en 91,48
	defb 0fch,00eh	;d331   color 14
	defb 0feh,047h,063h,04eh,067h	;d333   linea de 71,99 a 78,103
	defb 054h,068h	;d338   sigue hasta 84,104
	defb 054h,073h	;d33a   sigue hasta 84,115
	defb 05bh,073h	;d33c   sigue hasta 91,115
	defb 05bh,068h	;d33e   sigue hasta 91,104
	defb 062h,067h	;d340   sigue hasta 98,103
	defb 067h,064h	;d342   sigue hasta 103,100
	defb 0ffh	;d344   fin

; Hakodate
dibujo_d345:
	defb 0fch,007h	;d345   color 7
	defb 0fah,008h,008h,08fh,077h	;d347   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ch	;d34c   color 12
	defb 0feh,008h,026h,012h,025h	;d34e   linea de 8,38 a 18,37
	defb 01bh,024h	;d353   sigue hasta 27,36
	defb 044h,02ah	;d355   sigue hasta 68,42
	defb 052h,028h	;d357   sigue hasta 82,40
	defb 05bh,025h	;d359   sigue hasta 91,37
	defb 060h,026h	;d35b   sigue hasta 96,38
	defb 080h,026h	;d35d   sigue hasta 128,38
	defb 08fh,02bh	;d35f   sigue hasta 143,43
	defb 08fh,02dh	;d361   sigue hasta 143,45
	defb 008h,02dh	;d363   sigue hasta 8,45
	defb 008h,026h	;d365   sigue hasta 8,38
	defb 0f9h,014h,028h,00ch	;d367   rellena desde 20,40 con el color 12
	defb 0fch,005h	;d36b   color 5
	defb 0fah,008h,02dh,08fh,077h	;d36d   rectangulo lleno de 8,45 a 143,119
	defb 0fch,003h	;d372   color 3
	defb 0feh,008h,036h,017h,034h	;d374   linea de 8,54 a 23,52
	defb 02ch,034h	;d379   sigue hasta 44,52
	defb 049h,035h	;d37b   sigue hasta 73,53
	defb 059h,036h	;d37d   sigue hasta 89,54
	defb 06eh,036h	;d37f   sigue hasta 110,54
	defb 078h,033h	;d381   sigue hasta 120,51
	defb 087h,034h	;d383   sigue hasta 135,52
	defb 08ch,036h	;d385   sigue hasta 140,54
	defb 08fh,037h	;d387   sigue hasta 143,55
	defb 08fh,038h	;d389   sigue hasta 143,56
	defb 008h,038h	;d38b   sigue hasta 8,56
	defb 008h,036h	;d38d   sigue hasta 8,54
	defb 0f9h,009h,037h,003h	;d38f   rellena desde 9,55 con el color 3
	defb 0fah,008h,038h,08fh,077h	;d393   rectangulo lleno de 8,56 a 143,119
	defb 0fch,002h	;d398   color 2
	defb 0feh,008h,03bh,015h,039h	;d39a   linea de 8,59 a 21,57
	defb 022h,038h	;d39f   sigue hasta 34,56
	defb 02dh,038h	;d3a1   sigue hasta 45,56
	defb 03ah,03ch	;d3a3   sigue hasta 58,60
	defb 03fh,03bh	;d3a5   sigue hasta 63,59
	defb 04ah,03ah	;d3a7   sigue hasta 74,58
	defb 052h,03bh	;d3a9   sigue hasta 82,59
	defb 06dh,03bh	;d3ab   sigue hasta 109,59
	defb 074h,039h	;d3ad   sigue hasta 116,57
	defb 081h,038h	;d3af   sigue hasta 129,56
	defb 08fh,039h	;d3b1   sigue hasta 143,57
	defb 08fh,03eh	;d3b3   sigue hasta 143,62
	defb 008h,03eh	;d3b5   sigue hasta 8,62
	defb 008h,03bh	;d3b7   sigue hasta 8,59
	defb 0f9h,009h,03ch,002h	;d3b9   rellena desde 9,60 con el color 2
	defb 0fah,008h,03dh,08fh,077h	;d3bd   rectangulo lleno de 8,61 a 143,119
	defb 0fch,00eh	;d3c2   color 14
	defb 0feh,01eh,048h,01eh,040h	;d3c4   linea de 30,72 a 30,64
	defb 020h,03bh	;d3c9   sigue hasta 32,59
	defb 023h,03bh	;d3cb   sigue hasta 35,59
	defb 023h,033h	;d3cd   sigue hasta 35,51
	defb 022h,033h	;d3cf   sigue hasta 34,51
	defb 025h,02bh	;d3d1   sigue hasta 37,43
	defb 028h,033h	;d3d3   sigue hasta 40,51
	defb 027h,033h	;d3d5   sigue hasta 39,51
	defb 027h,03bh	;d3d7   sigue hasta 39,59
	defb 02bh,03bh	;d3d9   sigue hasta 43,59
	defb 02dh,040h	;d3db   sigue hasta 45,64
	defb 02dh,048h	;d3dd   sigue hasta 45,72
	defb 01eh,048h	;d3df   sigue hasta 30,72
	defb 0f9h,023h,041h,00eh	;d3e1   rellena desde 35,65 con el color 14
	defb 0fch,006h	;d3e5   color 6
	defb 0feh,022h,033h,028h,033h	;d3e7   linea de 34,51 a 40,51
	defb 025h,02bh	;d3ec   sigue hasta 37,43
	defb 022h,033h	;d3ee   sigue hasta 34,51
	defb 0f9h,025h,031h,006h	;d3f0   rellena desde 37,49 con el color 6
	defb 0feh,020h,03bh,023h,040h	;d3f4   linea de 32,59 a 35,64
	defb 02dh,040h	;d3f9   sigue hasta 45,64
	defb 02bh,03bh	;d3fb   sigue hasta 43,59
	defb 020h,03bh	;d3fd   sigue hasta 32,59
	defb 0f9h,028h,03eh,006h	;d3ff   rellena desde 40,62 con el color 6
	defb 0f9h,023h,03dh,006h	;d403   rellena desde 35,61 con el color 6
	defb 0f9h,02ah,03ch,006h	;d407   rellena desde 42,60 con el color 6
	defb 0fch,003h	;d40b   color 3
	defb 0feh,008h,046h,00bh,03eh	;d40d   linea de 8,70 a 11,62
	defb 01dh,03eh	;d412   sigue hasta 29,62
	defb 021h,044h	;d414   sigue hasta 33,68
	defb 031h,044h	;d416   sigue hasta 49,68
	defb 038h,047h	;d418   sigue hasta 56,71
	defb 045h,048h	;d41a   sigue hasta 69,72
	defb 04dh,047h	;d41c   sigue hasta 77,71
	defb 05ch,044h	;d41e   sigue hasta 92,68
	defb 06eh,044h	;d420   sigue hasta 110,68
	defb 08fh,044h	;d422   sigue hasta 143,68
	defb 08fh,050h	;d424   sigue hasta 143,80
	defb 008h,050h	;d426   sigue hasta 8,80
	defb 008h,046h	;d428   sigue hasta 8,70
	defb 0f9h,014h,045h,003h	;d42a   rellena desde 20,69 con el color 3
	defb 0fah,008h,050h,08fh,077h	;d42e   rectangulo lleno de 8,80 a 143,119
	defb 0fch,00eh	;d433   color 14
	defb 0fah,05ch,041h,06dh,05ah	;d435   rectangulo lleno de 92,65 a 109,90
	defb 0fah,05fh,039h,069h,041h	;d43a   rectangulo lleno de 95,57 a 105,65
	defb 0fah,060h,02bh,068h,031h	;d43f   rectangulo lleno de 96,43 a 104,49
	defb 0fch,006h	;d444   color 6
	defb 0fah,05eh,031h,06ah,039h	;d446   rectangulo lleno de 94,49 a 106,57
	defb 0feh,05fh,02ah,064h,01dh	;d44b   linea de 95,42 a 100,29
	defb 069h,02ah	;d450   sigue hasta 105,42
	defb 05fh,02ah	;d452   sigue hasta 95,42
	defb 0f9h,064h,028h,006h	;d454   rellena desde 100,40 con el color 6
	defb 0fch,002h	;d458   color 2
	defb 0feh,047h,055h,04bh,055h	;d45a   linea de 71,85 a 75,85
	defb 04dh,050h	;d45f   sigue hasta 77,80
	defb 05ch,050h	;d461   sigue hasta 92,80
	defb 063h,057h	;d463   sigue hasta 99,87
	defb 047h,057h	;d465   sigue hasta 71,87
	defb 047h,055h	;d467   sigue hasta 71,85
	defb 0f9h,050h,052h,002h	;d469   rellena desde 80,82 con el color 2
	defb 0fah,008h,057h,08fh,077h	;d46d   rectangulo lleno de 8,87 a 143,119
	defb 0fch,00ch	;d472   color 12
	defb 0feh,008h,052h,00fh,050h	;d474   linea de 8,82 a 15,80
	defb 014h,04eh	;d479   sigue hasta 20,78
	defb 018h,04dh	;d47b   sigue hasta 24,77
	defb 01bh,050h	;d47d   sigue hasta 27,80
	defb 01dh,051h	;d47f   sigue hasta 29,81
	defb 022h,051h	;d481   sigue hasta 34,81
	defb 022h,052h	;d483   sigue hasta 34,82
	defb 008h,052h	;d485   sigue hasta 8,82
	defb 0f9h,016h,050h,00ch	;d487   rellena desde 22,80 con el color 12
	defb 0fah,008h,052h,022h,077h	;d48b   rectangulo lleno de 8,82 a 34,119
	defb 0feh,05ah,05dh,05ch,05ah	;d490   linea de 90,93 a 92,90
	defb 063h,057h	;d495   sigue hasta 99,87
	defb 069h,055h	;d497   sigue hasta 105,85
	defb 06dh,04ch	;d499   sigue hasta 109,76
	defb 073h,04bh	;d49b   sigue hasta 115,75
	defb 078h,046h	;d49d   sigue hasta 120,70
	defb 07ah,041h	;d49f   sigue hasta 122,65
	defb 082h,03bh	;d4a1   sigue hasta 130,59
	defb 08ch,038h	;d4a3   sigue hasta 140,56
	defb 08fh,037h	;d4a5   sigue hasta 143,55
	defb 08fh,05dh	;d4a7   sigue hasta 143,93
	defb 05ah,05dh	;d4a9   sigue hasta 90,93
	defb 0fah,082h,041h,08fh,05dh	;d4ab   rectangulo lleno de 130,65 a 143,93
	defb 0fah,05ah,05dh,08fh,077h	;d4b0   rectangulo lleno de 90,93 a 143,119
	defb 0f9h,080h,050h,00ch	;d4b5   rellena desde 128,80 con el color 12
	defb 0fch,00fh	;d4b9   color 15
	defb 0feh,015h,077h,015h,05dh	;d4bb   linea de 21,119 a 21,93
	defb 028h,046h	;d4c0   sigue hasta 40,70
	defb 03fh,04ch	;d4c2   sigue hasta 63,76
	defb 04fh,05fh	;d4c4   sigue hasta 79,95
	defb 04fh,077h	;d4c6   sigue hasta 79,119
	defb 015h,077h	;d4c8   sigue hasta 21,119
	defb 0fah,015h,05dh,046h,077h	;d4ca   rectangulo lleno de 21,93 a 70,119
	defb 0f9h,028h,050h,00fh	;d4cf   rellena desde 40,80 con el color 15
	defb 0fch,006h	;d4d3   color 6
	defb 0feh,015h,05dh,028h,046h	;d4d5   linea de 21,93 a 40,70
	defb 03fh,04ch	;d4da   sigue hasta 63,76
	defb 04fh,05fh	;d4dc   sigue hasta 79,95
	defb 02bh,064h	;d4de   sigue hasta 43,100
	defb 015h,05dh	;d4e0   sigue hasta 21,93
	defb 0f9h,028h,050h,006h	;d4e2   rellena desde 40,80 con el color 6
	defb 0fch,009h	;d4e6   color 9
	defb 0feh,02bh,064h,03fh,04ch	;d4e8   linea de 43,100 a 63,76
	defb 0fch,00eh	;d4ed   color 14
	defb 0feh,008h,069h,08fh,057h	;d4ef   linea de 8,105 a 143,87
	defb 08fh,069h	;d4f4   sigue hasta 143,105
	defb 008h,069h	;d4f6   sigue hasta 8,105
	defb 0fah,032h,064h,063h,069h	;d4f8   rectangulo lleno de 50,100 a 99,105
	defb 0fah,064h,05dh,08fh,069h	;d4fd   rectangulo lleno de 100,93 a 143,105
	defb 0f9h,028h,068h,00eh	;d502   rellena desde 40,104 con el color 14
	defb 0f9h,05ah,061h,00eh	;d506   rellena desde 90,97 con el color 14
	defb 0f9h,08ch,05ah,00eh	;d50a   rellena desde 140,90 con el color 14
	defb 0fah,008h,069h,08fh,077h	;d50e   rectangulo lleno de 8,105 a 143,119
	defb 0ffh	;d513   fin

; El lago Akan, y el fotógrafo
dibujo_d514:
	defb 0fch,007h	;d514   color 7
	defb 0fah,008h,008h,08fh,077h	;d516   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ch	;d51b   color 12
	defb 0feh,008h,00bh,020h,00dh	;d51d   linea de 8,11 a 32,13
	defb 03fh,017h	;d522   sigue hasta 63,23
	defb 067h,01ch	;d524   sigue hasta 103,28
	defb 075h,012h	;d526   sigue hasta 117,18
	defb 08fh,008h	;d528   sigue hasta 143,8
	defb 08fh,020h	;d52a   sigue hasta 143,32
	defb 008h,020h	;d52c   sigue hasta 8,32
	defb 008h,00bh	;d52e   sigue hasta 8,11
	defb 0f9h,014h,014h,00ch	;d530   rellena desde 20,20 con el color 12
	defb 0fch,004h	;d534   color 4
	defb 0fah,008h,020h,08fh,077h	;d536   rectangulo lleno de 8,32 a 143,119
	defb 0fch,00eh	;d53b   color 14
	defb 0fah,008h,037h,08fh,077h	;d53d   rectangulo lleno de 8,55 a 143,119
	defb 0fch,001h	;d542   color 1
	defb 0feh,019h,046h,018h,03fh	;d544   linea de 25,70 a 24,63
	defb 015h,02bh	;d549   sigue hasta 21,43
	defb 017h,023h	;d54b   sigue hasta 23,35
	defb 01ch,020h	;d54d   sigue hasta 28,32
	defb 022h,021h	;d54f   sigue hasta 34,33
	defb 025h,01fh	;d551   sigue hasta 37,31
	defb 02ah,01eh	;d553   sigue hasta 42,30
	defb 030h,021h	;d555   sigue hasta 48,33
	defb 033h,029h	;d557   sigue hasta 51,41
	defb 035h,040h	;d559   sigue hasta 53,64
	defb 019h,046h	;d55b   sigue hasta 25,70
	defb 0f9h,028h,028h,001h	;d55d   rellena desde 40,40 con el color 1
	defb 0feh,040h,03fh,03dh,03dh	;d561   linea de 64,63 a 61,61
	defb 03bh,03bh	;d566   sigue hasta 59,59
	defb 039h,036h	;d568   sigue hasta 57,54
	defb 03bh,028h	;d56a   sigue hasta 59,40
	defb 040h,01fh	;d56c   sigue hasta 64,31
	defb 043h,01dh	;d56e   sigue hasta 67,29
	defb 047h,01ch	;d570   sigue hasta 71,28
	defb 04ah,01dh	;d572   sigue hasta 74,29
	defb 04dh,01ch	;d574   sigue hasta 77,28
	defb 050h,01ch	;d576   sigue hasta 80,28
	defb 055h,01fh	;d578   sigue hasta 85,31
	defb 058h,029h	;d57a   sigue hasta 88,41
	defb 059h,031h	;d57c   sigue hasta 89,49
	defb 059h,039h	;d57e   sigue hasta 89,57
	defb 054h,03eh	;d580   sigue hasta 84,62
	defb 040h,03fh	;d582   sigue hasta 64,63
	defb 0f9h,046h,032h,001h	;d584   rellena desde 70,50 con el color 1
	defb 0feh,008h,03ch,08fh,03ch	;d588   linea de 8,60 a 143,60
	defb 0fch,008h	;d58d   color 8
	defb 0feh,019h,077h,01bh,065h	;d58f   linea de 25,119 a 27,101
	defb 01ah,061h	;d594   sigue hasta 26,97
	defb 013h,059h	;d596   sigue hasta 19,89
	defb 014h,04fh	;d598   sigue hasta 20,79
	defb 015h,049h	;d59a   sigue hasta 21,73
	defb 018h,041h	;d59c   sigue hasta 24,65
	defb 021h,03fh	;d59e   sigue hasta 33,63
	defb 02dh,03ch	;d5a0   sigue hasta 45,60
	defb 031h,03eh	;d5a2   sigue hasta 49,62
	defb 035h,040h	;d5a4   sigue hasta 53,64
	defb 038h,043h	;d5a6   sigue hasta 56,67
	defb 03ah,049h	;d5a8   sigue hasta 58,73
	defb 03dh,044h	;d5aa   sigue hasta 61,68
	defb 040h,03fh	;d5ac   sigue hasta 64,63
	defb 044h,03ch	;d5ae   sigue hasta 68,60
	defb 050h,03ch	;d5b0   sigue hasta 80,60
	defb 058h,03dh	;d5b2   sigue hasta 88,61
	defb 05bh,040h	;d5b4   sigue hasta 91,64
	defb 059h,046h	;d5b6   sigue hasta 89,70
	defb 059h,077h	;d5b8   sigue hasta 89,119
	defb 03dh,077h	;d5ba   sigue hasta 61,119
	defb 03fh,067h	;d5bc   sigue hasta 63,103
	defb 041h,05bh	;d5be   sigue hasta 65,91
	defb 03fh,053h	;d5c0   sigue hasta 63,83
	defb 038h,05ch	;d5c2   sigue hasta 56,92
	defb 036h,05fh	;d5c4   sigue hasta 54,95
	defb 038h,069h	;d5c6   sigue hasta 56,105
	defb 03ch,077h	;d5c8   sigue hasta 60,119
	defb 019h,077h	;d5ca   sigue hasta 25,119
	defb 0f9h,028h,050h,008h	;d5cc   rellena desde 40,80 con el color 8
	defb 0fch,00ah	;d5d0   color 10
	defb 0feh,020h,041h,021h,043h	;d5d2   linea de 32,65 a 33,67
	defb 024h,044h	;d5d7   sigue hasta 36,68
	defb 025h,047h	;d5d9   sigue hasta 37,71
	defb 02ah,046h	;d5db   sigue hasta 42,70
	defb 02ah,043h	;d5dd   sigue hasta 42,67
	defb 02fh,041h	;d5df   sigue hasta 47,65
	defb 02fh,03eh	;d5e1   sigue hasta 47,62
	defb 02dh,03ch	;d5e3   sigue hasta 45,60
	defb 021h,03eh	;d5e5   sigue hasta 33,62
	defb 020h,041h	;d5e7   sigue hasta 32,65
	defb 0f9h,028h,043h,00ah	;d5e9   rellena desde 40,67 con el color 10
	defb 0feh,041h,03fh,043h,042h	;d5ed   linea de 65,63 a 67,66
	defb 048h,044h	;d5f2   sigue hasta 72,68
	defb 048h,048h	;d5f4   sigue hasta 72,72
	defb 04ch,048h	;d5f6   sigue hasta 76,72
	defb 050h,041h	;d5f8   sigue hasta 80,65
	defb 052h,03dh	;d5fa   sigue hasta 82,61
	defb 050h,03ch	;d5fc   sigue hasta 80,60
	defb 044h,03ch	;d5fe   sigue hasta 68,60
	defb 041h,03fh	;d600   sigue hasta 65,63
	defb 0f9h,04bh,041h,00ah	;d602   rellena desde 75,65 con el color 10
	defb 0fch,00bh	;d606   color 11
	defb 0feh,01ah,02fh,01ch,038h	;d608   linea de 26,47 a 28,56
	defb 01fh,03ch	;d60d   sigue hasta 31,60
	defb 021h,03eh	;d60f   sigue hasta 33,62
	defb 025h,040h	;d611   sigue hasta 37,64
	defb 02ah,03fh	;d613   sigue hasta 42,63
	defb 02dh,03ch	;d615   sigue hasta 45,60
	defb 02fh,036h	;d617   sigue hasta 47,54
	defb 02fh,031h	;d619   sigue hasta 47,49
	defb 02eh,02ch	;d61b   sigue hasta 46,44
	defb 01ah,02fh	;d61d   sigue hasta 26,47
	defb 0f9h,028h,032h,00bh	;d61f   rellena desde 40,50 con el color 11
	defb 0feh,040h,02dh,040h,036h	;d623   linea de 64,45 a 64,54
	defb 042h,03ah	;d628   sigue hasta 66,58
	defb 044h,03ch	;d62a   sigue hasta 68,60
	defb 047h,03dh	;d62c   sigue hasta 71,61
	defb 04dh,03dh	;d62e   sigue hasta 77,61
	defb 050h,03ch	;d630   sigue hasta 80,60
	defb 052h,039h	;d632   sigue hasta 82,57
	defb 054h,033h	;d634   sigue hasta 84,51
	defb 054h,02ch	;d636   sigue hasta 84,44
	defb 040h,02dh	;d638   sigue hasta 64,45
	defb 0f9h,046h,032h,00bh	;d63a   rellena desde 70,50 con el color 11
	defb 0feh,048h,05eh,048h,064h	;d63e   linea de 72,94 a 72,100
	defb 04ch,05fh	;d643   sigue hasta 76,95
	defb 048h,05eh	;d645   sigue hasta 72,94
	defb 0f9h,049h,061h,00bh	;d647   rellena desde 73,97 con el color 11
	defb 0fch,00eh	;d64b   color 14
	defb 0feh,019h,04eh,01ch,05ah	;d64d   linea de 25,78 a 28,90
	defb 01bh,065h	;d652   sigue hasta 27,101
	defb 0feh,033h,048h,033h,051h	;d654   linea de 51,72 a 51,81
	defb 032h,057h	;d659   sigue hasta 50,87
	defb 038h,05ch	;d65b   sigue hasta 56,92
	defb 03bh,054h	;d65d   sigue hasta 59,84
	defb 03bh,04eh	;d65f   sigue hasta 59,78
	defb 03ah,049h	;d661   sigue hasta 58,73
	defb 0feh,052h,043h,047h,05ch	;d663   linea de 82,67 a 71,92
	defb 051h,05fh	;d668   sigue hasta 81,95
	defb 056h,054h	;d66a   sigue hasta 86,84
	defb 059h,04bh	;d66c   sigue hasta 89,75
	defb 0feh,03fh,053h,03eh,04ah	;d66e   linea de 63,83 a 62,74
	defb 0fch,001h	;d673   color 1
	defb 0feh,021h,033h,021h,034h	;d675   linea de 33,51 a 33,52
	defb 0feh,029h,032h,029h,033h	;d67a   linea de 41,50 a 41,51
	defb 0feh,044h,031h,045h,030h	;d67f   linea de 68,49 a 69,48
	defb 046h,030h	;d684   sigue hasta 70,48
	defb 0feh,04dh,030h,04fh,030h	;d686   linea de 77,48 a 79,48
	defb 050h,031h	;d68b   sigue hasta 80,49
	defb 0fch,008h	;d68d   color 8
	defb 0feh,023h,039h,024h,03bh	;d68f   linea de 35,57 a 36,59
	defb 026h,03bh	;d694   sigue hasta 38,59
	defb 027h,039h	;d696   sigue hasta 39,57
	defb 023h,039h	;d698   sigue hasta 35,57
	defb 0f9h,025h,03ah,008h	;d69a   rellena desde 37,58 con el color 8
	defb 0feh,048h,037h,04ah,03ah	;d69e   linea de 72,55 a 74,58
	defb 04ch,03ah	;d6a3   sigue hasta 76,58
	defb 04eh,037h	;d6a5   sigue hasta 78,55
	defb 048h,037h	;d6a7   sigue hasta 72,55
	defb 0f9h,04bh,039h,008h	;d6a9   rellena desde 75,57 con el color 8
	defb 0fch,00dh	;d6ad   color 13
	defb 0feh,073h,067h,073h,061h	;d6af   linea de 115,103 a 115,97
	defb 06fh,056h	;d6b4   sigue hasta 111,86
	defb 076h,056h	;d6b6   sigue hasta 118,86
	defb 07ch,05dh	;d6b8   sigue hasta 124,93
	defb 07eh,063h	;d6ba   sigue hasta 126,99
	defb 07fh,06eh	;d6bc   sigue hasta 127,110
	defb 080h,077h	;d6be   sigue hasta 128,119
	defb 068h,077h	;d6c0   sigue hasta 104,119
	defb 068h,067h	;d6c2   sigue hasta 104,103
	defb 073h,067h	;d6c4   sigue hasta 115,103
	defb 0f9h,078h,064h,00dh	;d6c6   rellena desde 120,100 con el color 13
	defb 0fch,00ah	;d6ca   color 10
	defb 0feh,06fh,056h,06bh,050h	;d6cc   linea de 111,86 a 107,80
	defb 067h,04bh	;d6d1   sigue hasta 103,75
	defb 067h,04ah	;d6d3   sigue hasta 103,74
	defb 06ch,04bh	;d6d5   sigue hasta 108,75
	defb 06ch,049h	;d6d7   sigue hasta 108,73
	defb 068h,044h	;d6d9   sigue hasta 104,68
	defb 06ah,043h	;d6db   sigue hasta 106,67
	defb 072h,047h	;d6dd   sigue hasta 114,71
	defb 074h,04ah	;d6df   sigue hasta 116,74
	defb 076h,056h	;d6e1   sigue hasta 118,86
	defb 06fh,056h	;d6e3   sigue hasta 111,86
	defb 0f9h,06eh,050h,00ah	;d6e5   rellena desde 110,80 con el color 10
	defb 0fch,001h	;d6e9   color 1
	defb 0feh,040h,077h,041h,06dh	;d6eb   linea de 64,119 a 65,109
	defb 049h,05bh	;d6f0   sigue hasta 73,91
	defb 05ah,05dh	;d6f2   sigue hasta 90,93
	defb 060h,05dh	;d6f4   sigue hasta 96,93
	defb 06bh,062h	;d6f6   sigue hasta 107,98
	defb 073h,06ah	;d6f8   sigue hasta 115,106
	defb 07dh,077h	;d6fa   sigue hasta 125,119
	defb 040h,077h	;d6fc   sigue hasta 64,119
	defb 0f9h,064h,064h,001h	;d6fe   rellena desde 100,100 con el color 1
	defb 0ffh	;d702   fin

; Makiko, otra vez en el lago Mashu
dibujo_d703:
	defb 0fch,00ch	;d703   color 12
	defb 0fah,008h,008h,08fh,077h	;d705   rectangulo lleno de 8,8 a 143,119
	defb 0fch,007h	;d70a   color 7
	defb 0feh,03dh,008h,04bh,014h	;d70c   linea de 61,8 a 75,20
	defb 050h,015h	;d711   sigue hasta 80,21
	defb 058h,01ah	;d713   sigue hasta 88,26
	defb 063h,01ah	;d715   sigue hasta 99,26
	defb 070h,016h	;d717   sigue hasta 112,22
	defb 083h,008h	;d719   sigue hasta 131,8
	defb 03dh,008h	;d71b   sigue hasta 61,8
	defb 0f9h,05ah,011h,007h	;d71d   rellena desde 90,17 con el color 7
	defb 0fch,004h	;d721   color 4
	defb 0feh,008h,024h,008h,040h	;d723   linea de 8,36 a 8,64
	defb 009h,04ch	;d728   sigue hasta 9,76
	defb 027h,054h	;d72a   sigue hasta 39,84
	defb 03ch,054h	;d72c   sigue hasta 60,84
	defb 055h,059h	;d72e   sigue hasta 85,89
	defb 064h,057h	;d730   sigue hasta 100,87
	defb 07dh,04ch	;d732   sigue hasta 125,76
	defb 089h,043h	;d734   sigue hasta 137,67
	defb 08bh,039h	;d736   sigue hasta 139,57
	defb 084h,02dh	;d738   sigue hasta 132,45
	defb 07dh,028h	;d73a   sigue hasta 125,40
	defb 072h,025h	;d73c   sigue hasta 114,37
	defb 05fh,023h	;d73e   sigue hasta 95,35
	defb 038h,023h	;d740   sigue hasta 56,35
	defb 02fh,024h	;d742   sigue hasta 47,36
	defb 008h,024h	;d744   sigue hasta 8,36
	defb 0fah,008h,02ch,078h,04bh	;d746   rectangulo lleno de 8,44 a 120,75
	defb 0f9h,082h,032h,004h	;d74b   rellena desde 130,50 con el color 4
	defb 0fch,002h	;d74f   color 2
	defb 0feh,008h,008h,036h,008h	;d751   linea de 8,8 a 54,8
	defb 03ah,00eh	;d756   sigue hasta 58,14
	defb 034h,01bh	;d758   sigue hasta 52,27
	defb 02fh,01dh	;d75a   sigue hasta 47,29
	defb 02fh,024h	;d75c   sigue hasta 47,36
	defb 02ah,028h	;d75e   sigue hasta 42,40
	defb 01eh,02ch	;d760   sigue hasta 30,44
	defb 017h,031h	;d762   sigue hasta 23,49
	defb 00fh,031h	;d764   sigue hasta 15,49
	defb 008h,031h	;d766   sigue hasta 8,49
	defb 008h,008h	;d768   sigue hasta 8,8
	defb 0f9h,00ah,00ah,002h	;d76a   rellena desde 10,10 con el color 2
	defb 0fch,00dh	;d76e   color 13
	defb 0feh,008h,01dh,008h,012h	;d770   linea de 8,29 a 8,18
	defb 00eh,017h	;d775   sigue hasta 14,23
	defb 012h,00fh	;d777   sigue hasta 18,15
	defb 015h,010h	;d779   sigue hasta 21,16
	defb 013h,01dh	;d77b   sigue hasta 19,29
	defb 01fh,01ah	;d77d   sigue hasta 31,26
	defb 021h,01ch	;d77f   sigue hasta 33,28
	defb 017h,024h	;d781   sigue hasta 23,36
	defb 013h,027h	;d783   sigue hasta 19,39
	defb 00fh,031h	;d785   sigue hasta 15,49
	defb 008h,03bh	;d787   sigue hasta 8,59
	defb 008h,01dh	;d789   sigue hasta 8,29
	defb 0f9h,00ah,025h,00dh	;d78b   rellena desde 10,37 con el color 13
	defb 0fch,00eh	;d78f   color 14
	defb 0fah,008h,04ch,08fh,052h	;d791   rectangulo lleno de 8,76 a 143,82
	defb 0fah,009h,052h,00eh,077h	;d796   rectangulo lleno de 9,82 a 14,119
	defb 0fah,02dh,052h,032h,077h	;d79b   rectangulo lleno de 45,82 a 50,119
	defb 0fah,050h,052h,055h,077h	;d7a0   rectangulo lleno de 80,82 a 85,119
	defb 0fah,073h,052h,078h,077h	;d7a5   rectangulo lleno de 115,82 a 120,119
	defb 0fch,003h	;d7aa   color 3
	defb 0feh,068h,029h,063h,02eh	;d7ac   linea de 104,41 a 99,46
	defb 067h,031h	;d7b1   sigue hasta 103,49
	defb 06eh,031h	;d7b3   sigue hasta 110,49
	defb 071h,02eh	;d7b5   sigue hasta 113,46
	defb 070h,02ch	;d7b7   sigue hasta 112,44
	defb 06dh,029h	;d7b9   sigue hasta 109,41
	defb 068h,029h	;d7bb   sigue hasta 104,41
	defb 0f9h,069h,02dh,003h	;d7bd   rellena desde 105,45 con el color 3
	defb 0fch,008h	;d7c1   color 8
	defb 0feh,03bh,077h,03dh,068h	;d7c3   linea de 59,119 a 61,104
	defb 03ch,059h	;d7c8   sigue hasta 60,89
	defb 03ah,04fh	;d7ca   sigue hasta 58,79
	defb 03ah,044h	;d7cc   sigue hasta 58,68
	defb 03dh,040h	;d7ce   sigue hasta 61,64
	defb 045h,03dh	;d7d0   sigue hasta 69,61
	defb 052h,03ch	;d7d2   sigue hasta 82,60
	defb 057h,03dh	;d7d4   sigue hasta 87,61
	defb 05bh,03fh	;d7d6   sigue hasta 91,63
	defb 05dh,047h	;d7d8   sigue hasta 93,71
	defb 05fh,052h	;d7da   sigue hasta 95,82
	defb 05eh,059h	;d7dc   sigue hasta 94,89
	defb 058h,05fh	;d7de   sigue hasta 88,95
	defb 059h,068h	;d7e0   sigue hasta 89,104
	defb 05ah,077h	;d7e2   sigue hasta 90,119
	defb 03bh,077h	;d7e4   sigue hasta 59,119
	defb 0f9h,046h,046h,008h	;d7e6   rellena desde 70,70 con el color 8
	defb 0fch,001h	;d7ea   color 1
	defb 0feh,03fh,03ch,03fh,038h	;d7ec   linea de 63,60 a 63,56
	defb 03eh,032h	;d7f1   sigue hasta 62,50
	defb 03ch,02fh	;d7f3   sigue hasta 60,47
	defb 03ch,024h	;d7f5   sigue hasta 60,36
	defb 040h,01eh	;d7f7   sigue hasta 64,30
	defb 046h,01ch	;d7f9   sigue hasta 70,28
	defb 04bh,01dh	;d7fb   sigue hasta 75,29
	defb 051h,01ch	;d7fd   sigue hasta 81,28
	defb 057h,01fh	;d7ff   sigue hasta 87,31
	defb 059h,025h	;d801   sigue hasta 89,37
	defb 059h,02dh	;d803   sigue hasta 89,45
	defb 058h,032h	;d805   sigue hasta 88,50
	defb 058h,03ch	;d807   sigue hasta 88,60
	defb 03fh,03ch	;d809   sigue hasta 63,60
	defb 0f9h,046h,028h,001h	;d80b   rellena desde 70,40 con el color 1
	defb 0fch,00bh	;d80f   color 11
	defb 0feh,041h,02dh,049h,02dh	;d811   linea de 65,45 a 73,45
	defb 04ah,026h	;d816   sigue hasta 74,38
	defb 04bh,02dh	;d818   sigue hasta 75,45
	defb 055h,02dh	;d81a   sigue hasta 85,45
	defb 055h,031h	;d81c   sigue hasta 85,49
	defb 055h,035h	;d81e   sigue hasta 85,53
	defb 052h,03ah	;d820   sigue hasta 82,58
	defb 04eh,03bh	;d822   sigue hasta 78,59
	defb 04ah,03ch	;d824   sigue hasta 74,60
	defb 047h,03bh	;d826   sigue hasta 71,59
	defb 045h,03ah	;d828   sigue hasta 69,58
	defb 043h,038h	;d82a   sigue hasta 67,56
	defb 041h,034h	;d82c   sigue hasta 65,52
	defb 041h,031h	;d82e   sigue hasta 65,49
	defb 041h,02dh	;d830   sigue hasta 65,45
	defb 0f9h,046h,032h,00bh	;d832   rellena desde 70,50 con el color 11
	defb 0fch,00fh	;d836   color 15
	defb 0feh,045h,03ah,045h,040h	;d838   linea de 69,58 a 69,64
	defb 047h,041h	;d83d   sigue hasta 71,65
	defb 04dh,041h	;d83f   sigue hasta 77,65
	defb 052h,03eh	;d841   sigue hasta 82,62
	defb 052h,03ah	;d843   sigue hasta 82,58
	defb 04eh,03bh	;d845   sigue hasta 78,59
	defb 04ah,03ch	;d847   sigue hasta 74,60
	defb 047h,03bh	;d849   sigue hasta 71,59
	defb 045h,03ah	;d84b   sigue hasta 69,58
	defb 0f9h,04bh,03fh,00fh	;d84d   rellena desde 75,63 con el color 15
	defb 0feh,042h,03eh,041h,042h	;d851   linea de 66,62 a 65,66
	defb 040h,04bh	;d856   sigue hasta 64,75
	defb 041h,052h	;d858   sigue hasta 65,82
	defb 047h,051h	;d85a   sigue hasta 71,81
	defb 044h,046h	;d85c   sigue hasta 68,70
	defb 045h,040h	;d85e   sigue hasta 69,64
	defb 045h,03dh	;d860   sigue hasta 69,61
	defb 042h,03eh	;d862   sigue hasta 66,62
	defb 0f9h,043h,04bh,00fh	;d864   rellena desde 67,75 con el color 15
	defb 0f9h,046h,03ch,00fh	;d868   rellena desde 70,60 con el color 15
	defb 0fch,001h	;d86c   color 1
	defb 0feh,044h,02fh,047h,02fh	;d86e   linea de 68,47 a 71,47
	defb 0feh,04eh,02fh,051h,02fh	;d873   linea de 78,47 a 81,47
	defb 0fah,046h,02fh,047h,031h	;d878   rectangulo lleno de 70,47 a 71,49
	defb 0fah,050h,02fh,051h,031h	;d87d   rectangulo lleno de 80,47 a 81,49
	defb 0fdh,04ah,035h	;d882   punto en 74,53
	defb 0feh,04ah,038h,04ch,038h	;d885   linea de 74,56 a 76,56
	defb 0fch,00eh	;d88a   color 14
	defb 0feh,03bh,077h,03dh,068h	;d88c   linea de 59,119 a 61,104
	defb 03fh,05fh	;d891   sigue hasta 63,95
	defb 041h,05ah	;d893   sigue hasta 65,90
	defb 048h,05ch	;d895   sigue hasta 72,92
	defb 050h,05bh	;d897   sigue hasta 80,91
	defb 055h,058h	;d899   sigue hasta 85,88
	defb 058h,05fh	;d89b   sigue hasta 88,95
	defb 059h,068h	;d89d   sigue hasta 89,104
	defb 05ah,077h	;d89f   sigue hasta 90,119
	defb 03bh,077h	;d8a1   sigue hasta 59,119
	defb 0f9h,046h,064h,00eh	;d8a3   rellena desde 70,100 con el color 14
	defb 0feh,055h,058h,057h,048h	;d8a7   linea de 85,88 a 87,72
	defb 0ffh	;d8ac   fin

; El lago Mashu, ya sin ella
dibujo_d8ad:
	defb 0fch,00ch	;d8ad   color 12
	defb 0fah,008h,008h,08fh,077h	;d8af   rectangulo lleno de 8,8 a 143,119
	defb 0fch,007h	;d8b4   color 7
	defb 0feh,03dh,008h,04bh,014h	;d8b6   linea de 61,8 a 75,20
	defb 050h,015h	;d8bb   sigue hasta 80,21
	defb 058h,01ah	;d8bd   sigue hasta 88,26
	defb 063h,01ah	;d8bf   sigue hasta 99,26
	defb 070h,016h	;d8c1   sigue hasta 112,22
	defb 083h,008h	;d8c3   sigue hasta 131,8
	defb 03dh,008h	;d8c5   sigue hasta 61,8
	defb 0f9h,05ah,011h,007h	;d8c7   rellena desde 90,17 con el color 7
	defb 0fch,004h	;d8cb   color 4
	defb 0feh,008h,024h,008h,040h	;d8cd   linea de 8,36 a 8,64
	defb 009h,04ch	;d8d2   sigue hasta 9,76
	defb 027h,054h	;d8d4   sigue hasta 39,84
	defb 03ch,054h	;d8d6   sigue hasta 60,84
	defb 055h,059h	;d8d8   sigue hasta 85,89
	defb 064h,057h	;d8da   sigue hasta 100,87
	defb 07dh,04ch	;d8dc   sigue hasta 125,76
	defb 089h,043h	;d8de   sigue hasta 137,67
	defb 08bh,039h	;d8e0   sigue hasta 139,57
	defb 084h,02dh	;d8e2   sigue hasta 132,45
	defb 07dh,028h	;d8e4   sigue hasta 125,40
	defb 072h,025h	;d8e6   sigue hasta 114,37
	defb 05fh,023h	;d8e8   sigue hasta 95,35
	defb 038h,023h	;d8ea   sigue hasta 56,35
	defb 02fh,024h	;d8ec   sigue hasta 47,36
	defb 008h,024h	;d8ee   sigue hasta 8,36
	defb 0fah,008h,02ch,078h,04bh	;d8f0   rectangulo lleno de 8,44 a 120,75
	defb 0f9h,082h,032h,004h	;d8f5   rellena desde 130,50 con el color 4
	defb 0fch,002h	;d8f9   color 2
	defb 0feh,008h,008h,036h,008h	;d8fb   linea de 8,8 a 54,8
	defb 03ah,00eh	;d900   sigue hasta 58,14
	defb 034h,01bh	;d902   sigue hasta 52,27
	defb 02fh,01dh	;d904   sigue hasta 47,29
	defb 02fh,024h	;d906   sigue hasta 47,36
	defb 02ah,028h	;d908   sigue hasta 42,40
	defb 01eh,02ch	;d90a   sigue hasta 30,44
	defb 017h,031h	;d90c   sigue hasta 23,49
	defb 00fh,031h	;d90e   sigue hasta 15,49
	defb 008h,031h	;d910   sigue hasta 8,49
	defb 008h,008h	;d912   sigue hasta 8,8
	defb 0f9h,00ah,00ah,002h	;d914   rellena desde 10,10 con el color 2
	defb 0fch,00dh	;d918   color 13
	defb 0feh,008h,01dh,008h,012h	;d91a   linea de 8,29 a 8,18
	defb 00eh,017h	;d91f   sigue hasta 14,23
	defb 012h,00fh	;d921   sigue hasta 18,15
	defb 015h,010h	;d923   sigue hasta 21,16
	defb 013h,01dh	;d925   sigue hasta 19,29
	defb 01fh,01ah	;d927   sigue hasta 31,26
	defb 021h,01ch	;d929   sigue hasta 33,28
	defb 017h,024h	;d92b   sigue hasta 23,36
	defb 013h,027h	;d92d   sigue hasta 19,39
	defb 00fh,031h	;d92f   sigue hasta 15,49
	defb 008h,03bh	;d931   sigue hasta 8,59
	defb 008h,01dh	;d933   sigue hasta 8,29
	defb 0f9h,00ah,025h,00dh	;d935   rellena desde 10,37 con el color 13
	defb 0fch,00eh	;d939   color 14
	defb 0fah,008h,04ch,08fh,052h	;d93b   rectangulo lleno de 8,76 a 143,82
	defb 0fah,009h,052h,00eh,077h	;d940   rectangulo lleno de 9,82 a 14,119
	defb 0fah,02dh,052h,032h,077h	;d945   rectangulo lleno de 45,82 a 50,119
	defb 0fah,050h,052h,055h,077h	;d94a   rectangulo lleno de 80,82 a 85,119
	defb 0fah,073h,052h,078h,077h	;d94f   rectangulo lleno de 115,82 a 120,119
	defb 0fch,003h	;d954   color 3
	defb 0feh,068h,029h,063h,02eh	;d956   linea de 104,41 a 99,46
	defb 067h,031h	;d95b   sigue hasta 103,49
	defb 06eh,031h	;d95d   sigue hasta 110,49
	defb 071h,02eh	;d95f   sigue hasta 113,46
	defb 070h,02ch	;d961   sigue hasta 112,44
	defb 06dh,029h	;d963   sigue hasta 109,41
	defb 068h,029h	;d965   sigue hasta 104,41
	defb 0f9h,069h,02dh,003h	;d967   rellena desde 105,45 con el color 3
	defb 0ffh	;d96b   fin

; El lago Kussharo
dibujo_d96c:
	defb 0fch,00ch	;d96c   color 12
	defb 0fah,008h,008h,08fh,077h	;d96e   rectangulo lleno de 8,8 a 143,119
	defb 0fch,007h	;d973   color 7
	defb 0feh,03ch,008h,04bh,00eh	;d975   linea de 60,8 a 75,14
	defb 05eh,016h	;d97a   sigue hasta 94,22
	defb 070h,00dh	;d97c   sigue hasta 112,13
	defb 086h,008h	;d97e   sigue hasta 134,8
	defb 03ch,008h	;d980   sigue hasta 60,8
	defb 0f9h,05ah,00ah,007h	;d982   rellena desde 90,10 con el color 7
	defb 0fch,003h	;d986   color 3
	defb 0feh,008h,02dh,019h,02dh	;d988   linea de 8,45 a 25,45
	defb 025h,02bh	;d98d   sigue hasta 37,43
	defb 025h,020h	;d98f   sigue hasta 37,32
	defb 034h,01fh	;d991   sigue hasta 52,31
	defb 03ch,022h	;d993   sigue hasta 60,34
	defb 04bh,028h	;d995   sigue hasta 75,40
	defb 054h,021h	;d997   sigue hasta 84,33
	defb 05bh,023h	;d999   sigue hasta 91,35
	defb 064h,02ah	;d99b   sigue hasta 100,42
	defb 075h,029h	;d99d   sigue hasta 117,41
	defb 07ah,026h	;d99f   sigue hasta 122,38
	defb 08fh,02eh	;d9a1   sigue hasta 143,46
	defb 008h,02eh	;d9a3   sigue hasta 8,46
	defb 008h,02dh	;d9a5   sigue hasta 8,45
	defb 0f9h,025h,02ch,003h	;d9a7   rellena desde 37,44 con el color 3
	defb 0fah,008h,02fh,08fh,077h	;d9ab   rectangulo lleno de 8,47 a 143,119
	defb 0fch,00ah	;d9b0   color 10
	defb 0fah,008h,039h,08fh,077h	;d9b2   rectangulo lleno de 8,57 a 143,119
	defb 0fch,005h	;d9b7   color 5
	defb 0feh,08fh,039h,046h,039h	;d9b9   linea de 143,57 a 70,57
	defb 040h,03bh	;d9be   sigue hasta 64,59
	defb 040h,03eh	;d9c0   sigue hasta 64,62
	defb 048h,044h	;d9c2   sigue hasta 72,68
	defb 05fh,04dh	;d9c4   sigue hasta 95,77
	defb 085h,058h	;d9c6   sigue hasta 133,88
	defb 08fh,05ah	;d9c8   sigue hasta 143,90
	defb 08fh,039h	;d9ca   sigue hasta 143,57
	defb 0fah,04bh,03bh,08fh,042h	;d9cc   rectangulo lleno de 75,59 a 143,66
	defb 0f9h,045h,03dh,005h	;d9d1   rellena desde 69,61 con el color 5
	defb 0fch,002h	;d9d5   color 2
	defb 0feh,008h,032h,022h,033h	;d9d7   linea de 8,50 a 34,51
	defb 02eh,02fh	;d9dc   sigue hasta 46,47
	defb 035h,027h	;d9de   sigue hasta 53,39
	defb 037h,01fh	;d9e0   sigue hasta 55,31
	defb 034h,016h	;d9e2   sigue hasta 52,22
	defb 037h,00dh	;d9e4   sigue hasta 55,13
	defb 033h,008h	;d9e6   sigue hasta 51,8
	defb 008h,008h	;d9e8   sigue hasta 8,8
	defb 008h,032h	;d9ea   sigue hasta 8,50
	defb 0fah,00ah,00ah,02ah,02ch	;d9ec   rectangulo lleno de 10,10 a 42,44
	defb 0f9h,009h,00ah,002h	;d9f1   rellena desde 9,10 con el color 2
	defb 0fch,00dh	;d9f5   color 13
	defb 0feh,008h,061h,00dh,057h	;d9f7   linea de 8,97 a 13,87
	defb 010h,049h	;d9fc   sigue hasta 16,73
	defb 012h,033h	;d9fe   sigue hasta 18,51
	defb 014h,02bh	;da00   sigue hasta 20,43
	defb 00eh,01ch	;da02   sigue hasta 14,28
	defb 012h,01ah	;da04   sigue hasta 18,26
	defb 01ah,025h	;da06   sigue hasta 26,37
	defb 020h,017h	;da08   sigue hasta 32,23
	defb 023h,016h	;da0a   sigue hasta 35,22
	defb 021h,01eh	;da0c   sigue hasta 33,30
	defb 02bh,014h	;da0e   sigue hasta 43,20
	defb 02ch,017h	;da10   sigue hasta 44,23
	defb 025h,021h	;da12   sigue hasta 37,33
	defb 022h,02bh	;da14   sigue hasta 34,43
	defb 022h,05fh	;da16   sigue hasta 34,95
	defb 029h,068h	;da18   sigue hasta 41,104
	defb 01dh,067h	;da1a   sigue hasta 29,103
	defb 013h,06bh	;da1c   sigue hasta 19,107
	defb 010h,067h	;da1e   sigue hasta 16,103
	defb 008h,066h	;da20   sigue hasta 8,102
	defb 008h,061h	;da22   sigue hasta 8,97
	defb 0f9h,019h,046h,00dh	;da24   rellena desde 25,70 con el color 13
	defb 0fch,00fh	;da28   color 15
	defb 0feh,030h,06dh,030h,04ch	;da2a   linea de 48,109 a 48,76
	defb 03ch,049h	;da2f   sigue hasta 60,73
	defb 043h,049h	;da31   sigue hasta 67,73
	defb 043h,067h	;da33   sigue hasta 67,103
	defb 040h,069h	;da35   sigue hasta 64,105
	defb 03dh,069h	;da37   sigue hasta 61,105
	defb 03dh,060h	;da39   sigue hasta 61,96
	defb 036h,063h	;da3b   sigue hasta 54,99
	defb 036h,06dh	;da3d   sigue hasta 54,109
	defb 033h,06dh	;da3f   sigue hasta 51,109
	defb 030h,06dh	;da41   sigue hasta 48,109
	defb 0f9h,03ch,050h,00fh	;da43   rellena desde 60,80 con el color 15
	defb 0fch,00ah	;da47   color 10
	defb 0feh,033h,06fh,033h,04ch	;da49   linea de 51,111 a 51,76
	defb 034h,04ch	;da4e   sigue hasta 52,76
	defb 043h,049h	;da50   sigue hasta 67,73
	defb 0feh,03dh,060h,040h,05fh	;da52   linea de 61,96 a 64,95
	defb 040h,069h	;da57   sigue hasta 64,105
	defb 0ffh	;da59   fin

; El cartel de los marigoke
dibujo_da5a:
	defb 0fch,005h	;da5a   color 5
	defb 0fah,008h,008h,08fh,01ah	;da5c   rectangulo lleno de 8,8 a 143,26
	defb 0fch,00ch	;da61   color 12
	defb 0feh,008h,017h,032h,013h	;da63   linea de 8,23 a 50,19
	defb 064h,018h	;da68   sigue hasta 100,24
	defb 08fh,016h	;da6a   sigue hasta 143,22
	defb 08fh,01bh	;da6c   sigue hasta 143,27
	defb 008h,01bh	;da6e   sigue hasta 8,27
	defb 008h,017h	;da70   sigue hasta 8,23
	defb 0fah,008h,01bh,08fh,04ah	;da72   rectangulo lleno de 8,27 a 143,74
	defb 0f9h,00ah,01ah,00ch	;da77   rellena desde 10,26 con el color 12
	defb 0fch,00ah	;da7b   color 10
	defb 0fah,008h,04bh,08fh,077h	;da7d   rectangulo lleno de 8,75 a 143,119
	defb 0fch,00dh	;da82   color 13
	defb 0feh,03ch,008h,036h,01eh	;da84   linea de 60,8 a 54,30
	defb 062h,01eh	;da89   sigue hasta 98,30
	defb 064h,008h	;da8b   sigue hasta 100,8
	defb 03ch,008h	;da8d   sigue hasta 60,8
	defb 0f9h,03fh,00ah,00dh	;da8f   rellena desde 63,10 con el color 13
	defb 0feh,023h,064h,023h,077h	;da93   linea de 35,100 a 35,119
	defb 04dh,077h	;da98   sigue hasta 77,119
	defb 050h,064h	;da9a   sigue hasta 80,100
	defb 023h,064h	;da9c   sigue hasta 35,100
	defb 0f9h,032h,06eh,00dh	;da9e   rellena desde 50,110 con el color 13
	defb 0fch,00fh	;daa2   color 15
	defb 0fah,018h,01eh,087h,064h	;daa4   rectangulo lleno de 24,30 a 135,100
	defb 0fah,018h,01eh,022h,077h	;daa9   rectangulo lleno de 24,30 a 34,119
	defb 0fah,07dh,01eh,087h,077h	;daae   rectangulo lleno de 125,30 a 135,119
	defb 0ffh	;dab3   fin

; La pensión Marimoya
dibujo_dab4:
	defb 0fch,00eh	;dab4   color 14
	defb 0fah,038h,008h,08fh,077h	;dab6   rectangulo lleno de 56,8 a 143,119
	defb 0fch,00ah	;dabb   color 10
	defb 0fah,008h,008h,037h,077h	;dabd   rectangulo lleno de 8,8 a 55,119
	defb 0fch,007h	;dac2   color 7
	defb 0fah,020h,00ah,02dh,057h	;dac4   rectangulo lleno de 32,10 a 45,87
	defb 0fah,020h,064h,02dh,077h	;dac9   rectangulo lleno de 32,100 a 45,119
	defb 0fah,00ch,00ah,019h,057h	;dace   rectangulo lleno de 12,10 a 25,87
	defb 0fah,00ch,064h,019h,077h	;dad3   rectangulo lleno de 12,100 a 25,119
	defb 0fch,005h	;dad8   color 5
	defb 0feh,03fh,077h,044h,057h	;dada   linea de 63,119 a 68,87
	defb 047h,050h	;dadf   sigue hasta 71,80
	defb 04eh,04bh	;dae1   sigue hasta 78,75
	defb 058h,047h	;dae3   sigue hasta 88,71
	defb 07bh,046h	;dae5   sigue hasta 123,70
	defb 084h,049h	;dae7   sigue hasta 132,73
	defb 08fh,04eh	;dae9   sigue hasta 143,78
	defb 08fh,077h	;daeb   sigue hasta 143,119
	defb 03fh,077h	;daed   sigue hasta 63,119
	defb 0fah,050h,050h,08fh,077h	;daef   rectangulo lleno de 80,80 a 143,119
	defb 0f9h,046h,06eh,005h	;daf4   rellena desde 70,110 con el color 5
	defb 0fch,00ah	;daf8   color 10
	defb 0feh,053h,077h,053h,050h	;dafa   linea de 83,119 a 83,80
	defb 058h,047h	;daff   sigue hasta 88,71
	defb 07bh,046h	;db01   sigue hasta 123,70
	defb 07fh,048h	;db03   sigue hasta 127,72
	defb 081h,050h	;db05   sigue hasta 129,80
	defb 083h,077h	;db07   sigue hasta 131,119
	defb 053h,077h	;db09   sigue hasta 83,119
	defb 0fah,05ah,050h,07dh,077h	;db0b   rectangulo lleno de 90,80 a 125,119
	defb 0f9h,057h,064h,00ah	;db10   rellena desde 87,100 con el color 10
	defb 0fch,00fh	;db14   color 15
	defb 0fah,05ch,047h,078h,077h	;db16   rectangulo lleno de 92,71 a 120,119
	defb 0fch,00bh	;db1b   color 11
	defb 0feh,058h,047h,054h,041h	;db1d   linea de 88,71 a 84,65
	defb 053h,03ch	;db22   sigue hasta 83,60
	defb 054h,035h	;db24   sigue hasta 84,53
	defb 053h,02fh	;db26   sigue hasta 83,47
	defb 055h,029h	;db28   sigue hasta 85,41
	defb 058h,028h	;db2a   sigue hasta 88,40
	defb 05ch,022h	;db2c   sigue hasta 92,34
	defb 05fh,01ch	;db2e   sigue hasta 95,28
	defb 066h,019h	;db30   sigue hasta 102,25
	defb 06ch,019h	;db32   sigue hasta 108,25
	defb 071h,019h	;db34   sigue hasta 113,25
	defb 079h,01ch	;db36   sigue hasta 121,28
	defb 080h,020h	;db38   sigue hasta 128,32
	defb 083h,027h	;db3a   sigue hasta 131,39
	defb 084h,02ch	;db3c   sigue hasta 132,44
	defb 083h,032h	;db3e   sigue hasta 131,50
	defb 085h,032h	;db40   sigue hasta 133,50
	defb 086h,034h	;db42   sigue hasta 134,52
	defb 082h,03eh	;db44   sigue hasta 130,62
	defb 07eh,040h	;db46   sigue hasta 126,64
	defb 07bh,046h	;db48   sigue hasta 123,70
	defb 077h,04ah	;db4a   sigue hasta 119,74
	defb 06ch,04dh	;db4c   sigue hasta 108,77
	defb 060h,04dh	;db4e   sigue hasta 96,77
	defb 05ah,049h	;db50   sigue hasta 90,73
	defb 058h,047h	;db52   sigue hasta 88,71
	defb 0fah,05fh,028h,078h,041h	;db54   rectangulo lleno de 95,40 a 120,65
	defb 0f9h,05ah,032h,00bh	;db59   rellena desde 90,50 con el color 11
	defb 0fch,001h	;db5d   color 1
	defb 0feh,06ch,019h,066h,01dh	;db5f   linea de 108,25 a 102,29
	defb 064h,022h	;db64   sigue hasta 100,34
	defb 064h,028h	;db66   sigue hasta 100,40
	defb 068h,02bh	;db68   sigue hasta 104,43
	defb 069h,027h	;db6a   sigue hasta 105,39
	defb 06fh,02ah	;db6c   sigue hasta 111,42
	defb 06fh,028h	;db6e   sigue hasta 111,40
	defb 074h,029h	;db70   sigue hasta 116,41
	defb 076h,025h	;db72   sigue hasta 118,37
	defb 076h,01eh	;db74   sigue hasta 118,30
	defb 074h,01bh	;db76   sigue hasta 116,27
	defb 071h,019h	;db78   sigue hasta 113,25
	defb 06ch,019h	;db7a   sigue hasta 108,25
	defb 0f9h,06eh,01eh,001h	;db7c   rellena desde 110,30 con el color 1
	defb 0feh,05ch,030h,05fh,02dh	;db80   linea de 92,48 a 95,45
	defb 062h,02dh	;db85   sigue hasta 98,45
	defb 064h,030h	;db87   sigue hasta 100,48
	defb 0feh,070h,031h,074h,02fh	;db89   linea de 112,49 a 116,47
	defb 078h,02fh	;db8e   sigue hasta 120,47
	defb 07ah,032h	;db90   sigue hasta 122,50
	defb 0fch,008h	;db92   color 8
	defb 0feh,05ah,039h,059h,03bh	;db94   linea de 90,57 a 89,59
	defb 05eh,044h	;db99   sigue hasta 94,68
	defb 067h,047h	;db9b   sigue hasta 103,71
	defb 074h,042h	;db9d   sigue hasta 116,66
	defb 074h,040h	;db9f   sigue hasta 116,64
	defb 05ah,039h	;dba1   sigue hasta 90,57
	defb 0f9h,064h,041h,008h	;dba3   rellena desde 100,65 con el color 8
	defb 0fch,00bh	;dba7   color 11
	defb 0feh,019h,077h,01eh,06fh	;dba9   linea de 25,119 a 30,111
	defb 026h,06fh	;dbae   sigue hasta 38,111
	defb 02dh,077h	;dbb0   sigue hasta 45,119
	defb 019h,077h	;dbb2   sigue hasta 25,119
	defb 0f9h,023h,073h,00bh	;dbb4   rellena desde 35,115 con el color 11
	defb 0fch,00dh	;dbb8   color 13
	defb 0feh,01ah,06fh,008h,055h	;dbba   linea de 26,111 a 8,85
	defb 00ch,055h	;dbbf   sigue hasta 12,85
	defb 01eh,06fh	;dbc1   sigue hasta 30,111
	defb 01ah,06fh	;dbc3   sigue hasta 26,111
	defb 0f9h,00ah,056h,00dh	;dbc5   rellena desde 10,86 con el color 13
	defb 0f9h,01ch,06eh,00dh	;dbc9   rellena desde 28,110 con el color 13
	defb 0fch,002h	;dbcd   color 2
	defb 0feh,008h,04bh,008h,048h	;dbcf   linea de 8,75 a 8,72
	defb 022h,043h	;dbd4   sigue hasta 34,67
	defb 032h,040h	;dbd6   sigue hasta 50,64
	defb 03ch,039h	;dbd8   sigue hasta 60,57
	defb 03dh,046h	;dbda   sigue hasta 61,70
	defb 040h,04fh	;dbdc   sigue hasta 64,79
	defb 03fh,057h	;dbde   sigue hasta 63,87
	defb 03ch,05ah	;dbe0   sigue hasta 60,90
	defb 036h,05dh	;dbe2   sigue hasta 54,93
	defb 02ah,05eh	;dbe4   sigue hasta 42,94
	defb 024h,062h	;dbe6   sigue hasta 36,98
	defb 019h,066h	;dbe8   sigue hasta 25,102
	defb 008h,050h	;dbea   sigue hasta 8,80
	defb 008h,04bh	;dbec   sigue hasta 8,75
	defb 0feh,00fh,05fh,018h,05fh	;dbee   linea de 15,95 a 24,95
	defb 018h,062h	;dbf3   sigue hasta 24,98
	defb 013h,062h	;dbf5   sigue hasta 19,98
	defb 00fh,05fh	;dbf7   sigue hasta 15,95
	defb 0f9h,009h,04ah,002h	;dbf9   rellena desde 9,74 con el color 2
	defb 0f9h,032h,046h,002h	;dbfd   rellena desde 50,70 con el color 2
	defb 0f9h,017h,060h,002h	;dc01   rellena desde 23,96 con el color 2
	defb 0fah,008h,051h,00bh,055h	;dc05   rectangulo lleno de 8,81 a 11,85
	defb 0fch,00eh	;dc0a   color 14
	defb 0feh,017h,04fh,01eh,04dh	;dc0c   linea de 23,79 a 30,77
	defb 0feh,019h,053h,020h,050h	;dc11   linea de 25,83 a 32,80
	defb 0feh,01bh,04bh,01fh,055h	;dc16   linea de 27,75 a 31,85
	defb 020h,058h	;dc1b   sigue hasta 32,88
	defb 01fh,05bh	;dc1d   sigue hasta 31,91
	defb 01ch,05bh	;dc1f   sigue hasta 28,91
	defb 01bh,058h	;dc21   sigue hasta 27,88
	defb 01eh,057h	;dc23   sigue hasta 30,87
	defb 020h,058h	;dc25   sigue hasta 32,88
	defb 022h,058h	;dc27   sigue hasta 34,88
	defb 0feh,022h,04bh,023h,050h	;dc29   linea de 34,75 a 35,80
	defb 0feh,025h,04bh,027h,051h	;dc2e   linea de 37,75 a 39,81
	defb 027h,057h	;dc33   sigue hasta 39,87
	defb 0feh,028h,04ch,02dh,04bh	;dc35   linea de 40,76 a 45,75
	defb 0feh,02ah,04fh,02dh,04eh	;dc3a   linea de 42,79 a 45,78
	defb 0feh,02ah,048h,02ch,052h	;dc3f   linea de 42,72 a 44,82
	defb 02eh,055h	;dc44   sigue hasta 46,85
	defb 031h,055h	;dc46   sigue hasta 49,85
	defb 032h,054h	;dc48   sigue hasta 50,84
	defb 0feh,031h,04ah,037h,048h	;dc4a   linea de 49,74 a 55,72
	defb 03ah,049h	;dc4f   sigue hasta 58,73
	defb 039h,04bh	;dc51   sigue hasta 57,75
	defb 0feh,036h,046h,036h,04ah	;dc53   linea de 54,70 a 54,74
	defb 0feh,032h,046h,036h,052h	;dc58   linea de 50,70 a 54,82
	defb 0ffh	;dc5d   fin

; Todowara: Tokuko
dibujo_dc5e:
	defb 0fch,007h	;dc5e   color 7
	defb 0fah,008h,008h,08fh,077h	;dc60   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ch	;dc65   color 12
	defb 0feh,008h,02fh,02bh,022h	;dc67   linea de 8,47 a 43,34
	defb 03eh,029h	;dc6c   sigue hasta 62,41
	defb 043h,028h	;dc6e   sigue hasta 67,40
	defb 052h,02eh	;dc70   sigue hasta 82,46
	defb 063h,02fh	;dc72   sigue hasta 99,47
	defb 06ah,02bh	;dc74   sigue hasta 106,43
	defb 071h,02dh	;dc76   sigue hasta 113,45
	defb 088h,02eh	;dc78   sigue hasta 136,46
	defb 08fh,02ch	;dc7a   sigue hasta 143,44
	defb 08fh,031h	;dc7c   sigue hasta 143,49
	defb 008h,031h	;dc7e   sigue hasta 8,49
	defb 008h,02fh	;dc80   sigue hasta 8,47
	defb 0f9h,028h,028h,00ch	;dc82   rellena desde 40,40 con el color 12
	defb 0fch,00ah	;dc86   color 10
	defb 0fah,008h,032h,08fh,077h	;dc88   rectangulo lleno de 8,50 a 143,119
	defb 0fch,00eh	;dc8d   color 14
	defb 0feh,008h,04ah,052h,077h	;dc8f   linea de 8,74 a 82,119
	defb 008h,077h	;dc94   sigue hasta 8,119
	defb 008h,04ah	;dc96   sigue hasta 8,74
	defb 0fah,008h,064h,028h,077h	;dc98   rectangulo lleno de 8,100 a 40,119
	defb 0f9h,00ah,05ah,00eh	;dc9d   rellena desde 10,90 con el color 14
	defb 0fch,009h	;dca1   color 9
	defb 0feh,051h,04fh,051h,045h	;dca3   linea de 81,79 a 81,69
	defb 063h,045h	;dca8   sigue hasta 99,69
	defb 063h,04fh	;dcaa   sigue hasta 99,79
	defb 060h,050h	;dcac   sigue hasta 96,80
	defb 05fh,051h	;dcae   sigue hasta 95,81
	defb 05ch,050h	;dcb0   sigue hasta 92,80
	defb 055h,051h	;dcb2   sigue hasta 85,81
	defb 051h,04fh	;dcb4   sigue hasta 81,79
	defb 0f9h,05ah,04bh,009h	;dcb6   rellena desde 90,75 con el color 9
	defb 0fch,005h	;dcba   color 5
	defb 0feh,063h,045h,068h,043h	;dcbc   linea de 99,69 a 104,67
	defb 069h,043h	;dcc1   sigue hasta 105,67
	defb 071h,045h	;dcc3   sigue hasta 113,69
	defb 072h,049h	;dcc5   sigue hasta 114,73
	defb 072h,04fh	;dcc7   sigue hasta 114,79
	defb 063h,04fh	;dcc9   sigue hasta 99,79
	defb 063h,045h	;dccb   sigue hasta 99,69
	defb 0f9h,069h,04bh,005h	;dccd   rellena desde 105,75 con el color 5
	defb 0fch,00bh	;dcd1   color 11
	defb 0feh,050h,049h,043h,049h	;dcd3   linea de 80,73 a 67,73
	defb 03ch,04bh	;dcd8   sigue hasta 60,75
	defb 036h,049h	;dcda   sigue hasta 54,73
	defb 034h,04bh	;dcdc   sigue hasta 52,75
	defb 036h,04eh	;dcde   sigue hasta 54,78
	defb 03bh,04dh	;dce0   sigue hasta 59,77
	defb 044h,04dh	;dce2   sigue hasta 68,77
	defb 050h,04dh	;dce4   sigue hasta 80,77
	defb 050h,049h	;dce6   sigue hasta 80,73
	defb 0f9h,03ch,04ch,00bh	;dce8   rellena desde 60,76 con el color 11
	defb 0feh,060h,04ch,063h,04bh	;dcec   linea de 96,76 a 99,75
	defb 06ch,04ch	;dcf1   sigue hasta 108,76
	defb 070h,04dh	;dcf3   sigue hasta 112,77
	defb 072h,04ch	;dcf5   sigue hasta 114,76
	defb 072h,045h	;dcf7   sigue hasta 114,69
	defb 07dh,048h	;dcf9   sigue hasta 125,72
	defb 08ah,048h	;dcfb   sigue hasta 138,72
	defb 08ah,04dh	;dcfd   sigue hasta 138,77
	defb 078h,04dh	;dcff   sigue hasta 120,77
	defb 076h,04fh	;dd01   sigue hasta 118,79
	defb 070h,04fh	;dd03   sigue hasta 112,79
	defb 067h,050h	;dd05   sigue hasta 103,80
	defb 060h,050h	;dd07   sigue hasta 96,80
	defb 060h,04ch	;dd09   sigue hasta 96,76
	defb 0f9h,078h,04bh,00bh	;dd0b   rellena desde 120,75 con el color 11
	defb 0f9h,063h,04eh,00bh	;dd0f   rellena desde 99,78 con el color 11
	defb 0fch,001h	;dd13   color 1
	defb 0feh,043h,049h,044h,044h	;dd15   linea de 67,73 a 68,68
	defb 04bh,042h	;dd1a   sigue hasta 75,66
	defb 051h,043h	;dd1c   sigue hasta 81,67
	defb 05fh,043h	;dd1e   sigue hasta 95,67
	defb 05fh,045h	;dd20   sigue hasta 95,69
	defb 05ah,04bh	;dd22   sigue hasta 90,75
	defb 054h,04ch	;dd24   sigue hasta 84,76
	defb 04dh,04fh	;dd26   sigue hasta 77,79
	defb 04ah,04fh	;dd28   sigue hasta 74,79
	defb 045h,04eh	;dd2a   sigue hasta 69,78
	defb 045h,04bh	;dd2c   sigue hasta 69,75
	defb 043h,049h	;dd2e   sigue hasta 67,73
	defb 0f9h,050h,046h,001h	;dd30   rellena desde 80,70 con el color 1
	defb 0fch,00dh	;dd34   color 13
	defb 0feh,00ah,03bh,00dh,039h	;dd36   linea de 10,59 a 13,57
	defb 00eh,029h	;dd3b   sigue hasta 14,41
	defb 00fh,02bh	;dd3d   sigue hasta 15,43
	defb 012h,025h	;dd3f   sigue hasta 18,37
	defb 010h,037h	;dd41   sigue hasta 16,55
	defb 013h,03bh	;dd43   sigue hasta 19,59
	defb 00ah,03bh	;dd45   sigue hasta 10,59
	defb 0f9h,00fh,03ah,00dh	;dd47   rellena desde 15,58 con el color 13
	defb 0feh,072h,059h,07bh,055h	;dd4b   linea de 114,89 a 123,85
	defb 08bh,041h	;dd50   sigue hasta 139,65
	defb 08fh,03fh	;dd52   sigue hasta 143,63
	defb 08fh,063h	;dd54   sigue hasta 143,99
	defb 082h,05dh	;dd56   sigue hasta 130,93
	defb 084h,059h	;dd58   sigue hasta 132,89
	defb 072h,059h	;dd5a   sigue hasta 114,89
	defb 0f9h,084h,050h,00dh	;dd5c   rellena desde 132,80 con el color 13
	defb 0feh,053h,03bh,054h,037h	;dd60   linea de 83,59 a 84,55
	defb 050h,024h	;dd65   sigue hasta 80,36
	defb 051h,024h	;dd67   sigue hasta 81,36
	defb 051h,01eh	;dd69   sigue hasta 81,30
	defb 059h,038h	;dd6b   sigue hasta 89,56
	defb 05dh,03bh	;dd6d   sigue hasta 93,59
	defb 053h,03bh	;dd6f   sigue hasta 83,59
	defb 0f9h,056h,039h,00dh	;dd71   rellena desde 86,57 con el color 13
	defb 0feh,01eh,040h,023h,03dh	;dd75   linea de 30,64 a 35,61
	defb 025h,037h	;dd7a   sigue hasta 37,55
	defb 01ch,013h	;dd7c   sigue hasta 28,19
	defb 01eh,012h	;dd7e   sigue hasta 30,18
	defb 020h,00ch	;dd80   sigue hasta 32,12
	defb 02fh,033h	;dd82   sigue hasta 47,51
	defb 038h,03ch	;dd84   sigue hasta 56,60
	defb 03fh,040h	;dd86   sigue hasta 63,64
	defb 02fh,040h	;dd88   sigue hasta 47,64
	defb 02ch,03dh	;dd8a   sigue hasta 44,61
	defb 02ch,040h	;dd8c   sigue hasta 44,64
	defb 01eh,040h	;dd8e   sigue hasta 30,64
	defb 0f9h,028h,032h,00dh	;dd90   rellena desde 40,50 con el color 13
	defb 0f9h,023h,019h,00dh	;dd94   rellena desde 35,25 con el color 13
	defb 0feh,075h,03ch,079h,039h	;dd98   linea de 117,60 a 121,57
	defb 083h,01fh	;dd9d   sigue hasta 131,31
	defb 084h,023h	;dd9f   sigue hasta 132,35
	defb 07fh,036h	;dda1   sigue hasta 127,54
	defb 080h,03ah	;dda3   sigue hasta 128,58
	defb 082h,03ch	;dda5   sigue hasta 130,60
	defb 075h,03ch	;dda7   sigue hasta 117,60
	defb 0f9h,07ch,03ah,00dh	;dda9   rellena desde 124,58 con el color 13
	defb 0fch,001h	;ddad   color 1
	defb 0feh,008h,066h,01dh,077h	;ddaf   linea de 8,102 a 29,119
	defb 0feh,008h,057h,039h,077h	;ddb4   linea de 8,87 a 57,119
	defb 0feh,012h,05eh,027h,05eh	;ddb9   linea de 18,94 a 39,94
	defb 0feh,008h,060h,014h,060h	;ddbe   linea de 8,96 a 20,96
	defb 0ffh	;ddc3   fin

; El hospital
dibujo_ddc4:
	defb 0fch,003h	;ddc4   color 3
	defb 0fah,008h,008h,08fh,077h	;ddc6   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00eh	;ddcb   color 14
	defb 0feh,008h,05fh,041h,048h	;ddcd   linea de 8,95 a 65,72
	defb 08eh,048h	;ddd2   sigue hasta 142,72
	defb 08eh,077h	;ddd4   sigue hasta 142,119
	defb 08ah,077h	;ddd6   sigue hasta 138,119
	defb 08ah,067h	;ddd8   sigue hasta 138,103
	defb 06eh,077h	;ddda   sigue hasta 110,119
	defb 008h,077h	;dddc   sigue hasta 8,119
	defb 008h,05fh	;ddde   sigue hasta 8,95
	defb 0fah,008h,05fh,06eh,077h	;dde0   rectangulo lleno de 8,95 a 110,119
	defb 0fah,041h,048h,08eh,05dh	;dde5   rectangulo lleno de 65,72 a 142,93
	defb 0f9h,078h,06eh,00eh	;ddea   rellena desde 120,110 con el color 14
	defb 0fah,041h,028h,044h,048h	;ddee   rectangulo lleno de 65,40 a 68,72
	defb 0fah,041h,028h,08eh,02bh	;ddf3   rectangulo lleno de 65,40 a 142,43
	defb 0fah,08bh,028h,08eh,04dh	;ddf8   rectangulo lleno de 139,40 a 142,77
	defb 0fah,07ch,02bh,07eh,04bh	;ddfd   rectangulo lleno de 124,43 a 126,75
	defb 0fah,070h,02bh,072h,04bh	;de02   rectangulo lleno de 112,43 a 114,75
	defb 0fch,00fh	;de07   color 15
	defb 0feh,008h,056h,012h,052h	;de09   linea de 8,86 a 18,82
	defb 034h,049h	;de0e   sigue hasta 52,73
	defb 03fh,046h	;de10   sigue hasta 63,70
	defb 06ah,046h	;de12   sigue hasta 106,70
	defb 06ah,059h	;de14   sigue hasta 106,89
	defb 06eh,05eh	;de16   sigue hasta 110,94
	defb 06eh,06eh	;de18   sigue hasta 110,110
	defb 05eh,077h	;de1a   sigue hasta 94,119
	defb 008h,077h	;de1c   sigue hasta 8,119
	defb 008h,056h	;de1e   sigue hasta 8,86
	defb 0fah,008h,056h,05eh,077h	;de20   rectangulo lleno de 8,86 a 94,119
	defb 0f9h,064h,064h,00fh	;de25   rellena desde 100,100 con el color 15
	defb 0fch,008h	;de29   color 8
	defb 0feh,008h,056h,012h,052h	;de2b   linea de 8,86 a 18,82
	defb 034h,049h	;de30   sigue hasta 52,73
	defb 041h,04bh	;de32   sigue hasta 65,75
	defb 04dh,051h	;de34   sigue hasta 77,81
	defb 059h,057h	;de36   sigue hasta 89,87
	defb 063h,05fh	;de38   sigue hasta 99,95
	defb 063h,063h	;de3a   sigue hasta 99,99
	defb 052h,066h	;de3c   sigue hasta 82,102
	defb 03dh,06fh	;de3e   sigue hasta 61,111
	defb 02bh,077h	;de40   sigue hasta 43,119
	defb 008h,077h	;de42   sigue hasta 8,119
	defb 008h,056h	;de44   sigue hasta 8,86
	defb 0fah,008h,056h,02bh,077h	;de46   rectangulo lleno de 8,86 a 43,119
	defb 0fah,028h,050h,046h,069h	;de4b   rectangulo lleno de 40,80 a 70,105
	defb 0f9h,050h,05fh,008h	;de50   rellena desde 80,95 con el color 8
	defb 0fch,007h	;de54   color 7
	defb 0feh,046h,045h,04fh,034h	;de56   linea de 70,69 a 79,52
	defb 058h,032h	;de5b   sigue hasta 88,50
	defb 061h,031h	;de5d   sigue hasta 97,49
	defb 06bh,033h	;de5f   sigue hasta 107,51
	defb 06dh,045h	;de61   sigue hasta 109,69
	defb 070h,054h	;de63   sigue hasta 112,84
	defb 070h,057h	;de65   sigue hasta 112,87
	defb 06ah,059h	;de67   sigue hasta 106,89
	defb 064h,054h	;de69   sigue hasta 100,84
	defb 05fh,050h	;de6b   sigue hasta 95,80
	defb 059h,04ah	;de6d   sigue hasta 89,74
	defb 04bh,045h	;de6f   sigue hasta 75,69
	defb 046h,045h	;de71   sigue hasta 70,69
	defb 0f9h,05ah,03ch,007h	;de73   rellena desde 90,60 con el color 7
	defb 0fch,001h	;de77   color 1
	defb 0feh,04dh,031h,04fh,02ah	;de79   linea de 77,49 a 79,42
	defb 046h,026h	;de7e   sigue hasta 70,38
	defb 046h,022h	;de80   sigue hasta 70,34
	defb 047h,01ch	;de82   sigue hasta 71,28
	defb 04eh,016h	;de84   sigue hasta 78,22
	defb 056h,013h	;de86   sigue hasta 86,19
	defb 05ch,011h	;de88   sigue hasta 92,17
	defb 061h,013h	;de8a   sigue hasta 97,19
	defb 064h,018h	;de8c   sigue hasta 100,24
	defb 069h,01eh	;de8e   sigue hasta 105,30
	defb 06bh,025h	;de90   sigue hasta 107,37
	defb 069h,031h	;de92   sigue hasta 105,49
	defb 04dh,031h	;de94   sigue hasta 77,49
	defb 0f9h,05ah,01eh,001h	;de96   rellena desde 90,30 con el color 1
	defb 0fch,00bh	;de9a   color 11
	defb 0feh,057h,03bh,059h,032h	;de9c   linea de 87,59 a 89,50
	defb 054h,02fh	;dea1   sigue hasta 84,47
	defb 052h,02dh	;dea3   sigue hasta 82,45
	defb 051h,02bh	;dea5   sigue hasta 81,43
	defb 04fh,027h	;dea7   sigue hasta 79,39
	defb 050h,025h	;dea9   sigue hasta 80,37
	defb 053h,025h	;deab   sigue hasta 83,37
	defb 056h,024h	;dead   sigue hasta 86,36
	defb 054h,023h	;deaf   sigue hasta 84,35
	defb 054h,01fh	;deb1   sigue hasta 84,31
	defb 056h,022h	;deb3   sigue hasta 86,34
	defb 059h,022h	;deb5   sigue hasta 89,34
	defb 05eh,021h	;deb7   sigue hasta 94,33
	defb 060h,024h	;deb9   sigue hasta 96,36
	defb 061h,028h	;debb   sigue hasta 97,40
	defb 060h,031h	;debd   sigue hasta 96,49
	defb 057h,03bh	;debf   sigue hasta 87,59
	defb 0f9h,05ah,028h,00bh	;dec1   rellena desde 90,40 con el color 11
	defb 0fch,001h	;dec5   color 1
	defb 0fdh,052h,026h	;dec7   punto en 82,38
	defb 0fah,053h,026h,054h,028h	;deca   rectangulo lleno de 83,38 a 84,40
	defb 0feh,059h,023h,05eh,023h	;decf   linea de 89,35 a 94,35
	defb 05fh,024h	;ded4   sigue hasta 95,36
	defb 0feh,05ah,025h,05dh,025h	;ded6   linea de 90,37 a 93,37
	defb 0fah,05bh,025h,05dh,027h	;dedb   rectangulo lleno de 91,37 a 93,39
	defb 0fdh,057h,02bh	;dee0   punto en 87,43
	defb 0feh,057h,02dh,059h,02dh	;dee3   linea de 87,45 a 89,45
	defb 0feh,059h,032h,05ch,031h	;dee8   linea de 89,50 a 92,49
	defb 0feh,076h,059h,07fh,054h	;deed   linea de 118,89 a 127,84
	defb 0feh,078h,05bh,087h,052h	;def2   linea de 120,91 a 135,82
	defb 0fch,00fh	;def7   color 15
	defb 0feh,057h,03bh,053h,041h	;def9   linea de 87,59 a 83,65
	defb 052h,04bh	;defe   sigue hasta 82,75
	defb 0feh,063h,047h,064h,054h	;df00   linea de 99,71 a 100,84
	defb 0ffh	;df05   fin

; Shun, en el pasillo
dibujo_df06:
	defb 0fch,00eh	;df06   color 14
	defb 0fah,008h,008h,08fh,077h	;df08   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ch	;df0d   color 12
	defb 0fah,050h,00fh,088h,077h	;df0f   rectangulo lleno de 80,15 a 136,119
	defb 0fch,00fh	;df14   color 15
	defb 0feh,07eh,042h,07dh,043h	;df16   linea de 126,66 a 125,67
	defb 07dh,045h	;df1b   sigue hasta 125,69
	defb 07eh,046h	;df1d   sigue hasta 126,70
	defb 080h,046h	;df1f   sigue hasta 128,70
	defb 081h,045h	;df21   sigue hasta 129,69
	defb 081h,043h	;df23   sigue hasta 129,67
	defb 080h,042h	;df25   sigue hasta 128,66
	defb 07eh,042h	;df27   sigue hasta 126,66
	defb 0f9h,080h,044h,00fh	;df29   rellena desde 128,68 con el color 15
	defb 0feh,019h,039h,015h,03dh	;df2d   linea de 25,57 a 21,61
	defb 012h,050h	;df32   sigue hasta 18,80
	defb 013h,05fh	;df34   sigue hasta 19,95
	defb 018h,067h	;df36   sigue hasta 24,103
	defb 039h,067h	;df38   sigue hasta 57,103
	defb 040h,05dh	;df3a   sigue hasta 64,93
	defb 042h,04eh	;df3c   sigue hasta 66,78
	defb 041h,03dh	;df3e   sigue hasta 65,61
	defb 03ch,039h	;df40   sigue hasta 60,57
	defb 02fh,036h	;df42   sigue hasta 47,54
	defb 027h,036h	;df44   sigue hasta 39,54
	defb 020h,036h	;df46   sigue hasta 32,54
	defb 019h,039h	;df48   sigue hasta 25,57
	defb 0fah,019h,041h,039h,05fh	;df4a   rectangulo lleno de 25,65 a 57,95
	defb 0f9h,014h,050h,00fh	;df4f   rellena desde 20,80 con el color 15
	defb 0fch,001h	;df53   color 1
	defb 0feh,01eh,017h,01bh,01ah	;df55   linea de 30,23 a 27,26
	defb 01bh,024h	;df5a   sigue hasta 27,36
	defb 01eh,028h	;df5c   sigue hasta 30,40
	defb 020h,028h	;df5e   sigue hasta 32,40
	defb 037h,028h	;df60   sigue hasta 55,40
	defb 039h,028h	;df62   sigue hasta 57,40
	defb 03bh,023h	;df64   sigue hasta 59,35
	defb 03bh,01bh	;df66   sigue hasta 59,27
	defb 038h,015h	;df68   sigue hasta 56,21
	defb 027h,011h	;df6a   sigue hasta 39,17
	defb 022h,016h	;df6c   sigue hasta 34,22
	defb 01eh,017h	;df6e   sigue hasta 30,23
	defb 0f9h,028h,019h,001h	;df70   rellena desde 40,25 con el color 1
	defb 0fch,00bh	;df74   color 11
	defb 0feh,01eh,028h,01eh,02bh	;df76   linea de 30,40 a 30,43
	defb 020h,02ch	;df7b   sigue hasta 32,44
	defb 020h,02fh	;df7d   sigue hasta 32,47
	defb 024h,033h	;df7f   sigue hasta 36,51
	defb 027h,034h	;df81   sigue hasta 39,52
	defb 027h,036h	;df83   sigue hasta 39,54
	defb 02bh,038h	;df85   sigue hasta 43,56
	defb 02fh,036h	;df87   sigue hasta 47,54
	defb 02fh,034h	;df89   sigue hasta 47,52
	defb 033h,033h	;df8b   sigue hasta 51,51
	defb 036h,030h	;df8d   sigue hasta 54,48
	defb 037h,02ch	;df8f   sigue hasta 55,44
	defb 039h,02bh	;df91   sigue hasta 57,43
	defb 039h,028h	;df93   sigue hasta 57,40
	defb 037h,028h	;df95   sigue hasta 55,40
	defb 037h,024h	;df97   sigue hasta 55,36
	defb 032h,024h	;df99   sigue hasta 50,36
	defb 028h,020h	;df9b   sigue hasta 40,32
	defb 025h,01ch	;df9d   sigue hasta 37,28
	defb 022h,021h	;df9f   sigue hasta 34,33
	defb 020h,025h	;dfa1   sigue hasta 32,37
	defb 020h,028h	;dfa3   sigue hasta 32,40
	defb 01eh,028h	;dfa5   sigue hasta 30,40
	defb 0f9h,028h,028h,00bh	;dfa7   rellena desde 40,40 con el color 11
	defb 0fch,001h	;dfab   color 1
	defb 0feh,022h,024h,025h,023h	;dfad   linea de 34,36 a 37,35
	defb 028h,024h	;dfb2   sigue hasta 40,36
	defb 0feh,02eh,024h,032h,023h	;dfb4   linea de 46,36 a 50,35
	defb 034h,024h	;dfb9   sigue hasta 52,36
	defb 0feh,023h,026h,028h,026h	;dfbb   linea de 35,38 a 40,38
	defb 0feh,02fh,026h,033h,026h	;dfc0   linea de 47,38 a 51,38
	defb 0fah,025h,026h,026h,027h	;dfc5   rectangulo lleno de 37,38 a 38,39
	defb 0fah,030h,026h,031h,027h	;dfca   rectangulo lleno de 48,38 a 49,39
	defb 0fdh,02bh,02ch	;dfcf   punto en 43,44
	defb 0feh,029h,02fh,02dh,02fh	;dfd2   linea de 41,47 a 45,47
	defb 0fch,008h	;dfd7   color 8
	defb 0feh,028h,039h,029h,03bh	;dfd9   linea de 40,57 a 41,59
	defb 027h,050h	;dfde   sigue hasta 39,80
	defb 029h,057h	;dfe0   sigue hasta 41,87
	defb 02ch,050h	;dfe2   sigue hasta 44,80
	defb 02bh,03bh	;dfe4   sigue hasta 43,59
	defb 02ch,039h	;dfe6   sigue hasta 44,57
	defb 028h,039h	;dfe8   sigue hasta 40,57
	defb 0f9h,028h,050h,008h	;dfea   rellena desde 40,80 con el color 8
	defb 0fch,005h	;dfee   color 5
	defb 0feh,017h,077h,018h,066h	;dff0   linea de 23,119 a 24,102
	defb 01ah,060h	;dff5   sigue hasta 26,96
	defb 037h,060h	;dff7   sigue hasta 55,96
	defb 037h,067h	;dff9   sigue hasta 55,103
	defb 039h,077h	;dffb   sigue hasta 57,119
	defb 028h,077h	;dffd   sigue hasta 40,119
	defb 027h,06fh	;dfff   sigue hasta 39,111
	defb 026h,077h	;e001   sigue hasta 38,119
	defb 017h,077h	;e003   sigue hasta 23,119
	defb 0f9h,028h,064h,005h	;e005   rellena desde 40,100 con el color 5
	defb 0fch,00eh	;e009   color 14
	defb 0feh,01ah,043h,019h,048h	;e00b   linea de 26,67 a 25,72
	defb 019h,054h	;e010   sigue hasta 25,84
	defb 01ah,05fh	;e012   sigue hasta 26,95
	defb 0feh,039h,043h,03ah,048h	;e014   linea de 57,67 a 58,72
	defb 03ah,055h	;e019   sigue hasta 58,85
	defb 037h,060h	;e01b   sigue hasta 55,96
	defb 0ffh	;e01d   fin

; Memoria del autor: el cargador en BASIC, con su SAVE
resto_3:
	defb 0cdh,06bh,0f3h,0fbh,0f1h,0edh,07bh,004h,0f3h,03eh,000h,0c8h,03dh,0c9h,0edh,073h	;e01e
	defb 004h,0f3h,031h,000h,0e0h,0cdh,068h,0f3h,0fbh,0cdh,078h,040h,0cdh,06bh,0f3h,0fbh	;e02e
	defb 0edh,07bh,004h,0f3h,0c9h,079h,0edh,073h,004h,0f3h,031h,000h,0e0h,0cdh,068h,0f3h	;e03e
	defb 0fbh,0cdh,08fh,040h,0cdh,06bh,0f3h,0fbh,0edh,07bh,004h,0f3h,0c9h,000h,043h,04fh	;e04e
	defb 04dh,04dh,041h,04eh,066h,0e0h,06fh,0e1h,000h,091h,0e2h,0ffh,000h,080h,000h,000h	;e05e
	defb 000h,0ffh,014h,080h,064h,000h,03ah,08fh,0e6h,053h,041h,056h,045h,022h,04ch,04fh	;e06e
	defb 041h,044h,045h,052h,000h,021h,080h,06eh,000h,092h,020h,00fh,014h,02ch,00ch,0ffh	;e07e
	defb 0a5h,000h,03dh,080h,078h,000h,0c5h,020h,012h,03ah,0a0h,020h,00fh,01eh,03ah,0bdh	;e08e
	defb 020h,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,03ah,0cch,020h,0ebh,000h,04ch,080h	;e09e
	defb 082h,000h,0cfh,022h,046h,04fh,04eh,054h,02eh,04fh,042h,04ah,000h,069h,080h,08ch	;e0ae
	defb 000h,0c9h,028h,018h,029h,0efh,011h,03ah,0c9h,028h,016h,029h,0efh,00ch,000h,008h	;e0be
	defb 03ah,0c9h,028h,017h,029h,0efh,00ch,000h,00bh,000h,071h,080h,096h,000h,0c5h,020h	;e0ce
	defb 012h,000h,077h,080h,0a0h,000h,08ch,000h,089h,080h,0aah,000h,082h,020h,049h,0efh	;e0de
	defb 00ch,000h,0b0h,020h,0d9h,020h,00ch,00ch,0b0h,000h,0a3h,080h,0b4h,000h,020h,087h	;e0ee
	defb 020h,044h,024h,03ah,098h,020h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h	;e0fe
	defb 044h,024h,029h,000h,0a9h,080h,0beh,000h,083h,000h,0bch,080h,0c8h,000h,097h,020h	;e10e
	defb 0ddh,0efh,00ch,000h,0b0h,03ah,041h,0efh,0ddh,028h,011h,029h,000h,0c4h,080h,0d2h	;e11e
	defb 000h,03ah,08fh,0e6h,000h,0e5h,080h,0dch,000h,0d8h,020h,016h,02ch,01ah,03ah,091h	;e12e
	defb 022h,04ch,04fh,047h,020h,049h,04eh,020h,053h,04fh,046h,054h,020h,050h,052h,045h	;e13e
	defb 053h,045h,04eh,054h,053h,000h,009h,081h,0e6h,000h,091h,020h,0dfh,014h,029h,03bh	;e14e
	defb 022h,04fh,048h,04fh,054h,053h,055h,04bh,055h,020h,04eh,049h,020h,04bh,049h,059h	;e15e
	defb 055h,000h,05fh,0b1h,05fh,026h,060h,042h,000h,092h,0f3h,010h,0a8h,047h,002h,0c7h	;e16e
	defb 0fch,080h,0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h	;e17e
	defb 0a8h,004h,0f3h,0c0h,004h,084h,002h,038h,000h,000h,000h,0a8h,0a8h,0fch,000h,003h	;e18e
	defb 000h,038h,000h,054h,0aah,0fch,000h,003h,000h,0b7h,000h,092h,0f3h,054h,0aah,0d6h	;e19e
	defb 0e1h,0fdh,0e5h,0ddh,0e5h,0e5h,0d5h,0c5h,0f5h,0d9h,008h,0f5h,0e5h,02ah,0d8h,0e1h	;e1ae
	defb 07dh,0b4h,0e1h,0ddh,021h,038h,000h,0fdh,02ah,0c0h,0fch,020h,023h,0f1h,0edh,073h	;e1be
	defb 0d8h,0e1h,031h,0afh,0e1h,0cdh,01ch,000h,0f3h,031h,000h,000h,0e5h,021h,000h,000h	;e1ce
	defb 022h,0d8h,0e1h,0e1h,008h,0d9h,0f1h,0c1h,0d1h,0e1h,0ddh,0e1h,0fdh,0e1h,0fbh,0c9h	;e1de
	defb 0f1h,0cdh,01ch,000h,018h,0eeh,0cdh,0c2h,0e2h,0fah,004h,0e2h,0dbh,0a8h,057h,0a1h	;e1ee
	defb 0b0h,0cdh,080h,0f3h,07bh,0c9h,0cdh,011h,0e3h,0cah,01ah,0e3h,0e5h,0cdh,0e7h,0e2h	;e1fe
	defb 0e3h,0c5h,0cdh,0f4h,0e1h,018h,021h,0d5h,0cdh,0c2h,0e2h,0fah,025h,0e2h,0d1h,0dbh	;e20e
	defb 0a8h,057h,0a1h,0b0h,0c3h,085h,0f3h,0cdh,011h,0e3h,0cah,020h,0e3h,0e3h,0e5h,0cdh	;e21e
	defb 0e7h,0e2h,0d1h,0e3h,0c5h,0cdh,015h,0e2h,0c1h,0e3h,0f5h,078h,0e6h,03fh,0b1h,0cdh	;e22e
	defb 046h,000h,0f1h,0e1h,0c9h,0e3h,0f5h,0d5h,07eh,0f5h,0fdh,0e1h,023h,05eh,023h,056h	;e23e
	defb 023h,0d5h,0ddh,0e1h,0d1h,0f1h,0e3h,0d9h,008h,0fdh,0e5h,0f1h,0ddh,0e5h,0e1h,0cdh	;e24e
	defb 0c2h,0e2h,0fah,06ch,0e2h,0dbh,0a8h,0f5h,0a1h,0b0h,0d9h,0c3h,08ch,0f3h,0cdh,011h	;e25e
	defb 0e3h,0cah,028h,0e3h,0cdh,0e7h,0e2h,0f5h,0fdh,0e1h,07ah,0feh,009h,0d2h,0c9h,06eh	;e26e
	defb 0f7h,086h,0a7h,06ah,0e5h,0c3h,0f4h,06eh,07ah,0feh,009h,0d2h,095h,06eh,0f7h,086h	;e27e
	defb 0e7h,069h,0c9h,000h,06fh,068h,06fh,073h,061h,076h,065h,072h,06fh,062h,06ah,000h	;e28e
	defb 000h,001h,000h,068h,000h,000h,000h,03dh,00bh,000h,000h,040h,03ch,00ch,001h,00ch	;e29e
	defb 001h,000h,000h,000h,068h,000h,000h,000h,07dh,0a4h,0b2h,021h,0c5h,0fch,009h,077h	;e2ae
	defb 0e1h,079h,018h,0dah,0f3h,0f5h,07ch,007h,007h,0e6h,003h,05fh,01ch,03eh,0c0h,007h	;e2be
	defb 007h,01dh,020h,0fbh,05fh,02fh,04fh,0f1h,0f5h,0e6h,003h,047h,004h,03eh,0abh,0c6h	;e2ce
	defb 055h,010h,0fch,057h,0a3h,047h,0f1h,0a7h,0c9h,0f5h,07ah,0e6h,0c0h,04fh,0f1h,0f5h	;e2de
	defb 057h,0dbh,0a8h,047h,0e6h,03fh,0b1h,0f5h,07ah,00fh,00fh,0e6h,003h,057h,014h,03eh	;e2ee
	defb 0abh,0c6h,055h,015h,020h,0fbh,0a3h,057h,07bh,02fh,067h,0f1h,0cdh,03bh,000h,0f1h	;e2fe
	defb 0e6h,003h,0c9h,014h,015h,0c0h,047h,07bh,0feh,003h,078h,0c9h,0cdh,045h,0e3h,05eh	;e30e
	defb 018h,005h,0d1h,0cdh,045h,0e3h,073h,078h,018h,02bh,0cdh,03dh,0e3h,0e5h,0c5h,008h	;e31e
	defb 0d9h,0cdh,098h,0f3h,0d9h,008h,0c1h,0cdh,025h,0e3h,0e1h,070h,008h,0d9h,0c9h,0cdh	;e32e
	defb 045h,0e3h,021h,0c5h,0fch,072h,0c9h,00fh,00fh,0e6h,003h,057h,03ah,0ffh,0ffh,02fh	;e33e
	defb 047h,0e6h,0fch,0b2h,057h,032h,0ffh,0ffh,07bh,0c9h,018h,006h,0f5h,03ah,042h,0f3h	;e34e
	defb 018h,004h,0f5h,03ah,048h,0f3h,0e5h,0d5h,0c5h,026h,040h,0cdh,024h,000h,0c1h,0d1h	;e35e
	defb 0e1h,0f1h,0c9h,0f5h,0e5h,0d5h,0c5h,0cdh,02dh,040h,0f5h,026h,040h,03ah,042h,0f3h	;e36e
	defb 0cdh,024h,000h,0f1h,0c1h,0d1h,0e1h,0edh,0b0h,0e5h,0d5h,0c5h,026h,040h,0cdh,024h	;e37e
	defb 000h,0c1h,0d1h,0e1h,0f1h,0c9h,0ffh,03ah,000h,039h,000h,038h,000h,03ah,000h,039h	;e38e
	defb 000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e39e
	defb 000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h	;e3ae
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e3be
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e3ce
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h	;e3de
	defb 000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h	;e3ee
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h	;e3fe
	defb 000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e40e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e41e
	defb 000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e42e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h	;e43e
	defb 000h,03ah,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e44e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e45e
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e46e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e47e
	defb 000h,039h,000h,038h,000h,03ah,000h,096h,0e0h,0ffh,0fbh,0c6h,05eh,04dh,059h,002h	;e48e
	defb 001h,059h,0f3h,092h,0f3h,010h,0a0h,047h,002h,0c7h,0fch,080h,0a0h,000h,0f3h,0cfh	;e49e
	defb 0feh,09dh,062h,023h,07dh,000h,000h,00bh,000h,03ah,000h,039h,000h,038h,000h,03ah	;e4ae
	defb 000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,038h,000h,03ah	;e4be
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e4ce
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e4de
	defb 000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,038h,000h,03ah	;e4ee
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h	;e4fe
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h	;e50e
	defb 000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h,000h,039h	;e51e
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e52e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h	;e53e
	defb 000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h	;e54e
	defb 000h,03ah,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h	;e55e
	defb 000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e56e
	defb 000h,083h,0e5h,08ch,0e6h,000h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h	;e57e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e58e
	defb 000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e59e
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e5ae
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h	;e5be
	defb 000h,03ah,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e5ce
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h	;e5de
	defb 000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e5ee
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h	;e5fe
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e60e
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e61e
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e62e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h	;e63e
	defb 000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h,000h,039h	;e64e
	defb 000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h	;e65e
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e66e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h	;e67e
	defb 000h,039h,000h,039h,000h,000h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e68e
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h	;e69e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h	;e6ae
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e6be
	defb 000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h	;e6ce
	defb 000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e6de
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e6ee
	defb 000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah,000h,039h	;e6fe
	defb 000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e70e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h	;e71e
	defb 000h,03ah,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h	;e72e
	defb 000h,039h,000h,038h,000h,03ah,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e73e
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e74e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e75e
	defb 000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah,000h,039h,000h,038h,000h,03ah	;e76e
	defb 000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,039h,000h,038h,000h,03ah	;e77e
	defb 000h,039h,000h,039h,000h,039h,000h,000h,0f8h,0ffh,0ffh,003h,040h,000h,0ffh,06fh	;e78e
	defb 000h,007h,080h,000h,009h,0a0h,000h,00bh,0f0h,0ffh,00dh,0f0h,0ffh,00fh,000h,001h	;e79e
	defb 011h,020h,001h,013h,040h,001h,015h,060h,001h,0ffh,08fh,001h,019h,0a0h,001h,01bh	;e7ae
	defb 0c0h,001h,01dh,0e0h,001h,01fh,0f0h,0ffh,021h,020h,002h,023h,040h,002h,025h,060h	;e7be
	defb 002h,027h,0f0h,0ffh,029h,0a0h,002h,02bh,0c0h,002h,02dh,0e0h,002h,02fh,0f0h,0ffh	;e7ce
	defb 031h,020h,003h,033h,040h,003h,0fbh,060h,003h,037h,080h,003h,039h,0a0h,003h,03bh	;e7de
	defb 0c0h,003h,0ffh,0efh,003h,03fh,000h,004h,041h,020h,004h,043h,040h,004h,045h,0f0h	;e7ee
	defb 0ffh,047h	;e7fe
