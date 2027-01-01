; ==========================================================================
; Okhotsk ni Kiyu (ASCII, 1985) - escena4
; Generado por tools/genera.py. Da los 26.624 bytes que carga la cinta, de 8000h a E7FFh.
; ==========================================================================

	org 08000h

	defb 000h	;8000   asi empieza siempre un programa BASIC

; ===== EL PROGRAMA BASIC: 320 lineas. En limpio, src/escena4.lst =====

; ===== EL ARRANQUE =====
; Un recado del autor: en la 1900 se enlaza con el act5
	defw 0801ah,1	;8001   1
	defb 03ah,08fh,0e6h,031h,039h,030h,030h,0e3h,0deh,020h,061h,063h,074h,035h,0e4h,020h	;8005   '1900で act5と link
	defb 06ch,069h,06eh,06bh,000h	;8015
; La orden con la que lo grababa: act4msx.bas
	defw 08032h,10	;801a   10
	defb 03ah,08fh,0e6h,073h,061h,076h,065h,022h,061h,063h,074h,034h,06dh,073h,078h,02eh	;801e   'save"act4msx.bas
	defb 062h,061h,073h,000h	;802e
; Reserva la memoria desde A600h, y la pantalla de dibujos con un canal para escribir en ella
	defw 0805eh,20	;8032   20
	defb 092h,00fh,064h,02ch,00ch,0ffh,0a5h,03ah,0c5h,013h,03ah,0bdh,020h,00fh,00fh,02ch	;8036   CLEAR100,&HA5FF:SCREEN2:COLOR 15,1,1:CLS:OPEN"grp:"FOR OUTPUT AS #1
	defb 012h,02ch,012h,03ah,09fh,03ah,0b0h,022h,067h,072h,070h,03ah,022h,082h,020h,09ch	;8046
	defb 0b3h,020h,041h,053h,020h,023h,012h,000h	;8056
; CTRL y STOP no paran el programa: solo pita
	defw 08078h,25	;805e   25
	defb 095h,020h,090h,020h,08dh,020h,00eh,010h,027h,03ah,090h,020h,095h,03ah,098h,020h	;8062   ON STOP GOSUB 10000:STOP ON:POKE &HFBB1,0
	defb 00ch,0b1h,0fbh,02ch,011h,000h	;8072
; Casi todo son enteros
	defw 08082h,26	;8078   26
	defb 0ach,020h,041h,0f2h,05ah,000h	;807c   DEFINT A-Z
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 0808eh,30	;8082   30
	defb 097h,0ddh,011h,0efh,00ch,000h,0c2h,000h	;8086   DEFUSR0=&HC200
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 0809ah,40	;808e   40
	defb 097h,0ddh,012h,0efh,00ch,003h,0c2h,000h	;8092   DEFUSR1=&HC203
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 080a6h,50	;809a   50
	defb 097h,0ddh,013h,0efh,00ch,006h,0c2h,000h	;809e   DEFUSR2=&HC206
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 080b2h,60	;80a6   60
	defb 097h,0ddh,014h,0efh,00ch,056h,001h,000h	;80aa   DEFUSR3=&H156
; Los menus, y donde empiezan las senales de los sitios visitados
	defw 080d9h,70	;80b2   70
	defb 086h,056h,024h,028h,00fh,00ah,029h,02ch,04fh,024h,028h,00fh,03ah,029h,02ch,056h	;80b6   DIMV$(10),O$(58),VS(10),OS(10):W=&HDE70
	defb 053h,028h,00fh,00ah,029h,02ch,04fh,053h,028h,00fh,00ah,029h,03ah,057h,0efh,00ch	;80c6
	defb 070h,0deh,000h	;80d6
; Catorce senales, a cero
	defw 080eeh,80	;80d9   80
	defb 082h,049h,0efh,012h,0d9h,00fh,00eh,03ah,098h,057h,0f2h,049h,02ch,011h,03ah,083h	;80dd   FORI=1TO14:POKEW-I,0:NEXT
	defb 000h	;80ed
; Los cincuenta y ocho nombres de cosas y los diez verbos
	defw 08108h,90	;80ee   90
	defb 08ch,00eh,012h,00ch,03ah,082h,049h,0efh,012h,0d9h,00fh,03ah,03ah,087h,04fh,024h	;80f2   RESTORE3090:FORI=1TO58:READO$(I):NEXT
	defb 028h,049h,029h,03ah,083h,000h	;8102
; Los cincuenta y ocho nombres de cosas y los diez verbos
	defw 0811dh,100	;8108   100
	defb 082h,049h,0efh,012h,0d9h,00fh,00ah,03ah,087h,056h,024h,028h,049h,029h,03ah,083h	;810c   FORI=1TO10:READV$(I):NEXT
	defb 000h	;811c
; Se empieza en el coche: en el pulmon de Shiraki no habia agua de mar, sino dulce, y musgo marigoke
	defw 08132h,110	;811d   110
	defb 053h,043h,0efh,012h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07eh,060h,022h,029h	;8121   SC=1:U$=USR1("~`")
	defb 000h	;8131

; ===== CADA SITIO =====
; El quince es el catorce
	defw 08143h,120	;8132   120
	defb 08bh,053h,043h,0efh,00fh,00fh,0dah,053h,043h,0efh,00fh,00eh,000h	;8136   IFSC=15THENSC=14
; Dibuja el sitio, y mira que verbos valen
	defw 0816dh,130	;8143   130
	defb 059h,0efh,011h,03ah,08ch,00eh,08ch,000h,03ah,082h,049h,0efh,012h,0d9h,053h,043h	;8147   Y=0:RESTORE140:FORI=1TOSC:READI$:NEXT:PA=VAL("&h"+I$)
	defb 03ah,087h,049h,024h,03ah,083h,03ah,050h,041h,0efh,0ffh,094h,028h,022h,026h,068h	;8157
	defb 022h,0f1h,049h,024h,029h,000h	;8167
; Dibuja el sitio, y mira que verbos valen
	defw 081aah,140	;816d   140
	defb 084h,020h,043h,035h,030h,030h,02ch,043h,036h,030h,044h,02ch,043h,042h,036h,039h	;8171   DATA C500,C60D,CB69,CC6B,CCFB,CEAF,CFF3,D19F,D311,D516,D62A
	defb 02ch,043h,043h,036h,042h,02ch,043h,043h,046h,042h,02ch,043h,045h,041h,046h,02ch	;8181
	defb 043h,046h,046h,033h,02ch,044h,031h,039h,046h,02ch,044h,033h,031h,031h,02ch,044h	;8191
	defb 035h,031h,036h,02ch,044h,036h,032h,041h,000h	;81a1
; Dibuja el sitio, y mira que verbos valen
	defw 081bfh,150	;81aa   150
	defb 084h,020h,044h,037h,030h,046h,02ch,044h,038h,038h,033h,02ch,044h,041h,031h,042h	;81ae   DATA D70F,D883,DA1B
	defb 000h	;81be
; Dibuja el sitio, y mira que verbos valen
	defw 081d1h,160	;81bf   160
	defb 055h,0efh,0ddh,013h,028h,050h,041h,029h,03ah,08dh,00eh,0b6h,008h,000h	;81c3   U=USR2(PA):GOSUB2230
; Lo que dicen al llegar
	defw 081e0h,170	;81d1   170
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,000h	;81d5   U$=USR1("|")
; Lo que dicen al llegar
	defw 08208h,180	;81e0   180
	defb 08ch,00eh,0beh,000h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,058h,03ah	;81e4   RESTORE190:FORI=1TOSC:READX:NEXT:A=USR(X):U$=USR1("|")
	defb 083h,03ah,041h,0efh,0ddh,028h,058h,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h	;81f4
	defb 07ch,022h,029h,000h	;8204
; Lo que dicen al llegar
	defw 0823bh,190	;8208   190
	defb 084h,031h,02ch,032h,02ch,032h,030h,02ch,033h,039h,02ch,034h,033h,02ch,036h,034h	;820c   DATA1,2,20,39,43,64,73,89,111,127,132,136,145,159
	defb 02ch,037h,033h,02ch,038h,039h,02ch,031h,031h,031h,02ch,031h,032h,037h,02ch,031h	;821c
	defb 033h,032h,02ch,031h,033h,036h,02ch,031h,034h,035h,02ch,031h,035h,039h,000h	;822c
; Con el preso visitado, el registro del puerto leido y lo de las flores sabido, Gen aparece muerto en las aguas termales
	defw 08254h,200	;823b   200
	defb 08bh,0ffh,097h,028h,057h,0f2h,00fh,00dh,029h,0f6h,04bh,033h,0f6h,04bh,034h,0dah	;823f   IFPEEK(W-13)ANDK3ANDK4THENS2=1
	defb 053h,032h,0efh,012h,000h	;824f
; En las termas: por dentro, y con el cuerpo si ya toca
	defw 08263h,210	;8254   210
	defb 08bh,053h,043h,0f0h,0eeh,014h,0dah,00eh,0f0h,000h,000h	;8258   IFSC<>3THEN240
; En las termas: por dentro, y con el cuerpo si ya toca
	defw 0827ch,220	;8263   220
	defb 08dh,00eh,0f4h,00bh,03ah,050h,041h,0efh,00ch,0c7h,0c7h,03ah,055h,0efh,0ddh,013h	;8267   GOSUB3060:PA=&HC7C7:U=USR2(PA)
	defb 028h,050h,041h,029h,000h	;8277
; En las termas: por dentro, y con el cuerpo si ya toca
	defw 0829ch,230	;827c   230
	defb 08bh,053h,032h,0dah,050h,041h,0efh,00ch,062h,0c8h,03ah,055h,0efh,0ddh,013h,028h	;8280   IFS2THENPA=&HC862:U=USR2(PA):A=USR(33)
	defb 050h,041h,029h,03ah,041h,0efh,0ddh,028h,00fh,021h,029h,000h	;8290
; Habiendo visto los nombres de la pared, al llegar a Abashiri corre la voz de que van a parar la investigacion
	defw 082c9h,240	;829c   240
	defb 08bh,04ch,032h,0f6h,041h,031h,0efh,011h,0f6h,053h,043h,0efh,00fh,00ah,0dah,041h	;82a0   IFL2ANDA1=0ANDSC=10THENA=USR(173):GOSUB3060:A=USR(174):A1=1
	defb 0efh,0ddh,028h,00fh,0adh,029h,03ah,08dh,00eh,0f4h,00bh,03ah,041h,0efh,0ddh,028h	;82b0
	defb 00fh,0aeh,029h,03ah,041h,031h,0efh,012h,000h	;82c0
; Y en el puerto de Monbetsu, con la segunda figurilla, llega la orden. A Shun lo destinan a Wakkanai
	defw 082f7h,250	;82c9   250
	defb 08bh,041h,031h,0efh,012h,0f6h,053h,043h,0efh,018h,0f6h,054h,032h,0efh,013h,0dah	;82cd   IFA1=1ANDSC=7ANDT2=2THENA=USR(175):GOSUB3060:A=USR(176):A1=2
	defb 041h,0efh,0ddh,028h,00fh,0afh,029h,03ah,08dh,00eh,0f4h,00bh,03ah,041h,0efh,0ddh	;82dd
	defb 028h,00fh,0b0h,029h,03ah,041h,031h,0efh,013h,000h	;82ed
; La viuda de Okumura hace pasar
	defw 0831ch,260	;82f7   260
	defb 08bh,053h,043h,0efh,01ah,0dah,041h,0efh,0ddh,028h,00fh,070h,029h,03ah,055h,024h	;82fb   IFSC=9THENA=USR(112):U$=USR1("|"):A=USR(113)
	defb 0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,071h,029h	;830b
	defb 000h	;831b

; ===== LA PREGUNTA =====
; "Jefe?": espera un verbo
	defw 08325h,270	;831c   270
	defb 08dh,00eh,02eh,009h,000h	;8320   GOSUB2350
; "Jefe?": espera un verbo
	defw 08349h,280	;8325   280
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,0ceh,0deh,0bdh,03fh,020h,022h,029h,03ah	;8329   U$=USR1("|ボス? "):C=0:GOSUB2570:IFCTHEN270
	defb 043h,0efh,011h,03ah,08dh,00eh,00ah,00ah,03ah,08bh,043h,0dah,00eh,00eh,001h,000h	;8339
; El verbo elegido
	defw 08352h,290	;8349   290
	defb 056h,043h,0efh,046h,000h	;834d   VC=F
; A la rutina de cada verbo
	defw 08382h,300	;8352   300
	defb 095h,056h,043h,08dh,00eh,05eh,001h,02ch,00eh,012h,002h,02ch,00eh,0f8h,002h,02ch	;8356   ONVCGOSUB350,530,760,960,1030,1340,1520,1670,1930,1970
	defb 00eh,0c0h,003h,02ch,00eh,006h,004h,02ch,00eh,03ch,005h,02ch,00eh,0f0h,005h,02ch	;8366
	defb 00eh,086h,006h,02ch,00eh,08ah,007h,02ch,00eh,0b2h,007h,000h	;8376
; A otro sitio, o a por otra orden
	defw 0838dh,310	;8382   310
	defb 08bh,043h,0dah,00eh,00eh,001h,000h	;8386   IFCTHEN270
; A otro sitio, o a por otra orden
	defw 083a5h,320	;838d   320
	defb 08bh,04dh,056h,0dah,053h,043h,0efh,04dh,056h,03ah,04dh,056h,0efh,011h,03ah,089h	;8391   IFMVTHENSC=MV:MV=0:GOTO120
	defb 00eh,078h,000h,000h	;83a1
; A otro sitio, o a por otra orden
	defw 083aeh,330	;83a5   330
	defb 089h,00eh,00eh,001h,000h	;83a9   GOTO270
; El verbo IR
	defw 083b8h,340	;83ae   340
	defb 08fh,02dh,02dh,092h,099h,000h	;83b2   REM--いけ

; ===== IR =====

ir:
; Los sitios de siempre
	defw 083d5h,350	;83b8   350
	defb 08ch,00eh,0f4h,001h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,050h,052h	;83bc   RESTORE500:FORI=1TOSC:READPR$:NEXT:BA=0
	defb 024h,03ah,083h,03ah,042h,041h,0efh,011h,000h	;83cc
; Desde el lago Kussharo: las termas, el mirador y la tienda de la carcel, si ya se conocen
	defw 083e4h,360	;83d5   360
	defb 08bh,053h,043h,0f0h,0eeh,013h,0dah,00eh,090h,001h,000h	;83d9   IFSC<>2THEN400
; Desde el lago Kussharo: las termas, el mirador y la tienda de la carcel, si ya se conocen
	defw 083f7h,370	;83e4   370
	defb 08bh,04bh,032h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0b2h,000h	;83e8   IFK2THENPR$=PR$+"イ
; Desde el lago Kussharo: las termas, el mirador y la tienda de la carcel, si ya se conocen
	defw 0840fh,380	;83f7   380
	defb 08bh,0ffh,097h,028h,057h,0f2h,018h,029h,0dah,050h,052h,024h,0efh,050h,052h,024h	;83fb   IFPEEK(W-7)THENPR$=PR$+"カ
	defb 0f1h,022h,0b6h,000h	;840b
; Desde el lago Kussharo: las termas, el mirador y la tienda de la carcel, si ya se conocen
	defw 08428h,390	;840f   390
	defb 08bh,0ffh,097h,028h,057h,0f2h,00fh,00bh,029h,0dah,050h,052h,024h,0efh,050h,052h	;8413   IFPEEK(W-11)THENPR$=PR$+"コ
	defb 024h,0f1h,022h,0bah,000h	;8423
; Lo que se va descubriendo: la casa de Okumura, la oficina del puerto y la tienda de la carcel
	defw 08441h,400	;8428   400
	defb 08bh,053h,043h,0efh,014h,0f6h,053h,032h,0dah,050h,052h,024h,0efh,050h,052h,024h	;842c   IFSC=3ANDS2THENPR$=PR$+"コセ
	defb 0f1h,022h,0bah,0beh,000h	;843c
; Lo que se va descubriendo: la casa de Okumura, la oficina del puerto y la tienda de la carcel
	defw 08465h,410	;8441   410
	defb 08bh,028h,053h,043h,0efh,016h,0f7h,053h,043h,0efh,01ah,029h,0f6h,0ffh,097h,028h	;8445   IF(SC=5ORSC=9)ANDPEEK(W-8)THENPR$=PR$+"キ
	defb 057h,0f2h,019h,029h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0b7h,000h	;8455
; Lo que se va descubriendo: la casa de Okumura, la oficina del puerto y la tienda de la carcel
	defw 08484h,420	;8465   420
	defb 08bh,028h,053h,043h,0efh,016h,0f7h,053h,043h,0efh,018h,029h,0f6h,04bh,035h,0dah	;8469   IF(SC=5ORSC=7)ANDK5THENPR$=PR$+"ク
	defb 050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0b8h,000h	;8479
; Lo que se va descubriendo: la casa de Okumura, la oficina del puerto y la tienda de la carcel
	defw 0849dh,430	;8484   430
	defb 08bh,053h,043h,0efh,00fh,00ah,0f6h,04ch,036h,0dah,050h,052h,024h,0efh,050h,052h	;8488   IFSC=10ANDL6THENPR$=PR$+"コ
	defb 024h,0f1h,022h,0bah,000h	;8498
; El elegido
	defw 084abh,440	;849d   440
	defb 08dh,00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;84a1   GOSUB2190:IFCTHENRETURN
; Al lago Akan ya no hay que ir
	defw 084c1h,450	;84ab   450
	defb 08bh,04dh,024h,0efh,022h,0bdh,022h,0dah,041h,0efh,0ddh,028h,00fh,09eh,029h,03ah	;84af   IFM$="ス"THENA=USR(158):RETURN
	defb 08eh,000h	;84bf
; El sitio nuevo
	defw 084e7h,460	;84c1   460
	defb 04dh,056h,0efh,0ffh,095h,028h,04dh,024h,029h,0f2h,00fh,0afh,03ah,08bh,053h,043h	;84c5   MV=ASC(M$)-175:IFSC<>9ORPEEK(W-9)=1THEN490
	defb 0f0h,0eeh,01ah,0f7h,0ffh,097h,028h,057h,0f2h,01ah,029h,0efh,012h,0dah,00eh,0eah	;84d5
	defb 001h,000h	;84e5
; Al salir de casa de Okumura, la viuda da una figurilla con una cicatriz bajo el ojo, como una lagrima
	defw 08503h,470	;84e7   470
	defb 041h,0efh,0ddh,028h,00fh,07ch,029h,03ah,050h,041h,0efh,00ch,06bh,0d4h,03ah,055h	;84eb   A=USR(124):PA=&HD46B:U=USR2(PA)
	defb 0efh,0ddh,013h,028h,050h,041h,029h,000h	;84fb
; Al salir de casa de Okumura, la viuda da una figurilla con una cicatriz bajo el ojo, como una lagrima
	defw 0852ch,480	;8503   480
	defb 08dh,00eh,0f4h,00bh,03ah,041h,0efh,0ddh,028h,00fh,07dh,029h,03ah,08dh,00eh,0f4h	;8507   GOSUB3060:A=USR(125):GOSUB3060:A=USR(126):IFT2=0THENT2=2
	defb 00bh,03ah,041h,0efh,0ddh,028h,00fh,07eh,029h,03ah,08bh,054h,032h,0efh,011h,0dah	;8517
	defb 054h,032h,0efh,013h,000h	;8527
; Apunta que ha salido de aqui
	defw 0853ah,490	;852c   490
	defb 098h,057h,0f2h,053h,043h,02ch,012h,03ah,08eh,000h	;8530   POKEW-SC,1:RETURN
; Que sitios se ofrecen desde cada uno
	defw 08577h,500	;853a   500
	defb 084h,0b1h,0b4h,0b9h,02ch,0b3h,0b4h,0b9h,0bdh,02ch,0b1h,0b3h,0b4h,0b9h,0bdh,02ch	;853e   DATAアエケ,ウエケス,アウエケス,アエケス,アウオカケス,エカ,エオキケ,エオカケ,エオカケ,アウエス,アエケサス
	defb 0b1h,0b4h,0b9h,0bdh,02ch,0b1h,0b3h,0b5h,0b6h,0b9h,0bdh,02ch,0b4h,0b6h,02ch,0b4h	;854e
	defb 0b5h,0b7h,0b9h,02ch,0b4h,0b5h,0b6h,0b9h,02ch,0b4h,0b5h,0b6h,0b9h,02ch,0b1h,0b3h	;855e
	defb 0b4h,0bdh,02ch,0b1h,0b4h,0b9h,0bbh,0bdh,000h	;856e
; Que sitios se ofrecen desde cada uno
	defw 0858bh,510	;8577   510
	defb 084h,0b9h,0bah,02ch,0b1h,0b3h,0b4h,0b9h,0bdh,02ch,0b1h,0b3h,0b4h,0b9h,0bah,000h	;857b   DATAケコ,アウエケス,アウエケコ
; El verbo REGISTRAR
	defw 08598h,520	;858b   520
	defb 08fh,02dh,02dh,02dh,09ch,0f7h,0edh,0deh,000h	;858f   REM---しらべ

; ===== REGISTRAR =====

registrar:
; Las cosas y el primer mensaje
	defw 085b5h,530	;8598   530
	defb 08ch,00eh,0dah,002h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,0f2h,012h,03ah,087h	;859c   RESTORE730:FORI=1TOSC-1:READPR$,BA:NEXT
	defb 050h,052h,024h,02ch,042h,041h,03ah,083h,000h	;85ac
; El cuerpo de Gen
	defw 085d2h,540	;85b5   540
	defb 08bh,053h,043h,0efh,014h,0f6h,053h,032h,0dah,050h,052h,024h,0efh,022h,0d1h,0d2h	;85b9   IFSC=3ANDS2THENPR$="ムメモ":BA=34
	defb 0d3h,022h,03ah,042h,041h,0efh,00fh,022h,000h	;85c9
; En Abashiri y en la carcel, nada
	defw 085e7h,550	;85d2   550
	defb 08bh,053h,043h,0efh,00fh,00ah,0dah,041h,0efh,0ddh,028h,00fh,080h,029h,03ah,08eh	;85d6   IFSC=10THENA=USR(128):RETURN
	defb 000h	;85e6
; En Abashiri y en la carcel, nada
	defw 085fch,560	;85e7   560
	defb 08bh,053h,043h,0efh,00fh,00dh,0dah,041h,0efh,0ddh,028h,00fh,093h,029h,03ah,08eh	;85eb   IFSC=13THENA=USR(147):RETURN
	defb 000h	;85fb
; Espera lo elegido
	defw 0860bh,570	;85fc   570
	defb 08bh,042h,041h,0f0h,0eeh,011h,0dah,00eh,08eh,008h,000h	;8600   IFBA<>0THEN2190
; Espera lo elegido
	defw 08619h,580	;860b   580
	defb 08dh,00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;860f   GOSUB2190:IFCTHENRETURN
; Espera lo elegido
	defw 08628h,590	;8619   590
	defb 08bh,053h,043h,0f0h,0eeh,013h,0dah,00eh,0b2h,002h,000h	;861d   IFSC<>2THEN690
; En el lago Kussharo
	defw 0863bh,600	;8628   600
	defb 095h,046h,089h,00eh,062h,002h,02ch,00eh,06ch,002h,02ch,00eh,09eh,002h,000h	;862c   ONFGOTO610,620,670
; El musgo
	defw 08648h,610	;863b   610
	defb 041h,0efh,0ddh,028h,014h,029h,03ah,08eh,000h	;863f   A=USR(3):RETURN
; El cartel de los marigoke, escrito encima del dibujo. Es lo que tenia Shiraki en los pulmones: lo ahogaron aqui
	defw 08674h,620	;8648   620
	defb 055h,0efh,0ddh,013h,028h,00ch,08bh,0dbh,029h,03ah,0bdh,012h,03ah,0c2h,028h,00fh	;864c   U=USR2(&HDB8B):COLOR1:PSET(44,36),15:PRINT#1,"- マリゴケ -
	defb 02ch,02ch,00fh,024h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch,022h,02dh,020h	;865c
	defb 0cfh,0d8h,0bah,0deh,0b9h,020h,02dh,000h	;866c
; El cartel de los marigoke, escrito encima del dibujo. Es lo que tenia Shiraki en los pulmones: lo ahogaron aqui
	defw 086b5h,630	;8674   630
	defb 0c2h,028h,00fh,020h,02ch,00fh,030h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch	;8678   PSET(32,48),15:PRINT#1," なみうちぎわを ちゅ":PSET(32,56),15:PRINT#1,"ういしてみましょう.ちゃ
	defb 022h,020h,0e5h,0f0h,093h,0e1h,097h,0deh,0fch,086h,020h,0e1h,08dh,022h,03ah,0c2h	;8688
	defb 028h,00fh,020h,02ch,00fh,038h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch,022h	;8698
	defb 093h,092h,09ch,0e3h,0f0h,0efh,09ch,08eh,093h,02eh,0e1h,08ch,000h	;86a8
; El cartel de los marigoke, escrito encima del dibujo. Es lo que tenia Shiraki en los pulmones: lo ahogaron aqui
	defw 08717h,640	;86b5   640
	defb 0c2h,028h,00fh,020h,02ch,00fh,040h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch	;86b9   PSET(32,64),15:PRINT#1,"いろの まるいコケ が":PSET(32,72),15:PRINT#1,"ただよっていること が":PSET(32,80),15:PRINT#1,"あります.これを マリゴ
	defb 022h,092h,0fbh,0e9h,020h,0efh,0f9h,092h,0bah,0b9h,020h,096h,0deh,022h,03ah,0c2h	;86c9
	defb 028h,00fh,020h,02ch,00fh,048h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch,022h	;86d9
	defb 0e0h,0e0h,0deh,0f6h,08fh,0e3h,092h,0f9h,09ah,0e4h,020h,096h,0deh,022h,03ah,0c2h	;86e9
	defb 028h,00fh,020h,02ch,00fh,050h,029h,02ch,00fh,00fh,03ah,091h,023h,012h,02ch,022h	;86f9
	defb 091h,0f8h,0efh,09dh,02eh,09ah,0fah,086h,020h,0cfh,0d8h,0bah,0deh,000h	;8709
; El cartel de los marigoke, escrito encima del dibujo. Es lo que tenia Shiraki en los pulmones: lo ahogaron aqui
	defw 0874dh,650	;8717   650
	defb 0c2h,028h,00fh,020h,02ch,00fh,058h,029h,03ah,091h,023h,012h,02ch,022h,0b9h,0e4h	;871b   PSET(32,88):PRINT#1,"ケと いいます.":COLOR15:A=USR(4):GOSUB 3060:U=USR2(PA)
	defb 020h,092h,092h,0efh,09dh,02eh,022h,03ah,0bdh,00fh,00fh,03ah,041h,0efh,0ddh,028h	;872b
	defb 015h,029h,03ah,08dh,020h,00eh,0f4h,00bh,03ah,055h,0efh,0ddh,013h,028h,050h,041h	;873b
	defb 029h,000h	;874b
; Ya
	defw 08753h,660	;874d   660
	defb 08eh,000h	;8751   RETURN
; La mujer del lago: a la cuarta vez, Shun se extrana de que siga ahi plantada
	defw 08766h,670	;8753   670
	defb 08bh,043h,031h,0eeh,013h,0dah,041h,0efh,0ddh,028h,017h,029h,03ah,08eh,000h	;8757   IFC1>2THENA=USR(6):RETURN
; Las tres primeras
	defw 0877bh,680	;8766   680
	defb 041h,0efh,0ddh,028h,016h,029h,03ah,043h,031h,0efh,043h,031h,0f1h,012h,03ah,08eh	;876a   A=USR(5):C1=C1+1:RETURN
	defb 000h	;877a
; Quitado
	defw 08792h,690	;877b   690
	defb 03ah,08fh,0e6h,049h,046h,053h,043h,03ch,03eh,036h,054h,048h,045h,04eh,031h,030h	;877f   'IFSC<>6THEN1040
	defb 034h,030h,000h	;878f
; El monumento, cuando la botella ya esta cogida
	defw 087d9h,700	;8792   700
	defb 08bh,054h,031h,020h,0f6h,020h,046h,0efh,012h,0dah,055h,024h,0efh,0ddh,012h,028h	;8796   IFT1 AND F=1THENU$=USR1("シュン「うみで なくなった ひとたちの いれいとうです.はなが そなえられています」"):RETURN
	defb 022h,0bch,0adh,0ddh,0a2h,093h,0f0h,0e3h,0deh,020h,0e5h,098h,0e5h,08fh,0e0h,020h	;87a6
	defb 0ebh,0e4h,0e0h,0e1h,0e9h,020h,092h,0fah,092h,0e4h,093h,0e3h,0deh,09dh,02eh,0eah	;87b6
	defb 0e5h,096h,0deh,020h,09fh,0e5h,094h,0f7h,0fah,0e3h,092h,0efh,09dh,0a3h,022h,029h	;87c6
	defb 03ah,08eh,000h	;87d6
; Al ver las flores aparece la botella
	defw 087f1h,710	;87d9   710
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,040h,029h,03ah,08bh,046h,0efh,012h,0dah,053h	;87dd   A=USR(F+64):IFF=1THENS1=1
	defb 031h,0efh,012h,000h	;87ed
; Ya
	defw 087f7h,720	;87f1   720
	defb 08eh,000h	;87f5   RETURN
; Las cosas y los mensajes
	defw 08837h,730	;87f7   730
	defb 084h,0bfh,0c1h,0c0h,02ch,030h,02ch,0cch,0cdh,0ceh,02ch,032h,031h,02ch,0bfh,0d4h	;87fb   DATAソチタ,0,フヘホ,21,ソヤ,40,ユタ,44,レヤロ,0,キン゛,74,たル,92,つて,114,,,サ,133
	defb 02ch,034h,030h,02ch,0d5h,0c0h,02ch,034h,034h,02ch,0dah,0d4h,0dbh,02ch,030h,02ch	;880b
	defb 0b7h,0ddh,0deh,02ch,037h,034h,02ch,0e0h,0d9h,02ch,039h,032h,02ch,0e2h,0e3h,02ch	;881b
	defb 031h,031h,034h,02ch,02ch,02ch,0bbh,02ch,031h,033h,033h,000h	;882b
; Las cosas y los mensajes
	defw 0884bh,740	;8837   740
	defb 084h,0e5h,0e6h,02ch,031h,033h,038h,02ch,02ch,02ch,0e5h,02ch,031h,036h,030h,000h	;883b   DATAなに,138,,,な,160
; El verbo BUSCAR
	defw 08856h,750	;884b   750
	defb 08fh,02dh,02dh,09bh,096h,0deh,000h	;884f   REM--さが

; ===== BUSCAR =====

buscar:
; Donde solo hay un mensaje
	defw 0886dh,760	;8856   760
	defb 08bh,053h,043h,0efh,014h,0f6h,053h,032h,0dah,041h,0efh,0ddh,028h,00fh,025h,029h	;885a   IFSC=3ANDS2THENA=USR(37):RETURN
	defb 03ah,08eh,000h	;886a
; Donde solo hay un mensaje
	defw 08881h,770	;886d   770
	defb 08bh,053h,043h,0efh,01ah,0dah,041h,0efh,0ddh,028h,00fh,074h,029h,03ah,08eh,000h	;8871   IFSC=9THENA=USR(116):RETURN
; Donde solo hay un mensaje
	defw 08896h,780	;8881   780
	defb 08bh,053h,043h,0efh,00fh,00dh,0dah,041h,0efh,0ddh,028h,00fh,093h,029h,03ah,08eh	;8885   IFSC=13THENA=USR(147):RETURN
	defb 000h	;8895
; En el Koropokkuri
	defw 088b4h,790	;8896   790
	defb 08bh,053h,043h,0efh,00fh,00eh,0dah,050h,052h,024h,0efh,022h,0c3h,022h,03ah,042h	;889a   IFSC=14THENPR$="テ":BA=161:GOTO2190
	defb 041h,0efh,00fh,0a1h,03ah,089h,00eh,08eh,008h,000h	;88aa
; En la tienda de la carcel: Urata, el que talla las figurillas, es uno de los condenados
	defw 088c8h,800	;88b4   800
	defb 08bh,04bh,036h,0efh,011h,0f7h,053h,043h,0f0h,00fh,00bh,0dah,00eh,03eh,003h,000h	;88b8   IFK6=0ORSC<11THEN830
; En la tienda de la carcel: Urata, el que talla las figurillas, es uno de los condenados
	defw 088e3h,810	;88c8   810
	defb 050h,052h,024h,0efh,022h,0e4h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,08eh	;88cc   PR$="と":BA=0:GOSUB2190:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;88dc
; En la tienda de la carcel: Urata, el que talla las figurillas, es uno de los condenados
	defw 0891bh,820	;88e3   820
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,093h,0f7h,0e0h,020h,0eah	;88e7   U$=USR1("シュン「うらた は なんと ここの むき・ちょうえきしゅう でした」"):K0=1:RETURN
	defb 020h,0e5h,0fdh,0e4h,020h,09ah,09ah,0e9h,020h,0f1h,097h,0a5h,0e1h,08eh,093h,094h	;88f7
	defb 097h,09ch,08dh,093h,020h,0e3h,0deh,09ch,0e0h,0a3h,022h,029h,03ah,04bh,030h,0efh	;8907
	defb 012h,03ah,08eh,000h	;8917
; Una pista cualquiera
	defw 08938h,830	;891b   830
	defb 050h,052h,024h,0efh,022h,0c2h,022h,03ah,08bh,04bh,039h,0f6h,053h,032h,0efh,011h	;891f   PR$="ツ":IFK9ANDS2=0THENPR$="ツテ
	defb 0dah,050h,052h,024h,0efh,022h,0c2h,0c3h,000h	;892f
; Una pista cualquiera
	defw 0895ch,840	;8938   840
	defb 08bh,04ch,032h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0c4h,0c5h,022h	;893c   IFL2THENPR$=PR$+"トナ":IFOFTHENPR$=PR$+"は
	defb 03ah,08bh,04fh,046h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0eah,000h	;894c
; Una pista cualquiera
	defw 0896fh,850	;895c   850
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;8960   BA=0:GOSUB2190:IFCTHENRETURN
; Una pista cualquiera
	defw 08981h,860	;896f   860
	defb 08bh,046h,0efh,012h,0dah,041h,0efh,0ddh,028h,018h,029h,03ah,08eh,000h	;8973   IFF=1THENA=USR(7):RETURN
; Gen no esta
	defw 08996h,870	;8981   870
	defb 08bh,04dh,024h,0efh,022h,0c3h,022h,0dah,041h,0efh,0ddh,028h,019h,029h,03ah,08eh	;8985   IFM$="テ"THENA=USR(8):RETURN
	defb 000h	;8995
; Gen no esta
	defw 089a6h,880	;8996   880
	defb 08bh,04dh,024h,0efh,022h,0c4h,022h,0dah,00eh,0ach,003h,000h	;899a   IFM$="ト"THEN940
; Ya habia escrito el nombre
	defw 089b6h,890	;89a6   890
	defb 08bh,04dh,024h,0efh,022h,0eah,022h,0dah,00eh,098h,003h,000h	;89aa   IFM$="は"THEN920
; UN NOMBRE ESCRITO A MANO. En la pared pone "Mura Kisuke", y hay que caer en que falta "Oku": Okumura Kisuke
	defw 089cah,900	;89b6   900
	defb 08dh,00eh,0c6h,007h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,000h	;89ba   GOSUB1990:U$=USR1("|")
; UN NOMBRE ESCRITO A MANO. En la pared pone "Mura Kisuke", y hay que caer en que falta "Oku": Okumura Kisuke
	defw 089feh,910	;89ca   910
	defb 08bh,050h,052h,024h,0f0h,0eeh,022h,095h,098h,0f1h,0f7h,022h,0f6h,050h,052h,024h	;89ce   IFPR$<>"おくむら"ANDPR$<>"おくむらきすけ"ANDPR$<>"おくむら・きすけ"THEN940
	defb 0f0h,0eeh,022h,095h,098h,0f1h,0f7h,097h,09dh,099h,022h,0f6h,050h,052h,024h,0f0h	;89de
	defb 0eeh,022h,095h,098h,0f1h,0f7h,0a5h,097h,09dh,099h,022h,0dah,00eh,0ach,003h,000h	;89ee
; Solo sirve en la ciudad de Monbetsu
	defw 08a13h,920	;89fe   920
	defb 08bh,053h,043h,0f0h,0eeh,016h,0dah,04fh,046h,0efh,012h,03ah,089h,00eh,0ach,003h	;8a02   IFSC<>5THENOF=1:GOTO940
	defb 000h	;8a12
; Vive en el tercer barrio: ya se puede ir
	defw 08a26h,930	;8a13   930
	defb 041h,0efh,0ddh,028h,00fh,02eh,029h,03ah,04bh,035h,0efh,012h,03ah,08eh,000h	;8a17   A=USR(46):K5=1:RETURN
; Por aqui no hay nadie asi
	defw 08a34h,940	;8a26   940
	defb 041h,0efh,0ddh,028h,00fh,0ach,029h,03ah,08eh,000h	;8a2a   A=USR(172):RETURN
; El verbo SONDEAR
	defw 08a3fh,950	;8a34   950
	defb 08fh,02dh,02dh,097h,097h,09ah,000h	;8a38   REM--ききこ

; ===== SONDEAR =====

sondear:
; Un mensaje por sitio
	defw 08a57h,960	;8a3f   960
	defb 08ch,00eh,0f2h,003h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,0f2h,012h,03ah,087h	;8a43   RESTORE1010:FORI=1TOSC-1:READA:NEXT
	defb 041h,03ah,083h,000h	;8a53
; En Monbetsu, uno de cuatro al azar
	defw 08a7dh,970	;8a57   970
	defb 08bh,053h,043h,0efh,016h,0dah,05ah,05ah,0efh,0ffh,085h,028h,0ffh,088h,028h,012h	;8a5b   IFSC=5THENZZ=INT(RND(1)*4)+47:A=USR(ZZ):RETURN
	defb 029h,0f3h,015h,029h,0f1h,00fh,02fh,03ah,041h,0efh,0ddh,028h,05ah,05ah,029h,03ah	;8a6b
	defb 08eh,000h	;8a7b
; En Abashiri, uno de dos
	defw 08aa4h,980	;8a7d   980
	defb 08bh,053h,043h,0efh,00fh,00ah,0dah,05ah,05ah,0efh,0ffh,085h,028h,0ffh,088h,028h	;8a81   IFSC=10THENZZ=INT(RND(1)*2)+129:A=USR(ZZ):RETURN
	defb 012h,029h,0f3h,013h,029h,0f1h,00fh,081h,03ah,041h,0efh,0ddh,028h,05ah,05ah,029h	;8a91
	defb 03ah,08eh,000h	;8aa1
; Los demas. En el mirador cuentan que una chica de pelo corto deja flores
	defw 08abah,990	;8aa4   990
	defb 041h,0efh,0ddh,028h,041h,029h,03ah,08bh,053h,043h,0efh,017h,0dah,04ch,035h,0efh	;8aa8   A=USR(A):IFSC=6THENL5=1
	defb 012h,000h	;8ab8
; Los demas. En el mirador cuentan que una chica de pelo corto deja flores
	defw 08ac0h,1000	;8aba   1000
	defb 08eh,000h	;8abe   RETURN
; Los demas. En el mirador cuentan que una chica de pelo corto deja flores
	defw 08ae9h,1010	;8ac0   1010
	defb 084h,039h,02ch,032h,034h,02ch,032h,034h,02ch,02ch,036h,038h,02ch,037h,037h,02ch	;8ac4   DATA9,24,24,,68,77,94,117,,134,,148,162
	defb 039h,034h,02ch,031h,031h,037h,02ch,02ch,031h,033h,034h,02ch,02ch,031h,034h,038h	;8ad4
	defb 02ch,031h,036h,032h,000h	;8ae4
; El verbo PREGUNTAR
	defw 08af3h,1020	;8ae9   1020
	defb 08fh,02dh,02dh,097h,099h,000h	;8aed   REM--きけ

; ===== PREGUNTAR =====

preguntar:
; Segun donde este
	defw 08b20h,1030	;8af3   1030
	defb 095h,053h,043h,089h,02ch,00eh,01ah,004h,02ch,00eh,06ah,004h,02ch,00eh,06ah,004h	;8af7   ONSCGOTO,1050,1130,1130,1140,1180,1190,1220,1260,1270
	defb 02ch,00eh,074h,004h,02ch,00eh,09ch,004h,02ch,00eh,0a6h,004h,02ch,00eh,0c4h,004h	;8b07
	defb 02ch,00eh,0ech,004h,02ch,00eh,0f6h,004h,000h	;8b17
; Segun donde este
	defw 08b37h,1040	;8b20   1040
	defb 095h,053h,043h,0f2h,00fh,00bh,089h,00eh,000h,005h,02ch,00eh,00ah,005h,02ch,00eh	;8b24   ONSC-11GOTO1280,1290,1300
	defb 014h,005h,000h	;8b34
; A la mujer del lago: por Shiraki y por las termas. Si ha reconocido la foto, recuerda que pregunto por ellas
	defw 08b4fh,1050	;8b37   1050
	defb 050h,052h,024h,0efh,022h,0c6h,022h,03ah,08bh,04bh,035h,0dah,050h,052h,024h,0efh	;8b3b   PR$="ニ":IFK5THENPR$="ニヌ
	defb 022h,0c6h,0c7h,000h	;8b4b
; A la mujer del lago: por Shiraki y por las termas. Si ha reconocido la foto, recuerda que pregunto por ellas
	defw 08b62h,1060	;8b4f   1060
	defb 08bh,04bh,031h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0b2h,000h	;8b53   IFK1THENPR$=PR$+"イ
; A la mujer del lago: por Shiraki y por las termas. Si ha reconocido la foto, recuerda que pregunto por ellas
	defw 08b75h,1070	;8b62   1070
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;8b66   BA=0:GOSUB2190:IFCTHENRETURN
; A la mujer del lago: por Shiraki y por las termas. Si ha reconocido la foto, recuerda que pregunto por ellas
	defw 08b83h,1080	;8b75   1080
	defb 08bh,046h,0f0h,0eeh,012h,0dah,00eh,056h,004h,000h	;8b79   IFF<>1THEN1110
; A la mujer del lago: por Shiraki y por las termas. Si ha reconocido la foto, recuerda que pregunto por ellas
	defw 08b9ah,1090	;8b83   1090
	defb 08bh,04ch,031h,0dah,041h,0efh,0ddh,028h,00fh,00bh,029h,03ah,04bh,031h,0efh,012h	;8b87   IFL1THENA=USR(11):K1=1:RETURN
	defb 03ah,08eh,000h	;8b97
; A la mujer del lago: por Shiraki y por las termas. Si ha reconocido la foto, recuerda que pregunto por ellas
	defw 08ba8h,1100	;8b9a   1100
	defb 041h,0efh,0ddh,028h,00fh,00ah,029h,03ah,08eh,000h	;8b9e   A=USR(10):RETURN
; A la mujer del lago: por Shiraki y por las termas. Si ha reconocido la foto, recuerda que pregunto por ellas
	defw 08bc3h,1110	;8ba8   1110
	defb 08bh,04dh,024h,0efh,022h,0b2h,022h,0dah,041h,0efh,0ddh,028h,00fh,00dh,029h,03ah	;8bac   IFM$="イ"THENA=USR(13):K2=1:RETURN
	defb 04bh,032h,0efh,012h,03ah,08eh,000h	;8bbc
; No hay a quien
	defw 08bd1h,1120	;8bc3   1120
	defb 041h,0efh,0ddh,028h,00fh,00ch,029h,03ah,08eh,000h	;8bc7   A=USR(12):RETURN
; No hay a quien
	defw 08bdfh,1130	;8bd1   1130
	defb 041h,0efh,0ddh,028h,00fh,018h,029h,03ah,08eh,000h	;8bd5   A=USR(24):RETURN
; En Monbetsu: por Masuda, Iijima, Shiraki y Okumura. Iijima habia sido periodista ahi
	defw 08bfbh,1140	;8bdf   1140
	defb 050h,052h,024h,0efh,022h,0d6h,0d7h,0c6h,022h,03ah,08bh,04bh,035h,0dah,050h,052h	;8be3   PR$="ヨラニ":IFK5THENPR$="ヨラニヌ
	defb 024h,0efh,022h,0d6h,0d7h,0c6h,0c7h,000h	;8bf3
; En Monbetsu: por Masuda, Iijima, Shiraki y Okumura. Iijima habia sido periodista ahi
	defw 08c0eh,1150	;8bfb   1150
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;8bff   BA=0:GOSUB2190:IFCTHENRETURN
; En Monbetsu: por Masuda, Iijima, Shiraki y Okumura. Iijima habia sido periodista ahi
	defw 08c24h,1160	;8c0e   1160
	defb 08bh,046h,0efh,013h,0f6h,04ch,033h,0dah,041h,0efh,0ddh,028h,00fh,037h,029h,03ah	;8c12   IFF=2ANDL3THENA=USR(55):RETURN
	defb 08eh,000h	;8c22
; En Monbetsu: por Masuda, Iijima, Shiraki y Okumura. Iijima habia sido periodista ahi
	defw 08c34h,1170	;8c24   1170
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,032h,029h,03ah,08eh,000h	;8c28   A=USR(F+50):RETURN
; En el mirador: lo de las flores
	defw 08c47h,1180	;8c34   1180
	defb 041h,0efh,0ddh,028h,00fh,045h,029h,03ah,04bh,034h,0efh,012h,03ah,08eh,000h	;8c38   A=USR(69):K4=1:RETURN
; A los pescadores: por Urata, que mato a un hombre
	defw 08c5bh,1190	;8c47   1190
	defb 08bh,04bh,038h,0efh,011h,0dah,041h,0efh,0ddh,028h,00fh,04eh,029h,03ah,08eh,000h	;8c4b   IFK8=0THENA=USR(78):RETURN
; A los pescadores: por Urata, que mato a un hombre
	defw 08c76h,1200	;8c5b   1200
	defb 050h,052h,024h,0efh,022h,0dfh,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,08eh	;8c5f   PR$="゜":BA=0:GOSUB2190:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;8c6f
; A los pescadores: por Urata, que mato a un hombre
	defw 08c89h,1210	;8c76   1210
	defb 041h,0efh,0ddh,028h,00fh,04fh,029h,03ah,04bh,036h,0efh,012h,03ah,08eh,000h	;8c7a   A=USR(79):K6=1:RETURN
; En la oficina: el naufragio del Eifuku Maru, en 1949. El patron era Nomura; el armador, Shiraki
	defw 08ca5h,1220	;8c89   1220
	defb 050h,052h,024h,0efh,022h,0d6h,0d7h,0c6h,022h,03ah,08bh,04ch,035h,0dah,050h,052h	;8c8d   PR$="ヨラニ":IFL5THENPR$="ヨラニち
	defb 024h,0efh,022h,0d6h,0d7h,0c6h,0e1h,000h	;8c9d
; En la oficina: el naufragio del Eifuku Maru, en 1949. El patron era Nomura; el armador, Shiraki
	defw 08cb8h,1230	;8ca5   1230
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;8ca9   BA=0:GOSUB2190:IFCTHENRETURN
; En la oficina: el naufragio del Eifuku Maru, en 1949. El patron era Nomura; el armador, Shiraki
	defw 08cddh,1240	;8cb8   1240
	defb 041h,0efh,0ddh,028h,00fh,05eh,0f1h,046h,029h,03ah,08bh,046h,0efh,015h,0dah,04bh	;8cbc   A=USR(94+F):IFF=4THENK3=1:GOSUB3060:A=USR(99)
	defb 033h,0efh,012h,03ah,08dh,00eh,0f4h,00bh,03ah,041h,0efh,0ddh,028h,00fh,063h,029h	;8ccc
	defb 000h	;8cdc
; Ya
	defw 08ce3h,1250	;8cdd   1250
	defb 08eh,000h	;8ce1   RETURN
; A la viuda de Okumura: se fue a pescar de noche y no volvio
	defw 08cfah,1260	;8ce3   1260
	defb 050h,052h,024h,0efh,022h,0c7h,022h,03ah,042h,041h,0efh,00fh,076h,03ah,089h,00eh	;8ce7   PR$="ヌ":BA=118:GOTO2190
	defb 08eh,008h,000h	;8cf7
; En Abashiri
	defw 08d08h,1270	;8cfa   1270
	defb 041h,0efh,0ddh,028h,00fh,083h,029h,03ah,08eh,000h	;8cfe   A=USR(131):RETURN
; En la tienda y en la carcel
	defw 08d1fh,1280	;8d08   1280
	defb 050h,052h,024h,0efh,022h,0e7h,022h,03ah,042h,041h,0efh,00fh,08ch,03ah,089h,00eh	;8d0c   PR$="ぬ":BA=140:GOTO2190
	defb 08eh,008h,000h	;8d1c
; En la tienda y en la carcel
	defw 08d39h,1290	;8d1f   1290
	defb 050h,052h,024h,0efh,022h,0d6h,0d7h,0c6h,0e7h,022h,03ah,042h,041h,0efh,00fh,095h	;8d23   PR$="ヨラニぬ":BA=149:GOTO2190
	defb 03ah,089h,00eh,08eh,008h,000h	;8d33
; En el Koropokkuri: Gen dejo una carta
	defw 08d54h,1300	;8d39   1300
	defb 050h,052h,024h,0efh,022h,0e9h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,08eh	;8d3d   PR$="の":BA=0:GOSUB2190:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;8d4d
; En el Koropokkuri: Gen dejo una carta
	defw 08d6dh,1310	;8d54   1310
	defb 08bh,04bh,037h,0efh,011h,0dah,041h,0efh,0ddh,028h,00fh,0a4h,029h,03ah,04bh,037h	;8d58   IFK7=0THENA=USR(164):K7=1:RETURN
	defb 0efh,012h,03ah,08eh,000h	;8d68
; En el Koropokkuri: Gen dejo una carta
	defw 08d7bh,1320	;8d6d   1320
	defb 041h,0efh,0ddh,028h,00fh,0a5h,029h,03ah,08eh,000h	;8d71   A=USR(165):RETURN
; El verbo COGER
	defw 08d85h,1330	;8d7b   1330
	defb 08fh,02dh,02dh,0e4h,0fah,000h	;8d7f   REM--とれ

; ===== COGER =====

coger:
; En el lago: el musgo. Si hubiera una botella...
	defw 08da2h,1340	;8d85   1340
	defb 08bh,053h,043h,0efh,013h,0dah,050h,052h,024h,0efh,022h,0c8h,022h,03ah,042h,041h	;8d89   IFSC=2THENPR$="ネ":BA=14:GOTO2190
	defb 0efh,00fh,00eh,03ah,089h,00eh,08eh,008h,000h	;8d99
; En las termas: el agua, con la botella
	defw 08dc2h,1350	;8da2   1350
	defb 08bh,053h,043h,0efh,014h,0dah,050h,052h,024h,0efh,022h,0cfh,022h,03ah,042h,041h	;8da6   IFSC=3THENPR$="マ":BA=25+T1:GOTO2190
	defb 0efh,00fh,019h,0f1h,054h,031h,03ah,089h,00eh,08eh,008h,000h	;8db6
; En la ciudad: la foto de las senoras, que muerden
	defw 08dd1h,1360	;8dc2   1360
	defb 08bh,053h,043h,0f0h,0eeh,016h,0dah,00eh,06eh,005h,000h	;8dc6   IFSC<>5THEN1390
; En la ciudad: la foto de las senoras, que muerden
	defw 08dech,1370	;8dd1   1370
	defb 050h,052h,024h,0efh,022h,0d8h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,08eh	;8dd5   PR$="リ":BA=0:GOSUB2190:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;8de5
; En la ciudad: la foto de las senoras, que muerden
	defw 08e0dh,1380	;8dec   1380
	defb 041h,0efh,0ddh,028h,00fh,038h,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch	;8df0   A=USR(56):U$=USR1("|"):A=USR(57):RETURN
	defb 022h,029h,03ah,041h,0efh,0ddh,028h,00fh,039h,029h,03ah,08eh,000h	;8e00
; En el mirador: las flores no; la botella de detras, si
	defw 08e1ch,1390	;8e0d   1390
	defb 08bh,053h,043h,0f0h,0eeh,017h,0dah,00eh,0a0h,005h,000h	;8e11   IFSC<>6THEN1440
; En el mirador: las flores no; la botella de detras, si
	defw 08e3ah,1400	;8e1c   1400
	defb 050h,052h,024h,0efh,022h,0dbh,022h,03ah,08bh,053h,031h,0f6h,054h,031h,0efh,011h	;8e20   PR$="ロ":IFS1ANDT1=0THENPR$="ロワ"
	defb 0dah,050h,052h,024h,0efh,022h,0dbh,0dch,022h,000h	;8e30
; En el mirador: las flores no; la botella de detras, si
	defw 08e4dh,1410	;8e3a   1410
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;8e3e   BA=0:GOSUB2190:IFCTHENRETURN
; En el mirador: las flores no; la botella de detras, si
	defw 08e65h,1420	;8e4d   1420
	defb 041h,0efh,0ddh,028h,00fh,045h,0f1h,046h,029h,03ah,08bh,046h,0efh,013h,0dah,054h	;8e51   A=USR(69+F):IFF=2THENT1=1
	defb 031h,0efh,012h,000h	;8e61
; Ya
	defw 08e6bh,1430	;8e65   1430
	defb 08eh,000h	;8e69   RETURN
; En la oficina: la figurilla. Con una basta
	defw 08e7ah,1440	;8e6b   1440
	defb 08bh,053h,043h,0f0h,0eeh,019h,0dah,00eh,0c8h,005h,000h	;8e6f   IFSC<>8THEN1480
; En la oficina: la figurilla. Con una basta
	defw 08e95h,1450	;8e7a   1450
	defb 050h,052h,024h,0efh,022h,0d9h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,08eh	;8e7e   PR$="ル":BA=0:GOSUB2190:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;8e8e
; En la oficina: la figurilla. Con una basta
	defw 08ea7h,1460	;8e95   1460
	defb 08bh,054h,032h,0dah,041h,0efh,0ddh,028h,00fh,066h,029h,03ah,08eh,000h	;8e99   IFT2THENA=USR(102):RETURN
; En la oficina: la figurilla. Con una basta
	defw 08ecdh,1470	;8ea7   1470
	defb 041h,0efh,0ddh,028h,00fh,064h,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch	;8eab   A=USR(100):U$=USR1("|"):A=USR(101):T2=1:RETURN
	defb 022h,029h,03ah,041h,0efh,0ddh,028h,00fh,065h,029h,03ah,054h,032h,0efh,012h,03ah	;8ebb
	defb 08eh,000h	;8ecb
; La foto del difunto Okumura, no
	defw 08eeah,1480	;8ecd   1480
	defb 08bh,053h,043h,0efh,01ah,0dah,050h,052h,024h,0efh,022h,0e3h,022h,03ah,042h,041h	;8ed1   IFSC=9THENPR$="て":BA=119:GOTO2190
	defb 0efh,00fh,077h,03ah,089h,00eh,08eh,008h,000h	;8ee1
; La carta de Gen
	defw 08f02h,1490	;8eea   1490
	defb 08bh,053h,043h,0efh,00fh,00eh,0f6h,04bh,037h,0dah,041h,0efh,0ddh,028h,00fh,0a6h	;8eee   IFSC=14ANDK7THENA=USR(166):RETURN
	defb 029h,03ah,08eh,000h	;8efe
; No hay a quien
	defw 08f10h,1500	;8f02   1500
	defb 041h,0efh,0ddh,028h,00fh,02ah,029h,03ah,08eh,000h	;8f06   A=USR(42):RETURN
; El verbo MIRAR
	defw 08f1ah,1510	;8f10   1510
	defb 08fh,02dh,02dh,0f0h,0fah,000h	;8f14   REM--みれ

; ===== MIRAR =====

mirar:
; Donde solo hay un mensaje
	defw 08f3eh,1520	;8f1a   1520
	defb 08bh,028h,053h,043h,0efh,014h,0f6h,053h,032h,029h,0f7h,053h,043h,0efh,016h,0f7h	;8f1e   IF(SC=3ANDS2)ORSC=5ORSC=12THENA=USR(38):RETURN
	defb 053h,043h,0efh,00fh,00ch,0dah,041h,0efh,0ddh,028h,00fh,026h,029h,03ah,08eh,000h	;8f2e
; En las termas: el suelo, las paredes...
	defw 08f4dh,1530	;8f3e   1530
	defb 08bh,053h,043h,0f0h,0eeh,014h,0dah,00eh,036h,006h,000h	;8f42   IFSC<>3THEN1590
; En las termas: el suelo, las paredes...
	defw 08f6ah,1540	;8f4d   1540
	defb 050h,052h,024h,0efh,022h,0cch,0cdh,0ceh,022h,03ah,042h,041h,0efh,011h,03ah,08dh	;8f51   PR$="フヘホ":BA=0:GOSUB2190:IFCTHENRETURN
	defb 00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;8f61
; En las termas: el suelo, las paredes...
	defw 08f7fh,1550	;8f6a   1550
	defb 08bh,046h,0f0h,014h,0dah,041h,0efh,0ddh,028h,046h,0f1h,00fh,014h,029h,03ah,08eh	;8f6e   IFF<3THENA=USR(F+20):RETURN
	defb 000h	;8f7e
; LA PARED: cuatro nombres garabateados, Iijima, Shiraki, Akutsu y Mura Kisuke. Akutsu es el diputado que va para ministro
	defw 08fa0h,1560	;8f7f   1560
	defb 041h,0efh,0ddh,028h,00fh,01dh,029h,03ah,043h,0efh,050h,041h,03ah,050h,041h,0efh	;8f83   A=USR(29):C=PA:PA=&HC8DC:U=USR2(PA)
	defb 00ch,0dch,0c8h,03ah,055h,0efh,0ddh,013h,028h,050h,041h,029h,000h	;8f93
; LA PARED: cuatro nombres garabateados, Iijima, Shiraki, Akutsu y Mura Kisuke. Akutsu es el diputado que va para ministro
	defw 08fb7h,1570	;8fa0   1570
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh	;8fa4   U$=USR1("|"):A=USR(30)
	defb 01eh,029h,000h	;8fb4
; LA PARED: cuatro nombres garabateados, Iijima, Shiraki, Akutsu y Mura Kisuke. Akutsu es el diputado que va para ministro
	defw 08fd5h,1580	;8fb7   1580
	defb 08dh,00eh,0f4h,00bh,03ah,050h,041h,0efh,043h,03ah,055h,0efh,0ddh,013h,028h,050h	;8fbb   GOSUB3060:PA=C:U=USR2(PA):L2=1:RETURN
	defb 041h,029h,03ah,04ch,032h,0efh,012h,03ah,08eh,000h	;8fcb
; En el puerto: el barco y los pescadores, que no quieren mirones
	defw 08fe4h,1590	;8fd5   1590
	defb 08bh,053h,043h,0f0h,0eeh,018h,0dah,00eh,05eh,006h,000h	;8fd9   IFSC<>7THEN1630
; En el puerto: el barco y los pescadores, que no quieren mirones
	defw 09001h,1600	;8fe4   1600
	defb 050h,052h,024h,0efh,022h,0b7h,0ddh,0deh,022h,03ah,042h,041h,0efh,011h,03ah,08dh	;8fe8   PR$="キン゛":BA=0:GOSUB2190:IFCTHENRETURN
	defb 00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;8ff8
; En el puerto: el barco y los pescadores, que no quieren mirones
	defw 09027h,1610	;9001   1610
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,04fh,029h,03ah,08bh,046h,0efh,014h,0dah,055h	;9005   A=USR(F+79):IFF=3THENU$=USR1("|"):A=USR(83)
	defb 024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,053h	;9015
	defb 029h,000h	;9025
; Ya
	defw 0902dh,1620	;9027   1620
	defb 08eh,000h	;902b   RETURN
; En los demas, lo mismo que registrar
	defw 0903dh,1630	;902d   1630
	defb 08bh,053h,043h,0f0h,0eeh,00fh,00eh,0dah,00eh,012h,002h,000h	;9031   IFSC<>14THEN530
; En los demas, lo mismo que registrar
	defw 09051h,1640	;903d   1640
	defb 08bh,04bh,037h,0efh,011h,0dah,041h,0efh,0ddh,028h,00fh,026h,029h,03ah,08eh,000h	;9041   IFK7=0THENA=USR(38):RETURN
; La carta: Masuda y Gen eran gemelos, y Masuda chantajeaba a Shiraki y a Akutsu
	defw 09075h,1650	;9051   1650
	defb 082h,049h,0efh,00fh,0a8h,0d9h,00fh,0aah,03ah,041h,0efh,0ddh,028h,049h,029h,03ah	;9055   FORI=168TO170:A=USR(I):GOSUB3060:NEXT:A=USR(I):RETURN
	defb 08dh,00eh,0f4h,00bh,03ah,083h,03ah,041h,0efh,0ddh,028h,049h,029h,03ah,08eh,000h	;9065
; El verbo ENSENAR
	defw 09080h,1660	;9075   1660
	defb 08fh,02dh,02dh,0f0h,0edh,0fah,000h	;9079   REM--みへれ

; ===== ENSENAR =====

ensenar:
; No hay a quien
	defw 09099h,1670	;9080   1670
	defb 08bh,053h,043h,0efh,014h,0f7h,053h,043h,0efh,015h,0dah,041h,0efh,0ddh,028h,00fh	;9084   IFSC=3ORSC=4THENA=USR(24):RETURN
	defb 018h,029h,03ah,08eh,000h	;9094
; No hay a quien
	defw 090b3h,1680	;9099   1680
	defb 08bh,053h,043h,0efh,017h,0f7h,053h,043h,0efh,00fh,00ah,0dah,041h,0efh,0ddh,028h	;909d   IFSC=6ORSC=10THENA=USR(72):RETURN
	defb 00fh,048h,029h,03ah,08eh,000h	;90ad
; Las fotos de Masuda, Iijima y Shiraki, la figurilla y la carta
	defw 090d5h,1690	;90b3   1690
	defb 050h,052h,024h,0efh,022h,0c9h,0cah,0cbh,022h,03ah,08bh,054h,032h,0f6h,053h,043h	;90b7   PR$="ノハヒ":IFT2ANDSC<>2THENPR$="ノハヒル
	defb 0f0h,0eeh,013h,0dah,050h,052h,024h,0efh,022h,0c9h,0cah,0cbh,0d9h,000h	;90c7
; Las fotos de Masuda, Iijima y Shiraki, la figurilla y la carta
	defw 090eeh,1700	;90d5   1700
	defb 08bh,04bh,037h,0f6h,053h,043h,0efh,00fh,00dh,0dah,050h,052h,024h,0efh,050h,052h	;90d9   IFK7ANDSC=13THENPR$=PR$+"ね
	defb 024h,0f1h,022h,0e8h,000h	;90e9
; Las fotos de Masuda, Iijima y Shiraki, la figurilla y la carta
	defw 09101h,1710	;90ee   1710
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,08eh,008h,03ah,08bh,043h,0dah,08eh,000h	;90f2   BA=0:GOSUB2190:IFCTHENRETURN
; Segun donde este
	defw 0912bh,1720	;9101   1720
	defb 095h,053h,043h,089h,02ch,00eh,0c2h,006h,02ch,02ch,02ch,00eh,0d6h,006h,02ch,02ch	;9105   ONSCGOTO,1730,,,1750,,1770,1790,1850,,,1860,1890
	defb 00eh,0eah,006h,02ch,00eh,0feh,006h,02ch,00eh,03ah,007h,02ch,02ch,02ch,00eh,044h	;9115
	defb 007h,02ch,00eh,062h,007h,000h	;9125
; A la mujer del lago: reconoce a Shiraki
	defw 09143h,1730	;912b   1730
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,00eh,029h,03ah,08bh,046h,0efh,014h,0dah,04ch	;912f   A=USR(F+14):IFF=3THENL1=1
	defb 031h,0efh,012h,000h	;913f
; A la mujer del lago: reconoce a Shiraki
	defw 09149h,1740	;9143   1740
	defb 08eh,000h	;9147   RETURN
; En Monbetsu: Iijima les suena
	defw 09161h,1750	;9149   1750
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,03bh,029h,03ah,08bh,046h,0efh,013h,0dah,04ch	;914d   A=USR(F+59):IFF=2THENL3=1
	defb 033h,0efh,012h,000h	;915d
; En Monbetsu: Iijima les suena
	defw 09167h,1760	;9161   1760
	defb 08eh,000h	;9165   RETURN
; A los pescadores. La figurilla con la cicatriz: eso lo ha tallado Urata
	defw 09187h,1770	;9167   1770
	defb 08bh,046h,0efh,015h,0f6h,0ffh,097h,028h,057h,0f2h,01ah,029h,0dah,041h,0efh,0ddh	;916b   IFF=4ANDPEEK(W-9)THENA=USR(88):K8=1:RETURN
	defb 028h,00fh,058h,029h,03ah,04bh,038h,0efh,012h,03ah,08eh,000h	;917b
; A los pescadores. La figurilla con la cicatriz: eso lo ha tallado Urata
	defw 09197h,1780	;9187   1780
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,053h,029h,03ah,08eh,000h	;918b   A=USR(F+83):RETURN
; En la oficina: la cicatriz es una tara; se la habran vendido en la carcel de Abashiri
	defw 091b4h,1790	;9197   1790
	defb 08bh,046h,0efh,015h,0f6h,054h,032h,0efh,013h,0dah,041h,0efh,0ddh,028h,00fh,06eh	;919b   IFF=4ANDT2=2THENA=USR(110):L6=1:RETURN
	defb 029h,03ah,04ch,036h,0efh,012h,03ah,08eh,000h	;91ab
; En la oficina: la cicatriz es una tara; se la habran vendido en la carcel de Abashiri
	defw 091cah,1800	;91b4   1800
	defb 08bh,046h,0f0h,0eeh,012h,0dah,041h,0efh,0ddh,028h,046h,0f1h,00fh,069h,029h,03ah	;91b8   IFF<>1THENA=USR(F+105):RETURN
	defb 08eh,000h	;91c8
; Y a Masuda le ha visto hace un rato. Como, si esta muerto? Hay que escribir de quien habla: Gen
	defw 09205h,1810	;91ca   1810
	defb 08bh,04bh,039h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,0e0h	;91ce   IFK9THENU$=USR1("シュン「たぶん ゲンさんも ここに きたのでしょう.でも なぜ..?"):RETURN
	defb 0ech,0deh,0fdh,020h,0b9h,0deh,0ddh,09bh,0fdh,0f3h,020h,09ah,09ah,0e6h,020h,097h	;91de
	defb 0e0h,0e9h,0e3h,0deh,09ch,08eh,093h,02eh,0e3h,0deh,0f3h,020h,0e5h,09eh,0deh,02eh	;91ee
	defb 02eh,03fh,022h,029h,03ah,08eh,000h	;91fe
; Y a Masuda le ha visto hace un rato. Como, si esta muerto? Hay que escribir de quien habla: Gen
	defw 09239h,1820	;9205   1820
	defb 04ch,035h,0efh,012h,03ah,041h,0efh,0ddh,028h,00fh,067h,029h,03ah,055h,024h,0efh	;9209   L5=1:A=USR(103):U$=USR1("|"):A=USR(104):GOSUB2000:U$=USR1("|")
	defb 0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,068h,029h,03ah	;9219
	defb 08dh,00eh,0d0h,007h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,000h	;9229
; Y a Masuda le ha visto hace un rato. Como, si esta muerto? Hay que escribir de quien habla: Gen
	defw 09259h,1830	;9239   1830
	defb 08bh,050h,052h,024h,0efh,022h,099h,0deh,0fdh,09bh,0fdh,022h,0dah,041h,0efh,0ddh	;923d   IFPR$="げんさん"THENA=USR(105):K9=1:RETURN
	defb 028h,00fh,069h,029h,03ah,04bh,039h,0efh,012h,03ah,08eh,000h	;924d
; Y a Masuda le ha visto hace un rato. Como, si esta muerto? Hay que escribir de quien habla: Gen
	defw 09267h,1840	;9259   1840
	defb 041h,0efh,0ddh,028h,00fh,06ah,029h,03ah,08eh,000h	;925d   A=USR(106):RETURN
; A la viuda
	defw 09277h,1850	;9267   1850
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,077h,029h,03ah,08eh,000h	;926b   A=USR(F+119):RETURN
; En la tienda de la carcel: las taradas salen al dia siguiente de cada asesinato en los periodicos
	defw 0928ah,1860	;9277   1860
	defb 08bh,046h,0efh,015h,0dah,041h,0efh,0ddh,028h,00fh,08fh,029h,03ah,08eh,000h	;927b   IFF=4THENA=USR(143):RETURN
; En la tienda de la carcel: las taradas salen al dia siguiente de cada asesinato en los periodicos
	defw 0929dh,1870	;928a   1870
	defb 08bh,046h,0efh,014h,0dah,041h,0efh,0ddh,028h,00fh,08eh,029h,03ah,08eh,000h	;928e   IFF=3THENA=USR(142):RETURN
; En la tienda de la carcel: las taradas salen al dia siguiente de cada asesinato en los periodicos
	defw 092adh,1880	;929d   1880
	defb 041h,0efh,0ddh,028h,00fh,08ch,0f1h,046h,029h,03ah,08eh,000h	;92a1   A=USR(140+F):RETURN
; A Urata: fotos, figurilla y carta
	defw 092c3h,1890	;92ad   1890
	defb 041h,0efh,0ddh,028h,00fh,098h,0f1h,046h,029h,03ah,08bh,046h,0f0h,0eeh,016h,0dah	;92b1   A=USR(152+F):IFF<>5THENRETURN
	defb 08eh,000h	;92c1
; Con la carta, Urata habla. Carga la escena 5, que va detras en la misma cinta
	defw 092e1h,1900	;92c3   1900
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,0bch,0b0h,0ddh,035h,086h,020h,0dbh,0b0h	;92c7   U$=USR1("|シーン5を ロードします。|")
	defb 0c4h,0deh,09ch,0efh,09dh,0a1h,07ch,022h,029h,000h	;92d7
; Con la carta, Urata habla. Carga la escena 5, que va detras en la misma cinta
	defw 092fch,1910	;92e1   1910
	defb 092h,020h,00fh,064h,02ch,00ch,07fh,0f3h,03ah,097h,0ddh,0efh,00ch,016h,0e8h,03ah	;92e5   CLEAR 100,&HF37F:DEFUSR=&HE816:A=USR(0)
	defb 041h,0efh,0ddh,028h,011h,029h,000h	;92f5
; El verbo LLAMAR
	defw 09307h,1920	;92fc   1920
	defb 08fh,02dh,02dh,0f6h,0edh,0deh,000h	;9300   REM--よべ

; ===== LLAMAR A ALGUIEN =====

llamar:
; No hay a quien
	defw 0932bh,1930	;9307   1930
	defb 08bh,028h,053h,043h,0f0h,0eeh,00fh,00bh,0f6h,053h,043h,0f0h,0eeh,00fh,00ch,029h	;930b   IF(SC<>11ANDSC<>12)ORK0=0THENA=USR(18):RETURN
	defb 0f7h,04bh,030h,0efh,011h,0dah,041h,0efh,0ddh,028h,00fh,012h,029h,03ah,08eh,000h	;931b
; A Urata no le dejan salir: se entra a la carcel
	defw 09346h,1940	;932b   1940
	defb 050h,052h,024h,0efh,022h,0e4h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,08eh	;932f   PR$="と":BA=0:GOSUB2190:IFCTHENRETURN
	defb 008h,03ah,08bh,043h,0dah,08eh,000h	;933f
; A Urata no le dejan salir: se entra a la carcel
	defw 0935ah,1950	;9346   1950
	defb 041h,0efh,0ddh,028h,00fh,087h,029h,03ah,04dh,056h,0efh,00fh,00dh,03ah,08eh,000h	;934a   A=USR(135):MV=13:RETURN
; El verbo TELEFONEAR
	defw 09365h,1960	;935a   1960
	defb 08fh,02dh,02dh,054h,045h,04ch,000h	;935e   REM--TEL

telefonear:
; No hace falta
	defw 09373h,1970	;9365   1970
	defb 041h,0efh,0ddh,028h,00fh,013h,029h,03ah,08eh,000h	;9369   A=USR(19):RETURN

; ===== ESCRIBIR UN NOMBRE =====
; El nombre, en hiragana
	defw 09384h,1980	;9373   1980
	defb 08fh,02dh,02dh,02dh,04bh,045h,059h,049h,04eh,050h,055h,054h,000h	;9377   REM---KEYINPUT

pregunta_a_quien:
; A quien?
	defw 09396h,1990	;9384   1990
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0e0h,0deh,0fah,086h,022h,029h,000h	;9388   U$=USR1("だれを")

escribe_un_nombre:
; Letra a letra, desde DC00h
	defw 093c6h,2000	;9396   2000
	defb 055h,024h,0efh,0ddh,012h,028h,022h,02eh,02eh,02eh,03fh,020h,028h,0ebh,0f7h,096h	;939a   U$=USR1("...? (ひらがなで いれてね)|]"):A=&HDC00:PR$=""
	defb 0deh,0e5h,0e3h,0deh,020h,092h,0fah,0e3h,0e8h,029h,07ch,05dh,022h,029h,03ah,041h	;93aa
	defb 0efh,00ch,000h,0dch,03ah,050h,052h,024h,0efh,022h,022h,000h	;93ba
; Donde va el cursor
	defw 093e4h,2010	;93c6   2010
	defb 043h,058h,0efh,0ffh,097h,028h,00ch,0b7h,0fch,029h,0f4h,019h,03ah,043h,059h,0efh	;93ca   CX=PEEK(&HFCB7)/8:CY=PEEK(&HFCB9)/8
	defb 0ffh,097h,028h,00ch,0b9h,0fch,029h,0f4h,019h,000h	;93da
; Olvida las teclas de antes
	defw 093f0h,2020	;93e4   2020
	defb 055h,0efh,0ddh,014h,028h,011h,029h,000h	;93e8   U=USR3(0)
; Hasta INTRO
	defw 093feh,2030	;93f0   2030
	defb 08dh,00eh,002h,008h,03ah,08bh,046h,0dah,08eh,000h	;93f4   GOSUB2050:IFFTHENRETURN
; Hasta INTRO
	defw 09407h,2040	;93fe   2040
	defb 089h,00eh,0eeh,007h,000h	;9402   GOTO2030

una_letra_mas:
; Mira el teclado
	defw 09414h,2050	;9407   2050
	defb 046h,0efh,011h,03ah,054h,04dh,0efh,011h,000h	;940b   F=0:TM=0
; Mira el teclado
	defw 09428h,2060	;9414   2060
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,022h,0dah,00eh,03eh,008h,000h	;9418   I$=INKEY$:IFI$=""THEN2110
; INTRO acaba; la de borrar, borra
	defw 0943bh,2070	;9428   2070
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,0dah,00eh,070h,008h,000h	;942c   IFI$=CHR$(13)THEN2160
; INTRO acaba; la de borrar, borra
	defw 0945dh,2080	;943b   2080
	defb 08bh,049h,024h,0efh,0ffh,096h,028h,00fh,01dh,029h,0f7h,049h,024h,0efh,0ffh,096h	;943f   IFI$=CHR$(29)ORI$=CHR$(8)THENGOSUB2130:GOTO2060
	defb 028h,019h,029h,0dah,08dh,00eh,052h,008h,03ah,089h,00eh,00ch,008h,000h	;944f
; Solo valen las letras japonesas
	defw 09470h,2090	;945d   2090
	defb 08bh,049h,024h,0f0h,0ffh,096h,028h,00fh,086h,029h,0dah,00eh,03eh,008h,000h	;9461   IFI$<CHR$(134)THEN2110
; Nueve como mucho
	defw 094afh,2100	;9470   2100
	defb 08bh,041h,0f0h,00ch,009h,0dch,0dah,055h,024h,0efh,0ddh,012h,028h,022h,05fh,022h	;9474   IFA<&HDC09THENU$=USR1("_"+CHR$(CX)+CHR$(CY)+I$):POKEA,ASC(I$):A=A+1:CX=CX+1
	defb 0f1h,0ffh,096h,028h,043h,058h,029h,0f1h,0ffh,096h,028h,043h,059h,029h,0f1h,049h	;9484
	defb 024h,029h,03ah,098h,041h,02ch,0ffh,095h,028h,049h,024h,029h,03ah,041h,0efh,041h	;9494
	defb 0f1h,012h,03ah,043h,058h,0efh,043h,058h,0f1h,012h,000h	;94a4
; Ocho vueltas sin nada, y sale
	defw 094c5h,2110	;94af   2110
	defb 054h,04dh,0efh,054h,04dh,0f1h,012h,03ah,08bh,054h,04dh,0f0h,019h,0dah,00eh,00ch	;94b3   TM=TM+1:IFTM<8THEN2060
	defb 008h,000h	;94c3
; Ocho vueltas sin nada, y sale
	defw 094cbh,2120	;94c5   2120
	defb 08eh,000h	;94c9   RETURN

borra_una_letra:
; Una columna atras, y tapa la letra
	defw 094dbh,2130	;94cb   2130
	defb 08bh,020h,041h,0efh,00ch,000h,0dch,020h,0dah,020h,08eh,000h	;94cf   IF A=&HDC00 THEN RETURN
; Una columna atras, y tapa la letra
	defw 094e7h,2140	;94db   2140
	defb 043h,058h,0efh,043h,058h,0f2h,012h,000h	;94df   CX=CX-1
; Una columna atras, y tapa la letra
	defw 09525h,2150	;94e7   2150
	defb 0afh,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,0dch,028h,018h	;94eb   LINE(CX*8,CY*8)-STEP(7,7),1,BF:U$=USR1("_"+CHR$(CX)+CHR$(CY)):A=A-1:RETURN
	defb 02ch,018h,029h,02ch,012h,02ch,042h,046h,03ah,055h,024h,0efh,0ddh,012h,028h,022h	;94fb
	defb 05fh,022h,0f1h,0ffh,096h,028h,043h,058h,029h,0f1h,0ffh,096h,028h,043h,059h,029h	;950b
	defb 029h,03ah,041h,0efh,041h,0f2h,012h,03ah,08eh,000h	;951b
; Lo junta todo en PR$
	defw 09534h,2160	;9525   2160
	defb 098h,041h,02ch,011h,03ah,041h,0efh,00ch,000h,0dch,000h	;9529   POKEA,0:A=&HDC00
; Lo junta todo en PR$
	defw 0955fh,2170	;9534   2170
	defb 08bh,0ffh,097h,028h,041h,029h,0f0h,0eeh,011h,0dah,050h,052h,024h,0efh,050h,052h	;9538   IFPEEK(A)<>0THENPR$=PR$+CHR$(PEEK(A)):A=A+1:GOTO2170
	defb 024h,0f1h,0ffh,096h,028h,0ffh,097h,028h,041h,029h,029h,03ah,041h,0efh,041h,0f1h	;9548
	defb 012h,03ah,089h,00eh,07ah,008h,000h	;9558
; Lo junta todo en PR$
	defw 09569h,2180	;955f   2180
	defb 046h,0efh,012h,03ah,08eh,000h	;9563   F=1:RETURN

; ===== LO ELEGIDO EN EL MENU =====

elige_y_contesta:
; Saca el menu, y el mensaje que toca
	defw 09577h,2190	;9569   2190
	defb 08dh,00eh,092h,009h,03ah,08bh,043h,0dah,08eh,000h	;956d   GOSUB2450:IFCTHENRETURN
; Saca el menu, y el mensaje que toca
	defw 0958ah,2200	;9577   2200
	defb 04dh,024h,0efh,0ffh,083h,028h,050h,052h,024h,02ch,046h,02ch,012h,029h,000h	;957b   M$=MID$(PR$,F,1)
; Saca el menu, y el mensaje que toca
	defw 09596h,2210	;958a   2210
	defb 08bh,042h,041h,0efh,011h,0dah,08eh,000h	;958e   IFBA=0THENRETURN
; Saca el menu, y el mensaje que toca
	defw 095a8h,2220	;9596   2220
	defb 041h,0efh,0ddh,028h,042h,041h,0f2h,012h,0f1h,046h,029h,03ah,08eh,000h	;959a   A=USR(BA-1+F):RETURN

que_verbos_valen:
; En el coche, solo IR
	defw 095c0h,2230	;95a8   2230
	defb 08bh,053h,043h,0efh,012h,0dah,056h,0efh,012h,03ah,056h,053h,028h,012h,029h,0efh	;95ac   IFSC=1THENV=1:VS(1)=1:RETURN
	defb 012h,03ah,08eh,000h	;95bc
; Todos, menos los que no pegan en cada sitio
	defw 095d0h,2240	;95c0   2240
	defb 056h,0efh,011h,03ah,082h,049h,0efh,012h,0d9h,00fh,00ah,000h	;95c4   V=0:FORI=1TO10
; Todos, menos los que no pegan en cada sitio
	defw 095e2h,2250	;95d0   2250
	defb 08bh,049h,0efh,014h,0f6h,053h,043h,0efh,017h,0dah,00eh,024h,009h,000h	;95d4   IFI=3ANDSC=6THEN2340
; Todos, menos los que no pegan en cada sitio
	defw 095f5h,2260	;95e2   2260
	defb 08bh,049h,0efh,015h,0f6h,053h,043h,0efh,00fh,00ch,0dah,00eh,024h,009h,000h	;95e6   IFI=4ANDSC=12THEN2340
; Todos, menos los que no pegan en cada sitio
	defw 09608h,2270	;95f5   2270
	defb 08bh,049h,0efh,016h,0f6h,053h,043h,0efh,00fh,00bh,0dah,00eh,024h,009h,000h	;95f9   IFI=5ANDSC=11THEN2340
; Todos, menos los que no pegan en cada sitio
	defw 0962bh,2280	;9608   2280
	defb 08bh,049h,0efh,017h,020h,0f6h,028h,053h,043h,0efh,018h,020h,0f7h,028h,053h,043h	;960c   IFI=6 AND(SC=7 OR(SC>9ANDSC<14))THEN2340
	defb 0eeh,01ah,0f6h,053h,043h,0f0h,00fh,00eh,029h,029h,0dah,00eh,024h,009h,000h	;961c
; Todos, menos los que no pegan en cada sitio
	defw 0964dh,2290	;962b   2290
	defb 08bh,049h,0efh,018h,020h,0f6h,028h,053h,043h,0efh,00fh,00ah,0f7h,053h,043h,0efh	;962f   IFI=7 AND(SC=10ORSC=11ORSC=13)THEN2340
	defb 00fh,00bh,0f7h,053h,043h,0efh,00fh,00dh,029h,0dah,00eh,024h,009h,000h	;963f
; Todos, menos los que no pegan en cada sitio
	defw 09669h,2300	;964d   2300
	defb 08bh,049h,0efh,019h,020h,0f6h,028h,053h,043h,0efh,00fh,00bh,0f7h,053h,043h,0efh	;9651   IFI=8 AND(SC=11ORSC=14)THEN2340
	defb 00fh,00eh,029h,0dah,00eh,024h,009h,000h	;9661
; Todos, menos los que no pegan en cada sitio
	defw 0967ch,2310	;9669   2310
	defb 08bh,049h,0efh,01ah,0f6h,053h,043h,0eeh,00fh,00ch,0dah,00eh,024h,009h,000h	;966d   IFI=9ANDSC>12THEN2340
; Todos, menos los que no pegan en cada sitio
	defw 09690h,2320	;967c   2320
	defb 08bh,049h,0efh,00fh,00ah,0f6h,053h,043h,0eeh,00fh,00ah,0dah,00eh,024h,009h,000h	;9680   IFI=10ANDSC>10THEN2340
; Todos, menos los que no pegan en cada sitio
	defw 096a2h,2330	;9690   2330
	defb 056h,0efh,056h,0f1h,012h,03ah,056h,053h,028h,056h,029h,0efh,049h,000h	;9694   V=V+1:VS(V)=I
; Todos, menos los que no pegan en cada sitio
	defw 096aah,2340	;96a2   2340
	defb 083h,03ah,08eh,000h	;96a6   NEXT:RETURN

; ===== LOS MENUS Y EL TECLADO =====

menu_de_verbos:
; Un numero y la cosa en cada linea
	defw 096b9h,2350	;96aa   2350
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;96ae   U$=USR1("`")
; Un numero y el verbo en cada linea
	defw 096c4h,2360	;96b9   2360
	defb 082h,049h,0efh,012h,0d9h,056h,000h	;96bd   FORI=1TOV
; Un numero y la cosa en cada linea
	defw 096e7h,2370	;96c4   2370
	defb 08bh,04ah,0efh,011h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h	;96c8   IFJ=0THENPRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;96d8
; Un numero y el verbo en cada linea
	defw 09707h,2380	;96e7   2380
	defb 0c3h,028h,00fh,0a0h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;96eb   PRESET(160,I*8):PRINT#1,":";V$(VS(I))
	defb 022h,03bh,056h,024h,028h,056h,053h,028h,049h,029h,029h,000h	;96fb
; Un numero y la cosa en cada linea
	defw 0970dh,2390	;9707   2390
	defb 083h,000h	;970b   NEXT
; Con el mando, un asterisco en la primera
	defw 09729h,2400	;970d   2400
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;9711   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;9721
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 09732h,2410	;9729   2410
	defb 053h,057h,0efh,012h,000h	;972d   SW=1
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 09740h,2420	;9732   2420
	defb 08bh,056h,0efh,00fh,00ah,0dah,00eh,088h,009h,000h	;9736   IFV=10THEN2440
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 09758h,2430	;9740   2430
	defb 082h,049h,0efh,056h,0f1h,012h,0d9h,00fh,00ah,03ah,056h,053h,028h,049h,029h,0efh	;9744   FORI=V+1TO10:VS(I)=0:NEXT
	defb 011h,03ah,083h,000h	;9754
; Ya
	defw 0975eh,2440	;9758   2440
	defb 08eh,000h	;975c   RETURN

menu_de_cosas:
; Cuantas hay
	defw 09789h,2450	;975e   2450
	defb 04fh,0efh,0ffh,092h,028h,050h,052h,024h,029h,03ah,082h,049h,0efh,012h,0d9h,00fh	;9762   O=LEN(PR$):FORI=1TO10:OS(I)=0:NEXT:IFO>10THENO=10
	defb 00ah,03ah,04fh,053h,028h,049h,029h,0efh,011h,03ah,083h,03ah,08bh,04fh,0eeh,00fh	;9772
	defb 00ah,0dah,04fh,0efh,00fh,00ah,000h	;9782
; De cada letra, que cosa es
	defw 097afh,2460	;9789   2460
	defb 082h,049h,0efh,012h,0d9h,04fh,03ah,04fh,053h,028h,049h,029h,0efh,0ffh,095h,028h	;978d   FORI=1TOO:OS(I)=ASC(MID$(PR$,I,1))-176:NEXT
	defb 0ffh,083h,028h,050h,052h,024h,02ch,049h,02ch,012h,029h,029h,0f2h,00fh,0b0h,03ah	;979d
	defb 083h,000h	;97ad
; Un numero y la cosa en cada linea
	defw 097beh,2470	;97af   2470
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;97b3   U$=USR1("`")
; Un numero y la cosa en cada linea
	defw 097c9h,2480	;97be   2480
	defb 082h,049h,0efh,012h,0d9h,04fh,000h	;97c2   FORI=1TOO
; Un numero y la cosa en cada linea
	defw 097eeh,2490	;97c9   2490
	defb 08bh,020h,04ah,0efh,011h,020h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h	;97cd   IF J=0 THENPRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 03ah,091h,023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h	;97dd
	defb 000h	;97ed
; El nombre de la cosa
	defw 0980eh,2500	;97ee   2500
	defb 0c3h,028h,00fh,0a0h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;97f2   PRESET(160,I*8):PRINT#1,":";O$(OS(I))
	defb 022h,03bh,04fh,024h,028h,04fh,053h,028h,049h,029h,029h,000h	;9802
; Un numero y la cosa en cada linea
	defw 09814h,2510	;980e   2510
	defb 083h,000h	;9812   NEXT
; Con el mando, un asterisco en la primera
	defw 09830h,2520	;9814   2520
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;9818   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;9828
; SW a 0: es el menu de cosas
	defw 09839h,2530	;9830   2530
	defb 053h,057h,0efh,011h,000h	;9834   SW=0
; Adonde? A quien? Que?
	defw 09858h,2540	;9839   2540
	defb 08bh,056h,043h,0efh,012h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0e4h,0deh,09ah	;983d   IFVC=1THENU$=USR1("どこに? "):GOTO2570
	defb 0e6h,03fh,020h,022h,029h,03ah,089h,00eh,00ah,00ah,000h	;984d
; Adonde? A quien? Que?
	defw 09877h,2550	;9858   2550
	defb 08bh,056h,043h,0efh,01ah,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0e0h,0deh,0fah	;985c   IFVC=9THENU$=USR1("だれを? "):GOTO2570
	defb 086h,03fh,020h,022h,029h,03ah,089h,00eh,00ah,00ah,000h	;986c
; Adonde? A quien? Que?
	defw 0988ah,2560	;9877   2560
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0e5h,0e6h,086h,03fh,020h,022h,029h,000h	;987b   U$=USR1("なにを? ")

espera_respuesta:
; Olvida las teclas de antes
	defw 09896h,2570	;988a   2570
	defb 055h,0efh,0ddh,014h,028h,011h,029h,000h	;988e   U=USR3(0)
; Nada elegido todavia
	defw 098aeh,2580	;9896   2580
	defb 046h,0efh,011h,03ah,043h,0efh,011h,03ah,08dh,00eh,028h,00ah,03ah,08bh,046h,0f1h	;989a   F=0:C=0:GOSUB2600:IFF+CTHENRETURN
	defb 043h,0dah,08eh,000h	;98aa
; Nada elegido todavia
	defw 098b7h,2590	;98ae   2590
	defb 089h,00eh,014h,00ah,000h	;98b2   GOTO2580

mira_teclado_y_mando:
; Con J se pasa al mando
	defw 098c2h,2600	;98b7   2600
	defb 08bh,04ah,0dah,00eh,0c8h,00ah,000h	;98bb   IFJTHEN2760
; Mira el teclado
	defw 098cbh,2610	;98c2   2610
	defb 054h,04dh,0efh,011h,000h	;98c6   TM=0
; Mira el teclado
	defw 098dfh,2620	;98cb   2620
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,022h,0dah,00eh,0a0h,00ah,000h	;98cf   I$=INKEY$:IFI$=""THEN2720
; J: a partir de ahora, con el mando
	defw 098fbh,2630	;98df   2630
	defb 08bh,049h,024h,0efh,022h,04ah,022h,0f7h,049h,024h,0efh,022h,06ah,022h,0dah,04ah	;98e3   IFI$="J"ORI$="j"THENJ=1:GOTO2740
	defb 0efh,012h,03ah,089h,00eh,0b4h,00ah,000h	;98f3
; C: se arrepiente
	defw 0991fh,2640	;98fb   2640
	defb 08bh,049h,024h,0efh,022h,063h,022h,0f7h,049h,024h,0efh,022h,043h,022h,0dah,043h	;98ff   IFI$="c"ORI$="C"THENC=1:U$=USR1("|"):RETURN
	defb 0efh,012h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08eh,000h	;990f
; Solo valen las cifras; el 0 es el diez
	defw 09936h,2650	;991f   2650
	defb 08bh,049h,024h,0f0h,022h,030h,022h,0f7h,049h,024h,0eeh,022h,039h,022h,0dah,00eh	;9923   IFI$<"0"ORI$>"9"THEN2620
	defb 03ch,00ah,000h	;9933
; El 0 es el diez. Verbos o cosas
	defw 0994ah,2660	;9936   2660
	defb 08bh,049h,024h,0efh,022h,030h,022h,0dah,049h,024h,0efh,022h,031h,030h,022h,000h	;993a   IFI$="0"THENI$="10"
; El 0 es el diez. Verbos o cosas
	defw 09956h,2670	;994a   2670
	defb 08bh,053h,057h,0dah,00eh,08ch,00ah,000h	;994e   IFSWTHEN2700
; La cosa elegida, y la escribe
	defw 09970h,2680	;9956   2680
	defb 046h,0efh,04fh,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;995a   F=OS(VAL(I$)):IFF=0THEN2720
	defb 011h,0dah,00eh,0a0h,00ah,000h	;996a
; La cosa elegida, y la escribe
	defw 09990h,2690	;9970   2690
	defb 055h,024h,0efh,0ddh,012h,028h,04fh,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;9974   U$=USR1(O$(F)+"|"):F=VAL(I$):RETURN
	defb 03ah,046h,0efh,0ffh,094h,028h,049h,024h,029h,03ah,08eh,000h	;9984
; El verbo elegido, y lo escribe
	defw 099aah,2700	;9990   2700
	defb 046h,0efh,056h,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;9994   F=VS(VAL(I$)):IFF=0THEN2720
	defb 011h,0dah,00eh,0a0h,00ah,000h	;99a4
; El verbo elegido, y lo escribe
	defw 099c4h,2710	;99aa   2710
	defb 055h,024h,0efh,0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;99ae   U$=USR1(V$(F)+"|"):GOTO2730
	defb 03ah,089h,00eh,0aah,00ah,000h	;99be
; Ocho vueltas sin nada, y sale
	defw 099dah,2720	;99c4   2720
	defb 054h,04dh,0efh,054h,04dh,0f1h,012h,03ah,08bh,054h,04dh,0f0h,019h,0dah,00eh,03ch	;99c8   TM=TM+1:IFTM<8THEN2620
	defb 00ah,000h	;99d8
; Ya
	defw 099e0h,2730	;99da   2730
	defb 08eh,000h	;99de   RETURN
; Otra vez con los numeros
	defw 099f9h,2740	;99e0   2740
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;99e4   LINE(152,0)-(159,119),1,BF
	defb 012h,02ch,042h,046h,000h	;99f4
; El asterisco en el primero
	defw 09a11h,2750	;99f9   2750
	defb 053h,04ch,0efh,012h,03ah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h	;99fd   SL=1:PRESET(152,8):PRINT#1,"*
	defb 02ch,022h,02ah,000h	;9a0d
; El asterisco en el primero
	defw 09a19h,2760	;9a11   2760
	defb 049h,0efh,011h,000h	;9a15   I=0
; La palanca y el boton del mando 1
	defw 09a2dh,2770	;9a19   2770
	defb 053h,0efh,0ffh,0a2h,028h,012h,029h,03ah,054h,0efh,0ffh,0a3h,028h,012h,029h,000h	;9a1d   S=STICK(1):T=STRIG(1)
; J: otra vez con el teclado
	defw 09a49h,2780	;9a2d   2780
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,04ah,022h,0f7h,049h,024h,0efh	;9a31   I$=INKEY$:IFI$="J"ORI$="j"THEN3000
	defb 022h,06ah,022h,0dah,00eh,0b8h,00bh,000h	;9a41
; C o el segundo boton: se arrepiente
	defw 09a74h,2790	;9a49   2790
	defb 08bh,049h,024h,0efh,022h,063h,022h,0f7h,049h,024h,0efh,022h,043h,022h,0f7h,020h	;9a4d   IFI$="c"ORI$="C"OR STRIG(3)THENC=1:U$=USR1("|"):RETURN
	defb 0ffh,0a3h,028h,014h,029h,0dah,043h,0efh,012h,03ah,055h,024h,0efh,0ddh,012h,028h	;9a5d
	defb 022h,07ch,022h,029h,03ah,08eh,000h	;9a6d
; Nada, o solo la palanca
	defw 09a83h,2800	;9a74   2800
	defb 08bh,053h,0f1h,054h,0efh,011h,0dah,00eh,0a4h,00bh,000h	;9a78   IFS+T=0THEN2980
; Nada, o solo la palanca
	defw 09a90h,2810	;9a83   2810
	defb 08bh,054h,0efh,011h,0dah,00eh,018h,00bh,000h	;9a87   IFT=0THEN2840
; El boton: el que tiene el asterisco
	defw 09ab4h,2820	;9a90   2820
	defb 08bh,053h,057h,0dah,046h,0efh,056h,053h,028h,053h,04ch,029h,03ah,055h,024h,0efh	;9a94   IFSWTHENF=VS(SL):U$=USR1(V$(F)+"|"):RETURN
	defb 0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,08eh,000h	;9aa4
; La cosa que tiene el asterisco
	defw 09ae2h,2830	;9ab4   2830
	defb 046h,0efh,04fh,053h,028h,053h,04ch,029h,03ah,055h,024h,0efh,0ddh,012h,028h,04fh	;9ab8   F=OS(SL):U$=USR1(O$(F)+"|"):F=SL:I$=STR$(F):RETURN
	defb 024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,046h,0efh,053h,04ch,03ah,049h	;9ac8
	defb 024h,0efh,0ffh,093h,028h,046h,029h,03ah,08eh,000h	;9ad8
; La barra o el boton
	defw 09aeah,2840	;9ae2   2840
	defb 03ah,08fh,0e6h,000h	;9ae6   '
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09af8h,2850	;9aea   2850
	defb 08bh,053h,0f0h,0eeh,012h,0dah,00eh,05eh,00bh,000h	;9aee   IFS<>1THEN2910
; Hacia abajo, lo mismo
	defw 09b11h,2860	;9af8   2860
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;9afc   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;9b0c
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09b1dh,2870	;9b11   2870
	defb 053h,04ch,0efh,053h,04ch,0f2h,012h,000h	;9b15   SL=SL-1
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09b2fh,2880	;9b1d   2880
	defb 08bh,053h,04ch,0f0h,012h,0f6h,053h,057h,0dah,053h,04ch,0efh,056h,000h	;9b21   IFSL<1ANDSWTHENSL=V
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09b43h,2890	;9b2f   2890
	defb 08bh,053h,04ch,0f0h,012h,0f6h,053h,057h,0efh,011h,0dah,053h,04ch,0efh,04fh,000h	;9b33   IFSL<1ANDSW=0THENSL=O
; Hacia abajo, lo mismo
	defw 09b5dh,2900	;9b43   2900
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;9b47   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;9b57
; Hacia abajo, lo mismo
	defw 09b6bh,2910	;9b5d   2910
	defb 08bh,053h,0f0h,0eeh,016h,0dah,00eh,09ah,00bh,000h	;9b61   IFS<>5THEN2970
; Hacia abajo, lo mismo
	defw 09b84h,2920	;9b6b   2920
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;9b6f   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;9b7f
; Hacia abajo, lo mismo
	defw 09b90h,2930	;9b84   2930
	defb 053h,04ch,0efh,053h,04ch,0f1h,012h,000h	;9b88   SL=SL+1
; Hacia abajo, lo mismo
	defw 09ba2h,2940	;9b90   2940
	defb 08bh,053h,04ch,0eeh,056h,0f6h,053h,057h,0dah,053h,04ch,0efh,012h,000h	;9b94   IFSL>VANDSWTHENSL=1
; Hacia abajo, lo mismo
	defw 09bb6h,2950	;9ba2   2950
	defb 08bh,053h,04ch,0eeh,04fh,0f6h,053h,057h,0efh,011h,0dah,053h,04ch,0efh,012h,000h	;9ba6   IFSL>OANDSW=0THENSL=1
; Hacia abajo, lo mismo
	defw 09bd0h,2960	;9bb6   2960
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;9bba   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;9bca
; La barra o el boton
	defw 09bd8h,2970	;9bd0   2970
	defb 03ah,08fh,0e6h,000h	;9bd4   '
; Cinco vueltas, y sale
	defw 09bebh,2980	;9bd8   2980
	defb 049h,0efh,049h,0f1h,012h,03ah,08bh,049h,0f0h,016h,0dah,00eh,0d2h,00ah,000h	;9bdc   I=I+1:IFI<5THEN2770
; Ya
	defw 09bf1h,2990	;9beb   2990
	defb 08eh,000h	;9bef   RETURN
; La barra o el boton
	defw 09bf9h,3000	;9bf1   3000
	defb 03ah,08fh,0e6h,000h	;9bf5   '
; Otra vez con los numeros
	defw 09c12h,3010	;9bf9   3010
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;9bfd   LINE(152,0)-(159,119),1,BF
	defb 012h,02ch,042h,046h,000h	;9c0d
; Otra vez con los numeros
	defw 09c27h,3020	;9c12   3020
	defb 058h,0efh,04fh,03ah,08bh,053h,057h,0dah,058h,0efh,056h,03ah,089h,00eh,0d6h,00bh	;9c16   X=O:IFSWTHENX=V:GOTO3030
	defb 000h	;9c26
; Otra vez con los numeros
	defw 09c32h,3030	;9c27   3030
	defb 082h,049h,0efh,012h,0d9h,058h,000h	;9c2b   FORI=1TOX
; Otra vez con los numeros
	defw 09c50h,3040	;9c32   3040
	defb 0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,0ffh,082h	;9c36   PRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;9c46
; Otra vez con los numeros
	defw 09c5fh,3050	;9c50   3050
	defb 083h,03ah,04ah,0efh,011h,03ah,089h,00eh,028h,00ah,000h	;9c54   NEXT:J=0:GOTO2600

espera_el_boton:
; El letrero de apretar la barra
	defw 09c7ah,3060	;9c5f   3060
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,05bh,050h,055h,053h,048h,020h,053h,050h	;9c63   U$=USR1("|[PUSH SPACE]")
	defb 041h,043h,045h,05dh,022h,029h,000h	;9c73
; La barra o el boton
	defw 09c95h,3070	;9c7a   3070
	defb 053h,0efh,0ffh,0a3h,028h,011h,029h,0f1h,0ffh,0a3h,028h,012h,029h,03ah,08bh,053h	;9c7e   S=STRIG(0)+STRIG(1):IFS=0THEN3070
	defb 0efh,011h,0dah,00eh,0feh,00bh,000h	;9c8e
; La barra o el boton
	defw 09ca6h,3080	;9c95   3080
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08eh,000h	;9c99   U$=USR1("|"):RETURN
; Los catorce sitios
	defw 09ce5h,3090	;9ca6   3090
	defb 084h,098h,08fh,09ch,08ch,0fbh,09ah,02ch,0fch,09ah,0deh,0e4h,095h,0fdh,09eh,0fdh	;9caa   DATAくっしゃろこ,わごとおんせん,ましゅうこ,もんべつの まち,てんぼうだい,もんべつこう,かんりじむしょ
	defb 02ch,0efh,09ch,08dh,093h,09ah,02ch,0f3h,0fdh,0edh,0deh,0e2h,0e9h,020h,0efh,0e1h	;9cba
	defb 02ch,0e3h,0fdh,0eeh,0deh,093h,0e0h,0deh,092h,02ch,0f3h,0fdh,0edh,0deh,0e2h,09ah	;9cca
	defb 093h,02ch,096h,0fdh,0f8h,09ch,0deh,0f1h,09ch,08eh,000h	;9cda
; Los catorce sitios
	defw 09d21h,3100	;9ce5   3100
	defb 084h,095h,098h,0f1h,0f7h,0e9h,020h,092h,094h,02ch,091h,0eah,0deh,09ch,0f8h,02ch	;9ce9   DATAおくむらの いえ,あばしり,あばしりけいむしょ,そくばいしょ,けいむしょない,あかんこ,コロポックリ
	defb 091h,0eah,0deh,09ch,0f8h,099h,092h,0f1h,09ch,08eh,02ch,09fh,098h,0eah,0deh,092h	;9cf9
	defb 09ch,08eh,02ch,099h,092h,0f1h,09ch,08eh,0e5h,092h,02ch,091h,096h,0fdh,09ah,02ch	;9d09
	defb 0bah,0dbh,0ceh,0dfh,0afh,0b8h,0d8h,000h	;9d19
; Y los nombres de las demas cosas
	defw 09d66h,3110	;9d21   3110
	defb 084h,0f0h,09dh,0deh,093h,0f0h,02ch,0b5h,0cah,0deh,0bbh,0ddh,02ch,096h,0fdh,0eah	;9d25   DATAみずうみ,オバサン,かんばん,てがかりになるもの,ゲンさん,むらきすけ,そのたの ひと,しらきのこと,おくむらのこと
	defb 0deh,0fdh,02ch,0e3h,096h,0deh,096h,0f8h,0e6h,0e5h,0f9h,0f3h,0e9h,02ch,0b9h,0deh	;9d35
	defb 0ddh,09bh,0fdh,02ch,0f1h,0f7h,097h,09dh,099h,02ch,09fh,0e9h,0e0h,0e9h,020h,0ebh	;9d45
	defb 0e4h,02ch,09ch,0f7h,097h,0e9h,09ah,0e4h,02ch,095h,098h,0f1h,0f7h,0e9h,09ah,0e4h	;9d55
	defb 000h	;9d65
; Y los nombres de las demas cosas
	defw 09da7h,3120	;9d66   3120
	defb 084h,0cfh,0d8h,0bah,0deh,0b9h,02ch,0efh,09dh,0e0h,0deh,0e9h,09ch,08ch,09ch,0fdh	;9d6a   DATAマリゴケ,ますだのしゃしん,いいじまのしゃしん,しらきのしゃしん,ゆぶね,ゆか,かべ,おゆ,あくつ・ひでお
	defb 02ch,092h,092h,09ch,0deh,0efh,0e9h,09ch,08ch,09ch,0fdh,02ch,09ch,0f7h,097h,0e9h	;9d7a
	defb 09ch,08ch,09ch,0fdh,02ch,0f5h,0ech,0deh,0e8h,02ch,0f5h,096h,02ch,096h,0edh,0deh	;9d8a
	defb 02ch,095h,0f5h,02ch,091h,098h,0e2h,0a5h,0ebh,0e3h,0deh,095h,000h	;9d9a
; Y los nombres de las demas cosas
	defw 09de6h,3130	;9da7   3130
	defb 084h,09ch,0e0h,092h,02ch,09ch,092h,0fdh,02ch,0ech,098h,02ch,091h,0e0h,0f8h,0e9h	;9dab   DATAしたい,しいん,ふく,あたりのようす,えきまえ,ますだのこと,いいじまのこと,カゴ,にんぎょう,いれいとう
	defb 0f6h,093h,09dh,02ch,094h,097h,0efh,094h,02ch,0efh,09dh,0e0h,0deh,0e9h,09ah,0e4h	;9dbb
	defb 02ch,092h,092h,09ch,0deh,0efh,0e9h,09ah,0e4h,02ch,0b6h,0bah,0deh,02ch,0e6h,0fdh	;9dcb
	defb 097h,0deh,08eh,093h,02ch,092h,0fah,092h,0e4h,093h,000h	;9ddb
; Y los nombres de las demas cosas
	defw 09e21h,3140	;9de6   3140
	defb 084h,0eah,0e5h,02ch,0cbh,0deh,0ddh,02ch,0ech,0e8h,02ch,0f8h,08eh,093h,09ch,02ch	;9dea   DATAはな,ビン,ふね,りょうし,うらたのジッチャン,おじさん,しずんだふね,ばあさん,ぶつだん
	defb 093h,0f7h,0e0h,0e9h,0bch,0deh,0afh,0c1h,0ach,0ddh,02ch,095h,09ch,0deh,09bh,0fdh	;9dfa
	defb 02ch,09ch,09dh,0deh,0fdh,0e0h,0deh,0ech,0e8h,02ch,0eah,0deh,091h,09bh,0fdh,02ch	;9e0a
	defb 0ech,0deh,0e2h,0e0h,0deh,0fdh,000h	;9e1a
; Y los nombres de las demas cosas
	defw 09e5eh,3150	;9e21   3150
	defb 084h,093h,0f7h,0e0h,09ch,0deh,0fdh,09ah,0deh,0fbh,093h,02ch,0f0h,09eh,0e9h,0e5h	;9e25   DATAうらたじんごろう,みせのなか,みせのひと,にんぎょうのこと,てがみ,ゲンさんのこと,おくむら・きすけ
	defb 096h,02ch,0f0h,09eh,0e9h,0ebh,0e4h,02ch,0e6h,0fdh,097h,0deh,08eh,093h,0e9h,09ah	;9e35
	defb 0e4h,02ch,0e3h,096h,0deh,0f0h,02ch,0b9h,0deh,0ddh,09bh,0fdh,0e9h,09ah,0e4h,02ch	;9e45
	defb 095h,098h,0f1h,0f7h,0a5h,097h,09dh,099h,000h	;9e55
; Los diez verbos
	defw 09e8ch,3160	;9e5e   3160
	defb 084h,092h,099h,02ch,09ch,0f7h,0edh,0deh,0fbh,02ch,09bh,096h,0deh,09eh,02ch,097h	;9e62   DATAいけ,しらべろ,さがせ,ききこみ,きけ,とれ,みろ,みせろ,よべ,でんわ
	defb 097h,09ah,0f0h,02ch,097h,099h,02ch,0e4h,0fah,02ch,0f0h,0fbh,02ch,0f0h,09eh,0fbh	;9e72
	defb 02ch,0f6h,0edh,0deh,02ch,0e3h,0deh,0fdh,0fch,000h	;9e82

al_parar:
; Lo que haria CTRL y STOP: pitar
	defw 09e94h,10000	;9e8c   10000
	defb 0c0h,03ah,08eh,000h	;9e90   BEEP:RETURN

; No hay mas lineas
	defw 00000h	;9e94

; Memoria del autor: el nombre de sus ficheros (ACT4MSX.BAS) y el principio del programa, repetido
resto_1:
	defb 008h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e4h,002h,053h,043h,001h	;9e96
	defb 000h,003h,055h,000h,002h,044h,081h,002h,059h,000h,000h,000h,003h,049h,000h,004h	;9ea6
	defb 08ah,081h,002h,050h,041h,000h,0c5h,002h,055h,000h,000h,000h,003h,056h,000h,024h	;9eb6
	defb 000h,001h,00bh,000h,000h,000h,000h,002h,065h,09eh,005h,068h,09eh,004h,06eh,09eh	;9ec6
	defb 004h,073h,09eh,002h,078h,09eh,002h,07bh,09eh,002h,07eh,09eh,003h,081h,09eh,003h	;9ed6
	defb 085h,09eh,004h,089h,09eh,003h,04fh,000h,0b4h,000h,001h,03bh,000h,000h,000h,000h	;9ee6
	defb 006h,0adh,09ch,008h,0b4h,09ch,005h,0bdh,09ch,009h,0c3h,09ch,008h,0cdh,09ch,007h	;9ef6
	defb 0d6h,09ch,008h,0deh,09ch,008h,0ech,09ch,005h,0f5h,09ch,00ah,0fbh,09ch,007h,006h	;9f06
	defb 09dh,007h,00eh,09dh,004h,016h,09dh,007h,01bh,09dh,005h,028h,09dh,005h,02eh,09dh	;9f16
	defb 005h,034h,09dh,00ah,03ah,09dh,005h,045h,09dh,005h,04bh,09dh,007h,051h,09dh,006h	;9f26
	defb 059h,09dh,007h,060h,09dh,005h,06dh,09dh,009h,073h,09dh,00ah,07dh,09dh,008h,088h	;9f36
	defb 09dh,004h,091h,09dh,002h,096h,09dh,003h,099h,09dh,002h,09dh,09dh,008h,0a0h,09dh	;9f46
	defb 003h,0aeh,09dh,003h,0b2h,09dh,002h,0b6h,09dh,007h,0b9h,09dh,004h,0c1h,09dh,007h	;9f56
	defb 0c6h,09dh,008h,0ceh,09dh,003h,0d7h,09dh,006h,0dbh,09dh,005h,0e2h,09dh,002h,0edh	;9f66
	defb 09dh,003h,0f0h,09dh,002h,0f4h,09dh,004h,0f7h,09dh,00ah,0fch,09dh,005h,007h,09eh	;9f76
	defb 008h,00dh,09eh,005h,016h,09eh,006h,01ch,09eh,00ah,028h,09eh,005h,033h,09eh,005h	;9f86
	defb 039h,09eh,009h,03fh,09eh,004h,049h,09eh,008h,04eh,09eh,008h,057h,09eh,002h,056h	;9f96
	defb 053h,019h,000h,001h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9fa6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,04fh,053h,019h	;9fb6
	defb 000h,001h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9fc6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9fd6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9fe6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h	;9ff6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a006
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a016
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a026
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a036
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a046
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a056
	defb 000h,000h,000h,000h,000h,000h,000h,002h,002h,000h,004h,054h,098h,011h,000h,000h	;a066
	defb 000h,000h,0e4h,019h,0a4h,0c0h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a076
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a086
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	;a096
	defb 003h,003h,001h,000h,001h,007h,01ch,080h,080h,001h,006h,070h,0c0h,000h,000h,01fh	;a0a6
	defb 0f8h,080h,000h,000h,000h,000h,000h,0ffh,008h,040h,000h,000h,000h,000h,000h,0f8h	;a0b6
	defb 00eh,007h,000h,000h,000h,000h,000h,001h,001h,000h,0c0h,060h,03dh,01fh,00eh,081h	;a0c6
	defb 080h,0c0h,0c0h,080h,080h,080h,000h,000h,080h,040h,060h,030h,018h,008h,004h,000h	;a0d6
	defb 000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a0e6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a0f6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a106
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a116
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a126
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h	;a136
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a146
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a156
	defb 000h,000h,000h,000h,000h,000h,000h,010h,002h,001h,000h,000h,000h,000h,000h,000h	;a166
	defb 000h,020h,000h,000h,000h,000h,000h,000h,000h,020h,020h,040h,000h,000h,000h,000h	;a176
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h	;a186
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00eh,018h,030h,030h	;a196
	defb 0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a1a6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a1b6
	defb 000h,000h,000h,000h,000h,000h,000h,007h,003h,001h,001h,000h,000h,000h,000h,000h	;a1c6
	defb 080h,0c0h,0c0h,0e0h,060h,030h,038h,006h,002h,003h,001h,000h,000h,000h,000h,000h	;a1d6
	defb 000h,000h,000h,080h,0c0h,060h,030h,000h,000h,000h,000h,000h,080h,000h,000h,000h	;a1e6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a1f6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a206
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a216
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a226
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a236
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a246
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a256
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a266
	defb 000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h	;a276
	defb 000h,000h,000h,000h,000h,008h,088h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a286
	defb 000h,001h,001h,002h,006h,004h,008h,060h,0c0h,080h,000h,000h,000h,000h,000h,003h	;a296
	defb 007h,000h,000h,000h,000h,00eh,01bh,006h,0c1h,061h,010h,008h,008h,00ch,02ch,000h	;a2a6
	defb 000h,080h,080h,040h,040h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a2b6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h	;a2c6
	defb 01ch,004h,006h,002h,003h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,018h	;a2d6
	defb 00ch,006h,001h,006h,003h,003h,003h,000h,000h,000h,0c0h,078h,08fh,0ffh,018h,000h	;a2e6
	defb 000h,000h,030h,0e0h,0c0h,000h,000h,000h,000h,0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h	;a2f6
	defb 05fh,0b1h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,09ch,088h,092h,0f3h,010h	;a306
	defb 004h,0c0h,004h,084h,002h,0bfh,0f1h,0e5h,05fh,0b1h,05fh,0e5h,05fh,0b1h,05fh,026h	;a316
	defb 060h,094h,081h,092h,0f3h,010h,004h,0c0h,004h,084h,002h,0bfh,0f1h,022h,001h,000h	;a326
	defb 004h,0f3h,004h,00ch,055h,010h,040h,0e5h,05fh,0b1h,05fh,026h,060h,09ch,09fh,0e5h	;a336
	defb 05fh,0b1h,05fh,026h,060h,09ch,09fh,092h,0f3h,010h,000h,0c0h,004h,084h,002h,08bh	;a346
	defb 0f3h,090h,0deh,010h,000h,0f3h,004h,029h,0d6h,04ch,01ah,036h,01ah,05ch,0e8h,009h	;a356
	defb 009h,066h,0a3h,0ffh,0e7h,006h,095h,040h,0e8h,097h,004h,097h,032h,025h,0f4h,073h	;a366
	defb 04ch,099h,000h,091h,048h,0aah,008h,099h,09eh,001h,046h,000h,000h,000h,004h,0c0h	;a376
	defb 004h,084h,002h,0bfh,0f1h,022h,001h,000h,004h,0e5h,05fh,0b1h,05fh,026h,060h,09ch	;a386
	defb 09fh,092h,0f3h,010h,004h,0c0h,004h,084h,002h,08bh,0f3h,000h,004h,000h,004h,0f3h	;a396
	defb 004h,00ch,055h,0d0h,068h,0bbh,0f3h,0f3h,003h,0c5h,0a3h,0c9h,0a3h,08bh,066h,010h	;a3a6
	defb 001h,001h,001h,09bh,0deh,075h,045h,0fch,068h,0edh,0a3h,098h,09eh,0f3h,06bh,042h	;a3b6
	defb 000h,024h,06bh,098h,09eh,0dbh,062h,0f3h,062h,001h,046h,000h,000h,000h,04dh,053h	;a3c6
	defb 047h,034h,041h,043h,054h,034h,04dh,053h,058h,02eh,042h,041h,053h,026h,068h,043h	;a3d6
	defb 035h,030h,030h,0edh,0a3h,0f6h,0a4h,000h,090h,0deh,000h,000h,030h,000h,000h,000h	;a3e6
	defb 0ffh,01ah,080h,001h,000h,03ah,08fh,0e6h,031h,039h,030h,030h,0e3h,0deh,020h,061h	;a3f6
	defb 063h,074h,035h,0e4h,020h,06ch,069h,06eh,06bh,000h,032h,080h,00ah,000h,03ah,08fh	;a406
	defb 0e6h,073h,061h,076h,065h,022h,061h,063h,074h,034h,06dh,073h,078h,02eh,062h,061h	;a416
	defb 073h,000h,05eh,080h,014h,000h,092h,00fh,064h,02ch,00ch,0ffh,0a5h,03ah,0c5h,013h	;a426
	defb 03ah,0bdh,020h,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,03ah,0b0h,022h,067h,072h	;a436
	defb 070h,03ah,022h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,012h,000h,08fh,080h	;a446
	defb 019h,000h,03ah,08fh,0e6h,04fh,04eh,020h,053h,054h,04fh,050h,020h,047h,04fh,053h	;a456
	defb 055h,042h,020h,031h,030h,030h,030h,030h,03ah,053h,054h,04fh,050h,020h,04fh,04eh	;a466
	defb 03ah,050h,04fh,04bh,045h,020h,026h,048h,046h,042h,042h,031h,02ch,030h,000h,099h	;a476
	defb 080h,01ah,000h,0ach,020h,041h,0f2h,05ah,000h,0a5h,080h,01eh,000h,097h,0ddh,011h	;a486
	defb 0efh,00ch,000h,0c2h,000h,0b1h,080h,028h,000h,097h,0ddh,012h,0efh,00ch,003h,0c2h	;a496
	defb 000h,0bdh,080h,032h,000h,097h,0ddh,013h,0efh,00ch,006h,0c2h,000h,0c9h,080h,03ch	;a4a6
	defb 000h,097h,0ddh,014h,0efh,00ch,056h,001h,000h,0f0h,080h,046h,000h,086h,056h,024h	;a4b6
	defb 028h,00fh,00ah,029h,02ch,04fh,024h,028h,00fh,03ah,029h,02ch,056h,053h,028h,00fh	;a4c6
	defb 00ah,029h,02ch,04fh,053h,028h,00fh,00ah,029h,03ah,057h,0efh,00ch,070h,0deh,000h	;a4d6
	defb 005h,081h,050h,000h,082h,049h,0efh,012h,0d9h,00fh,00eh,03ah,098h,057h,0f2h,049h	;a4e6
	defb 000h,018h,078h,0f0h,0fch,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a4f6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a506
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a516
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a526
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a536
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a546
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a556
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a566
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a576
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a586
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a596
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5a6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5b6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5c6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5d6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5e6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a5f6

; ===== LOS MENSAJES. Acaban en cero; el numero es el que usa el BASIC con USR =====
mensaje_0:
	defb 000h	;a600   vacio
; 1: ¡Jefe, menudo descubrimiento! En los pulmones de Shiraki, el del puerto de Abashiri, no había agua de mar, sino agua dulce. Y además una cosa que llaman marigoke.
mensaje_1:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e0h,092h,0edh,0fdh,0e5h,09ah,0e4h,096h,0deh,020h,0fch	;a601   「ボス たいへんなことが わかりました.なんと あばしりこうでしんでいた しらきの はい からは かいすいでなく まみずが でてきたそうです.しかも マリゴケとかいうものも けんしゅつできたとか..
	defb 096h,0f8h,0efh,09ch,0e0h,02eh,0e5h,0fdh,0e4h,020h,091h,0eah,0deh,09ch,0f8h,09ah	;a611
	defb 093h,0e3h,0deh,09ch,0fdh,0e3h,0deh,092h,0e0h,020h,09ch,0f7h,097h,0e9h,020h,0eah	;a621
	defb 092h,020h,096h,0f7h,0eah,020h,096h,092h,09dh,092h,0e3h,0deh,0e5h,098h,020h,0efh	;a631
	defb 0f0h,09dh,0deh,096h,0deh,020h,0e3h,0deh,0e3h,097h,0e0h,09fh,093h,0e3h,0deh,09dh	;a641
	defb 02eh,09ch,096h,0f3h,020h,0cfh,0d8h,0bah,0deh,0b9h,0e4h,096h,092h,093h,0f3h,0e9h	;a651
	defb 0f3h,020h,099h,0fdh,09ch,08dh,0e2h,0e3h,0deh,097h,0e0h,0e4h,096h,02eh,02eh,000h	;a661
; 2: Es el lago Kussharo. Hay una señora.
mensaje_2:
	defb 0a2h,098h,08fh,09ch,08ch,0fbh,09ah,020h,0e3h,0deh,09dh,02eh,0b5h,0cah,0deh,0bbh	;a671   「くっしゃろこ です.オバサンが います
	defb 0ddh,096h,0deh,020h,092h,0efh,09dh,000h	;a681
; 3: En el agua flota algo redondo, como un alga.
mensaje_3:
	defb 0a2h,0f0h,09dh,0deh,0e9h,0e5h,096h,0e6h,020h,0efh,0f9h,092h,027h,0f3h,027h,0e9h	;a689   「みずのなかに まるい'も'のようなものが ういています
	defb 0f6h,093h,0e5h,0f3h,0e9h,096h,0deh,020h,093h,092h,0e3h,092h,0efh,09dh,000h	;a699
; 4: O sea que a Shiraki lo mataron aquí y luego lo echaron al puerto de Abashiri. Pero ¿por qué haría eso el asesino?
mensaje_4:
	defb 0a2h,0f4h,0eah,0f8h,020h,09ch,0f7h,097h,020h,0eah,020h,09ah,09ah,0e3h,0deh,09ah	;a6a8   「やはり しらき は ここでころされてから あばしりこうに なげこまれたようですね.しかし はんにんは なぜ そんなことを したのでしょう..
	defb 0fbh,09bh,0fah,0e3h,096h,0f7h,020h,091h,0eah,0deh,09ch,0f8h,09ah,093h,0e6h,020h	;a6b8
	defb 0e5h,099h,0deh,09ah,0efh,0fah,0e0h,0f6h,093h,0e3h,0deh,09dh,0e8h,02eh,09ch,096h	;a6c8
	defb 09ch,020h,0eah,0fdh,0e6h,0fdh,0eah,020h,0e5h,09eh,0deh,020h,09fh,0fdh,0e5h,09ah	;a6d8
	defb 0e4h,086h,020h,09ch,0e0h,0e9h,0e3h,0deh,09ch,08eh,093h,02eh,02eh,000h	;a6e8
; 5: Parece la señora del puesto de ahí cerca, que vuelve de comprar.
mensaje_5:
	defb 0a2h,0e1h,096h,098h,0e9h,020h,0eah,0deh,092h,0e3h,0fdh,0e9h,020h,0b5h,0cah,0deh	;a6f6   「ちかくの ばいてんの オバサンで かいものがえりの ようです
	defb 0bbh,0ddh,0e3h,0deh,020h,096h,092h,0f3h,0e9h,096h,0deh,094h,0f8h,0e9h,020h,0f6h	;a706
	defb 093h,0e3h,0deh,09dh,000h	;a716
; 6: Pero ¿cuánto rato piensa quedarse esta señora aquí plantada?
mensaje_6:
	defb 0a2h,09ch,096h,09ch,020h,09ah,0e9h,0b5h,0cah,0deh,0bbh,0ddh,020h,092h,0e2h,0efh	;a71b   「しかし このオバサン いつまで こんなとこに つったっているんですかね..
	defb 0e3h,0deh,020h,09ah,0fdh,0e5h,0e4h,09ah,0e6h,020h,0e2h,08fh,0e0h,08fh,0e3h,092h	;a72b
	defb 0f9h,0fdh,0e3h,0deh,09dh,096h,0e8h,02eh,02eh,000h	;a73b
; 7: He buscado por todas partes, pero no he encontrado gran cosa.
mensaje_7:
	defb 0a2h,092h,0fbh,092h,0fbh,020h,091h,0e0h,0f8h,086h,020h,09bh,096h,0deh,09ch,0efh	;a745   「いろいろ あたりを さがしましたが たいしたものは みつかりませんでした
	defb 09ch,0e0h,096h,0deh,020h,0e0h,092h,09ch,0e0h,0f3h,0e9h,0eah,020h,0f0h,0e2h,096h	;a755
	defb 0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,000h	;a765
; 8: Por aquí no parece estar.
mensaje_8:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e6h,0eah,020h,092h,0e5h,092h,0f6h,093h,0e3h,0deh	;a76e   「このあたりには いないようです
	defb 09dh,000h	;a77e
; 9: Cuando está claro a quién, ordene PREGUNTAR. A ver si se lo aprende ya.
mensaje_9:
	defb 0a2h,097h,098h,0ebh,0e4h,096h,0deh,020h,0eah,08fh,097h,0f8h,09ch,0e3h,0f9h,0e4h	;a780   「きくひとが はっきりしてるときは 'きけ'と めいれいしてください.もう いいかげんに おぼえてくださいよ
	defb 097h,0eah,020h,027h,097h,099h,027h,0e4h,020h,0f2h,092h,0fah,092h,09ch,0e3h,098h	;a790
	defb 0e0h,0deh,09bh,092h,02eh,0f3h,093h,020h,092h,092h,096h,099h,0deh,0fdh,0e6h,020h	;a7a0
	defb 095h,0eeh,0deh,094h,0e3h,098h,0e0h,0deh,09bh,092h,0f6h,000h	;a7b0
; 10: Señora: ¿Shiraki? No conozco a nadie que se llame así.
mensaje_10:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09ch,0f7h,097h,09bh,0fdh,03fh,020h,0fch,0e0h,09ch	;a7bc   オバサン「しらきさん? わたしの しりあいに そんなひとは いませんが..
	defb 0e9h,020h,09ch,0f8h,091h,092h,0e6h,020h,09fh,0fdh,0e5h,0ebh,0e4h,0eah,020h,092h	;a7cc
	defb 0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;a7dc
; 11: Señora: Ah, ese me preguntó por unas aguas termales, y le hablé de las de Wagoto.
mensaje_11:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,091h,091h,020h,09fh,0e9h,0ebh,0e4h,0e5h,0f7h,020h	;a7e4   オバサン「ああ そのひとなら おんせんは どこかって きいてきたんで わごとおんせんのことを おしえてあげましたよ
	defb 095h,0fdh,09eh,0fdh,0eah,020h,0e4h,0deh,09ah,096h,08fh,0e3h,020h,097h,092h,0e3h	;a7f4
	defb 097h,0e0h,0fdh,0e3h,0deh,020h,0fch,09ah,0deh,0e4h,095h,0fdh,09eh,0fdh,0e9h,09ah	;a804
	defb 0e4h,086h,020h,095h,09ch,094h,0e3h,091h,099h,0deh,0efh,09ch,0e0h,0f6h,000h	;a814
; 12: Señora: No, por aquí no vive nadie con ese nombre.
mensaje_12:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09bh,091h,020h,09fh,0fdh,0e5h,020h,0e5h,0efh,094h	;a823   オバサン「さあ そんな なまえのひとは このへんには すんでませんねぇ
	defb 0e9h,0ebh,0e4h,0eah,020h,09ah,0e9h,0edh,0fdh,0e6h,0eah,020h,09dh,0fdh,0e3h,0deh	;a833
	defb 0efh,09eh,0fdh,0e8h,08ah,000h	;a843
; 13: Señora: Están a unos 100 metros de aquí.
mensaje_13:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09fh,0fah,0e5h,0f7h,020h,09ah,09ah,096h,0f7h,020h	;a849   オバサン「それなら ここから 100メートルくらい いったところです
	defb 031h,030h,030h,0d2h,0b0h,0c4h,0d9h,098h,0f7h,092h,020h,092h,08fh,0e0h,0e4h,09ah	;a859
	defb 0fbh,0e3h,0deh,09dh,000h	;a869
; 14: No sé muy bien para qué, pero lo guardo.
mensaje_14:
	defb 0a2h,0e5h,0fdh,096h,020h,0fch,099h,096h,0deh,0fch,096h,0f8h,0efh,09eh,0fdh,096h	;a86e   「なんか わけがわかりませんが いちお とっときます
	defb 0deh,020h,092h,0e1h,095h,020h,0e4h,08fh,0e4h,097h,0efh,09dh,000h	;a87e
; 15: Señora: ¿Qué pasa con este hombre?
mensaje_15:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09ah,0e9h,0ebh,0e4h,096h,0deh,020h,0e4h,0deh,093h	;a88b   オバサン「このひとが どうか したんですか?
	defb 096h,020h,09ch,0e0h,0fdh,0e3h,0deh,09dh,096h,03fh,000h	;a89b
mensaje_16:
	defb 023h,00fh,000h	;a8a6   el mismo que el 15
; 17: Señora: De este me acuerdo. Ah, ¿se llama Shiraki? No le pregunté el nombre.
mensaje_17:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09ah,0e9h,0ebh,0e4h,0e5h,0f7h,020h,0f0h,095h,0eeh	;a8a9   オバサン「このひとなら みおぼえがあります.えっ しらきさんって いうんですか? なまえまでは きかなかったから..
	defb 0deh,094h,096h,0deh,091h,0f8h,0efh,09dh,02eh,094h,08fh,020h,09ch,0f7h,097h,09bh	;a8b9
	defb 0fdh,08fh,0e3h,020h,092h,093h,0fdh,0e3h,0deh,09dh,096h,03fh,020h,0e5h,0efh,094h	;a8c9
	defb 0efh,0e3h,0deh,0eah,020h,097h,096h,0e5h,096h,08fh,0e0h,096h,0f7h,02eh,02eh,000h	;a8d9
; 18: ¿A quién quiere llamar aquí?
mensaje_18:
	defb 0a2h,09ah,0fdh,0e5h,0e4h,09ah,0fbh,0e6h,020h,0e0h,0deh,0fah,086h,020h,0f6h,0ech	;a8e9   「こんなところに だれを よぶんですか?
	defb 0deh,0fdh,0e3h,0deh,09dh,096h,03fh,000h	;a8f9
; 19: Jefe, ¿y a quién quiere llamar por teléfono? Ahora mismo no tenemos a quién.
mensaje_19:
	defb 0a2h,0ceh,0deh,0bdh,020h,092h,08fh,0e0h,092h,020h,0e4h,0deh,09ah,0edh,020h,0e3h	;a901   「ボス いったい どこへ でんわするのですか? いまのところ そんな ようじは ありませんよ
	defb 0deh,0fdh,0fch,09dh,0f9h,0e9h,0e3h,0deh,09dh,096h,03fh,020h,092h,0efh,0e9h,0e4h	;a911
	defb 09ah,0fbh,020h,09fh,0fdh,0e5h,020h,0f6h,093h,09ch,0deh,0eah,020h,091h,0f8h,0efh	;a921
	defb 09eh,0fdh,0f6h,000h	;a931
; 20: Las termas de Wagoto. Entramos.
mensaje_20:
	defb 0a2h,0fch,09ah,0deh,0e4h,095h,0fdh,09eh,0fdh,0e3h,0deh,09dh,02eh,0e5h,096h,0e6h	;a935   「わごとおんせんです.なかに はいります
	defb 020h,0eah,092h,0f8h,0efh,09dh,000h	;a945
; 21: El agua está muy caliente. Como termas, no están nada mal.
mensaje_21:
	defb 0a2h,096h,0e5h,0f8h,020h,091h,0e2h,092h,020h,095h,0f5h,0e3h,0deh,09dh,02eh,020h	;a94c   「かなり あつい おゆです. おんせんとしては りっぱなものでしょう.
	defb 095h,0fdh,09eh,0fdh,0e4h,09ch,0e3h,0eah,020h,0f8h,08fh,0eah,0dfh,0e5h,0f3h,0e9h	;a95c
	defb 0e3h,0deh,09ch,08eh,093h,02eh,000h	;a96c
; 22: El suelo es de cemento. Nada de particular.
mensaje_22:
	defb 0a2h,0f5h,096h,0eah,020h,0beh,0d2h,0ddh,0c4h,0e3h,0deh,020h,0e3h,0deh,097h,0e3h	;a973   「ゆかは セメントで できていますが とくに かわったところは ありません
	defb 092h,0efh,09dh,096h,0deh,020h,0e4h,098h,0e6h,020h,096h,0fch,08fh,0e0h,0e4h,09ah	;a983
	defb 0fbh,0eah,020h,091h,0f8h,0efh,09eh,0fdh,000h	;a993
; 23: Paredes de tablas y ventanas abiertas. Las tablas están bastante podridas.
mensaje_23:
	defb 0a2h,092h,0e0h,096h,0edh,0deh,0e3h,0deh,020h,0efh,0e4h,0deh,0eah,020h,0ech,097h	;a99c   「いたかべで まどは ふきぬけ.いたも かなり いたんでいます
	defb 0e7h,099h,02eh,092h,0e0h,0f3h,020h,096h,0e5h,0f8h,020h,092h,0e0h,0fdh,0e3h,0deh	;a9ac
	defb 092h,0efh,09dh,000h	;a9bc
; 24: Por aquí no hay nadie más que nosotros.
mensaje_24:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e6h,0eah,020h,0ceh,0deh,0b8h,0e0h,0e1h,092h,096h	;a9c0   「このあたりには ボクたちいがい ひとは いない ようです
	defb 0deh,092h,020h,0ebh,0e4h,0eah,020h,092h,0e5h,092h,020h,0f6h,093h,0e3h,0deh,09dh	;a9d0
	defb 000h	;a9e0
; 25: Si tuviéramos una botella o algo así... pero no la tenemos.
mensaje_25:
	defb 0a2h,0cbh,0deh,0ddh,0e9h,0f6h,093h,0e5h,020h,0f3h,0e9h,096h,0deh,091h,0fah,0eah	;a9e1   「ビンのような ものがあればいいんですが あいにく そのてのものは もっていません.
	defb 0deh,092h,092h,0fdh,0e3h,0deh,09dh,096h,0deh,020h,091h,092h,0e6h,098h,020h,09fh	;a9f1
	defb 0e9h,0e3h,0e9h,0f3h,0e9h,0eah,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,02eh,000h	;aa01
; 26: Lo he metido en la botella. Pero ¿para qué lo queremos?
mensaje_26:
	defb 0a2h,0cbh,0deh,0ddh,0e9h,020h,0e5h,096h,0e6h,020h,092h,0fah,0e3h,095h,097h,0efh	;aa11   「ビンの なかに いれておきました.しかし こんなものを どーするんです?
	defb 09ch,0e0h,02eh,09ch,096h,09ch,020h,09ah,0fdh,0e5h,0f3h,0e9h,086h,020h,0e4h,0deh	;aa21
	defb 0b0h,09dh,0f9h,0fdh,0e3h,0deh,09dh,03fh,000h	;aa31
mensaje_27:
	defb 023h,015h,000h	;aa3a   el mismo que el 21
mensaje_28:
	defb 023h,016h,000h	;aa3d   el mismo que el 22
; 29: Está todo lleno de garabatos. ¿Eh? ¡Jefe, mire estos!
mensaje_29:
	defb 0a2h,0f7h,098h,096h,0deh,097h,096h,0deh,020h,092h,08fh,0eah,0dfh,092h,09ch,0e3h	;aa40   「らくがきが いっぱいしてあります.おや? ボス ちょっと この らくがきを みてくださいっ!
	defb 091h,0f8h,0efh,09dh,02eh,095h,0f4h,03fh,020h,0ceh,0deh,0bdh,020h,0e1h,08eh,08fh	;aa50
	defb 0e4h,020h,09ah,0e9h,020h,0f7h,098h,096h,0deh,097h,086h,020h,0f0h,0e3h,098h,0e0h	;aa60
	defb 0deh,09bh,092h,08fh,021h,000h	;aa70
; 30: Iijima y Shiraki son dos de los muertos, pero ¿Hideo Akutsu? ¿No es ese el diputado que va a ser ministro? Y Mura Kisuke... ¿quién será?
mensaje_30:
	defb 0a2h,092h,092h,09ch,0deh,0efh,0e4h,020h,09ch,0f7h,097h,0eah,020h,09ah,0fbh,09bh	;aa76   「いいじまと しらきは ころされたじんぶつ ですが あくつ・ひでお..? これは こんど だいじんに なると いわれている こっかいぎいん じゃないですか.それに むらきすけ..なにものでしょうか?
	defb 0fah,0e0h,09ch,0deh,0fdh,0ech,0deh,0e2h,020h,0e3h,0deh,09dh,096h,0deh,020h,091h	;aa86
	defb 098h,0e2h,0a5h,0ebh,0e3h,0deh,095h,02eh,02eh,03fh,020h,09ah,0fah,0eah,020h,09ah	;aa96
	defb 0fdh,0e4h,0deh,020h,0e0h,0deh,092h,09ch,0deh,0fdh,0e6h,020h,0e5h,0f9h,0e4h,020h	;aaa6
	defb 092h,0fch,0fah,0e3h,092h,0f9h,020h,09ah,08fh,096h,092h,097h,0deh,092h,0fdh,020h	;aab6
	defb 09ch,0deh,08ch,0e5h,092h,0e3h,0deh,09dh,096h,02eh,09fh,0fah,0e6h,020h,0f1h,0f7h	;aac6
	defb 097h,09dh,099h,02eh,02eh,0e5h,0e6h,0f3h,0e9h,0e3h,0deh,09ch,08eh,093h,096h,03fh	;aad6
	defb 000h	;aae6
; 31: Pero si no hay nadie.
mensaje_31:
	defb 0a2h,09fh,0fdh,0e5h,09ah,0e4h,092h,08fh,0e3h,0f3h,020h,0e0h,0deh,0fah,0f3h,020h	;aae7   「そんなこといっても だれも いませんよ
	defb 092h,0efh,09eh,0fdh,0f6h,000h	;aaf7
; 32: Solo por unos nombres garabateados nos van a mandar a paseo.
mensaje_32:
	defb 0a2h,0e0h,0e0h,0deh,020h,0e5h,0efh,094h,0e9h,020h,0f7h,098h,096h,0deh,097h,096h	;aafd   「ただ なまえの らくがきが あったくらいでは かるく あしらわれるのが オチだと おもいますが
	defb 0deh,020h,091h,08fh,0e0h,098h,0f7h,092h,0e3h,0deh,0eah,020h,096h,0f9h,098h,020h	;ab0d
	defb 091h,09ch,0f7h,0fch,0fah,0f9h,0e9h,096h,0deh,020h,0b5h,0c1h,0e0h,0deh,0e4h,020h	;ab1d
	defb 095h,0f3h,092h,0efh,09dh,096h,0deh,000h	;ab2d
; 33: ¡Jefe! ¡Hay un muerto flotando en la bañera!
mensaje_33:
	defb 0a2h,0e0h,092h,0edh,0fdh,0e3h,0deh,09dh,08fh,021h,020h,0f5h,0ech,0deh,0e8h,0e6h	;ab35   「たいへんですっ! ゆぶねに したいが ういて います!
	defb 020h,09ch,0e0h,092h,096h,0deh,020h,093h,092h,0e3h,020h,092h,0efh,09dh,021h,000h	;ab45
; 34: ¡Jefe, es Gen, el que era clavado a Masuda! Pero ¿por qué?
mensaje_34:
	defb 0a2h,0ceh,0deh,0bdh,020h,09ah,0fah,0eah,020h,0efh,09dh,0e0h,0deh,0e6h,020h,09fh	;ab55   「ボス これは ますだに そっくりだった ゲンさんですよっ! でも どうして..
	defb 08fh,098h,0f8h,0e0h,0deh,08fh,0e0h,020h,0b9h,0deh,0ddh,09bh,0fdh,0e3h,0deh,09dh	;ab65
	defb 0f6h,08fh,021h,020h,0e3h,0deh,0f3h,020h,0e4h,0deh,093h,09ch,0e3h,02eh,02eh,000h	;ab75
; 35: No tiene heridas. Parece un infarto mientras se bañaba, pero creo que lo han matado.
mensaje_35:
	defb 0a2h,096h,0f7h,0e0h,0deh,0eah,020h,0f1h,097h,09dh,0deh,020h,0e3h,0deh,020h,0e6h	;ab85   「からだは むきず で にゅうよくちゅうに しんぞうマヒを おこしたようにも みえますが おそらく だれかに ころされたのだと おもいます
	defb 08dh,093h,0f6h,098h,0e1h,08dh,093h,0e6h,020h,09ch,0fdh,09fh,0deh,093h,0cfh,0cbh	;ab95
	defb 086h,020h,095h,09ah,09ch,0e0h,0f6h,093h,0e6h,0f3h,020h,0f0h,094h,0efh,09dh,096h	;aba5
	defb 0deh,020h,095h,09fh,0f7h,098h,020h,0e0h,0deh,0fah,096h,0e6h,020h,09ah,0fbh,09bh	;abb5
	defb 0fah,0e0h,0e9h,0e0h,0deh,0e4h,020h,095h,0f3h,092h,0efh,09dh,000h	;abc5
; 36: No lleva nada que diga quién es. El asesino se lo habrá quitado para retrasarnos.
mensaje_36:
	defb 0a2h,0f0h,0f3h,0e4h,086h,020h,09ch,08eh,093h,0f2h,092h,020h,09dh,0f9h,0f6h,093h	;abd2   「みもとを しょうめい するようなものは みあたりません.たぶん はんにんが そうさの おくれをねらって みもとを わからないように したのでは..
	defb 0e5h,0f3h,0e9h,0eah,020h,0f0h,091h,0e0h,0f8h,0efh,09eh,0fdh,02eh,0e0h,0ech,0deh	;abe2
	defb 0fdh,020h,0eah,0fdh,0e6h,0fdh,096h,0deh,020h,09fh,093h,09bh,0e9h,020h,095h,098h	;abf2
	defb 0fah,086h,0e8h,0f7h,08fh,0e3h,020h,0f0h,0f3h,0e4h,086h,020h,0fch,096h,0f7h,0e5h	;ac02
	defb 092h,0f6h,093h,0e6h,020h,09ch,0e0h,0e9h,0e3h,0deh,0eah,02eh,02eh,000h	;ac12
; 37: No he encontrado nada que sirva de pista.
mensaje_37:
	defb 0a2h,0e4h,098h,0e6h,020h,0e3h,096h,0deh,096h,0f8h,0e6h,020h,0e5h,0f8h,09fh,093h	;ac20   「とくに てがかりに なりそうなものは みつかりませんでした
	defb 0e5h,0f3h,0e9h,0eah,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h	;ac30
	defb 000h	;ac40
; 38: Ya lo ve usted...
mensaje_38:
	defb 0a2h,0f0h,0e3h,0e9h,020h,0e4h,095h,0f8h,0e3h,0deh,09dh,096h,0deh,02eh,02eh,000h	;ac41   「みての とおりですが..
; 39: Es el lago Mashu.
mensaje_39:
	defb 0a2h,0efh,09ch,08dh,093h,09ah,020h,0e3h,0deh,09dh,000h	;ac51   「ましゅうこ です
; 40: En el lago se ve la isla Kamuishu.
mensaje_40:
	defb 0a2h,0f0h,09dh,0deh,093h,0f0h,0e9h,020h,0e5h,096h,0e6h,020h,0b6h,0d1h,0b2h,0afh	;ac5c   「みずうみの なかに カムイッシュのしま がみえます
	defb 0bch,0adh,0e9h,09ch,0efh,020h,096h,0deh,0f0h,094h,0efh,09dh,000h	;ac6c
; 41: No hay nadie. Todo está en silencio.
mensaje_41:
	defb 0a2h,0ebh,0e4h,0eah,092h,0e5h,098h,0e3h,020h,091h,0e0h,0f8h,0eah,020h,09ch,09dh	;ac79   「ひとはいなくて あたりは しずまりかえっています
	defb 0deh,0efh,0f8h,096h,094h,08fh,0e3h,092h,0efh,09dh,000h	;ac89
; 42: No veo nada que fotografiar.
mensaje_42:
	defb 0a2h,0e4h,0f9h,0f6h,093h,0e5h,020h,0f3h,0e9h,0eah,020h,0f0h,091h,0e0h,0f8h,0efh	;ac94   「とるような ものは みあたりませんが..
	defb 09eh,0fdh,096h,0deh,02eh,02eh,000h	;aca4
; 43: Estamos ante la estación de Monbetsu.
mensaje_43:
	defb 0a2h,0f3h,0fdh,0edh,0deh,0e2h,020h,094h,097h,0efh,094h,020h,0e3h,0deh,09dh,000h	;acab   「もんべつ えきまえ です
; 44: No hay nada especial.
mensaje_44:
	defb 0a2h,0e4h,098h,0e6h,020h,096h,0fch,08fh,0e0h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h	;acbb   「とくに かわったところは ありません
	defb 0efh,09eh,0fdh,000h	;accb
; 45: Serán de por aquí.
mensaje_45:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e9h,020h,0ebh,0e4h,0e3h,0deh,09ch,08eh,093h,000h	;accf   「このあたりの ひとでしょう
; 46: Las señoras dicen que en el barrio 3 está la casa de un tal Kisuke Okumura. No era «Mura Kisuke»: a la pared le faltaba el principio, Okumura Kisuke.
mensaje_46:
	defb 0a2h,0b5h,0cah,0deh,0bbh,0ddh,0e0h,0e1h,0e6h,020h,097h,092h,0e0h,0e4h,09ah,0fbh	;acdf   「オバサンたちに きいたところ 3ちょうめに おくむら・きすけ というひとの いえが あるということです. あの らくがきは むらきすけ ではなく おくむら・きすけが かけたものだったんですね
	defb 020h,033h,0e1h,08eh,093h,0f2h,0e6h,020h,095h,098h,0f1h,0f7h,0a5h,097h,09dh,099h	;acef
	defb 020h,0e4h,092h,093h,0ebh,0e4h,0e9h,020h,092h,094h,096h,0deh,020h,091h,0f9h,0e4h	;acff
	defb 092h,093h,09ah,0e4h,0e3h,0deh,09dh,02eh,020h,091h,0e9h,020h,0f7h,098h,096h,0deh	;ad0f
	defb 097h,0eah,020h,0f1h,0f7h,097h,09dh,099h,020h,0e3h,0deh,0eah,0e5h,098h,020h,095h	;ad1f
	defb 098h,0f1h,0f7h,0a5h,097h,09dh,099h,096h,0deh,020h,096h,099h,0e0h,0f3h,0e9h,0e0h	;ad2f
	defb 0deh,08fh,0e0h,0fdh,0e3h,0deh,09dh,0e8h,000h	;ad3f
; 47: ¡Dicen que por solo 1.000 yenes te comes un cangrejo ENORME! Ay, con lo que me gusta a mí el cangrejo...
mensaje_47:
	defb 0a2h,0e7h,091h,0fdh,0e4h,020h,095h,0b0h,097h,0e5h,0b6h,0c6h,096h,0deh,020h,0e0h	;ad48   「ぬあんと おーきなカニが たった 1000エンで たべられるそうです. いやー ボク カニがすきなんですよねー
	defb 08fh,0e0h,020h,031h,030h,030h,030h,0b4h,0ddh,0e3h,0deh,020h,0e0h,0edh,0deh,0f7h	;ad58
	defb 0fah,0f9h,09fh,093h,0e3h,0deh,09dh,02eh,020h,092h,0f4h,0b0h,020h,0ceh,0deh,0b8h	;ad68
	defb 020h,0b6h,0c6h,096h,0deh,09dh,097h,0e5h,0fdh,0e3h,0deh,09dh,0f6h,0e8h,0b0h,000h	;ad78
; 48: No he oído nada que sirva de pista.
mensaje_48:
	defb 0a2h,0e4h,098h,0e6h,020h,0e3h,096h,0deh,096h,0f8h,0e6h,0e5h,0f9h,0f6h,093h,0e5h	;ad88   「とくに てがかりになるような はなしは きけませんでした
	defb 020h,0eah,0e5h,09ch,0eah,020h,097h,099h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,000h	;ad98
; 49: ¿Les preguntamos algo a esas señoras?
mensaje_49:
	defb 0a2h,091h,0e9h,020h,0b5h,0cah,0deh,0bbh,0ddh,0e0h,0e1h,0e6h,020h,0e5h,0e6h,096h	;ada8   「あの オバサンたちに なにか ききましょうか?
	defb 020h,097h,097h,0efh,09ch,08eh,093h,096h,03fh,000h	;adb8
; 50: Dicen que la vista desde el mirador de la montaña es una maravilla.
mensaje_50:
	defb 0a2h,0f4h,0efh,0e9h,020h,093h,094h,0e9h,020h,0e3h,0fdh,0eeh,0deh,093h,0e0h,0deh	;adc2   「やまの うえの てんぼうだいからの ながめは かくべつだそうです
	defb 092h,096h,0f7h,0e9h,020h,0e5h,096h,0deh,0f2h,0eah,020h,096h,098h,0edh,0deh,0e2h	;add2
	defb 0e0h,0deh,09fh,093h,0e3h,0deh,09dh,000h	;ade2
; 51: Señora: ¿Quién? No lo conozco.
mensaje_51:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,0e0h,0deh,0fah,0e3h,0deh,09dh,096h,03fh,020h,09fh	;adea   オバサン「だれですか? そんなひとは しらんですが..
	defb 0fdh,0e5h,0ebh,0e4h,0eah,020h,09ch,0f7h,0fdh,0e3h,0deh,09dh,096h,0deh,02eh,02eh	;adfa
	defb 000h	;ae0a
mensaje_52:
	defb 023h,033h,000h	;ae0b   el mismo que el 51
mensaje_53:
	defb 023h,033h,000h	;ae0e   el mismo que el 51
; 54: Señora: El viejo Okumura era armador. Tenía barcos a montones.
mensaje_54:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,095h,098h,0f1h,0f7h,0e9h,020h,09ch,0deh,092h,09bh	;ae11   オバサン「おくむらの じいさんは むかしは このへんの ふなぬしでのう.ふねを そりゃあいっぱい もってただ
	defb 0fdh,0eah,020h,0f1h,096h,09ch,0eah,020h,09ah,0e9h,0edh,0fdh,0e9h,020h,0ech,0e5h	;ae21
	defb 0e7h,09ch,0e3h,0deh,0e9h,093h,02eh,0ech,0e8h,086h,020h,09fh,0f8h,08ch,091h,092h	;ae31
	defb 08fh,0eah,0dfh,092h,020h,0f3h,08fh,0e3h,0e0h,0e0h,0deh,000h	;ae41
; 55: Señora: Ah, ese era periodista aquí, poco después de la guerra. A mí me gustaba, por eso me acuerdo. ¡Ay, qué vergüenza!
mensaje_55:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,095h,095h,020h,091h,0e9h,0ebh,0e4h,0eah,020h,0f1h	;ae4d   オバサン「おお あのひとは むかし ここで しんぶんきしゃを やっていたんじゃ.せんご まもなくのことかのう.ワシの あこがれのひとじゃった.だから おぼえちょるんよ.あれ はずかすぃー!
	defb 096h,09ch,020h,09ah,09ah,0e3h,0deh,020h,09ch,0fdh,0ech,0deh,0fdh,097h,09ch,08ch	;ae5d
	defb 086h,020h,0f4h,08fh,0e3h,092h,0e0h,0fdh,09ch,0deh,08ch,02eh,09eh,0fdh,09ah,0deh	;ae6d
	defb 020h,0efh,0f3h,0e5h,098h,0e9h,09ah,0e4h,096h,0e9h,093h,02eh,0dch,0bch,0e9h,020h	;ae7d
	defb 091h,09ah,096h,0deh,0fah,0e9h,0ebh,0e4h,09ch,0deh,08ch,08fh,0e0h,02eh,0e0h,0deh	;ae8d
	defb 096h,0f7h,020h,095h,0eeh,0deh,094h,0e1h,08eh,0f9h,0fdh,0f6h,02eh,091h,0fah,020h	;ae9d
	defb 0eah,09dh,0deh,096h,09dh,088h,0b0h,021h,000h	;aead
; 56: Señora: ¡Pero bueno! ¿Qué haces, sinvergüenza?
mensaje_56:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09ah,0f8h,08ch,021h,020h,0e5h,0e6h,09dh,0f9h,0e0h	;aeb6   オバサン「こりゃ! なにするだ! このゴンタクレがっ!
	defb 0deh,021h,020h,09ah,0e9h,0bah,0deh,0ddh,0c0h,0b8h,0dah,096h,0deh,08fh,021h,000h	;aec6
; 57: ¡Ay! ¡Ay, ay, ay! ¡Jefe, no me meta en estos líos!
mensaje_57:
	defb 0a2h,095h,0fch,08fh,021h,020h,092h,0e3h,0e3h,0e3h,0e3h,0e3h,08fh,098h,089h,0b0h	;aed6   「おわっ! いてててててっくぅーっ! ボスっ ボクを あまりヒドイめに あわせないでくださいよぉ
	defb 08fh,021h,020h,0ceh,0deh,0bdh,08fh,020h,0ceh,0deh,0b8h,086h,020h,091h,0efh,0f8h	;aee6
	defb 0cbh,0c4h,0deh,0b2h,0f2h,0e6h,020h,091h,0fch,09eh,0e5h,092h,0e3h,0deh,098h,0e0h	;aef6
	defb 0deh,09bh,092h,0f6h,08bh,000h	;af06
mensaje_58:
	defb 023h,026h,000h	;af0c   el mismo que el 38
mensaje_59:
	defb 023h,026h,000h	;af0f   el mismo que el 38
; 60: Señora: ¿Y este quién es?
mensaje_60:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09bh,091h,020h,0e0h,0deh,0fah,09ch,0deh,08ch,0fbh	;af12   オバサン「さあ だれじゃろね?
	defb 0e8h,03fh,000h	;af22
; 61: Señora: Esa cara me suena... ¡Anda! Está más viejo, pero se da un aire a Iijima.
mensaje_61:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,0e4h,0deh,08fh,096h,0e3h,0deh,0f0h,0e0h,020h,096h	;af25   オバサン「どっかでみた かおじゃのう..おおっ! としは とってるが いいじまさんに どことのー にてるのー
	defb 095h,09ch,0deh,08ch,0e9h,093h,02eh,02eh,095h,095h,08fh,021h,020h,0e4h,09ch,0eah	;af35
	defb 020h,0e4h,08fh,0e3h,0f9h,096h,0deh,020h,092h,092h,09ch,0deh,0efh,09bh,0fdh,0e6h	;af45
	defb 020h,0e4h,0deh,09ah,0e4h,0e9h,0b0h,020h,0e6h,0e3h,0f9h,0e9h,0b0h,000h	;af55
mensaje_62:
	defb 023h,03ch,000h	;af63   el mismo que el 60
; 63: Señora: ¿Qué pasa con esto?
mensaje_63:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09ah,0fah,096h,0deh,020h,0e4h,0deh,093h,096h,09ch	;af66   オバサン「これが どうかしただか?
	defb 0e0h,0e0h,0deh,096h,03fh,000h	;af76
; 64: El mirador, desde donde se ve todo Monbetsu. Hay un monumento.
mensaje_64:
	defb 0a2h,0f3h,0fdh,0edh,0deh,0e2h,0e9h,020h,0efh,0e1h,086h,020h,092h,0e1h,0eeh,0deh	;af7c   「もんべつの まちを いちぼうできる てんぼうだいです.いれいひ があります
	defb 093h,0e3h,0deh,097h,0f9h,020h,0e3h,0fdh,0eeh,0deh,093h,0e0h,0deh,092h,0e3h,0deh	;af8c
	defb 09dh,02eh,092h,0fah,092h,0ebh,020h,096h,0deh,091h,0f8h,0efh,09dh,000h	;af9c
; 65: Es un monumento a los que murieron en el mar. Tiene flores. ¡Ah! Detrás de las flores hay una botella.
mensaje_65:
	defb 0a2h,093h,0f0h,0e3h,0deh,020h,0e5h,098h,0e5h,08fh,0e0h,020h,0ebh,0e4h,0e0h,0e1h	;afaa   「うみで なくなった ひとたちの いれいとうです.はなが そなえられています.あっ はなの うしろに ビンがおちてますよ
	defb 0e9h,020h,092h,0fah,092h,0e4h,093h,0e3h,0deh,09dh,02eh,0eah,0e5h,096h,0deh,020h	;afba
	defb 09fh,0e5h,094h,0f7h,0fah,0e3h,092h,0efh,09dh,02eh,091h,08fh,020h,0eah,0e5h,0e9h	;afca
	defb 020h,093h,09ch,0fbh,0e6h,020h,0cbh,0deh,0ddh,096h,0deh,095h,0e1h,0e3h,0efh,09dh	;afda
	defb 0f6h,000h	;afea
; 66: Un poco más allá hay gente.
mensaje_66:
	defb 0a2h,09dh,09ah,09ch,020h,0eah,0e5h,0fah,0e0h,020h,0e4h,09ah,0fbh,0e6h,020h,0e5h	;afec   「すこし はなれた ところに なんにんか ひとがいます
	defb 0fdh,0e6h,0fdh,096h,020h,0ebh,0e4h,096h,0deh,092h,0efh,09dh,000h	;affc
; 67: No están muy mustias. Alguien las habrá traído hace poco.
mensaje_67:
	defb 0a2h,0efh,0e0h,0deh,020h,09fh,0fdh,0e5h,0e6h,020h,096h,0fah,0e3h,092h,0efh,09eh	;b009   「まだ そんなに かれていません.さいきん だれかが そなえたのでしょう
	defb 0fdh,02eh,09bh,092h,097h,0fdh,020h,0e0h,0deh,0fah,096h,096h,0deh,020h,09fh,0e5h	;b019
	defb 094h,0e0h,0e9h,0e3h,0deh,09ch,08eh,093h,000h	;b029
; 68: En 1949 un pesquero se hundió frente a Monbetsu, y levantaron aquí una lápida. De ahí viene este monumento.
mensaje_68:
	defb 0a2h,09ch,08eh,093h,0fch,020h,032h,034h,0e8h,0fdh,0a4h,09ah,0e9h,020h,0f3h,0fdh	;b032   「しょうわ 24ねん、この もんべつおきで いっせきの ぎょせんが しずみ そのとき このやまに ぼひを たてたのが この いれいひの ぜんしん だそうです
	defb 0edh,0deh,0e2h,095h,097h,0e3h,0deh,020h,092h,08fh,09eh,097h,0e9h,020h,097h,0deh	;b042
	defb 08eh,09eh,0fdh,096h,0deh,020h,09ch,09dh,0deh,0f0h,020h,09fh,0e9h,0e4h,097h,020h	;b052
	defb 09ah,0e9h,0f4h,0efh,0e6h,020h,0eeh,0deh,0ebh,086h,020h,0e0h,0e3h,0e0h,0e9h,096h	;b062
	defb 0deh,020h,09ah,0e9h,020h,092h,0fah,092h,0ebh,0e9h,020h,09eh,0deh,0fdh,09ch,0fdh	;b072
	defb 020h,0e0h,0deh,09fh,093h,0e3h,0deh,09dh,000h	;b082
; 69: No he sacado mucho, pero alguien ha visto a una chica de unos 20 años, de pelo corto, dejar las flores.
mensaje_69:
	defb 0a2h,0e0h,092h,09ch,0e0h,020h,0eah,0e5h,09ch,0eah,020h,097h,099h,0efh,09eh,0fdh	;b08b   「たいした はなしは きけませんでしたが この はなを 20さいくらいの かみの みじかい じょせいが そなえていくのを みた というひとがいました
	defb 0e3h,0deh,09ch,0e0h,096h,0deh,020h,09ah,0e9h,020h,0eah,0e5h,086h,020h,032h,030h	;b09b
	defb 09bh,092h,098h,0f7h,092h,0e9h,020h,096h,0f0h,0e9h,020h,0f0h,09ch,0deh,096h,092h	;b0ab
	defb 020h,09ch,0deh,08eh,09eh,092h,096h,0deh,020h,09fh,0e5h,094h,0e3h,092h,098h,0e9h	;b0bb
	defb 086h,020h,0f0h,0e0h,020h,0e4h,092h,093h,0ebh,0e4h,096h,0deh,092h,0efh,09ch,0e0h	;b0cb
	defb 000h	;b0db
; 70: ¡No voy a faltarles así al respeto a los muertos!
mensaje_70:
	defb 0a2h,09fh,0fdh,0e5h,020h,09ch,09ch,08ch,086h,020h,0eeh,0deh,093h,0e4h,098h,09dh	;b0dc   「そんな ししゃを ぼうとくするような マネは できません!
	defb 0f9h,0f6h,093h,0e5h,020h,0cfh,0c8h,0eah,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h	;b0ec
	defb 000h	;b0fc
; 71: Entendido, me llevo la botella. Pero ¿para qué quiere una botella tan sucia?
mensaje_71:
	defb 0a2h,0fch,096h,0f8h,0efh,09ch,0e0h,020h,02eh,0cbh,0deh,0ddh,086h,0e4h,08fh,0e3h	;b0fd   「わかりました .ビンをとっておきます.でも こんな こきたないビンを なんに つかうきですか?
	defb 095h,097h,0efh,09dh,02eh,0e3h,0deh,0f3h,020h,09ah,0fdh,0e5h,020h,09ah,097h,0e0h	;b10d
	defb 0e5h,092h,0cbh,0deh,0ddh,086h,020h,0e5h,0fdh,0e6h,020h,0e2h,096h,093h,097h,0e3h	;b11d
	defb 0deh,09dh,096h,03fh,000h	;b12d
; 72: He enseñado las fotos de Masuda y los otros, pero nadie ha dicho nada.
mensaje_72:
	defb 0a2h,09ah,0fbh,09bh,0fah,0e0h,020h,0efh,09dh,0e0h,0deh,0e0h,0e1h,0e9h,020h,09ch	;b132   「ころされた ますだたちの しゃしんを あたりのひとに みせてみましたが なんの はんのうも ありませんでした.
	defb 08ch,09ch,0fdh,086h,020h,091h,0e0h,0f8h,0e9h,0ebh,0e4h,0e6h,020h,0f0h,09eh,0e3h	;b142
	defb 0f0h,0efh,09ch,0e0h,096h,0deh,020h,0e5h,0fdh,0e9h,020h,0eah,0fdh,0e9h,093h,0f3h	;b152
	defb 020h,091h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,02eh,000h	;b162
; 73: El puerto de Monbetsu. Ahí está la oficina.
mensaje_73:
	defb 0a2h,0f3h,0fdh,0edh,0deh,0e2h,09ah,093h,020h,0e3h,0deh,09dh,02eh,09ah,093h,0fch	;b16e   「もんべつこう です.こうわん かんりじむしょ があります
	defb 0fdh,020h,096h,0fdh,0f8h,09ch,0deh,0f1h,09ch,08eh,020h,096h,0deh,091h,0f8h,0efh	;b17e
	defb 09dh,000h	;b18e
; 74: Un edificio corriente. Nada especial.
mensaje_74:
	defb 0a2h,0ech,0e2h,093h,0e9h,020h,0e0h,0e3h,0f3h,0e9h,0e3h,0deh,020h,0e4h,098h,0e6h	;b190   「ふつうの たてもので とくに かわったところは ありません
	defb 020h,096h,0fch,08fh,0e0h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h,0efh,09eh,0fdh,000h	;b1a0
; 75: Un pesquero de unos 15 metros, de los que salen mar adentro.
mensaje_75:
	defb 0a2h,020h,031h,035h,0d2h,0b0h,0c4h,0d9h,098h,0f7h,092h,0e9h,020h,0f8h,08eh,093h	;b1b0   「 15メートルくらいの りょうせんで かなり おきまで りょうに いく ふねだそうです
	defb 09eh,0fdh,0e3h,0deh,020h,096h,0e5h,0f8h,020h,095h,097h,0efh,0e3h,0deh,020h,0f8h	;b1c0
	defb 08eh,093h,0e6h,020h,092h,098h,020h,0ech,0e8h,0e0h,0deh,09fh,093h,0e3h,0deh,09dh	;b1d0
	defb 000h	;b1e0
; 76: Son pescadores de aquí. No veo nada sospechoso.
mensaje_76:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e9h,020h,0f8h,08eh,093h,09ch,020h,0e0h,0e1h,0e3h	;b1e1   「このあたりの りょうし たちです.あやしいところは ないようです
	defb 0deh,09dh,02eh,091h,0f4h,09ch,092h,0e4h,09ah,0fbh,0eah,020h,0e5h,092h,0f6h,093h	;b1f1
	defb 0e3h,0deh,09dh,000h	;b201
; 77: Dicen que hoy no han salido porque el mar está revuelto.
mensaje_77:
	defb 0a2h,027h,097h,08eh,093h,0e9h,020h,093h,0f0h,0eah,020h,091h,0fah,0e3h,092h,0f9h	;b205   「'きょうの うみは あれているので りょうを みあわせている'と はなしてくれました
	defb 0e9h,0e3h,0deh,020h,0f8h,08eh,093h,086h,020h,0f0h,091h,0fch,09eh,0e3h,092h,0f9h	;b215
	defb 027h,0e4h,020h,0eah,0e5h,09ch,0e3h,098h,0fah,0efh,09ch,0e0h,000h	;b225
; 78: He preguntado de todo, pero no he sacado nada.
mensaje_78:
	defb 0a2h,092h,0fbh,092h,0fbh,020h,097h,092h,0e3h,0f0h,0efh,09ch,0e0h,096h,0deh,020h	;b232   「いろいろ きいてみましたが たいした はなしは きけませんでした
	defb 0e0h,092h,09ch,0e0h,020h,0eah,0e5h,09ch,0eah,020h,097h,099h,0efh,09eh,0fdh,0e3h	;b242
	defb 0deh,09ch,0e0h,000h	;b252
; 79: Hombre: Sí, Jingoro Urata, se llamaba. El mejor pescador de la zona. Pero mató a un hombre, vaya usted a saber por qué. A saber dónde para.
mensaje_79:
	defb 095h,0e4h,09ah,0a2h,095h,093h,02eh,093h,0f7h,0e0h,0a5h,09ch,0deh,0fdh,09ah,0deh	;b256   おとこ「おう.うらた・じんごろう って いって むかしは このへんいちの りょうしだった.それが どうしてか ひとを あやめてしまってなぁ.いまじゃ どこに いるやら..
	defb 0fbh,093h,020h,08fh,0e3h,020h,092h,08fh,0e3h,020h,0f1h,096h,09ch,0eah,020h,09ah	;b266
	defb 0e9h,0edh,0fdh,092h,0e1h,0e9h,020h,0f8h,08eh,093h,09ch,0e0h,0deh,08fh,0e0h,02eh	;b276
	defb 09fh,0fah,096h,0deh,020h,0e4h,0deh,093h,09ch,0e3h,096h,020h,0ebh,0e4h,086h,020h	;b286
	defb 091h,0f4h,0f2h,0e3h,09ch,0efh,08fh,0e3h,0e5h,087h,02eh,092h,0efh,09ch,0deh,08ch	;b296
	defb 020h,0e4h,0deh,09ah,0e6h,020h,092h,0f9h,0f4h,0f7h,02eh,02eh,000h	;b2a6
mensaje_80:
	defb 023h,026h,000h	;b2b3   el mismo que el 38
mensaje_81:
	defb 023h,026h,000h	;b2b6   el mismo que el 38
; 82: Hombre: ¡Eh, tú, guapo! ¿Qué miras tanto?
mensaje_82:
	defb 095h,0e4h,09ah,0a2h,095h,092h,020h,09fh,09ah,0e9h,020h,0e6h,0b0h,0e1h,08ch,0fdh	;b2b9   おとこ「おい そこの にーちゃん! なにを ジロジロみてんだ!
	defb 021h,020h,0e5h,0e6h,086h,020h,0bch,0deh,0dbh,0bch,0deh,0dbh,0f0h,0e3h,0fdh,0e0h	;b2c9
	defb 0deh,021h,000h	;b2d9
; 83: Parecen de muy mal humor.
mensaje_83:
	defb 0a2h,096h,0e5h,0f8h,020h,097h,096h,0deh,020h,0e0h,08fh,0e3h,092h,0f9h,0f6h,093h	;b2dc   「かなり きが たっているようです
	defb 0e3h,0deh,09dh,000h	;b2ec
; 84: Hombre: A mí no me enseñes fotos de viejos.
mensaje_84:
	defb 095h,0e4h,09ah,0a2h,09ch,0deh,0b0h,09bh,0fdh,0e9h,020h,09ch,08ch,09ch,0fdh,0e5h	;b2f0   おとこ「じーさんの しゃしんなんか みたくもねーや
	defb 0fdh,096h,020h,0f0h,0e0h,098h,0f3h,0e8h,0b0h,0f4h,000h	;b300
mensaje_85:
	defb 023h,054h,000h	;b30b   el mismo que el 84
mensaje_86:
	defb 023h,054h,000h	;b30e   el mismo que el 84
; 87: Hombre: ¿Qué pasa con esto?
mensaje_87:
	defb 095h,0e4h,09ah,0a2h,09ah,0fah,096h,0deh,020h,0e4h,0deh,093h,096h,09ch,0e0h,096h	;b311   おとこ「これが どうかしたか?
	defb 03fh,000h	;b321
; 88: Hombre: ¿Hm? Esta forma de tallar... ¡Seguro! ¡Esto lo ha hecho el viejo Urata!
mensaje_88:
	defb 095h,0e4h,09ah,0a2h,0fdh,03fh,020h,09ah,0e9h,020h,0c9h,0d0h,0e2h,0deh,096h,092h	;b323   おとこ「ん? この ノミづかいは..やっぱり そうだ! うらたの ジッちゃんが ほったもんに ちがいねぇ
	defb 0eah,02eh,02eh,0f4h,08fh,0eah,0dfh,0f8h,020h,09fh,093h,0e0h,0deh,021h,020h,093h	;b333
	defb 0f7h,0e0h,0e9h,020h,0bch,0deh,0afh,0e1h,08ch,0fdh,096h,0deh,020h,0eeh,08fh,0e0h	;b343
	defb 0f3h,0fdh,0e6h,020h,0e1h,096h,0deh,092h,0e8h,08ah,000h	;b353
; 89: Hemos entrado en la oficina del puerto.
mensaje_89:
	defb 0a2h,096h,0fdh,0f8h,09ch,0deh,0f1h,09ch,08eh,020h,0e6h,020h,0eah,092h,0f8h,0efh	;b35e   「かんりじむしょ に はいりました
	defb 09ch,0e0h,000h	;b36e
; 90: Perdone, somos de la policía.
mensaje_90:
	defb 0a2h,09dh,0f0h,0efh,09eh,0fdh,02eh,099h,092h,09bh,0e2h,0e9h,020h,0f3h,0e9h,0e3h	;b371   「すみません.けいさつの ものですが..
	defb 0deh,09dh,096h,0deh,02eh,02eh,000h	;b381
; 91: Señor: ¿Sí...?
mensaje_91:
	defb 095h,09ch,0deh,09bh,0fdh,0a2h,0eah,091h,02eh,02eh,03fh,000h	;b388   おじさん「はあ..?
; 92: Será el encargado. No veo nada raro.
mensaje_92:
	defb 0a2h,09ah,09ah,0e9h,020h,096h,096h,0f8h,092h,0fdh,020h,0f0h,0e0h,092h,0e3h,0deh	;b394   「ここの かかりいん みたいですね.あやしいところは ないようですが..
	defb 09dh,0e8h,02eh,091h,0f4h,09ch,092h,0e4h,09ah,0fbh,0eah,020h,0e5h,092h,0f6h,093h	;b3a4
	defb 0e3h,0deh,09dh,096h,0deh,02eh,02eh,000h	;b3b4
; 93: Las figuras del mostrador son de madera tallada. Las llaman muñecos nipopo.
mensaje_93:
	defb 0a2h,0b6h,0b3h,0ddh,0c0h,0b0h,0e6h,020h,095h,092h,0e3h,091h,0f9h,020h,09ah,0e9h	;b3bc   「カウンターに おいてある このにんぎょうは ニポポにんぎょうと よばれる きぼりの にんぎょうです
	defb 0e6h,0fdh,097h,0deh,08eh,093h,0eah,020h,0c6h,0ceh,0dfh,0ceh,0dfh,0e6h,0fdh,097h	;b3cc
	defb 0deh,08eh,093h,0e4h,020h,0f6h,0eah,0deh,0fah,0f9h,020h,097h,0eeh,0deh,0f8h,0e9h	;b3dc
	defb 020h,0e6h,0fdh,097h,0deh,08eh,093h,0e3h,0deh,09dh,000h	;b3ec
; 94: ¿Le preguntamos algo?
mensaje_94:
	defb 0a2h,09ah,0e9h,0ebh,0e4h,0e6h,020h,0e5h,0e6h,096h,020h,097h,098h,0e9h,0e3h,0deh	;b3f7   「このひとに なにか きくのですか?
	defb 09dh,096h,03fh,000h	;b407
; 95: Señor: Siento no poder ayudar, pero no sé de qué me habla.
mensaje_95:
	defb 095h,09ch,0deh,09bh,0fdh,0a2h,095h,0f4h,098h,0e6h,020h,0e0h,0e3h,0e5h,098h,0e3h	;b40b   おじさん「おやくに たてなくて すまんが ワシには なんのことだか さっばりですわ
	defb 020h,09dh,0efh,0fdh,096h,0deh,020h,0dch,0bch,0e6h,0eah,020h,0e5h,0fdh,0e9h,09ah	;b41b
	defb 0e4h,0e0h,0deh,096h,020h,09bh,08fh,0eah,0deh,0f8h,0e3h,0deh,09dh,0fch,000h	;b42b
mensaje_96:
	defb 023h,05fh,000h	;b43a   el mismo que el 95
mensaje_97:
	defb 023h,05fh,000h	;b43d   el mismo que el 95
; 98: Señor: El accidente más grande por aquí fue el hundimiento del Eifuku Maru, en 1949. A ver...
mensaje_98:
	defb 095h,09ch,0deh,09bh,0fdh,0a2h,093h,0b0h,0f1h,020h,09ah,09ah,0f7h,0e3h,0deh,020h	;b440   おじさん「うーむ ここらで いちばん おおきな じこは しょうわ24ねんの えいふくまるの ちんぼつでしょうな.えーと...
	defb 092h,0e1h,0eah,0deh,0fdh,020h,095h,095h,097h,0e5h,020h,09ch,0deh,09ah,0eah,020h	;b450
	defb 09ch,08eh,093h,0fch,032h,034h,0e8h,0fdh,0e9h,020h,094h,092h,0ech,098h,0efh,0f9h	;b460
	defb 0e9h,020h,0e1h,0fdh,0eeh,0deh,0e2h,0e3h,0deh,09ch,08eh,093h,0e5h,02eh,094h,0b0h	;b470
	defb 0e4h,02eh,02eh,02eh,000h	;b480
; 99: Señor: Según el registro, el patrón era Yasukichi Nomura, que murió. El armador, Yukuro Shiraki. No dice nada más.
mensaje_99:
	defb 095h,09ch,0deh,09bh,0fdh,0a2h,097h,0fbh,098h,0e6h,0f6h,0f9h,0e4h,020h,09fh,0e9h	;b485   おじさん「きろくによると そのときの せんどうは のむら・やすきち.そのとき しぼうしてますな.ふなぬしは しらき・ゆうくろう となっとる.それ いじょうのことは わかりませんな.
	defb 0e4h,097h,0e9h,020h,09eh,0fdh,0e4h,0deh,093h,0eah,020h,0e9h,0f1h,0f7h,0a5h,0f4h	;b495
	defb 09dh,097h,0e1h,02eh,09fh,0e9h,0e4h,097h,020h,09ch,0eeh,0deh,093h,09ch,0e3h,0efh	;b4a5
	defb 09dh,0e5h,02eh,0ech,0e5h,0e7h,09ch,0eah,020h,09ch,0f7h,097h,0a5h,0f5h,093h,098h	;b4b5
	defb 0fbh,093h,020h,0e4h,0e5h,08fh,0e4h,0f9h,02eh,09fh,0fah,020h,092h,09ch,0deh,08eh	;b4c5
	defb 093h,0e9h,09ah,0e4h,0eah,020h,0fch,096h,0f8h,0efh,09eh,0fdh,0e5h,02eh,000h	;b4d5
; 100: Señor: Ah, si le gusta ese muñeco, se lo regalo.
mensaje_100:
	defb 095h,09ch,0deh,09bh,0fdh,0a2h,091h,091h,020h,09fh,0fdh,0e5h,020h,0e6h,0fdh,097h	;b4e4   おじさん「ああ そんな にんぎょうでよければ あげますよ
	defb 0deh,08eh,093h,0e3h,0deh,0f6h,099h,0fah,0eah,0deh,020h,091h,099h,0deh,0efh,09dh	;b4f4
	defb 0f6h,000h	;b504
; 101: Ya tenemos el muñeco.
mensaje_101:
	defb 0a2h,0e6h,0fdh,097h,0deh,08eh,093h,086h,020h,0e3h,0e6h,020h,092h,0fah,0efh,09ch	;b506   「にんぎょうを てに いれました
	defb 0e0h,000h	;b516
; 102: Ya tenemos un muñeco. No necesitamos dos.
mensaje_102:
	defb 0a2h,0f3h,093h,020h,0e6h,0fdh,097h,0deh,08eh,093h,0eah,020h,0f3h,08fh,0e3h,0f9h	;b518   「もう にんぎょうは もってるじゃ ありませんか.2つも いりませんよ
	defb 09ch,0deh,08ch,020h,091h,0f8h,0efh,09eh,0fdh,096h,02eh,032h,0e2h,0f3h,020h,092h	;b528
	defb 0f8h,0efh,09eh,0fdh,0f6h,000h	;b538
; 103: Señor: ¿Este? Pero si ha estado aquí hasta hace un momento, preguntando por el barco hundido. ¿No es compañero suyo?
mensaje_103:
	defb 095h,09ch,0deh,09bh,0fdh,0a2h,091h,0fah,03fh,020h,09ah,0e9h,0ebh,0e4h,020h,09bh	;b53e   おじさん「あれ? このひと さっきまで ここに いましたよ.しずんだ ふねのことを しらべてるとか.. あのひと けいじさんの なかまでしょ?
	defb 08fh,097h,0efh,0e3h,0deh,020h,09ah,09ah,0e6h,020h,092h,0efh,09ch,0e0h,0f6h,02eh	;b54e
	defb 09ch,09dh,0deh,0fdh,0e0h,0deh,020h,0ech,0e8h,0e9h,09ah,0e4h,086h,020h,09ch,0f7h	;b55e
	defb 0edh,0deh,0e3h,0f9h,0e4h,096h,02eh,02eh,020h,091h,0e9h,0ebh,0e4h,020h,099h,092h	;b56e
	defb 09ch,0deh,09bh,0fdh,0e9h,020h,0e5h,096h,0efh,0e3h,0deh,09ch,08eh,03fh,000h	;b57e
; 104: ¡P-pero qué dice! ¡Masuda está muerto! Jefe, ¿de quién está hablando este hombre?
mensaje_104:
	defb 0a2h,09fh,08fh,0a4h,09fh,0fdh,0e5h,0cah,0deh,0b6h,0e5h,08fh,021h,020h,0efh,09dh	;b58d   「そっ、そんなバカなっ! ますだは すでに しんでいます.ボス このひとは だれのことを いっているんでしょうか?
	defb 0e0h,0deh,0eah,020h,09dh,0e3h,0deh,0e6h,020h,09ch,0fdh,0e3h,0deh,092h,0efh,09dh	;b59d
	defb 02eh,0ceh,0deh,0bdh,020h,09ah,0e9h,0ebh,0e4h,0eah,020h,0e0h,0deh,0fah,0e9h,09ah	;b5ad
	defb 0e4h,086h,020h,092h,08fh,0e3h,092h,0f9h,0fdh,0e3h,0deh,09ch,08eh,093h,096h,03fh	;b5bd
	defb 000h	;b5cd
; 105: Claro... Eso puede ser.
mensaje_105:
	defb 0a2h,0e5h,0f9h,0eeh,0e4h,0deh,020h,02eh,02eh,020h,09fh,0fah,0eah,020h,096h,0fdh	;b5ce   「なるほど .. それは かんがえられますね
	defb 096h,0deh,094h,0f7h,0fah,0efh,09dh,0e8h,000h	;b5de
; 106: ¿Usted cree? A mí no se me ocurre nadie.
mensaje_106:
	defb 0a2h,09fh,093h,0e3h,0deh,09dh,096h,02eh,02eh,020h,0ceh,0deh,0b8h,0e6h,0eah,020h	;b5e7   「そうですか.. ボクには けんとうが つきません
	defb 099h,0fdh,0e4h,093h,096h,0deh,020h,0e2h,097h,0efh,09eh,0fdh,000h	;b5f7
; 107: Señor: No he visto nunca a este hombre.
mensaje_107:
	defb 095h,09ch,0deh,09bh,0fdh,0a2h,09ah,0fdh,0e5h,0ebh,0e4h,020h,0f0h,0e0h,09ah,0e4h	;b604   おじさん「こんなひと みたことも ありません
	defb 0f3h,020h,091h,0f8h,0efh,09eh,0fdh,000h	;b614
mensaje_108:
	defb 023h,06bh,000h	;b61c   el mismo que el 107
; 109: Señor: Es el que le he dado yo. ¿Pasa algo?
mensaje_109:
	defb 095h,09ch,0deh,09bh,0fdh,0a2h,09fh,0fah,020h,0fch,0e0h,09ch,096h,0deh,020h,091h	;b61f   おじさん「それ わたしが あげたものでしょ.どうか しましたか?
	defb 099h,0deh,0e0h,0f3h,0e9h,0e3h,0deh,09ch,08eh,02eh,0e4h,0deh,093h,096h,020h,09ch	;b62f
	defb 0efh,09ch,0e0h,096h,03fh,000h	;b63f
; 110: Señor: Ese muñeco tiene una marca bajo el ojo. Ha salido con tara. Lo compraría en la prisión de Abashiri, ¿no? ¿Por qué no pide que se lo cambien?
mensaje_110:
	defb 095h,09ch,0deh,09bh,0fdh,0a2h,091h,0fah,020h,09fh,0e9h,020h,0e6h,0fdh,097h,0deh	;b645   おじさん「あれ その にんぎょうは めの したに キズ がありますね.ふりょうひん ですよ.たぶん けいじさんも あばしり・けいむしょで かったんでしょ? とりかえて もらったら どうですか?
	defb 08eh,093h,0eah,020h,0f2h,0e9h,020h,09ch,0e0h,0e6h,020h,0b7h,0bdh,0deh,020h,096h	;b655
	defb 0deh,091h,0f8h,0efh,09dh,0e8h,02eh,0ech,0f8h,08eh,093h,0ebh,0fdh,020h,0e3h,0deh	;b665
	defb 09dh,0f6h,02eh,0e0h,0ech,0deh,0fdh,020h,099h,092h,09ch,0deh,09bh,0fdh,0f3h,020h	;b675
	defb 091h,0eah,0deh,09ch,0f8h,0a5h,099h,092h,0f1h,09ch,08eh,0e3h,0deh,020h,096h,08fh	;b685
	defb 0e0h,0fdh,0e3h,0deh,09ch,08eh,03fh,020h,0e4h,0f8h,096h,094h,0e3h,020h,0f3h,0f7h	;b695
	defb 08fh,0e0h,0f7h,020h,0e4h,0deh,093h,0e3h,0deh,09dh,096h,03fh,000h	;b6a5
; 111: La casa de Okumura.
mensaje_111:
	defb 0a2h,095h,098h,0f1h,0f7h,0e0h,098h,020h,0e3h,0deh,09dh,000h	;b6b2   「おくむらたく です
; 112: Anciana: Oh, qué visita. Pasen, pasen.
mensaje_112:
	defb 0eah,0deh,091h,09bh,0fdh,0a2h,0f6h,095h,020h,095h,092h,0e3h,0deh,0e5h,09dh,08fh	;b6be   ばあさん「よお おいでなすった.まあ あがりなされ
	defb 0e0h,02eh,0efh,091h,020h,091h,096h,0deh,0f8h,0e5h,09bh,0fah,000h	;b6ce
; 113: Pues si nos lo permite...
mensaje_113:
	defb 0a2h,0e3h,0deh,0eah,020h,095h,09ah,0e4h,0eah,0deh,0e6h,020h,091h,0efh,094h,0e3h	;b6db   「では おことばに あまえて..
	defb 02eh,02eh,000h	;b6eb
; 114: Es muy mayor. Debe de ser la mujer de Kisuke Okumura.
mensaje_114:
	defb 0a2h,096h,0e5h,0f8h,0e9h,020h,095h,0e4h,09ch,0f6h,0f8h,0e3h,0deh,09dh,096h,0deh	;b6ee   「かなりの おとしよりですが どうやら おくむら・きすけの つまの ようです
	defb 020h,0e4h,0deh,093h,0f4h,0f7h,020h,095h,098h,0f1h,0f7h,0a5h,097h,09dh,099h,0e9h	;b6fe
	defb 020h,0e2h,0efh,0e9h,020h,0f6h,093h,0e3h,0deh,09dh,000h	;b70e
; 115: Hay una foto de un anciano. ¿Será Kisuke Okumura? Entonces, Okumura ya...
mensaje_115:
	defb 0a2h,095h,09ch,0deh,092h,09bh,0fdh,0e9h,020h,09ch,08ch,09ch,0fdh,096h,0deh,096h	;b719   「おじいさんの しゃしんがかざられています.これが おくむら・きすけ..? とすると すでに おくむらは..
	defb 09bh,0deh,0f7h,0fah,0e3h,092h,0efh,09dh,02eh,09ah,0fah,096h,0deh,020h,095h,098h	;b729
	defb 0f1h,0f7h,0a5h,097h,09dh,099h,02eh,02eh,03fh,020h,0e4h,09dh,0f9h,0e4h,020h,09dh	;b739
	defb 0e3h,0deh,0e6h,020h,095h,098h,0f1h,0f7h,0eah,02eh,02eh,000h	;b749
; 116: Por más que busque, no creo que aparezca nada.
mensaje_116:
	defb 0a2h,09bh,096h,0deh,09ch,0e3h,0f3h,020h,0e3h,096h,0deh,096h,0f8h,0e6h,020h,0e5h	;b755   「さがしても てがかりに なるようなものは みつかりそうに ありません
	defb 0f9h,0f6h,093h,0e5h,0f3h,0e9h,0eah,020h,0f0h,0e2h,096h,0f8h,09fh,093h,0e6h,020h	;b765
	defb 091h,0f8h,0efh,09eh,0fdh,000h	;b775
; 117: ¿Le preguntamos algo a esta anciana?
mensaje_117:
	defb 0a2h,09ah,0e9h,020h,0fbh,093h,09ch,0deh,0fdh,020h,0e5h,0e6h,096h,020h,097h,098h	;b77b   「この ろうじん なにか きくのですか?
	defb 0e9h,0e3h,0deh,09dh,096h,03fh,000h	;b78b
; 118: Anciana: Hará una semana, a su edad, se fue a pescar de noche. Y ya no volvió. Dijo no sé qué de «voy a ver si pago mi culpa»...
mensaje_118:
	defb 0eah,0deh,091h,09bh,0fdh,0a2h,031h,09ch,08dh,093h,096h,0fdh,0eeh,0e4h,0deh,020h	;b792   ばあさん「1しゅうかんほど まえだったか としがいもなく よづりにでてなぁ.それきりじゃ.'どれ ワシも つみほろぼしを してくるかな'とか よう わからんことを いっておったのう..
	defb 0efh,094h,0e0h,0deh,08fh,0e0h,096h,020h,0e4h,09ch,096h,0deh,092h,0f3h,0e5h,098h	;b7a2
	defb 020h,0f6h,0e2h,0deh,0f8h,0e6h,0e3h,0deh,0e3h,0e5h,087h,02eh,09fh,0fah,097h,0f8h	;b7b2
	defb 09ch,0deh,08ch,02eh,027h,0e4h,0deh,0fah,020h,0dch,0bch,0f3h,020h,0e2h,0f0h,0eeh	;b7c2
	defb 0fbh,0eeh,0deh,09ch,086h,020h,09ch,0e3h,098h,0f9h,096h,0e5h,027h,0e4h,096h,020h	;b7d2
	defb 0f6h,093h,020h,0fch,096h,0f7h,0fdh,09ah,0e4h,086h,020h,092h,08fh,0e3h,095h,08fh	;b7e2
	defb 0e0h,0e9h,093h,02eh,02eh,000h	;b7f2
; 119: ¡Jefe, qué cosas dice! ¡Ya está bien!
mensaje_119:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e5h,0fdh,0e3h,09ah,0e4h,086h,020h,092h,093h,0fdh,0e3h	;b7f8   「ボス なんてことを いうんですか! いーかげんに してください!
	defb 0deh,09dh,096h,021h,020h,092h,0b0h,096h,099h,0deh,0fdh,0e6h,020h,09ch,0e3h,098h	;b808
	defb 0e0h,0deh,09bh,092h,021h,000h	;b818
; 120: Anciana: Me suena y no me suena... Es que con los años se me va la cabeza. Perdóneme.
mensaje_120:
	defb 0eah,0deh,091h,09bh,0fdh,0a2h,0e4h,0deh,08fh,096h,0e3h,0deh,020h,0f0h,0e0h,0f6h	;b81e   ばあさん「どっかで みたような みてないような..ワシゃ としじゃて ものわすれが ひどーてのう かんべんして つかされ
	defb 093h,0e5h,020h,0f0h,0e3h,0e5h,092h,0f6h,093h,0e5h,02eh,02eh,0dch,0bch,08ch,020h	;b82e
	defb 0e4h,09ch,09ch,0deh,08ch,0e3h,020h,0f3h,0e9h,0fch,09dh,0fah,096h,0deh,020h,0ebh	;b83e
	defb 0e4h,0deh,0b0h,0e3h,0e9h,093h,020h,096h,0fdh,0edh,0deh,0fdh,09ch,0e3h,020h,0e2h	;b84e
	defb 096h,09bh,0fah,000h	;b85e
mensaje_121:
	defb 023h,078h,000h	;b862   el mismo que el 120
mensaje_122:
	defb 023h,078h,000h	;b865   el mismo que el 120
; 123: Anciana: ¿Qué pasa con esto?
mensaje_123:
	defb 0eah,0deh,091h,09bh,0fdh,0a2h,09ah,0fah,096h,0deh,020h,0e4h,0deh,093h,096h,09ch	;b868   ばあさん「これが どうかしただか?
	defb 0e0h,0e0h,0deh,096h,03fh,000h	;b878
; 124: Anciana: Ah, esperen. Son de la policía, ¿verdad? Entonces tengo que darles algo. Mi marido me dijo que, si venía la policía, les diera este muñeco.
mensaje_124:
	defb 0eah,0deh,091h,09bh,0fdh,0a2h,091h,08fh,020h,0e1h,08eh,08fh,0e4h,020h,0efh,0e1h	;b87e   ばあさん「あっ ちょっと まちなされ.あんたら けいじさんかね? んだら わたすもんが あるだ.もし けいさつ の ひとがきたら この にんぎょうを わたしてくれと じいさんは そう いっとった
	defb 0e5h,09bh,0fah,02eh,091h,0fdh,0e0h,0f7h,020h,099h,092h,09ch,0deh,09bh,0fdh,096h	;b88e
	defb 0e8h,03fh,020h,0fdh,0e0h,0deh,0f7h,020h,0fch,0e0h,09dh,0f3h,0fdh,096h,0deh,020h	;b89e
	defb 091h,0f9h,0e0h,0deh,02eh,0f3h,09ch,020h,099h,092h,09bh,0e2h,020h,0e9h,020h,0ebh	;b8ae
	defb 0e4h,096h,0deh,097h,0e0h,0f7h,020h,09ah,0e9h,020h,0e6h,0fdh,097h,0deh,08eh,093h	;b8be
	defb 086h,020h,0fch,0e0h,09ch,0e3h,098h,0fah,0e4h,020h,09ch,0deh,092h,09bh,0fdh,0eah	;b8ce
	defb 020h,09fh,093h,020h,092h,08fh,0e4h,08fh,0e0h,000h	;b8de
; 125: Es un muñeco nipopo. Pero tiene una marca de gubia bajo el ojo. Parece que llora...
mensaje_125:
	defb 0a2h,09ah,0fah,0eah,020h,0c6h,0ceh,0dfh,0ceh,0dfh,0e6h,0fdh,097h,0deh,08eh,093h	;b8e8   「これは ニポポにんぎょうですね.でも めの したに ノミのあとがあります.まるで ないているような..
	defb 0e3h,0deh,09dh,0e8h,02eh,0e3h,0deh,0f3h,020h,0f2h,0e9h,020h,09ch,0e0h,0e6h,020h	;b8f8
	defb 0c9h,0d0h,0e9h,091h,0e4h,096h,0deh,091h,0f8h,0efh,09dh,02eh,0efh,0f9h,0e3h,0deh	;b908
	defb 020h,0e5h,092h,0e3h,092h,0f9h,0f6h,093h,0e5h,02eh,02eh,000h	;b918
; 126: Nos vamos ya.
mensaje_126:
	defb 0a2h,0e3h,0deh,0eah,020h,092h,097h,0efh,09dh,000h	;b924   「では いきます
; 127: En la ciudad de Abashiri.
mensaje_127:
	defb 0a2h,091h,0eah,0deh,09ch,0f8h,0e9h,020h,0efh,0e1h,0e5h,096h,0e3h,0deh,09dh,000h	;b92e   「あばしりの まちなかです
; 128: No veo nada que registrar.
mensaje_128:
	defb 0a2h,0e4h,098h,0e6h,020h,09ch,0f7h,0edh,0deh,0f9h,0f6h,093h,0e5h,0f3h,0e9h,0eah	;b93e   「とくに しらべるようなものは みあたりませんが..
	defb 020h,0f0h,091h,0e0h,0f8h,0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;b94e
; 129: Dicen que los de la banda Hokuryukai se mueven de forma rara.
mensaje_129:
	defb 0a2h,0eeh,098h,0f8h,08dh,093h,096h,092h,020h,0e4h,092h,093h,020h,0d4h,0b8h,0bbh	;b95b   「ほくりゅうかい という ヤクザたち が みょうな うごきをみせていると いうことです
	defb 0deh,0e0h,0e1h,020h,096h,0deh,020h,0f0h,08eh,093h,0e5h,020h,093h,09ah,0deh,097h	;b96b
	defb 086h,0f0h,09eh,0e3h,092h,0f9h,0e4h,020h,092h,093h,09ah,0e4h,0e3h,0deh,09dh,000h	;b97b
mensaje_130:
	defb 023h,030h,000h	;b98b   el mismo que el 48
; 131: Para preguntar a mucha gente, en la calle, ordene SONDEAR.
mensaje_131:
	defb 0a2h,0efh,0e1h,0e5h,0e4h,0deh,0e3h,0deh,020h,095h,095h,098h,0e9h,020h,0ebh,0e4h	;b98e   「まちなどで おおくの ひとびとに きくときは 'ききこみ'と めいれいしてください
	defb 0ebh,0deh,0e4h,0e6h,020h,097h,098h,0e4h,097h,0eah,020h,027h,097h,097h,09ah,0f0h	;b99e
	defb 027h,0e4h,020h,0f2h,092h,0fah,092h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,000h	;b9ae
; 132: La prisión de Abashiri. Hay una tienda.
mensaje_132:
	defb 0a2h,091h,0eah,0deh,09ch,0f8h,0a5h,099h,092h,0f1h,09ch,08eh,020h,0e3h,0deh,09dh	;b9bd   「あばしり・けいむしょ です.ばんがいち・そくばいしょ があります
	defb 02eh,0eah,0deh,0fdh,096h,0deh,092h,0e1h,0a5h,09fh,098h,0eah,0deh,092h,09ch,08eh	;b9cd
	defb 020h,096h,0deh,091h,0f8h,0efh,09dh,000h	;b9dd
; 133: Venden de recuerdo la artesanía que hacen los presos.
mensaje_133:
	defb 0a2h,0e4h,0deh,093h,0f4h,0f7h,020h,09ch,0deh,08dh,099h,092h,09ch,08ch,0e9h,020h	;b9e5   「どうやら じゅけいしゃの つくった みんげいひんを おみやげとして うっているようです
	defb 0e2h,098h,08fh,0e0h,020h,0f0h,0fdh,099h,0deh,092h,0ebh,0fdh,086h,020h,095h,0f0h	;b9f5
	defb 0f4h,099h,0deh,0e4h,09ch,0e3h,020h,093h,08fh,0e3h,092h,0f9h,0f6h,093h,0e3h,0deh	;ba05
	defb 09dh,000h	;ba15
; 134: Será por la canción, pero aquí vienen turistas todos los días.
mensaje_134:
	defb 0a2h,093h,0e0h,0e3h,0deh,020h,0f5h,093h,0f2h,092h,0e5h,0e0h,0f2h,096h,020h,0efh	;ba17   「うたで ゆうめいなためか まいにち おおくの かんこうきゃくが ここに おとずれるそうです
	defb 092h,0e6h,0e1h,020h,095h,095h,098h,0e9h,020h,096h,0fdh,09ah,093h,097h,08ch,098h	;ba27
	defb 096h,0deh,020h,09ah,09ah,0e6h,020h,095h,0e4h,09dh,0deh,0fah,0f9h,09fh,093h,0e3h	;ba37
	defb 0deh,09dh,000h	;ba47
; 135: A los presos no los dejan salir. Entramos nosotros.
mensaje_135:
	defb 0a2h,09ch,0deh,08dh,099h,092h,09ch,08ch,086h,020h,095h,0f3h,0e3h,0e6h,0e0h,0deh	;ba4a   「じゅけいしゃを おもてにだしては くれません.われわれが いきましょう
	defb 09ch,0e3h,0eah,020h,098h,0fah,0efh,09eh,0fdh,02eh,0fch,0fah,0fch,0fah,096h,0deh	;ba5a
	defb 020h,092h,097h,0efh,09ch,08eh,093h,000h	;ba6a
; 136: La tienda de la prisión.
mensaje_136:
	defb 0a2h,0eah,0deh,0fdh,096h,0deh,092h,0e1h,0a5h,09fh,098h,0eah,0deh,092h,09ch,08eh	;ba72   「ばんがいち・そくばいしょ です
	defb 020h,0e3h,0deh,09dh,000h	;ba82
; 137: Señora: Bienvenidos.
mensaje_137:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,0eah,092h,020h,092h,0f7h,08fh,09ch,08ch,092h,000h	;ba87   オバサン「はい いらっしゃい
; 138: En el estante hay muñecos nipopo. Así que los hacen aquí.
mensaje_138:
	defb 0a2h,0e0h,0e5h,0e6h,020h,0c6h,0ceh,0dfh,0ceh,0dfh,0e6h,0fdh,097h,0deh,08eh,093h	;ba97   「たなに ニポポにんぎょうが おかれています.やはり この にんぎょうは ここでつくられたものだったんですね
	defb 096h,0deh,020h,095h,096h,0fah,0e3h,092h,0efh,09dh,02eh,0f4h,0eah,0f8h,020h,09ah	;baa7
	defb 0e9h,020h,0e6h,0fdh,097h,0deh,08eh,093h,0eah,020h,09ah,09ah,0e3h,0deh,0e2h,098h	;bab7
	defb 0f7h,0fah,0e0h,0f3h,0e9h,0e0h,0deh,08fh,0e0h,0fdh,0e3h,0deh,09dh,0e8h,000h	;bac7
; 139: No me parece sospechosa.
mensaje_139:
	defb 0a2h,0e4h,098h,0e6h,020h,091h,0f4h,09ch,092h,0ebh,0e4h,020h,0e4h,0eah,020h,095h	;bad6   「とくに あやしいひと とは おもえませんが
	defb 0f3h,094h,0efh,09eh,0fdh,096h,0deh,000h	;bae6
; 140: Señora: Es un recuerdo muy bueno. ¿No se lleva uno?
mensaje_140:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09ah,0fah,0eah,020h,092h,092h,020h,095h,0f0h,0f4h	;baee   オバサン「これは いい おみやげですよ.どうです? そちらのかたも かって かえっては?
	defb 099h,0deh,0e3h,0deh,09dh,0f6h,02eh,0e4h,0deh,093h,0e3h,0deh,09dh,03fh,020h,09fh	;bafe
	defb 0e1h,0f7h,0e9h,096h,0e0h,0f3h,020h,096h,08fh,0e3h,020h,096h,094h,08fh,0e3h,0eah	;bb0e
	defb 03fh,000h	;bb1e
; 141: Señora: ¿Eh? Se parece a uno que vino ayer.
mensaje_141:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,091h,0fah,03fh,020h,09ah,0e9h,0ebh,0e4h,020h,097h	;bb20   オバサン「あれ? このひと きのう きたひとに にてますねぇ
	defb 0e9h,093h,020h,097h,0e0h,0ebh,0e4h,0e6h,020h,0e6h,0e3h,0efh,09dh,0e8h,08ah,000h	;bb30
; 142: Señora: Viene tanta gente todos los días que no me acuerdo de las caras.
mensaje_142:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,0efh,092h,0e6h,0e1h,020h,0e0h,098h,09bh,0fdh,0e9h	;bb40   オバサン「まいにち たくさんの おきゃくさんが きますから ひとりひとりの かおまで おぼえてませんよ
	defb 020h,095h,097h,08ch,098h,09bh,0fdh,096h,0deh,020h,097h,0efh,09dh,096h,0f7h,020h	;bb50
	defb 0ebh,0e4h,0f8h,0ebh,0e4h,0f8h,0e9h,020h,096h,095h,0efh,0e3h,0deh,020h,095h,0eeh	;bb60
	defb 0deh,094h,0e3h,0efh,09eh,0fdh,0f6h,000h	;bb70
; 143: Señora: Sí, es de los nuestros. Parece que llora, ¿verdad? No sé por qué, al día siguiente de que el periódico hable de un asesinato, siempre aparece alguno así.
mensaje_143:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,0e0h,09ch,096h,0e6h,020h,09fh,0fah,0eah,020h,093h	;bb78   オバサン「たしかに それは うちで うったものです.ないてるように みえるでしょう? どういうわけか ひとごろしの きじが しんぶんにのった つぎのひ きまって それが まじっているんですよ.
	defb 0e1h,0e3h,0deh,020h,093h,08fh,0e0h,0f3h,0e9h,0e3h,0deh,09dh,02eh,0e5h,092h,0e3h	;bb88
	defb 0f9h,0f6h,093h,0e6h,020h,0f0h,094h,0f9h,0e3h,0deh,09ch,08eh,093h,03fh,020h,0e4h	;bb98
	defb 0deh,093h,092h,093h,0fch,099h,096h,020h,0ebh,0e4h,09ah,0deh,0fbh,09ch,0e9h,020h	;bba8
	defb 097h,09ch,0deh,096h,0deh,020h,09ch,0fdh,0ech,0deh,0fdh,0e6h,0e9h,08fh,0e0h,020h	;bbb8
	defb 0e2h,097h,0deh,0e9h,0ebh,020h,097h,0efh,08fh,0e3h,020h,09fh,0fah,096h,0deh,020h	;bbc8
	defb 0efh,09ch,0deh,08fh,0e3h,092h,0f9h,0fdh,0e3h,0deh,09dh,0f6h,02eh,000h	;bbd8
; 144: Señora: Ah, quién lo hace no lo sé...
mensaje_144:
	defb 0b5h,0cah,0deh,0bbh,0ddh,0a2h,09bh,091h,020h,0e0h,0deh,0fah,096h,0deh,020h,0e2h	;bbe6   オバサン「さあ だれが つくったかまでは しりませんけどね..
	defb 098h,08fh,0e0h,096h,0efh,0e3h,0deh,0eah,020h,09ch,0f8h,0efh,09eh,0fdh,099h,0e4h	;bbf6
	defb 0deh,0e8h,02eh,02eh,000h	;bc06
; 145: Este anciano es Jingoro Urata.
mensaje_145:
	defb 0a2h,09ah,0e9h,020h,0fbh,093h,09ch,0deh,0fdh,096h,0deh,020h,093h,0f7h,0e0h,0a5h	;bc0b   「この ろうじんが うらた・じんごろうです
	defb 09ch,0deh,0fdh,09ah,0deh,0fbh,093h,0e3h,0deh,09dh,000h	;bc1b
; 146: Urata: ¿Qué quieren de mí?
mensaje_146:
	defb 093h,0f7h,0e0h,0a2h,091h,0fdh,0e0h,0f7h,020h,0fch,09ch,0e6h,020h,0e5h,0fdh,0e9h	;bc26   うらた「あんたら わしに なんのようじゃ
	defb 0f6h,093h,09ch,0deh,08ch,000h	;bc36
; 147: ¿Qué quiere hacer en una prisión? Aquí solo podemos preguntarle a este hombre.
mensaje_147:
	defb 0a2h,099h,092h,0f1h,09ch,08eh,0e9h,020h,0e5h,096h,0e3h,0deh,020h,0e5h,0e6h,086h	;bc3c   「けいむしょの なかで なにを いっているんですか? この ろうじんに いろいろ きくしか ありませんね
	defb 020h,092h,08fh,0e3h,092h,0f9h,0fdh,0e3h,0deh,09dh,096h,03fh,020h,09ah,0e9h,020h	;bc4c
	defb 0fbh,093h,09ch,0deh,0fdh,0e6h,020h,092h,0fbh,092h,0fbh,020h,097h,098h,09ch,096h	;bc5c
	defb 020h,091h,0f8h,0efh,09eh,0fdh,0e8h,000h	;bc6c
; 148: El guardia dice que Urata cumple condena por robo y asesinato.
mensaje_148:
	defb 0a2h,096h,0fdh,09ch,08dh,0e9h,020h,0eah,0e5h,09ch,0e6h,0f6h,0f9h,0e4h,020h,093h	;bc74   「かんしゅの はなしによると うらたは げんざい ごうとう・さつじんの つみで ふくえきちゅう だそうです
	defb 0f7h,0e0h,0eah,020h,099h,0deh,0fdh,09bh,0deh,092h,020h,09ah,0deh,093h,0e4h,093h	;bc84
	defb 0a5h,09bh,0e2h,09ch,0deh,0fdh,0e9h,020h,0e2h,0f0h,0e3h,0deh,020h,0ech,098h,094h	;bc94
	defb 097h,0e1h,08dh,093h,020h,0e0h,0deh,09fh,093h,0e3h,0deh,09dh,000h	;bca4
; 149: Urata: Ese nombre me suena, pero no caigo...
mensaje_149:
	defb 093h,0f7h,0e0h,0a2h,0e4h,0deh,09ah,096h,0e3h,0deh,020h,097h,092h,0e0h,0f6h,093h	;bcb1   うらた「どこかで きいたような なまえじゃが とんと おもいだせんのー
	defb 0e5h,020h,0e5h,0efh,094h,09ch,0deh,08ch,096h,0deh,020h,0e4h,0fdh,0e4h,020h,095h	;bcc1
	defb 0f3h,092h,0e0h,0deh,09eh,0fdh,0e9h,0b0h,000h	;bcd1
mensaje_150:
	defb 023h,095h,000h	;bcda   el mismo que el 149
mensaje_151:
	defb 023h,095h,000h	;bcdd   el mismo que el 149
; 152: Urata: Sí, hago muñecos nipopo todos los días. ¿Y qué?
mensaje_152:
	defb 093h,0f7h,0e0h,0a2h,091h,091h,020h,0dch,0bch,08ch,020h,0efh,092h,0e6h,0e1h,020h	;bce0   うらた「ああ ワシゃ まいにち ニポポにんぎょうを つくってるが それが どうしたというのじゃ?
	defb 0c6h,0ceh,0dfh,0ceh,0dfh,0e6h,0fdh,097h,0deh,08eh,093h,086h,020h,0e2h,098h,08fh	;bcf0
	defb 0e3h,0f9h,096h,0deh,020h,09fh,0fah,096h,0deh,020h,0e4h,0deh,093h,09ch,0e0h,0e4h	;bd00
	defb 092h,093h,0e9h,09ch,0deh,08ch,03fh,000h	;bd10
; 153: Urata: No me enseñe eso, señor policía. Es inútil: yo no sé nada.
mensaje_153:
	defb 093h,0f7h,0e0h,0a2h,099h,092h,09ch,0deh,09bh,0fdh,020h,09fh,0fdh,0e5h,0f3h,0e9h	;bd18   うらた「けいじさん そんなものを みせても ムダじゃ.ワシは なーんも しらんからのう
	defb 086h,020h,0f0h,09eh,0e3h,0f3h,020h,0d1h,0c0h,0deh,09ch,0deh,08ch,02eh,0dch,0bch	;bd28
	defb 0eah,020h,0e5h,0b0h,0fdh,0f3h,020h,09ch,0f7h,0fdh,096h,0f7h,0e9h,093h,000h	;bd38
mensaje_154:
	defb 023h,099h,000h	;bd47   el mismo que el 153
mensaje_155:
	defb 023h,099h,000h	;bd4a   el mismo que el 153
; 156: Urata: Ah, eso. Será la edad: me tiembla la mano y a veces se me va la gubia.
mensaje_156:
	defb 093h,0f7h,0e0h,0a2h,091h,091h,020h,09fh,0fah,096h,0e8h,02eh,09bh,092h,097h,0fdh	;bd4d   うらた「ああ それかね.さいきん トシの せいか てが ふるえて ときどき ノミを すべらせて しまうんじゃ
	defb 020h,0c4h,0bch,0e9h,020h,09eh,092h,096h,020h,0e3h,096h,0deh,020h,0ech,0f9h,094h	;bd5d
	defb 0e3h,020h,0e4h,097h,0e4h,0deh,097h,020h,0c9h,0d0h,086h,020h,09dh,0edh,0deh,0f7h	;bd6d
	defb 09eh,0e3h,020h,09ch,0efh,093h,0fdh,09ch,0deh,08ch,000h	;bd7d
; 157: Urata: Vaya... Si ya saben todo eso, se lo contaré todo.
mensaje_157:
	defb 093h,0f7h,0e0h,0a2h,09fh,093h,096h,02eh,02eh,09fh,09ah,0efh,0e3h,0deh,020h,0fch	;bd88   うらた「そうか..そこまで わかっているんなら すべて おはなししましょう..
	defb 096h,08fh,0e3h,092h,0f9h,0fdh,0e5h,0f7h,020h,09dh,0edh,0deh,0e3h,020h,095h,0eah	;bd98
	defb 0e5h,09ch,09ch,0efh,09ch,08eh,093h,02eh,02eh,000h	;bda8
; 158: Jefe, de momento no hay motivo para ir allí.
mensaje_158:
	defb 0a2h,0ceh,0deh,0bdh,020h,092h,0efh,0e9h,0e4h,09ah,0fbh,020h,09fh,09ah,0edh,020h	;bdb2   「ボス いまのところ そこへ いく りゆうが ありませんが..
	defb 092h,098h,020h,0f8h,0f5h,093h,096h,0deh,020h,091h,0f8h,0efh,09eh,0fdh,096h,0deh	;bdc2
	defb 02eh,02eh,000h	;bdd2
; 159: El Koropokkuri, en Sapporo.
mensaje_159:
	defb 0a2h,0bbh,0afh,0ceh,0dfh,0dbh,0e9h,020h,0bah,0dbh,0ceh,0dfh,0afh,0b8h,0d8h,0e3h	;bdd5   「サッポロの コロポックリです
	defb 0deh,09dh,000h	;bde5
; 160: Un asador corriente.
mensaje_160:
	defb 0a2h,09ah,0deh,098h,020h,0ech,0e2h,093h,0e9h,020h,0fbh,0eah,0deh,0e0h,0f4h,097h	;bde8   「ごく ふつうの ろばたやきや です
	defb 0f4h,020h,0e3h,0deh,09dh,000h	;bdf8
; 161: Jefe, ¿qué dice? ¡Cómo va a estar aquí!
mensaje_161:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e5h,0e6h,0cah,0deh,0b6h,0e5h,09ah,0e4h,020h,092h,08fh	;bdfe   「ボス なにバカなこと いってるんです? いるわけないでしょ!
	defb 0e3h,0f9h,0fdh,0e3h,0deh,09dh,03fh,020h,092h,0f9h,0fch,099h,0e5h,092h,0e3h,0deh	;be0e
	defb 09ch,08eh,021h,000h	;be1e
; 162: Los clientes dicen que Gen falta desde hace una semana. O sea, desde el día siguiente a que viniéramos nosotros.
mensaje_162:
	defb 0a2h,095h,097h,08ch,098h,09bh,0fdh,0e9h,020h,0eah,0e5h,09ch,0e3h,0deh,0eah,020h	;be22   「おきゃくさんの はなしでは ゲンさんは 1しゅかんほどまえから いなくなったそうです.つまり ボクたちが ここにきた よくじつ いなくなったということです
	defb 0b9h,0deh,0ddh,09bh,0fdh,0eah,020h,031h,09ch,08dh,096h,0fdh,0eeh,0e4h,0deh,0efh	;be32
	defb 094h,096h,0f7h,020h,092h,0e5h,098h,0e5h,08fh,0e0h,09fh,093h,0e3h,0deh,09dh,02eh	;be42
	defb 0e2h,0efh,0f8h,020h,0ceh,0deh,0b8h,0e0h,0e1h,096h,0deh,020h,09ah,09ah,0e6h,097h	;be52
	defb 0e0h,020h,0f6h,098h,09ch,0deh,0e2h,020h,092h,0e5h,098h,0e5h,08fh,0e0h,0e4h,092h	;be62
	defb 093h,09ah,0e4h,0e3h,0deh,09dh,000h	;be72
; 163: Hombre: ¿Qué? ¿Que Gen ha muerto? N-no puede ser... Perdone, es que me ha impresionado.
mensaje_163:
	defb 095h,0e4h,09ah,0a2h,094h,094h,08fh,021h,020h,0e5h,0fdh,0e3h,0deh,09dh,0e4h,021h	;be79   おとこ「ええっ! なんですと! ゲンさんが しんだ? ま、まさか...あ すいません とりみだしまして..
	defb 020h,0b9h,0deh,0ddh,09bh,0fdh,096h,0deh,020h,09ch,0fdh,0e0h,0deh,03fh,020h,0efh	;be89
	defb 0a4h,0efh,09bh,096h,02eh,02eh,02eh,091h,020h,09dh,092h,0efh,09eh,0fdh,020h,0e4h	;be99
	defb 0f8h,0f0h,0e0h,0deh,09ch,0efh,09ch,0e3h,02eh,02eh,000h	;bea9
; 164: Hombre: Cuando desapareció, dejó una carta. Decía que, si le pasaba algo, se la diéramos a la policía. Quién iba a pensar que acabaría así.
mensaje_164:
	defb 095h,0e4h,09ah,0a2h,09ch,0deh,0e2h,0eah,020h,0b9h,0deh,0ddh,09bh,0fdh,096h,0deh	;beb4   おとこ「じつは ゲンさんが いなくなったとき かきおきが あったんですよ.もし まんいちのときは この てがみを けいさつに とどけてほしいと..しかし それが こんなかたちに なるとは..
	defb 020h,092h,0e5h,098h,0e5h,08fh,0e0h,0e4h,097h,020h,096h,097h,095h,097h,096h,0deh	;bec4
	defb 020h,091h,08fh,0e0h,0fdh,0e3h,0deh,09dh,0f6h,02eh,0f3h,09ch,020h,0efh,0fdh,092h	;bed4
	defb 0e1h,0e9h,0e4h,097h,0eah,020h,09ah,0e9h,020h,0e3h,096h,0deh,0f0h,086h,020h,099h	;bee4
	defb 092h,09bh,0e2h,0e6h,020h,0e4h,0e4h,0deh,099h,0e3h,0eeh,09ch,092h,0e4h,02eh,02eh	;bef4
	defb 09ch,096h,09ch,020h,09fh,0fah,096h,0deh,020h,09ah,0fdh,0e5h,096h,0e0h,0e1h,0e6h	;bf04
	defb 020h,0e5h,0f9h,0e4h,0eah,02eh,02eh,000h	;bf14
; 165: Hombre: Pobre Gen... Con lo buena persona que era...
mensaje_165:
	defb 095h,0e4h,09ah,0a2h,091h,091h,020h,0b9h,0deh,0ddh,09bh,0fdh,096h,0deh,020h,09ch	;bf1c   おとこ「ああ ゲンさんが しんだなんて..いいひとだったのに..
	defb 0fdh,0e0h,0deh,0e5h,0fdh,0e3h,02eh,02eh,092h,092h,0ebh,0e4h,0e0h,0deh,08fh,0e0h	;bf2c
	defb 0e9h,0e6h,02eh,02eh,000h	;bf3c
; 166: Ya tenemos la carta.
mensaje_166:
	defb 0a2h,0e3h,096h,0deh,0f0h,086h,020h,093h,099h,0e4h,0f8h,0efh,09ch,0e0h,000h	;bf41   「てがみを うけとりました
mensaje_167:
	defb 023h,026h,000h	;bf50   el mismo que el 38
; 168: Jefe, lo que dice esta carta es tremendo.
mensaje_168:
	defb 0a2h,0ceh,0deh,0bdh,020h,09ah,0e9h,020h,0e3h,096h,0deh,0f0h,0e6h,0eah,020h,0e0h	;bf53   「ボス この てがみには たいへんなことが かかれています
	defb 092h,0edh,0fdh,0e5h,09ah,0e4h,096h,0deh,020h,096h,096h,0fah,0e3h,092h,0efh,09dh	;bf63
	defb 000h	;bf73
; 169: Que Masuda y él, o sea Gen, eran gemelos.
mensaje_169:
	defb 0a2h,0efh,09dh,0e0h,0deh,0e4h,020h,09ch,0deh,0ech,0deh,0fdh,02eh,02eh,0e2h,0efh	;bf74   「ますだと じぶん..つまり ゲンさんが ふたごのきょうだいであること.
	defb 0f8h,020h,0b9h,0deh,0ddh,09bh,0fdh,096h,0deh,020h,0ech,0e0h,09ah,0deh,0e9h,097h	;bf84
	defb 08eh,093h,0e0h,0deh,092h,0e3h,0deh,091h,0f9h,09ah,0e4h,02eh,000h	;bf94
; 170: Que a Masuda lo mataron, cree él, hombres de Shiraki o de Akutsu. Masuda los chantajeaba a los dos, y le salió al revés.
mensaje_170:
	defb 0a2h,0efh,09dh,0e0h,0deh,0eah,020h,0e0h,0ech,0deh,0fdh,020h,09ch,0f7h,097h,020h	;bfa1   「ますだは たぶん しらき か あくつ の てしたに ころされたんじゃないか ということ.ますだは その ふたりも ゆすった らしいですね.それで ぎゃくに ころされた.
	defb 096h,020h,091h,098h,0e2h,020h,0e9h,020h,0e3h,09ch,0e0h,0e6h,020h,09ah,0fbh,09bh	;bfb1
	defb 0fah,0e0h,0fdh,09ch,0deh,08ch,0e5h,092h,096h,020h,0e4h,092h,093h,09ah,0e4h,02eh	;bfc1
	defb 0efh,09dh,0e0h,0deh,0eah,020h,09fh,0e9h,020h,0ech,0e0h,0f8h,0f3h,020h,0f5h,09dh	;bfd1
	defb 08fh,0e0h,020h,0f7h,09ch,092h,0e3h,0deh,09dh,0e8h,02eh,09fh,0fah,0e3h,0deh,020h	;bfe1
	defb 097h,0deh,08ch,098h,0e6h,020h,09ah,0fbh,09bh,0fah,0e0h,02eh,000h	;bff1
; 171: Y que él iba a comprobarlo.
mensaje_171:
	defb 0a2h,09fh,0fah,086h,020h,09ch,0f7h,0edh,0deh,0e6h,092h,098h,020h,0e4h,020h,0b9h	;bffe   「それを しらべにいく と ゲンさんは かいています
	defb 0deh,0ddh,09bh,0fdh,0eah,020h,096h,092h,0e3h,092h,0efh,09dh,000h	;c00e
; 172: Por aquí no hay nadie así.
mensaje_172:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e6h,020h,09fh,0fdh,0e5h,0ebh,0e4h,0eah,020h,092h	;c01b   「このあたりに そんなひとは いませんが..
	defb 0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;c02b
; 173: ¡Jefe! Un amigo de la policía de Hokkaido me avisa: arriba empiezan a apretar para que cerremos el caso.
mensaje_173:
	defb 0a2h,0ceh,0deh,0bdh,08fh,021h,020h,092h,0efh,020h,0eeh,08fh,096h,092h,0e4h,0deh	;c033   「ボスっ! いま ほっかいどうけいの ともだちから れんらくがあり じけんの そうさを うちきるよう うえから あつりょくが かかりはじめたと しらせてくれました
	defb 093h,099h,092h,0e9h,020h,0e4h,0f3h,0e0h,0deh,0e1h,096h,0f7h,020h,0fah,0fdh,0f7h	;c043
	defb 098h,096h,0deh,091h,0f8h,020h,09ch,0deh,099h,0fdh,0e9h,020h,09fh,093h,09bh,086h	;c053
	defb 020h,093h,0e1h,097h,0f9h,0f6h,093h,020h,093h,094h,096h,0f7h,020h,091h,0e2h,0f8h	;c063
	defb 08eh,098h,096h,0deh,020h,096h,096h,0f8h,0eah,09ch,0deh,0f2h,0e0h,0e4h,020h,09ch	;c073
	defb 0f7h,09eh,0e3h,098h,0fah,0efh,09ch,0e0h,000h	;c083
; 174: Parece que pronto llegará la orden de cerrar el caso. ¡Jefe!
mensaje_174:
	defb 0a2h,092h,09dh,0deh,0fah,020h,0eeh,0fdh,096h,098h,0e3h,097h,0e5h,020h,09fh,093h	;c08c   「いずれ ほんかくてきな そうさ ちゅうし めいれいが はつれいされそうです.ボスっ!
	defb 09bh,020h,0e1h,08dh,093h,09ch,020h,0f2h,092h,0fah,092h,096h,0deh,020h,0eah,0e2h	;c09c
	defb 0fah,092h,09bh,0fah,09fh,093h,0e3h,0deh,09dh,02eh,0ceh,0deh,0bdh,08fh,021h,000h	;c0ac
; 175: ¡Jefe! Ya ha llegado la orden de cerrar el caso. Y a mí me mandan a una comisaría de pueblo, en Wakkanai.
mensaje_175:
	defb 0a2h,0ceh,0deh,0bdh,021h,020h,0e2h,092h,0e6h,020h,09ah,0e9h,020h,09ch,0deh,099h	;c0bc   「ボス! ついに この じけんの そうさ ちゅうし めいれいが はつれいされました.しかも ボクは わっかないの はしゅつじょきんむに てんぞくだそうです
	defb 0fdh,0e9h,020h,09fh,093h,09bh,020h,0e1h,08dh,093h,09ch,020h,0f2h,092h,0fah,092h	;c0cc
	defb 096h,0deh,020h,0eah,0e2h,0fah,092h,09bh,0fah,0efh,09ch,0e0h,02eh,09ch,096h,0f3h	;c0dc
	defb 020h,0ceh,0deh,0b8h,0eah,020h,0fch,08fh,096h,0e5h,092h,0e9h,020h,0eah,09ch,08dh	;c0ec
	defb 0e2h,09ch,0deh,08eh,097h,0fdh,0f1h,0e6h,020h,0e3h,0fdh,09fh,0deh,098h,0e0h,0deh	;c0fc
	defb 09fh,093h,0e3h,0deh,09dh,000h	;c10c
; 176: Pero hasta que entre en vigor nos queda algo de tiempo. Si lo resolvemos antes... ¡Jefe!
mensaje_176:
	defb 0a2h,0e3h,0deh,0f3h,020h,09ch,0deh,0fah,092h,096h,0deh,020h,09ah,093h,0f8h,08eh	;c112   「でも じれいが こうりょくを はっする まで まだ すこし じかんがあります.それまでに じけんを かいけつして しまえば... ボス!
	defb 098h,086h,020h,0eah,08fh,09dh,0f9h,020h,0efh,0e3h,0deh,020h,0efh,0e0h,0deh,020h	;c122
	defb 09dh,09ah,09ch,020h,09ch,0deh,096h,0fdh,096h,0deh,091h,0f8h,0efh,09dh,02eh,09fh	;c132
	defb 0fah,0efh,0e3h,0deh,0e6h,020h,09ch,0deh,099h,0fdh,086h,020h,096h,092h,099h,0e2h	;c142
	defb 09ch,0e3h,020h,09ch,0efh,094h,0eah,0deh,02eh,02eh,02eh,020h,0ceh,0deh,0bdh,021h	;c152
	defb 000h	;c162
mensaje_177:
	defb 000h	;c163   vacio
mensaje_178:
	defb 000h	;c164   vacio
mensaje_179:
	defb 030h,030h,060h,000h	;c165   no lo pide nadie
mensaje_180:
	defb 000h	;c169   vacio
mensaje_181:
	defb 000h	;c16a   vacio
mensaje_182:
	defb 07ch,000h	;c16b   no lo pide nadie
mensaje_183:
	defb 000h	;c16d   vacio
mensaje_184:
	defb 000h	;c16e   vacio
mensaje_185:
	defb 000h	;c16f   vacio
mensaje_186:
	defb 000h	;c170   vacio
mensaje_187:
	defb 000h	;c171   vacio
mensaje_188:
	defb 000h	;c172   vacio
mensaje_189:
	defb 000h	;c173   vacio
mensaje_190:
	defb 000h	;c174   vacio
mensaje_191:
	defb 060h,060h,000h	;c175   no lo pide nadie
mensaje_192:
	defb 000h	;c178   vacio
mensaje_193:
	defb 00ch,01ch,038h,070h,0e0h,0c0h,000h	;c179   no lo pide nadie
mensaje_194:
	defb 038h,04ch,0c6h,0c6h,0c6h,064h,038h,000h	;c180   no lo pide nadie
mensaje_195:
	defb 018h,038h,018h,018h,018h,018h,07eh,000h	;c188   no lo pide nadie
mensaje_196:
	defb 07ch,0c6h,00eh,03ch,070h,0e0h,0feh,000h	;c190   no lo pide nadie
mensaje_197:
	defb 07eh,00ch,018h,03ch,006h,0c6h,07ch,000h	;c198   no lo pide nadie
mensaje_198:
	defb 01ch,03ch,06ch,0cch,0feh,00ch,00ch,000h	;c1a0   no lo pide nadie
mensaje_199:
	defb 0fch,0c0h,0fch,006h,006h,0c6h,07ch,000h	;c1a8   no lo pide nadie
mensaje_200:
	defb 03ch,060h,0c0h,0fch,0c6h,0c6h,07ch,000h	;c1b0   no lo pide nadie
mensaje_201:
	defb 0feh,0c6h,00ch,018h,030h,030h,030h,000h	;c1b8   no lo pide nadie
mensaje_202:
	defb 078h,0c4h,0e4h,078h,09eh,086h,07ch,000h	;c1c0   no lo pide nadie
mensaje_203:
	defb 07ch,0c6h,0c6h,07eh,006h,00ch,078h,000h	;c1c8   no lo pide nadie
mensaje_204:
	defb 000h	;c1d0   vacio
mensaje_205:
	defb 018h,018h,000h	;c1d1   no lo pide nadie
mensaje_206:
	defb 000h	;c1d4   vacio
mensaje_207:
	defb 018h,018h,000h	;c1d5   no lo pide nadie
mensaje_208:
	defb 000h	;c1d8   vacio
mensaje_209:
	defb 018h,018h,000h	;c1d9   no lo pide nadie
mensaje_210:
	defb 000h	;c1dc   vacio
mensaje_211:
	defb 018h,018h,010h,01eh,038h,070h,0e0h,070h,038h,01eh,000h	;c1dd   no lo pide nadie
mensaje_212:
	defb 000h	;c1e8   vacio
mensaje_213:
	defb 000h	;c1e9   vacio
mensaje_214:
	defb 07ch,000h	;c1ea   no lo pide nadie
mensaje_215:
	defb 000h	;c1ec   vacio
mensaje_216:
	defb 07ch,000h	;c1ed   no lo pide nadie
mensaje_217:
	defb 000h	;c1ef   vacio
mensaje_218:
	defb 0f0h,038h,01ch,00eh,01ch,038h,0f0h,000h	;c1f0   no lo pide nadie
mensaje_219:
	defb 07ch,0c6h,006h,01ch,030h,000h	;c1f8   no lo pide nadie
mensaje_220:
	defb 030h,000h	;c1fe   no lo pide nadie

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
	defb 01eh,000h,05ah,000h,001h	;c448

; Casi todo, relleno
resto_2:
	defb 020h,040h,000h,020h,0a8h,070h,020h,070h,0a8h,020h,000h,000h,020h,020h,0f8h,020h	;c44d
	defb 020h,000h,000h,000h,000h,000h,000h,000h,020h,020h,040h,000h,000h,000h,078h,000h	;c45d
	defb 000h,000h,000h,000h,000h,000h,000h,000h,060h,060h,000h,000h,000h,008h,010h,020h	;c46d
	defb 040h,080h,000h,070h,088h,098h,0a8h,0c8h,088h,070h,000h,020h,060h,0a0h,020h,020h	;c47d
	defb 020h,0f8h,000h,070h,088h,008h,010h,060h,080h,0f8h,000h,070h,088h,008h,030h,008h	;c48d
	defb 088h,070h,000h,010h,030h,050h,090h,0f8h,010h,010h,000h,0f8h,080h,0e0h,010h,008h	;c49d
	defb 010h,0e0h,000h,030h,040h,080h,0f0h,088h,088h,070h,000h,0f8h,088h,010h,020h,020h	;c4ad
	defb 020h,020h,000h,070h,088h,088h,070h,088h,088h,070h,000h,070h,088h,088h,078h,008h	;c4bd
	defb 010h,060h,000h,000h,000h,020h,000h,000h,020h,000h,000h,000h,000h,020h,000h,000h	;c4cd
	defb 020h,020h,040h,018h,030h,060h,0c0h,060h,030h,018h,000h,000h,000h,0f8h,000h,0f8h	;c4dd
	defb 000h,000h,000h,0c0h,060h,030h,018h,030h,060h,0c0h,000h,070h,088h,008h,010h,020h	;c4ed
	defb 000h,020h,000h	;c4fd

; ===== LOS DIBUJOS: listas de ordenes, que empiezan todas con su color =====

; En el coche, con las novedades
dibujo_c500:
	defb 0fch,00fh	;c500   color 15
	defb 0fah,008h,008h,08fh,077h	;c502   rectangulo lleno de 8,8 a 143,119
	defb 0fch,007h	;c507   color 7
	defb 0feh,050h,008h,05ch,00ah	;c509   linea de 80,8 a 92,10
	defb 07ch,033h	;c50e   sigue hasta 124,51
	defb 07ch,037h	;c510   sigue hasta 124,55
	defb 07fh,037h	;c512   sigue hasta 127,55
	defb 07fh,033h	;c514   sigue hasta 127,51
	defb 08fh,016h	;c516   sigue hasta 143,22
	defb 08fh,008h	;c518   sigue hasta 143,8
	defb 050h,008h	;c51a   sigue hasta 80,8
	defb 0f9h,078h,014h,007h	;c51c   rellena desde 120,20 con el color 7
	defb 0fch,001h	;c520   color 1
	defb 0feh,00ch,01ah,02fh,015h	;c522   linea de 12,26 a 47,21
	defb 035h,03dh	;c527   sigue hasta 53,61
	defb 008h,044h	;c529   sigue hasta 8,68
	defb 008h,02dh	;c52b   sigue hasta 8,45
	defb 00ch,01ah	;c52d   sigue hasta 12,26
	defb 0feh,03fh,048h,03fh,041h	;c52f   linea de 63,72 a 63,65
	defb 039h,03ch	;c534   sigue hasta 57,60
	defb 032h,015h	;c536   sigue hasta 50,21
	defb 057h,00eh	;c538   sigue hasta 87,14
	defb 073h,032h	;c53a   sigue hasta 115,50
	defb 073h,069h	;c53c   sigue hasta 115,105
	defb 0feh,008h,052h,008h,063h	;c53e   linea de 8,82 a 8,99
	defb 012h,066h	;c543   sigue hasta 18,102
	defb 018h,073h	;c545   sigue hasta 24,115
	defb 018h,077h	;c547   sigue hasta 24,119
	defb 02fh,077h	;c549   sigue hasta 47,119
	defb 03fh,073h	;c54b   sigue hasta 63,115
	defb 03fh,053h	;c54d   sigue hasta 63,83
	defb 03fh,048h	;c54f   sigue hasta 63,72
	defb 008h,052h	;c551   sigue hasta 8,82
	defb 0f9h,01eh,05ah,001h	;c553   rellena desde 30,90 con el color 1
	defb 0feh,044h,077h,07ch,06dh	;c557   linea de 68,119 a 124,109
	defb 0feh,08fh,024h,086h,035h	;c55c   linea de 143,36 a 134,53
	defb 08fh,035h	;c561   sigue hasta 143,53
	defb 0fch,00eh	;c563   color 14
	defb 0fah,080h,039h,08fh,06dh	;c565   rectangulo lleno de 128,57 a 143,109
	defb 0fch,006h	;c56a   color 6
	defb 0feh,008h,008h,008h,00dh	;c56c   linea de 8,8 a 8,13
	defb 00ah,00eh	;c571   sigue hasta 10,14
	defb 00eh,00eh	;c573   sigue hasta 14,14
	defb 013h,00bh	;c575   sigue hasta 19,11
	defb 013h,008h	;c577   sigue hasta 19,8
	defb 008h,008h	;c579   sigue hasta 8,8
	defb 0f9h,00eh,00ah,006h	;c57b   rellena desde 14,10 con el color 6
	defb 0fch,00eh	;c57f   color 14
	defb 0feh,040h,064h,040h,073h	;c581   linea de 64,100 a 64,115
	defb 063h,06dh	;c586   sigue hasta 99,109
	defb 063h,05fh	;c588   sigue hasta 99,95
	defb 040h,064h	;c58a   sigue hasta 64,100
	defb 0f9h,050h,069h,00eh	;c58c   rellena desde 80,105 con el color 14
	defb 0fch,004h	;c590   color 4
	defb 0feh,06dh,077h,06ch,062h	;c592   linea de 109,119 a 108,98
	defb 06ah,05fh	;c597   sigue hasta 106,95
	defb 059h,063h	;c599   sigue hasta 89,99
	defb 050h,064h	;c59b   sigue hasta 80,100
	defb 04bh,066h	;c59d   sigue hasta 75,102
	defb 040h,064h	;c59f   sigue hasta 64,100
	defb 040h,041h	;c5a1   sigue hasta 64,65
	defb 03ah,03ch	;c5a3   sigue hasta 58,60
	defb 038h,034h	;c5a5   sigue hasta 56,52
	defb 04ch,028h	;c5a7   sigue hasta 76,40
	defb 05ah,028h	;c5a9   sigue hasta 90,40
	defb 067h,028h	;c5ab   sigue hasta 103,40
	defb 076h,032h	;c5ad   sigue hasta 118,50
	defb 07fh,03eh	;c5af   sigue hasta 127,62
	defb 08bh,044h	;c5b1   sigue hasta 139,68
	defb 08bh,04bh	;c5b3   sigue hasta 139,75
	defb 084h,04dh	;c5b5   sigue hasta 132,77
	defb 078h,047h	;c5b7   sigue hasta 120,71
	defb 06eh,043h	;c5b9   sigue hasta 110,67
	defb 06bh,03fh	;c5bb   sigue hasta 107,63
	defb 061h,04dh	;c5bd   sigue hasta 97,77
	defb 072h,04ch	;c5bf   sigue hasta 114,76
	defb 078h,050h	;c5c1   sigue hasta 120,80
	defb 07bh,059h	;c5c3   sigue hasta 123,89
	defb 07dh,077h	;c5c5   sigue hasta 125,119
	defb 06dh,077h	;c5c7   sigue hasta 109,119
	defb 0f9h,050h,03ch,004h	;c5c9   rellena desde 80,60 con el color 4
	defb 0fch,001h	;c5cd   color 1
	defb 0feh,05ah,027h,059h,017h	;c5cf   linea de 90,39 a 89,23
	defb 05fh,011h	;c5d4   sigue hasta 95,17
	defb 065h,00dh	;c5d6   sigue hasta 101,13
	defb 069h,00dh	;c5d8   sigue hasta 105,13
	defb 06eh,00fh	;c5da   sigue hasta 110,15
	defb 06fh,012h	;c5dc   sigue hasta 111,18
	defb 073h,013h	;c5de   sigue hasta 115,19
	defb 076h,01ah	;c5e0   sigue hasta 118,26
	defb 076h,01dh	;c5e2   sigue hasta 118,29
	defb 070h,025h	;c5e4   sigue hasta 112,37
	defb 067h,02ch	;c5e6   sigue hasta 103,44
	defb 05ah,027h	;c5e8   sigue hasta 90,39
	defb 0f9h,064h,01eh,001h	;c5ea   rellena desde 100,30 con el color 1
	defb 0f9h,05dh,01eh,001h	;c5ee   rellena desde 93,30 con el color 1
	defb 0fch,00bh	;c5f2   color 11
	defb 0feh,08ch,043h,08fh,046h	;c5f4   linea de 140,67 a 143,70
	defb 08fh,04dh	;c5f9   sigue hasta 143,77
	defb 08ch,04bh	;c5fb   sigue hasta 140,75
	defb 08ch,043h	;c5fd   sigue hasta 140,67
	defb 0f9h,08dh,049h,00bh	;c5ff   rellena desde 141,73 con el color 11
	defb 0fch,007h	;c603   color 7
	defb 0feh,062h,04dh,064h,05eh	;c605   linea de 98,77 a 100,94
	defb 054h,064h	;c60a   sigue hasta 84,100
	defb 0ffh	;c60c   fin

; La señora del lago Kussharo
dibujo_c60d:
	defb 0fch,007h	;c60d   color 7
	defb 0fah,008h,008h,08fh,077h	;c60f   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ah	;c614   color 10
	defb 0fah,008h,028h,08fh,077h	;c616   rectangulo lleno de 8,40 a 143,119
	defb 0fch,00ch	;c61b   color 12
	defb 0feh,08fh,017h,085h,015h	;c61d   linea de 143,23 a 133,21
	defb 075h,00fh	;c622   sigue hasta 117,15
	defb 06fh,00dh	;c624   sigue hasta 111,13
	defb 063h,00eh	;c626   sigue hasta 99,14
	defb 047h,015h	;c628   sigue hasta 71,21
	defb 047h,027h	;c62a   sigue hasta 71,39
	defb 08fh,027h	;c62c   sigue hasta 143,39
	defb 08fh,017h	;c62e   sigue hasta 143,23
	defb 0fah,047h,019h,08fh,027h	;c630   rectangulo lleno de 71,25 a 143,39
	defb 0f9h,069h,012h,00ch	;c635   rellena desde 105,18 con el color 12
	defb 0fch,003h	;c639   color 3
	defb 0feh,08fh,024h,083h,021h	;c63b   linea de 143,36 a 131,33
	defb 075h,024h	;c640   sigue hasta 117,36
	defb 068h,023h	;c642   sigue hasta 104,35
	defb 05dh,022h	;c644   sigue hasta 93,34
	defb 050h,025h	;c646   sigue hasta 80,37
	defb 050h,027h	;c648   sigue hasta 80,39
	defb 08fh,027h	;c64a   sigue hasta 143,39
	defb 08fh,024h	;c64c   sigue hasta 143,36
	defb 0f9h,064h,026h,003h	;c64e   rellena desde 100,38 con el color 3
	defb 0fch,005h	;c652   color 5
	defb 0feh,08fh,028h,042h,028h	;c654   linea de 143,40 a 66,40
	defb 042h,049h	;c659   sigue hasta 66,73
	defb 059h,04fh	;c65b   sigue hasta 89,79
	defb 08fh,058h	;c65d   sigue hasta 143,88
	defb 08fh,028h	;c65f   sigue hasta 143,40
	defb 0fah,042h,028h,08fh,049h	;c661   rectangulo lleno de 66,40 a 143,73
	defb 0f9h,08ch,04bh,005h	;c666   rellena desde 140,75 con el color 5
	defb 0fch,00ch	;c66a   color 12
	defb 0feh,008h,031h,00ch,035h	;c66c   linea de 8,49 a 12,53
	defb 010h,036h	;c671   sigue hasta 16,54
	defb 01bh,036h	;c673   sigue hasta 27,54
	defb 025h,033h	;c675   sigue hasta 37,51
	defb 02fh,033h	;c677   sigue hasta 47,51
	defb 037h,02dh	;c679   sigue hasta 55,45
	defb 037h,015h	;c67b   sigue hasta 55,21
	defb 039h,00eh	;c67d   sigue hasta 57,14
	defb 032h,008h	;c67f   sigue hasta 50,8
	defb 008h,008h	;c681   sigue hasta 8,8
	defb 008h,031h	;c683   sigue hasta 8,49
	defb 0f9h,014h,014h,00ch	;c685   rellena desde 20,20 con el color 12
	defb 0fch,00dh	;c689   color 13
	defb 0feh,008h,055h,00ch,04eh	;c68b   linea de 8,85 a 12,78
	defb 00eh,048h	;c690   sigue hasta 14,72
	defb 010h,036h	;c692   sigue hasta 16,54
	defb 011h,024h	;c694   sigue hasta 17,36
	defb 00fh,01eh	;c696   sigue hasta 15,30
	defb 00ch,018h	;c698   sigue hasta 12,24
	defb 00ch,016h	;c69a   sigue hasta 12,22
	defb 015h,01eh	;c69c   sigue hasta 21,30
	defb 014h,016h	;c69e   sigue hasta 20,22
	defb 017h,016h	;c6a0   sigue hasta 23,22
	defb 019h,01dh	;c6a2   sigue hasta 25,29
	defb 020h,017h	;c6a4   sigue hasta 32,23
	defb 028h,012h	;c6a6   sigue hasta 40,18
	defb 02ah,013h	;c6a8   sigue hasta 42,19
	defb 025h,01ah	;c6aa   sigue hasta 37,26
	defb 01fh,026h	;c6ac   sigue hasta 31,38
	defb 020h,036h	;c6ae   sigue hasta 32,54
	defb 021h,04eh	;c6b0   sigue hasta 33,78
	defb 022h,04eh	;c6b2   sigue hasta 34,78
	defb 023h,05eh	;c6b4   sigue hasta 35,94
	defb 008h,05eh	;c6b6   sigue hasta 8,94
	defb 008h,055h	;c6b8   sigue hasta 8,85
	defb 0f9h,014h,028h,00dh	;c6ba   rellena desde 20,40 con el color 13
	defb 0fch,00fh	;c6be   color 15
	defb 0feh,014h,047h,024h,046h	;c6c0   linea de 20,71 a 36,70
	defb 024h,061h	;c6c5   sigue hasta 36,97
	defb 020h,061h	;c6c7   sigue hasta 32,97
	defb 020h,058h	;c6c9   sigue hasta 32,88
	defb 018h,058h	;c6cb   sigue hasta 24,88
	defb 018h,062h	;c6cd   sigue hasta 24,98
	defb 014h,062h	;c6cf   sigue hasta 20,98
	defb 014h,047h	;c6d1   sigue hasta 20,71
	defb 0f9h,017h,048h,00fh	;c6d3   rellena desde 23,72 con el color 15
	defb 0f9h,023h,048h,00fh	;c6d7   rellena desde 35,72 con el color 15
	defb 0f9h,023h,060h,00fh	;c6db   rellena desde 35,96 con el color 15
	defb 0fch,00eh	;c6df   color 14
	defb 0feh,024h,077h,02ah,057h	;c6e1   linea de 36,119 a 42,87
	defb 02eh,054h	;c6e6   sigue hasta 46,84
	defb 042h,04eh	;c6e8   sigue hasta 66,78
	defb 04dh,04eh	;c6ea   sigue hasta 77,78
	defb 05fh,053h	;c6ec   sigue hasta 95,83
	defb 067h,059h	;c6ee   sigue hasta 103,89
	defb 06eh,077h	;c6f0   sigue hasta 110,119
	defb 024h,077h	;c6f2   sigue hasta 36,119
	defb 0fah,02dh,058h,062h,077h	;c6f4   rectangulo lleno de 45,88 a 98,119
	defb 0f9h,028h,06eh,00eh	;c6f9   rellena desde 40,110 con el color 14
	defb 0fch,001h	;c6fd   color 1
	defb 0feh,03dh,048h,037h,046h	;c6ff   linea de 61,72 a 55,70
	defb 030h,041h	;c704   sigue hasta 48,65
	defb 02eh,039h	;c706   sigue hasta 46,57
	defb 02eh,02fh	;c708   sigue hasta 46,47
	defb 02fh,025h	;c70a   sigue hasta 47,37
	defb 036h,01bh	;c70c   sigue hasta 54,27
	defb 03bh,015h	;c70e   sigue hasta 59,21
	defb 03fh,014h	;c710   sigue hasta 63,20
	defb 045h,014h	;c712   sigue hasta 69,20
	defb 04bh,013h	;c714   sigue hasta 75,19
	defb 054h,015h	;c716   sigue hasta 84,21
	defb 05ah,01ah	;c718   sigue hasta 90,26
	defb 05dh,01eh	;c71a   sigue hasta 93,30
	defb 05fh,023h	;c71c   sigue hasta 95,35
	defb 060h,028h	;c71e   sigue hasta 96,40
	defb 05fh,031h	;c720   sigue hasta 95,49
	defb 05fh,040h	;c722   sigue hasta 95,64
	defb 05ah,04ah	;c724   sigue hasta 90,74
	defb 051h,04ah	;c726   sigue hasta 81,74
	defb 03dh,048h	;c728   sigue hasta 61,72
	defb 0fah,035h,020h,05ah,042h	;c72a   rectangulo lleno de 53,32 a 90,66
	defb 0f9h,034h,020h,001h	;c72f   rellena desde 52,32 con el color 1
	defb 0fch,00bh	;c733   color 11
	defb 0feh,040h,04fh,040h,04bh	;c735   linea de 64,79 a 64,75
	defb 03dh,048h	;c73a   sigue hasta 61,72
	defb 039h,044h	;c73c   sigue hasta 57,68
	defb 036h,03dh	;c73e   sigue hasta 54,61
	defb 036h,034h	;c740   sigue hasta 54,52
	defb 039h,02fh	;c742   sigue hasta 57,47
	defb 03dh,029h	;c744   sigue hasta 61,41
	defb 03fh,023h	;c746   sigue hasta 63,35
	defb 045h,02ah	;c748   sigue hasta 69,42
	defb 050h,030h	;c74a   sigue hasta 80,48
	defb 058h,032h	;c74c   sigue hasta 88,50
	defb 058h,03dh	;c74e   sigue hasta 88,61
	defb 055h,043h	;c750   sigue hasta 85,67
	defb 051h,049h	;c752   sigue hasta 81,73
	defb 04dh,04bh	;c754   sigue hasta 77,75
	defb 04dh,04fh	;c756   sigue hasta 77,79
	defb 040h,04fh	;c758   sigue hasta 64,79
	defb 0f9h,03ch,03ch,00bh	;c75a   rellena desde 60,60 con el color 11
	defb 0fch,001h	;c75e   color 1
	defb 0feh,039h,033h,03ch,032h	;c760   linea de 57,51 a 60,50
	defb 040h,032h	;c765   sigue hasta 64,50
	defb 042h,034h	;c767   sigue hasta 66,52
	defb 0feh,04ah,034h,04dh,032h	;c769   linea de 74,52 a 77,50
	defb 051h,032h	;c76e   sigue hasta 81,50
	defb 054h,034h	;c770   sigue hasta 84,52
	defb 0feh,03bh,036h,03ch,035h	;c772   linea de 59,54 a 60,53
	defb 040h,035h	;c777   sigue hasta 64,53
	defb 041h,036h	;c779   sigue hasta 65,54
	defb 0feh,04ch,036h,04dh,035h	;c77b   linea de 76,54 a 77,53
	defb 051h,035h	;c780   sigue hasta 81,53
	defb 052h,036h	;c782   sigue hasta 82,54
	defb 0fah,03dh,035h,03fh,038h	;c784   rectangulo lleno de 61,53 a 63,56
	defb 0fah,04eh,035h,050h,038h	;c789   rectangulo lleno de 78,53 a 80,56
	defb 0feh,045h,03fh,046h,040h	;c78e   linea de 69,63 a 70,64
	defb 047h,040h	;c793   sigue hasta 71,64
	defb 0fch,006h	;c795   color 6
	defb 0feh,044h,044h,046h,046h	;c797   linea de 68,68 a 70,70
	defb 047h,046h	;c79c   sigue hasta 71,70
	defb 049h,044h	;c79e   sigue hasta 73,68
	defb 044h,044h	;c7a0   sigue hasta 68,68
	defb 0fch,009h	;c7a2   color 9
	defb 0feh,031h,077h,034h,05fh	;c7a4   linea de 49,119 a 52,95
	defb 03bh,051h	;c7a9   sigue hasta 59,81
	defb 03fh,050h	;c7ab   sigue hasta 63,80
	defb 03dh,05ah	;c7ad   sigue hasta 61,90
	defb 051h,05ah	;c7af   sigue hasta 81,90
	defb 04fh,04fh	;c7b1   sigue hasta 79,79
	defb 054h,050h	;c7b3   sigue hasta 84,80
	defb 05bh,05fh	;c7b5   sigue hasta 91,95
	defb 05ch,077h	;c7b7   sigue hasta 92,119
	defb 031h,077h	;c7b9   sigue hasta 49,119
	defb 0f9h,04ah,064h,009h	;c7bb   rellena desde 74,100 con el color 9
	defb 0fch,003h	;c7bf   color 3
	defb 0fah,03dh,06ah,04eh,074h	;c7c1   rectangulo lleno de 61,106 a 78,116
	defb 0ffh	;c7c6   fin

; Las termas de Wagoto, por dentro
dibujo_c7c7:
	defb 0fch,00ah	;c7c7   color 10
	defb 0fah,008h,008h,08fh,077h	;c7c9   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00eh	;c7ce   color 14
	defb 0feh,008h,058h,02dh,041h	;c7d0   linea de 8,88 a 45,65
	defb 02dh,077h	;c7d5   sigue hasta 45,119
	defb 008h,077h	;c7d7   sigue hasta 8,119
	defb 008h,058h	;c7d9   sigue hasta 8,88
	defb 0f9h,014h,05ah,00eh	;c7db   rellena desde 20,90 con el color 14
	defb 0fah,02dh,041h,08fh,077h	;c7df   rectangulo lleno de 45,65 a 143,119
	defb 0fch,005h	;c7e4   color 5
	defb 0fah,038h,00eh,048h,025h	;c7e6   rectangulo lleno de 56,14 a 72,37
	defb 0fah,04bh,00eh,05bh,025h	;c7eb   rectangulo lleno de 75,14 a 91,37
	defb 0fah,05eh,00eh,06eh,025h	;c7f0   rectangulo lleno de 94,14 a 110,37
	defb 0feh,008h,00fh,023h,00eh	;c7f5   linea de 8,15 a 35,14
	defb 023h,026h	;c7fa   sigue hasta 35,38
	defb 008h,02eh	;c7fc   sigue hasta 8,46
	defb 008h,00fh	;c7fe   sigue hasta 8,15
	defb 0f9h,014h,01eh,005h	;c800   rellena desde 20,30 con el color 5
	defb 0fch,00ah	;c804   color 10
	defb 0fah,017h,00dh,018h,031h	;c806   rectangulo lleno de 23,13 a 24,49
	defb 0fch,00dh	;c80b   color 13
	defb 0feh,02dh,008h,02dh,040h	;c80d   linea de 45,8 a 45,64
	defb 0feh,078h,008h,078h,040h	;c812   linea de 120,8 a 120,64
	defb 0feh,07dh,008h,07dh,040h	;c817   linea de 125,8 a 125,64
	defb 0feh,082h,008h,082h,040h	;c81c   linea de 130,8 a 130,64
	defb 0feh,087h,008h,087h,040h	;c821   linea de 135,8 a 135,64
	defb 0feh,08ch,008h,08ch,040h	;c826   linea de 140,8 a 140,64
	defb 0feh,073h,008h,073h,040h	;c82b   linea de 115,8 a 115,64
	defb 0fch,007h	;c830   color 7
	defb 0feh,031h,077h,04eh,050h	;c832   linea de 49,119 a 78,80
	defb 08fh,050h	;c837   sigue hasta 143,80
	defb 08fh,077h	;c839   sigue hasta 143,119
	defb 031h,077h	;c83b   sigue hasta 49,119
	defb 0fah,04eh,050h,08fh,077h	;c83d   rectangulo lleno de 78,80 a 143,119
	defb 0f9h,046h,06eh,007h	;c842   rellena desde 70,110 con el color 7
	defb 0fch,00fh	;c846   color 15
	defb 0feh,055h,03bh,053h,045h	;c848   linea de 85,59 a 83,69
	defb 05ah,04ch	;c84d   sigue hasta 90,76
	defb 058h,052h	;c84f   sigue hasta 88,82
	defb 0feh,074h,03fh,072h,043h	;c851   linea de 116,63 a 114,67
	defb 076h,048h	;c856   sigue hasta 118,72
	defb 075h,04dh	;c858   sigue hasta 117,77
	defb 0feh,08ch,047h,08bh,04ch	;c85a   linea de 140,71 a 139,76
	defb 08eh,052h	;c85f   sigue hasta 142,82
	defb 0ffh	;c861   fin

; Gen, muerto en las termas
dibujo_c862:
	defb 0fch,00bh	;c862   color 11
	defb 0feh,053h,05fh,053h,069h	;c864   linea de 83,95 a 83,105
	defb 057h,06ah	;c869   sigue hasta 87,106
	defb 064h,06bh	;c86b   sigue hasta 100,107
	defb 067h,06ah	;c86d   sigue hasta 103,106
	defb 086h,06ah	;c86f   sigue hasta 134,106
	defb 08fh,06dh	;c871   sigue hasta 143,109
	defb 08fh,05eh	;c873   sigue hasta 143,94
	defb 08dh,05ch	;c875   sigue hasta 141,92
	defb 084h,05bh	;c877   sigue hasta 132,91
	defb 080h,05ch	;c879   sigue hasta 128,92
	defb 07ah,05ch	;c87b   sigue hasta 122,92
	defb 06eh,05ah	;c87d   sigue hasta 110,90
	defb 063h,05bh	;c87f   sigue hasta 99,91
	defb 061h,05fh	;c881   sigue hasta 97,95
	defb 05bh,05ch	;c883   sigue hasta 91,92
	defb 054h,05eh	;c885   sigue hasta 84,94
	defb 053h,05fh	;c887   sigue hasta 83,95
	defb 0f9h,06eh,064h,00bh	;c889   rellena desde 110,100 con el color 11
	defb 0fch,001h	;c88d   color 1
	defb 0feh,053h,05fh,053h,069h	;c88f   linea de 83,95 a 83,105
	defb 057h,06ah	;c894   sigue hasta 87,106
	defb 058h,066h	;c896   sigue hasta 88,102
	defb 05bh,066h	;c898   sigue hasta 91,102
	defb 05bh,063h	;c89a   sigue hasta 91,99
	defb 05eh,062h	;c89c   sigue hasta 94,98
	defb 05fh,066h	;c89e   sigue hasta 95,102
	defb 062h,065h	;c8a0   sigue hasta 98,101
	defb 062h,05fh	;c8a2   sigue hasta 98,95
	defb 05bh,05ch	;c8a4   sigue hasta 91,92
	defb 054h,05eh	;c8a6   sigue hasta 84,94
	defb 053h,05fh	;c8a8   sigue hasta 83,95
	defb 0f9h,05ah,05fh,001h	;c8aa   rellena desde 90,95 con el color 1
	defb 0feh,085h,062h,089h,061h	;c8ae   linea de 133,98 a 137,97
	defb 08fh,064h	;c8b3   sigue hasta 143,100
	defb 0fch,004h	;c8b5   color 4
	defb 0feh,02bh,04ah,01eh,05ah	;c8b7   linea de 43,74 a 30,90
	defb 01eh,060h	;c8bc   sigue hasta 30,96
	defb 030h,060h	;c8be   sigue hasta 48,96
	defb 03bh,04fh	;c8c0   sigue hasta 59,79
	defb 03bh,04ah	;c8c2   sigue hasta 59,74
	defb 039h,04ah	;c8c4   sigue hasta 57,74
	defb 037h,049h	;c8c6   sigue hasta 55,73
	defb 02eh,049h	;c8c8   sigue hasta 46,73
	defb 02ch,04ah	;c8ca   sigue hasta 44,74
	defb 02bh,04ah	;c8cc   sigue hasta 43,74
	defb 0f9h,028h,05ah,004h	;c8ce   rellena desde 40,90 con el color 4
	defb 0fch,005h	;c8d2   color 5
	defb 0feh,01eh,05ah,02dh,05ah	;c8d4   linea de 30,90 a 45,90
	defb 037h,04ah	;c8d9   sigue hasta 55,74
	defb 0ffh	;c8db   fin

; Los nombres de la pared
dibujo_c8dc:
	defb 0fch,00ah	;c8dc   color 10
	defb 0fah,008h,008h,08fh,077h	;c8de   rectangulo lleno de 8,8 a 143,119
	defb 0fch,001h	;c8e3   color 1
	defb 0feh,015h,008h,015h,077h	;c8e5   linea de 21,8 a 21,119
	defb 0feh,05dh,008h,05dh,077h	;c8ea   linea de 93,8 a 93,119
	defb 0feh,065h,00eh,064h,027h	;c8ef   linea de 101,14 a 100,39
	defb 067h,024h	;c8f4   sigue hasta 103,36
	defb 069h,02bh	;c8f6   sigue hasta 105,43
	defb 06ch,028h	;c8f8   sigue hasta 108,40
	defb 06eh,030h	;c8fa   sigue hasta 110,48
	defb 071h,02ah	;c8fc   sigue hasta 113,42
	defb 071h,016h	;c8fe   sigue hasta 113,22
	defb 06eh,012h	;c900   sigue hasta 110,18
	defb 06ch,015h	;c902   sigue hasta 108,21
	defb 068h,015h	;c904   sigue hasta 104,21
	defb 065h,00eh	;c906   sigue hasta 101,14
	defb 0f9h,06eh,01eh,001h	;c908   rellena desde 110,30 con el color 1
	defb 0feh,019h,041h,00dh,05bh	;c90c   linea de 25,65 a 13,91
	defb 031h,04eh	;c911   sigue hasta 49,78
	defb 01bh,042h	;c913   sigue hasta 27,66
	defb 027h,072h	;c915   sigue hasta 39,114
	defb 0feh,014h,05ch,01bh,05ah	;c917   linea de 20,92 a 27,90
	defb 0feh,017h,05ah,017h,05dh	;c91c   linea de 23,90 a 23,93
	defb 0feh,01ah,058h,01ah,05fh	;c921   linea de 26,88 a 26,95
	defb 0feh,017h,063h,01bh,062h	;c926   linea de 23,99 a 27,98
	defb 0feh,018h,066h,01ch,065h	;c92b   linea de 24,102 a 28,101
	defb 01eh,062h	;c930   sigue hasta 30,98
	defb 0feh,018h,06ch,019h,069h	;c932   linea de 24,108 a 25,105
	defb 01ch,069h	;c937   sigue hasta 28,105
	defb 01bh,070h	;c939   sigue hasta 27,112
	defb 0feh,01ah,06dh,01bh,06dh	;c93b   linea de 26,109 a 27,109
	defb 0feh,01eh,067h,01eh,06ah	;c940   linea de 30,103 a 30,106
	defb 0feh,020h,067h,020h,06ah	;c945   linea de 32,103 a 32,106
	defb 0feh,023h,057h,02bh,054h	;c94a   linea de 35,87 a 43,84
	defb 02ah,059h	;c94f   sigue hasta 42,89
	defb 0feh,027h,054h,027h,05ah	;c951   linea de 39,84 a 39,90
	defb 0feh,02dh,052h,02dh,055h	;c956   linea de 45,82 a 45,85
	defb 0feh,02fh,052h,02fh,055h	;c95b   linea de 47,82 a 47,85
	defb 0feh,02ch,05ch,027h,060h	;c960   linea de 44,92 a 39,96
	defb 0feh,02ah,05eh,02bh,062h	;c965   linea de 42,94 a 43,98
	defb 0feh,029h,066h,02dh,065h	;c96a   linea de 41,102 a 45,101
	defb 0feh,029h,069h,02fh,067h	;c96f   linea de 41,105 a 47,103
	defb 02eh,06dh	;c974   sigue hasta 46,109
	defb 0feh,01bh,00fh,01fh,011h	;c976   linea de 27,15 a 31,17
	defb 0feh,01eh,00fh,01bh,015h	;c97b   linea de 30,15 a 27,21
	defb 019h,013h	;c980   sigue hasta 25,19
	defb 01dh,013h	;c982   sigue hasta 29,19
	defb 01fh,016h	;c984   sigue hasta 31,22
	defb 0feh,022h,00eh,022h,012h	;c986   linea de 34,14 a 34,18
	defb 0feh,015h,018h,01ah,01ah	;c98b   linea de 21,24 a 26,26
	defb 0feh,018h,017h,013h,01dh	;c990   linea de 24,23 a 19,29
	defb 0feh,017h,01ch,019h,01eh	;c995   linea de 23,28 a 25,30
	defb 0feh,015h,01eh,017h,020h	;c99a   linea de 21,30 a 23,32
	defb 0feh,013h,025h,00eh,027h	;c99f   linea de 19,37 a 14,39
	defb 00fh,02ch	;c9a4   sigue hasta 15,44
	defb 0feh,04dh,01ah,05fh,076h	;c9a6   linea de 77,26 a 95,118
	defb 0feh,05fh,021h,074h,063h	;c9ab   linea de 95,33 a 116,99
	defb 0feh,076h,019h,087h,067h	;c9b0   linea de 118,25 a 135,103
	defb 0feh,03dh,017h,044h,017h	;c9b5   linea de 61,23 a 68,23
	defb 0feh,041h,015h,040h,019h	;c9ba   linea de 65,21 a 64,25
	defb 042h,01fh	;c9bf   sigue hasta 66,31
	defb 0feh,044h,019h,041h,01dh	;c9c1   linea de 68,25 a 65,29
	defb 03fh,01eh	;c9c6   sigue hasta 63,30
	defb 03dh,01ch	;c9c8   sigue hasta 61,28
	defb 040h,01ah	;c9ca   sigue hasta 64,26
	defb 043h,01bh	;c9cc   sigue hasta 67,27
	defb 045h,01eh	;c9ce   sigue hasta 69,30
	defb 0feh,043h,021h,03eh,025h	;c9d0   linea de 67,33 a 62,37
	defb 044h,028h	;c9d5   sigue hasta 68,40
	defb 0feh,03dh,02ch,043h,02bh	;c9d7   linea de 61,44 a 67,43
	defb 044h,02eh	;c9dc   sigue hasta 68,46
	defb 041h,031h	;c9de   sigue hasta 65,49
	defb 0feh,03ch,036h,040h,035h	;c9e0   linea de 60,54 a 64,53
	defb 03eh,03ah	;c9e5   sigue hasta 62,58
	defb 041h,03bh	;c9e7   sigue hasta 65,59
	defb 044h,037h	;c9e9   sigue hasta 68,55
	defb 045h,03ah	;c9eb   sigue hasta 69,58
	defb 0feh,03ch,03fh,042h,03fh	;c9ed   linea de 60,63 a 66,63
	defb 040h,043h	;c9f2   sigue hasta 64,67
	defb 043h,045h	;c9f4   sigue hasta 67,69
	defb 0feh,044h,03dh,045h,040h	;c9f6   linea de 68,61 a 69,64
	defb 0feh,046h,03dh,047h,040h	;c9fb   linea de 70,61 a 71,64
	defb 0feh,03ch,048h,043h,048h	;ca00   linea de 60,72 a 67,72
	defb 0feh,041h,047h,041h,04dh	;ca05   linea de 65,71 a 65,77
	defb 040h,04fh	;ca0a   sigue hasta 64,79
	defb 03dh,04fh	;ca0c   sigue hasta 61,79
	defb 03dh,04dh	;ca0e   sigue hasta 61,77
	defb 041h,04ch	;ca10   sigue hasta 65,76
	defb 043h,04dh	;ca12   sigue hasta 67,77
	defb 044h,04fh	;ca14   sigue hasta 68,79
	defb 0feh,044h,047h,045h,04ah	;ca16   linea de 68,71 a 69,74
	defb 0feh,053h,016h,052h,01bh	;ca1b   linea de 83,22 a 82,27
	defb 054h,01dh	;ca20   sigue hasta 84,29
	defb 057h,01ch	;ca22   sigue hasta 87,28
	defb 0feh,053h,021h,057h,024h	;ca24   linea de 83,33 a 87,36
	defb 0feh,052h,023h,052h,027h	;ca29   linea de 82,35 a 82,39
	defb 057h,027h	;ca2e   sigue hasta 87,39
	defb 055h,02bh	;ca30   sigue hasta 85,43
	defb 0feh,050h,02fh,056h,02fh	;ca32   linea de 80,47 a 86,47
	defb 0feh,050h,031h,057h,031h	;ca37   linea de 80,49 a 87,49
	defb 0feh,054h,02eh,056h,033h	;ca3c   linea de 84,46 a 86,51
	defb 052h,035h	;ca41   sigue hasta 82,53
	defb 056h,037h	;ca43   sigue hasta 86,55
	defb 0feh,050h,03dh,052h,042h	;ca45   linea de 80,61 a 82,66
	defb 053h,03fh	;ca4a   sigue hasta 83,63
	defb 055h,03eh	;ca4c   sigue hasta 85,62
	defb 058h,03fh	;ca4e   sigue hasta 88,63
	defb 058h,042h	;ca50   sigue hasta 88,66
	defb 0feh,055h,03ah,055h,045h	;ca52   linea de 85,58 a 85,69
	defb 0feh,052h,046h,055h,048h	;ca57   linea de 82,70 a 85,72
	defb 0feh,051h,04ah,055h,04ah	;ca5c   linea de 81,74 a 85,74
	defb 057h,04bh	;ca61   sigue hasta 87,75
	defb 054h,04fh	;ca63   sigue hasta 84,79
	defb 0feh,057h,051h,050h,056h	;ca65   linea de 87,81 a 80,86
	defb 057h,059h	;ca6a   sigue hasta 87,89
	defb 0feh,051h,05ch,056h,05ch	;ca6c   linea de 81,92 a 86,92
	defb 052h,060h	;ca71   sigue hasta 82,96
	defb 056h,060h	;ca73   sigue hasta 86,96
	defb 057h,061h	;ca75   sigue hasta 87,97
	defb 054h,064h	;ca77   sigue hasta 84,100
	defb 0feh,052h,065h,055h,067h	;ca79   linea de 82,101 a 85,103
	defb 0feh,052h,069h,056h,068h	;ca7e   linea de 82,105 a 86,104
	defb 057h,06bh	;ca83   sigue hasta 87,107
	defb 053h,06eh	;ca85   sigue hasta 83,110
	defb 0feh,065h,031h,06bh,031h	;ca87   linea de 101,49 a 107,49
	defb 0feh,069h,030h,068h,034h	;ca8c   linea de 105,48 a 104,52
	defb 066h,036h	;ca91   sigue hasta 102,54
	defb 065h,034h	;ca93   sigue hasta 101,52
	defb 067h,033h	;ca95   sigue hasta 103,51
	defb 068h,034h	;ca97   sigue hasta 104,52
	defb 067h,037h	;ca99   sigue hasta 103,55
	defb 06ch,037h	;ca9b   sigue hasta 108,55
	defb 0feh,06bh,033h,06dh,035h	;ca9d   linea de 107,51 a 109,53
	defb 0feh,068h,03ah,06bh,03bh	;caa2   linea de 104,58 a 107,59
	defb 0feh,067h,03bh,067h,03fh	;caa7   linea de 103,59 a 103,63
	defb 06ch,03eh	;caac   sigue hasta 108,62
	defb 06ah,042h	;caae   sigue hasta 106,66
	defb 0feh,065h,046h,06bh,046h	;cab0   linea de 101,70 a 107,70
	defb 0feh,065h,049h,06bh,048h	;cab5   linea de 101,73 a 107,72
	defb 0feh,067h,045h,06ah,04ah	;caba   linea de 103,69 a 106,74
	defb 067h,04ch	;cabf   sigue hasta 103,76
	defb 06ah,04dh	;cac1   sigue hasta 106,77
	defb 0feh,065h,051h,06ch,051h	;cac3   linea de 101,81 a 108,81
	defb 0feh,069h,04fh,06ah,054h	;cac8   linea de 105,79 a 106,84
	defb 068h,055h	;cacd   sigue hasta 104,85
	defb 067h,054h	;cacf   sigue hasta 103,84
	defb 068h,053h	;cad1   sigue hasta 104,83
	defb 06ah,054h	;cad3   sigue hasta 106,84
	defb 069h,058h	;cad5   sigue hasta 105,88
	defb 0feh,065h,05ah,066h,05fh	;cad7   linea de 101,90 a 102,95
	defb 0feh,067h,05ch,06ch,05bh	;cadc   linea de 103,92 a 108,91
	defb 0feh,069h,05ah,06ah,05dh	;cae1   linea de 105,90 a 106,93
	defb 067h,064h	;cae6   sigue hasta 103,100
	defb 0feh,079h,01bh,07ah,020h	;cae8   linea de 121,27 a 122,32
	defb 07bh,022h	;caed   sigue hasta 123,34
	defb 0feh,07fh,01ch,081h,020h	;caef   linea de 127,28 a 129,32
	defb 0feh,07ah,027h,07bh,02bh	;caf4   linea de 122,39 a 123,43
	defb 07ch,02ch	;caf9   sigue hasta 124,44
	defb 0feh,080h,027h,082h,02ah	;cafb   linea de 128,39 a 130,42
	defb 0feh,07bh,031h,07ah,036h	;cb00   linea de 123,49 a 122,54
	defb 07dh,037h	;cb05   sigue hasta 125,55
	defb 080h,036h	;cb07   sigue hasta 128,54
	defb 0feh,07fh,030h,07fh,033h	;cb09   linea de 127,48 a 127,51
	defb 0feh,082h,030h,082h,033h	;cb0e   linea de 130,48 a 130,51
	defb 0feh,07ah,03ch,080h,03ch	;cb13   linea de 122,60 a 128,60
	defb 0feh,07ah,03eh,080h,03eh	;cb18   linea de 122,62 a 128,62
	defb 0feh,07eh,03ah,07eh,041h	;cb1d   linea de 126,58 a 126,65
	defb 07dh,043h	;cb22   sigue hasta 125,67
	defb 07ah,041h	;cb24   sigue hasta 122,65
	defb 07eh,041h	;cb26   sigue hasta 126,65
	defb 081h,042h	;cb28   sigue hasta 129,66
	defb 0feh,079h,047h,07bh,04bh	;cb2a   linea de 121,71 a 123,75
	defb 07fh,048h	;cb2f   sigue hasta 127,72
	defb 082h,049h	;cb31   sigue hasta 130,73
	defb 081h,04bh	;cb33   sigue hasta 129,75
	defb 0feh,07dh,046h,07dh,04eh	;cb35   linea de 125,70 a 125,78
	defb 0feh,07ah,053h,07fh,053h	;cb3a   linea de 122,83 a 127,83
	defb 0feh,07ah,055h,080h,055h	;cb3f   linea de 122,85 a 128,85
	defb 0feh,07ch,051h,07fh,056h	;cb44   linea de 124,81 a 127,86
	defb 07ch,059h	;cb49   sigue hasta 124,89
	defb 07fh,05ah	;cb4b   sigue hasta 127,90
	defb 0feh,079h,05eh,07fh,05dh	;cb4d   linea de 121,94 a 127,93
	defb 0feh,07dh,05bh,07dh,060h	;cb52   linea de 125,91 a 125,96
	defb 07ch,063h	;cb57   sigue hasta 124,99
	defb 07ah,062h	;cb59   sigue hasta 122,98
	defb 07bh,060h	;cb5b   sigue hasta 123,96
	defb 07dh,060h	;cb5d   sigue hasta 125,96
	defb 080h,061h	;cb5f   sigue hasta 128,97
	defb 081h,063h	;cb61   sigue hasta 129,99
	defb 0feh,081h,05bh,082h,05eh	;cb63   linea de 129,91 a 130,94
	defb 0ffh	;cb68   fin

; Las termas de Wagoto
dibujo_cb69:
	defb 0fch,00ch	;cb69   color 12
	defb 0fah,008h,008h,08fh,077h	;cb6b   rectangulo lleno de 8,8 a 143,119
	defb 0fch,007h	;cb70   color 7
	defb 0feh,030h,008h,04bh,011h	;cb72   linea de 48,8 a 75,17
	defb 05ah,00ah	;cb77   sigue hasta 90,10
	defb 062h,008h	;cb79   sigue hasta 98,8
	defb 030h,008h	;cb7b   sigue hasta 48,8
	defb 0f9h,04bh,00ah,007h	;cb7d   rellena desde 75,10 con el color 7
	defb 0fch,004h	;cb81   color 4
	defb 0fah,008h,035h,08fh,077h	;cb83   rectangulo lleno de 8,53 a 143,119
	defb 0fch,002h	;cb88   color 2
	defb 0feh,008h,053h,022h,05ah	;cb8a   linea de 8,83 a 34,90
	defb 049h,05ch	;cb8f   sigue hasta 73,92
	defb 065h,057h	;cb91   sigue hasta 101,87
	defb 087h,058h	;cb93   sigue hasta 135,88
	defb 08fh,052h	;cb95   sigue hasta 143,82
	defb 08fh,05eh	;cb97   sigue hasta 143,94
	defb 008h,05eh	;cb99   sigue hasta 8,94
	defb 008h,053h	;cb9b   sigue hasta 8,83
	defb 0f9h,00ah,05ah,002h	;cb9d   rellena desde 10,90 con el color 2
	defb 0fah,008h,05eh,08fh,077h	;cba1   rectangulo lleno de 8,94 a 143,119
	defb 0fch,00ah	;cba6   color 10
	defb 0feh,008h,01eh,02bh,01eh	;cba8   linea de 8,30 a 43,30
	defb 04dh,02dh	;cbad   sigue hasta 77,45
	defb 04dh,02fh	;cbaf   sigue hasta 77,47
	defb 04ah,02eh	;cbb1   sigue hasta 74,46
	defb 04ah,049h	;cbb3   sigue hasta 74,73
	defb 047h,049h	;cbb5   sigue hasta 71,73
	defb 047h,047h	;cbb7   sigue hasta 71,71
	defb 008h,047h	;cbb9   sigue hasta 8,71
	defb 008h,01eh	;cbbb   sigue hasta 8,30
	defb 0fah,008h,02dh,040h,047h	;cbbd   rectangulo lleno de 8,45 a 64,71
	defb 0f9h,041h,03ch,00ah	;cbc2   rellena desde 65,60 con el color 10
	defb 0fch,006h	;cbc6   color 6
	defb 0feh,008h,01eh,02bh,01eh	;cbc8   linea de 8,30 a 43,30
	defb 008h,02ah	;cbcd   sigue hasta 8,42
	defb 008h,01eh	;cbcf   sigue hasta 8,30
	defb 0f9h,014h,020h,006h	;cbd1   rellena desde 20,32 con el color 6
	defb 0fch,005h	;cbd5   color 5
	defb 0fah,011h,032h,024h,03ch	;cbd7   rectangulo lleno de 17,50 a 36,60
	defb 0fah,031h,032h,042h,03ch	;cbdc   rectangulo lleno de 49,50 a 66,60
	defb 0fch,002h	;cbe1   color 2
	defb 0feh,061h,008h,05dh,012h	;cbe3   linea de 97,8 a 93,18
	defb 05fh,018h	;cbe8   sigue hasta 95,24
	defb 068h,01fh	;cbea   sigue hasta 104,31
	defb 067h,028h	;cbec   sigue hasta 103,40
	defb 06bh,031h	;cbee   sigue hasta 107,49
	defb 077h,038h	;cbf0   sigue hasta 119,56
	defb 07fh,03fh	;cbf2   sigue hasta 127,63
	defb 08fh,03eh	;cbf4   sigue hasta 143,62
	defb 08fh,008h	;cbf6   sigue hasta 143,8
	defb 061h,008h	;cbf8   sigue hasta 97,8
	defb 0fah,072h,008h,08fh,032h	;cbfa   rectangulo lleno de 114,8 a 143,50
	defb 0f9h,064h,014h,002h	;cbff   rellena desde 100,20 con el color 2
	defb 0fch,00dh	;cc03   color 13
	defb 0feh,08fh,014h,08bh,014h	;cc05   linea de 143,20 a 139,20
	defb 08ah,025h	;cc0a   sigue hasta 138,37
	defb 086h,021h	;cc0c   sigue hasta 134,33
	defb 07ah,01ah	;cc0e   sigue hasta 122,26
	defb 076h,01eh	;cc10   sigue hasta 118,30
	defb 082h,028h	;cc12   sigue hasta 130,40
	defb 088h,033h	;cc14   sigue hasta 136,51
	defb 082h,031h	;cc16   sigue hasta 130,49
	defb 082h,035h	;cc18   sigue hasta 130,53
	defb 08bh,03bh	;cc1a   sigue hasta 139,59
	defb 08fh,041h	;cc1c   sigue hasta 143,65
	defb 08fh,014h	;cc1e   sigue hasta 143,20
	defb 0f9h,087h,028h,00dh	;cc20   rellena desde 135,40 con el color 13
	defb 0fch,003h	;cc24   color 3
	defb 0feh,008h,03eh,020h,03fh	;cc26   linea de 8,62 a 32,63
	defb 034h,04eh	;cc2b   sigue hasta 52,78
	defb 042h,063h	;cc2d   sigue hasta 66,99
	defb 03fh,06bh	;cc2f   sigue hasta 63,107
	defb 041h,077h	;cc31   sigue hasta 65,119
	defb 008h,077h	;cc33   sigue hasta 8,119
	defb 008h,03eh	;cc35   sigue hasta 8,62
	defb 0fah,008h,055h,036h,077h	;cc37   rectangulo lleno de 8,85 a 54,119
	defb 0f9h,014h,046h,003h	;cc3c   rellena desde 20,70 con el color 3
	defb 0feh,063h,077h,05bh,06dh	;cc40   linea de 99,119 a 91,109
	defb 04dh,065h	;cc45   sigue hasta 77,101
	defb 052h,049h	;cc47   sigue hasta 82,73
	defb 06ah,03eh	;cc49   sigue hasta 106,62
	defb 07fh,03fh	;cc4b   sigue hasta 127,63
	defb 08fh,046h	;cc4d   sigue hasta 143,70
	defb 08fh,077h	;cc4f   sigue hasta 143,119
	defb 063h,077h	;cc51   sigue hasta 99,119
	defb 0fah,064h,047h,08fh,077h	;cc53   rectangulo lleno de 100,71 a 143,119
	defb 0f9h,05ah,064h,003h	;cc58   rellena desde 90,100 con el color 3
	defb 0feh,042h,063h,04dh,065h	;cc5c   linea de 66,99 a 77,101
	defb 0feh,008h,077h,08fh,077h	;cc61   linea de 8,119 a 143,119
	defb 0f9h,046h,06eh,003h	;cc66   rellena desde 70,110 con el color 3
	defb 0ffh	;cc6a   fin

; El lago Mashu
dibujo_cc6b:
	defb 0fch,007h	;cc6b   color 7
	defb 0fah,008h,008h,08fh,077h	;cc6d   rectangulo lleno de 8,8 a 143,119
	defb 0fch,005h	;cc72   color 5
	defb 0fah,008h,032h,08fh,077h	;cc74   rectangulo lleno de 8,50 a 143,119
	defb 0fch,003h	;cc79   color 3
	defb 0feh,008h,021h,019h,01dh	;cc7b   linea de 8,33 a 25,29
	defb 028h,017h	;cc80   sigue hasta 40,23
	defb 037h,017h	;cc82   sigue hasta 55,23
	defb 04fh,01eh	;cc84   sigue hasta 79,30
	defb 04fh,028h	;cc86   sigue hasta 79,40
	defb 008h,028h	;cc88   sigue hasta 8,40
	defb 008h,021h	;cc8a   sigue hasta 8,33
	defb 0f9h,032h,01eh,003h	;cc8c   rellena desde 50,30 con el color 3
	defb 0fch,00ch	;cc90   color 12
	defb 0feh,008h,01ah,02eh,026h	;cc92   linea de 8,26 a 46,38
	defb 03bh,024h	;cc97   sigue hasta 59,36
	defb 04fh,01eh	;cc99   sigue hasta 79,30
	defb 066h,017h	;cc9b   sigue hasta 102,23
	defb 071h,017h	;cc9d   sigue hasta 113,23
	defb 082h,01ch	;cc9f   sigue hasta 130,28
	defb 08fh,01eh	;cca1   sigue hasta 143,30
	defb 08fh,038h	;cca3   sigue hasta 143,56
	defb 087h,035h	;cca5   sigue hasta 135,53
	defb 06eh,032h	;cca7   sigue hasta 110,50
	defb 031h,032h	;cca9   sigue hasta 49,50
	defb 027h,033h	;ccab   sigue hasta 39,51
	defb 011h,037h	;ccad   sigue hasta 17,55
	defb 008h,039h	;ccaf   sigue hasta 8,57
	defb 008h,01ah	;ccb1   sigue hasta 8,26
	defb 0fah,00ah,029h,08dh,032h	;ccb3   rectangulo lleno de 10,41 a 141,50
	defb 0f9h,064h,019h,00ch	;ccb8   rellena desde 100,25 con el color 12
	defb 0fch,003h	;ccbc   color 3
	defb 0feh,071h,03ah,06bh,03eh	;ccbe   linea de 113,58 a 107,62
	defb 06ah,044h	;ccc3   sigue hasta 106,68
	defb 06dh,045h	;ccc5   sigue hasta 109,69
	defb 07fh,045h	;ccc7   sigue hasta 127,69
	defb 087h,043h	;ccc9   sigue hasta 135,67
	defb 086h,03fh	;cccb   sigue hasta 134,63
	defb 07eh,03ah	;cccd   sigue hasta 126,58
	defb 071h,03ah	;cccf   sigue hasta 113,58
	defb 0f9h,078h,041h,003h	;ccd1   rellena desde 120,65 con el color 3
	defb 0fch,00eh	;ccd5   color 14
	defb 0fah,008h,050h,08fh,055h	;ccd7   rectangulo lleno de 8,80 a 143,85
	defb 0fah,01fh,055h,023h,077h	;ccdc   rectangulo lleno de 31,85 a 35,119
	defb 0fah,039h,055h,03dh,077h	;cce1   rectangulo lleno de 57,85 a 61,119
	defb 0fah,053h,055h,057h,077h	;cce6   rectangulo lleno de 83,85 a 87,119
	defb 0fah,06dh,055h,071h,077h	;cceb   rectangulo lleno de 109,85 a 113,119
	defb 0fah,087h,055h,08bh,077h	;ccf0   rectangulo lleno de 135,85 a 139,119
	defb 0fah,008h,055h,00bh,077h	;ccf5   rectangulo lleno de 8,85 a 11,119
	defb 0ffh	;ccfa   fin

; Las señoras de Monbetsu
dibujo_ccfb:
	defb 0fch,007h	;ccfb   color 7
	defb 0fah,008h,008h,08fh,01bh	;ccfd   rectangulo lleno de 8,8 a 143,27
	defb 0fch,00fh	;cd02   color 15
	defb 0feh,008h,014h,08fh,01ch	;cd04   linea de 8,20 a 143,28
	defb 008h,01ch	;cd09   sigue hasta 8,28
	defb 008h,014h	;cd0b   sigue hasta 8,20
	defb 0f9h,00ah,019h,00fh	;cd0d   rellena desde 10,25 con el color 15
	defb 0fah,008h,01ch,08fh,077h	;cd11   rectangulo lleno de 8,28 a 143,119
	defb 0fah,008h,050h,08fh,077h	;cd16   rectangulo lleno de 8,80 a 143,119
	defb 0fch,001h	;cd1b   color 1
	defb 0feh,008h,026h,08fh,02ch	;cd1d   linea de 8,38 a 143,44
	defb 0fch,007h	;cd22   color 7
	defb 0fah,00ch,031h,040h,04fh	;cd24   rectangulo lleno de 12,49 a 64,79
	defb 0feh,00ch,02fh,040h,031h	;cd29   linea de 12,47 a 64,49
	defb 00ch,031h	;cd2e   sigue hasta 12,49
	defb 00ch,02fh	;cd30   sigue hasta 12,47
	defb 0f9h,00dh,030h,007h	;cd32   rellena desde 13,48 con el color 7
	defb 0feh,00ch,04fh,040h,050h	;cd36   linea de 12,79 a 64,80
	defb 0fch,00fh	;cd3b   color 15
	defb 0fah,027h,028h,028h,060h	;cd3d   rectangulo lleno de 39,40 a 40,96
	defb 0fah,008h,06bh,08fh,077h	;cd42   rectangulo lleno de 8,107 a 143,119
	defb 0fch,001h	;cd47   color 1
	defb 0fah,088h,02dh,08fh,059h	;cd49   rectangulo lleno de 136,45 a 143,89
	defb 0fch,003h	;cd4e   color 3
	defb 0feh,036h,077h,038h,068h	;cd50   linea de 54,119 a 56,104
	defb 03fh,059h	;cd55   sigue hasta 63,89
	defb 055h,059h	;cd57   sigue hasta 85,89
	defb 05ch,065h	;cd59   sigue hasta 92,101
	defb 05dh,077h	;cd5b   sigue hasta 93,119
	defb 036h,077h	;cd5d   sigue hasta 54,119
	defb 0f9h,046h,064h,003h	;cd5f   rellena desde 70,100 con el color 3
	defb 0fch,00ah	;cd63   color 10
	defb 0feh,040h,046h,041h,040h	;cd65   linea de 64,70 a 65,64
	defb 04ah,03ch	;cd6a   sigue hasta 74,60
	defb 055h,040h	;cd6c   sigue hasta 85,64
	defb 05bh,04bh	;cd6e   sigue hasta 91,75
	defb 050h,053h	;cd70   sigue hasta 80,83
	defb 040h,046h	;cd72   sigue hasta 64,70
	defb 0f9h,046h,046h,00ah	;cd74   rellena desde 70,70 con el color 10
	defb 0fch,00bh	;cd78   color 11
	defb 0feh,040h,046h,040h,04ch	;cd7a   linea de 64,70 a 64,76
	defb 03fh,04fh	;cd7f   sigue hasta 63,79
	defb 03fh,052h	;cd81   sigue hasta 63,82
	defb 041h,055h	;cd83   sigue hasta 65,85
	defb 046h,057h	;cd85   sigue hasta 70,87
	defb 046h,059h	;cd87   sigue hasta 70,89
	defb 048h,05eh	;cd89   sigue hasta 72,94
	defb 04eh,059h	;cd8b   sigue hasta 78,89
	defb 04eh,055h	;cd8d   sigue hasta 78,85
	defb 050h,053h	;cd8f   sigue hasta 80,83
	defb 053h,048h	;cd91   sigue hasta 83,72
	defb 04eh,043h	;cd93   sigue hasta 78,67
	defb 045h,043h	;cd95   sigue hasta 69,67
	defb 040h,046h	;cd97   sigue hasta 64,70
	defb 0f9h,04eh,049h,00bh	;cd99   rellena desde 78,73 con el color 11
	defb 0fch,001h	;cd9d   color 1
	defb 0fdh,045h,04bh	;cd9f   punto en 69,75
	defb 0fdh,04bh,04bh	;cda2   punto en 75,75
	defb 0feh,045h,051h,046h,052h	;cda5   linea de 69,81 a 70,82
	defb 049h,052h	;cdaa   sigue hasta 73,82
	defb 0feh,043h,04fh,042h,051h	;cdac   linea de 67,79 a 66,81
	defb 042h,053h	;cdb1   sigue hasta 66,83
	defb 0feh,04bh,050h,04ch,052h	;cdb3   linea de 75,80 a 76,82
	defb 04ch,054h	;cdb8   sigue hasta 76,84
	defb 0fch,00ah	;cdba   color 10
	defb 0fah,078h,059h,08fh,077h	;cdbc   rectangulo lleno de 120,89 a 143,119
	defb 0fch,004h	;cdc1   color 4
	defb 0feh,065h,077h,063h,073h	;cdc3   linea de 101,119 a 99,115
	defb 065h,05dh	;cdc8   sigue hasta 101,93
	defb 069h,059h	;cdca   sigue hasta 105,89
	defb 083h,059h	;cdcc   sigue hasta 131,89
	defb 089h,065h	;cdce   sigue hasta 137,101
	defb 08bh,06dh	;cdd0   sigue hasta 139,109
	defb 08ah,077h	;cdd2   sigue hasta 138,119
	defb 065h,077h	;cdd4   sigue hasta 101,119
	defb 0f9h,078h,064h,004h	;cdd6   rellena desde 120,100 con el color 4
	defb 0feh,08ch,059h,087h,05eh	;cdda   linea de 140,89 a 135,94
	defb 0feh,08fh,068h,08bh,06dh	;cddf   linea de 143,104 a 139,109
	defb 0feh,08fh,073h,08bh,077h	;cde4   linea de 143,115 a 139,119
	defb 0feh,08ch,059h,08fh,05dh	;cde9   linea de 140,89 a 143,93
	defb 0feh,083h,059h,08fh,067h	;cdee   linea de 131,89 a 143,103
	defb 0feh,08ch,06dh,08fh,071h	;cdf3   linea de 140,109 a 143,113
	defb 0fch,00ah	;cdf8   color 10
	defb 0feh,07eh,059h,07bh,063h	;cdfa   linea de 126,89 a 123,99
	defb 07fh,06dh	;cdff   sigue hasta 127,109
	defb 07fh,063h	;ce01   sigue hasta 127,99
	defb 082h,059h	;ce03   sigue hasta 130,89
	defb 07eh,059h	;ce05   sigue hasta 126,89
	defb 0f9h,07dh,063h,00ah	;ce07   rellena desde 125,99 con el color 10
	defb 0feh,06ah,059h,068h,063h	;ce0b   linea de 106,89 a 104,99
	defb 069h,06eh	;ce10   sigue hasta 105,110
	defb 06ah,062h	;ce12   sigue hasta 106,98
	defb 06fh,059h	;ce14   sigue hasta 111,89
	defb 06ah,059h	;ce16   sigue hasta 106,89
	defb 0f9h,069h,063h,00ah	;ce18   rellena desde 105,99 con el color 10
	defb 0fch,001h	;ce1c   color 1
	defb 0feh,068h,042h,068h,048h	;ce1e   linea de 104,66 a 104,72
	defb 078h,048h	;ce23   sigue hasta 120,72
	defb 078h,054h	;ce25   sigue hasta 120,84
	defb 07bh,054h	;ce27   sigue hasta 123,84
	defb 07eh,052h	;ce29   sigue hasta 126,82
	defb 080h,050h	;ce2b   sigue hasta 128,80
	defb 081h,04ah	;ce2d   sigue hasta 129,74
	defb 083h,048h	;ce2f   sigue hasta 131,72
	defb 083h,043h	;ce31   sigue hasta 131,67
	defb 07fh,03eh	;ce33   sigue hasta 127,62
	defb 077h,03dh	;ce35   sigue hasta 119,61
	defb 074h,03eh	;ce37   sigue hasta 116,62
	defb 06ch,040h	;ce39   sigue hasta 108,64
	defb 06ah,041h	;ce3b   sigue hasta 106,65
	defb 068h,042h	;ce3d   sigue hasta 104,66
	defb 0f9h,078h,041h,001h	;ce3f   rellena desde 120,65 con el color 1
	defb 0fch,00bh	;ce43   color 11
	defb 0feh,068h,048h,068h,051h	;ce45   linea de 104,72 a 104,81
	defb 06bh,054h	;ce4a   sigue hasta 107,84
	defb 070h,054h	;ce4c   sigue hasta 112,84
	defb 070h,059h	;ce4e   sigue hasta 112,89
	defb 072h,05dh	;ce50   sigue hasta 114,93
	defb 07ah,059h	;ce52   sigue hasta 122,89
	defb 07ah,050h	;ce54   sigue hasta 122,80
	defb 07dh,04fh	;ce56   sigue hasta 125,79
	defb 07dh,04ch	;ce58   sigue hasta 125,76
	defb 07ah,04ch	;ce5a   sigue hasta 122,76
	defb 079h,047h	;ce5c   sigue hasta 121,71
	defb 074h,043h	;ce5e   sigue hasta 116,67
	defb 06eh,044h	;ce60   sigue hasta 110,68
	defb 06bh,045h	;ce62   sigue hasta 107,69
	defb 068h,048h	;ce64   sigue hasta 104,72
	defb 0f9h,073h,04bh,00bh	;ce66   rellena desde 115,75 con el color 11
	defb 0fch,001h	;ce6a   color 1
	defb 0feh,06dh,04ch,06dh,04bh	;ce6c   linea de 109,76 a 109,75
	defb 0fdh,074h,04ch	;ce71   punto en 116,76
	defb 074h,04bh	;ce74   sigue hasta 116,75
	defb 0feh,06fh,050h,070h,050h	;ce76   linea de 111,80 a 112,80
	defb 0feh,070h,053h,073h,053h	;ce7b   linea de 112,83 a 115,83
	defb 0fch,002h	;ce80   color 2
	defb 0feh,052h,06ah,052h,06bh	;ce82   linea de 82,106 a 82,107
	defb 055h,072h	;ce87   sigue hasta 85,114
	defb 054h,077h	;ce89   sigue hasta 84,119
	defb 0feh,048h,05eh,042h,067h	;ce8b   linea de 72,94 a 66,103
	defb 041h,077h	;ce90   sigue hasta 65,119
	defb 0feh,050h,05ch,04bh,061h	;ce92   linea de 80,92 a 75,97
	defb 045h,06ch	;ce97   sigue hasta 69,108
	defb 044h,077h	;ce99   sigue hasta 68,119
	defb 0feh,043h,05ah,045h,060h	;ce9b   linea de 67,90 a 69,96
	defb 0fch,005h	;cea0   color 5
	defb 0feh,069h,06fh,06ah,077h	;cea2   linea de 105,111 a 106,119
	defb 0feh,080h,06fh,081h,072h	;cea7   linea de 128,111 a 129,114
	defb 080h,077h	;ceac   sigue hasta 128,119
	defb 0ffh	;ceae   fin

; El monumento a los muertos en el mar
dibujo_ceaf:
	defb 0fch,007h	;ceaf   color 7
	defb 0fah,008h,008h,08fh,077h	;ceb1   rectangulo lleno de 8,8 a 143,119
	defb 0fch,005h	;ceb6   color 5
	defb 0fah,008h,01dh,08fh,077h	;ceb8   rectangulo lleno de 8,29 a 143,119
	defb 0fch,00eh	;cebd   color 14
	defb 0feh,008h,037h,01dh,02fh	;cebf   linea de 8,55 a 29,47
	defb 03ch,02fh	;cec4   sigue hasta 60,47
	defb 03ah,032h	;cec6   sigue hasta 58,50
	defb 03fh,032h	;cec8   sigue hasta 63,50
	defb 03dh,034h	;ceca   sigue hasta 61,52
	defb 06fh,035h	;cecc   sigue hasta 111,53
	defb 06bh,02dh	;cece   sigue hasta 107,45
	defb 06fh,02dh	;ced0   sigue hasta 111,45
	defb 073h,034h	;ced2   sigue hasta 115,52
	defb 08ah,034h	;ced4   sigue hasta 138,52
	defb 089h,031h	;ced6   sigue hasta 137,49
	defb 08fh,031h	;ced8   sigue hasta 143,49
	defb 08fh,03bh	;ceda   sigue hasta 143,59
	defb 008h,03bh	;cedc   sigue hasta 8,59
	defb 008h,037h	;cede   sigue hasta 8,55
	defb 0f9h,028h,032h,00eh	;cee0   rellena desde 40,50 con el color 14
	defb 0fah,008h,03bh,08fh,077h	;cee4   rectangulo lleno de 8,59 a 143,119
	defb 0fch,003h	;cee9   color 3
	defb 0feh,008h,038h,011h,037h	;ceeb   linea de 8,56 a 17,55
	defb 038h,038h	;cef0   sigue hasta 56,56
	defb 05eh,039h	;cef2   sigue hasta 94,57
	defb 070h,038h	;cef4   sigue hasta 112,56
	defb 084h,039h	;cef6   sigue hasta 132,57
	defb 08fh,037h	;cef8   sigue hasta 143,55
	defb 08fh,041h	;cefa   sigue hasta 143,65
	defb 008h,041h	;cefc   sigue hasta 8,65
	defb 008h,038h	;cefe   sigue hasta 8,56
	defb 0f9h,00ah,03ah,003h	;cf00   rellena desde 10,58 con el color 3
	defb 0fch,002h	;cf04   color 2
	defb 0feh,008h,03ch,01dh,03bh	;cf06   linea de 8,60 a 29,59
	defb 02eh,03ch	;cf0b   sigue hasta 46,60
	defb 03eh,03bh	;cf0d   sigue hasta 62,59
	defb 05fh,03fh	;cf0f   sigue hasta 95,63
	defb 06ch,03eh	;cf11   sigue hasta 108,62
	defb 07fh,03fh	;cf13   sigue hasta 127,63
	defb 08fh,03eh	;cf15   sigue hasta 143,62
	defb 08fh,049h	;cf17   sigue hasta 143,73
	defb 008h,049h	;cf19   sigue hasta 8,73
	defb 008h,03ch	;cf1b   sigue hasta 8,60
	defb 0f9h,00ah,041h,002h	;cf1d   rellena desde 10,65 con el color 2
	defb 0fch,00ch	;cf21   color 12
	defb 0feh,008h,043h,02bh,044h	;cf23   linea de 8,67 a 43,68
	defb 03eh,043h	;cf28   sigue hasta 62,67
	defb 063h,043h	;cf2a   sigue hasta 99,67
	defb 077h,044h	;cf2c   sigue hasta 119,68
	defb 088h,042h	;cf2e   sigue hasta 136,66
	defb 08fh,043h	;cf30   sigue hasta 143,67
	defb 08fh,050h	;cf32   sigue hasta 143,80
	defb 008h,050h	;cf34   sigue hasta 8,80
	defb 008h,041h	;cf36   sigue hasta 8,65
	defb 0f9h,00ah,04bh,00ch	;cf38   rellena desde 10,75 con el color 12
	defb 0fah,008h,050h,08fh,064h	;cf3c   rectangulo lleno de 8,80 a 143,100
	defb 0fch,00ah	;cf41   color 10
	defb 0feh,008h,053h,019h,056h	;cf43   linea de 8,83 a 25,86
	defb 031h,050h	;cf48   sigue hasta 49,80
	defb 069h,04eh	;cf4a   sigue hasta 105,78
	defb 08bh,051h	;cf4c   sigue hasta 139,81
	defb 08fh,050h	;cf4e   sigue hasta 143,80
	defb 08fh,05ah	;cf50   sigue hasta 143,90
	defb 008h,05ah	;cf52   sigue hasta 8,90
	defb 008h,053h	;cf54   sigue hasta 8,83
	defb 0f9h,00ah,055h,00ah	;cf56   rellena desde 10,85 con el color 10
	defb 0fah,008h,05ah,08fh,077h	;cf5a   rectangulo lleno de 8,90 a 143,119
	defb 0fch,00eh	;cf5f   color 14
	defb 0feh,026h,05bh,031h,06dh	;cf61   linea de 38,91 a 49,109
	defb 04bh,067h	;cf66   sigue hasta 75,103
	defb 05bh,069h	;cf68   sigue hasta 91,105
	defb 06bh,06dh	;cf6a   sigue hasta 107,109
	defb 075h,05bh	;cf6c   sigue hasta 117,91
	defb 061h,045h	;cf6e   sigue hasta 97,69
	defb 058h,029h	;cf70   sigue hasta 88,41
	defb 044h,029h	;cf72   sigue hasta 68,41
	defb 03bh,045h	;cf74   sigue hasta 59,69
	defb 026h,05bh	;cf76   sigue hasta 38,91
	defb 0f9h,046h,046h,00eh	;cf78   rellena desde 70,70 con el color 14
	defb 0f9h,050h,02dh,00eh	;cf7c   rellena desde 80,45 con el color 14
	defb 0fah,042h,022h,05ah,029h	;cf80   rectangulo lleno de 66,34 a 90,41
	defb 0fch,001h	;cf85   color 1
	defb 0fah,048h,008h,054h,022h	;cf87   rectangulo lleno de 72,8 a 84,34
	defb 0feh,03bh,047h,042h,048h	;cf8c   linea de 59,71 a 66,72
	defb 047h,04bh	;cf91   sigue hasta 71,75
	defb 04bh,04eh	;cf93   sigue hasta 75,78
	defb 04eh,051h	;cf95   sigue hasta 78,81
	defb 04eh,064h	;cf97   sigue hasta 78,100
	defb 04eh,051h	;cf99   sigue hasta 78,81
	defb 050h,04eh	;cf9b   sigue hasta 80,78
	defb 054h,04bh	;cf9d   sigue hasta 84,75
	defb 059h,048h	;cf9f   sigue hasta 89,72
	defb 061h,047h	;cfa1   sigue hasta 97,71
	defb 0fch,00fh	;cfa3   color 15
	defb 0feh,04ah,06bh,048h,06ch	;cfa5   linea de 74,107 a 72,108
	defb 04bh,070h	;cfaa   sigue hasta 75,112
	defb 04dh,06eh	;cfac   sigue hasta 77,110
	defb 057h,06bh	;cfae   sigue hasta 87,107
	defb 05ah,06bh	;cfb0   sigue hasta 90,107
	defb 05dh,063h	;cfb2   sigue hasta 93,99
	defb 05bh,062h	;cfb4   sigue hasta 91,98
	defb 059h,05eh	;cfb6   sigue hasta 89,94
	defb 056h,05eh	;cfb8   sigue hasta 86,94
	defb 052h,05bh	;cfba   sigue hasta 82,91
	defb 050h,05ch	;cfbc   sigue hasta 80,92
	defb 04eh,05bh	;cfbe   sigue hasta 78,91
	defb 04ch,05dh	;cfc0   sigue hasta 76,93
	defb 04ch,060h	;cfc2   sigue hasta 76,96
	defb 04ah,06bh	;cfc4   sigue hasta 74,107
	defb 0f9h,050h,064h,00fh	;cfc6   rellena desde 80,100 con el color 15
	defb 0fch,008h	;cfca   color 8
	defb 0feh,04ch,061h,055h,064h	;cfcc   linea de 76,97 a 85,100
	defb 057h,06bh	;cfd1   sigue hasta 87,107
	defb 05ah,06bh	;cfd3   sigue hasta 90,107
	defb 05dh,063h	;cfd5   sigue hasta 93,99
	defb 05bh,062h	;cfd7   sigue hasta 91,98
	defb 059h,05eh	;cfd9   sigue hasta 89,94
	defb 056h,05eh	;cfdb   sigue hasta 86,94
	defb 052h,05bh	;cfdd   sigue hasta 82,91
	defb 050h,05ch	;cfdf   sigue hasta 80,92
	defb 04eh,05bh	;cfe1   sigue hasta 78,91
	defb 04ch,05dh	;cfe3   sigue hasta 76,93
	defb 04ch,061h	;cfe5   sigue hasta 76,97
	defb 0f9h,053h,05fh,008h	;cfe7   rellena desde 83,95 con el color 8
	defb 0fch,001h	;cfeb   color 1
	defb 0feh,044h,029h,058h,029h	;cfed   linea de 68,41 a 88,41
	defb 0ffh	;cff2   fin

; El puerto de Monbetsu
dibujo_cff3:
	defb 0fch,007h	;cff3   color 7
	defb 0fah,008h,008h,08fh,077h	;cff5   rectangulo lleno de 8,8 a 143,119
	defb 0fch,004h	;cffa   color 4
	defb 0feh,032h,031h,068h,013h	;cffc   linea de 50,49 a 104,19
	defb 08fh,02bh	;d001   sigue hasta 143,43
	defb 08fh,02bh	;d003   sigue hasta 143,43
	defb 08fh,031h	;d005   sigue hasta 143,49
	defb 032h,031h	;d007   sigue hasta 50,49
	defb 0f9h,064h,028h,004h	;d009   rellena desde 100,40 con el color 4
	defb 0fch,00eh	;d00d   color 14
	defb 0fah,038h,032h,08fh,077h	;d00f   rectangulo lleno de 56,50 a 143,119
	defb 0fch,00ah	;d014   color 10
	defb 0fah,038h,053h,08fh,055h	;d016   rectangulo lleno de 56,83 a 143,85
	defb 0fch,008h	;d01b   color 8
	defb 0feh,030h,077h,02fh,075h	;d01d   linea de 48,119 a 47,117
	defb 033h,062h	;d022   sigue hasta 51,98
	defb 036h,05ah	;d024   sigue hasta 54,90
	defb 043h,055h	;d026   sigue hasta 67,85
	defb 054h,055h	;d028   sigue hasta 84,85
	defb 05dh,057h	;d02a   sigue hasta 93,87
	defb 063h,05fh	;d02c   sigue hasta 99,95
	defb 063h,077h	;d02e   sigue hasta 99,119
	defb 030h,077h	;d030   sigue hasta 48,119
	defb 0fah,03ch,05fh,05ch,077h	;d032   rectangulo lleno de 60,95 a 92,119
	defb 0f9h,037h,06eh,008h	;d037   rellena desde 55,110 con el color 8
	defb 0fch,006h	;d03b   color 6
	defb 0feh,043h,056h,045h,05ch	;d03d   linea de 67,86 a 69,92
	defb 04ch,059h	;d042   sigue hasta 76,89
	defb 053h,05bh	;d044   sigue hasta 83,91
	defb 053h,056h	;d046   sigue hasta 83,86
	defb 0fch,001h	;d048   color 1
	defb 0feh,03bh,03fh,03ch,047h	;d04a   linea de 59,63 a 60,71
	defb 03ch,04bh	;d04f   sigue hasta 60,75
	defb 058h,04bh	;d051   sigue hasta 88,75
	defb 058h,03bh	;d053   sigue hasta 88,59
	defb 056h,037h	;d055   sigue hasta 86,55
	defb 051h,035h	;d057   sigue hasta 81,53
	defb 047h,035h	;d059   sigue hasta 71,53
	defb 03fh,039h	;d05b   sigue hasta 63,57
	defb 03bh,03fh	;d05d   sigue hasta 59,63
	defb 0f9h,046h,03ch,001h	;d05f   rellena desde 70,60 con el color 1
	defb 0fch,00bh	;d063   color 11
	defb 0feh,03ch,047h,03bh,049h	;d065   linea de 60,71 a 59,73
	defb 03dh,04dh	;d06a   sigue hasta 61,77
	defb 041h,04fh	;d06c   sigue hasta 65,79
	defb 046h,054h	;d06e   sigue hasta 70,84
	defb 055h,054h	;d070   sigue hasta 85,84
	defb 058h,04fh	;d072   sigue hasta 88,79
	defb 059h,04ah	;d074   sigue hasta 89,74
	defb 059h,040h	;d076   sigue hasta 89,64
	defb 055h,03dh	;d078   sigue hasta 85,61
	defb 050h,040h	;d07a   sigue hasta 80,64
	defb 04ah,041h	;d07c   sigue hasta 74,65
	defb 044h,03fh	;d07e   sigue hasta 68,63
	defb 041h,041h	;d080   sigue hasta 65,65
	defb 041h,04bh	;d082   sigue hasta 65,75
	defb 040h,048h	;d084   sigue hasta 64,72
	defb 03ch,047h	;d086   sigue hasta 60,71
	defb 0f9h,050h,046h,00bh	;d088   rellena desde 80,70 con el color 11
	defb 0fch,001h	;d08c   color 1
	defb 0feh,045h,045h,047h,043h	;d08e   linea de 69,69 a 71,67
	defb 04bh,043h	;d093   sigue hasta 75,67
	defb 0feh,052h,042h,053h,042h	;d095   linea de 82,66 a 83,66
	defb 056h,043h	;d09a   sigue hasta 86,67
	defb 0feh,046h,046h,04bh,046h	;d09c   linea de 70,70 a 75,70
	defb 0fah,048h,046h,04ah,047h	;d0a1   rectangulo lleno de 72,70 a 74,71
	defb 0feh,052h,045h,056h,045h	;d0a6   linea de 82,69 a 86,69
	defb 0fah,054h,045h,056h,046h	;d0ab   rectangulo lleno de 84,69 a 86,70
	defb 0feh,04eh,04dh,04fh,04dh	;d0b0   linea de 78,77 a 79,77
	defb 04fh,04ch	;d0b5   sigue hasta 79,76
	defb 0feh,04ch,051h,04fh,050h	;d0b7   linea de 76,81 a 79,80
	defb 050h,051h	;d0bc   sigue hasta 80,81
	defb 04fh,052h	;d0be   sigue hasta 79,82
	defb 04ch,051h	;d0c0   sigue hasta 76,81
	defb 0fch,006h	;d0c2   color 6
	defb 0feh,03fh,064h,03bh,06fh	;d0c4   linea de 63,100 a 59,111
	defb 040h,077h	;d0c9   sigue hasta 64,119
	defb 0feh,05bh,05eh,05bh,077h	;d0cb   linea de 91,94 a 91,119
	defb 0fch,005h	;d0d0   color 5
	defb 0feh,060h,077h,062h,05eh	;d0d2   linea de 96,119 a 98,94
	defb 064h,056h	;d0d7   sigue hasta 100,86
	defb 069h,051h	;d0d9   sigue hasta 105,81
	defb 073h,04dh	;d0db   sigue hasta 115,77
	defb 07eh,04dh	;d0dd   sigue hasta 126,77
	defb 088h,04eh	;d0df   sigue hasta 136,78
	defb 08bh,04fh	;d0e1   sigue hasta 139,79
	defb 08fh,055h	;d0e3   sigue hasta 143,85
	defb 08fh,077h	;d0e5   sigue hasta 143,119
	defb 060h,077h	;d0e7   sigue hasta 96,119
	defb 0fah,06eh,05ah,08fh,077h	;d0e9   rectangulo lleno de 110,90 a 143,119
	defb 0f9h,064h,06eh,005h	;d0ee   rellena desde 100,110 con el color 5
	defb 0fch,004h	;d0f2   color 4
	defb 0feh,069h,05fh,068h,072h	;d0f4   linea de 105,95 a 104,114
	defb 069h,077h	;d0f9   sigue hasta 105,119
	defb 0feh,08ch,05fh,08dh,06eh	;d0fb   linea de 140,95 a 141,110
	defb 08ch,077h	;d100   sigue hasta 140,119
	defb 0fch,00bh	;d102   color 11
	defb 0feh,06ch,043h,06ch,02fh	;d104   linea de 108,67 a 108,47
	defb 06eh,02ah	;d109   sigue hasta 110,42
	defb 072h,027h	;d10b   sigue hasta 114,39
	defb 07dh,026h	;d10d   sigue hasta 125,38
	defb 082h,029h	;d10f   sigue hasta 130,41
	defb 087h,02fh	;d111   sigue hasta 135,47
	defb 087h,039h	;d113   sigue hasta 135,57
	defb 086h,042h	;d115   sigue hasta 134,66
	defb 082h,047h	;d117   sigue hasta 130,71
	defb 07eh,04ah	;d119   sigue hasta 126,74
	defb 07eh,04dh	;d11b   sigue hasta 126,77
	defb 076h,051h	;d11d   sigue hasta 118,81
	defb 073h,04eh	;d11f   sigue hasta 115,78
	defb 073h,04ch	;d121   sigue hasta 115,76
	defb 070h,049h	;d123   sigue hasta 112,73
	defb 06ch,043h	;d125   sigue hasta 108,67
	defb 0f9h,078h,032h,00bh	;d127   rellena desde 120,50 con el color 11
	defb 0fch,004h	;d12b   color 4
	defb 0feh,078h,052h,078h,077h	;d12d   linea de 120,82 a 120,119
	defb 0feh,07ah,052h,07ah,077h	;d132   linea de 122,82 a 122,119
	defb 0fch,003h	;d137   color 3
	defb 0fah,06bh,02fh,088h,034h	;d139   rectangulo lleno de 107,47 a 136,52
	defb 0feh,06ch,02fh,06eh,02ah	;d13e   linea de 108,47 a 110,42
	defb 072h,027h	;d143   sigue hasta 114,39
	defb 07dh,026h	;d145   sigue hasta 125,38
	defb 082h,029h	;d147   sigue hasta 130,41
	defb 086h,02fh	;d149   sigue hasta 134,47
	defb 0f9h,078h,02bh,003h	;d14b   rellena desde 120,43 con el color 3
	defb 0fch,001h	;d14f   color 1
	defb 0feh,070h,03ah,074h,03bh	;d151   linea de 112,58 a 116,59
	defb 0feh,07ch,03bh,080h,03ah	;d156   linea de 124,59 a 128,58
	defb 0feh,077h,040h,078h,040h	;d15b   linea de 119,64 a 120,64
	defb 0fch,008h	;d160   color 8
	defb 0feh,075h,046h,078h,044h	;d162   linea de 117,70 a 120,68
	defb 07ah,046h	;d167   sigue hasta 122,70
	defb 075h,046h	;d169   sigue hasta 117,70
	defb 0fch,00dh	;d16b   color 13
	defb 0feh,008h,06bh,016h,06ah	;d16d   linea de 8,107 a 22,106
	defb 01eh,064h	;d172   sigue hasta 30,100
	defb 02fh,05eh	;d174   sigue hasta 47,94
	defb 022h,071h	;d176   sigue hasta 34,113
	defb 021h,077h	;d178   sigue hasta 33,119
	defb 008h,077h	;d17a   sigue hasta 8,119
	defb 008h,06bh	;d17c   sigue hasta 8,107
	defb 0f9h,014h,06eh,00dh	;d17e   rellena desde 20,110 con el color 13
	defb 0feh,018h,068h,01ch,056h	;d182   linea de 24,104 a 28,86
	defb 01eh,056h	;d187   sigue hasta 30,86
	defb 021h,062h	;d189   sigue hasta 33,98
	defb 0feh,01eh,056h,01eh,050h	;d18b   linea de 30,86 a 30,80
	defb 0fch,00fh	;d190   color 15
	defb 0fah,008h,065h,00eh,06ah	;d192   rectangulo lleno de 8,101 a 14,106
	defb 0fch,00eh	;d197   color 14
	defb 0fah,008h,062h,00eh,065h	;d199   rectangulo lleno de 8,98 a 14,101
	defb 0ffh	;d19e   fin

; La oficina del puerto
dibujo_d19f:
	defb 0fch,00eh	;d19f   color 14
	defb 0fah,008h,008h,08fh,077h	;d1a1   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00dh	;d1a6   color 13
	defb 0fah,008h,050h,08fh,077h	;d1a8   rectangulo lleno de 8,80 a 143,119
	defb 0fch,00fh	;d1ad   color 15
	defb 0feh,008h,06eh,08fh,06eh	;d1af   linea de 8,110 a 143,110
	defb 0fch,001h	;d1b4   color 1
	defb 0feh,07ah,062h,081h,04eh	;d1b6   linea de 122,98 a 129,78
	defb 089h,062h	;d1bb   sigue hasta 137,98
	defb 07ah,062h	;d1bd   sigue hasta 122,98
	defb 0f9h,082h,05ah,001h	;d1bf   rellena desde 130,90 con el color 1
	defb 0fch,00ah	;d1c3   color 10
	defb 0feh,00eh,059h,010h,04dh	;d1c5   linea de 14,89 a 16,77
	defb 00fh,048h	;d1ca   sigue hasta 15,72
	defb 012h,045h	;d1cc   sigue hasta 18,69
	defb 00fh,045h	;d1ce   sigue hasta 15,69
	defb 00fh,03eh	;d1d0   sigue hasta 15,62
	defb 010h,03dh	;d1d2   sigue hasta 16,61
	defb 019h,03dh	;d1d4   sigue hasta 25,61
	defb 01ah,03eh	;d1d6   sigue hasta 26,62
	defb 01ah,045h	;d1d8   sigue hasta 26,69
	defb 017h,045h	;d1da   sigue hasta 23,69
	defb 01ah,048h	;d1dc   sigue hasta 26,72
	defb 019h,04dh	;d1de   sigue hasta 25,77
	defb 01bh,059h	;d1e0   sigue hasta 27,89
	defb 00fh,059h	;d1e2   sigue hasta 15,89
	defb 0f9h,014h,050h,00ah	;d1e4   rellena desde 20,80 con el color 10
	defb 0fch,00fh	;d1e8   color 15
	defb 0feh,03eh,04fh,03eh,033h	;d1ea   linea de 62,79 a 62,51
	defb 04eh,033h	;d1ef   sigue hasta 78,51
	defb 059h,033h	;d1f1   sigue hasta 89,51
	defb 065h,038h	;d1f3   sigue hasta 101,56
	defb 06ah,047h	;d1f5   sigue hasta 106,71
	defb 06ah,052h	;d1f7   sigue hasta 106,82
	defb 067h,055h	;d1f9   sigue hasta 103,85
	defb 055h,04fh	;d1fb   sigue hasta 85,79
	defb 03eh,04fh	;d1fd   sigue hasta 62,79
	defb 0f9h,050h,046h,00fh	;d1ff   rellena desde 80,70 con el color 15
	defb 0fch,001h	;d203   color 1
	defb 0feh,048h,028h,047h,025h	;d205   linea de 72,40 a 71,37
	defb 043h,01ch	;d20a   sigue hasta 67,28
	defb 047h,015h	;d20c   sigue hasta 71,21
	defb 04fh,011h	;d20e   sigue hasta 79,17
	defb 058h,011h	;d210   sigue hasta 88,17
	defb 060h,016h	;d212   sigue hasta 96,22
	defb 062h,01dh	;d214   sigue hasta 98,29
	defb 060h,024h	;d216   sigue hasta 96,36
	defb 05eh,028h	;d218   sigue hasta 94,40
	defb 048h,028h	;d21a   sigue hasta 72,40
	defb 0f9h,050h,019h,001h	;d21c   rellena desde 80,25 con el color 1
	defb 0fch,005h	;d220   color 5
	defb 0feh,050h,037h,051h,03ah	;d222   linea de 80,55 a 81,58
	defb 04fh,04fh	;d227   sigue hasta 79,79
	defb 057h,04fh	;d229   sigue hasta 87,79
	defb 054h,03ah	;d22b   sigue hasta 84,58
	defb 055h,037h	;d22d   sigue hasta 85,55
	defb 052h,035h	;d22f   sigue hasta 82,53
	defb 050h,037h	;d231   sigue hasta 80,55
	defb 0f9h,053h,04bh,005h	;d233   rellena desde 83,75 con el color 5
	defb 0fch,00bh	;d237   color 11
	defb 0feh,048h,01ch,04ah,016h	;d239   linea de 72,28 a 74,22
	defb 04eh,015h	;d23e   sigue hasta 78,21
	defb 058h,015h	;d240   sigue hasta 88,21
	defb 05eh,01ah	;d242   sigue hasta 94,26
	defb 05fh,01eh	;d244   sigue hasta 95,30
	defb 05eh,022h	;d246   sigue hasta 94,34
	defb 05fh,02ah	;d248   sigue hasta 95,42
	defb 05ch,02fh	;d24a   sigue hasta 92,47
	defb 059h,033h	;d24c   sigue hasta 89,51
	defb 052h,035h	;d24e   sigue hasta 82,53
	defb 04ch,032h	;d250   sigue hasta 76,50
	defb 049h,02fh	;d252   sigue hasta 73,47
	defb 048h,02ch	;d254   sigue hasta 72,44
	defb 048h,029h	;d256   sigue hasta 72,41
	defb 049h,029h	;d258   sigue hasta 73,41
	defb 048h,022h	;d25a   sigue hasta 72,34
	defb 048h,01ch	;d25c   sigue hasta 72,28
	defb 0f9h,050h,01eh,00bh	;d25e   rellena desde 80,30 con el color 11
	defb 0fah,046h,027h,04ah,02ch	;d262   rectangulo lleno de 70,39 a 74,44
	defb 0fah,05eh,028h,060h,02ch	;d267   rectangulo lleno de 94,40 a 96,44
	defb 0fch,001h	;d26c   color 1
	defb 0feh,03dh,036h,03ah,039h	;d26e   linea de 61,54 a 58,57
	defb 037h,045h	;d273   sigue hasta 55,69
	defb 039h,04eh	;d275   sigue hasta 57,78
	defb 03ch,04fh	;d277   sigue hasta 60,79
	defb 03fh,04fh	;d279   sigue hasta 63,79
	defb 044h,04ah	;d27b   sigue hasta 68,74
	defb 045h,041h	;d27d   sigue hasta 69,65
	defb 045h,039h	;d27f   sigue hasta 69,57
	defb 042h,036h	;d281   sigue hasta 66,54
	defb 03dh,036h	;d283   sigue hasta 61,54
	defb 0f9h,03ch,046h,001h	;d285   rellena desde 60,70 con el color 1
	defb 0feh,060h,04bh,053h,050h	;d289   linea de 96,75 a 83,80
	defb 04dh,056h	;d28e   sigue hasta 77,86
	defb 04dh,05ah	;d290   sigue hasta 77,90
	defb 057h,05dh	;d292   sigue hasta 87,93
	defb 067h,055h	;d294   sigue hasta 103,85
	defb 067h,04eh	;d296   sigue hasta 103,78
	defb 060h,04bh	;d298   sigue hasta 96,75
	defb 0f9h,05ah,055h,001h	;d29a   rellena desde 90,85 con el color 1
	defb 0feh,05fh,047h,060h,04bh	;d29e   linea de 95,71 a 96,75
	defb 0fch,00bh	;d2a3   color 11
	defb 0feh,03dh,036h,03ah,02ah	;d2a5   linea de 61,54 a 58,42
	defb 03fh,026h	;d2aa   sigue hasta 63,38
	defb 043h,026h	;d2ac   sigue hasta 67,38
	defb 046h,028h	;d2ae   sigue hasta 70,40
	defb 044h,02ah	;d2b0   sigue hasta 68,42
	defb 044h,030h	;d2b2   sigue hasta 68,48
	defb 042h,036h	;d2b4   sigue hasta 66,54
	defb 03dh,036h	;d2b6   sigue hasta 61,54
	defb 0f9h,041h,02dh,00bh	;d2b8   rellena desde 65,45 con el color 11
	defb 0feh,04dh,057h,044h,054h	;d2bc   linea de 77,87 a 68,84
	defb 03eh,055h	;d2c1   sigue hasta 62,85
	defb 03eh,059h	;d2c3   sigue hasta 62,89
	defb 047h,05eh	;d2c5   sigue hasta 71,94
	defb 04dh,05ah	;d2c7   sigue hasta 77,90
	defb 04dh,057h	;d2c9   sigue hasta 77,87
	defb 0f9h,046h,05ah,00bh	;d2cb   rellena desde 70,90 con el color 11
	defb 0fch,001h	;d2cf   color 1
	defb 0feh,04fh,01ah,058h,01ah	;d2d1   linea de 79,26 a 88,26
	defb 0feh,04fh,01eh,058h,01eh	;d2d6   linea de 79,30 a 88,30
	defb 0fdh,04fh,024h	;d2db   punto en 79,36
	defb 0fdh,057h,024h	;d2de   punto en 87,36
	defb 0feh,048h,028h,04ah,028h	;d2e1   linea de 72,40 a 74,40
	defb 0fbh,04ah,026h,050h,02bh	;d2e6   rectangulo de 74,38 a 80,43
	defb 0feh,050h,028h,054h,028h	;d2eb   linea de 80,40 a 84,40
	defb 0fbh,054h,026h,05ah,02bh	;d2f0   rectangulo de 84,38 a 90,43
	defb 0feh,05ah,028h,05eh,028h	;d2f5   linea de 90,40 a 94,40
	defb 0feh,050h,030h,053h,02eh	;d2fa   linea de 80,48 a 83,46
	defb 056h,030h	;d2ff   sigue hasta 86,48
	defb 0feh,011h,041h,012h,041h	;d301   linea de 17,65 a 18,65
	defb 0feh,016h,041h,017h,041h	;d306   linea de 22,65 a 23,65
	defb 0feh,014h,042h,014h,044h	;d30b   linea de 20,66 a 20,68
	defb 0ffh	;d310   fin

; La viuda de Okumura
dibujo_d311:
	defb 0fch,00eh	;d311   color 14
	defb 0fah,008h,008h,08fh,077h	;d313   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ah	;d318   color 10
	defb 0fah,008h,058h,08fh,077h	;d31a   rectangulo lleno de 8,88 a 143,119
	defb 0fch,001h	;d31f   color 1
	defb 0fah,00fh,053h,08fh,057h	;d321   rectangulo lleno de 15,83 a 143,87
	defb 0feh,00fh,008h,00fh,053h	;d326   linea de 15,8 a 15,83
	defb 0feh,011h,054h,008h,059h	;d32b   linea de 17,84 a 8,89
	defb 0feh,011h,055h,008h,05ah	;d330   linea de 17,85 a 8,90
	defb 0feh,011h,053h,008h,058h	;d335   linea de 17,83 a 8,88
	defb 0fah,050h,01ch,082h,06dh	;d33a   rectangulo lleno de 80,28 a 130,109
	defb 0fah,046h,01fh,04fh,050h	;d33f   rectangulo lleno de 70,31 a 79,80
	defb 0fah,083h,01fh,08dh,050h	;d344   rectangulo lleno de 131,31 a 141,80
	defb 0fch,00fh	;d349   color 15
	defb 0fbh,053h,01fh,07fh,06bh	;d34b   rectangulo de 83,31 a 127,107
	defb 0fbh,053h,042h,07fh,04eh	;d350   rectangulo de 83,66 a 127,78
	defb 0feh,053h,056h,07fh,056h	;d355   linea de 83,86 a 127,86
	defb 0fbh,068h,056h,069h,06bh	;d35a   rectangulo de 104,86 a 105,107
	defb 0fbh,055h,05ch,057h,061h	;d35f   rectangulo de 85,92 a 87,97
	defb 0fbh,07bh,05ch,07dh,061h	;d364   rectangulo de 123,92 a 125,97
	defb 0fah,053h,01fh,07fh,042h	;d369   rectangulo lleno de 83,31 a 127,66
	defb 0fch,001h	;d36e   color 1
	defb 0fah,05eh,026h,074h,041h	;d370   rectangulo lleno de 94,38 a 116,65
	defb 0fch,00fh	;d375   color 15
	defb 0fah,060h,028h,072h,040h	;d377   rectangulo lleno de 96,40 a 114,64
	defb 0fch,008h	;d37c   color 8
	defb 0feh,059h,048h,05ah,049h	;d37e   linea de 89,72 a 90,73
	defb 059h,04ah	;d383   sigue hasta 89,74
	defb 059h,04dh	;d385   sigue hasta 89,77
	defb 061h,04dh	;d387   sigue hasta 97,77
	defb 061h,04ah	;d389   sigue hasta 97,74
	defb 060h,049h	;d38b   sigue hasta 96,73
	defb 061h,048h	;d38d   sigue hasta 97,72
	defb 059h,048h	;d38f   sigue hasta 89,72
	defb 0f9h,05dh,04bh,008h	;d391   rellena desde 93,75 con el color 8
	defb 0fch,003h	;d395   color 3
	defb 0feh,05ch,045h,05ch,047h	;d397   linea de 92,69 a 92,71
	defb 0feh,05eh,044h,05eh,047h	;d39c   linea de 94,68 a 94,71
	defb 0fch,00eh	;d3a1   color 14
	defb 0feh,04fh,050h,04fh,01eh	;d3a3   linea de 79,80 a 79,30
	defb 0feh,083h,01eh,083h,050h	;d3a8   linea de 131,30 a 131,80
	defb 0fch,00fh	;d3ad   color 15
	defb 0feh,019h,070h,019h,067h	;d3af   linea de 25,112 a 25,103
	defb 01ch,062h	;d3b4   sigue hasta 28,98
	defb 016h,059h	;d3b6   sigue hasta 22,89
	defb 017h,053h	;d3b8   sigue hasta 23,83
	defb 01bh,046h	;d3ba   sigue hasta 27,70
	defb 020h,045h	;d3bc   sigue hasta 32,69
	defb 038h,045h	;d3be   sigue hasta 56,69
	defb 039h,049h	;d3c0   sigue hasta 57,73
	defb 03dh,058h	;d3c2   sigue hasta 61,88
	defb 03ch,05fh	;d3c4   sigue hasta 60,95
	defb 037h,062h	;d3c6   sigue hasta 55,98
	defb 039h,066h	;d3c8   sigue hasta 57,102
	defb 039h,067h	;d3ca   sigue hasta 57,103
	defb 039h,070h	;d3cc   sigue hasta 57,112
	defb 037h,073h	;d3ce   sigue hasta 55,115
	defb 01ch,073h	;d3d0   sigue hasta 28,115
	defb 019h,070h	;d3d2   sigue hasta 25,112
	defb 0f9h,028h,050h,00fh	;d3d4   rellena desde 40,80 con el color 15
	defb 0fch,00dh	;d3d8   color 13
	defb 0feh,020h,045h,023h,053h	;d3da   linea de 32,69 a 35,83
	defb 030h,053h	;d3df   sigue hasta 48,83
	defb 032h,045h	;d3e1   sigue hasta 50,69
	defb 020h,045h	;d3e3   sigue hasta 32,69
	defb 0f9h,028h,04bh,00dh	;d3e5   rellena desde 40,75 con el color 13
	defb 0fch,00fh	;d3e9   color 15
	defb 0feh,01fh,040h,01ch,03ch	;d3eb   linea de 31,64 a 28,60
	defb 01fh,02bh	;d3f0   sigue hasta 31,43
	defb 02ah,02bh	;d3f2   sigue hasta 42,43
	defb 034h,030h	;d3f4   sigue hasta 52,48
	defb 038h,037h	;d3f6   sigue hasta 56,55
	defb 034h,040h	;d3f8   sigue hasta 52,64
	defb 01fh,040h	;d3fa   sigue hasta 31,64
	defb 0f9h,028h,032h,00fh	;d3fc   rellena desde 40,50 con el color 15
	defb 0fch,00bh	;d400   color 11
	defb 0feh,01fh,040h,020h,044h	;d402   linea de 31,64 a 32,68
	defb 020h,044h	;d407   sigue hasta 32,68
	defb 028h,047h	;d409   sigue hasta 40,71
	defb 028h,048h	;d40b   sigue hasta 40,72
	defb 02dh,048h	;d40d   sigue hasta 45,72
	defb 033h,044h	;d40f   sigue hasta 51,68
	defb 034h,040h	;d411   sigue hasta 52,64
	defb 034h,038h	;d413   sigue hasta 52,56
	defb 031h,036h	;d415   sigue hasta 49,54
	defb 02ah,034h	;d417   sigue hasta 42,52
	defb 023h,036h	;d419   sigue hasta 35,54
	defb 01fh,03ch	;d41b   sigue hasta 31,60
	defb 01fh,040h	;d41d   sigue hasta 31,64
	defb 0f9h,028h,03ch,00bh	;d41f   rellena desde 40,60 con el color 11
	defb 0feh,021h,062h,021h,065h	;d423   linea de 33,98 a 33,101
	defb 025h,068h	;d428   sigue hasta 37,104
	defb 027h,066h	;d42a   sigue hasta 39,102
	defb 026h,061h	;d42c   sigue hasta 38,97
	defb 024h,060h	;d42e   sigue hasta 36,96
	defb 021h,062h	;d430   sigue hasta 33,98
	defb 0f9h,023h,064h,00bh	;d432   rellena desde 35,100 con el color 11
	defb 0feh,02dh,060h,02ch,061h	;d436   linea de 45,96 a 44,97
	defb 02bh,066h	;d43b   sigue hasta 43,102
	defb 02dh,068h	;d43d   sigue hasta 45,104
	defb 032h,063h	;d43f   sigue hasta 50,99
	defb 02dh,060h	;d441   sigue hasta 45,96
	defb 0f9h,02dh,064h,00bh	;d443   rellena desde 45,100 con el color 11
	defb 0fch,001h	;d447   color 1
	defb 0fdh,026h,03ch	;d449   punto en 38,60
	defb 0fdh,02eh,03ch	;d44c   punto en 46,60
	defb 0fdh,02ah,041h	;d44f   punto en 42,65
	defb 0feh,028h,044h,02ch,044h	;d452   linea de 40,68 a 44,68
	defb 0fch,00fh	;d457   color 15
	defb 0feh,034h,045h,037h,045h	;d459   linea de 52,69 a 55,69
	defb 0fch,00eh	;d45e   color 14
	defb 0feh,022h,058h,026h,060h	;d460   linea de 34,88 a 38,96
	defb 0feh,031h,058h,02dh,05fh	;d465   linea de 49,88 a 45,95
	defb 0ffh	;d46a   fin

; El muñeco nipopo de la lágrima
dibujo_d46b:
	defb 0fch,004h	;d46b   color 4
	defb 0fah,008h,008h,08fh,077h	;d46d   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ah	;d472   color 10
	defb 0feh,038h,077h,03ch,06bh	;d474   linea de 56,119 a 60,107
	defb 03ch,063h	;d479   sigue hasta 60,99
	defb 035h,043h	;d47b   sigue hasta 53,67
	defb 03eh,033h	;d47d   sigue hasta 62,51
	defb 039h,033h	;d47f   sigue hasta 57,51
	defb 035h,031h	;d481   sigue hasta 53,49
	defb 036h,009h	;d483   sigue hasta 54,9
	defb 068h,009h	;d485   sigue hasta 104,9
	defb 069h,031h	;d487   sigue hasta 105,49
	defb 064h,033h	;d489   sigue hasta 100,51
	defb 05fh,033h	;d48b   sigue hasta 95,51
	defb 068h,043h	;d48d   sigue hasta 104,67
	defb 061h,063h	;d48f   sigue hasta 97,99
	defb 061h,06bh	;d491   sigue hasta 97,107
	defb 065h,077h	;d493   sigue hasta 101,119
	defb 038h,077h	;d495   sigue hasta 56,119
	defb 0fah,041h,00ch,05dh,077h	;d497   rectangulo lleno de 65,12 a 93,119
	defb 0f9h,03ch,046h,00ah	;d49c   rellena desde 60,70 con el color 10
	defb 0fch,00bh	;d4a0   color 11
	defb 0feh,03eh,033h,05fh,033h	;d4a2   linea de 62,51 a 95,51
	defb 0feh,049h,033h,042h,043h	;d4a7   linea de 73,51 a 66,67
	defb 048h,063h	;d4ac   sigue hasta 72,99
	defb 048h,06bh	;d4ae   sigue hasta 72,107
	defb 045h,077h	;d4b0   sigue hasta 69,119
	defb 0feh,054h,033h,05bh,043h	;d4b2   linea de 84,51 a 91,67
	defb 055h,063h	;d4b7   sigue hasta 85,99
	defb 055h,06bh	;d4b9   sigue hasta 85,107
	defb 058h,077h	;d4bb   sigue hasta 88,119
	defb 0feh,03ch,019h,03ch,026h	;d4bd   linea de 60,25 a 60,38
	defb 03fh,02dh	;d4c2   sigue hasta 63,45
	defb 042h,030h	;d4c4   sigue hasta 66,48
	defb 04dh,033h	;d4c6   sigue hasta 77,51
	defb 04ch,02eh	;d4c8   sigue hasta 76,46
	defb 050h,02eh	;d4ca   sigue hasta 80,46
	defb 04fh,033h	;d4cc   sigue hasta 79,51
	defb 05bh,030h	;d4ce   sigue hasta 91,48
	defb 05eh,02dh	;d4d0   sigue hasta 94,45
	defb 061h,025h	;d4d2   sigue hasta 97,37
	defb 061h,019h	;d4d4   sigue hasta 97,25
	defb 05eh,014h	;d4d6   sigue hasta 94,20
	defb 059h,013h	;d4d8   sigue hasta 89,19
	defb 054h,013h	;d4da   sigue hasta 84,19
	defb 050h,019h	;d4dc   sigue hasta 80,25
	defb 050h,028h	;d4de   sigue hasta 80,40
	defb 04dh,028h	;d4e0   sigue hasta 77,40
	defb 04dh,019h	;d4e2   sigue hasta 77,25
	defb 049h,013h	;d4e4   sigue hasta 73,19
	defb 044h,013h	;d4e6   sigue hasta 68,19
	defb 03fh,014h	;d4e8   sigue hasta 63,20
	defb 03ch,019h	;d4ea   sigue hasta 60,25
	defb 0f9h,046h,01eh,00bh	;d4ec   rellena desde 70,30 con el color 11
	defb 0fch,00ah	;d4f0   color 10
	defb 0fah,03fh,01eh,049h,01fh	;d4f2   rectangulo lleno de 63,30 a 73,31
	defb 0fah,054h,01eh,05eh,01fh	;d4f7   rectangulo lleno de 84,30 a 94,31
	defb 0fah,04dh,02bh,050h,02ch	;d4fc   rectangulo lleno de 77,43 a 80,44
	defb 0feh,055h,022h,055h,027h	;d501   linea de 85,34 a 85,39
	defb 056h,029h	;d506   sigue hasta 86,41
	defb 057h,029h	;d508   sigue hasta 87,41
	defb 058h,027h	;d50a   sigue hasta 88,39
	defb 057h,022h	;d50c   sigue hasta 87,34
	defb 0fch,00bh	;d50e   color 11
	defb 0fah,03ch,063h,061h,06bh	;d510   rectangulo lleno de 60,99 a 97,107
	defb 0ffh	;d515   fin

; Abashiri
dibujo_d516:
	defb 0fch,007h	;d516   color 7
	defb 0fah,008h,008h,08fh,041h	;d518   rectangulo lleno de 8,8 a 143,65
	defb 0fch,00bh	;d51d   color 11
	defb 0fah,008h,042h,08fh,077h	;d51f   rectangulo lleno de 8,66 a 143,119
	defb 0fch,00eh	;d524   color 14
	defb 0fah,030h,023h,068h,041h	;d526   rectangulo lleno de 48,35 a 104,65
	defb 0fch,001h	;d52b   color 1
	defb 0fah,038h,03dh,04ah,041h	;d52d   rectangulo lleno de 56,61 a 74,65
	defb 0fah,050h,03dh,054h,041h	;d532   rectangulo lleno de 80,61 a 84,65
	defb 0fah,056h,03dh,05ah,041h	;d537   rectangulo lleno de 86,61 a 90,65
	defb 0fch,00ah	;d53c   color 10
	defb 0fah,058h,018h,066h,022h	;d53e   rectangulo lleno de 88,24 a 102,34
	defb 0fah,037h,021h,03eh,022h	;d543   rectangulo lleno de 55,33 a 62,34
	defb 0fch,005h	;d548   color 5
	defb 0fah,037h,02bh,064h,030h	;d54a   rectangulo lleno de 55,43 a 100,48
	defb 0fah,037h,035h,064h,03ah	;d54f   rectangulo lleno de 55,53 a 100,58
	defb 0fch,00fh	;d554   color 15
	defb 0feh,028h,01dh,028h,04dh	;d556   linea de 40,29 a 40,77
	defb 036h,044h	;d55b   sigue hasta 54,68
	defb 036h,026h	;d55d   sigue hasta 54,38
	defb 028h,01dh	;d55f   sigue hasta 40,29
	defb 0f9h,02dh,032h,00fh	;d561   rellena desde 45,50 con el color 15
	defb 0fch,00ah	;d565   color 10
	defb 0fah,008h,008h,027h,04dh	;d567   rectangulo lleno de 8,8 a 39,77
	defb 0feh,008h,04dh,008h,05fh	;d56c   linea de 8,77 a 8,95
	defb 027h,04dh	;d571   sigue hasta 39,77
	defb 008h,04dh	;d573   sigue hasta 8,77
	defb 0f9h,00ah,05ah,00ah	;d575   rellena desde 10,90 con el color 10
	defb 0fch,001h	;d579   color 1
	defb 0feh,010h,03dh,010h,05ah	;d57b   linea de 16,61 a 16,90
	defb 01eh,052h	;d580   sigue hasta 30,82
	defb 01eh,03dh	;d582   sigue hasta 30,61
	defb 010h,03dh	;d584   sigue hasta 16,61
	defb 0f9h,019h,046h,001h	;d586   rellena desde 25,70 con el color 1
	defb 0fch,003h	;d58a   color 3
	defb 0feh,068h,02ch,068h,043h	;d58c   linea de 104,44 a 104,67
	defb 06eh,049h	;d591   sigue hasta 110,73
	defb 070h,049h	;d593   sigue hasta 112,73
	defb 070h,028h	;d595   sigue hasta 112,40
	defb 06eh,028h	;d597   sigue hasta 110,40
	defb 068h,02ch	;d599   sigue hasta 104,44
	defb 0f9h,069h,032h,003h	;d59b   rellena desde 105,50 con el color 3
	defb 0fch,00fh	;d59f   color 15
	defb 0feh,070h,024h,070h,04bh	;d5a1   linea de 112,36 a 112,75
	defb 08fh,05dh	;d5a6   sigue hasta 143,93
	defb 08fh,015h	;d5a8   sigue hasta 143,21
	defb 070h,024h	;d5aa   sigue hasta 112,36
	defb 0f9h,078h,032h,00fh	;d5ac   rellena desde 120,50 con el color 15
	defb 0fch,004h	;d5b0   color 4
	defb 0feh,072h,041h,072h,04bh	;d5b2   linea de 114,65 a 114,75
	defb 088h,05ah	;d5b7   sigue hasta 136,90
	defb 088h,047h	;d5b9   sigue hasta 136,71
	defb 072h,041h	;d5bb   sigue hasta 114,65
	defb 0f9h,078h,04bh,004h	;d5bd   rellena desde 120,75 con el color 4
	defb 0feh,072h,034h,072h,03dh	;d5c1   linea de 114,52 a 114,61
	defb 088h,041h	;d5c6   sigue hasta 136,65
	defb 088h,032h	;d5c8   sigue hasta 136,50
	defb 072h,034h	;d5ca   sigue hasta 114,52
	defb 0f9h,082h,03ch,004h	;d5cc   rellena desde 130,60 con el color 4
	defb 0feh,072h,028h,072h,030h	;d5d0   linea de 114,40 a 114,48
	defb 088h,02ch	;d5d5   sigue hasta 136,44
	defb 088h,01fh	;d5d7   sigue hasta 136,31
	defb 072h,028h	;d5d9   sigue hasta 114,40
	defb 0f9h,078h,02bh,004h	;d5db   rellena desde 120,43 con el color 4
	defb 0fch,002h	;d5df   color 2
	defb 0feh,02ah,023h,02ah,037h	;d5e1   linea de 42,35 a 42,55
	defb 02dh,037h	;d5e6   sigue hasta 45,55
	defb 02dh,025h	;d5e8   sigue hasta 45,37
	defb 02ah,023h	;d5ea   sigue hasta 42,35
	defb 0f9h,02ch,028h,002h	;d5ec   rellena desde 44,40 con el color 2
	defb 0fch,005h	;d5f0   color 5
	defb 0feh,00ah,025h,00ah,036h	;d5f2   linea de 10,37 a 10,54
	defb 023h,037h	;d5f7   sigue hasta 35,55
	defb 023h,02ch	;d5f9   sigue hasta 35,44
	defb 00ah,025h	;d5fb   sigue hasta 10,37
	defb 0f9h,014h,032h,005h	;d5fd   rellena desde 20,50 con el color 5
	defb 0feh,00ah,00dh,00ah,01fh	;d601   linea de 10,13 a 10,31
	defb 023h,027h	;d606   sigue hasta 35,39
	defb 023h,01bh	;d608   sigue hasta 35,27
	defb 00ah,00dh	;d60a   sigue hasta 10,13
	defb 0f9h,014h,019h,005h	;d60c   rellena desde 20,25 con el color 5
	defb 0feh,00ah,008h,023h,017h	;d610   linea de 10,8 a 35,23
	defb 023h,008h	;d615   sigue hasta 35,8
	defb 00ah,008h	;d617   sigue hasta 10,8
	defb 0f9h,019h,00ah,005h	;d619   rellena desde 25,10 con el color 5
	defb 0fch,00ah	;d61d   color 10
	defb 0feh,013h,008h,013h,039h	;d61f   linea de 19,8 a 19,57
	defb 0feh,01dh,008h,01dh,039h	;d624   linea de 29,8 a 29,57
	defb 0ffh	;d629   fin

; La prisión de Abashiri
dibujo_d62a:
	defb 0fch,007h	;d62a   color 7
	defb 0fah,008h,008h,08fh,077h	;d62c   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00eh	;d631   color 14
	defb 0fah,008h,04ah,08fh,077h	;d633   rectangulo lleno de 8,74 a 143,119
	defb 0fch,00ch	;d638   color 12
	defb 0feh,058h,049h,058h,02fh	;d63a   linea de 88,73 a 88,47
	defb 061h,02ch	;d63f   sigue hasta 97,44
	defb 06dh,02fh	;d641   sigue hasta 109,47
	defb 076h,024h	;d643   sigue hasta 118,36
	defb 07ah,022h	;d645   sigue hasta 122,34
	defb 07eh,02eh	;d647   sigue hasta 126,46
	defb 083h,029h	;d649   sigue hasta 131,41
	defb 087h,025h	;d64b   sigue hasta 135,37
	defb 08fh,02ch	;d64d   sigue hasta 143,44
	defb 08fh,049h	;d64f   sigue hasta 143,73
	defb 058h,049h	;d651   sigue hasta 88,73
	defb 0fah,058h,032h,08fh,049h	;d653   rectangulo lleno de 88,50 a 143,73
	defb 0f9h,078h,028h,00ch	;d658   rellena desde 120,40 con el color 12
	defb 0fch,006h	;d65c   color 6
	defb 0feh,008h,015h,012h,018h	;d65e   linea de 8,21 a 18,24
	defb 03dh,014h	;d663   sigue hasta 61,20
	defb 04bh,02ah	;d665   sigue hasta 75,42
	defb 06fh,038h	;d667   sigue hasta 111,56
	defb 06fh,04dh	;d669   sigue hasta 111,77
	defb 008h,063h	;d66b   sigue hasta 8,99
	defb 008h,015h	;d66d   sigue hasta 8,21
	defb 0fah,008h,01ch,03eh,054h	;d66f   rectangulo lleno de 8,28 a 62,84
	defb 0fah,040h,039h,06fh,04bh	;d674   rectangulo lleno de 64,57 a 111,75
	defb 0f9h,00ah,01bh,006h	;d679   rellena desde 10,27 con el color 6
	defb 0fch,005h	;d67d   color 5
	defb 0feh,012h,018h,03dh,014h	;d67f   linea de 18,24 a 61,20
	defb 02ah,021h	;d684   sigue hasta 42,33
	defb 012h,018h	;d686   sigue hasta 18,24
	defb 0f9h,028h,01ch,005h	;d688   rellena desde 40,28 con el color 5
	defb 0fch,001h	;d68c   color 1
	defb 0feh,008h,026h,02ah,02dh	;d68e   linea de 8,38 a 42,45
	defb 0feh,04bh,034h,06fh,03ch	;d693   linea de 75,52 a 111,60
	defb 0feh,02ah,022h,02ah,05ch	;d698   linea de 42,34 a 42,92
	defb 0feh,04bh,02ch,04bh,054h	;d69d   linea de 75,44 a 75,84
	defb 0feh,064h,04fh,064h,03ah	;d6a2   linea de 100,79 a 100,58
	defb 068h,03fh	;d6a7   sigue hasta 104,63
	defb 068h,04eh	;d6a9   sigue hasta 104,78
	defb 0feh,05ah,051h,05ah,037h	;d6ab   linea de 90,81 a 90,55
	defb 05eh,03eh	;d6b0   sigue hasta 94,62
	defb 05eh,050h	;d6b2   sigue hasta 94,80
	defb 0feh,01eh,05eh,01eh,02bh	;d6b4   linea de 30,94 a 30,43
	defb 025h,036h	;d6b9   sigue hasta 37,54
	defb 025h,05dh	;d6bb   sigue hasta 37,93
	defb 0feh,00fh,061h,00fh,028h	;d6bd   linea de 15,97 a 15,40
	defb 017h,035h	;d6c2   sigue hasta 23,53
	defb 017h,05fh	;d6c4   sigue hasta 23,95
	defb 0feh,030h,05ah,030h,041h	;d6c6   linea de 48,90 a 48,65
	defb 033h,039h	;d6cb   sigue hasta 51,57
	defb 038h,035h	;d6cd   sigue hasta 56,53
	defb 03eh,034h	;d6cf   sigue hasta 62,52
	defb 043h,036h	;d6d1   sigue hasta 67,54
	defb 047h,03ah	;d6d3   sigue hasta 71,58
	defb 048h,041h	;d6d5   sigue hasta 72,65
	defb 048h,055h	;d6d7   sigue hasta 72,85
	defb 0feh,035h,059h,035h,041h	;d6d9   linea de 53,89 a 53,65
	defb 037h,03ch	;d6de   sigue hasta 55,60
	defb 03ch,039h	;d6e0   sigue hasta 60,57
	defb 041h,03ah	;d6e2   sigue hasta 65,58
	defb 044h,03dh	;d6e4   sigue hasta 68,61
	defb 045h,041h	;d6e6   sigue hasta 69,65
	defb 045h,056h	;d6e8   sigue hasta 69,86
	defb 035h,059h	;d6ea   sigue hasta 53,89
	defb 0f9h,03ch,050h,001h	;d6ec   rellena desde 60,80 con el color 1
	defb 0feh,050h,053h,050h,035h	;d6f0   linea de 80,83 a 80,53
	defb 054h,03dh	;d6f5   sigue hasta 84,61
	defb 054h,053h	;d6f7   sigue hasta 84,83
	defb 0fch,00fh	;d6f9   color 15
	defb 0fah,088h,037h,08fh,06eh	;d6fb   rectangulo lleno de 136,55 a 143,110
	defb 0fch,00ah	;d700   color 10
	defb 0fah,086h,031h,08fh,037h	;d702   rectangulo lleno de 134,49 a 143,55
	defb 0fch,00dh	;d707   color 13
	defb 0fah,082h,03ah,088h,050h	;d709   rectangulo lleno de 130,58 a 136,80
	defb 0ffh	;d70e   fin

; La tienda de la prisión
dibujo_d70f:
	defb 0fch,005h	;d70f   color 5
	defb 0fah,008h,008h,08fh,077h	;d711   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00dh	;d716   color 13
	defb 0fah,008h,008h,045h,04eh	;d718   rectangulo lleno de 8,8 a 69,78
	defb 0fch,00fh	;d71d   color 15
	defb 0fah,008h,008h,040h,02dh	;d71f   rectangulo lleno de 8,8 a 64,45
	defb 0fah,008h,030h,040h,04ah	;d724   rectangulo lleno de 8,48 a 64,74
	defb 0fch,00ah	;d729   color 10
	defb 0fah,027h,06eh,08fh,077h	;d72b   rectangulo lleno de 39,110 a 143,119
	defb 0fch,003h	;d730   color 3
	defb 0feh,043h,06dh,04bh,04bh	;d732   linea de 67,109 a 75,75
	defb 050h,046h	;d737   sigue hasta 80,70
	defb 059h,043h	;d739   sigue hasta 89,67
	defb 05fh,041h	;d73b   sigue hasta 95,65
	defb 070h,041h	;d73d   sigue hasta 112,65
	defb 07ch,044h	;d73f   sigue hasta 124,68
	defb 080h,048h	;d741   sigue hasta 128,72
	defb 086h,065h	;d743   sigue hasta 134,101
	defb 085h,06dh	;d745   sigue hasta 133,109
	defb 043h,06dh	;d747   sigue hasta 67,109
	defb 0fah,050h,050h,07dh,06dh	;d749   rectangulo lleno de 80,80 a 125,109
	defb 0f9h,04bh,064h,003h	;d74e   rellena desde 75,100 con el color 3
	defb 0fch,00fh	;d752   color 15
	defb 0feh,059h,043h,05ah,048h	;d754   linea de 89,67 a 90,72
	defb 05dh,04bh	;d759   sigue hasta 93,75
	defb 066h,047h	;d75b   sigue hasta 102,71
	defb 071h,04ch	;d75d   sigue hasta 113,76
	defb 074h,048h	;d75f   sigue hasta 116,72
	defb 075h,042h	;d761   sigue hasta 117,66
	defb 070h,041h	;d763   sigue hasta 112,65
	defb 05fh,041h	;d765   sigue hasta 95,65
	defb 059h,043h	;d767   sigue hasta 89,67
	defb 0f9h,05fh,046h,00fh	;d769   rellena desde 95,70 con el color 15
	defb 0fbh,064h,048h,06bh,059h	;d76d   rectangulo de 100,72 a 107,89
	defb 0fah,067h,04dh,068h,04eh	;d772   rectangulo lleno de 103,77 a 104,78
	defb 0fah,067h,054h,068h,055h	;d777   rectangulo lleno de 103,84 a 104,85
	defb 0fch,001h	;d77c   color 1
	defb 0feh,050h,02dh,04fh,028h	;d77e   linea de 80,45 a 79,40
	defb 050h,01fh	;d783   sigue hasta 80,31
	defb 056h,014h	;d785   sigue hasta 86,20
	defb 05eh,010h	;d787   sigue hasta 94,16
	defb 064h,00eh	;d789   sigue hasta 100,14
	defb 06fh,00fh	;d78b   sigue hasta 111,15
	defb 07ah,012h	;d78d   sigue hasta 122,18
	defb 07eh,01ah	;d78f   sigue hasta 126,26
	defb 07fh,027h	;d791   sigue hasta 127,39
	defb 07dh,02ch	;d793   sigue hasta 125,44
	defb 056h,02ch	;d795   sigue hasta 86,44
	defb 054h,02ch	;d797   sigue hasta 84,44
	defb 054h,02eh	;d799   sigue hasta 84,46
	defb 050h,02dh	;d79b   sigue hasta 80,45
	defb 0f9h,064h,014h,001h	;d79d   rellena desde 100,20 con el color 1
	defb 0fch,00bh	;d7a1   color 11
	defb 0feh,05fh,041h,05ah,03dh	;d7a3   linea de 95,65 a 90,61
	defb 057h,038h	;d7a8   sigue hasta 87,56
	defb 056h,033h	;d7aa   sigue hasta 86,51
	defb 051h,031h	;d7ac   sigue hasta 81,49
	defb 050h,02dh	;d7ae   sigue hasta 80,45
	defb 054h,02ch	;d7b0   sigue hasta 84,44
	defb 056h,02ch	;d7b2   sigue hasta 86,44
	defb 059h,029h	;d7b4   sigue hasta 89,41
	defb 05ch,025h	;d7b6   sigue hasta 92,37
	defb 05fh,01eh	;d7b8   sigue hasta 95,30
	defb 060h,025h	;d7ba   sigue hasta 96,37
	defb 065h,02ah	;d7bc   sigue hasta 101,42
	defb 069h,02ah	;d7be   sigue hasta 105,42
	defb 066h,026h	;d7c0   sigue hasta 102,38
	defb 068h,01eh	;d7c2   sigue hasta 104,30
	defb 06dh,025h	;d7c4   sigue hasta 109,37
	defb 073h,029h	;d7c6   sigue hasta 115,41
	defb 07ah,02dh	;d7c8   sigue hasta 122,45
	defb 07dh,02dh	;d7ca   sigue hasta 125,45
	defb 07dh,031h	;d7cc   sigue hasta 125,49
	defb 07ah,033h	;d7ce   sigue hasta 122,51
	defb 078h,039h	;d7d0   sigue hasta 120,57
	defb 075h,03eh	;d7d2   sigue hasta 117,62
	defb 071h,041h	;d7d4   sigue hasta 113,65
	defb 068h,044h	;d7d6   sigue hasta 104,68
	defb 05fh,041h	;d7d8   sigue hasta 95,65
	defb 0f9h,064h,032h,00bh	;d7da   rellena desde 100,50 con el color 11
	defb 0fch,001h	;d7de   color 1
	defb 0feh,05bh,02ch,05eh,029h	;d7e0   linea de 91,44 a 94,41
	defb 061h,028h	;d7e5   sigue hasta 97,40
	defb 062h,029h	;d7e7   sigue hasta 98,41
	defb 0fah,060h,02eh,061h,02fh	;d7e9   rectangulo lleno de 96,46 a 97,47
	defb 0feh,06eh,02ah,06fh,029h	;d7ee   linea de 110,42 a 111,41
	defb 072h,029h	;d7f3   sigue hasta 114,41
	defb 075h,02ch	;d7f5   sigue hasta 117,44
	defb 0fah,070h,02eh,071h,02fh	;d7f7   rectangulo lleno de 112,46 a 113,47
	defb 0fdh,068h,038h	;d7fc   punto en 104,56
	defb 0fch,009h	;d7ff   color 9
	defb 0feh,066h,03ch,068h,03eh	;d801   linea de 102,60 a 104,62
	defb 06bh,03ch	;d806   sigue hasta 107,60
	defb 066h,03ch	;d808   sigue hasta 102,60
	defb 0f9h,068h,03dh,009h	;d80a   rellena desde 104,61 con el color 9
	defb 0fch,00ah	;d80e   color 10
	defb 0feh,00eh,02dh,011h,01ch	;d810   linea de 14,45 a 17,28
	defb 00fh,018h	;d815   sigue hasta 15,24
	defb 011h,013h	;d817   sigue hasta 17,19
	defb 011h,00fh	;d819   sigue hasta 17,15
	defb 017h,00fh	;d81b   sigue hasta 23,15
	defb 017h,013h	;d81d   sigue hasta 23,19
	defb 019h,017h	;d81f   sigue hasta 25,23
	defb 017h,01ch	;d821   sigue hasta 23,28
	defb 01ah,02dh	;d823   sigue hasta 26,45
	defb 00eh,02dh	;d825   sigue hasta 14,45
	defb 0f9h,014h,028h,00ah	;d827   rellena desde 20,40 con el color 10
	defb 0feh,027h,02dh,02ah,01bh	;d82b   linea de 39,45 a 42,27
	defb 028h,017h	;d830   sigue hasta 40,23
	defb 02ah,014h	;d832   sigue hasta 42,20
	defb 02ah,00fh	;d834   sigue hasta 42,15
	defb 031h,00fh	;d836   sigue hasta 49,15
	defb 031h,014h	;d838   sigue hasta 49,20
	defb 033h,017h	;d83a   sigue hasta 51,23
	defb 031h,01bh	;d83c   sigue hasta 49,27
	defb 034h,02dh	;d83e   sigue hasta 52,45
	defb 027h,02dh	;d840   sigue hasta 39,45
	defb 0f9h,02dh,028h,00ah	;d842   rellena desde 45,40 con el color 10
	defb 0feh,027h,04ah,029h,042h	;d846   linea de 39,74 a 41,66
	defb 02ah,03dh	;d84b   sigue hasta 42,61
	defb 02bh,03ch	;d84d   sigue hasta 43,60
	defb 02ah,03bh	;d84f   sigue hasta 42,59
	defb 02ah,037h	;d851   sigue hasta 42,55
	defb 02bh,035h	;d853   sigue hasta 43,53
	defb 02dh,036h	;d855   sigue hasta 45,54
	defb 034h,036h	;d857   sigue hasta 52,54
	defb 037h,034h	;d859   sigue hasta 55,52
	defb 037h,038h	;d85b   sigue hasta 55,56
	defb 037h,03bh	;d85d   sigue hasta 55,59
	defb 038h,03dh	;d85f   sigue hasta 56,61
	defb 037h,041h	;d861   sigue hasta 55,65
	defb 038h,046h	;d863   sigue hasta 56,70
	defb 039h,04ah	;d865   sigue hasta 57,74
	defb 027h,04ah	;d867   sigue hasta 39,74
	defb 0f9h,032h,046h,00ah	;d869   rellena desde 50,70 con el color 10
	defb 0fch,001h	;d86d   color 1
	defb 0feh,030h,039h,030h,03ah	;d86f   linea de 48,57 a 48,58
	defb 0feh,033h,039h,033h,03ah	;d874   linea de 51,57 a 51,58
	defb 0feh,030h,03ch,031h,03dh	;d879   linea de 48,60 a 49,61
	defb 032h,03dh	;d87e   sigue hasta 50,61
	defb 033h,03ch	;d880   sigue hasta 51,60
	defb 0ffh	;d882   fin

; Jingoro Urata
dibujo_d883:
	defb 0fch,00eh	;d883   color 14
	defb 0fah,008h,008h,08fh,077h	;d885   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00dh	;d88a   color 13
	defb 0fah,008h,06eh,08fh,077h	;d88c   rectangulo lleno de 8,110 a 143,119
	defb 0fch,00ch	;d891   color 12
	defb 0feh,01eh,06dh,021h,05eh	;d893   linea de 30,109 a 33,94
	defb 026h,051h	;d898   sigue hasta 38,81
	defb 035h,04bh	;d89a   sigue hasta 53,75
	defb 04ah,049h	;d89c   sigue hasta 74,73
	defb 064h,049h	;d89e   sigue hasta 100,73
	defb 064h,04dh	;d8a0   sigue hasta 100,77
	defb 077h,04dh	;d8a2   sigue hasta 119,77
	defb 080h,050h	;d8a4   sigue hasta 128,80
	defb 088h,05bh	;d8a6   sigue hasta 136,91
	defb 08ch,06dh	;d8a8   sigue hasta 140,109
	defb 01eh,06dh	;d8aa   sigue hasta 30,109
	defb 0fah,029h,055h,080h,06dh	;d8ac   rectangulo lleno de 41,85 a 128,109
	defb 0f9h,027h,059h,00ch	;d8b1   rellena desde 39,89 con el color 12
	defb 0fch,00fh	;d8b5   color 15
	defb 0feh,043h,04bh,045h,05ch	;d8b7   linea de 67,75 a 69,92
	defb 04bh,064h	;d8bc   sigue hasta 75,100
	defb 056h,05bh	;d8be   sigue hasta 86,91
	defb 05eh,064h	;d8c0   sigue hasta 94,100
	defb 06dh,059h	;d8c2   sigue hasta 109,89
	defb 075h,04ch	;d8c4   sigue hasta 117,76
	defb 0feh,02eh,06bh,031h,06dh	;d8c6   linea de 46,107 a 49,109
	defb 0feh,030h,064h,034h,068h	;d8cb   linea de 48,100 a 52,104
	defb 035h,06dh	;d8d0   sigue hasta 53,109
	defb 0feh,07fh,062h,079h,067h	;d8d2   linea de 127,98 a 121,103
	defb 076h,06dh	;d8d7   sigue hasta 118,109
	defb 0feh,07eh,069h,07ah,06dh	;d8d9   linea de 126,105 a 122,109
	defb 0fbh,055h,060h,057h,063h	;d8de   rectangulo de 85,96 a 87,99
	defb 0feh,044h,02ch,047h,02eh	;d8e3   linea de 68,44 a 71,46
	defb 078h,037h	;d8e8   sigue hasta 120,55
	defb 07ch,037h	;d8ea   sigue hasta 124,55
	defb 080h,02fh	;d8ec   sigue hasta 128,47
	defb 080h,022h	;d8ee   sigue hasta 128,34
	defb 075h,016h	;d8f0   sigue hasta 117,22
	defb 05fh,010h	;d8f2   sigue hasta 95,16
	defb 053h,011h	;d8f4   sigue hasta 83,17
	defb 04ch,015h	;d8f6   sigue hasta 76,21
	defb 046h,020h	;d8f8   sigue hasta 70,32
	defb 044h,02ch	;d8fa   sigue hasta 68,44
	defb 0fah,050h,018h,074h,02dh	;d8fc   rectangulo lleno de 80,24 a 116,45
	defb 0f9h,04bh,023h,00fh	;d901   rellena desde 75,35 con el color 15
	defb 0fch,00bh	;d905   color 11
	defb 0feh,04bh,04dh,048h,045h	;d907   linea de 75,77 a 72,69
	defb 048h,03ah	;d90c   sigue hasta 72,58
	defb 044h,037h	;d90e   sigue hasta 68,55
	defb 043h,02eh	;d910   sigue hasta 67,46
	defb 044h,02dh	;d912   sigue hasta 68,45
	defb 047h,02dh	;d914   sigue hasta 71,45
	defb 04bh,023h	;d916   sigue hasta 75,35
	defb 051h,019h	;d918   sigue hasta 81,25
	defb 05ah,017h	;d91a   sigue hasta 90,23
	defb 066h,01bh	;d91c   sigue hasta 102,27
	defb 073h,01fh	;d91e   sigue hasta 115,31
	defb 077h,025h	;d920   sigue hasta 119,37
	defb 078h,02eh	;d922   sigue hasta 120,46
	defb 076h,037h	;d924   sigue hasta 118,55
	defb 07ch,037h	;d926   sigue hasta 124,55
	defb 079h,03fh	;d928   sigue hasta 121,63
	defb 074h,045h	;d92a   sigue hasta 116,69
	defb 072h,049h	;d92c   sigue hasta 114,73
	defb 06ch,050h	;d92e   sigue hasta 108,80
	defb 068h,053h	;d930   sigue hasta 104,83
	defb 061h,055h	;d932   sigue hasta 97,85
	defb 05bh,057h	;d934   sigue hasta 91,87
	defb 055h,058h	;d936   sigue hasta 85,88
	defb 051h,055h	;d938   sigue hasta 81,85
	defb 04eh,050h	;d93a   sigue hasta 78,80
	defb 04bh,04dh	;d93c   sigue hasta 75,77
	defb 0fah,050h,021h,06fh,04ah	;d93e   rectangulo lleno de 80,33 a 111,74
	defb 0f9h,04bh,03ch,00bh	;d943   rellena desde 75,60 con el color 11
	defb 0fch,00ah	;d947   color 10
	defb 0feh,04eh,050h,051h,052h	;d949   linea de 78,80 a 81,82
	defb 055h,054h	;d94e   sigue hasta 85,84
	defb 05bh,055h	;d950   sigue hasta 91,85
	defb 061h,055h	;d952   sigue hasta 97,85
	defb 0fch,001h	;d954   color 1
	defb 0feh,059h,021h,066h,022h	;d956   linea de 89,33 a 102,34
	defb 06fh,025h	;d95b   sigue hasta 111,37
	defb 0feh,056h,026h,063h,026h	;d95d   linea de 86,38 a 99,38
	defb 06eh,02ah	;d962   sigue hasta 110,42
	defb 0fbh,056h,02eh,057h,02fh	;d964   rectangulo de 86,46 a 87,47
	defb 0fbh,06ah,032h,06bh,033h	;d969   rectangulo de 106,50 a 107,51
	defb 0feh,050h,02dh,054h,02dh	;d96e   linea de 80,45 a 84,45
	defb 0feh,050h,02fh,053h,02fh	;d973   linea de 80,47 a 83,47
	defb 0feh,06eh,033h,070h,034h	;d978   linea de 110,51 a 112,52
	defb 0feh,06eh,035h,070h,036h	;d97d   linea de 110,53 a 112,54
	defb 0feh,056h,032h,052h,034h	;d982   linea de 86,50 a 82,52
	defb 04eh,033h	;d987   sigue hasta 78,51
	defb 0feh,067h,036h,069h,03ah	;d989   linea de 103,54 a 105,58
	defb 06dh,03bh	;d98e   sigue hasta 109,59
	defb 0feh,059h,03bh,058h,03ch	;d990   linea de 89,59 a 88,60
	defb 061h,03fh	;d995   sigue hasta 97,63
	defb 062h,03eh	;d997   sigue hasta 98,62
	defb 0feh,050h,044h,051h,042h	;d999   linea de 80,68 a 81,66
	defb 059h,03ch	;d99e   sigue hasta 89,60
	defb 0feh,062h,03eh,064h,046h	;d9a0   linea de 98,62 a 100,70
	defb 062h,049h	;d9a5   sigue hasta 98,73
	defb 0feh,055h,043h,060h,046h	;d9a7   linea de 85,67 a 96,70
	defb 0feh,057h,048h,05bh,049h	;d9ac   linea de 87,72 a 91,73
	defb 0feh,04eh,040h,04bh,043h	;d9b1   linea de 78,64 a 75,67
	defb 04bh,045h	;d9b6   sigue hasta 75,69
	defb 0feh,067h,047h,067h,04bh	;d9b8   linea de 103,71 a 103,75
	defb 065h,04eh	;d9bd   sigue hasta 101,78
	defb 0fch,008h	;d9bf   color 8
	defb 0fah,020h,03bh,027h,046h	;d9c1   rectangulo lleno de 32,59 a 39,70
	defb 0fah,025h,046h,027h,04bh	;d9c6   rectangulo lleno de 37,70 a 39,75
	defb 0fah,01bh,046h,01dh,04bh	;d9cb   rectangulo lleno de 27,70 a 29,75
	defb 0fah,018h,044h,022h,046h	;d9d0   rectangulo lleno de 24,68 a 34,70
	defb 0fch,005h	;d9d5   color 5
	defb 0feh,019h,032h,013h,037h	;d9d7   linea de 25,50 a 19,55
	defb 013h,044h	;d9dc   sigue hasta 19,68
	defb 020h,044h	;d9de   sigue hasta 32,68
	defb 022h,042h	;d9e0   sigue hasta 34,66
	defb 022h,03dh	;d9e2   sigue hasta 34,61
	defb 022h,036h	;d9e4   sigue hasta 34,54
	defb 01eh,032h	;d9e6   sigue hasta 30,50
	defb 019h,032h	;d9e8   sigue hasta 25,50
	defb 0f9h,01eh,03ch,005h	;d9ea   rellena desde 30,60 con el color 5
	defb 0fch,00bh	;d9ee   color 11
	defb 0fah,018h,02ch,01fh,030h	;d9f0   rectangulo lleno de 24,44 a 31,48
	defb 0fdh,017h,02eh	;d9f5   punto en 23,46
	defb 0fch,005h	;d9f8   color 5
	defb 0fah,019h,028h,01fh,02bh	;d9fa   rectangulo lleno de 25,40 a 31,43
	defb 0feh,017h,02bh,018h,02bh	;d9ff   linea de 23,43 a 24,43
	defb 0fch,001h	;da04   color 1
	defb 0fdh,01ah,02dh	;da06   punto en 26,45
	defb 0fah,01ch,02ch,01fh,02dh	;da09   rectangulo lleno de 28,44 a 31,45
	defb 0fch,00dh	;da0e   color 13
	defb 0fah,008h,039h,01ch,03bh	;da10   rectangulo lleno de 8,57 a 28,59
	defb 0fah,008h,03ch,017h,04ch	;da15   rectangulo lleno de 8,60 a 23,76
	defb 0ffh	;da1a   fin

; El Koropokkuri
dibujo_da1b:
	defb 0fch,003h	;da1b   color 3
	defb 0fah,008h,008h,08fh,077h	;da1d   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00fh	;da22   color 15
	defb 0feh,063h,05dh,063h,047h	;da24   linea de 99,93 a 99,71
	defb 060h,047h	;da29   sigue hasta 96,71
	defb 057h,046h	;da2b   sigue hasta 87,70
	defb 057h,040h	;da2d   sigue hasta 87,64
	defb 054h,041h	;da2f   sigue hasta 84,65
	defb 054h,043h	;da31   sigue hasta 84,67
	defb 052h,047h	;da33   sigue hasta 82,71
	defb 04bh,045h	;da35   sigue hasta 75,69
	defb 049h,043h	;da37   sigue hasta 73,67
	defb 049h,040h	;da39   sigue hasta 73,64
	defb 04bh,03dh	;da3b   sigue hasta 75,61
	defb 050h,03bh	;da3d   sigue hasta 80,59
	defb 05fh,02fh	;da3f   sigue hasta 95,47
	defb 066h,02dh	;da41   sigue hasta 102,45
	defb 07eh,02dh	;da43   sigue hasta 126,45
	defb 082h,02eh	;da45   sigue hasta 130,46
	defb 086h,031h	;da47   sigue hasta 134,49
	defb 087h,037h	;da49   sigue hasta 135,55
	defb 081h,03eh	;da4b   sigue hasta 129,62
	defb 081h,04eh	;da4d   sigue hasta 129,78
	defb 084h,05dh	;da4f   sigue hasta 132,93
	defb 063h,05dh	;da51   sigue hasta 99,93
	defb 0fah,063h,033h,07dh,05dh	;da53   rectangulo lleno de 99,51 a 125,93
	defb 0f9h,05fh,037h,00fh	;da58   rellena desde 95,55 con el color 15
	defb 0fch,005h	;da5c   color 5
	defb 0feh,063h,05dh,063h,04eh	;da5e   linea de 99,93 a 99,78
	defb 081h,04eh	;da63   sigue hasta 129,78
	defb 084h,05dh	;da65   sigue hasta 132,93
	defb 063h,05dh	;da67   sigue hasta 99,93
	defb 0fah,063h,04eh,080h,05dh	;da69   rectangulo lleno de 99,78 a 128,93
	defb 0f9h,082h,05ah,005h	;da6e   rellena desde 130,90 con el color 5
	defb 0fch,001h	;da72   color 1
	defb 0feh,06ah,00eh,06fh,011h	;da74   linea de 106,14 a 111,17
	defb 06fh,028h	;da79   sigue hasta 111,40
	defb 087h,028h	;da7b   sigue hasta 135,40
	defb 087h,00bh	;da7d   sigue hasta 135,11
	defb 075h,00ah	;da7f   sigue hasta 117,10
	defb 06ah,00eh	;da81   sigue hasta 106,14
	defb 0f9h,078h,01eh,001h	;da83   rellena desde 120,30 con el color 1
	defb 0fch,00bh	;da87   color 11
	defb 0feh,06fh,015h,068h,022h	;da89   linea de 111,21 a 104,34
	defb 06ch,028h	;da8e   sigue hasta 108,40
	defb 06fh,02ah	;da90   sigue hasta 111,42
	defb 06fh,02dh	;da92   sigue hasta 111,45
	defb 074h,02fh	;da94   sigue hasta 116,47
	defb 07ah,02fh	;da96   sigue hasta 122,47
	defb 07dh,02dh	;da98   sigue hasta 125,45
	defb 07dh,02bh	;da9a   sigue hasta 125,43
	defb 081h,028h	;da9c   sigue hasta 129,40
	defb 07fh,024h	;da9e   sigue hasta 127,36
	defb 07fh,022h	;daa0   sigue hasta 127,34
	defb 081h,023h	;daa2   sigue hasta 129,35
	defb 082h,022h	;daa4   sigue hasta 130,34
	defb 082h,01ch	;daa6   sigue hasta 130,28
	defb 081h,01bh	;daa8   sigue hasta 129,27
	defb 07fh,01dh	;daaa   sigue hasta 127,29
	defb 07fh,015h	;daac   sigue hasta 127,21
	defb 06fh,015h	;daae   sigue hasta 111,21
	defb 0f9h,07ah,01eh,00bh	;dab0   rellena desde 122,30 con el color 11
	defb 0f9h,06bh,023h,00bh	;dab4   rellena desde 107,35 con el color 11
	defb 0fch,00ah	;dab8   color 10
	defb 0feh,008h,02eh,013h,02eh	;daba   linea de 8,46 a 19,46
	defb 024h,03dh	;dabf   sigue hasta 36,61
	defb 03dh,03dh	;dac1   sigue hasta 61,61
	defb 051h,050h	;dac3   sigue hasta 81,80
	defb 08fh,060h	;dac5   sigue hasta 143,96
	defb 08fh,077h	;dac7   sigue hasta 143,119
	defb 008h,077h	;dac9   sigue hasta 8,119
	defb 008h,02eh	;dacb   sigue hasta 8,46
	defb 0fah,008h,041h,037h,077h	;dacd   rectangulo lleno de 8,65 a 55,119
	defb 0fah,037h,064h,082h,077h	;dad2   rectangulo lleno de 55,100 a 130,119
	defb 0f9h,00ah,03ch,00ah	;dad7   rellena desde 10,60 con el color 10
	defb 0fch,001h	;dadb   color 1
	defb 0feh,024h,03dh,03ch,054h	;dadd   linea de 36,61 a 60,84
	defb 08fh,06dh	;dae2   sigue hasta 143,109
	defb 0feh,008h,050h,019h,061h	;dae4   linea de 8,80 a 25,97
	defb 053h,077h	;dae9   sigue hasta 83,119
	defb 0feh,019h,077h,019h,061h	;daeb   linea de 25,119 a 25,97
	defb 03ch,054h	;daf0   sigue hasta 60,84
	defb 0feh,044h,056h,051h,050h	;daf2   linea de 68,86 a 81,80
	defb 0fch,006h	;daf7   color 6
	defb 0feh,00ch,043h,013h,055h	;daf9   linea de 12,67 a 19,85
	defb 029h,04eh	;dafe   sigue hasta 41,78
	defb 02bh,049h	;db00   sigue hasta 43,73
	defb 05eh,03fh	;db02   sigue hasta 94,63
	defb 05eh,03ch	;db04   sigue hasta 94,60
	defb 02ah,046h	;db06   sigue hasta 42,70
	defb 022h,043h	;db08   sigue hasta 34,67
	defb 00ch,043h	;db0a   sigue hasta 12,67
	defb 0f9h,01eh,04bh,006h	;db0c   rellena desde 30,75 con el color 6
	defb 0fch,00bh	;db10   color 11
	defb 0feh,050h,03bh,04bh,03dh	;db12   linea de 80,59 a 75,61
	defb 049h,040h	;db17   sigue hasta 73,64
	defb 049h,043h	;db19   sigue hasta 73,67
	defb 04bh,045h	;db1b   sigue hasta 75,69
	defb 052h,047h	;db1d   sigue hasta 82,71
	defb 054h,043h	;db1f   sigue hasta 84,67
	defb 054h,03eh	;db21   sigue hasta 84,62
	defb 050h,03bh	;db23   sigue hasta 80,59
	defb 0f9h,04eh,041h,00bh	;db25   rellena desde 78,65 con el color 11
	defb 0f9h,052h,040h,00bh	;db29   rellena desde 82,64 con el color 11
	defb 0feh,063h,03bh,05fh,03bh	;db2d   linea de 99,59 a 95,59
	defb 057h,040h	;db32   sigue hasta 87,64
	defb 057h,046h	;db34   sigue hasta 87,70
	defb 060h,047h	;db36   sigue hasta 96,71
	defb 063h,047h	;db38   sigue hasta 99,71
	defb 063h,03bh	;db3a   sigue hasta 99,59
	defb 0f9h,05ch,041h,00bh	;db3c   rellena desde 92,65 con el color 11
	defb 0fch,001h	;db40   color 1
	defb 0feh,070h,01ch,070h,01dh	;db42   linea de 112,28 a 112,29
	defb 0feh,079h,01ch,079h,01dh	;db47   linea de 121,28 a 121,29
	defb 0feh,06ah,025h,077h,025h	;db4c   linea de 106,37 a 119,37
	defb 0feh,064h,03bh,068h,03bh	;db51   linea de 100,59 a 104,59
	defb 06fh,039h	;db56   sigue hasta 111,57
	defb 077h,034h	;db58   sigue hasta 119,52
	defb 0feh,064h,047h,06ah,047h	;db5a   linea de 100,71 a 106,71
	defb 078h,043h	;db5f   sigue hasta 120,67
	defb 081h,03eh	;db61   sigue hasta 129,62
	defb 0fch,00fh	;db63   color 15
	defb 0feh,018h,043h,012h,04ah	;db65   linea de 24,67 a 18,74
	defb 019h,050h	;db6a   sigue hasta 25,80
	defb 01dh,04fh	;db6c   sigue hasta 29,79
	defb 01bh,043h	;db6e   sigue hasta 27,67
	defb 018h,043h	;db70   sigue hasta 24,67
	defb 0f9h,019h,04bh,00fh	;db72   rellena desde 25,75 con el color 15
	defb 0fah,06fh,013h,088h,015h	;db76   rectangulo lleno de 111,19 a 136,21
	defb 0feh,088h,013h,088h,015h	;db7b   linea de 136,19 a 136,21
	defb 08ch,017h	;db80   sigue hasta 140,23
	defb 08ch,011h	;db82   sigue hasta 140,17
	defb 088h,013h	;db84   sigue hasta 136,19
	defb 0f9h,08ah,014h,00fh	;db86   rellena desde 138,20 con el color 15
	defb 0ffh	;db8a   fin

; El cartel de los marigoke
dibujo_db8b:
	defb 0fch,005h	;db8b   color 5
	defb 0fah,008h,008h,08fh,01ah	;db8d   rectangulo lleno de 8,8 a 143,26
	defb 0fch,00ch	;db92   color 12
	defb 0feh,008h,017h,032h,013h	;db94   linea de 8,23 a 50,19
	defb 064h,018h	;db99   sigue hasta 100,24
	defb 08fh,016h	;db9b   sigue hasta 143,22
	defb 08fh,01bh	;db9d   sigue hasta 143,27
	defb 008h,01bh	;db9f   sigue hasta 8,27
	defb 008h,017h	;dba1   sigue hasta 8,23
	defb 0fah,008h,01bh,08fh,04ah	;dba3   rectangulo lleno de 8,27 a 143,74
	defb 0f9h,00ah,01ah,00ch	;dba8   rellena desde 10,26 con el color 12
	defb 0fch,00ah	;dbac   color 10
	defb 0fah,008h,04bh,08fh,077h	;dbae   rectangulo lleno de 8,75 a 143,119
	defb 0fch,00dh	;dbb3   color 13
	defb 0feh,03ch,008h,036h,01eh	;dbb5   linea de 60,8 a 54,30
	defb 062h,01eh	;dbba   sigue hasta 98,30
	defb 064h,008h	;dbbc   sigue hasta 100,8
	defb 03ch,008h	;dbbe   sigue hasta 60,8
	defb 0f9h,03fh,00ah,00dh	;dbc0   rellena desde 63,10 con el color 13
	defb 0feh,023h,064h,023h,077h	;dbc4   linea de 35,100 a 35,119
	defb 04dh,077h	;dbc9   sigue hasta 77,119
	defb 050h,064h	;dbcb   sigue hasta 80,100
	defb 023h,064h	;dbcd   sigue hasta 35,100
	defb 0f9h,032h,06eh,00dh	;dbcf   rellena desde 50,110 con el color 13
	defb 0fch,00fh	;dbd3   color 15
	defb 0fah,018h,01eh,087h,064h	;dbd5   rectangulo lleno de 24,30 a 135,100
	defb 0fah,018h,01eh,022h,077h	;dbda   rectangulo lleno de 24,30 a 34,119
	defb 0fah,07dh,01eh,087h,077h	;dbdf   rectangulo lleno de 125,30 a 135,119
	defb 0ffh	;dbe4   fin

; Memoria del autor: el cargador en BASIC, con su SAVE
resto_3:
	defb 00dh,009h,00dh,047h,0d3h,06fh,0d0h,092h,0f3h,062h,002h,09eh,0deh,06bh,0dfh,009h	;dbe5
	defb 0c9h,048h,0d3h,06fh,0d0h,062h,024h,016h,0d8h,062h,024h,0c3h,038h,0d7h,0c3h,038h	;dbf5
	defb 0d7h,0c3h,00fh,0dch,0c3h,02ch,0dch,0c3h,043h,0dch,0edh,073h,004h,0f3h,031h,000h	;dc05
	defb 0dch,0cdh,068h,0f3h,0fbh,0cdh,034h,040h,0f5h,0cdh,06bh,0f3h,0fbh,0f1h,0edh,07bh	;dc15
	defb 004h,0f3h,03eh,000h,0c8h,03dh,0c9h,0edh,073h,004h,0f3h,031h,000h,0dch,0cdh,068h	;dc25
	defb 0f3h,0fbh,0cdh,078h,040h,0cdh,06bh,0f3h,0fbh,0edh,07bh,004h,0f3h,0c9h,079h,0edh	;dc35
	defb 073h,004h,0f3h,031h,000h,0dch,0cdh,068h,0f3h,0fbh,0cdh,08fh,040h,0cdh,06bh,0f3h	;dc45
	defb 0fbh,0edh,07bh,004h,0f3h,0c9h,000h,043h,04fh,04dh,04dh,041h,065h,0dch,06eh,0ddh	;dc55
	defb 000h,090h,0deh,0ffh,000h,000h,000h,000h,000h,0ffh,014h,080h,064h,000h,03ah,08fh	;dc65
	defb 0e6h,053h,041h,056h,045h,022h,04ch,04fh,041h,044h,045h,052h,000h,021h,080h,06eh	;dc75
	defb 000h,092h,020h,00fh,014h,02ch,00ch,0ffh,0a5h,000h,03dh,080h,078h,000h,0c5h,020h	;dc85
	defb 012h,03ah,0a0h,020h,00fh,01eh,03ah,0bdh,020h,00fh,00fh,02ch,012h,02ch,012h,03ah	;dc95
	defb 09fh,03ah,0cch,020h,0ebh,000h,04ch,080h,082h,000h,0cfh,022h,046h,04fh,04eh,054h	;dca5
	defb 02eh,04fh,042h,04ah,000h,069h,080h,08ch,000h,0c9h,028h,018h,029h,0efh,011h,03ah	;dcb5
	defb 0c9h,028h,016h,029h,0efh,00ch,000h,008h,03ah,0c9h,028h,017h,029h,0efh,00ch,000h	;dcc5
	defb 00bh,000h,071h,080h,096h,000h,0c5h,020h,012h,000h,077h,080h,0a0h,000h,08ch,000h	;dcd5
	defb 089h,080h,0aah,000h,082h,020h,049h,0efh,00ch,000h,0b0h,020h,0d9h,020h,00ch,00ch	;dce5
	defb 0b0h,000h,0a3h,080h,0b4h,000h,020h,087h,020h,044h,024h,03ah,098h,020h,049h,02ch	;dcf5
	defb 0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h,029h,000h,0a9h,080h,0beh,000h	;dd05
	defb 083h,000h,0bch,080h,0c8h,000h,097h,020h,0ddh,0efh,00ch,000h,0b0h,03ah,041h,0efh	;dd15
	defb 0ddh,028h,011h,029h,000h,0c4h,080h,0d2h,000h,03ah,08fh,0e6h,000h,0e5h,080h,0dch	;dd25
	defb 000h,0d8h,020h,016h,02ch,01ah,03ah,091h,022h,04ch,04fh,047h,020h,049h,04eh,020h	;dd35
	defb 053h,04fh,046h,054h,020h,050h,052h,045h,053h,045h,04eh,054h,053h,000h,009h,081h	;dd45
	defb 0e6h,000h,091h,020h,0dfh,014h,029h,03bh,022h,04fh,048h,04fh,054h,053h,055h,04bh	;dd55
	defb 055h,020h,04eh,049h,020h,04bh,049h,059h,055h,000h,05fh,0b1h,05fh,026h,060h,09ch	;dd65
	defb 000h,092h,0f3h,010h,018h,0c0h,004h,084h,002h,07dh,078h,094h,001h,010h,018h,0e5h	;dd75
	defb 05fh,0b1h,05fh,026h,060h,09ch,09fh,092h,0f3h,010h,008h,0c0h,004h,084h,002h,038h	;dd85
	defb 000h,000h,000h,008h,008h,0fch,000h,003h,000h,038h,000h,054h,006h,0fch,000h,003h	;dd95
	defb 000h,0a2h,000h,092h,0f3h,054h,00ah,0d5h,0ddh,0ddh,0e5h,0fdh,0e5h,0e5h,0d5h,0c5h	;dda5
	defb 0f5h,0d9h,008h,0f5h,0e5h,02ah,0d7h,0ddh,07dh,0b4h,0e1h,0ddh,021h,038h,000h,0fdh	;ddb5
	defb 02ah,0c0h,0fch,020h,023h,0f1h,0edh,073h,0d7h,0ddh,031h,0aeh,0ddh,0cdh,01ch,000h	;ddc5
	defb 0f3h,031h,000h,000h,0e5h,021h,000h,000h,022h,0d7h,0ddh,0e1h,008h,0d9h,0f1h,0c1h	;ddd5
	defb 0d1h,0e1h,0fdh,0e1h,0ddh,0e1h,0fbh,0c9h,0f1h,0cdh,01ch,000h,018h,0eeh,0cdh,0c1h	;dde5
	defb 0deh,0fah,003h,0deh,0dbh,0a8h,057h,0a1h,0b0h,0cdh,080h,0f3h,07bh,0c9h,0cdh,010h	;ddf5
	defb 0dfh,0cah,019h,0dfh,0e5h,0cdh,0e6h,0deh,0e3h,0c5h,0cdh,0f3h,0ddh,018h,021h,0d5h	;de05
	defb 0cdh,0c1h,0deh,0fah,024h,0deh,0d1h,0dbh,0a8h,057h,0a1h,0b0h,0c3h,085h,0f3h,0cdh	;de15
	defb 010h,0dfh,0cah,01fh,0dfh,0e3h,0e5h,0cdh,0e6h,0deh,0d1h,0e3h,0c5h,0cdh,014h,0deh	;de25
	defb 0c1h,0e3h,0f5h,078h,0e6h,03fh,0b1h,0cdh,046h,000h,0f1h,0e1h,0c9h,0e3h,0f5h,0d5h	;de35
	defb 07eh,0f5h,0fdh,0e1h,023h,05eh,023h,056h,023h,0d5h,0ddh,0e1h,0d1h,0f1h,0e3h,0d9h	;de45
	defb 008h,0fdh,0e5h,0f1h,0ddh,0e5h,0e1h,0cdh,0c1h,0deh,0fah,06bh,0deh,000h,000h,000h	;de55
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0dfh,0cdh,0e6h,0deh,0f5h	;de65
	defb 0fdh,0e1h,07ah,0feh,009h,0d2h,0c9h,06eh,0f7h,001h,0a7h,06ah,0e5h,0c3h,0f4h,06eh	;de75
	defb 07ah,0feh,009h,0d2h,095h,06eh,0f7h,001h,0e7h,069h,0c9h,000h,06fh,068h,06fh,073h	;de85
	defb 061h,076h,065h,072h,06fh,062h,06ah,000h,000h,001h,000h,068h,000h,000h,000h,03dh	;de95
	defb 00bh,000h,000h,040h,03ch,00ch,001h,00ch,001h,000h,000h,000h,068h,000h,000h,000h	;dea5
	defb 07dh,0a4h,0b2h,021h,0c5h,0fch,009h,077h,0e1h,079h,018h,0dah,0f3h,0f5h,07ch,007h	;deb5
	defb 007h,0e6h,003h,05fh,01ch,03eh,0c0h,007h,007h,01dh,020h,0fbh,05fh,02fh,04fh,0f1h	;dec5
	defb 0f5h,0e6h,003h,047h,004h,03eh,0abh,0c6h,055h,010h,0fch,057h,0a3h,047h,0f1h,0a7h	;ded5
	defb 0c9h,0f5h,07ah,0e6h,0c0h,04fh,0f1h,0f5h,057h,0dbh,0a8h,047h,0e6h,03fh,0b1h,0f5h	;dee5
	defb 07ah,00fh,00fh,0e6h,003h,057h,014h,03eh,0abh,0c6h,055h,015h,020h,0fbh,0a3h,057h	;def5
	defb 07bh,02fh,067h,0f1h,0cdh,03bh,000h,0f1h,0e6h,003h,0c9h,014h,0e5h,05fh,0b1h,05fh	;df05
	defb 0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0b1h,05fh	;df15
	defb 026h,060h,098h,08fh,092h,0f3h,024h,012h,0aeh,00ch,002h,00dh,07dh,078h,098h,001h	;df25
	defb 010h,004h,0f3h,004h,00ch,055h,0e5h,05fh,0b1h,05fh,026h,060h,098h,0c8h,092h,0f3h	;df35
	defb 010h,004h,0c0h,004h,084h,002h,0bfh,0f1h,022h,001h,000h,004h,0f3h,004h,00ch,055h	;df45
	defb 010h,040h,01dh,05eh,027h,001h,00ah,000h,095h,0edh,0d4h,0ffh,077h,076h,01fh,076h	;df55
	defb 042h,000h,092h,0f3h,010h,004h,07bh,060h,095h,0edh,090h,0deh,095h,0f1h,000h,002h	;df65
	defb 000h,004h,010h,001h,001h,001h,09bh,0deh,075h,045h,0fch,068h,063h,0e0h,068h,080h	;df75
	defb 092h,0f3h,010h,000h,066h,0feh,08bh,0f3h,0f3h,06ch,068h,080h,001h,046h,065h,000h	;df85
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;df95
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;dfa5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;dfb5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;dfc5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;dfd5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;dfe5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;dff5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0e5h,05fh	;e005
	defb 0b1h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,09ch,0cah,092h,0f3h,0e5h,05fh,0b1h,05fh	;e015
	defb 026h,060h,098h,08fh,092h,0f3h,010h,004h,0c0h,004h,013h,00fh,0e5h,05fh,0b1h,05fh	;e025
	defb 026h,060h,0e5h,05fh,0b1h,05fh,026h,060h,094h,0d1h,092h,0f3h,024h,012h,0aeh,00ch	;e035
	defb 002h,00dh,038h,000h,080h,000h,000h,004h,0fch,000h,003h,000h,038h,000h,0e5h,05fh	;e045
	defb 0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,05ch,00fh,09dh,00dh,001h,000h,03fh,001h	;e055
	defb 07fh,004h,0ech,0fbh,0e1h,0fbh,05eh,00dh,0e8h,00ch,09fh,000h,080h,000h,000h,004h	;e065
	defb 0fch,000h,003h,000h,09fh,000h,042h,000h,085h,00dh,042h,00dh,081h,00ah,02bh,009h	;e075
	defb 0d3h,008h,042h,00dh,001h,00dh,013h,001h,064h,00ah,00bh,009h,02bh,009h,0d3h,008h	;e085
	defb 03bh,00ah,006h,054h,00ah,000h,00dh,054h,092h,0f3h,054h,006h,042h,001h,080h,0e1h	;e095
	defb 01eh,080h,00ah,054h,042h,006h,038h,05bh,05dh,081h,034h,087h,03bh,036h,0fdh,0e5h	;e0a5
	defb 0ddh,0e5h,0e5h,0d5h,0c5h,0f5h,0d9h,008h,0ddh,021h,038h,000h,0fdh,02ah,0c0h,0fch	;e0b5
	defb 0cdh,01ch,000h,0f3h,008h,0d9h,0f1h,0c1h,0d1h,0e1h,0ddh,0e1h,0fdh,0e1h,0fbh,0c9h	;e0c5
	defb 0cdh,0a3h,0e1h,0fah,0e5h,0e0h,0dbh,0a8h,057h,0a1h,0b0h,0cdh,080h,0f3h,07bh,0c9h	;e0d5
	defb 0cdh,0f2h,0e1h,0cah,0fbh,0e1h,0e5h,0cdh,0c8h,0e1h,0e3h,0c5h,0cdh,0d5h,0e0h,018h	;e0e5
	defb 021h,0d5h,0cdh,0a3h,0e1h,0fah,006h,0e1h,0d1h,0dbh,0a8h,057h,0a1h,0b0h,0c3h,085h	;e0f5
	defb 0f3h,0cdh,0f2h,0e1h,0cah,001h,0e2h,0e3h,0e5h,0cdh,0c8h,0e1h,0d1h,0e3h,0c5h,0cdh	;e105
	defb 0f6h,0e0h,0c1h,0e3h,0f5h,078h,0e6h,03fh,0b1h,0cdh,046h,000h,0f1h,0e1h,0c9h,0e3h	;e115
	defb 0f5h,0d5h,07eh,0f5h,0fdh,0e1h,023h,05eh,023h,056h,023h,0d5h,0ddh,0e1h,0d1h,0f1h	;e125
	defb 0e3h,0d9h,008h,0fdh,0e5h,0f1h,0ddh,0e5h,0e1h,0cdh,0a3h,0e1h,0fah,04dh,0e1h,0dbh	;e135
	defb 0a8h,0f5h,0a1h,0b0h,0d9h,0c3h,08ch,0f3h,0cdh,0f2h,0e1h,0cah,009h,0e2h,0cdh,0c8h	;e145
	defb 0e1h,0f5h,0fdh,0e1h,0e5h,0c5h,04fh,006h,000h,07dh,0a4h,0b2h,021h,0c5h,0fch,009h	;e155
	defb 077h,0e5h,008h,0d9h,0cdh,036h,0e1h,0d9h,008h,0e1h,0c1h,0d1h,078h,0e6h,03fh,0b1h	;e165
	defb 0f3h,0cdh,04bh,000h,073h,008h,0d9h,0c9h,0cdh,0a3h,0e1h,0fah,08ah,0e1h,0dbh,0a8h	;e175
	defb 0a1h,0b0h,0d3h,0a8h,0c9h,0cdh,0f2h,0e1h,0cah,01eh,0e2h,0e5h,0cdh,0c8h,0e1h,04fh	;e185
	defb 006h,000h,07dh,0a4h,0b2h,021h,0c5h,0fch,009h,077h,0e1h,079h,018h,0dah,0f3h,0f5h	;e195
	defb 07ch,007h,007h,0e6h,003h,05fh,01ch,03eh,0c0h,007h,007h,01dh,020h,0fbh,05fh,02fh	;e1a5
	defb 04fh,0f1h,0f5h,0e6h,003h,047h,004h,03eh,0abh,0c6h,055h,010h,0fch,057h,0a3h,047h	;e1b5
	defb 0f1h,0a7h,0c9h,0f5h,07ah,0e6h,0c0h,04fh,0f1h,0f5h,057h,0dbh,0a8h,047h,0e6h,03fh	;e1c5
	defb 0b1h,0f5h,07ah,00fh,00fh,0e6h,003h,057h,014h,03eh,0abh,0c6h,055h,015h,020h,0fbh	;e1d5
	defb 0a3h,057h,07bh,02fh,067h,0f1h,0cdh,03bh,000h,0f1h,0e6h,003h,0c9h,014h,015h,0c0h	;e1e5
	defb 047h,07bh,0feh,003h,078h,0c9h,0cdh,026h,0e2h,05eh,018h,005h,0d1h,0cdh,026h,0e2h	;e1f5
	defb 073h,078h,018h,02bh,0cdh,01eh,0e2h,0e5h,0c5h,008h,0d9h,0cdh,098h,0f3h,0d9h,008h	;e205
	defb 0c1h,0cdh,006h,0e2h,0e1h,070h,008h,0d9h,0c9h,0cdh,026h,0e2h,021h,0c5h,0fch,072h	;e215
	defb 0c9h,00fh,00fh,0e6h,003h,057h,03ah,0ffh,0ffh,02fh,047h,0e6h,0fch,0b2h,057h,032h	;e225
	defb 0ffh,0ffh,07bh,0c9h,018h,006h,0f5h,03ah,042h,0f3h,018h,004h,0f5h,03ah,048h,0f3h	;e235
	defb 0e5h,0d5h,0c5h,026h,040h,0cdh,024h,000h,0c1h,0d1h,0e1h,0f1h,0c9h,0f5h,0e5h,0d5h	;e245
	defb 0c5h,0cdh,02dh,040h,0f5h,026h,040h,03ah,042h,0f3h,0cdh,024h,000h,0f1h,0c1h,0d1h	;e255
	defb 0e1h,0edh,0b0h,0e5h,0d5h,0c5h,026h,040h,0cdh,024h,000h,0c1h,0d1h,0e1h,0f1h,0c9h	;e265
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e275
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e285
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,09dh,0dch,0ffh,0f9h,0c6h,05eh,04dh,059h,002h	;e295
	defb 001h,059h,0f3h,092h,0f3h,010h,000h,0cfh,0feh,09dh,062h,023h,07dh,000h,000h,0ffh	;e2a5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e2b5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e2c5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e2d5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e2e5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e2f5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e305
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e315
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e325
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e335
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e345
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e355
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e365
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,082h,0e3h,08bh,0e4h,000h,000h,0ffh	;e375
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e385
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e395
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e3a5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e3b5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e3c5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e3d5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e3e5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e3f5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e405
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e415
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e425
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e435
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e445
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e455
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e465
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e475
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,0ffh	;e485
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e495
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e4a5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e4b5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e4c5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e4d5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e4e5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e4f5
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e505
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e515
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e525
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e535
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e545
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e555
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e565
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	;e575
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	;e585
	defb 0f8h,0ffh,0ffh,003h,040h,000h,0ffh,06fh,000h,007h,080h,000h,009h,0a0h,000h,00bh	;e595
	defb 0f0h,0ffh,00dh,0f0h,0ffh,00fh,000h,001h,011h,020h,001h,013h,040h,001h,015h,060h	;e5a5
	defb 001h,0ffh,08fh,001h,019h,0a0h,001h,01bh,0c0h,001h,01dh,0e0h,001h,01fh,0f0h,0ffh	;e5b5
	defb 021h,020h,002h,023h,040h,002h,025h,060h,002h,027h,0f0h,0ffh,029h,0a0h,002h,02bh	;e5c5
	defb 0c0h,002h,02dh,0e0h,002h,02fh,0f0h,0ffh,031h,020h,003h,033h,040h,003h,0fbh,060h	;e5d5
	defb 003h,037h,080h,003h,039h,0a0h,003h,03bh,0c0h,003h,0ffh,0efh,003h,03fh,000h,004h	;e5e5
	defb 041h,020h,004h,043h,040h,004h,045h,0f0h,0ffh,047h,080h,004h,049h,0a0h,004h,04bh	;e5f5
	defb 0c0h,004h,04dh,0e0h,004h,04fh,0f0h,0ffh,051h,020h,005h,053h,040h,005h,055h,060h	;e605
	defb 005h,057h,080h,005h,059h,0f0h,0ffh,05bh,0c0h,005h,05dh,0f0h,0ffh,05fh,000h,006h	;e615
	defb 061h,020h,006h,0ffh,04fh,006h,065h,060h,006h,067h,080h,006h,0ffh,0afh,006h,06bh	;e625
	defb 0c0h,006h,06dh,0e0h,006h,06fh,0f0h,0ffh,071h,020h,007h,073h,040h,007h,075h,060h	;e635
	defb 007h,0ffh,08fh,007h,079h,0f0h,0ffh,07bh,0c0h,007h,07dh,0e0h,007h,07fh,000h,008h	;e645
	defb 0ffh,02fh,008h,083h,040h,008h,085h,060h,008h,0ffh,08fh,008h,089h,0a0h,008h,08bh	;e655
	defb 0c0h,008h,08dh,0f0h,0ffh,08fh,000h,009h,091h,020h,009h,093h,0f0h,0ffh,095h,060h	;e665
	defb 009h,097h,080h,009h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09fh,000h,00ah	;e675
	defb 0ffh,02fh,00ah,0a3h,040h,00ah,0a5h,060h,00ah,0ffh,0ffh,0ffh,0ffh,0afh,00ah,0abh	;e685
	defb 0c0h,00ah,0adh,0e0h,00ah,0ffh,00fh,00bh,0b1h,020h,00bh,0b3h,040h,00bh,0b5h,060h	;e695
	defb 00bh,0b7h,080h,00bh,0b9h,0a0h,00bh,0ffh,0cfh,00bh,0bdh,0f0h,0ffh,0bfh,0f0h,0ffh	;e6a5
	defb 0c1h,020h,00ch,0c3h,040h,00ch,0c5h,0f0h,0ffh,0c7h,080h,00ch,0c9h,0a0h,00ch,0ffh	;e6b5
	defb 0cfh,00ch,0cdh,0e0h,00ch,0cfh,000h,00dh,0d1h,020h,00dh,0d3h,040h,00dh,0d5h,060h	;e6c5
	defb 00dh,0d7h,080h,00dh,0d9h,0a0h,00dh,0dbh,0c0h,00dh,0ffh,0ffh,0ffh,0dfh,0f0h,0ffh	;e6d5
	defb 0e1h,020h,00eh,0e3h,040h,00eh,0ffh,06fh,00eh,0e7h,080h,00eh,0e9h,0f0h,0ffh,0ebh	;e6e5
	defb 0c0h,00eh,0edh,0e0h,00eh,0ffh,00fh,00fh,0f1h,020h,00fh,0f3h,0f0h,0ffh,0f5h,060h	;e6f5
	defb 00fh,0f7h,080h,00fh,00ah,0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e705
	defb 0ffh,0ffh,0ffh,0ffh,04fh,010h,007h,0f1h,0ffh,0ffh,0ffh,0ffh,009h,0f1h,0ffh,0ffh	;e715
	defb 0ffh,0ffh,0ffh,0efh,010h,00fh,0f1h,0ffh,0ffh,02fh,011h,013h,0f1h,0ffh,0ffh,06fh	;e725
	defb 011h,017h,0f1h,0ffh,0ffh,0afh,011h,01bh,0f1h,0ffh,0ffh,0efh,011h,01fh,001h,012h	;e735
	defb 021h,021h,012h,0ffh,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e745
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e755
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e765
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e775
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e785
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e795
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7a5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7b5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7c5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7d5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7e5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7f5
