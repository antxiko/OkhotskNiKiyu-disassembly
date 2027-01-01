; ==========================================================================
; Okhotsk ni Kiyu (ASCII, 1985) - escena2
; Generado por tools/genera.py. Da los 26.624 bytes que carga la cinta, de 8000h a E7FFh.
; ==========================================================================

	org 08000h

	defb 000h	;8000   asi empieza siempre un programa BASIC

; ===== EL PROGRAMA BASIC: 349 lineas. En limpio, src/escena2.lst =====

; ===== EL ARRANQUE =====
; La orden con la que el autor lo grababa: act2msx.bas
	defw 08019h,10	;8001   10
	defb 03ah,08fh,0e6h,073h,061h,076h,065h,022h,061h,063h,074h,032h,06dh,073h,078h,02eh	;8005   'save"act2msx.bas
	defb 062h,061h,073h,000h	;8015
; Reserva la memoria desde A900h para los mensajes, el codigo y los dibujos; casi todo son enteros
	defw 0802bh,20	;8019   20
	defb 092h,00fh,064h,02ch,00ch,0ffh,0a8h,03ah,0ach,020h,041h,0f2h,05ah,000h	;801d   CLEAR100,&HA8FF:DEFINT A-Z
; CTRL y STOP no paran el programa: solo pita
	defw 08045h,25	;802b   25
	defb 095h,020h,090h,020h,08dh,020h,00eh,010h,027h,03ah,090h,020h,095h,03ah,098h,020h	;802f   ON STOP GOSUB 10000:STOP ON:POKE &HFBB1,0
	defb 00ch,0b1h,0fbh,02ch,011h,000h	;803f
; Las teclas de funcion, vacias
	defw 0805dh,30	;8045   30
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah,0cch,020h,049h,02ch,022h	;8049   FOR I=1 TO 10:KEY I,"":NEXT
	defb 022h,03ah,083h,000h	;8059
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 0806ah,40	;805d   40
	defb 097h,020h,0ddh,011h,0efh,00ch,000h,0c0h,000h	;8061   DEF USR0=&HC000
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 08077h,50	;806a   50
	defb 097h,020h,0ddh,012h,0efh,00ch,003h,0c0h,000h	;806e   DEF USR1=&HC003
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 08084h,60	;8077   60
	defb 097h,020h,0ddh,013h,0efh,00ch,006h,0c0h,000h	;807b   DEF USR2=&HC006
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 0809fh,70	;8084   70
	defb 097h,020h,0ddh,014h,0efh,00ch,056h,001h,020h,020h,03ah,08fh,0e6h,04bh,049h,04ch	;8088   DEF USR3=&H156  'KILL BUFF
	defb 04ch,020h,042h,055h,046h,046h,000h	;8098
; Las senales que pasan de una orden a otra van en la memoria, hacia abajo desde DDFFh
	defw 080a9h,80	;809f   80
	defb 057h,0efh,00ch,0ffh,0ddh,000h	;80a3   W=&HDDFF
; Los menus
	defw 080cah,90	;80a9   90
	defb 086h,056h,024h,028h,00fh,00ah,029h,02ch,04fh,024h,028h,00fh,037h,029h,02ch,056h	;80ad   DIMV$(10),O$(55),VS(10),OS(10)
	defb 053h,028h,00fh,00ah,029h,02ch,04fh,053h,028h,00fh,00ah,029h,000h	;80bd
; La pantalla de dibujos, y un canal para escribir en ella
	defw 080efh,100	;80ca   100
	defb 0c5h,013h,03ah,0bdh,020h,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,03ah,0b0h,020h	;80ce   SCREEN2:COLOR 15,1,1:CLS:OPEN "grp:"FOR OUTPUT AS #1
	defb 022h,067h,072h,070h,03ah,022h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,012h	;80de
	defb 000h	;80ee
; "~": limpia la zona del texto
	defw 080feh,110	;80ef   110
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07eh,022h,029h,000h	;80f3   U$=USR1("~")
; Otra vez las mismas rutinas
	defw 0810bh,120	;80fe   120
	defb 097h,020h,0ddh,012h,0efh,00ch,003h,0c0h,000h	;8102   DEF USR1=&HC003
; Otra vez las mismas rutinas
	defw 08118h,130	;810b   130
	defb 097h,020h,0ddh,013h,0efh,00ch,006h,0c0h,000h	;810f   DEF USR2=&HC006
; Otra vez las mismas rutinas
	defw 08133h,140	;8118   140
	defb 097h,020h,0ddh,014h,0efh,00ch,056h,001h,020h,020h,03ah,08fh,0e6h,04bh,049h,04ch	;811c   DEF USR3=&H156  'KILL BUFF
	defb 04ch,020h,042h,055h,046h,046h,000h	;812c
; Los cincuenta y cinco nombres de cosas
	defw 0814dh,150	;8133   150
	defb 08ch,00eh,0bch,00ch,03ah,082h,049h,0efh,012h,0d9h,00fh,037h,03ah,087h,04fh,024h	;8137   RESTORE3260:FORI=1TO55:READO$(I):NEXT
	defb 028h,049h,029h,03ah,083h,000h	;8147
; Los diez verbos, y las senales a cero
	defw 08173h,160	;814d   160
	defb 082h,049h,0efh,012h,0d9h,00fh,00ah,03ah,087h,056h,024h,028h,049h,029h,03ah,083h	;8151   FORI=1TO10:READV$(I):NEXT:FORI=1TO31:POKEW-I,0:NEXT
	defb 03ah,082h,049h,0efh,012h,0d9h,00fh,01fh,03ah,098h,057h,0f2h,049h,02ch,011h,03ah	;8161
	defb 083h,000h	;8171
; Los seis sitios que se conocen de entrada: Kushiro, Okawacho, Abashiri, el lago Mashu, el Akan y el Kussharo
	defw 081a3h,170	;8173   170
	defb 098h,057h,0f2h,012h,02ch,012h,03ah,098h,057h,0f2h,013h,02ch,012h,03ah,098h,057h	;8177   POKEW-1,1:POKEW-2,1:POKEW-3,1:POKEW-9,1:POKEW-13,1:POKEW-14,1
	defb 0f2h,014h,02ch,012h,03ah,098h,057h,0f2h,01ah,02ch,012h,03ah,098h,057h,0f2h,00fh	;8187
	defb 00dh,02ch,012h,03ah,098h,057h,0f2h,00fh,00eh,02ch,012h,000h	;8197
; Ni se sabe como se llama la chica, ni se ha encontrado a la familia Masuda
	defw 081bch,180	;81a3   180
	defb 098h,020h,00ch,0f5h,0fah,02ch,011h,03ah,098h,020h,00ch,0f6h,0fah,02ch,011h,03ah	;81a7   POKE &HFAF5,0:POKE &HFAF6,0:SC=1
	defb 053h,043h,0efh,012h,000h	;81b7

; ===== LA LLEGADA =====
; El aeropuerto: Shunsuke Saruwatari, de la policia de Hokkaido, sera el ayudante
	defw 081cah,190	;81bc   190
	defb 055h,0efh,0ddh,013h,028h,00ch,000h,0c4h,029h,000h	;81c0   U=USR2(&HC400)
; El aeropuerto: Shunsuke Saruwatari, de la policia de Hokkaido, sera el ayudante
	defw 081e6h,200	;81ca   200
	defb 041h,0efh,0ddh,028h,012h,029h,03ah,08dh,00eh,09eh,00ch,03ah,041h,0efh,0ddh,028h	;81ce   A=USR(1):GOSUB3230:A=USR(2):GOSUB3230
	defb 013h,029h,03ah,08dh,00eh,09eh,00ch,000h	;81de
; El despacho del inspector jefe Yamabe, que habla de una banda: Hokuryukai
	defw 081f4h,210	;81e6   210
	defb 055h,0efh,0ddh,013h,028h,00ch,06fh,0c5h,029h,000h	;81ea   U=USR2(&HC56F)
; El despacho del inspector jefe Yamabe, que habla de una banda: Hokuryukai
	defw 08210h,220	;81f4   220
	defb 041h,0efh,0ddh,028h,014h,029h,03ah,08dh,00eh,09eh,00ch,03ah,041h,0efh,0ddh,028h	;81f8   A=USR(3):GOSUB3230:A=USR(4):GOSUB3230
	defb 015h,029h,03ah,08dh,00eh,09eh,00ch,000h	;8208
; El despacho del inspector jefe Yamabe, que habla de una banda: Hokuryukai
	defw 08225h,230	;8210   230
	defb 041h,0efh,0ddh,028h,016h,029h,03ah,08dh,00eh,09eh,00ch,03ah,098h,057h,02ch,011h	;8214   A=USR(5):GOSUB3230:POKEW,0
	defb 000h	;8224

; ===== CADA SITIO =====
; Dibuja el sitio
	defw 08254h,240	;8225   240
	defb 08ch,00eh,0fah,000h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,049h,024h	;8229   RESTORE250:FORI=1TOSC:READI$:NEXT:PA=VAL("&h"+I$):U=USR2(PA)
	defb 03ah,083h,03ah,050h,041h,0efh,0ffh,094h,028h,022h,026h,068h,022h,0f1h,049h,024h	;8239
	defb 029h,03ah,055h,0efh,0ddh,013h,028h,050h,041h,029h,000h	;8249
; Donde esta el dibujo de cada uno de los doce
	defw 08296h,250	;8254   250
	defb 084h,020h,043h,037h,039h,030h,02ch,043h,038h,046h,042h,02ch,043h,042h,038h,039h	;8258   DATA C790,C8FB,CB89,CD38,CEDD,D0DE,D26B,D3D6,D524,D74D,D82B,D9BF
	defb 02ch,043h,044h,033h,038h,02ch,043h,045h,044h,044h,02ch,044h,030h,044h,045h,02ch	;8268
	defb 044h,032h,036h,042h,02ch,044h,033h,044h,036h,02ch,044h,035h,032h,034h,02ch,044h	;8278
	defb 037h,034h,044h,02ch,044h,038h,032h,042h,02ch,044h,039h,042h,046h,000h	;8288
; Que verbos valen. La primera vez, Shun pide ordenes
	defw 082bdh,260	;8296   260
	defb 08dh,00eh,038h,009h,03ah,08bh,028h,053h,043h,0efh,012h,029h,0f3h,028h,0ffh,097h	;829a   GOSUB2360:IF(SC=1)*(PEEK(W)=0)THENA=USR(6):GOTO300
	defb 028h,057h,029h,0efh,011h,029h,0dah,041h,0efh,0ddh,028h,017h,029h,03ah,089h,00eh	;82aa
	defb 02ch,001h,000h	;82ba
; Shun dice donde estais
	defw 082f1h,270	;82bd   270
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08bh,053h,043h,0f0h,0eeh	;82c1   U$=USR1("|"):IFSC<>8THENU$=USR1("シュン「"+O$(SC)+" です」|")
	defb 019h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,022h,0f1h,04fh	;82d1
	defb 024h,028h,053h,043h,029h,0f1h,022h,020h,0e3h,0deh,09dh,0a3h,07ch,022h,029h,000h	;82e1
; Con haber pasado por Kitahama, el cadaver del puerto de Abashiri saldra enseguida
	defw 08300h,280	;82f1   280
	defb 08bh,053h,043h,0efh,015h,0dah,043h,031h,0efh,016h,000h	;82f5   IFSC=4THENC1=5
; En Susukino ya se conoce el Koropokkuri
	defw 08313h,290	;8300   290
	defb 08bh,053h,043h,0efh,00fh,00bh,0dah,098h,057h,0f2h,00fh,00ch,02ch,012h,000h	;8304   IFSC=11THENPOKEW-12,1
; Lo que dicen al llegar a casa de Shinji, al puerto, a Monbetsu, a Susukino y al Koropokkuri
	defw 08325h,300	;8313   300
	defb 08bh,053h,043h,0efh,017h,0dah,041h,0efh,0ddh,028h,00fh,045h,029h,000h	;8317   IFSC=6THENA=USR(69)
; Lo que dicen al llegar a casa de Shinji, al puerto, a Monbetsu, a Susukino y al Koropokkuri
	defw 08339h,310	;8325   310
	defb 08bh,053h,043h,0efh,019h,020h,0dah,03ah,041h,0efh,0ddh,028h,00fh,058h,029h,000h	;8329   IFSC=8 THEN:A=USR(88)
; Lo que dicen al llegar a casa de Shinji, al puerto, a Monbetsu, a Susukino y al Koropokkuri
	defw 0834ch,320	;8339   320
	defb 08bh,053h,043h,0efh,00fh,00ah,0dah,041h,0efh,0ddh,028h,00fh,08ah,029h,000h	;833d   IFSC=10THENA=USR(138)
; Lo que dicen al llegar a casa de Shinji, al puerto, a Monbetsu, a Susukino y al Koropokkuri
	defw 0836ah,330	;834c   330
	defb 08bh,053h,043h,0efh,00fh,00bh,0f6h,0ffh,097h,028h,057h,0f2h,00fh,019h,029h,0efh	;8350   IFSC=11ANDPEEK(W-25)=0THENA=USR(125)
	defb 011h,0dah,041h,0efh,0ddh,028h,00fh,07dh,029h,000h	;8360
; Lo que dicen al llegar a casa de Shinji, al puerto, a Monbetsu, a Susukino y al Koropokkuri
	defw 0837dh,340	;836a   340
	defb 08bh,053h,043h,0efh,00fh,00ch,0dah,041h,0efh,0ddh,028h,00fh,083h,029h,000h	;836e   IFSC=12THENA=USR(131)
; Este sitio ya se ha visitado
	defw 0839bh,350	;837d   350
	defb 08bh,053h,043h,0f0h,0eeh,017h,020h,0f6h,020h,053h,043h,0f0h,0eeh,019h,0dah,098h	;8381   IFSC<>6 AND SC<>8THENPOKEW-SC-14,1
	defb 057h,0f2h,053h,043h,0f2h,00fh,00eh,02ch,012h,000h	;8391

; ===== LA PREGUNTA =====
; Escribe el menu de verbos
	defw 083a4h,360	;839b   360
	defb 08dh,00eh,0a6h,009h,000h	;839f   GOSUB2470
; Lo que sigue solo pasa en Abashiri
	defw 083b3h,370	;83a4   370
	defb 08bh,053h,043h,0f0h,0eeh,014h,0dah,00eh,090h,001h,000h	;83a8   IFSC<>3THEN400
; Habiendo estado en la playa de Kitahama, a la cuarta orden: OTRO CADAVER, en el puerto de Abashiri
	defw 083e9h,380	;83b3   380
	defb 08bh,0ffh,097h,028h,057h,0f2h,00fh,013h,029h,0dah,043h,032h,0efh,043h,032h,0f1h	;83b7   IFPEEK(W-19)THENC2=C2+1:IFC2=4THENU$=USR1("|"):A=USR(38):POKEW-7,1
	defb 012h,03ah,08bh,043h,032h,0efh,015h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,07ch	;83c7
	defb 022h,029h,03ah,041h,0efh,0ddh,028h,00fh,026h,029h,03ah,098h,057h,0f2h,018h,02ch	;83d7
	defb 012h,000h	;83e7
; Sabiendo lo del hombre de Kitahama, a la cuarta orden: aparece muerto en la playa
	defw 08428h,390	;83e9   390
	defb 08bh,028h,0ffh,097h,028h,057h,0f2h,00fh,012h,029h,0efh,011h,029h,0f3h,028h,048h	;83ed   IF(PEEK(W-18)=0)*(HK)THENC1=C1+1:IFC1=4THENU$=USR1("|"):A=USR(37):POKEW-5,1
	defb 04bh,029h,0dah,043h,031h,0efh,043h,031h,0f1h,012h,03ah,08bh,043h,031h,0efh,015h	;83fd
	defb 0dah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h	;840d
	defb 00fh,025h,029h,03ah,098h,057h,0f2h,016h,02ch,012h,000h	;841d
; En el puerto, con la tarjeta y la foto: llega el secretario Sakaguchi
	defw 08463h,400	;8428   400
	defb 08bh,028h,053h,043h,0efh,018h,029h,0f3h,053h,032h,0f3h,04dh,053h,0f3h,028h,053h	;842c   IF(SC=7)*S2*MS*(SK=0)THENU$=USR1("|"):A=USR(87):SK=1:SC=8:GOTO240
	defb 04bh,0efh,011h,029h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah	;843c
	defb 041h,0efh,0ddh,028h,00fh,057h,029h,03ah,053h,04bh,0efh,012h,03ah,053h,043h,0efh	;844c
	defb 019h,03ah,089h,00eh,0f0h,000h,000h	;845c
; Lo que hace falta para acabar: Monbetsu, sondear en Abashiri, el Koropokkuri, el lago Mashu, la foto a Sakaguchi y el nombre de la chica
	defw 08493h,410	;8463   410
	defb 08bh,04bh,032h,0f3h,04bh,033h,0f3h,0ffh,097h,028h,057h,0f2h,00fh,01ah,029h,0f3h	;8467   IFK2*K3*PEEK(W-26)*PEEK(W-23)*OK*PEEK(&HFAF5)THENED=ED+1
	defb 0ffh,097h,028h,057h,0f2h,00fh,017h,029h,0f3h,04fh,04bh,0f3h,0ffh,097h,028h,00ch	;8477
	defb 0f5h,0fah,029h,0dah,045h,044h,0efh,045h,044h,0f1h,012h,000h	;8487
; Y cinco ordenes despues, en Abashiri, la llamada que cierra la escena
	defw 084a8h,420	;8493   420
	defb 08bh,045h,044h,0eeh,016h,020h,0f6h,020h,053h,043h,0efh,014h,0dah,00eh,0d4h,008h	;8497   IFED>5 AND SC=3THEN2260
	defb 000h	;84a7
; "Jefe?": espera un verbo
	defw 084cch,430	;84a8   430
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,0ceh,0deh,0bdh,03fh,020h,022h,029h,03ah	;84ac   U$=USR1("|ボス? "):C=0:GOSUB2700:IFCTHEN370
	defb 043h,0efh,011h,03ah,08dh,00eh,08ch,00ah,03ah,08bh,043h,0dah,00eh,072h,001h,000h	;84bc
; En Kitahama, tras sondear, cualquier orden que no sea irse lleva a la playa
	defw 084e8h,440	;84cc   440
	defb 08bh,046h,0f0h,0eeh,012h,0f6h,053h,043h,0efh,015h,0f6h,04bh,034h,0dah,08dh,00eh	;84d0   IFF<>1ANDSC=4ANDK4THENGOSUB1070:GOTO360
	defb 02eh,004h,03ah,089h,00eh,068h,001h,000h	;84e0
; El verbo elegido
	defw 084f1h,450	;84e8   450
	defb 056h,043h,0efh,046h,000h	;84ec   VC=F
; A la rutina de cada verbo: ir, registrar, buscar, sondear, preguntar, coger, mirar, ensenar, llamar y telefonear
	defw 08521h,460	;84f1   460
	defb 095h,056h,043h,08dh,00eh,0f4h,001h,02ch,00eh,044h,002h,02ch,00eh,0eeh,002h,02ch	;84f5   ONVCGOSUB500,580,750,920,990,1220,1470,1530,1850,2020
	defb 00eh,098h,003h,02ch,00eh,0deh,003h,02ch,00eh,0c4h,004h,02ch,00eh,0beh,005h,02ch	;8505
	defb 00eh,0fah,005h,02ch,00eh,03ah,007h,02ch,00eh,0e4h,007h,000h	;8515
; Se ha arrepentido
	defw 0852ch,470	;8521   470
	defb 08bh,043h,0dah,00eh,068h,001h,000h	;8525   IFCTHEN360
; Un mensaje o una orden ha mandado a otro sitio
	defw 08544h,480	;852c   480
	defb 08bh,04dh,056h,0dah,053h,043h,0efh,04dh,056h,03ah,04dh,056h,0efh,011h,03ah,089h	;8530   IFMVTHENSC=MV:MV=0:GOTO240
	defb 00eh,0f0h,000h,000h	;8540
; Hasta que haya algo elegido, o se arrepienta
	defw 0854dh,490	;8544   490
	defb 089h,00eh,068h,001h,000h	;8548   GOTO360

; ===== IR =====

ir:
; Se ofrecen los sitios conocidos y los ya visitados
	defw 0856bh,500	;854d   500
	defb 050h,052h,024h,0efh,022h,022h,03ah,04dh,056h,0efh,011h,03ah,082h,049h,0efh,012h	;8551   PR$="":MV=0:FORI=1TO14:X=W-I
	defb 0d9h,00fh,00eh,03ah,058h,0efh,057h,0f2h,049h,000h	;8561
; Se ofrecen los sitios conocidos y los ya visitados
	defw 08584h,510	;856b   510
	defb 08bh,0ffh,097h,028h,058h,029h,0f1h,0ffh,097h,028h,058h,0f2h,00fh,00eh,029h,0dah	;856f   IFPEEK(X)+PEEK(X-14)THENGOSUB560
	defb 08dh,00eh,030h,002h,000h	;857f
; Se ofrecen los sitios conocidos y los ya visitados
	defw 08594h,520	;8584   520
	defb 083h,03ah,08dh,00eh,00ah,00ah,03ah,08bh,043h,0dah,08eh,000h	;8588   NEXT:GOSUB2570:IFCTHENRETURN
; El sitio elegido. Salir de Sakaguchi cierra lo suyo
	defw 085b1h,530	;8594   530
	defb 04dh,056h,0efh,04fh,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,053h	;8598   MV=OS(VAL(I$)):IFSC=8THENSK=2
	defb 043h,0efh,019h,0dah,053h,04bh,0efh,013h,000h	;85a8
; Al Akan y al Kussharo todavia no hay por que ir
	defw 085cfh,540	;85b1   540
	defb 08bh,04dh,056h,0efh,00fh,00dh,0f7h,04dh,056h,0efh,00fh,00eh,0dah,041h,0efh,0ddh	;85b5   IFMV=13ORMV=14THENA=USR(113):MV=0
	defb 028h,00fh,071h,029h,03ah,04dh,056h,0efh,011h,000h	;85c5
; Ya se ha movido del principio
	defw 085dah,550	;85cf   550
	defb 098h,057h,02ch,012h,03ah,08eh,000h	;85d3   POKEW,1:RETURN

anade_el_sitio:
; Todos menos aquel en el que esta
	defw 085f6h,560	;85da   560
	defb 08bh,053h,043h,0f0h,0eeh,049h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,0ffh	;85de   IFSC<>ITHENPR$=PR$+CHR$(176+I)
	defb 096h,028h,00fh,0b0h,0f1h,049h,029h,000h	;85ee
; Ya
	defw 085fch,570	;85f6   570
	defb 08eh,000h	;85fa   RETURN

; ===== REGISTRAR =====

registrar:
; Segun donde este
	defw 08634h,580	;85fc   580
	defb 095h,053h,043h,089h,00eh,04eh,002h,02ch,00eh,058h,002h,02ch,00eh,04eh,002h,02ch	;8600   ONSCGOTO590,600,590,610,620,620,650,650,710,720,730,740
	defb 00eh,062h,002h,02ch,00eh,06ch,002h,02ch,00eh,06ch,002h,02ch,00eh,08ah,002h,02ch	;8610
	defb 00eh,08ah,002h,02ch,00eh,0c6h,002h,02ch,00eh,0d0h,002h,02ch,00eh,0dah,002h,02ch	;8620
	defb 00eh,0e4h,002h,000h	;8630
; En Kushiro, Okawacho y Abashiri
	defw 0864bh,590	;8634   590
	defb 050h,052h,024h,0efh,022h,0bfh,0c0h,022h,03ah,042h,041h,0efh,018h,03ah,089h,00eh	;8638   PR$="ソタ":BA=7:GOTO2320
	defb 010h,009h,000h	;8648
; En Kushiro, Okawacho y Abashiri
	defw 08664h,600	;864b   600
	defb 050h,052h,024h,0efh,022h,0c6h,0c7h,0c0h,022h,03ah,042h,041h,0efh,00fh,012h,03ah	;864f   PR$="ニヌタ":BA=18:GOTO2320
	defb 089h,00eh,010h,009h,000h	;865f
; En Kushiro, Okawacho y Abashiri
	defw 0867ch,610	;8664   610
	defb 050h,052h,024h,0efh,022h,0cbh,0bfh,022h,03ah,042h,041h,0efh,00fh,027h,03ah,089h	;8668   PR$="ヒソ":BA=39:GOTO2320
	defb 00eh,010h,009h,000h	;8678
; En Kitahama y en la playa: el cadaver y la causa
	defw 08699h,620	;867c   620
	defb 050h,052h,024h,0efh,022h,0d1h,0d2h,022h,03ah,042h,041h,0efh,00fh,035h,03ah,08dh	;8680   PR$="ムメ":BA=53:GOSUB2320:IFCTHENRETURN
	defb 00eh,010h,009h,03ah,08bh,043h,0dah,08eh,000h	;8690
; En Kitahama y en la playa: el cadaver y la causa
	defw 086afh,630	;8699   630
	defb 08bh,046h,0efh,013h,0dah,08dh,00eh,09eh,00ch,03ah,041h,0efh,0ddh,028h,00fh,037h	;869d   IFF=2THENGOSUB3230:A=USR(55)
	defb 029h,000h	;86ad
; Ya
	defw 086b5h,640	;86af   640
	defb 08eh,000h	;86b3   RETURN
; En el puerto de Abashiri: el cadaver, y lo que vaya saliendo: la cartera y la tarjeta
	defw 086e2h,650	;86b5   650
	defb 050h,052h,024h,0efh,022h,0d1h,0d2h,022h,03ah,08bh,053h,053h,0dah,050h,052h,024h	;86b9   PR$="ムメ":IFSSTHENPR$=PR$+"ン゛":IFMSTHENPR$=PR$+"゜
	defb 0efh,050h,052h,024h,0f1h,022h,0ddh,0deh,022h,03ah,08bh,04dh,053h,0dah,050h,052h	;86c9
	defb 024h,0efh,050h,052h,024h,0f1h,022h,0dfh,000h	;86d9
; Ya esta Sakaguchi
	defw 086f8h,660	;86e2   660
	defb 08bh,053h,04bh,0efh,012h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0b8h	;86e6   IFSK=1THENPR$=PR$+"ク"
	defb 022h,000h	;86f6
; Espera lo elegido
	defw 0870bh,670	;86f8   670
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,010h,009h,03ah,08bh,043h,0dah,08eh,000h	;86fc   BA=0:GOSUB2320:IFCTHENRETURN
; La ropa: aparecen la cartera y el tarjetero. El tarjetero: la tarjeta de Shiraki
	defw 08719h,680	;870b   680
	defb 08bh,046h,0efh,012h,0dah,053h,053h,0efh,012h,000h	;870f   IFF=1THENSS=1
; La ropa: aparecen la cartera y el tarjetero. El tarjetero: la tarjeta de Shiraki
	defw 08727h,690	;8719   690
	defb 08bh,046h,0efh,015h,0dah,04dh,053h,0efh,012h,000h	;871d   IFF=4THENMS=1
; El mensaje que toca
	defw 08739h,700	;8727   700
	defb 041h,0efh,0ddh,028h,00fh,04bh,0f1h,046h,0f2h,012h,029h,03ah,08eh,000h	;872b   A=USR(75+F-1):RETURN
; El lago Mashu, Monbetsu, Susukino y el Koropokkuri
	defw 08751h,710	;8739   710
	defb 050h,052h,024h,0efh,022h,0e2h,0e3h,022h,03ah,042h,041h,0efh,00fh,063h,03ah,089h	;873d   PR$="つて":BA=99:GOTO2320
	defb 00eh,010h,009h,000h	;874d
; El lago Mashu, Monbetsu, Susukino y el Koropokkuri
	defw 0875fh,720	;8751   720
	defb 041h,0efh,0ddh,028h,00fh,072h,029h,03ah,08eh,000h	;8755   A=USR(114):RETURN
; El lago Mashu, Monbetsu, Susukino y el Koropokkuri
	defw 08777h,730	;875f   730
	defb 050h,052h,024h,0efh,022h,0bch,0e6h,022h,03ah,042h,041h,0efh,00fh,07eh,03ah,089h	;8763   PR$="シに":BA=126:GOTO2320
	defb 00eh,010h,009h,000h	;8773
; El lago Mashu, Monbetsu, Susukino y el Koropokkuri
	defw 0878fh,740	;8777   740
	defb 050h,052h,024h,0efh,022h,0e7h,0e6h,022h,03ah,042h,041h,0efh,00fh,084h,03ah,089h	;877b   PR$="ぬに":BA=132:GOTO2320
	defb 00eh,010h,009h,000h	;878b

; ===== BUSCAR =====

buscar:
; Segun donde este
	defw 087c0h,750	;878f   750
	defb 095h,053h,043h,089h,00eh,0f8h,002h,02ch,00eh,002h,003h,02ch,00eh,0f8h,002h,02ch	;8793   ONSCGOTO760,770,760,810,820,820,830,850,,860,910
	defb 00eh,02ah,003h,02ch,00eh,034h,003h,02ch,00eh,034h,003h,02ch,00eh,03eh,003h,02ch	;87a3
	defb 00eh,052h,003h,02ch,02ch,00eh,05ch,003h,02ch,00eh,08eh,003h,000h	;87b3
; La estacion
	defw 087d7h,760	;87c0   760
	defb 050h,052h,024h,0efh,022h,0b2h,0c8h,022h,03ah,042h,041h,0efh,01ah,03ah,089h,00eh	;87c4   PR$="イネ":BA=9:GOTO2320
	defb 010h,009h,000h	;87d4
; En Okawacho, la casa de Masuda: la primera vez hay que preguntar a la vecina
	defw 087f3h,770	;87d7   770
	defb 050h,052h,024h,0efh,022h,0c1h,0c8h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;87db   PR$="チネ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 010h,009h,03ah,08bh,043h,0dah,08eh,000h	;87eb
; En Okawacho, la casa de Masuda: la primera vez hay que preguntar a la vecina
	defw 0880eh,780	;87f3   780
	defb 08bh,046h,0efh,012h,0f7h,0ffh,097h,028h,00ch,0f6h,0fah,029h,0dah,041h,0efh,0ddh	;87f7   IFF=1ORPEEK(&HFAF6)THENA=USR(23):RETURN
	defb 028h,00fh,017h,029h,03ah,08eh,000h	;8807
; En Okawacho, la casa de Masuda: la primera vez hay que preguntar a la vecina
	defw 0882ah,790	;880e   790
	defb 041h,0efh,0ddh,028h,00fh,014h,0f1h,046h,029h,03ah,08bh,046h,0efh,012h,0dah,098h	;8812   A=USR(20+F):IFF=1THENPOKE(&HFAF6),1
	defb 028h,00ch,0f6h,0fah,029h,02ch,012h,000h	;8822
; Ya
	defw 08830h,800	;882a   800
	defb 08eh,000h	;882e   RETURN
; Kitahama, la playa, la casa de Shinji, el puerto y Sakaguchi
	defw 08848h,810	;8830   810
	defb 050h,052h,024h,0efh,022h,0cch,0cdh,022h,03ah,042h,041h,0efh,00fh,029h,03ah,089h	;8834   PR$="フヘ":BA=41:GOTO2320
	defb 00eh,010h,009h,000h	;8844
; Kitahama, la playa, la casa de Shinji, el puerto y Sakaguchi
	defw 08861h,820	;8848   820
	defb 050h,052h,024h,0efh,022h,0d3h,0d4h,0cdh,022h,03ah,042h,041h,0efh,00fh,038h,03ah	;884c   PR$="モヤヘ":BA=56:GOTO2320
	defb 089h,00eh,010h,009h,000h	;885c
; Kitahama, la playa, la casa de Shinji, el puerto y Sakaguchi
	defw 0887dh,830	;8861   830
	defb 050h,052h,024h,0efh,022h,0d4h,0d3h,022h,03ah,08bh,04dh,053h,0dah,050h,052h,024h	;8865   PR$="ヤモ":IFMSTHENPR$=PR$+"た
	defb 0efh,050h,052h,024h,0f1h,022h,0e0h,000h	;8875
; Kitahama, la playa, la casa de Shinji, el puerto y Sakaguchi
	defw 0888ch,840	;887d   840
	defb 042h,041h,0efh,00fh,052h,03ah,089h,00eh,010h,009h,000h	;8881   BA=82:GOTO2320
; Kitahama, la playa, la casa de Shinji, el puerto y Sakaguchi
	defw 088a5h,850	;888c   850
	defb 050h,052h,024h,0efh,022h,0d4h,0d3h,0e0h,022h,03ah,042h,041h,0efh,00fh,059h,03ah	;8890   PR$="ヤモた":BA=89:GOTO2320
	defb 089h,00eh,010h,009h,000h	;88a0
; En Monbetsu
	defw 088c7h,860	;88a5   860
	defb 050h,052h,024h,0efh,022h,0c8h,0cdh,022h,03ah,08bh,0ffh,097h,028h,057h,0f2h,00fh	;88a9   PR$="ネヘ":IFPEEK(W-21)THENPR$=PR$+"た
	defb 015h,029h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0e0h,000h	;88b9
; En Monbetsu
	defw 088dah,870	;88c7   870
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,010h,009h,03ah,08bh,043h,0dah,08eh,000h	;88cb   BA=0:GOSUB2320:IFCTHENRETURN
; El hombre ya se ha ido
	defw 088eeh,880	;88da   880
	defb 08bh,04bh,032h,0dah,041h,0efh,0ddh,028h,046h,0f1h,00fh,072h,029h,03ah,08eh,000h	;88de   IFK2THENA=USR(F+114):RETURN
; UN DESCONOCIDO se acerca: le han pagado por avisar si llega un tal Tetsuji. Y se va
	defw 08918h,890	;88ee   890
	defb 041h,0efh,0ddh,028h,00fh,08ch,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch	;88f2   A=USR(140):U$=USR1("|"):FORI=0TO1000:NEXT:A=USR(141)
	defb 022h,029h,03ah,082h,049h,0efh,011h,0d9h,01ch,0e8h,003h,03ah,083h,03ah,041h,0efh	;8902
	defb 0ddh,028h,00fh,08dh,029h,000h	;8912
; UN DESCONOCIDO se acerca: le han pagado por avisar si llega un tal Tetsuji. Y se va
	defw 08930h,900	;8918   900
	defb 08dh,00eh,09eh,00ch,03ah,041h,0efh,0ddh,028h,00fh,08eh,029h,03ah,04bh,032h,0efh	;891c   GOSUB3230:A=USR(142):K2=1:RETURN
	defb 012h,03ah,08eh,000h	;892c
; En el Koropokkuri
	defw 08948h,910	;8930   910
	defb 050h,052h,024h,0efh,022h,0bch,0e6h,022h,03ah,042h,041h,0efh,00fh,080h,03ah,089h	;8934   PR$="シに":BA=128:GOTO2320
	defb 00eh,010h,009h,000h	;8944

; ===== SONDEAR =====

sondear:
; Un mensaje por sitio
	defw 0895eh,920	;8948   920
	defb 08ch,00eh,0d4h,003h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,041h,03ah	;894c   RESTORE980:FORI=1TOSC:READA:NEXT
	defb 083h,000h	;895c
; En Kushiro, tras volver, nadie sabe nada
	defw 08978h,930	;895e   930
	defb 08bh,053h,043h,0efh,012h,0f6h,0ffh,097h,028h,057h,029h,0dah,041h,0efh,0ddh,028h	;8962   IFSC=1ANDPEEK(W)THENA=USR(85):RETURN
	defb 00fh,055h,029h,03ah,08eh,000h	;8972
; Cuenta para acabar
	defw 08987h,940	;8978   940
	defb 08bh,053h,043h,0efh,014h,0dah,04bh,033h,0efh,012h,000h	;897c   IFSC=3THENK3=1
; En Okawacho, sabiendo del prestamo, la vecina critica a Masuda
	defw 0899eh,950	;8987   950
	defb 08bh,053h,043h,0efh,013h,0f6h,048h,04bh,0dah,041h,0efh,0ddh,028h,00fh,019h,029h	;898b   IFSC=2ANDHKTHENA=USR(25):RETURN
	defb 03ah,08eh,000h	;899b
; En Kitahama, tras sondear, hay un cadaver en la playa
	defw 089adh,960	;899e   960
	defb 08bh,053h,043h,0efh,015h,0dah,04bh,034h,0efh,012h,000h	;89a2   IFSC=4THENK4=1
; Lo que dicen
	defw 089bah,970	;89ad   970
	defb 041h,0efh,0ddh,028h,041h,029h,03ah,08eh,000h	;89b1   A=USR(A):RETURN
; Que mensaje en cada uno
	defw 089e4h,980	;89ba   980
	defb 084h,031h,031h,02ch,032h,034h,02ch,031h,033h,039h,02ch,034h,033h,02ch,035h,039h	;89be   DATA11,24,139,43,59,59,85,92,101,118,130
	defb 02ch,035h,039h,02ch,038h,035h,02ch,039h,032h,02ch,031h,030h,031h,02ch,031h,031h	;89ce
	defb 038h,02ch,031h,033h,030h,000h	;89de

; ===== PREGUNTAR =====

preguntar:
; Segun donde este
	defw 08a13h,990	;89e4   990
	defb 095h,053h,043h,089h,00eh,0e8h,003h,02ch,00eh,0f2h,003h,02ch,00eh,0e8h,003h,02ch	;89e8   ONSCGOTO1000,1010,1000,1050,1080,1110,,1160,1170,,,1210
	defb 00eh,01ah,004h,02ch,00eh,038h,004h,02ch,00eh,056h,004h,02ch,02ch,00eh,088h,004h	;89f8
	defb 02ch,00eh,092h,004h,02ch,02ch,02ch,00eh,0bah,004h,000h	;8a08
; No hay a quien
	defw 08a21h,1000	;8a13   1000
	defb 041h,0efh,0ddh,028h,00fh,00ch,029h,03ah,08eh,000h	;8a17   A=USR(12):RETURN
; A la mujer de Masuda: si ya ha visto la postal, cuenta los 500.000 yenes de un tal Iijima, de Kitahama
	defw 08a3dh,1010	;8a21   1010
	defb 050h,052h,024h,0efh,022h,0c6h,0c7h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;8a25   PR$="ニヌ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 010h,009h,03ah,08bh,043h,0dah,08eh,000h	;8a35
; A la mujer de Masuda: si ya ha visto la postal, cuenta los 500.000 yenes de un tal Iijima, de Kitahama
	defw 08a6ch,1020	;8a3d   1020
	defb 08bh,046h,0efh,013h,0f6h,04fh,04dh,0dah,041h,0efh,0ddh,028h,00fh,01ch,029h,03ah	;8a41   IFF=2ANDOMTHENA=USR(28):GOSUB3230:A=USR(29):HK=1:POKEW-4,1:RETURN
	defb 08dh,00eh,09eh,00ch,03ah,041h,0efh,0ddh,028h,00fh,01dh,029h,03ah,048h,04bh,0efh	;8a51
	defb 012h,03ah,098h,057h,0f2h,015h,02ch,012h,03ah,08eh,000h	;8a61
; A la mujer de Masuda: si ya ha visto la postal, cuenta los 500.000 yenes de un tal Iijima, de Kitahama
	defw 08a7fh,1030	;8a6c   1030
	defb 08bh,046h,0efh,013h,0dah,041h,0efh,0ddh,028h,00fh,01bh,029h,03ah,08eh,000h	;8a70   IFF=2THENA=USR(27):RETURN
; O a la gente
	defw 08a88h,1040	;8a7f   1040
	defb 089h,00eh,098h,003h,000h	;8a83   GOTO920
; En Kitahama
	defw 08aa3h,1050	;8a88   1050
	defb 050h,052h,024h,0efh,022h,0ceh,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,010h	;8a8c   PR$="ホ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 009h,03ah,08bh,043h,0dah,08eh,000h	;8a9c
; En Kitahama
	defw 08aach,1060	;8aa3   1060
	defb 089h,00eh,098h,003h,000h	;8aa7   GOTO920

todos_a_la_playa:
; Ha aparecido el cuerpo de Iijima: se conoce la playa
	defw 08ac6h,1070	;8aac   1070
	defb 041h,0efh,0ddh,028h,00fh,02ch,029h,03ah,098h,057h,0f2h,016h,02ch,012h,03ah,04bh	;8ab0   A=USR(44):POKEW-5,1:K4=1:RETURN
	defb 034h,0efh,012h,03ah,08eh,000h	;8ac0
; En la playa: a la gente, que nombra a su hijo Shinji, y al forense
	defw 08ae2h,1080	;8ac6   1080
	defb 050h,052h,024h,0efh,022h,0ceh,0d5h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;8aca   PR$="ホユ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 010h,009h,03ah,08bh,043h,0dah,08eh,000h	;8ada
; En la playa: a la gente, que nombra a su hijo Shinji, y al forense
	defw 08afch,1090	;8ae2   1090
	defb 041h,0efh,0ddh,028h,00fh,03ch,0f1h,046h,0f2h,012h,029h,03ah,08bh,046h,0efh,012h	;8ae6   A=USR(60+F-1):IFF=1THENSY=1
	defb 0dah,053h,059h,0efh,012h,000h	;8af6
; Ya
	defw 08b02h,1100	;8afc   1100
	defb 08eh,000h	;8b00   RETURN
; A Shinji: su edad, lo que le pasaba a su padre, y Gen
	defw 08b1eh,1110	;8b02   1110
	defb 050h,052h,024h,0efh,022h,0dah,0dbh,022h,03ah,08bh,053h,04dh,0dah,050h,052h,024h	;8b06   PR$="レロ":IFSMTHENPR$=PR$+"ワ
	defb 0efh,050h,052h,024h,0f1h,022h,0dch,000h	;8b16
; A Shinji: su edad, lo que le pasaba a su padre, y Gen
	defw 08b31h,1120	;8b1e   1120
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,010h,009h,03ah,08bh,043h,0dah,08eh,000h	;8b22   BA=0:GOSUB2320:IFCTHENRETURN
; A Shinji: su edad, lo que le pasaba a su padre, y Gen
	defw 08b41h,1130	;8b31   1130
	defb 041h,0efh,0ddh,028h,00fh,046h,0f1h,046h,0f2h,012h,029h,000h	;8b35   A=USR(70+F-1)
; Gen trabaja en Susukino; y el padre hablaba de Monbetsu: se conocen los dos sitios
	defw 08b57h,1140	;8b41   1140
	defb 08bh,046h,0efh,013h,0f7h,046h,0efh,014h,0dah,098h,057h,0f2h,046h,0f2h,019h,02ch	;8b45   IFF=2ORF=3THENPOKEW-F-8,1
	defb 012h,000h	;8b55
; Ya
	defw 08b5dh,1150	;8b57   1150
	defb 08eh,000h	;8b5b   RETURN
; A Sakaguchi
	defw 08b78h,1160	;8b5d   1160
	defb 041h,0efh,0ddh,028h,00fh,05dh,029h,03ah,08dh,00eh,09eh,00ch,03ah,041h,0efh,0ddh	;8b61   A=USR(93):GOSUB3230:A=USR(94):RETURN
	defb 028h,00fh,05eh,029h,03ah,08eh,000h	;8b71
; A la chica del lago Mashu: su nombre, Makiko Nomura, y su edad
	defw 08b94h,1170	;8b78   1170
	defb 050h,052h,024h,0efh,022h,0e4h,0dah,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;8b7c   PR$="とレ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 010h,009h,03ah,08bh,043h,0dah,08eh,000h	;8b8c
; A la chica del lago Mashu: su nombre, Makiko Nomura, y su edad
	defw 08baah,1180	;8b94   1180
	defb 08bh,046h,0efh,013h,0f6h,04bh,04dh,0dah,041h,0efh,0ddh,028h,00fh,068h,029h,03ah	;8b98   IFF=2ANDKMTHENA=USR(104):RETURN
	defb 08eh,000h	;8ba8
; A la chica del lago Mashu: su nombre, Makiko Nomura, y su edad
	defw 08bc6h,1190	;8baa   1190
	defb 041h,0efh,0ddh,028h,00fh,066h,0f1h,046h,0f2h,012h,029h,03ah,08bh,046h,0efh,012h	;8bae   A=USR(102+F-1):IFF=1THENPOKE&HFAF5,1
	defb 0dah,098h,00ch,0f5h,0fah,02ch,012h,000h	;8bbe
; Ya
	defw 08bcch,1200	;8bc6   1200
	defb 08eh,000h	;8bca   RETURN
; Emmy no entiende
	defw 08bdah,1210	;8bcc   1210
	defb 041h,0efh,0ddh,028h,00fh,086h,029h,03ah,08eh,000h	;8bd0   A=USR(134):RETURN

; ===== COGER =====

coger:
; Segun donde este
	defw 08c0bh,1220	;8bda   1220
	defb 095h,053h,043h,089h,00eh,0ceh,004h,02ch,00eh,0f6h,004h,02ch,00eh,000h,005h,02ch	;8bde   ONSCGOTO1230,1270,1280,1320,1360,1360,1400,,1430,1450,1460
	defb 00eh,028h,005h,02ch,00eh,050h,005h,02ch,00eh,050h,005h,02ch,00eh,078h,005h,02ch	;8bee
	defb 02ch,00eh,096h,005h,02ch,00eh,0aah,005h,02ch,00eh,0b4h,005h,000h	;8bfe
; Kushiro: una foto de la ciudad, una sola vez
	defw 08c29h,1230	;8c0b   1230
	defb 050h,052h,024h,0efh,022h,0c2h,0c3h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;8c0f   PR$="ツテ":BA=0:GOSUB2320:IF C THENRETURN
	defb 010h,009h,03ah,08bh,020h,043h,020h,0dah,08eh,000h	;8c1f
; Kushiro: una foto de la ciudad, una sola vez
	defw 08c3fh,1240	;8c29   1240
	defb 08bh,046h,0efh,013h,0f6h,0ffh,097h,028h,057h,0f2h,00fh,01dh,029h,0dah,00eh,0cah	;8c2d   IFF=2ANDPEEK(W-29)THEN2250
	defb 008h,000h	;8c3d
; Kushiro: una foto de la ciudad, una sola vez
	defw 08c5ch,1250	;8c3f   1250
	defb 041h,0efh,0ddh,028h,00fh,00dh,0f1h,046h,0f2h,012h,029h,03ah,08bh,046h,0efh,013h	;8c43   A=USR(13+F-1):IFF=2THENPOKEW-29,1
	defb 0dah,098h,057h,0f2h,00fh,01dh,02ch,012h,000h	;8c53
; Ya
	defw 08c62h,1260	;8c5c   1260
	defb 08eh,000h	;8c60   RETURN
; Okawacho: una foto, o la ropa tendida
	defw 08c7ah,1270	;8c62   1270
	defb 050h,052h,024h,0efh,022h,0c3h,0cah,022h,03ah,042h,041h,0efh,00fh,01eh,03ah,089h	;8c66   PR$="テハ":BA=30:GOTO2320
	defb 00eh,010h,009h,000h	;8c76
; Abashiri y Kitahama: una foto, una sola vez en cada una
	defw 08c96h,1280	;8c7a   1280
	defb 050h,052h,024h,0efh,022h,0c2h,0c3h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;8c7e   PR$="ツテ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 010h,009h,03ah,08bh,043h,0dah,08eh,000h	;8c8e
; Abashiri y Kitahama: una foto, una sola vez en cada una
	defw 08cach,1290	;8c96   1290
	defb 08bh,046h,0efh,013h,0f6h,0ffh,097h,028h,057h,0f2h,00fh,01eh,029h,0dah,00eh,0cah	;8c9a   IFF=2ANDPEEK(W-30)THEN2250
	defb 008h,000h	;8caa
; Abashiri y Kitahama: una foto, una sola vez en cada una
	defw 08cc9h,1300	;8cac   1300
	defb 041h,0efh,0ddh,028h,00fh,00dh,0f1h,046h,0f2h,012h,029h,03ah,08bh,046h,0efh,013h	;8cb0   A=USR(13+F-1):IFF=2THENPOKEW-30,1
	defb 0dah,098h,057h,0f2h,00fh,01eh,02ch,012h,000h	;8cc0
; Abashiri y Kitahama: una foto, una sola vez en cada una
	defw 08ccfh,1310	;8cc9   1310
	defb 08eh,000h	;8ccd   RETURN
; Abashiri y Kitahama: una foto, una sola vez en cada una
	defw 08cebh,1320	;8ccf   1320
	defb 050h,052h,024h,0efh,022h,0c2h,0c3h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;8cd3   PR$="ツテ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 010h,009h,03ah,08bh,043h,0dah,08eh,000h	;8ce3
; Abashiri y Kitahama: una foto, una sola vez en cada una
	defw 08d01h,1330	;8ceb   1330
	defb 08bh,046h,0efh,013h,0f6h,0ffh,097h,028h,057h,0f2h,00fh,01fh,029h,0dah,00eh,0cah	;8cef   IFF=2ANDPEEK(W-31)THEN2250
	defb 008h,000h	;8cff
; Abashiri y Kitahama: una foto, una sola vez en cada una
	defw 08d1eh,1340	;8d01   1340
	defb 041h,0efh,0ddh,028h,00fh,00dh,0f1h,046h,0f2h,012h,029h,03ah,08bh,046h,0efh,013h	;8d05   A=USR(13+F-1):IFF=2THENPOKEW-31,1
	defb 0dah,098h,057h,0f2h,00fh,01fh,02ch,012h,000h	;8d15
; Ya
	defw 08d24h,1350	;8d1e   1350
	defb 08eh,000h	;8d22   RETURN
; En la playa y en casa de Shinji: la foto de Iijima, en vida
	defw 08d40h,1360	;8d24   1360
	defb 050h,052h,024h,0efh,022h,0d6h,0c3h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;8d28   PR$="ヨテ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 010h,009h,03ah,08bh,043h,0dah,08eh,000h	;8d38
; En la playa y en casa de Shinji: la foto de Iijima, en vida
	defw 08d73h,1370	;8d40   1370
	defb 08bh,046h,0efh,013h,0f6h,053h,031h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0bch	;8d44   IFF=2ANDS1THENU$=USR1("シュン「もう いいじまの しゃしんは もっています」"):RETURN
	defb 0adh,0ddh,0a2h,0f3h,093h,020h,092h,092h,09ch,0deh,0efh,0e9h,020h,09ch,08ch,09ch	;8d54
	defb 0fdh,0eah,020h,0f3h,08fh,0e3h,092h,0efh,09dh,0a3h,022h,029h,03ah,08eh,000h	;8d64
; En la playa y en casa de Shinji: la foto de Iijima, en vida
	defw 08d8dh,1380	;8d73   1380
	defb 041h,0efh,0ddh,028h,00fh,03eh,0f1h,046h,0f2h,012h,029h,03ah,08bh,046h,0efh,013h	;8d77   A=USR(62+F-1):IFF=2THENS1=1
	defb 0dah,053h,031h,0efh,012h,000h	;8d87
; Ya
	defw 08d93h,1390	;8d8d   1390
	defb 08eh,000h	;8d91   RETURN
; En el puerto: la foto de Shiraki
	defw 08daeh,1400	;8d93   1400
	defb 050h,052h,024h,0efh,022h,0c3h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,010h	;8d97   PR$="テ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 009h,03ah,08bh,043h,0dah,08eh,000h	;8da7
; En el puerto: la foto de Shiraki
	defw 08dbah,1410	;8dae   1410
	defb 08bh,053h,032h,0dah,00eh,0cah,008h,000h	;8db2   IFS2THEN2250
; En el puerto: la foto de Shiraki
	defw 08dcdh,1420	;8dba   1420
	defb 041h,0efh,0ddh,028h,00fh,056h,029h,03ah,053h,032h,0efh,012h,03ah,08eh,000h	;8dbe   A=USR(86):S2=1:RETURN
; A la chica del lago: no quiere fotos
	defw 08de8h,1430	;8dcd   1430
	defb 050h,052h,024h,0efh,022h,0c3h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh,010h	;8dd1   PR$="テ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 009h,03ah,08bh,043h,0dah,08eh,000h	;8de1
; A la chica del lago: no quiere fotos
	defw 08e09h,1440	;8de8   1440
	defb 041h,0efh,0ddh,028h,00fh,069h,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch	;8dec   A=USR(105):U$=USR1("|"):A=USR(106):RETURN
	defb 022h,029h,03ah,041h,0efh,0ddh,028h,00fh,06ah,029h,03ah,08eh,000h	;8dfc
; En Monbetsu y en el Koropokkuri, nada
	defw 08e46h,1450	;8e09   1450
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,0e4h,0fah,020h,0e4h,092h	;8e0d   U$=USR1("シュン「とれ といわれても..てががりになりそうなものは なにも ありませんが..」"):RETURN
	defb 0fch,0fah,0e3h,0f3h,02eh,02eh,0e3h,096h,0deh,096h,0deh,0f8h,0e6h,0e5h,0f8h,09fh	;8e1d
	defb 093h,0e5h,0f3h,0e9h,0eah,020h,0e5h,0e6h,0f3h,020h,091h,0f8h,0efh,09eh,0fdh,096h	;8e2d
	defb 0deh,02eh,02eh,0a3h,022h,029h,03ah,08eh,000h	;8e3d
; En Monbetsu y en el Koropokkuri, nada
	defw 08e54h,1460	;8e46   1460
	defb 041h,0efh,0ddh,028h,00fh,07fh,029h,03ah,08eh,000h	;8e4a   A=USR(127):RETURN

; ===== MIRAR =====

mirar:
; Segun donde este
	defw 08e86h,1470	;8e54   1470
	defb 095h,053h,043h,089h,00eh,044h,002h,02ch,00eh,044h,002h,02ch,00eh,044h,002h,02ch	;8e58   ONSCGOTO580,580,580,1480,1490,1490,,1500,1510,1520,,580
	defb 00eh,0c8h,005h,02ch,00eh,0d2h,005h,02ch,00eh,0d2h,005h,02ch,02ch,00eh,0dch,005h	;8e68
	defb 02ch,00eh,0e6h,005h,02ch,00eh,0f0h,005h,02ch,02ch,00eh,044h,002h,000h	;8e78
; El estado de la gente, el mar de Ojotsk, el catalejo de cien yenes y la fiesta de Monbetsu
	defw 08e94h,1480	;8e86   1480
	defb 041h,0efh,0ddh,028h,00fh,02fh,029h,03ah,08eh,000h	;8e8a   A=USR(47):RETURN
; El estado de la gente, el mar de Ojotsk, el catalejo de cien yenes y la fiesta de Monbetsu
	defw 08eadh,1490	;8e94   1490
	defb 050h,052h,024h,0efh,022h,0d1h,0d7h,0d8h,022h,03ah,042h,041h,0efh,00fh,040h,03ah	;8e98   PR$="ムラリ":BA=64:GOTO2320
	defb 089h,00eh,010h,009h,000h	;8ea8
; El estado de la gente, el mar de Ojotsk, el catalejo de cien yenes y la fiesta de Monbetsu
	defw 08ec4h,1500	;8ead   1500
	defb 050h,052h,024h,0efh,022h,0b8h,022h,03ah,042h,041h,0efh,00fh,05fh,03ah,089h,00eh	;8eb1   PR$="ク":BA=95:GOTO2320
	defb 010h,009h,000h	;8ec1
; El estado de la gente, el mar de Ojotsk, el catalejo de cien yenes y la fiesta de Monbetsu
	defw 08edch,1510	;8ec4   1510
	defb 050h,052h,024h,0efh,022h,0e3h,0e2h,022h,03ah,042h,041h,0efh,00fh,06bh,03ah,089h	;8ec8   PR$="てつ":BA=107:GOTO2320
	defb 00eh,010h,009h,000h	;8ed8
; El estado de la gente, el mar de Ojotsk, el catalejo de cien yenes y la fiesta de Monbetsu
	defw 08ee9h,1520	;8edc   1520
	defb 041h,0efh,0ddh,028h,018h,029h,03ah,08eh,000h	;8ee0   A=USR(7):RETURN

; ===== ENSENAR =====

ensenar:
; Segun donde este
	defw 08f1eh,1530	;8ee9   1530
	defb 095h,053h,043h,089h,00eh,004h,006h,02ch,00eh,00eh,006h,02ch,00eh,004h,006h,02ch	;8eed   ONSCGOTO1540,1550,1540,1600,1610,1630,,1670,1730,1780,1810,1820
	defb 00eh,040h,006h,02ch,00eh,04ah,006h,02ch,00eh,05eh,006h,02ch,02ch,00eh,086h,006h	;8efd
	defb 02ch,00eh,0c2h,006h,02ch,00eh,0f4h,006h,02ch,00eh,012h,007h,02ch,00eh,01ch,007h	;8f0d
	defb 000h	;8f1d
; No hay a quien
	defw 08f2ch,1540	;8f1e   1540
	defb 041h,0efh,0ddh,028h,00fh,00fh,029h,03ah,08eh,000h	;8f22   A=USR(15):RETURN
; A la mujer de Masuda: la postal o la foto. La segunda vez, con la casa encontrada, lo repite
	defw 08f48h,1550	;8f2c   1550
	defb 050h,052h,024h,0efh,022h,0c0h,0c9h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;8f30   PR$="タノ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 010h,009h,03ah,08bh,043h,0dah,08eh,000h	;8f40
; A la mujer de Masuda: la postal o la foto. La segunda vez, con la casa encontrada, lo repite
	defw 08f60h,1560	;8f48   1560
	defb 08bh,046h,0efh,013h,0f6h,0ffh,097h,028h,00ch,0f6h,0fah,029h,0f6h,04fh,04dh,0dah	;8f4c   IFF=2ANDPEEK(&HFAF6)ANDOMTHEN1590
	defb 00eh,036h,006h,000h	;8f5c
; A la mujer de Masuda: la postal o la foto. La segunda vez, con la casa encontrada, lo repite
	defw 08f6eh,1570	;8f60   1570
	defb 08bh,046h,0efh,013h,0dah,04fh,04dh,0efh,012h,000h	;8f64   IFF=2THENOM=1
; A la mujer de Masuda: la postal o la foto. La segunda vez, con la casa encontrada, lo repite
	defw 08f80h,1580	;8f6e   1580
	defb 041h,0efh,0ddh,028h,00fh,020h,0f1h,046h,0f2h,012h,029h,03ah,08eh,000h	;8f72   A=USR(32+F-1):RETURN
; Si, es mi marido
	defw 08fb6h,1590	;8f80   1590
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0efh,09dh,0e0h,0deh,0e0h,0f0h,0a2h,094h,094h	;8f84   U$=USR1("ますだたみ「ええ だから それは まちがいなく うちの ひとですよ」"):RETURN
	defb 020h,0e0h,0deh,096h,0f7h,020h,09fh,0fah,0eah,020h,0efh,0e1h,096h,0deh,092h,0e5h	;8f94
	defb 098h,020h,093h,0e1h,0e9h,020h,0ebh,0e4h,0e3h,0deh,09dh,0f6h,0a3h,022h,029h,03ah	;8fa4
	defb 08eh,000h	;8fb4
; A la gente de Kitahama
	defw 08fceh,1600	;8fb6   1600
	defb 050h,052h,024h,0efh,022h,0c9h,0d0h,022h,03ah,042h,041h,0efh,00fh,030h,03ah,089h	;8fba   PR$="ノミ":BA=48:GOTO2320
	defb 00eh,010h,009h,000h	;8fca
; En la playa: la foto de Masuda y, si se tiene, la de Iijima
	defw 08fe9h,1610	;8fce   1610
	defb 050h,052h,024h,0efh,022h,0c9h,022h,03ah,08bh,053h,031h,0dah,050h,052h,024h,0efh	;8fd2   PR$="ノ":IFS1THENPR$=PR$+"ル
	defb 050h,052h,024h,0f1h,022h,0d9h,000h	;8fe2
; En la playa: la foto de Masuda y, si se tiene, la de Iijima
	defw 08ff8h,1620	;8fe9   1620
	defb 042h,041h,0efh,00fh,043h,03ah,089h,00eh,010h,009h,000h	;8fed   BA=67:GOTO2320
; A Shinji: dice que el de la foto es un tal Gen
	defw 09013h,1630	;8ff8   1630
	defb 050h,052h,024h,0efh,022h,0c9h,022h,03ah,08bh,053h,031h,0dah,050h,052h,024h,0efh	;8ffc   PR$="ノ":IFS1THENPR$=PR$+"ル
	defb 050h,052h,024h,0f1h,022h,0d9h,000h	;900c
; A Shinji: dice que el de la foto es un tal Gen
	defw 09026h,1640	;9013   1640
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,010h,009h,03ah,08bh,043h,0dah,08eh,000h	;9017   BA=0:GOSUB2320:IFCTHENRETURN
; A Shinji: dice que el de la foto es un tal Gen
	defw 09040h,1650	;9026   1650
	defb 041h,0efh,0ddh,028h,00fh,049h,0f1h,046h,0f2h,012h,029h,03ah,08bh,046h,0efh,012h	;902a   A=USR(73+F-1):IFF=1THENSM=1
	defb 0dah,053h,04dh,0efh,012h,000h	;903a
; Ya
	defw 09046h,1660	;9040   1660
	defb 08eh,000h	;9044   RETURN
; A Sakaguchi: tambien la de Shiraki
	defw 09061h,1670	;9046   1670
	defb 050h,052h,024h,0efh,022h,0c9h,022h,03ah,08bh,053h,031h,0dah,050h,052h,024h,0efh	;904a   PR$="ノ":IFS1THENPR$=PR$+"ル
	defb 050h,052h,024h,0f1h,022h,0d9h,000h	;905a
; A Sakaguchi: tambien la de Shiraki
	defw 09074h,1680	;9061   1680
	defb 08bh,053h,032h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0e1h,000h	;9065   IFS2THENPR$=PR$+"ち
; A Sakaguchi: tambien la de Shiraki
	defw 09087h,1690	;9074   1690
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,010h,009h,03ah,08bh,043h,0dah,08eh,000h	;9078   BA=0:GOSUB2320:IFCTHENRETURN
; A Iijima le vio una vez en Tokio con su jefe, y con otro llamado Oku... algo
	defw 090a2h,1700	;9087   1700
	defb 08bh,04dh,024h,0efh,022h,0d9h,022h,0dah,041h,0efh,0ddh,028h,00fh,061h,029h,03ah	;908b   IFM$="ル"THENA=USR(97):OK=1:RETURN
	defb 04fh,04bh,0efh,012h,03ah,08eh,000h	;909b
; A Iijima le vio una vez en Tokio con su jefe, y con otro llamado Oku... algo
	defw 090b8h,1710	;90a2   1710
	defb 08bh,04dh,024h,0efh,022h,0e1h,022h,0dah,041h,0efh,0ddh,028h,00fh,062h,029h,03ah	;90a6   IFM$="ち"THENA=USR(98):RETURN
	defb 08eh,000h	;90b6
; A Iijima le vio una vez en Tokio con su jefe, y con otro llamado Oku... algo
	defw 090c6h,1720	;90b8   1720
	defb 041h,0efh,0ddh,028h,00fh,060h,029h,03ah,08eh,000h	;90bc   A=USR(96):RETURN
; A la chica del lago
	defw 090e2h,1730	;90c6   1730
	defb 050h,052h,024h,0efh,022h,0d0h,0c9h,022h,03ah,08bh,053h,031h,0dah,050h,052h,024h	;90ca   PR$="ミノ":IFS1THENPR$=PR$+"ル
	defb 0efh,050h,052h,024h,0f1h,022h,0d9h,000h	;90da
; A la chica del lago
	defw 090f5h,1740	;90e2   1740
	defb 08bh,053h,032h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0e1h,000h	;90e6   IFS2THENPR$=PR$+"ち
; A la chica del lago
	defw 09108h,1750	;90f5   1750
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,010h,009h,03ah,08bh,043h,0dah,08eh,000h	;90f9   BA=0:GOSUB2320:IFCTHENRETURN
; A la chica del lago
	defw 09116h,1760	;9108   1760
	defb 08bh,046h,0efh,012h,0dah,04bh,04dh,0efh,012h,000h	;910c   IFF=1THENKM=1
; A la chica del lago
	defw 09128h,1770	;9116   1770
	defb 041h,0efh,0ddh,028h,00fh,06dh,0f1h,046h,0f2h,012h,029h,03ah,08eh,000h	;911a   A=USR(109+F-1):RETURN
; En Monbetsu: nadie
	defw 09143h,1780	;9128   1780
	defb 050h,052h,024h,0efh,022h,0c9h,022h,03ah,08bh,053h,031h,0dah,050h,052h,024h,0efh	;912c   PR$="ノ":IFS1THENPR$=PR$+"ル
	defb 050h,052h,024h,0f1h,022h,0d9h,000h	;913c
; En Monbetsu: nadie
	defw 09156h,1790	;9143   1790
	defb 08bh,053h,032h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0e1h,000h	;9147   IFS2THENPR$=PR$+"ち
; En Monbetsu: nadie
	defw 09165h,1800	;9156   1800
	defb 042h,041h,0efh,00fh,078h,03ah,089h,00eh,010h,009h,000h	;915a   BA=120:GOTO2320
; En Susukino hay que entrar antes en el Koropokkuri
	defw 09173h,1810	;9165   1810
	defb 041h,0efh,0ddh,028h,00fh,07fh,029h,03ah,08eh,000h	;9169   A=USR(127):RETURN
; A Gen, que es identico al primer muerto
	defw 0918eh,1820	;9173   1820
	defb 050h,052h,024h,0efh,022h,0c9h,022h,03ah,08bh,053h,031h,0dah,050h,052h,024h,0efh	;9177   PR$="ノ":IFS1THENPR$=PR$+"ル
	defb 050h,052h,024h,0f1h,022h,0d9h,000h	;9187
; A Gen, que es identico al primer muerto
	defw 091a1h,1830	;918e   1830
	defb 08bh,053h,032h,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0e1h,000h	;9192   IFS2THENPR$=PR$+"ち
; A Gen, que es identico al primer muerto
	defw 091b0h,1840	;91a1   1840
	defb 042h,041h,0efh,00fh,087h,03ah,089h,00eh,010h,009h,000h	;91a5   BA=135:GOTO2320

; ===== LLAMAR A ALGUIEN =====

llamar:
; Segun donde este
	defw 091d8h,1850	;91b0   1850
	defb 095h,053h,043h,089h,00eh,044h,007h,02ch,00eh,04eh,007h,02ch,00eh,044h,007h,02ch	;91b4   ONSCGOTO1860,1870,1860,1900,1910,,,,,1950,2010
	defb 00eh,06ch,007h,02ch,00eh,076h,007h,02ch,02ch,02ch,02ch,02ch,00eh,09eh,007h,02ch	;91c4
	defb 00eh,0dah,007h,000h	;91d4
; En las ciudades
	defw 091f0h,1860	;91d8   1860
	defb 050h,052h,024h,0efh,022h,0c4h,0c5h,022h,03ah,042h,041h,0efh,00fh,010h,03ah,089h	;91dc   PR$="トナ":BA=16:GOTO2320
	defb 00eh,010h,009h,000h	;91ec
; En las ciudades
	defw 0920ch,1870	;91f0   1870
	defb 050h,052h,024h,0efh,022h,0c4h,0c5h,022h,03ah,042h,041h,0efh,011h,03ah,08dh,00eh	;91f4   PR$="トナ":BA=0:GOSUB2320:IFCTHENRETURN
	defb 010h,009h,03ah,08bh,043h,0dah,08eh,000h	;9204
; En las ciudades
	defw 09227h,1880	;920c   1880
	defb 08bh,046h,0efh,012h,0f6h,0ffh,097h,028h,00ch,0f6h,0fah,029h,0dah,041h,0efh,0ddh	;9210   IFF=1ANDPEEK(&HFAF6)THENA=USR(36):RETURN
	defb 028h,00fh,024h,029h,03ah,08eh,000h	;9220
; En las ciudades
	defw 09239h,1890	;9227   1890
	defb 041h,0efh,0ddh,028h,00fh,022h,0f1h,046h,0f2h,012h,029h,03ah,08eh,000h	;922b   A=USR(34+F-1):RETURN
; En las ciudades
	defw 09252h,1900	;9239   1900
	defb 050h,052h,024h,0efh,022h,0cbh,0c4h,0c5h,022h,03ah,042h,041h,0efh,00fh,032h,03ah	;923d   PR$="ヒトナ":BA=50:GOTO2320
	defb 089h,00eh,010h,009h,000h	;924d
; En la playa se puede llamar a Shinji, si ya lo han nombrado
	defw 0926eh,1910	;9252   1910
	defb 050h,052h,024h,0efh,022h,0c4h,0c5h,022h,03ah,08bh,053h,059h,0dah,050h,052h,024h	;9256   PR$="トナ":IFSYTHENPR$=PR$+"カ
	defb 0efh,050h,052h,024h,0f1h,022h,0b6h,000h	;9266
; En la playa se puede llamar a Shinji, si ya lo han nombrado
	defw 09281h,1920	;926e   1920
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,010h,009h,03ah,08bh,043h,0dah,08eh,000h	;9272   BA=0:GOSUB2320:IFCTHENRETURN
; En la playa se puede llamar a Shinji, si ya lo han nombrado
	defw 09291h,1930	;9281   1930
	defb 08bh,046h,0efh,014h,0dah,04dh,056h,0efh,017h,03ah,08eh,000h	;9285   IFF=3THENMV=6:RETURN
; A los demas, no
	defw 092a3h,1940	;9291   1940
	defb 041h,0efh,0ddh,028h,00fh,010h,0f1h,046h,0f2h,012h,029h,03ah,08eh,000h	;9295   A=USR(16+F-1):RETURN
; En Monbetsu: a los de las fotos no se les encuentra
	defw 092bfh,1950	;92a3   1950
	defb 050h,052h,024h,0efh,022h,0c4h,0c5h,022h,03ah,08bh,04fh,04bh,0dah,050h,052h,024h	;92a7   PR$="トナ":IFOKTHENPR$=PR$+"な
	defb 0efh,050h,052h,024h,0f1h,022h,0e5h,000h	;92b7
; En Monbetsu: a los de las fotos no se les encuentra
	defw 092d2h,1960	;92bf   1960
	defb 08bh,053h,04bh,0dah,050h,052h,024h,0efh,050h,052h,024h,0f1h,022h,0b8h,000h	;92c3   IFSKTHENPR$=PR$+"ク
; En Monbetsu: a los de las fotos no se les encuentra
	defw 092e5h,1970	;92d2   1970
	defb 042h,041h,0efh,011h,03ah,08dh,00eh,010h,009h,03ah,08bh,043h,0dah,08eh,000h	;92d6   BA=0:GOSUB2320:IFCTHENRETURN
; En Monbetsu: a los de las fotos no se les encuentra
	defw 092fbh,1980	;92e5   1980
	defb 08bh,04dh,024h,0efh,022h,0e5h,022h,0dah,041h,0efh,0ddh,028h,00fh,07bh,029h,03ah	;92e9   IFM$="な"THENA=USR(123):RETURN
	defb 08eh,000h	;92f9
; En Monbetsu: a los de las fotos no se les encuentra
	defw 09311h,1990	;92fb   1990
	defb 08bh,04dh,024h,0efh,022h,0b8h,022h,0dah,041h,0efh,0ddh,028h,00fh,07ch,029h,03ah	;92ff   IFM$="ク"THENA=USR(124):RETURN
	defb 08eh,000h	;930f
; En Monbetsu: a los de las fotos no se les encuentra
	defw 09323h,2000	;9311   2000
	defb 041h,0efh,0ddh,028h,00fh,010h,0f1h,046h,0f2h,012h,029h,03ah,08eh,000h	;9315   A=USR(16+F-1):RETURN
; En Susukino no
	defw 09331h,2010	;9323   2010
	defb 041h,0efh,0ddh,028h,00fh,07fh,029h,03ah,08eh,000h	;9327   A=USR(127):RETURN

; ===== EL TELEFONO =====

telefonear:
; A que numero?
	defw 09352h,2020	;9331   2020
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,0e5h,0fdh,0eah,0deh,0fdh	;9335   U$=USR1("シュン「なんばんに かけますか?」|")
	defb 0e6h,020h,096h,099h,0efh,09dh,096h,03fh,0a3h,07ch,022h,029h,000h	;9345
; A que numero?
	defw 09372h,2030	;9352   2030
	defb 055h,0efh,0ddh,014h,028h,011h,029h,03ah,054h,04eh,024h,0efh,022h,022h,03ah,053h	;9356   U=USR3(0):TN$="":SW=2:C=0:F=0
	defb 057h,0efh,013h,03ah,043h,0efh,011h,03ah,046h,0efh,011h,000h	;9366
; A que numero?
	defw 0937bh,2040	;9372   2040
	defb 08dh,00eh,08ch,00ah,000h	;9376   GOSUB2700
; Se ha arrepentido
	defw 09384h,2050	;937b   2050
	defb 08bh,043h,0dah,08eh,000h	;937f   IFCTHENRETURN
; Cuantas cifras lleva
	defw 0939dh,2060	;9384   2060
	defb 04ch,0efh,0ffh,092h,028h,054h,04eh,024h,029h,03ah,055h,024h,0efh,0ddh,012h,028h	;9388   L=LEN(TN$):U$=USR1("|")
	defb 022h,07ch,022h,029h,000h	;9398
; Corto, largo o inexistente
	defw 093d2h,2070	;939d   2070
	defb 08bh,028h,04ch,0f0h,01ah,029h,0f3h,028h,0ffh,081h,028h,054h,04eh,024h,02ch,012h	;93a1   IF(L<9)*(LEFT$(TN$,1)="0")THENU$=USR1("「プーップーッ」|"):GOTO2210
	defb 029h,0efh,022h,030h,022h,029h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0a2h,0cch	;93b1
	defb 0dfh,0b0h,0afh,0cch,0dfh,0b0h,0afh,0a3h,07ch,022h,029h,03ah,089h,00eh,0a2h,008h	;93c1
	defb 000h	;93d1
; Corto, largo o inexistente
	defw 093fbh,2080	;93d2   2080
	defb 08bh,028h,028h,04ch,0eeh,018h,029h,0f3h,028h,0ffh,081h,028h,054h,04eh,024h,02ch	;93d6   IF((L>7)*(LEFT$(TN$,1)<>"0"))+(L>10)THEN2200
	defb 012h,029h,0f0h,0eeh,022h,030h,022h,029h,029h,0f1h,028h,04ch,0eeh,00fh,00ah,029h	;93e6
	defb 0dah,00eh,098h,008h,000h	;93f6
; Corto, largo o inexistente
	defw 09417h,2090	;93fb   2090
	defb 08bh,028h,04ch,0f0h,016h,029h,0f3h,028h,054h,04eh,024h,0f0h,0eeh,022h,031h,031h	;93ff   IF(L<5)*(TN$<>"110")THEN2210
	defb 030h,022h,029h,0dah,00eh,0a2h,008h,000h	;940f
; Con el prefijo de Tokio, el 486-8086 otra vez
	defw 09436h,2100	;9417   2100
	defb 08dh,00eh,0ach,008h,03ah,08bh,054h,04eh,024h,0f0h,0eeh,022h,030h,033h,034h,038h	;941b   GOSUB2220:IFTN$<>"034868086"THEN2140
	defb 036h,038h,030h,038h,036h,022h,0dah,00eh,05ch,008h,000h	;942b
; El Le Blanc: se pone Luna
	defw 09477h,2110	;9436   2110
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0a2h,0cah,0b2h,020h,0d9h,0cch,0deh,0d7h,0ddh	;943a   U$=USR1("「ハイ ルブランですが.あ こないだの けいじさん?.いま ルナちゃんと かわりますから」|")
	defb 0e3h,0deh,09dh,096h,0deh,02eh,091h,020h,09ah,0e5h,092h,0e0h,0deh,0e9h,020h,099h	;944a
	defb 092h,09ch,0deh,09bh,0fdh,03fh,02eh,092h,0efh,020h,0d9h,0c5h,0e1h,08ch,0fdh,0e4h	;945a
	defb 020h,096h,0fch,0f8h,0efh,09dh,096h,0f7h,0a3h,07ch,022h,029h,000h	;946a
; El Le Blanc: se pone Luna
	defw 094b4h,2120	;9477   2120
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0a2h,0eah,0b0h,092h,020h,099h,092h,09ch,0deh	;947b   U$=USR1("「はーい けいじさん おげんこ? ルナですぅ そーさ ぐわんばってねー じゃねー」")
	defb 09bh,0fdh,020h,095h,099h,0deh,0fdh,09ah,03fh,020h,0d9h,0c5h,0e3h,0deh,09dh,089h	;948b
	defb 020h,09fh,0b0h,09bh,020h,098h,0deh,0fch,0fdh,0eah,0deh,08fh,0e3h,0e8h,0b0h,020h	;949b
	defb 09ch,0deh,08ch,0e8h,0b0h,0a3h,022h,029h,000h	;94ab
; Ya
	defw 094bah,2130	;94b4   2130
	defb 08eh,000h	;94b8   RETURN
; El 110: el jefe superior, igual que antes
	defw 094f8h,2140	;94ba   2140
	defb 08bh,054h,04eh,024h,0efh,022h,031h,031h,030h,022h,0dah,055h,024h,0efh,0ddh,012h	;94be   IFTN$="110"THENU$=USR1("「はっはっはー わしゃ けーしそーかんじゃ がんばっとるかねー」"):RETURN
	defb 028h,022h,0a2h,0eah,08fh,0eah,08fh,0eah,0b0h,020h,0fch,09ch,08ch,020h,099h,0b0h	;94ce
	defb 09ch,09fh,0b0h,096h,0fdh,09ch,0deh,08ch,020h,096h,0deh,0fdh,0eah,0deh,08fh,0e4h	;94de
	defb 0f9h,096h,0e8h,0b0h,0a3h,022h,029h,03ah,08eh,000h	;94ee
; Cualquier otro: suma la primera cifra y la ultima, y se queda con la de la derecha
	defw 09530h,2150	;94f8   2150
	defb 054h,04eh,024h,0efh,0ffh,082h,028h,0ffh,093h,028h,0ffh,094h,028h,0ffh,081h,028h	;94fc   TN$=RIGHT$(STR$(VAL(LEFT$(TN$,1))+VAL(RIGHT$(TN$,1))),1):L=VAL(TN$)
	defb 054h,04eh,024h,02ch,012h,029h,029h,0f1h,0ffh,094h,028h,0ffh,082h,028h,054h,04eh	;950c
	defb 024h,02ch,012h,029h,029h,029h,02ch,012h,029h,03ah,04ch,0efh,0ffh,094h,028h,054h	;951c
	defb 04eh,024h,029h,000h	;952c
; Cualquier otro: uno de diez apellidos corrientes
	defw 09547h,2160	;9530   2160
	defb 08ch,00eh,08eh,008h,03ah,082h,049h,0efh,011h,0d9h,04ch,03ah,087h,054h,04eh,024h	;9534   RESTORE2190:FORI=0TOL:READTN$:NEXT
	defb 03ah,083h,000h	;9544
; Cualquier otro: uno de diez apellidos corrientes
	defw 09591h,2170	;9547   2170
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0a2h,0eah,092h,020h,022h,0f1h,054h,04eh,024h	;954b   U$=USR1("「はい "+TN$+"ですが えっ けーさつ? なんか しりませんけど うちに かんけーないんでしょ まったく」")
	defb 0f1h,022h,0e3h,0deh,09dh,096h,0deh,020h,094h,08fh,020h,099h,0b0h,09bh,0e2h,03fh	;955b
	defb 020h,0e5h,0fdh,096h,020h,09ch,0f8h,0efh,09eh,0fdh,099h,0e4h,0deh,020h,093h,0e1h	;956b
	defb 0e6h,020h,096h,0fdh,099h,0b0h,0e5h,092h,0fdh,0e3h,0deh,09ch,08eh,020h,0efh,08fh	;957b
	defb 0e0h,098h,0a3h,022h,029h,000h	;958b
; Ya
	defw 09597h,2180	;9591   2180
	defb 08eh,000h	;9595   RETURN
; Los diez
	defw 095cch,2190	;9597   2190
	defb 084h,020h,0e5h,096h,0f1h,0f7h,02ch,0efh,0e2h,09ch,0e0h,02ch,096h,0e5h,092h,02ch	;959b   DATA なかむら,まつした,かない,かとう,さいとう,たなか,くりはら,はらだ,よしやま,なかみち
	defb 096h,0e4h,093h,02ch,09bh,092h,0e4h,093h,02ch,0e0h,0e5h,096h,02ch,098h,0f8h,0eah	;95ab
	defb 0f7h,02ch,0eah,0f7h,0e0h,0deh,02ch,0f6h,09ch,0f4h,0efh,02ch,0e5h,096h,0f0h,0e1h	;95bb
	defb 000h	;95cb
; No existe, o comunica
	defw 09603h,2200	;95cc   2200
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0a2h,095h,096h,099h,0e6h,0e5h,08fh,0e0h,020h	;95d0   U$=USR1("「おかけになった でんわばんごうは げんざい つかわれて おりません」|")
	defb 0e3h,0deh,0fdh,0fch,0eah,0deh,0fdh,09ah,0deh,093h,0eah,020h,099h,0deh,0fdh,09bh	;95e0
	defb 0deh,092h,020h,0e2h,096h,0fch,0fah,0e3h,020h,095h,0f8h,0efh,09eh,0fdh,0a3h,07ch	;95f0
	defb 022h,029h,000h	;9600
; No existe, o comunica
	defw 0963fh,2210	;9603   2210
	defb 0c1h,022h,076h,031h,030h,06fh,06ch,066h,072h,034h,066h,072h,034h,066h,072h,034h	;9607   PLAY"v10olfr4fr4fr4fr4":U$=USR1("シュン「ちゃんと やってくださいよ」|"):GOTO2020
	defb 066h,072h,034h,022h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h	;9617
	defb 0e1h,08ch,0fdh,0e4h,020h,0f4h,08fh,0e3h,098h,0e0h,0deh,09bh,092h,0f6h,0a3h,07ch	;9627
	defb 022h,029h,03ah,089h,00eh,0e4h,007h,000h	;9637

tono_de_llamada:
; Tres timbrazos
	defw 09665h,2220	;963f   2220
	defb 0c4h,020h,011h,02ch,011h,03ah,0c4h,012h,02ch,012h,03ah,0c4h,019h,02ch,011h,03ah	;9643   SOUND 0,0:SOUND1,1:SOUND8,0:SOUND9,0:SOUND10,0:SOUND7,&HF8
	defb 0c4h,01ah,02ch,011h,03ah,0c4h,00fh,00ah,02ch,011h,03ah,0c4h,018h,02ch,00ch,0f8h	;9653
	defb 000h,000h	;9663
; Tres timbrazos
	defw 096a2h,2230	;9665   2230
	defb 082h,049h,0efh,011h,0d9h,013h,03ah,082h,058h,0efh,011h,0d9h,00fh,014h,03ah,0c4h	;9669   FORI=0TO2:FORX=0TO20:SOUND8,10:FORY=0TO12:NEXT Y:SOUND8,0:FOR Y=0 TO 12:NEXT Y:NEXT X
	defb 019h,02ch,00fh,00ah,03ah,082h,059h,0efh,011h,0d9h,00fh,00ch,03ah,083h,020h,059h	;9679
	defb 03ah,0c4h,019h,02ch,011h,03ah,082h,020h,059h,0efh,011h,020h,0d9h,020h,00fh,00ch	;9689
	defb 03ah,083h,020h,059h,03ah,083h,020h,058h,000h	;9699
; Tres timbrazos
	defw 096b9h,2240	;96a2   2240
	defb 082h,05ah,0efh,011h,0d9h,01ch,0f4h,001h,03ah,083h,020h,05ah,03ah,083h,020h,049h	;96a6   FORZ=0TO500:NEXT Z:NEXT I:RETURN
	defb 03ah,08eh,000h	;96b6
; Esa foto ya esta hecha
	defw 096d6h,2250	;96b9   2250
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0bch,0adh,0ddh,0a2h,0f3h,093h,020h,0e4h,0f8h	;96bd   U$=USR1("シュン「もう とりました」"):RETURN
	defb 0efh,09ch,0e0h,0a3h,022h,029h,03ah,08eh,000h	;96cd

; ===== FIN DE LA ESCENA =====
; Otro asesinato, en Shiretoko Goko
	defw 09714h,2260	;96d6   2260
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,0bch,0adh,0ddh,0a2h,0e0h,092h,0edh,0fdh	;96da   U$=USR1("|シュン「たいへんです! しれとこごこで またも ころしだそうですっ!!」|"):GOSUB3230
	defb 0e3h,0deh,09dh,021h,020h,09ch,0fah,0e4h,09ah,09ah,0deh,09ah,0e3h,0deh,020h,0efh	;96ea
	defb 0e0h,0f3h,020h,09ah,0fbh,09ch,0e0h,0deh,09fh,093h,0e3h,0deh,09dh,08fh,021h,021h	;96fa
	defb 0a3h,07ch,022h,029h,03ah,08dh,00eh,09eh,00ch,000h	;970a
; La contrasena de la escena 3, disimulada: a cada letra le faltan 96
	defw 0972bh,2270	;9714   2270
	defb 0c5h,012h,03ah,0bdh,020h,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,03ah,0a0h,020h	;9718   SCREEN1:COLOR 15,1,1:CLS:WIDTH 32
	defb 00fh,020h,000h	;9728
; La contrasena de la escena 3, disimulada: a cada letra le faltan 96
	defw 09752h,2280	;972b   2280
	defb 0d8h,016h,02ch,016h,03ah,091h,022h,05bh,050h,041h,053h,053h,057h,04fh,052h,044h	;972f   LOCATE5,5:PRINT"[PASSWORD = ";:A$="7くぅっ<-3:
	defb 020h,03dh,020h,022h,03bh,03ah,041h,024h,0efh,022h,037h,098h,089h,08fh,03ch,02dh	;973f
	defb 033h,03ah,000h	;974f
; La contrasena de la escena 3, disimulada: a cada letra le faltan 96
	defw 09777h,2290	;9752   2290
	defb 082h,049h,0efh,012h,0d9h,019h,03ah,091h,0ffh,096h,028h,0ffh,095h,028h,0ffh,083h	;9756   FORI=1TO8:PRINTCHR$(ASC(MID$(A$,I,1))+96);:NEXT
	defb 028h,041h,024h,02ch,049h,02ch,012h,029h,029h,0f1h,00fh,060h,029h,03bh,03ah,083h	;9766
	defb 000h	;9776
; La contrasena de la escena 3, disimulada: a cada letra le faltan 96
	defw 097a2h,2300	;9777   2300
	defb 091h,022h,05dh,022h,03ah,091h,03ah,091h,022h,020h,020h,09ah,0e9h,020h,0cah,0dfh	;977b   PRINT"]":PRINT:PRINT"  この パスワードと ともに シーン3 に つづく
	defb 0bdh,0dch,0b0h,0c4h,0deh,0e4h,020h,0e4h,0f3h,0e6h,020h,0bch,0b0h,0ddh,033h,020h	;978b
	defb 0e6h,020h,0e2h,0e2h,0deh,098h,000h	;979b
; Y aqui se queda
	defw 097abh,2310	;97a2   2310
	defb 089h,00eh,006h,009h,000h	;97a6   GOTO2310

; ===== LO ELEGIDO EN EL MENU =====

elige_y_contesta:
; Saca el menu. Si es la vecina, queda apuntado que se ha encontrado la casa
	defw 097b9h,2320	;97ab   2320
	defb 08dh,00eh,00ah,00ah,03ah,08bh,043h,0dah,08eh,000h	;97af   GOSUB2570:IFCTHENRETURN
; Saca el menu. Si es la vecina, queda apuntado que se ha encontrado la casa
	defw 097dbh,2330	;97b9   2330
	defb 04dh,024h,0efh,0ffh,083h,028h,050h,052h,024h,02ch,046h,02ch,012h,029h,03ah,08bh	;97bd   M$=MID$(PR$,F,1):IFM$="ヌ"THENPOKE&HFAF6,1
	defb 04dh,024h,0efh,022h,0c7h,022h,0dah,098h,00ch,0f6h,0fah,02ch,012h,000h	;97cd
; El verbo se encarga de contestar
	defw 097e7h,2340	;97db   2340
	defb 08bh,042h,041h,0efh,011h,0dah,08eh,000h	;97df   IFBA=0THENRETURN
; O el mensaje que toca
	defw 097f9h,2350	;97e7   2350
	defb 041h,0efh,0ddh,028h,042h,041h,0f2h,012h,0f1h,046h,029h,03ah,08eh,000h	;97eb   A=USR(BA-1+F):RETURN

que_verbos_valen:
; Hasta la playa valen todos
	defw 09809h,2360	;97f9   2360
	defb 08bh,020h,053h,043h,0eeh,016h,020h,0dah,00eh,04ch,009h,000h	;97fd   IF SC>5 THEN2380
; Hasta la playa valen todos
	defw 09826h,2370	;9809   2370
	defb 082h,049h,0efh,012h,0d9h,00fh,00ah,03ah,056h,053h,028h,049h,029h,0efh,049h,03ah	;980d   FORI=1TO10:VS(I)=I:NEXT:V=10:RETURN
	defb 083h,03ah,056h,0efh,00fh,00ah,03ah,08eh,000h	;981d
; Despues, los de su lista
	defw 0984ch,2380	;9826   2380
	defb 095h,053h,043h,0f2h,016h,08dh,00eh,060h,009h,02ch,00eh,06ah,009h,02ch,00eh,074h	;982a   ONSC-5GOSUB2400,2410,2420,2430,2440,2450,2460
	defb 009h,02ch,00eh,07eh,009h,02ch,00eh,088h,009h,02ch,00eh,092h,009h,02ch,00eh,09ch	;983a
	defb 009h,000h	;984a
; Despues, los de su lista
	defw 09869h,2390	;984c   2390
	defb 087h,056h,03ah,082h,049h,0efh,012h,0d9h,056h,03ah,087h,044h,03ah,056h,053h,028h	;9850   READV:FORI=1TOV:READD:VS(I)=D:NEXT:RETURN
	defb 049h,029h,0efh,044h,03ah,083h,03ah,08eh,000h	;9860

verbos_de_shinji:
; Ocho
	defw 09874h,2400	;9869   2400
	defb 08ch,00eh,052h,00dh,03ah,08eh,000h	;986d   RESTORE3410:RETURN

verbos_del_puerto:
; Cinco
	defw 0987fh,2410	;9874   2410
	defb 08ch,00eh,05ch,00dh,03ah,08eh,000h	;9878   RESTORE3420:RETURN

verbos_de_sakaguchi:
; Siete
	defw 0988ah,2420	;987f   2420
	defb 08ch,00eh,066h,00dh,03ah,08eh,000h	;9883   RESTORE3430:RETURN

verbos_del_lago:
; Siete
	defw 09895h,2430	;988a   2430
	defb 08ch,00eh,070h,00dh,03ah,08eh,000h	;988e   RESTORE3440:RETURN

verbos_de_monbetsu:
; Nueve
	defw 098a0h,2440	;9895   2440
	defb 08ch,00eh,07ah,00dh,03ah,08eh,000h	;9899   RESTORE3450:RETURN

verbos_de_susukino:
; Siete
	defw 098abh,2450	;98a0   2450
	defb 08ch,00eh,084h,00dh,03ah,08eh,000h	;98a4   RESTORE3460:RETURN

verbos_del_koropokkuri:
; Seis
	defw 098b6h,2460	;98ab   2460
	defb 08ch,00eh,08eh,00dh,03ah,08eh,000h	;98af   RESTORE3470:RETURN

; ===== LOS MENUS Y EL TECLADO =====

menu_de_verbos:
; Un numero y la cosa en cada linea
	defw 098c5h,2470	;98b6   2470
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;98ba   U$=USR1("`")
; Un numero y el verbo en cada linea
	defw 098d0h,2480	;98c5   2480
	defb 082h,049h,0efh,012h,0d9h,056h,000h	;98c9   FORI=1TOV
; Un numero y la cosa en cada linea
	defw 098f3h,2490	;98d0   2490
	defb 08bh,04ah,0efh,011h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h	;98d4   IFJ=0THENPRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;98e4
; Un numero y el verbo en cada linea
	defw 09913h,2500	;98f3   2500
	defb 0c3h,028h,00fh,0a0h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;98f7   PRESET(160,I*8):PRINT#1,":";V$(VS(I))
	defb 022h,03bh,056h,024h,028h,056h,053h,028h,049h,029h,029h,000h	;9907
; Un numero y la cosa en cada linea
	defw 09919h,2510	;9913   2510
	defb 083h,000h	;9917   NEXT
; Con el mando, un asterisco en la primera
	defw 09935h,2520	;9919   2520
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;991d   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;992d
; Recupera el sitio de la pantalla. SW a 1: verbos
	defw 09945h,2530	;9935   2530
	defb 0d8h,04dh,058h,02ch,04dh,059h,03ah,053h,057h,0efh,012h,000h	;9939   LOCATEMX,MY:SW=1
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 09953h,2540	;9945   2540
	defb 08bh,056h,0efh,00fh,00ah,0dah,00eh,000h,00ah,000h	;9949   IFV=10THEN2560
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 0996bh,2550	;9953   2550
	defb 082h,049h,0efh,056h,0f1h,012h,0d9h,00fh,00ah,03ah,056h,053h,028h,049h,029h,0efh	;9957   FORI=V+1TO10:VS(I)=0:NEXT
	defb 011h,03ah,083h,000h	;9967
; Ya
	defw 09971h,2560	;996b   2560
	defb 08eh,000h	;996f   RETURN

menu_de_cosas:
; Cuantas hay; diez como mucho
	defw 0999ch,2570	;9971   2570
	defb 04fh,0efh,0ffh,092h,028h,050h,052h,024h,029h,03ah,082h,049h,0efh,012h,0d9h,00fh	;9975   O=LEN(PR$):FORI=1TO10:OS(I)=0:NEXT:IFO>10THENO=10
	defb 00ah,03ah,04fh,053h,028h,049h,029h,0efh,011h,03ah,083h,03ah,08bh,04fh,0eeh,00fh	;9985
	defb 00ah,0dah,04fh,0efh,00fh,00ah,000h	;9995
; De cada letra, que cosa es
	defw 099c2h,2580	;999c   2580
	defb 082h,049h,0efh,012h,0d9h,04fh,03ah,04fh,053h,028h,049h,029h,0efh,0ffh,095h,028h	;99a0   FORI=1TOO:OS(I)=ASC(MID$(PR$,I,1))-176:NEXT
	defb 0ffh,083h,028h,050h,052h,024h,02ch,049h,02ch,012h,029h,029h,0f2h,00fh,0b0h,03ah	;99b0
	defb 083h,000h	;99c0
; Un numero y la cosa en cada linea
	defw 099d1h,2590	;99c2   2590
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;99c6   U$=USR1("`")
; Un numero y la cosa en cada linea
	defw 099dch,2600	;99d1   2600
	defb 082h,049h,0efh,012h,0d9h,04fh,000h	;99d5   FORI=1TOO
; Un numero y la cosa en cada linea
	defw 09a01h,2610	;99dc   2610
	defb 08bh,020h,04ah,0efh,011h,020h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h	;99e0   IF J=0 THENPRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 03ah,091h,023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h	;99f0
	defb 000h	;9a00
; El nombre de la cosa
	defw 09a21h,2620	;9a01   2620
	defb 0c3h,028h,00fh,0a0h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;9a05   PRESET(160,I*8):PRINT#1,":";O$(OS(I))
	defb 022h,03bh,04fh,024h,028h,04fh,053h,028h,049h,029h,029h,000h	;9a15
; Un numero y la cosa en cada linea
	defw 09a27h,2630	;9a21   2630
	defb 083h,000h	;9a25   NEXT
; Con el mando, un asterisco en la primera
	defw 09a43h,2640	;9a27   2640
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;9a2b   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;9a3b
; SW a 0: cosas
	defw 09a53h,2650	;9a43   2650
	defb 0d8h,04dh,058h,02ch,04dh,059h,03ah,053h,057h,0efh,011h,000h	;9a47   LOCATEMX,MY:SW=0
; Adonde? A quien? Que?
	defw 09a72h,2660	;9a53   2660
	defb 08bh,056h,043h,0efh,012h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0e4h,0deh,09ah	;9a57   IFVC=1THENU$=USR1("どこに? "):GOTO2700
	defb 0e6h,03fh,020h,022h,029h,03ah,089h,00eh,08ch,00ah,000h	;9a67
; Adonde? A quien? Que?
	defw 09a91h,2670	;9a72   2670
	defb 08bh,056h,043h,0efh,01ah,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0e0h,0deh,0fah	;9a76   IFVC=9THENU$=USR1("だれを? "):GOTO2700
	defb 086h,03fh,020h,022h,029h,03ah,089h,00eh,08ch,00ah,000h	;9a86
; A quien?
	defw 09ab9h,2680	;9a91   2680
	defb 08bh,028h,056h,043h,0efh,016h,029h,0f3h,028h,053h,043h,0efh,013h,029h,0dah,055h	;9a95   IF(VC=5)*(SC=2)THENU$=USR1("だれに? "):GOTO2700
	defb 024h,0efh,0ddh,012h,028h,022h,0e0h,0deh,0fah,0e6h,03fh,020h,022h,029h,03ah,089h	;9aa5
	defb 00eh,08ch,00ah,000h	;9ab5
; Adonde? A quien? Que?
	defw 09acch,2690	;9ab9   2690
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0e5h,0e6h,086h,03fh,020h,022h,029h,000h	;9abd   U$=USR1("なにを? ")

espera_respuesta:
; Olvida las teclas de antes
	defw 09ad8h,2700	;9acc   2700
	defb 055h,0efh,0ddh,014h,028h,011h,029h,000h	;9ad0   U=USR3(0)
; Nada elegido todavia
	defw 09af0h,2710	;9ad8   2710
	defb 046h,0efh,011h,03ah,043h,0efh,011h,03ah,08dh,00eh,0aah,00ah,03ah,08bh,046h,0f1h	;9adc   F=0:C=0:GOSUB2730:IFF+CTHENRETURN
	defb 043h,0dah,08eh,000h	;9aec
; Hasta que haya algo elegido, o se arrepienta
	defw 09af9h,2720	;9af0   2720
	defb 089h,00eh,096h,00ah,000h	;9af4   GOTO2710

mira_teclado_y_mando:
; Con J se pasa al mando
	defw 09b0ch,2730	;9af9   2730
	defb 08bh,028h,053h,057h,0f0h,0eeh,013h,029h,0f3h,04ah,0dah,00eh,072h,00bh,000h	;9afd   IF(SW<>2)*JTHEN2930
; Mira el teclado
	defw 09b15h,2740	;9b0c   2740
	defb 054h,04dh,0efh,011h,000h	;9b10   TM=0
; Mira el teclado
	defw 09b29h,2750	;9b15   2750
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,022h,0dah,00eh,02ch,00bh,000h	;9b19   I$=INKEY$:IFI$=""THEN2860
; J: a partir de ahora, con el mando
	defw 09b4fh,2760	;9b29   2760
	defb 08bh,053h,057h,0f0h,0eeh,013h,020h,0f6h,028h,049h,024h,0efh,022h,04ah,022h,0f7h	;9b2d   IFSW<>2 AND(I$="J"OR I$="j")THENJ=1:GOTO2900
	defb 020h,049h,024h,0efh,022h,06ah,022h,029h,0dah,04ah,0efh,012h,03ah,089h,00eh,054h	;9b3d
	defb 00bh,000h	;9b4d
; C o el segundo boton: se arrepiente
	defw 09b7bh,2770	;9b4f   2770
	defb 08bh,049h,024h,0efh,022h,063h,022h,0f7h,020h,049h,024h,0efh,022h,043h,022h,0f7h	;9b53   IFI$="c"OR I$="C"OR STRIG(3)THENC=1:U$=USR1("|"):RETURN
	defb 020h,0ffh,0a3h,028h,014h,029h,0dah,043h,0efh,012h,03ah,055h,024h,0efh,0ddh,012h	;9b63
	defb 028h,022h,07ch,022h,029h,03ah,08eh,000h	;9b73
; INTRO acaba el numero de telefono
	defw 09b97h,2780	;9b7b   2780
	defb 08bh,053h,057h,0efh,013h,020h,0f6h,020h,049h,024h,0efh,0ffh,096h,028h,00fh,00dh	;9b7f   IFSW=2 AND I$=CHR$(13)THENF=1:RETURN
	defb 029h,0dah,046h,0efh,012h,03ah,08eh,000h	;9b8f
; Solo valen las cifras; el 0 es el diez
	defw 09bafh,2790	;9b97   2790
	defb 08bh,049h,024h,0f0h,022h,030h,022h,0f7h,020h,049h,024h,0eeh,022h,039h,022h,0dah	;9b9b   IFI$<"0"OR I$>"9"THEN2750
	defb 00eh,0beh,00ah,000h	;9bab
; Solo valen las cifras; el 0 es el diez
	defw 09bcbh,2800	;9baf   2800
	defb 08bh,053h,057h,0f0h,0eeh,013h,020h,0f6h,020h,049h,024h,0efh,022h,030h,022h,0dah	;9bb3   IFSW<>2 AND I$="0"THENI$="10"
	defb 049h,024h,0efh,022h,031h,030h,022h,000h	;9bc3
; Segun que menu sea
	defw 09bdbh,2810	;9bcb   2810
	defb 095h,053h,057h,089h,00eh,018h,00bh,02ch,00eh,040h,00bh,000h	;9bcf   ONSWGOTO2840,2880
; La cosa elegida, y la escribe
	defw 09bf5h,2820	;9bdb   2820
	defb 046h,0efh,04fh,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;9bdf   F=OS(VAL(I$)):IFF=0THEN2860
	defb 011h,0dah,00eh,02ch,00bh,000h	;9bef
; La cosa elegida, y la escribe
	defw 09c18h,2830	;9bf5   2830
	defb 055h,024h,0efh,0ddh,012h,028h,04fh,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;9bf9   U$=USR1(O$(F)+"|"):F=VAL(I$):GOTO2870
	defb 03ah,046h,0efh,0ffh,094h,028h,049h,024h,029h,03ah,089h,00eh,036h,00bh,000h	;9c09
; El verbo elegido, y lo escribe
	defw 09c32h,2840	;9c18   2840
	defb 046h,0efh,056h,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;9c1c   F=VS(VAL(I$)):IFF=0THEN2860
	defb 011h,0dah,00eh,02ch,00bh,000h	;9c2c
; El verbo elegido, y lo escribe
	defw 09c4ch,2850	;9c32   2850
	defb 055h,024h,0efh,0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;9c36   U$=USR1(V$(F)+"|"):GOTO2870
	defb 03ah,089h,00eh,036h,00bh,000h	;9c46
; Ocho vueltas sin nada, y sale
	defw 09c62h,2860	;9c4c   2860
	defb 054h,04dh,0efh,054h,04dh,0f1h,012h,03ah,08bh,054h,04dh,0f0h,019h,0dah,00eh,0beh	;9c50   TM=TM+1:IFTM<8THEN2750
	defb 00ah,000h	;9c60
; Ya
	defw 09c68h,2870	;9c62   2870
	defb 08eh,000h	;9c66   RETURN
; Otra cifra del telefono
	defw 09c91h,2880	;9c68   2880
	defb 054h,04eh,024h,0efh,054h,04eh,024h,0f1h,049h,024h,03ah,055h,024h,0efh,0ddh,012h	;9c6c   TN$=TN$+I$:U$=USR1(I$):IFLEN(TN$)>10THENF=1
	defb 028h,049h,024h,029h,03ah,08bh,0ffh,092h,028h,054h,04eh,024h,029h,0eeh,00fh,00ah	;9c7c
	defb 0dah,046h,0efh,012h,000h	;9c8c
; Ya
	defw 09c97h,2890	;9c91   2890
	defb 08eh,000h	;9c95   RETURN
; Otra vez con los numeros
	defw 09cb0h,2900	;9c97   2900
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;9c9b   LINE(152,0)-(159,119),1,BF
	defb 012h,02ch,042h,046h,000h	;9cab
; La barra o el boton
	defw 09cb8h,2910	;9cb0   2910
	defb 03ah,08fh,0e6h,000h	;9cb4   '
; El asterisco en el primero
	defw 09cd0h,2920	;9cb8   2920
	defb 053h,04ch,0efh,012h,03ah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h	;9cbc   SL=1:PRESET(152,8):PRINT#1,"*
	defb 02ch,022h,02ah,000h	;9ccc
; El asterisco en el primero
	defw 09cd8h,2930	;9cd0   2930
	defb 049h,0efh,011h,000h	;9cd4   I=0
; La palanca y el boton del mando 1
	defw 09cech,2940	;9cd8   2940
	defb 053h,0efh,0ffh,0a2h,028h,012h,029h,03ah,054h,0efh,0ffh,0a3h,028h,012h,029h,000h	;9cdc   S=STICK(1):T=STRIG(1)
; J: otra vez con el teclado
	defw 09d09h,2950	;9cec   2950
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,04ah,022h,0f7h,020h,049h,024h	;9cf0   I$=INKEY$:IFI$="J"OR I$="j"THEN3170
	defb 0efh,022h,06ah,022h,0dah,00eh,062h,00ch,000h	;9d00
; Con el mando, C o el segundo boton: se arrepiente
	defw 09d37h,2960	;9d09   2960
	defb 08bh,020h,053h,057h,0efh,011h,020h,0f6h,028h,028h,049h,024h,0efh,022h,043h,022h	;9d0d   IF SW=0 AND((I$="C" OR I$="c")OR STRIG(3))THEN C=1:RETURN
	defb 020h,0f7h,020h,049h,024h,0efh,022h,063h,022h,029h,0f7h,020h,0ffh,0a3h,028h,014h	;9d1d
	defb 029h,029h,0dah,020h,043h,0efh,012h,03ah,08eh,000h	;9d2d
; Nada, o solo la palanca
	defw 09d46h,2970	;9d37   2970
	defb 08bh,053h,0f1h,054h,0efh,011h,0dah,00eh,04eh,00ch,000h	;9d3b   IFS+T=0THEN3150
; Nada, o solo la palanca
	defw 09d53h,2980	;9d46   2980
	defb 08bh,054h,0efh,011h,0dah,00eh,0c2h,00bh,000h	;9d4a   IFT=0THEN3010
; El boton: el que tiene el asterisco
	defw 09d77h,2990	;9d53   2990
	defb 08bh,053h,057h,0dah,046h,0efh,056h,053h,028h,053h,04ch,029h,03ah,055h,024h,0efh	;9d57   IFSWTHENF=VS(SL):U$=USR1(V$(F)+"|"):RETURN
	defb 0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,08eh,000h	;9d67
; La cosa que tiene el asterisco
	defw 09da5h,3000	;9d77   3000
	defb 046h,0efh,04fh,053h,028h,053h,04ch,029h,03ah,055h,024h,0efh,0ddh,012h,028h,04fh	;9d7b   F=OS(SL):U$=USR1(O$(F)+"|"):F=SL:I$=STR$(F):RETURN
	defb 024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,046h,0efh,053h,04ch,03ah,049h	;9d8b
	defb 024h,0efh,0ffh,093h,028h,046h,029h,03ah,08eh,000h	;9d9b
; La barra o el boton
	defw 09dadh,3010	;9da5   3010
	defb 03ah,08fh,0e6h,000h	;9da9   '
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09dbbh,3020	;9dad   3020
	defb 08bh,053h,0f0h,0eeh,012h,0dah,00eh,008h,00ch,000h	;9db1   IFS<>1THEN3080
; Hacia abajo, lo mismo
	defw 09dd4h,3030	;9dbb   3030
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;9dbf   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;9dcf
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 09de0h,3040	;9dd4   3040
	defb 053h,04ch,0efh,053h,04ch,0f2h,012h,000h	;9dd8   SL=SL-1
; Del primero, al ultimo
	defw 09df4h,3050	;9de0   3050
	defb 08bh,028h,053h,04ch,0f0h,012h,029h,0f3h,053h,057h,0dah,053h,04ch,0efh,056h,000h	;9de4   IF(SL<1)*SWTHENSL=V
; Del primero, al ultimo
	defw 09e0ch,3060	;9df4   3060
	defb 08bh,028h,053h,04ch,0f0h,012h,029h,0f3h,028h,053h,057h,0efh,011h,029h,0dah,053h	;9df8   IF(SL<1)*(SW=0)THENSL=O
	defb 04ch,0efh,04fh,000h	;9e08
; Hacia abajo, lo mismo
	defw 09e26h,3070	;9e0c   3070
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;9e10   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;9e20
; Hacia abajo, lo mismo
	defw 09e34h,3080	;9e26   3080
	defb 08bh,053h,0f0h,0eeh,016h,0dah,00eh,044h,00ch,000h	;9e2a   IFS<>5THEN3140
; Hacia abajo, lo mismo
	defw 09e4dh,3090	;9e34   3090
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;9e38   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;9e48
; Hacia abajo, lo mismo
	defw 09e59h,3100	;9e4d   3100
	defb 053h,04ch,0efh,053h,04ch,0f1h,012h,000h	;9e51   SL=SL+1
; Del ultimo, al primero
	defw 09e6dh,3110	;9e59   3110
	defb 08bh,028h,053h,04ch,0eeh,056h,029h,0f3h,053h,057h,0dah,053h,04ch,0efh,012h,000h	;9e5d   IF(SL>V)*SWTHENSL=1
; Del ultimo, al primero
	defw 09e85h,3120	;9e6d   3120
	defb 08bh,028h,053h,04ch,0eeh,04fh,029h,0f3h,028h,053h,057h,0efh,011h,029h,0dah,053h	;9e71   IF(SL>O)*(SW=0)THENSL=1
	defb 04ch,0efh,012h,000h	;9e81
; Hacia abajo, lo mismo
	defw 09e9fh,3130	;9e85   3130
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;9e89   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;9e99
; Recupera el sitio de la pantalla
	defw 09eaah,3140	;9e9f   3140
	defb 0d8h,04dh,058h,02ch,04dh,059h,000h	;9ea3   LOCATEMX,MY
; Cinco vueltas, y sale
	defw 09ebdh,3150	;9eaa   3150
	defb 049h,0efh,049h,0f1h,012h,03ah,08bh,049h,0f0h,016h,0dah,00eh,07ch,00bh,000h	;9eae   I=I+1:IFI<5THEN2940
; Ya
	defw 09ec3h,3160	;9ebd   3160
	defb 08eh,000h	;9ec1   RETURN
; La barra o el boton
	defw 09ecbh,3170	;9ec3   3170
	defb 03ah,08fh,0e6h,000h	;9ec7   '
; Otra vez con los numeros
	defw 09ee4h,3180	;9ecb   3180
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;9ecf   LINE(152,0)-(159,119),1,BF
	defb 012h,02ch,042h,046h,000h	;9edf
; Otra vez con los numeros
	defw 09efbh,3190	;9ee4   3190
	defb 058h,0efh,04fh,03ah,08bh,020h,053h,057h,020h,0dah,058h,0efh,056h,03ah,089h,00eh	;9ee8   X=O:IF SW THENX=V:GOTO3200
	defb 080h,00ch,000h	;9ef8
; Otra vez con los numeros
	defw 09f06h,3200	;9efb   3200
	defb 082h,049h,0efh,012h,0d9h,058h,000h	;9eff   FORI=1TOX
; Otra vez con los numeros
	defw 09f24h,3210	;9f06   3210
	defb 0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,0ffh,082h	;9f0a   PRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;9f1a
; Otra vez con los numeros
	defw 09f3ah,3220	;9f24   3220
	defb 083h,03ah,04ah,0efh,011h,03ah,0d8h,04dh,058h,02ch,04dh,059h,03ah,089h,00eh,0aah	;9f28   NEXT:J=0:LOCATEMX,MY:GOTO2730
	defb 00ah,000h	;9f38

espera_el_boton:
; El letrero de apretar la barra
	defw 09f55h,3230	;9f3a   3230
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,05bh,050h,055h,053h,048h,020h,053h,050h	;9f3e   U$=USR1("|[PUSH SPACE]")
	defb 041h,043h,045h,05dh,022h,029h,000h	;9f4e

boton_sin_letrero:
; La barra o el boton
	defw 09f70h,3240	;9f55   3240
	defb 053h,0efh,0ffh,0a3h,028h,011h,029h,0f1h,0ffh,0a3h,028h,012h,029h,03ah,08bh,053h	;9f59   S=STRIG(0)+STRIG(1):IFS=0THEN3240
	defb 0efh,011h,0dah,00eh,0a8h,00ch,000h	;9f69
; La barra o el boton
	defw 09f81h,3250	;9f70   3250
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08eh,000h	;9f74   U$=USR1("|"):RETURN
; Los catorce sitios
	defw 09fadh,3260	;9f81   3260
	defb 084h,098h,09ch,0fbh,02ch,095h,095h,096h,0fch,0e1h,08eh,093h,02ch,091h,0eah,0deh	;9f85   DATAくしろ,おおかわちょう,あばしり,きたはま,きたはまの はまべ,しんじ
	defb 09ch,0f8h,02ch,097h,0e0h,0eah,0efh,02ch,097h,0e0h,0eah,0efh,0e9h,020h,0eah,0efh	;9f95
	defb 0edh,0deh,02ch,09ch,0fdh,09ch,0deh,000h	;9fa5
; Los catorce sitios
	defw 09fc6h,3270	;9fad   3270
	defb 084h,091h,0eah,0deh,09ch,0f8h,09ah,093h,02ch,09bh,096h,098h,0deh,0e1h,02ch,0efh	;9fb1   DATAあばしりこう,さかぐち,ましゅうこ
	defb 09ch,08dh,093h,09ah,000h	;9fc1
; Los catorce sitios
	defw 09fe4h,3280	;9fc6   3280
	defb 084h,0f3h,0fdh,0edh,0deh,0e2h,02ch,09bh,08fh,0eeh,0dfh,0fbh,0a5h,09dh,09dh,097h	;9fca   DATAもんべつ,さっぽろ・すすきの,コロポックリ
	defb 0e9h,02ch,0bah,0dbh,0ceh,0dfh,0afh,0b8h,0d8h,000h	;9fda
; Los catorce sitios
	defw 09ff6h,3290	;9fe4   3290
	defb 084h,020h,091h,096h,0fdh,09ah,02ch,098h,08fh,09ch,08ch,0fbh,09ah,000h	;9fe8   DATA あかんこ,くっしゃろこ
; Y los nombres de las demas cosas
	defw 0a018h,3300	;9ff6   3300
	defb 084h,094h,097h,0efh,094h,02ch,0eah,096h,0deh,097h,02ch,0efh,09dh,0e0h,0deh,0e9h	;9ffa   DATAえきまえ,はがき,ますだの いえ,きっぷ,しゃしん
	defb 020h,092h,094h,02ch,097h,08fh,0ech,0dfh,02ch,09ch,08ch,09ch,0fdh,000h	;a00a
; Y los nombres de las demas cosas
	defw 0a042h,3310	;a018   3310
	defb 084h,0efh,09dh,0e0h,0deh,0e9h,020h,096h,09fh,0deh,098h,02ch,0f4h,0efh,0edh,0deh	;a01c   DATAますだの かぞく,やまべ,まえの おばさん,うしろの おばさん
	defb 02ch,0efh,094h,0e9h,020h,095h,0eah,0deh,09bh,0fdh,02ch,093h,09ch,0fbh,0e9h,020h	;a02c
	defb 095h,0eah,0deh,09bh,0fdh,000h	;a03c
; Y los nombres de las demas cosas
	defw 0a063h,3320	;a042   3320
	defb 084h,0efh,09dh,0e0h,0deh,0e9h,020h,0e1h,09ch,0deh,0fdh,02ch,0efh,09dh,0e0h,0deh	;a046   DATAますだの ちじん,ますだのしゃしん,せんたくもの
	defb 0e9h,09ch,08ch,09ch,0fdh,02ch,09eh,0fdh,0e0h,098h,0f3h,0e9h,000h	;a056
; Y los nombres de las demas cosas
	defw 0a091h,3330	;a063   3330
	defb 084h,092h,092h,09ch,0deh,0efh,020h,0f5h,097h,095h,02ch,092h,092h,09ch,0deh,0efh	;a067   DATAいいじま ゆきお,いいじまの いえ,いいじまのちじん,いいじまの こと
	defb 0e9h,020h,092h,094h,02ch,092h,092h,09ch,0deh,0efh,0e9h,0e1h,09ch,0deh,0fdh,02ch	;a077
	defb 092h,092h,09ch,0deh,0efh,0e9h,020h,09ah,0e4h,000h	;a087
; Y los nombres de las demas cosas
	defw 0a0b5h,3340	;a091   3340
	defb 084h,0e5h,0e6h,096h,0deh,091h,08fh,0e0h,096h,02ch,099h,092h,09bh,0e2h,0e3h,0e1h	;a095   DATAなにがあったか,けいさつてちょう,したい,しいん,きょうき
	defb 08eh,093h,02ch,09ch,0e0h,092h,02ch,09ch,092h,0fdh,02ch,097h,08eh,093h,097h,000h	;a0a5
; Y los nombres de las demas cosas
	defw 0a0e0h,3350	;a0b5   3350
	defb 084h,0f3h,098h,099h,0deh,097h,09ch,08ch,02ch,0eah,0fdh,0e6h,0fdh,0e9h,020h,0f2h	;a0b9   DATAもくげきしゃ,はんにんの めぼし,したいの ようふく,ひとびと,うみ
	defb 0eeh,0deh,09ch,02ch,09ch,0e0h,092h,0e9h,020h,0f6h,093h,0ech,098h,02ch,0ebh,0e4h	;a0c9
	defb 0ebh,0deh,0e4h,02ch,093h,0f0h,000h	;a0d9
; Y los nombres de las demas cosas
	defw 0a0f5h,3360	;a0e0   3360
	defb 084h,092h,092h,09ch,0deh,0efh,0e9h,09ch,08ch,09ch,0fdh,02ch,0e8h,0fdh,0fah,092h	;a0e4   DATAいいじまのしゃしん,ねんれい
	defb 000h	;a0f4
; Y los nombres de las demas cosas
	defw 0a118h,3370	;a0f5   3370
	defb 084h,0f5h,097h,095h,0e9h,020h,09ah,0e4h,02ch,0b9h,0deh,0ddh,09bh,0fdh,0e9h,020h	;a0f9   DATAゆきおの こと,ゲンさんの こと,サイフ,めいし,しらき
	defb 09ah,0e4h,02ch,0bbh,0b2h,0cch,02ch,0f2h,092h,09ch,02ch,09ch,0f7h,097h,000h	;a109
; Y los nombres de las demas cosas
	defw 0a13dh,3380	;a118   3380
	defb 084h,09ch,0f7h,097h,0e9h,020h,0e1h,09ch,0deh,0fdh,02ch,09ch,0f7h,097h,0e9h,09ch	;a11c   DATAしらきの ちじん,しらきのしゃしん,ぼうえんきょう,おんな
	defb 08ch,09ch,0fdh,02ch,0eeh,0deh,093h,094h,0fdh,097h,08eh,093h,02ch,095h,0fdh,0e5h	;a12c
	defb 000h	;a13c
; Y los nombres de las demas cosas
	defw 0a15ch,3390	;a13d   3390
	defb 084h,0e5h,0efh,094h,02ch,095h,098h,02eh,02eh,0e5h,0fdh,0e4h,096h,09bh,0fdh,02ch	;a141   DATAなまえ,おく..なんとかさん,ゲンさん,てんない
	defb 0b9h,0deh,0ddh,09bh,0fdh,02ch,0e3h,0fdh,0e5h,092h,000h	;a151
; Los diez verbos
	defw 0a18ah,3400	;a15c   3400
	defb 084h,092h,099h,02ch,09ch,0f7h,0edh,0deh,0fbh,02ch,09bh,096h,0deh,09eh,02ch,097h	;a160   DATAいけ,しらべろ,さがせ,ききこみ,きけ,とれ,みろ,みせろ,よべ,でんわ
	defb 097h,09ah,0f0h,02ch,097h,099h,02ch,0e4h,0fah,02ch,0f0h,0fbh,02ch,0f0h,09eh,0fbh	;a170
	defb 02ch,0f6h,0edh,0deh,02ch,0e3h,0deh,0fdh,0fch,000h	;a180
; Cuantos verbos, y cuales, en cada sitio
	defw 0a1a2h,3410	;a18a   3410
	defb 084h,038h,02ch,031h,02ch,032h,02ch,033h,02ch,034h,02ch,035h,02ch,037h,02ch,038h	;a18e   DATA8,1,2,3,4,5,7,8,10
	defb 02ch,031h,030h,000h	;a19e
; Cuantos verbos, y cuales, en cada sitio
	defw 0a1b3h,3420	;a1a2   3420
	defb 084h,035h,02ch,031h,02ch,032h,02ch,033h,02ch,034h,02ch,036h,000h	;a1a6   DATA5,1,2,3,4,6
; Cuantos verbos, y cuales, en cada sitio
	defw 0a1c8h,3430	;a1b3   3430
	defb 084h,037h,02ch,031h,02ch,032h,02ch,033h,02ch,034h,02ch,035h,02ch,037h,02ch,038h	;a1b7   DATA7,1,2,3,4,5,7,8
	defb 000h	;a1c7
; Cuantos verbos, y cuales, en cada sitio
	defw 0a1ddh,3440	;a1c8   3440
	defb 084h,037h,02ch,031h,02ch,032h,02ch,034h,02ch,035h,02ch,036h,02ch,037h,02ch,038h	;a1cc   DATA7,1,2,4,5,6,7,8
	defb 000h	;a1dc
; Cuantos verbos, y cuales, en cada sitio
	defw 0a1f7h,3450	;a1dd   3450
	defb 084h,039h,02ch,031h,02ch,032h,02ch,033h,02ch,034h,02ch,036h,02ch,037h,02ch,038h	;a1e1   DATA9,1,2,3,4,6,7,8,9,10
	defb 02ch,039h,02ch,031h,030h,000h	;a1f1
; Cuantos verbos, y cuales, en cada sitio
	defw 0a20ch,3460	;a1f7   3460
	defb 084h,037h,02ch,031h,02ch,032h,02ch,033h,02ch,034h,02ch,036h,02ch,038h,02ch,039h	;a1fb   DATA7,1,2,3,4,6,8,9
	defb 000h	;a20b
; Cuantos verbos, y cuales, en cada sitio
	defw 0a220h,3470	;a20c   3470
	defb 084h,036h,02ch,031h,02ch,032h,02ch,035h,02ch,037h,02ch,038h,02ch,031h,030h,000h	;a210   DATA6,1,2,5,7,8,10

al_parar:
; Lo que haria CTRL y STOP: pitar
	defw 0a228h,10000	;a220   10000
	defb 0c0h,03ah,08eh,000h	;a224   BEEP:RETURN

; No hay mas lineas
	defw 00000h	;a228

; Memoria del autor: el nombre de sus ficheros (ACT2MSX.BAS) y el principio del programa, repetido
resto_1:
	defb 008h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,084h,000h,03fh,0a2h,010h	;a22a
	defb 027h,0c0h,03ah,08eh,000h,000h,000h,002h,049h,000h,020h,000h,002h,057h,000h,0ffh	;a23a
	defb 0ddh,003h,055h,000h,00dh,05ch,09fh,002h,053h,043h,001h,000h,002h,055h,000h,000h	;a24a
	defb 0c4h,002h,041h,000h,000h,000h,002h,053h,000h,000h,000h,003h,056h,000h,024h,000h	;a25a
	defb 001h,00bh,000h,000h,000h,000h,002h,078h,0a1h,005h,07bh,0a1h,004h,081h,0a1h,004h	;a26a
	defb 086h,0a1h,002h,08bh,0a1h,002h,08eh,0a1h,002h,091h,0a1h,003h,094h,0a1h,003h,098h	;a27a
	defb 0a1h,004h,09ch,0a1h,003h,04fh,000h,0abh,000h,001h,038h,000h,000h,000h,000h,003h	;a28a
	defb 09dh,09fh,007h,0a1h,09fh,005h,0a9h,09fh,004h,0afh,09fh,00ah,0b4h,09fh,004h,0bfh	;a29a
	defb 09fh,007h,0c9h,09fh,005h,0d1h,09fh,005h,0d7h,09fh,005h,0e2h,09fh,00ah,0e8h,09fh	;a2aa
	defb 007h,0f3h,09fh,004h,001h,0a0h,006h,006h,0a0h,004h,012h,0a0h,004h,017h,0a0h,008h	;a2ba
	defb 01ch,0a0h,004h,025h,0a0h,004h,02ah,0a0h,00ah,034h,0a0h,004h,03fh,0a0h,009h,044h	;a2ca
	defb 0a0h,00ah,04eh,0a0h,00ah,05eh,0a0h,009h,069h,0a0h,006h,073h,0a0h,009h,07fh,0a0h	;a2da
	defb 009h,089h,0a0h,00ah,093h,0a0h,009h,09eh,0a0h,008h,0adh,0a0h,008h,0b6h,0a0h,003h	;a2ea
	defb 0bfh,0a0h,003h,0c3h,0a0h,004h,0c7h,0a0h,007h,0d1h,0a0h,00ah,0d9h,0a0h,009h,0e4h	;a2fa
	defb 0a0h,005h,0eeh,0a0h,002h,0f4h,0a0h,00ah,0fch,0a0h,004h,007h,0a1h,007h,011h,0a1h	;a30a
	defb 009h,019h,0a1h,003h,023h,0a1h,003h,027h,0a1h,003h,02bh,0a1h,009h,034h,0a1h,008h	;a31a
	defb 03eh,0a1h,008h,047h,0a1h,003h,050h,0a1h,003h,059h,0a1h,00ah,05dh,0a1h,005h,068h	;a32a
	defb 0a1h,004h,06eh,0a1h,002h,056h,053h,019h,000h,001h,00bh,000h,000h,000h,000h,000h	;a33a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a34a
	defb 000h,000h,002h,04fh,053h,019h,000h,001h,00bh,000h,000h,000h,000h,000h,000h,000h	;a35a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a36a
	defb 004h,0b1h,05fh,026h,060h,09ch,09fh,092h,0f3h,010h,004h,0c0h,004h,084h,002h,0bfh	;a37a
	defb 0f1h,022h,001h,000h,004h,0f3h,004h,0e5h,05fh,0b1h,05fh,026h,060h,09ch,09fh,092h	;a38a
	defb 0f3h,010h,004h,0c0h,004h,084h,002h,08bh,0f3h,090h,0deh,000h,004h,0f3h,004h,00ch	;a39a
	defb 055h,0d0h,068h,022h,053h,002h,003h,0beh,0f2h,077h,056h,05eh,056h,001h,001h,09bh	;a3aa
	defb 0deh,075h,045h,0fch,068h,0edh,0a3h,041h,0a2h,0f3h,06bh,042h,000h,024h,06bh,041h	;a3ba
	defb 0a2h,0dbh,062h,0f3h,062h,001h,046h,000h,000h,000h,04dh,053h,047h,032h,041h,043h	;a3ca
	defb 054h,032h,04dh,053h,058h,02eh,042h,041h,053h,041h,043h,054h,032h,032h,032h,0edh	;a3da
	defb 0a3h,0f6h,0a4h,000h,090h,0deh,0ffh,000h,0ffh,000h,000h,000h,0ffh,019h,080h,00ah	;a3ea
	defb 000h,03ah,08fh,0e6h,073h,061h,076h,065h,022h,061h,063h,074h,032h,06dh,073h,078h	;a3fa
	defb 02eh,062h,061h,073h,000h,02bh,080h,014h,000h,092h,00fh,064h,02ch,00ch,0ffh,0a8h	;a40a
	defb 03ah,0ach,020h,041h,0f2h,05ah,000h,05ch,080h,019h,000h,03ah,08fh,0e6h,04fh,04eh	;a41a
	defb 020h,053h,054h,04fh,050h,020h,047h,04fh,053h,055h,042h,020h,031h,030h,030h,030h	;a42a
	defb 030h,03ah,053h,054h,04fh,050h,020h,04fh,04eh,03ah,050h,04fh,04bh,045h,020h,026h	;a43a
	defb 048h,046h,042h,042h,031h,02ch,030h,000h,074h,080h,01eh,000h,082h,020h,049h,0efh	;a44a
	defb 012h,020h,0d9h,020h,00fh,00ah,03ah,0cch,020h,049h,02ch,022h,022h,03ah,083h,000h	;a45a
	defb 081h,080h,028h,000h,097h,020h,0ddh,011h,0efh,00ch,000h,0c0h,000h,08eh,080h,032h	;a46a
	defb 000h,097h,020h,0ddh,012h,0efh,00ch,003h,0c0h,000h,09bh,080h,03ch,000h,097h,020h	;a47a
	defb 0ddh,013h,0efh,00ch,006h,0c0h,000h,0b6h,080h,046h,000h,097h,020h,0ddh,014h,0efh	;a48a
	defb 00ch,056h,001h,020h,020h,03ah,08fh,0e6h,04bh,049h,04ch,04ch,020h,042h,055h,046h	;a49a
	defb 046h,000h,0c0h,080h,050h,000h,057h,0efh,00ch,0ffh,0ddh,000h,0e1h,080h,05ah,000h	;a4aa
	defb 086h,056h,024h,028h,00fh,00ah,029h,02ch,04fh,024h,028h,00fh,037h,029h,02ch,056h	;a4ba
	defb 053h,028h,00fh,00ah,029h,02ch,04fh,053h,028h,00fh,00ah,029h,000h,006h,081h,064h	;a4ca
	defb 000h,0c5h,013h,03ah,0bdh,020h,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,03ah,0b0h	;a4da
	defb 020h,022h,067h,072h,070h,03ah,022h,082h,020h,09ch,0b3h,020h,000h,000h,0ffh,000h	;a4ea
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a4fa
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a50a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a51a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a52a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a53a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a54a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a55a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a56a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a57a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a58a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a59a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a5aa
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a5ba
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a5ca
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a5da
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a5ea
	defb 0ffh,000h,0ffh,000h,0ffh,0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0b1h,05fh,0e5h	;a5fa
	defb 05fh,0e5h,05fh,0b1h,05fh,026h,060h,09ch,09fh,092h,0f3h,010h,004h,0c0h,004h,084h	;a60a
	defb 002h,0bfh,0f1h,0e5h,05fh,0b1h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,09ch,09fh,092h	;a61a
	defb 0f3h,010h,004h,0c0h,004h,084h,002h,0e5h,05fh,0b1h,05fh,026h,060h,09ch,09fh,092h	;a62a
	defb 0f3h,010h,000h,0c0h,004h,084h,002h,07dh,078h,09ch,001h,0e5h,05fh,0b1h,05fh,026h	;a63a
	defb 060h,09ch,09fh,092h,0f3h,010h,000h,0c0h,004h,084h,002h,08bh,0f3h,090h,0deh,010h	;a64a
	defb 000h,0f3h,004h,0a9h,056h,04ch,01ah,036h,01ah,05ch,0e8h,088h,088h,066h,0a6h,0ffh	;a65a
	defb 0e7h,0d6h,095h,040h,0e8h,097h,002h,097h,032h,025h,0f4h,073h,04ch,02dh,000h,091h	;a66a
	defb 048h,0aah,008h,02dh,0a2h,001h,046h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a67a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a68a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a69a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a6aa
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a6ba
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a6ca
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0edh	;a6da
	defb 0a6h,0f6h,0a7h,000h,090h,0deh,000h,000h,0ffh,000h,000h,000h,0ffh,000h,0ffh,000h	;a6ea
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a6fa
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a70a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a71a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a72a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a73a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a74a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a75a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a76a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a77a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a78a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a79a
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a7aa
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a7ba
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a7ca
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;a7da
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,0ffh,000h	;a7ea
	defb 0fch,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a7fa
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a80a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a81a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a82a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a83a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a84a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a85a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a86a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a87a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a88a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a89a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8aa
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8ba
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8ca
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8da
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8ea
	defb 000h,000h,000h,000h,000h,000h	;a8fa

; ===== LOS MENSAJES. Acaban en cero; el numero es el que usa el BASIC con USR =====
mensaje_0:
	defb 000h	;a900   vacio
; 1: ¿Es usted el policía que viene de Tokio? Soy Shunsuke Saruwatari, de la policía de Hokkaido. Gracias por venir.
mensaje_1:
	defb 0a2h,0e4h,093h,097h,08eh,093h,096h,0f7h,020h,092h,0f7h,08fh,09ch,08ch,08fh,0e0h	;a901   「とうきょうから いらっしゃった けいじさんですね? ボクは ほっかいどうけいの さるわたりシュンスケです.このたびは どーも ごくろーさまです
	defb 020h,099h,092h,09ch,0deh,09bh,0fdh,0e3h,0deh,09dh,0e8h,03fh,020h,0ceh,0deh,0b8h	;a911
	defb 0eah,020h,0eeh,08fh,096h,092h,0e4h,0deh,093h,099h,092h,0e9h,020h,09bh,0f9h,0fch	;a921
	defb 0e0h,0f8h,0bch,0adh,0ddh,0bdh,0b9h,0e3h,0deh,09dh,02eh,09ah,0e9h,0e0h,0ebh,0deh	;a931
	defb 0eah,020h,0e4h,0deh,0b0h,0f3h,020h,09ah,0deh,098h,0fbh,0b0h,09bh,0efh,0e3h,0deh	;a941
	defb 09dh,000h	;a951
; 2: Tengo el coche ahí mismo. Le llevo ahora: el jefe le está esperando.
mensaje_2:
	defb 0a2h,09fh,09ah,0e6h,020h,0b8h,0d9h,0cfh,086h,020h,095h,092h,0e3h,091h,0f9h,0e9h	;a953   「そこに クルマを おいてあるので さっそく ごあんないしましょう.ぶちょうが おまちです
	defb 0e3h,0deh,020h,09bh,08fh,09fh,098h,020h,09ah,0deh,091h,0fdh,0e5h,092h,09ch,0efh	;a963
	defb 09ch,08eh,093h,02eh,0ech,0deh,0e1h,08eh,093h,096h,0deh,020h,095h,0efh,0e1h,0e3h	;a973
	defb 0deh,09dh,000h	;a983
; 3: Yamabe: Hola, hola, gracias por venir de tan lejos. Me dicen que viene por un asesinato ocurrido en Tokio.
mensaje_3:
	defb 0f4h,0efh,0edh,0deh,0a2h,0f4h,091h,0f4h,091h,020h,0e4h,095h,092h,0e4h,09ah,0fbh	;a986   やまべ「やあやあ とおいところ わざわざごくろうさまです.なんでも とうきょうで おきた さつじんじけんを しらべに いらっしゃったとか...
	defb 020h,0fch,09bh,0deh,0fch,09bh,0deh,09ah,0deh,098h,0fbh,093h,09bh,0efh,0e3h,0deh	;a996
	defb 09dh,02eh,0e5h,0fdh,0e3h,0deh,0f3h,020h,0e4h,093h,097h,08eh,093h,0e3h,0deh,020h	;a9a6
	defb 095h,097h,0e0h,020h,09bh,0e2h,09ch,0deh,0fdh,09ch,0deh,099h,0fdh,086h,020h,09ch	;a9b6
	defb 0f7h,0edh,0deh,0e6h,020h,092h,0f7h,08fh,09ch,08ch,08fh,0e0h,0e4h,096h,02eh,02eh	;a9c6
	defb 02eh,000h	;a9d6
; 4: Yamabe: Ah, perdone. Soy Yamabe, el inspector jefe. En qué mundo vivimos... Aquí también tenemos a una gente, los Hokuryukai, que se mueve de forma rara. Aunque no creo que tenga que ver con lo suyo.
mensaje_4:
	defb 0f4h,0efh,0edh,0deh,0a2h,091h,020h,09ah,0f8h,08ch,020h,0f3h,093h,09ch,095h,098h	;a9d8   やまべ「あ こりゃ もうしおくれました.わたしは けいじぶちょうの やまべ です.それにしても ぶっそうな よのなかに なりましたなぁ.こちらでも ほくりゅうかい という れんちゅうが みょうな うごきを みせてまして..まあ そちらの じけんとは かんけいないと おもいますがね
	defb 0fah,0efh,09ch,0e0h,02eh,0fch,0e0h,09ch,0eah,020h,099h,092h,09ch,0deh,0ech,0deh	;a9e8
	defb 0e1h,08eh,093h,0e9h,020h,0f4h,0efh,0edh,0deh,020h,0e3h,0deh,09dh,02eh,09fh,0fah	;a9f8
	defb 0e6h,09ch,0e3h,0f3h,020h,0ech,0deh,08fh,09fh,093h,0e5h,020h,0f6h,0e9h,0e5h,096h	;aa08
	defb 0e6h,020h,0e5h,0f8h,0efh,09ch,0e0h,0e5h,087h,02eh,09ah,0e1h,0f7h,0e3h,0deh,0f3h	;aa18
	defb 020h,0eeh,098h,0f8h,08dh,093h,096h,092h,020h,0e4h,092h,093h,020h,0fah,0fdh,0e1h	;aa28
	defb 08dh,093h,096h,0deh,020h,0f0h,08eh,093h,0e5h,020h,093h,09ah,0deh,097h,086h,020h	;aa38
	defb 0f0h,09eh,0e3h,0efh,09ch,0e3h,02eh,02eh,0efh,091h,020h,09fh,0e1h,0f7h,0e9h,020h	;aa48
	defb 09ch,0deh,099h,0fdh,0e4h,0eah,020h,096h,0fdh,099h,092h,0e5h,092h,0e4h,020h,095h	;aa58
	defb 0f3h,092h,0efh,09dh,096h,0deh,0e8h,000h	;aa68
; 5: Yamabe: Shunsuke Saruwatari, ya se conocen. En Hokkaido será su ayudante. Hágale trabajar sin miedo.
mensaje_5:
	defb 0f4h,0efh,0edh,0deh,0a2h,09bh,0f9h,0fch,0e0h,0f8h,0bch,0adh,0ddh,0bdh,0b9h,098h	;aa70   やまべ「さるわたりシュンスケくん.もう ごぞんじでしたね.どうないでは かれが あいてやく を つとめますから どんどん こきつかってやって ください
	defb 0fdh,02eh,0f3h,093h,020h,09ah,0deh,09fh,0deh,0fdh,09ch,0deh,0e3h,0deh,09ch,0e0h	;aa80
	defb 0e8h,02eh,0e4h,0deh,093h,0e5h,092h,0e3h,0deh,0eah,020h,096h,0fah,096h,0deh,020h	;aa90
	defb 091h,092h,0e3h,0f4h,098h,020h,086h,020h,0e2h,0e4h,0f2h,0efh,09dh,096h,0f7h,020h	;aaa0
	defb 0e4h,0deh,0fdh,0e4h,0deh,0fdh,020h,09ah,097h,0e2h,096h,08fh,0e3h,0f4h,08fh,0e3h	;aab0
	defb 020h,098h,0e0h,0deh,09bh,092h,000h	;aac0
; 6: Estamos ante la estación de Kushiro. ¿Por dónde empezamos? Usted manda.
mensaje_6:
	defb 0a2h,098h,09ch,0fbh,094h,097h,0efh,094h,0e3h,0deh,09dh,02eh,0e4h,0deh,093h,0f5h	;aac7   「くしろえきまえです.どうゆうふうに そうさを はじめますか? どーか めいれいしてください
	defb 093h,0ech,093h,0e6h,020h,09fh,093h,09bh,086h,020h,0eah,09ch,0deh,0f2h,0efh,09dh	;aad7
	defb 096h,03fh,020h,0e4h,0deh,0b0h,096h,020h,0f2h,092h,0fah,092h,09ch,0e3h,098h,0e0h	;aae7
	defb 0deh,09bh,092h,000h	;aaf7
; 7: No parece que haya nada raro...
mensaje_7:
	defb 0a2h,0e4h,098h,0e6h,020h,096h,0fch,08fh,0e0h,0e4h,09ah,0fbh,0eah,020h,0e5h,092h	;aafb   「とくに かわったところは ないようですけど..
	defb 0f6h,093h,0e3h,0deh,09dh,099h,0e4h,0deh,02eh,02eh,000h	;ab0b
; 8: Es la postal para la víctima. Pone: Okawacho, Bunkichi Masuda.
mensaje_8:
	defb 0a2h,096h,0deh,092h,09ch,08ch,091h,0e3h,0e9h,020h,0eah,096h,0deh,097h,0e3h,0deh	;ab16   「がいしゃあての はがきですね.おおかわちょう ますだぶんきち となってます
	defb 09dh,0e8h,02eh,095h,095h,096h,0fch,0e1h,08eh,093h,020h,0efh,09dh,0e0h,0deh,0ech	;ab26
	defb 0deh,0fdh,097h,0e1h,020h,0e4h,0e5h,08fh,0e3h,0efh,09dh,000h	;ab36
; 9: No hay que buscar mucho: Okawacho está al lado de la estación de Kushiro.
mensaje_9:
	defb 0a2h,09bh,096h,0deh,09dh,0efh,0e3h,0deh,0f3h,0e5h,098h,020h,095h,095h,096h,0fch	;ab42   「さがすまでもなく おおかわちょう なら くしろえきの すぐそばですが
	defb 0e1h,08eh,093h,020h,0e5h,0f7h,020h,098h,09ch,0fbh,094h,097h,0e9h,020h,09dh,098h	;ab52
	defb 0deh,09fh,0eah,0deh,0e3h,0deh,09dh,096h,0deh,000h	;ab62
; 10: Entonces habrá que ir primero a casa de Masuda.
mensaje_10:
	defb 0a2h,09fh,0fah,0e5h,0f7h,020h,0efh,09dh,0deh,020h,0efh,09dh,0e0h,0deh,0e9h,020h	;ab6c   「それなら まず ますだの じっかに  いってみませんと..
	defb 09ch,0deh,08fh,096h,0e6h,020h,020h,092h,08fh,0e3h,0f0h,0efh,09eh,0fdh,0e4h,02eh	;ab7c
	defb 02eh,000h	;ab8c
; 11: No sé qué quiere que pregunte.
mensaje_11:
	defb 0a2h,0e5h,0e6h,086h,020h,097h,097h,09ah,0fdh,0e3h,0deh,092h,092h,0e9h,096h,020h	;ab8e   「なにを ききこんでいいのか わかりません
	defb 0fch,096h,0f8h,0efh,09eh,0fdh,000h	;ab9e
; 12: ¿A quién le pregunto?
mensaje_12:
	defb 0a2h,0e0h,0deh,0fah,0e6h,020h,097h,099h,0e4h,020h,092h,093h,0e9h,0e3h,0deh,09dh	;aba5   「だれに きけと いうのですか?
	defb 096h,03fh,000h	;abb5
; 13: Confíe en cómo conduzco. Yo le llevo adonde sea.
mensaje_13:
	defb 0a2h,0ceh,0deh,0b8h,0e9h,020h,0b8h,0d9h,0cfh,0e9h,020h,093h,0e3h,0deh,086h,020h	;abb8   「ボクの クルマの うでを しんじてください.どこへでも おともしますから..
	defb 09ch,0fdh,09ch,0deh,0e3h,098h,0e0h,0deh,09bh,092h,02eh,0e4h,0deh,09ah,0edh,0e3h	;abc8
	defb 0deh,0f3h,020h,095h,0e4h,0f3h,09ch,0efh,09dh,096h,0f7h,02eh,02eh,000h	;abd8
; 14: Vale, hago la foto. Pero ¿para qué quiere una foto de esto?
mensaje_14:
	defb 0a2h,092h,0e1h,095h,020h,0e4h,08fh,0e4h,097h,0efh,09dh,099h,0e4h,0deh,020h,09ah	;abe6   「いちお とっときますけど こんなところの しゃしんを なにに つかう おつもりですか
	defb 0fdh,0e5h,0e4h,09ah,0fbh,0e9h,020h,09ch,08ch,09ch,0fdh,086h,020h,0e5h,0e6h,0e6h	;abf6
	defb 020h,0e2h,096h,093h,020h,095h,0e2h,0f3h,0f8h,0e3h,0deh,09dh,096h,000h	;ac06
; 15: No sé qué quiere enseñar, pero ahora no hay a quién.
mensaje_15:
	defb 0a2h,0e5h,0e6h,086h,020h,0f0h,09eh,0f9h,0e9h,096h,020h,09ch,0f8h,0efh,09eh,0fdh	;ac14   「なにを みせるのか しりませんけど いまは みせるべき あいてが いません
	defb 099h,0e4h,0deh,020h,092h,0efh,0eah,020h,0f0h,09eh,0f9h,0edh,0deh,097h,020h,091h	;ac24
	defb 092h,0e3h,096h,0deh,020h,092h,0efh,09eh,0fdh,000h	;ac34
; 16: Más rápido será ir nosotros a Okawacho que hacer venir a nadie.
mensaje_16:
	defb 0a2h,0f6h,0ech,0deh,0f6h,0f8h,020h,095h,095h,096h,0fch,0e1h,08eh,093h,0e6h,020h	;ac3e   「よぶより おおかわちょうに いったほうが はやいと おもいます.
	defb 092h,08fh,0e0h,0eeh,093h,096h,0deh,020h,0eah,0f4h,092h,0e4h,020h,095h,0f3h,092h	;ac4e
	defb 0efh,09dh,02eh,000h	;ac5e
; 17: ¿Llamar al jefe? ¿Para qué? Ya sé que yo soy poca cosa, pero tenga paciencia conmigo.
mensaje_17:
	defb 0a2h,0ech,0deh,0e1h,08eh,093h,086h,020h,0f6h,0fdh,0e3h,0deh,020h,0e4h,0deh,093h	;ac62   「ぶちょうを よんで どうするきですか? ボク が あいてでは ふまんかも しれませんが どうか がまんして ください
	defb 09dh,0f9h,097h,0e3h,0deh,09dh,096h,03fh,020h,0ceh,0deh,0b8h,020h,096h,0deh,020h	;ac72
	defb 091h,092h,0e3h,0e3h,0deh,0eah,020h,0ech,0efh,0fdh,096h,0f3h,020h,09ch,0fah,0efh	;ac82
	defb 09eh,0fdh,096h,0deh,020h,0e4h,0deh,093h,096h,020h,096h,0deh,0efh,0fdh,09ch,0e3h	;ac92
	defb 020h,098h,0e0h,0deh,09bh,092h,000h	;aca2
; 18: Parece un ama de casa que vuelve de la compra con el niño a la espalda.
mensaje_18:
	defb 0a2h,09ah,0e4h,0deh,0f3h,086h,020h,09eh,095h,08fh,0e0h,020h,096h,092h,0f3h,0e9h	;aca9   「こどもを せおった かいものがえりの しゅふの ようです
	defb 096h,0deh,094h,0f8h,0e9h,020h,09ch,08dh,0ech,0e9h,020h,0f6h,093h,0e3h,0deh,09dh	;acb9
	defb 000h	;acc9
; 19: Está lavando la ropa. Se la ve cansada.
mensaje_19:
	defb 0a2h,09eh,0fdh,0e0h,098h,086h,020h,09ch,0e3h,092h,0efh,09dh,02eh,096h,0e5h,0f8h	;acca   「せんたくを しています.かなり つかれた ようすです
	defb 020h,0e2h,096h,0fah,0e0h,020h,0f6h,093h,09dh,0e3h,0deh,09dh,000h	;acda
mensaje_20:
	defb 023h,008h,000h	;ace7   el mismo que el 8
; 21: Debe de ser por aquí. Vamos a preguntarle a alguien.
mensaje_21:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,09fh	;acea   「このあたりのようですが そこの ひとに きいてみましょう
	defb 09ah,0e9h,020h,0ebh,0e4h,0e6h,020h,097h,092h,0e3h,0f0h,0efh,09ch,08eh,093h,000h	;acfa
; 22: ¿Y si les enseña la foto y pregunta?
mensaje_22:
	defb 0a2h,09ch,08ch,09ch,0fdh,086h,0f0h,09eh,0e3h,020h,097h,092h,0e3h,0f0h,0e0h,0f7h	;ad0a   「しゃしんをみせて きいてみたら どうでしょう
	defb 020h,0e4h,0deh,093h,0e3h,0deh,09ch,08eh,093h,000h	;ad1a
; 23: Es aquí...
mensaje_23:
	defb 0a2h,09ah,09ah,0e3h,0deh,09dh,099h,0e4h,0deh,02eh,02eh,000h	;ad24   「ここですけど..
; 24: Vecina: ¿La señora Masuda? Es esa que está ahí lavando.
mensaje_24:
	defb 095h,0eah,0deh,09bh,0fdh,0a2h,091h,091h,020h,0efh,09dh,0e0h,0deh,09bh,0fdh,0e5h	;ad30   おばさん「ああ ますださんなら そこで せんたくしてる ひとが そうですよ
	defb 0f7h,020h,09fh,09ah,0e3h,0deh,020h,09eh,0fdh,0e0h,098h,09ch,0e3h,0f9h,020h,0ebh	;ad40
	defb 0e4h,096h,0deh,020h,09fh,093h,0e3h,0deh,09dh,0f6h,000h	;ad50
; 25: Vecina: Me sabe mal decirlo, pero su marido era un vivalavirgen.
mensaje_25:
	defb 095h,0eah,0deh,09bh,0fdh,0a2h,0efh,09dh,0e0h,0deh,09bh,0fdh,0e6h,0eah,020h,0fch	;ad5b   おばさん「ますださんには わるいんですけど ごしゅじん かなり いーかげんなひとでしたよ
	defb 0f9h,092h,0fdh,0e3h,0deh,09dh,099h,0e4h,0deh,020h,09ah,0deh,09ch,08dh,09ch,0deh	;ad6b
	defb 0fdh,020h,096h,0e5h,0f8h,020h,092h,0b0h,096h,099h,0deh,0fdh,0e5h,0ebh,0e4h,0e3h	;ad7b
	defb 0deh,09ch,0e0h,0f6h,000h	;ad8b
mensaje_26:
	defb 023h,018h,000h	;ad90   el mismo que el 24
; 27: @: Sí, mi marido está en Tokio. ¿Por qué lo pregunta?
mensaje_27:
	defb 040h,0a2h,0eah,092h,020h,093h,0e1h,0e9h,020h,0ebh,0e4h,0e5h,0f7h,020h,0e4h,093h	;ad93   @「はい うちの ひとなら とうきょう に いってますけど それがなにか..?
	defb 097h,08eh,093h,020h,0e6h,020h,092h,08fh,0e3h,0efh,09dh,099h,0e4h,0deh,020h,09fh	;ada3
	defb 0fah,096h,0deh,0e5h,0e6h,096h,02eh,02eh,03fh,000h	;adb3
; 28: @: Si no era hombre de tener enemigos... Hace poco hasta le dieron 500.000 yenes, de alguien a quien ayudó hace años. ¿Quién? Creo que Yukio Iijima, de Kitahama.
mensaje_28:
	defb 040h,0a2h,0ebh,0e4h,0e6h,020h,093h,0f7h,0f0h,086h,020h,096h,093h,0f6h,093h,0e5h	;adbd   @「ひとに うらみを かうようなひとじゃ なかったのに..このまえも うちのひとに むかし せわになったという ひとから 50まんえんも いただいたりして..え? そのひとですか? たしか きたはまの いいじまゆきお さんとか..
	defb 0ebh,0e4h,09ch,0deh,08ch,020h,0e5h,096h,08fh,0e0h,0e9h,0e6h,02eh,02eh,09ah,0e9h	;adcd
	defb 0efh,094h,0f3h,020h,093h,0e1h,0e9h,0ebh,0e4h,0e6h,020h,0f1h,096h,09ch,020h,09eh	;addd
	defb 0fch,0e6h,0e5h,08fh,0e0h,0e4h,092h,093h,020h,0ebh,0e4h,096h,0f7h,020h,035h,030h	;aded
	defb 0efh,0fdh,094h,0fdh,0f3h,020h,092h,0e0h,0e0h,0deh,092h,0e0h,0f8h,09ch,0e3h,02eh	;adfd
	defb 02eh,094h,03fh,020h,09fh,0e9h,0ebh,0e4h,0e3h,0deh,09dh,096h,03fh,020h,0e0h,09ch	;ae0d
	defb 096h,020h,097h,0e0h,0eah,0efh,0e9h,020h,092h,092h,09ch,0deh,0efh,0f5h,097h,095h	;ae1d
	defb 020h,09bh,0fdh,0e4h,096h,02eh,02eh,000h	;ae2d
; 29: Kitahama está al este de Abashiri.
mensaje_29:
	defb 0a2h,097h,0e0h,0eah,0efh,020h,0e4h,092h,094h,0eah,0deh,020h,091h,0eah,0deh,09ch	;ae35   「きたはま といえば あばしり の ひがしのほうですね
	defb 0f8h,020h,0e9h,020h,0ebh,096h,0deh,09ch,0e9h,0eeh,093h,0e3h,0deh,09dh,0e8h,000h	;ae45
; 30: @: ¿Una foto? No, por favor. ¿Para qué quiere fotografiar a una vieja como yo?
mensaje_30:
	defb 040h,0a2h,09ch,08ch,09ch,0fdh,086h,020h,0e4h,0f9h,0fdh,0e3h,0deh,09dh,096h,03fh	;ae55   @「しゃしんを とるんですか? いやですよ けいじさん こんな おばーさんをとって どうするの?
	defb 020h,092h,0f4h,0e3h,0deh,09dh,0f6h,020h,099h,092h,09ch,0deh,09bh,0fdh,020h,09ah	;ae65
	defb 0fdh,0e5h,020h,095h,0eah,0deh,0b0h,09bh,0fdh,086h,0e4h,08fh,0e3h,020h,0e4h,0deh	;ae75
	defb 093h,09dh,0f9h,0e9h,03fh,000h	;ae85
; 31: ¿Y para qué nos llevamos la ropa interior de esta señora?
mensaje_31:
	defb 0a2h,09ah,0fdh,0e5h,020h,0b5h,0cah,0deh,0bbh,0ddh,0e9h,020h,09ch,0e0h,097h,0deh	;ae8b   「こんな オバサンの したぎを とって どーするんですか?
	defb 086h,020h,0e4h,08fh,0e3h,020h,0e4h,0deh,0b0h,09dh,0f9h,0fdh,0e3h,0deh,09dh,096h	;ae9b
	defb 03fh,000h	;aeab
; 32: @: Sí, es una carta de la financiera a la que mi marido debe dinero...
mensaje_32:
	defb 040h,0a2h,0eah,092h,020h,09ah,0fah,0eah,0e0h,09ch,096h,0e6h,020h,093h,0e1h,0e9h	;aead   @「はい これはたしかに うちのひとが おかねをかりてる サラきんからの はがきですが..
	defb 0ebh,0e4h,096h,0deh,020h,095h,096h,0e8h,086h,096h,0f8h,0e3h,0f9h,020h,0bbh,0d7h	;aebd
	defb 097h,0fdh,096h,0f7h,0e9h,020h,0eah,096h,0deh,097h,0e3h,0deh,09dh,096h,0deh,02eh	;aecd
	defb 02eh,000h	;aedd
; 33: @: Sí, es mi marido... ¿Cómo? ¿Que lo han matado? N-no puede ser...
mensaje_33:
	defb 040h,0a2h,094h,094h,020h,09ah,0fah,0eah,020h,0e0h,09ch,096h,0e6h,020h,093h,0e1h	;aedf   @「ええ これは たしかに うちのひとですが..えーっ ころされたですって! そ、そんな..
	defb 0e9h,0ebh,0e4h,0e3h,0deh,09dh,096h,0deh,02eh,02eh,094h,0b0h,08fh,020h,09ah,0fbh	;aeef
	defb 09bh,0fah,0e0h,0e3h,0deh,09dh,08fh,0e3h,021h,020h,09fh,0a4h,09fh,0fdh,0e5h,02eh	;aeff
	defb 02eh,000h	;af0f
; 34: Tiene que estar por aquí.
mensaje_34:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e6h,020h,092h,0f9h,0eah,09dh,0deh,0e3h,0deh,09dh	;af11   「このあたりに いるはずです
	defb 000h	;af21
mensaje_35:
	defb 023h,011h,000h	;af22   el mismo que el 17
; 36: Es la que está aquí...
mensaje_36:
	defb 0a2h,09ah,09ah,0e6h,020h,092h,0f9h,0e9h,096h,0deh,020h,09fh,093h,0e3h,0deh,09dh	;af25   「ここに いるのが そうですが..
	defb 096h,0deh,02eh,02eh,000h	;af35
; 37: ¡Malas noticias! ¡Acaban de avisar de que ha aparecido un ahogado en Kitahama!
mensaje_37:
	defb 0a2h,0e0h,092h,0edh,0fdh,0e3h,0deh,09dh,08fh,021h,020h,092h,0efh,020h,0e4h,0deh	;af3a   「たいへんですっ! いま どうけいからの れんらくで きたはまで おとこの すいしたいが あがったそうです
	defb 093h,099h,092h,096h,0f7h,0e9h,020h,0fah,0fdh,0f7h,098h,0e3h,0deh,020h,097h,0e0h	;af4a
	defb 0eah,0efh,0e3h,0deh,020h,095h,0e4h,09ah,0e9h,020h,09dh,092h,09ch,0e0h,092h,096h	;af5a
	defb 0deh,020h,091h,096h,0deh,08fh,0e0h,09fh,093h,0e3h,0deh,09dh,000h	;af6a
; 38: ¡Malas noticias! ¡Otro ahogado, esta vez en el puerto de Abashiri!
mensaje_38:
	defb 0a2h,0e0h,092h,0edh,0fdh,0e3h,0deh,09dh,021h,021h,020h,0e5h,0fdh,0e4h,020h,091h	;af77   「たいへんです!! なんと あばしりこうに またも すいしたいが あがったとのことです
	defb 0eah,0deh,09ch,0f8h,09ah,093h,0e6h,020h,0efh,0e0h,0f3h,020h,09dh,092h,09ch,0e0h	;af87
	defb 092h,096h,0deh,020h,091h,096h,0deh,08fh,0e0h,0e4h,0e9h,09ah,0e4h,0e3h,0deh,09dh	;af97
	defb 000h	;afa7
; 39: Parece que Iijima es muy conocido por aquí.
mensaje_39:
	defb 0a2h,092h,092h,09ch,0deh,0efh,0eah,020h,09ah,0e9h,091h,0e0h,0f8h,0e3h,0deh,0eah	;afa8   「いいじまは このあたりでは ちょめいじんのようです
	defb 020h,0e1h,08eh,0f2h,092h,09ch,0deh,0fdh,0e9h,0f6h,093h,0e3h,0deh,09dh,000h	;afb8
; 40: No hay nada especial. Solo que es un sitio muy solitario.
mensaje_40:
	defb 0a2h,0e4h,098h,0e6h,020h,096h,0fch,08fh,0e0h,0e4h,09ah,0fbh,0eah,020h,091h,0f8h	;afc7   「とくに かわったところは ありません.ただ とても さびしい ところです
	defb 0efh,09eh,0fdh,02eh,0e0h,0e0h,0deh,020h,0e4h,0e3h,0f3h,020h,09bh,0ebh,0deh,09ch	;afd7
	defb 092h,020h,0e4h,09ah,0fbh,0e3h,0deh,09dh,000h	;afe7
; 41: Delante de la estación no está.
mensaje_41:
	defb 0a2h,094h,097h,0efh,094h,0e6h,0eah,020h,0e5h,092h,0f6h,093h,0e3h,0deh,09dh,000h	;aff0   「えきまえには ないようです
; 42: Qué raro, casi no hay gente. ¿Se habrá ido todo el pueblo a alguna parte?
mensaje_42:
	defb 0a2h,0ech,09ch,097h,0deh,0e5h,09ah,0e4h,0e6h,020h,0ebh,0e4h,096h,0deh,020h,091h	;b000   「ふしぎなことに ひとが あまり いません. まちじゅうで どこかに いったんでしょうか
	defb 0efh,0f8h,020h,092h,0efh,09eh,0fdh,02eh,020h,0efh,0e1h,09ch,0deh,08dh,093h,0e3h	;b010
	defb 0deh,020h,0e4h,0deh,09ah,096h,0e6h,020h,092h,08fh,0e0h,0fdh,0e3h,0deh,09ch,08eh	;b020
	defb 093h,096h,000h	;b030
; 43: -: ¿Iijima? Entonces, ¿también ustedes se han enterado de que lo han matado?
mensaje_43:
	defb 02dh,0a2h,094h,08fh,020h,092h,092h,09ch,0deh,0efh,09bh,0fdh,03fh,020h,09ch,0deh	;b033   -「えっ いいじまさん? じゃあ あんたらも いいじまさんが ころされたと ききなすって?
	defb 08ch,091h,020h,091h,0fdh,0e0h,0f7h,0f3h,020h,092h,092h,09ch,0deh,0efh,09bh,0fdh	;b043
	defb 096h,0deh,020h,09ah,0fbh,09bh,0fah,0e0h,0e4h,020h,097h,097h,0e5h,09dh,08fh,0e3h	;b053
	defb 03fh,000h	;b063
; 44: -: ¿Qué dice? Esta mañana ha aparecido el viejo Iijima muerto en la playa. Hay un revuelo... Todo el mundo está allí.
mensaje_44:
	defb 02dh,0a2h,0e5h,0e6h,020h,092h,08fh,0e3h,0fdh,0e0h,0deh,02eh,099h,09bh,020h,092h	;b065   -「なに いってんだ.けさ いいじまの じいさんの したいが はまにあがったって おーさわぎよ.みんな はまに いってるだ
	defb 092h,09ch,0deh,0efh,0e9h,020h,09ch,0deh,092h,09bh,0fdh,0e9h,020h,09ch,0e0h,092h	;b075
	defb 096h,0deh,020h,0eah,0efh,0e6h,091h,096h,0deh,08fh,0e0h,08fh,0e3h,020h,095h,0b0h	;b085
	defb 09bh,0fch,097h,0deh,0f6h,02eh,0f0h,0fdh,0e5h,020h,0eah,0efh,0e6h,020h,092h,08fh	;b095
	defb 0e3h,0f9h,0e0h,0deh,000h	;b0a5
mensaje_45:
	defb 023h,02bh,000h	;b0aa   el mismo que el 43
mensaje_46:
	defb 023h,02ch,000h	;b0ad   el mismo que el 44
; 47: No hay nada que ver... Es lo que ve.
mensaje_47:
	defb 0a2h,0e4h,098h,0e6h,020h,0f0h,0f9h,0f6h,093h,0e5h,0f3h,0e9h,0eah,020h,0f0h,0e2h	;b0b0   「とくに みるようなものは みつかりませんが.. みての とおりです
	defb 096h,0f8h,0efh,09eh,0fdh,096h,0deh,02eh,02eh,020h,0f0h,0e3h,0e9h,020h,0e4h,095h	;b0c0
	defb 0f8h,0e3h,0deh,09dh,000h	;b0d0
; 48: Empleado: No he visto a nadie así.
mensaje_48:
	defb 094h,097h,092h,0fdh,0a2h,09fh,0fdh,0e5h,0ebh,0e4h,0eah,020h,0f0h,0e0h,09ah,0e4h	;b0d5   えきいん「そんなひとは みたことありませんねぇ
	defb 091h,0f8h,0efh,09eh,0fdh,0e8h,08ah,000h	;b0e5
; 49: Empleado: Ah, ¿son policías? ¿Vienen por lo de Iijima?
mensaje_49:
	defb 094h,097h,092h,0fdh,0a2h,095h,0f4h,020h,099h,092h,09ch,0deh,09bh,0fdh,0e3h,0deh	;b0ed   えきいん「おや けいじさんですか.やはり いいじまさんの じけんで ここに?
	defb 09dh,096h,02eh,0f4h,0eah,0f8h,020h,092h,092h,09ch,0deh,0efh,09bh,0fdh,0e9h,020h	;b0fd
	defb 09ch,0deh,099h,0fdh,0e3h,0deh,020h,09ah,09ah,0e6h,03fh,000h	;b10d
; 50: Primero habrá que averiguar dónde está.
mensaje_50:
	defb 0a2h,0e4h,0deh,09ah,0e6h,092h,0f9h,0e9h,096h,020h,0efh,09dh,0deh,020h,09bh,096h	;b119   「どこにいるのか まず さがさないと..
	defb 0deh,09bh,0e5h,092h,0e4h,02eh,02eh,000h	;b129
mensaje_51:
	defb 023h,010h,000h	;b131   el mismo que el 16
mensaje_52:
	defb 023h,011h,000h	;b134   el mismo que el 17
; 53: La policía local dice que es Yukio Iijima, sin duda.
mensaje_53:
	defb 0a2h,09ch,08eh,096h,0e2h,0e9h,020h,09ch,0f7h,0edh,0deh,0e3h,0deh,0eah,020h,092h	;b137   「しょかつの しらべでは いいじまゆきおの したいに まちがいないそうです
	defb 092h,09ch,0deh,0efh,0f5h,097h,095h,0e9h,020h,09ch,0e0h,092h,0e6h,020h,0efh,0e1h	;b147
	defb 096h,0deh,092h,0e5h,092h,09fh,093h,0e3h,0deh,09dh,000h	;b157
; 54: Tiene un golpe en la nuca. Creemos que murió de eso.
mensaje_54:
	defb 0a2h,09ah,093h,0e4h,093h,0ech,0deh,0e6h,020h,0e4h,0deh,0fdh,097h,0e3h,0deh,020h	;b162   「こうとうぶに どんきで なぐられたあとがあります.これが ちょくせつの しいんかと..
	defb 0e5h,098h,0deh,0f7h,0fah,0e0h,091h,0e4h,096h,0deh,091h,0f8h,0efh,09dh,02eh,09ah	;b172
	defb 0fah,096h,0deh,020h,0e1h,08eh,098h,09eh,0e2h,0e9h,020h,09ch,092h,0fdh,096h,0e4h	;b182
	defb 02eh,02eh,000h	;b192
; 55: Qué raro. En Tokio usaron una pistola, ¿no? Será otro asesino. ¿Será casualidad que vayan dos seguidos?
mensaje_55:
	defb 0a2h,0e3h,0deh,0f3h,020h,095h,096h,09ch,092h,0e3h,0deh,09dh,0e8h,02eh,0e4h,093h	;b195   「でも おかしいですね.とうきょうわんの じけんでは ピストルを つかってたんでしょ.ということは はんにんは べつじん..この れんぞくさつじんは たんなる ぐうぜんでしょうか...
	defb 097h,08eh,093h,0fch,0fdh,0e9h,020h,09ch,0deh,099h,0fdh,0e3h,0deh,0eah,020h,0cbh	;b1a5
	defb 0dfh,0bdh,0c4h,0d9h,086h,020h,0e2h,096h,08fh,0e3h,0e0h,0fdh,0e3h,0deh,09ch,08eh	;b1b5
	defb 02eh,0e4h,092h,093h,09ah,0e4h,0eah,020h,0eah,0fdh,0e6h,0fdh,0eah,020h,0edh,0deh	;b1c5
	defb 0e2h,09ch,0deh,0fdh,02eh,02eh,09ah,0e9h,020h,0fah,0fdh,09fh,0deh,098h,09bh,0e2h	;b1d5
	defb 09ch,0deh,0fdh,0eah,020h,0e0h,0fdh,0e5h,0f9h,020h,098h,0deh,093h,09eh,0deh,0fdh	;b1e5
	defb 0e3h,0deh,09ch,08eh,093h,096h,02eh,02eh,02eh,000h	;b1f5
; 56: Por aquí no está. Quizá lo mataron en otro sitio y lo echaron al mar.
mensaje_56:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e6h,0eah,020h,091h,0f8h,0efh,09eh,0fdh,02eh,0e4h	;b1ff   「このあたりには ありません.どこか べつの ばしょで ころして うみに なげいれたとか..
	defb 0deh,09ah,096h,020h,0edh,0deh,0e2h,0e9h,020h,0eah,0deh,09ch,08eh,0e3h,0deh,020h	;b20f
	defb 09ah,0fbh,09ch,0e3h,020h,093h,0f0h,0e6h,020h,0e5h,099h,0deh,092h,0fah,0e0h,0e4h	;b21f
	defb 096h,02eh,02eh,000h	;b22f
; 57: De momento, nadie vio nada.
mensaje_57:
	defb 0a2h,092h,0efh,0e9h,0e4h,09ah,0fbh,020h,0eah,0fdh,09ah,093h,086h,020h,0f3h,098h	;b233   「いまのところ はんこうを もくげきしたひとは みつかっていません
	defb 099h,0deh,097h,09ch,0e0h,0ebh,0e4h,0eah,020h,0f0h,0e2h,096h,08fh,0e3h,092h,0efh	;b243
	defb 09eh,0fdh,000h	;b253
; 58: No hace falta buscar: aquí casi todo el mundo conocía a Iijima.
mensaje_58:
	defb 0a2h,09bh,096h,0deh,09dh,0efh,0e3h,0deh,0f3h,0e5h,098h,020h,09ah,09ah,0e6h,092h	;b256   「さがすまでもなく ここにいる ほとんどのひとは いいじまのことを しっているみたいですね
	defb 0f9h,020h,0eeh,0e4h,0fdh,0e4h,0deh,0e9h,0ebh,0e4h,0eah,020h,092h,092h,09ch,0deh	;b266
	defb 0efh,0e9h,09ah,0e4h,086h,020h,09ch,08fh,0e3h,092h,0f9h,0f0h,0e0h,092h,0e3h,0deh	;b276
	defb 09dh,0e8h,000h	;b286
; 59: Los vecinos dicen que últimamente Iijima estaba muy nervioso.
mensaje_59:
	defb 0a2h,097h,0fdh,09ch,0deh,08eh,0e9h,0ebh,0e4h,0e9h,020h,0eah,0e5h,09ch,0e3h,0deh	;b289   「きんじょのひとの はなしでは いいじまは さいきん そわそわして やけに おちつかなかった ということです
	defb 0eah,020h,092h,092h,09ch,0deh,0efh,0eah,020h,09bh,092h,097h,0fdh,020h,09fh,0fch	;b299
	defb 09fh,0fch,09ch,0e3h,020h,0f4h,099h,0e6h,020h,095h,0e1h,0e2h,096h,0e5h,096h,08fh	;b2a9
	defb 0e0h,020h,0e4h,092h,093h,09ah,0e4h,0e3h,0deh,09dh,000h	;b2b9
; 60: -: Sí, Iijima tenía un hijo, Shinji. Es ese de ahí.
mensaje_60:
	defb 02dh,0a2h,094h,094h,020h,09ah,0fbh,09bh,0fah,0e0h,020h,092h,092h,09ch,0deh,0efh	;b2c4   -「ええ ころされた いいじまさんには しんじさんという むすこさんがいます.そこに いるひとが そうですよ
	defb 09bh,0fdh,0e6h,0eah,020h,09ch,0fdh,09ch,0deh,09bh,0fdh,0e4h,092h,093h,020h,0f1h	;b2d4
	defb 09dh,09ah,09bh,0fdh,096h,0deh,092h,0efh,09dh,02eh,09fh,09ah,0e6h,020h,092h,0f9h	;b2e4
	defb 0ebh,0e4h,096h,0deh,020h,09fh,093h,0e3h,0deh,09dh,0f6h,000h	;b2f4
; 61: Forense: De momento, nada... Iijima había hecho muchas canalladas en sus tiempos. Nosotros creemos que fue una venganza.
mensaje_61:
	defb 0fbh,093h,099h,092h,096h,0fdh,0a2h,09bh,087h,020h,092h,0efh,0e9h,0e4h,09ah,0fbh	;b300   ろうけいかん「さぁ いまのところは...なんせ いいじまは むかし あくどいことを かなり してたみたいだし.ワシらは うらみによる はんこうだと にらんでるんですがね
	defb 0eah,02eh,02eh,02eh,0e5h,0fdh,09eh,020h,092h,092h,09ch,0deh,0efh,0eah,020h,0f1h	;b310
	defb 096h,09ch,020h,091h,098h,0e4h,0deh,092h,09ah,0e4h,086h,020h,096h,0e5h,0f8h,020h	;b320
	defb 09ch,0e3h,0e0h,0f0h,0e0h,092h,0e0h,0deh,09ch,02eh,0dch,0bch,0f7h,0eah,020h,093h	;b330
	defb 0f7h,0f0h,0e6h,0f6h,0f9h,020h,0eah,0fdh,09ah,093h,0e0h,0deh,0e4h,020h,0e6h,0f7h	;b340
	defb 0fdh,0e3h,0deh,0f9h,0fdh,0e3h,0deh,09dh,096h,0deh,0e8h,000h	;b350
; 62: Forense: ¡Oiga! No es su distrito, no puede hacer eso. Los de Tokio se creen el centro del mundo, qué gente.
mensaje_62:
	defb 0fbh,093h,099h,092h,096h,0fdh,0a2h,0e5h,0e6h,09dh,0f9h,0fdh,0e3h,0deh,09dh,096h	;b35c   ろうけいかん「なにするんですか! かんかつがいのひとに そんなことをされては こまりますな.とうきょうもんは すぐ じぶんちゅうしんに ものを かんがえるから いやじゃよ
	defb 021h,020h,096h,0fdh,096h,0e2h,096h,0deh,092h,0e9h,0ebh,0e4h,0e6h,020h,09fh,0fdh	;b36c
	defb 0e5h,09ah,0e4h,086h,09bh,0fah,0e3h,0eah,020h,09ah,0efh,0f8h,0efh,09dh,0e5h,02eh	;b37c
	defb 0e4h,093h,097h,08eh,093h,0f3h,0fdh,0eah,020h,09dh,098h,0deh,020h,09ch,0deh,0ech	;b38c
	defb 0deh,0fdh,0e1h,08dh,093h,09ch,0fdh,0e6h,020h,0f3h,0e9h,086h,020h,096h,0fdh,096h	;b39c
	defb 0deh,094h,0f9h,096h,0f7h,020h,092h,0f4h,09ch,0deh,08ch,0f6h,000h	;b3ac
; 63: Mejor que la del cadáver será una foto suya en vida. Seguro que hay alguna: la pedimos.
mensaje_63:
	defb 0a2h,09ch,0e0h,092h,0e9h,020h,09ch,08ch,09ch,0fdh,0f6h,0f8h,020h,092h,097h,0e3h	;b3b9   「したいの しゃしんより いきてたときの しゃしんが あるはずですから それを もらっておきましょう
	defb 0e0h,0e4h,097h,0e9h,020h,09ch,08ch,09ch,0fdh,096h,0deh,020h,091h,0f9h,0eah,09dh	;b3c9
	defb 0deh,0e3h,0deh,09dh,096h,0f7h,020h,09fh,0fah,086h,020h,0f3h,0f7h,08fh,0e3h,095h	;b3d9
	defb 097h,0efh,09ch,08eh,093h,000h	;b3e9
; 64: No tiene la tripa hinchada. No parece que tragara agua.
mensaje_64:
	defb 0a2h,095h,0e5h,096h,096h,0deh,020h,0ech,098h,0fah,0e3h,0e5h,092h,09ch,020h,096h	;b3ef   「おなかが ふくれてないし かいすいをのんだようすは ありませんね
	defb 092h,09dh,092h,086h,0e9h,0fdh,0e0h,0deh,0f6h,093h,09dh,0eah,020h,091h,0f8h,0efh	;b3ff
	defb 09eh,0fdh,0e8h,000h	;b40f
; 65: Están todos muy alterados. Será el primer asesinato en la historia de este pueblo.
mensaje_65:
	defb 0a2h,0f0h,0fdh,0e5h,020h,096h,0e5h,0f8h,020h,09ah,093h,0ech,0fdh,09ch,0e3h,0efh	;b413   「みんな かなり こうふんしてます.こんな ちいさな まちだから さつじんじけんなんて まちはじまっていらいの ことかも しれませんね
	defb 09dh,02eh,09ah,0fdh,0e5h,020h,0e1h,092h,09bh,0e5h,020h,0efh,0e1h,0e0h,0deh,096h	;b423
	defb 0f7h,020h,09bh,0e2h,09ch,0deh,0fdh,09ch,0deh,099h,0fdh,0e5h,0fdh,0e3h,020h,0efh	;b433
	defb 0e1h,0eah,09ch,0deh,0efh,08fh,0e3h,092h,0f7h,092h,0e9h,020h,09ah,0e4h,096h,0f3h	;b443
	defb 020h,09ch,0fah,0efh,09eh,0fdh,0e8h,000h	;b453
; 66: Este mar es el de Ojotsk. El rumor de las olas suena como si quisiera decirnos algo.
mensaje_66:
	defb 0a2h,09ah,0e9h,020h,093h,0f0h,0eah,020h,0b5h,0ceh,0b0h,0c2h,0b8h,0e3h,0deh,09dh	;b45b   「この うみは オホーツクです.しおさいの ざわめき が まるで なにかを うったえているように きこえます
	defb 02eh,09ch,095h,09bh,092h,0e9h,020h,09bh,0deh,0fch,0f2h,097h,020h,096h,0deh,020h	;b46b
	defb 0efh,0f9h,0e3h,0deh,020h,0e5h,0e6h,096h,086h,020h,093h,08fh,0e0h,094h,0e3h,092h	;b47b
	defb 0f9h,0f6h,093h,0e6h,020h,097h,09ah,094h,0efh,09dh,000h	;b48b
; 67: -: No he visto nunca a ese hombre.
mensaje_67:
	defb 02dh,0a2h,09fh,0fdh,0e5h,0ebh,0e4h,0eah,020h,0f0h,0e0h,09ah,0e4h,0f3h,091h,0f8h	;b496   -「そんなひとは みたこともありません
	defb 0efh,09eh,0fdh,000h	;b4a6
; 68: -: Es Iijima, el muerto. ¿Qué pasa con la foto?
mensaje_68:
	defb 02dh,0a2h,09ah,0fbh,09bh,0fah,0e0h,020h,092h,092h,09ch,0deh,0efh,09bh,0fdh,0e3h	;b4aa   -「ころされた いいじまさんですね. このしゃしんが どうか しましたか?
	defb 0deh,09dh,0e8h,02eh,020h,09ah,0e9h,09ch,08ch,09ch,0fdh,096h,0deh,020h,0e4h,0deh	;b4ba
	defb 093h,096h,020h,09ch,0efh,09ch,0e0h,096h,03fh,000h	;b4ca
; 69: Shinji: ¡Señor policía! ¿Quién ha matado a mi padre?
mensaje_69:
	defb 09ch,0fdh,09ch,0deh,0a2h,099h,092h,09ch,0deh,09bh,0fdh,08fh,021h,020h,092h,08fh	;b4d4   しんじ「けいじさんっ! いったい だれが おやじを!!
	defb 0e0h,092h,020h,0e0h,0deh,0fah,096h,0deh,020h,095h,0f4h,09ch,0deh,086h,021h,021h	;b4e4
	defb 000h	;b4f4
; 70: Shinji: Yo tengo 42. Ah, ¿mi padre? Creo que 63 o 64.
mensaje_70:
	defb 09ch,0fdh,09ch,0deh,0a2h,0fch,0e0h,09ch,0eah,020h,034h,032h,09bh,092h,0e3h,0deh	;b4f5   しんじ「わたしは 42さいですが..え おやじですか? たぶん 63、4だったと おもいます
	defb 09dh,096h,0deh,02eh,02eh,094h,020h,095h,0f4h,09ch,0deh,0e3h,0deh,09dh,096h,03fh	;b505
	defb 020h,0e0h,0ech,0deh,0fdh,020h,036h,033h,0a4h,034h,0e0h,0deh,08fh,0e0h,0e4h,020h	;b515
	defb 095h,0f3h,092h,0efh,09dh,000h	;b525
; 71: Shinji: Creo que alguien chantajeaba a mi padre. Una vez faltaban 500.000 yenes en la cuenta y, al preguntarle, solo farfullaba. Y decía no sé qué de Monbetsu...
mensaje_71:
	defb 09ch,0fdh,09ch,0deh,0a2h,09fh,093h,092h,094h,0eah,0deh,020h,095h,0f4h,09ch,0deh	;b52b   しんじ「そういえば おやじ だれかに ゆすられてるみたいでした.いつだったか つうちょうから 50まんほどなくなっていて といつめたら モゴモゴくちごもるばかりで..あと もんべつが どーとか..
	defb 020h,0e0h,0deh,0fah,096h,0e6h,020h,0f5h,09dh,0f7h,0fah,0e3h,0f9h,0f0h,0e0h,092h	;b53b
	defb 0e3h,0deh,09ch,0e0h,02eh,092h,0e2h,0e0h,0deh,08fh,0e0h,096h,020h,0e2h,093h,0e1h	;b54b
	defb 08eh,093h,096h,0f7h,020h,035h,030h,0efh,0fdh,0eeh,0e4h,0deh,0e5h,098h,0e5h,08fh	;b55b
	defb 0e3h,092h,0e3h,020h,0e4h,092h,0e2h,0f2h,0e0h,0f7h,020h,0d3h,0bah,0deh,0d3h,0bah	;b56b
	defb 0deh,098h,0e1h,09ah,0deh,0f3h,0f9h,0eah,0deh,096h,0f8h,0e3h,0deh,02eh,02eh,091h	;b57b
	defb 0e4h,020h,0f3h,0fdh,0edh,0deh,0e2h,096h,0deh,020h,0e4h,0deh,0b0h,0e4h,096h,02eh	;b58b
	defb 02eh,000h	;b59b
; 72: Shinji: Trabaja en Susukino, en Sapporo. El sitio se llama Koropokkuri, un asador.
mensaje_72:
	defb 09ch,0fdh,09ch,0deh,0a2h,09bh,08fh,0eeh,0dfh,0fbh,0e9h,020h,09dh,09dh,097h,0e9h	;b59d   しんじ「さっぽろの すすきので はたらいてます. たしか みせの なまえが'コロポックリ'.ろばたやきやです
	defb 0e3h,0deh,020h,0eah,0e0h,0f7h,092h,0e3h,0efh,09dh,02eh,020h,0e0h,09ch,096h,020h	;b5ad
	defb 0f0h,09eh,0e9h,020h,0e5h,0efh,094h,096h,0deh,027h,0bah,0dbh,0ceh,0dfh,0afh,0b8h	;b5bd
	defb 0d8h,027h,02eh,0fbh,0eah,0deh,0e0h,0f4h,097h,0f4h,0e3h,0deh,09dh,000h	;b5cd
; 73: Shinji: Ah, es Gen. El pelo es un poco distinto, pero seguro que es Gen.
mensaje_73:
	defb 09ch,0fdh,09ch,0deh,0a2h,091h,08fh,020h,09ah,0f8h,08ch,020h,0b9h,0deh,0ddh,09bh	;b5db   しんじ「あっ こりゃ ゲンさんですよ.かみがたが ちょっと ちがいますが たぶん ゲンさんです
	defb 0fdh,0e3h,0deh,09dh,0f6h,02eh,096h,0f0h,096h,0deh,0e0h,096h,0deh,020h,0e1h,08eh	;b5eb
	defb 08fh,0e4h,020h,0e1h,096h,0deh,092h,0efh,09dh,096h,0deh,020h,0e0h,0ech,0deh,0fdh	;b5fb
	defb 020h,0b9h,0deh,0ddh,09bh,0fdh,0e3h,0deh,09dh,000h	;b60b
; 74: Shinji: Una foto de mi padre. ¿Qué pasa?
mensaje_74:
	defb 09ch,0fdh,09ch,0deh,0a2h,095h,0f4h,09ch,0deh,0e9h,020h,09ch,08ch,09ch,0fdh,0e3h	;b615   しんじ「おやじの しゃしんですね.それがなにか?
	defb 0deh,09dh,0e8h,02eh,09fh,0fah,096h,0deh,0e5h,0e6h,096h,03fh,000h	;b625
; 75: En el bolsillo interior de la chaqueta había una cartera y un tarjetero.
mensaje_75:
	defb 0a2h,0b6h,0deh,0b2h,0bch,0ach,0e9h,093h,0fch,097h,0deh,0e9h,020h,093h,0e1h,0ceh	;b632   「ガイシャのうわぎの うちポケットから さいふ と めいしいれ が でてきました
	defb 0dfh,0b9h,0afh,0c4h,096h,0f7h,020h,09bh,092h,0ech,020h,0e4h,020h,0f2h,092h,09ch	;b642
	defb 092h,0fah,020h,096h,0deh,020h,0e3h,0deh,0e3h,097h,0efh,09ch,0e0h,000h	;b652
; 76: Le apretaron el cuello con algo como una cuerda. Pero tragó agua: cuando lo echaron al mar aún estaba vivo.
mensaje_76:
	defb 0a2h,027h,0cbh,0d3h,027h,0e9h,0f6h,093h,0e5h,0f3h,0e9h,0e3h,0deh,020h,098h,0ebh	;b660   「'ヒモ'のようなもので くびをしめられた けいせきがあります.しかし みずを のんでいることから はんにんに うみに なげこまれたとき ガイシャは まだ いきていたと いえそうです
	defb 0deh,086h,09ch,0f2h,0f7h,0fah,0e0h,020h,099h,092h,09eh,097h,096h,0deh,091h,0f8h	;b670
	defb 0efh,09dh,02eh,09ch,096h,09ch,020h,0f0h,09dh,0deh,086h,020h,0e9h,0fdh,0e3h,0deh	;b680
	defb 092h,0f9h,09ah,0e4h,096h,0f7h,020h,0eah,0fdh,0e6h,0fdh,0e6h,020h,093h,0f0h,0e6h	;b690
	defb 020h,0e5h,099h,0deh,09ah,0efh,0fah,0e0h,0e4h,097h,020h,0b6h,0deh,0b2h,0bch,0ach	;b6a0
	defb 0eah,020h,0efh,0e0h,0deh,020h,092h,097h,0e3h,092h,0e0h,0e4h,020h,092h,094h,09fh	;b6b0
	defb 093h,0e3h,0deh,09dh,000h	;b6c0
; 77: Hay unos 130.000 yenes. Si dejaron el dinero, no fue un robo.
mensaje_77:
	defb 0a2h,031h,033h,0efh,0fdh,0eeh,0e4h,0deh,020h,0eah,092h,08fh,0e3h,092h,0efh,09dh	;b6c5   「13まんほど はいっています.おかねが のこってますから ものとりの せんは ありませんね
	defb 02eh,095h,096h,0e8h,096h,0deh,020h,0e9h,09ah,08fh,0e3h,0efh,09dh,096h,0f7h,020h	;b6d5
	defb 0f3h,0e9h,0e4h,0f8h,0e9h,020h,09eh,0fdh,0eah,020h,091h,0f8h,0efh,09eh,0fdh,0e8h	;b6e5
	defb 000h	;b6f5
; 78: Yukuro Shiraki, Meguro, Tokio... Ya sabemos quién es. Han avisado a su gente.
mensaje_78:
	defb 0a2h,09ch,0f7h,097h,0a5h,0f5h,093h,098h,0fbh,093h,020h,0e4h,093h,097h,08eh,093h	;b6f6   「しらき・ゆうくろう とうきょうと めぐろく..ガイシャの みもとですね.もう むこうには しらせたということですが
	defb 0e4h,020h,0f2h,098h,0deh,0fbh,098h,02eh,02eh,0b6h,0deh,0b2h,0bch,0ach,0e9h,020h	;b706
	defb 0f0h,0f3h,0e4h,0e3h,0deh,09dh,0e8h,02eh,0f3h,093h,020h,0f1h,09ah,093h,0e6h,0eah	;b716
	defb 020h,09ch,0f7h,09eh,0e0h,0e4h,092h,093h,09ah,0e4h,0e3h,0deh,09dh,096h,0deh,000h	;b726
; 79: Era el presidente de una gran cadena de supermercados.
mensaje_79:
	defb 0a2h,095h,095h,0e3h,0bdh,0b0h,0cah,0dfh,0b0h,0e9h,020h,09ch,08ch,0e1h,08eh,093h	;b736   「おおてスーパーの しゃちょうだということです
	defb 0e0h,0deh,0e4h,092h,093h,09ah,0e4h,0e3h,0deh,09dh,000h	;b746
; 80: Es el secretario de Shiraki. Ha venido corriendo desde Tokio al enterarse.
mensaje_80:
	defb 0a2h,09ch,0f7h,097h,0e9h,020h,0ebh,09ch,08eh,0e3h,0deh,09dh,02eh,09ch,08ch,0e1h	;b751   「しらきの ひしょです.しゃちょうの ふこうをしって たったいま とうきょうから かけつけてきたそうです
	defb 08eh,093h,0e9h,020h,0ech,09ah,093h,086h,09ch,08fh,0e3h,020h,0e0h,08fh,0e0h,092h	;b761
	defb 0efh,020h,0e4h,093h,097h,08eh,093h,096h,0f7h,020h,096h,099h,0e2h,099h,0e3h,097h	;b771
	defb 0e0h,09fh,093h,0e3h,0deh,09dh,000h	;b781
; 81: Jefe, el asesino tiene poca fuerza. Quizá sea una mujer.
mensaje_81:
	defb 0a2h,0ceh,0deh,0bdh,020h,0eah,0fdh,0e6h,0fdh,0eah,020h,0e1h,096h,0f7h,0e9h,0f6h	;b788   「ボス はんにんは ちからのよわい にんげん ひょっとしたら おんなかも しれませんよ
	defb 0fch,092h,020h,0e6h,0fdh,099h,0deh,0fdh,020h,0ebh,08eh,08fh,0e4h,09ch,0e0h,0f7h	;b798
	defb 020h,095h,0fdh,0e5h,096h,0f3h,020h,09ch,0fah,0efh,09eh,0fdh,0f6h,000h	;b7a8
mensaje_82:
	defb 023h,039h,000h	;b7b6   el mismo que el 57
; 83: Por aquí no lo veo.
mensaje_83:
	defb 0a2h,09ah,0e9h,0edh,0fdh,0e6h,0eah,020h,0f0h,091h,0e0h,0f8h,0efh,09eh,0fdh,000h	;b7b9   「このへんには みあたりません
; 84: No parece que tuviera conocidos en Abashiri.
mensaje_84:
	defb 0a2h,091h,0eah,0deh,09ch,0f8h,0e6h,020h,096h,0fah,0e9h,020h,09ch,0f8h,091h,092h	;b7c9   「あばしりに かれの しりあいは いないようです
	defb 0eah,020h,092h,0e5h,092h,0f6h,093h,0e3h,0deh,09dh,000h	;b7d9
; 85: No he oído nada que sirva de pista.
mensaje_85:
	defb 0a2h,0e4h,098h,0e6h,020h,0e3h,096h,0deh,096h,0f8h,0e6h,0e5h,0f9h,0f6h,093h,0e5h	;b7e4   「とくに てがかりになるような はなしは きけませんでした
	defb 020h,0eah,0e5h,09ch,0eah,020h,097h,099h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,000h	;b7f4
; 86: Pues le hago una foto a la víctima.
mensaje_86:
	defb 0a2h,0e3h,0deh,0eah,020h,0b6h,0deh,0b2h,0bch,0ach,0e9h,020h,09ch,08ch,09ch,0fdh	;b804   「では ガイシャの しゃしんを とっておきます
	defb 086h,020h,0e4h,08fh,0e3h,095h,097h,0efh,09dh,000h	;b814
; 87: Ah, espere. Viene alguien.
mensaje_87:
	defb 0a2h,091h,020h,0efh,08fh,0e3h,098h,0e0h,0deh,09bh,092h,02eh,0e0h,0deh,0fah,096h	;b81e   「あ まってください.だれか きたようです
	defb 020h,097h,0e0h,0f6h,093h,0e3h,0deh,09dh,000h	;b82e
; 88: Sakaguchi: ¡Se-señor presidente! ¡Soy Sakaguchi! ¿Me oye? ¡Señor presidente!
mensaje_88:
	defb 09bh,096h,098h,0deh,0e1h,0a2h,09ch,0a4h,09ch,08ch,0e1h,08eh,093h,021h,020h,09bh	;b837   さかぐち「し、しゃちょう! さかぐちです.わかりますかっ? しゃちょーっ!!
	defb 096h,098h,0deh,0e1h,0e3h,0deh,09dh,02eh,0fch,096h,0f8h,0efh,09dh,096h,08fh,03fh	;b847
	defb 020h,09ch,08ch,0e1h,08eh,0b0h,08fh,021h,021h,000h	;b857
mensaje_89:
	defb 023h,039h,000h	;b861   el mismo que el 57
mensaje_90:
	defb 023h,053h,000h	;b864   el mismo que el 83
; 91: Debe de ser este hombre.
mensaje_91:
	defb 0a2h,0e4h,0deh,093h,0f4h,0f7h,020h,09ah,0e9h,095h,0e4h,09ah,096h,0deh,020h,09fh	;b867   「どうやら このおとこが そうみたいですね
	defb 093h,0f0h,0e0h,092h,0e3h,0deh,09dh,0e8h,000h	;b877
; 92: ¿Le preguntamos algo?
mensaje_92:
	defb 0a2h,09ah,0e9h,095h,0e4h,09ah,0e6h,020h,0e5h,0e6h,096h,020h,097h,097h,0efh,09ch	;b880   「このおとこに なにか ききましょうか?
	defb 08eh,093h,096h,03fh,000h	;b890
; 93: Sakaguchi: Sí, dijo que se iba de viaje al lago Mashu. De Abashiri no dijo ni palabra...
mensaje_93:
	defb 09bh,096h,098h,0deh,0e1h,0a2h,094h,094h,020h,09ch,08ch,0e1h,08eh,093h,0eah,020h	;b895   さかぐち「ええ しゃちょうは ましゅうこに りょこうするって でかけていったんです.あばしりに いくなんて ひとことも いわなかったのに..
	defb 0efh,09ch,08dh,093h,09ah,0e6h,020h,0f8h,08eh,09ah,093h,09dh,0f9h,08fh,0e3h,020h	;b8a5
	defb 0e3h,0deh,096h,099h,0e3h,092h,08fh,0e0h,0fdh,0e3h,0deh,09dh,02eh,091h,0eah,0deh	;b8b5
	defb 09ch,0f8h,0e6h,020h,092h,098h,0e5h,0fdh,0e3h,020h,0ebh,0e4h,09ah,0e4h,0f3h,020h	;b8c5
	defb 092h,0fch,0e5h,096h,08fh,0e0h,0e9h,0e6h,02eh,02eh,000h	;b8d5
; 94: Sakaguchi: ¿Qué voy a hacer yo ahora sin el presidente, señor policía?
mensaje_94:
	defb 09bh,096h,098h,0deh,0e1h,0a2h,09ch,08ch,0e1h,08eh,093h,096h,0deh,020h,09ah,0fdh	;b8e0   さかぐち「しゃちょうが こんなことになるなんて わたしは いったい どうすればいいんですか けいじさん!
	defb 0e5h,09ah,0e4h,0e6h,0e5h,0f9h,0e5h,0fdh,0e3h,020h,0fch,0e0h,09ch,0eah,020h,092h	;b8f0
	defb 08fh,0e0h,092h,020h,0e4h,0deh,093h,09dh,0fah,0eah,0deh,092h,092h,0fdh,0e3h,0deh	;b900
	defb 09dh,096h,020h,099h,092h,09ch,0deh,09bh,0fdh,021h,000h	;b910
; 95: Está fuera de sí.
mensaje_95:
	defb 0a2h,096h,0e5h,0f8h,020h,0e4h,0f8h,0f0h,0e0h,0deh,09ch,0e3h,092h,0efh,09dh,000h	;b91b   「かなり とりみだしています
; 96: Sakaguchi: ¿Quién es? No he visto esa cara en mi vida.
mensaje_96:
	defb 09bh,096h,098h,0deh,0e1h,0a2h,0e0h,0deh,0fah,0e3h,0deh,09dh,096h,03fh,020h,0f0h	;b92b   さかぐち「だれですか? みたこともない かおです
	defb 0e0h,09ah,0e4h,0f3h,0e5h,092h,020h,096h,095h,0e3h,0deh,09dh,000h	;b93b
; 97: Sakaguchi: Ah, a este le vi una vez en Tokio. Un viejo conocido del presidente, creo. Iba con otro... Oku... no me acuerdo.
mensaje_97:
	defb 09bh,096h,098h,0deh,0e1h,0a2h,091h,020h,09ah,0e9h,0ebh,0e4h,0e5h,0f7h,020h,092h	;b948   さかぐち「あ このひとなら いちど とうきょうで おあいしました.なんでも しゃちょうの ふるい しりあいとか.そのときは おく..えーと わすれましたけど もうひとり いっしょでした
	defb 0e1h,0e4h,0deh,020h,0e4h,093h,097h,08eh,093h,0e3h,0deh,020h,095h,091h,092h,09ch	;b958
	defb 0efh,09ch,0e0h,02eh,0e5h,0fdh,0e3h,0deh,0f3h,020h,09ch,08ch,0e1h,08eh,093h,0e9h	;b968
	defb 020h,0ech,0f9h,092h,020h,09ch,0f8h,091h,092h,0e4h,096h,02eh,09fh,0e9h,0e4h,097h	;b978
	defb 0eah,020h,095h,098h,02eh,02eh,094h,0b0h,0e4h,020h,0fch,09dh,0fah,0efh,09ch,0e0h	;b988
	defb 099h,0e4h,0deh,020h,0f3h,093h,0ebh,0e4h,0f8h,020h,092h,08fh,09ch,08eh,0e3h,0deh	;b998
	defb 09ch,0e0h,000h	;b9a8
; 98: Sakaguchi: ¡Presidente! ¿Por qué se ha muerto? ¿Y lo de hacerme director de sucursal?
mensaje_98:
	defb 09bh,096h,098h,0deh,0e1h,0a2h,09ch,08ch,0e1h,08eh,093h,08fh,021h,020h,0e5h,0fdh	;b9ab   さかぐち「しゃちょうっ! なんで しんだんですか! わたしを してんちょうに してくれるという はなしは..
	defb 0e3h,0deh,020h,09ch,0fdh,0e0h,0deh,0fdh,0e3h,0deh,09dh,096h,021h,020h,0fch,0e0h	;b9bb
	defb 09ch,086h,020h,09ch,0e3h,0fdh,0e1h,08eh,093h,0e6h,020h,09ch,0e3h,098h,0fah,0f9h	;b9cb
	defb 0e4h,092h,093h,020h,0eah,0e5h,09ch,0eah,02eh,02eh,000h	;b9db
; 99: Un catalejo de los de 100 yenes por minuto.
mensaje_99:
	defb 0a2h,031h,030h,030h,0b4h,0ddh,0e3h,0deh,020h,031h,0ech,0dfh,0fdh,096h,0fdh,020h	;b9e6   「100エンで 1ぷんかん みられる ぼうえんきょうです
	defb 0f0h,0f7h,0fah,0f9h,020h,0eeh,0deh,093h,094h,0fdh,097h,08eh,093h,0e3h,0deh,09dh	;b9f6
	defb 000h	;ba06
; 100: No me parece una mujer sospechosa...
mensaje_100:
	defb 0a2h,0e4h,098h,0e6h,020h,091h,0f4h,09ch,092h,020h,09ch,0deh,08eh,09eh,092h,0e4h	;ba07   「とくに あやしい じょせいとは おもえませんが..
	defb 0eah,020h,095h,0f3h,094h,0efh,09eh,0fdh,096h,0deh,02eh,02eh,000h	;ba17
; 101: ¿Quiere preguntarle algo a esa chica?
mensaje_101:
	defb 0a2h,091h,0e9h,020h,09ch,0deh,08eh,09eh,092h,0e6h,020h,0e5h,0e6h,096h,020h,097h	;ba24   「あの じょせいに なにか きくのですか?
	defb 098h,0e9h,0e3h,0deh,09dh,096h,03fh,000h	;ba34
; 102: %: Makiko Nomura, pero...
mensaje_102:
	defb 025h,0a2h,0e9h,0f1h,0f7h,0efh,097h,09ah,020h,0e3h,0deh,09dh,099h,0e4h,0deh,02eh	;ba3c   %「のむらまきこ ですけど..
	defb 02eh,000h	;ba4c
; 103: %: ¿Y a usted qué le importa mi edad? ¡Déjeme en paz!
mensaje_103:
	defb 025h,0a2h,0e5h,09eh,0deh,020h,0e4h,09ch,0e5h,0fdh,0e3h,020h,097h,098h,0e9h,0e3h	;ba4e   %「なぜ としなんて きくのですか? いやがらせなら やめてください!
	defb 0deh,09dh,096h,03fh,020h,092h,0f4h,096h,0deh,0f7h,09eh,0e5h,0f7h,020h,0f4h,0f2h	;ba5e
	defb 0e3h,098h,0e0h,0deh,09bh,092h,021h,000h	;ba6e
; 104: %: 23, pero...
mensaje_104:
	defb 025h,0a2h,032h,033h,020h,0e3h,0deh,09dh,099h,0e4h,0deh,02eh,02eh,000h	;ba76   %「23 ですけど..
; 105: Señorita, ¿me permite una foto?
mensaje_105:
	defb 0a2h,095h,09ch,0deh,08eh,093h,09bh,0fdh,020h,09ch,08ch,09ch,0fdh,086h,020h,0e4h	;ba84   「おじょうさん しゃしんを とらせていただけませんか?
	defb 0f7h,09eh,0e3h,092h,0e0h,0e0h,0deh,099h,0efh,09eh,0fdh,096h,03fh,000h	;ba94
; 106: %: ¿Por qué? ¿Para qué quiere una foto mía?
mensaje_106:
	defb 025h,0a2h,0e4h,0deh,093h,09ch,0e3h,0e3h,0deh,09dh,0e9h,03fh,020h,091h,0e0h,09ch	;baa2   %「どうしてですの? あたしの しゃしんなんかとっても しかたないでしょう?
	defb 0e9h,020h,09ch,08ch,09ch,0fdh,0e5h,0fdh,096h,0e4h,08fh,0e3h,0f3h,020h,09ch,096h	;bab2
	defb 0e0h,0e5h,092h,0e3h,0deh,09ch,08eh,093h,03fh,000h	;bac2
; 107: Qué guapa es...
mensaje_107:
	defb 0a2h,0e4h,0e3h,0f3h,020h,093h,0e2h,098h,09ch,092h,020h,0ebh,0e4h,0e3h,0deh,09dh	;bacc   「とても うつくしい ひとですね
	defb 0e8h,000h	;badc
; 108: Se ve una isla pequeña. Es Kamuishu, donde dicen que vive un dios.
mensaje_108:
	defb 0a2h,0e1h,092h,09bh,0e5h,020h,09ch,0efh,096h,0deh,020h,0f0h,094h,0efh,09dh,02eh	;bade   「ちいさな しまが みえます.あれは かみがすむといわれる カムイッシュの しまです
	defb 091h,0fah,0eah,020h,096h,0f0h,096h,0deh,09dh,0f1h,0e4h,092h,0fch,0fah,0f9h,020h	;baee
	defb 0b6h,0d1h,0b2h,0afh,0bch,0adh,0e9h,020h,09ch,0efh,0e3h,0deh,09dh,000h	;bafe
; 109: %: Ah, ¿es policía? ¿Ha pasado algo aquí?
mensaje_109:
	defb 025h,0a2h,091h,0f7h,020h,099h,092h,09ch,0deh,09bh,0fdh,0e3h,0deh,09ch,0e0h,0e9h	;bb0c   %「あら けいじさんでしたの? ここでなにか じけんでも..?
	defb 03fh,020h,09ah,09ah,0e3h,0deh,0e5h,0e6h,096h,020h,09ch,0deh,099h,0fdh,0e3h,0deh	;bb1c
	defb 0f3h,02eh,02eh,03fh,000h	;bb2c
; 110: %: Lo siento, no conozco a ese hombre.
mensaje_110:
	defb 025h,0a2h,0f3h,093h,09ch,0fch,099h,091h,0f8h,0efh,09eh,0fdh,099h,0e4h,0deh,020h	;bb31   %「もうしわけありませんけど こんなひとは ぞんじません
	defb 09ah,0fdh,0e5h,0ebh,0e4h,0eah,020h,09fh,0deh,0fdh,09ch,0deh,0efh,09eh,0fdh,000h	;bb41
mensaje_111:
	defb 023h,06eh,000h	;bb51   el mismo que el 110
mensaje_112:
	defb 023h,06eh,000h	;bb54   el mismo que el 110
; 113: De momento no hay motivo para ir allí. El turismo, cuando acabemos el caso.
mensaje_113:
	defb 0a2h,092h,0efh,0e9h,0e4h,09ah,0fbh,020h,09fh,09ah,0edh,092h,098h,020h,0f8h,0f5h	;bb57   「いまのところ そこへいく りゆうが ありません.かんこうは じけんが かいけつしてからに しましょう
	defb 093h,096h,0deh,020h,091h,0f8h,0efh,09eh,0fdh,02eh,096h,0fdh,09ah,093h,0eah,020h	;bb67
	defb 09ch,0deh,099h,0fdh,096h,0deh,020h,096h,092h,099h,0e2h,09ch,0e3h,096h,0f7h,0e6h	;bb77
	defb 020h,09ch,0efh,09ch,08eh,093h,000h	;bb87
; 114: No veo nada que registrar.
mensaje_114:
	defb 0a2h,0e4h,098h,0e6h,020h,09ch,0f7h,0edh,0deh,0f9h,0f6h,093h,0e5h,0f3h,0e9h,0eah	;bb8e   「とくに しらべるようなものは みあたりませんよ
	defb 020h,0f0h,091h,0e0h,0f8h,0efh,09eh,0fdh,0f6h,000h	;bb9e
; 115: Sin ninguna pista, no sé cómo buscar.
mensaje_115:
	defb 0a2h,0e5h,0fdh,0e9h,020h,0e3h,096h,0deh,096h,0f8h,0f3h,0e5h,098h,020h,0e4h,0deh	;bba8   「なんの てがかりもなく どうやって さがしていいのか..
	defb 093h,0f4h,08fh,0e3h,020h,09bh,096h,0deh,09ch,0e3h,092h,092h,0e9h,096h,02eh,02eh	;bbb8
	defb 000h	;bbc8
mensaje_116:
	defb 023h,073h,000h	;bbc9   el mismo que el 115
mensaje_117:
	defb 023h,073h,000h	;bbcc   el mismo que el 115
; 118: Dicen que por aquí el cangrejo es barato y está muy rico.
mensaje_118:
	defb 0a2h,09ah,0e9h,0edh,0fdh,0eah,020h,0b6h,0c6h,096h,0deh,0f4h,09dh,098h,0e3h,020h	;bbcf   「このへんは カニがやすくて おいしいそうです
	defb 095h,092h,09ch,092h,09fh,093h,0e3h,0deh,09dh,000h	;bbdf
mensaje_119:
	defb 023h,007h,000h	;bbe9   el mismo que el 7
; 120: He enseñado la foto por aquí, pero nadie lo conoce.
mensaje_120:
	defb 0a2h,09ah,0e9h,091h,0e0h,0f8h,0e9h,0ebh,0e4h,0e6h,020h,09ah,0e9h,020h,09ch,08ch	;bbec   「このあたりのひとに この しゃしんを みせましたが だれも しらないようです
	defb 09ch,0fdh,086h,020h,0f0h,09eh,0efh,09ch,0e0h,096h,0deh,020h,0e0h,0deh,0fah,0f3h	;bbfc
	defb 020h,09ch,0f7h,0e5h,092h,0f6h,093h,0e3h,0deh,09dh,000h	;bc0c
mensaje_121:
	defb 023h,078h,000h	;bc17   el mismo que el 120
mensaje_122:
	defb 023h,078h,000h	;bc1a   el mismo que el 120
; 123: Si no sabemos el nombre exacto, no hay manera de buscarlo.
mensaje_123:
	defb 0a2h,0eah,08fh,097h,0f8h,09ch,0e0h,020h,0e5h,0efh,094h,096h,0deh,020h,0fch,096h	;bc1d   「はっきりした なまえが わからないと さがしようがありません
	defb 0f7h,0e5h,092h,0e4h,020h,09bh,096h,0deh,09ch,0f6h,093h,096h,0deh,091h,0f8h,0efh	;bc2d
	defb 09eh,0fdh,000h	;bc3d
; 124: Dicen que ya se ha vuelto a Tokio.
mensaje_124:
	defb 0a2h,0f3h,093h,020h,0e4h,093h,097h,08eh,093h,0e6h,020h,0f3h,0e4h,0deh,08fh,0e0h	;bc40   「もう とうきょうに もどったと いうことです
	defb 0e4h,020h,092h,093h,09ah,0e4h,0e3h,0deh,09dh,000h	;bc50
; 125: Que Masuda sea Gen... ¿Qué está pasando aquí? Ah, es ese local.
mensaje_125:
	defb 0a2h,0efh,09dh,0e0h,0deh,096h,0deh,020h,0b9h,0deh,0ddh,09bh,0fdh,0e0h,0deh,0e5h	;bc5a   「ますだが ゲンさんだなんて いったい どうなってんでしょうね? あっ あの みせです
	defb 0fdh,0e3h,020h,092h,08fh,0e0h,092h,020h,0e4h,0deh,093h,0e5h,08fh,0e3h,0fdh,0e3h	;bc6a
	defb 0deh,09ch,08eh,093h,0e8h,03fh,020h,091h,08fh,020h,091h,0e9h,020h,0f0h,09eh,0e3h	;bc7a
	defb 0deh,09dh,000h	;bc8a
; 126: Es un asador, como ve.
mensaje_126:
	defb 0a2h,0f0h,0e3h,0e9h,020h,0e4h,093h,0f8h,020h,0fbh,0eah,0deh,0e0h,0f4h,097h,0f4h	;bc8d   「みての とうり ろばたやきやです
	defb 0e3h,0deh,09dh,000h	;bc9d
; 127: ¿Y si entramos?
mensaje_127:
	defb 0a2h,0e4h,0f8h,091h,094h,09dh,0deh,020h,0f0h,09eh,0e6h,020h,0eah,092h,08fh,0e3h	;bca1   「とりあえず みせに はいって みませんか?
	defb 020h,0f0h,0efh,09eh,0fdh,096h,03fh,000h	;bcb1
; 128: Es ese local.
mensaje_128:
	defb 0a2h,09fh,0e9h,020h,0f0h,09eh,096h,0deh,020h,09fh,093h,0e3h,0deh,09dh,000h	;bcb9   「その みせが そうです
mensaje_129:
	defb 023h,07fh,000h	;bcc8   el mismo que el 127
; 130: Gen es empleado del Koropokkuri.
mensaje_130:
	defb 0a2h,0b9h,0deh,0ddh,09bh,0fdh,0eah,020h,0bah,0dbh,0ceh,0dfh,0afh,0b8h,0d8h,0e9h	;bccb   「ゲンさんは コロポックリの てんいんだと いうことです
	defb 020h,0e3h,0fdh,092h,0fdh,0e0h,0deh,0e4h,020h,092h,093h,09ah,0e4h,0e3h,0deh,09dh	;bcdb
	defb 000h	;bceb
; 131: Gen: ¡Pasen, pasen!
mensaje_131:
	defb 0b9h,0deh,0ddh,09bh,0fdh,0a2h,0edh,092h,0a4h,0f7h,08fh,09ch,08ch,092h,08fh,021h	;bcec   ゲンさん「へい、らっしゃいっ!
	defb 000h	;bcfc
; 132: Es un asador corriente.
mensaje_132:
	defb 0a2h,09ah,0deh,098h,020h,0ech,0e2h,0b0h,0e9h,020h,0fbh,0eah,0deh,0e0h,0f4h,097h	;bcfd   「ごく ふつーの ろばたやきや です
	defb 0f4h,020h,0e3h,0deh,09dh,000h	;bd0d
; 133: Es clavado a Bunkichi Masuda. Normal que los confundieran. Hemos venido para nada.
mensaje_133:
	defb 0a2h,0e0h,09ch,096h,0e6h,020h,0efh,09dh,0e0h,0deh,0ech,0deh,0fdh,097h,0e1h,0e6h	;bd13   「たしかに ますだぶんきちに うりふたつです.これなら ひとまちがい しますよね.とんだ むだあしでした
	defb 020h,093h,0f8h,0ech,0e0h,0e2h,0e3h,0deh,09dh,02eh,09ah,0fah,0e5h,0f7h,020h,0ebh	;bd23
	defb 0e4h,0efh,0e1h,096h,0deh,092h,020h,09ch,0efh,09dh,0f6h,0e8h,02eh,0e4h,0fdh,0e0h	;bd33
	defb 0deh,020h,0f1h,0e0h,0deh,091h,09ch,0e3h,0deh,09ch,0e0h,000h	;bd43
; 134: Gen: ¿Qué? ¿Que me han matado a mí? Jefe, no me gaste esas bromas.
mensaje_134:
	defb 0b9h,0deh,0ddh,09bh,0fdh,0a2h,0e5h,0e6h,088h,03fh,020h,0dch,0bch,096h,0deh,020h	;bd4f   ゲンさん「なにぃ? ワシが ころされた? だんな じょうだんは やめてくださいよ
	defb 09ah,0fbh,09bh,0fah,0e0h,03fh,020h,0e0h,0deh,0fdh,0e5h,020h,09ch,0deh,08eh,093h	;bd5f
	defb 0e0h,0deh,0fdh,0eah,020h,0f4h,0f2h,0e3h,098h,0e0h,0deh,09bh,092h,0f6h,000h	;bd6f
; 135: Gen: ¿Que este se parece a mí? No sé yo... Yo soy mucho más guapo.
mensaje_135:
	defb 0b9h,0deh,0ddh,09bh,0fdh,0a2h,09ah,0fah,096h,0deh,020h,0dch,0bch,0e6h,020h,0e6h	;bd7e   ゲンさん「これが ワシに にてる? そーですかねぇ.ワシのほうが よっぽど おとこまえだと おもいますがねぇ
	defb 0e3h,0f9h,03fh,020h,09fh,0b0h,0e3h,0deh,09dh,096h,0e8h,08ah,02eh,0dch,0bch,0e9h	;bd8e
	defb 0eeh,093h,096h,0deh,020h,0f6h,08fh,0eeh,0dfh,0e4h,0deh,020h,095h,0e4h,09ah,0efh	;bd9e
	defb 094h,0e0h,0deh,0e4h,020h,095h,0f3h,092h,0efh,09dh,096h,0deh,0e8h,08ah,000h	;bdae
; 136: Gen: Pero si es Iijima, que viene mucho por aquí. ¿Que lo han matado? ¿De verdad?
mensaje_136:
	defb 0b9h,0deh,0ddh,09bh,0fdh,0a2h,09ah,0f8h,08ch,020h,093h,0e1h,0e6h,020h,0f6h,098h	;bdbd   ゲンさん「こりゃ うちに よくくる いいじまさんの おやっさんじゃねえか.えっ ころされただって? ほんとですかい?
	defb 098h,0f9h,020h,092h,092h,09ch,0deh,0efh,09bh,0fdh,0e9h,020h,095h,0f4h,08fh,09bh	;bdcd
	defb 0fdh,09ch,0deh,08ch,0e8h,094h,096h,02eh,094h,08fh,020h,09ah,0fbh,09bh,0fah,0e0h	;bddd
	defb 0e0h,0deh,08fh,0e3h,03fh,020h,0eeh,0fdh,0e4h,0e3h,0deh,09dh,096h,092h,03fh,000h	;bded
; 137: Gen: A este no lo conozco.
mensaje_137:
	defb 0b9h,0deh,0ddh,09bh,0fdh,0a2h,09ah,0fdh,0e5h,0ebh,0e4h,0eah,020h,09ch,0f7h,0e8h	;bdfd   ゲンさん「こんなひとは しらねーなぁ
	defb 0b0h,0e5h,087h,000h	;be0d
; 138: Hemos venido solo porque Iijima hablaba de Monbetsu. ¿Encontraremos algo?
mensaje_138:
	defb 0a2h,092h,092h,09ch,0deh,0efh,096h,0deh,020h,0f3h,0fdh,0edh,0deh,0e2h,0e4h,020h	;be11   「いいじまが もんべつと いっていただけで ここに きましたけど なにか みつかるでしょうか?
	defb 092h,08fh,0e3h,092h,0e0h,0e0h,0deh,099h,0e3h,0deh,020h,09ah,09ah,0e6h,020h,097h	;be21
	defb 0efh,09ch,0e0h,099h,0e4h,0deh,020h,0e5h,0e6h,096h,020h,0f0h,0e2h,096h,0f9h,0e3h	;be31
	defb 0deh,09ch,08eh,093h,096h,03fh,000h	;be41
; 139: Un diputado de la zona, un tal Akutsu, va a ser ministro, y la ciudad está de fiesta.
mensaje_139:
	defb 0a2h,0e5h,0fdh,0e3h,0deh,0f3h,020h,09ch,0deh,0f3h,0e4h,020h,091h,0eah,0deh,09ch	;be48   「なんでも じもと あばしりから でた あくつ とかいう こっかいぎいんが こんど だいじんに なるとかで まちは おまつりさわぎです
	defb 0f8h,096h,0f7h,020h,0e3h,0deh,0e0h,020h,091h,098h,0e2h,020h,0e4h,096h,092h,093h	;be58
	defb 020h,09ah,08fh,096h,092h,097h,0deh,092h,0fdh,096h,0deh,020h,09ah,0fdh,0e4h,0deh	;be68
	defb 020h,0e0h,0deh,092h,09ch,0deh,0fdh,0e6h,020h,0e5h,0f9h,0e4h,096h,0e3h,0deh,020h	;be78
	defb 0efh,0e1h,0eah,020h,095h,0efh,0e2h,0f8h,09bh,0fch,097h,0deh,0e3h,0deh,09dh,000h	;be88
; 140: Eh... espere. Nos habla un hombre.
mensaje_140:
	defb 0a2h,091h,020h,02eh,02eh,0efh,08fh,0e3h,098h,0e0h,0deh,09bh,092h,02eh,0b5h,0c4h	;be98   「あ ..まってください.オトコが はなしかけてきました
	defb 0bah,096h,0deh,020h,0eah,0e5h,09ch,096h,099h,0e3h,097h,0efh,09ch,0e0h,000h	;bea8
; 141: Hombre: Oiga... ¿es usted Tetsuji? ¿Qué? ¡La policía! No, si a mí solo me han mandado: que si venía un tal Tetsuji, avisara, y que me pagarían. Yo no sé nada. De verdad.
mensaje_141:
	defb 0b5h,0c4h,0bah,0a2h,091h,0fdh,0e0h,020h,02eh,02eh,0e3h,0e2h,09ch,0deh,09bh,0fdh	;beb7   オトコ「あんた ..てつじさんかね? えっ! けいさつっ!! いや ワシは たのまれた だけじゃ.もし てつじってのがきたら れいをするから しらせてくれと..ワシは なーんも しらんのじゃ.ほんとじゃよ
	defb 096h,0e8h,03fh,020h,094h,08fh,021h,020h,099h,092h,09bh,0e2h,08fh,021h,021h,020h	;bec7
	defb 092h,0f4h,020h,0dch,0bch,0eah,020h,0e0h,0e9h,0efh,0fah,0e0h,020h,0e0h,0deh,099h	;bed7
	defb 09ch,0deh,08ch,02eh,0f3h,09ch,020h,0e3h,0e2h,09ch,0deh,08fh,0e3h,0e9h,096h,0deh	;bee7
	defb 097h,0e0h,0f7h,020h,0fah,092h,086h,09dh,0f9h,096h,0f7h,020h,09ch,0f7h,09eh,0e3h	;bef7
	defb 098h,0fah,0e4h,02eh,02eh,0dch,0bch,0eah,020h,0e5h,0b0h,0fdh,0f3h,020h,09ch,0f7h	;bf07
	defb 0fdh,0e9h,09ch,0deh,08ch,02eh,0eeh,0fdh,0e4h,09ch,0deh,08ch,0f6h,000h	;bf17
; 142: Se ha ido. ¿Qué quería ese hombre?
mensaje_142:
	defb 0a2h,092h,08fh,0e3h,09ch,0efh,092h,0efh,09ch,0e0h,02eh,0e3h,0deh,0f3h,020h,091h	;bf25   「いってしまいました.でも あのオトコは なんだったんでしょうね..
	defb 0e9h,0b5h,0c4h,0bah,0eah,020h,0e5h,0fdh,0e0h,0deh,08fh,0e0h,0fdh,0e3h,0deh,09ch	;bf35
	defb 08eh,093h,0e8h,02eh,02eh,000h	;bf45
mensaje_143:
	defb 000h	;bf4b   vacio
mensaje_144:
	defb 0ffh,000h	;bf4c   no lo pide nadie
mensaje_145:
	defb 0ffh,000h	;bf4e   no lo pide nadie
mensaje_146:
	defb 0ffh,000h	;bf50   no lo pide nadie
mensaje_147:
	defb 0ffh,000h	;bf52   no lo pide nadie
mensaje_148:
	defb 0ffh,000h	;bf54   no lo pide nadie
mensaje_149:
	defb 0ffh,000h	;bf56   no lo pide nadie
mensaje_150:
	defb 0ffh,000h	;bf58   no lo pide nadie
mensaje_151:
	defb 0ffh,000h	;bf5a   no lo pide nadie
mensaje_152:
	defb 0ffh,000h	;bf5c   no lo pide nadie
mensaje_153:
	defb 0ffh,000h	;bf5e   no lo pide nadie
mensaje_154:
	defb 0ffh,000h	;bf60   no lo pide nadie
mensaje_155:
	defb 0ffh,000h	;bf62   no lo pide nadie
mensaje_156:
	defb 0ffh,000h	;bf64   no lo pide nadie
mensaje_157:
	defb 0ffh,000h	;bf66   no lo pide nadie
mensaje_158:
	defb 0ffh,000h	;bf68   no lo pide nadie
mensaje_159:
	defb 0ffh,000h	;bf6a   no lo pide nadie
mensaje_160:
	defb 0ffh,000h	;bf6c   no lo pide nadie
mensaje_161:
	defb 0ffh,000h	;bf6e   no lo pide nadie
mensaje_162:
	defb 0ffh,000h	;bf70   no lo pide nadie
mensaje_163:
	defb 0ffh,000h	;bf72   no lo pide nadie
mensaje_164:
	defb 0ffh,000h	;bf74   no lo pide nadie
mensaje_165:
	defb 0ffh,000h	;bf76   no lo pide nadie
mensaje_166:
	defb 0ffh,000h	;bf78   no lo pide nadie
mensaje_167:
	defb 0ffh,000h	;bf7a   no lo pide nadie
mensaje_168:
	defb 0ffh,000h	;bf7c   no lo pide nadie
mensaje_169:
	defb 0ffh,000h	;bf7e   no lo pide nadie
mensaje_170:
	defb 0ffh,000h	;bf80   no lo pide nadie
mensaje_171:
	defb 0ffh,000h	;bf82   no lo pide nadie
mensaje_172:
	defb 0ffh,000h	;bf84   no lo pide nadie
mensaje_173:
	defb 0ffh,000h	;bf86   no lo pide nadie
mensaje_174:
	defb 0ffh,000h	;bf88   no lo pide nadie
mensaje_175:
	defb 0ffh,000h	;bf8a   no lo pide nadie
mensaje_176:
	defb 0ffh,000h	;bf8c   no lo pide nadie
mensaje_177:
	defb 0ffh,000h	;bf8e   no lo pide nadie
mensaje_178:
	defb 0ffh,000h	;bf90   no lo pide nadie
mensaje_179:
	defb 0ffh,000h	;bf92   no lo pide nadie
mensaje_180:
	defb 0ffh,000h	;bf94   no lo pide nadie
mensaje_181:
	defb 0ffh,000h	;bf96   no lo pide nadie
mensaje_182:
	defb 0ffh,000h	;bf98   no lo pide nadie
mensaje_183:
	defb 0ffh,000h	;bf9a   no lo pide nadie
mensaje_184:
	defb 0ffh,000h	;bf9c   no lo pide nadie
mensaje_185:
	defb 0ffh,000h	;bf9e   no lo pide nadie
mensaje_186:
	defb 0ffh,000h	;bfa0   no lo pide nadie
mensaje_187:
	defb 0ffh,000h	;bfa2   no lo pide nadie
mensaje_188:
	defb 0ffh,000h	;bfa4   no lo pide nadie
mensaje_189:
	defb 0ffh,000h	;bfa6   no lo pide nadie
mensaje_190:
	defb 0ffh,000h	;bfa8   no lo pide nadie
mensaje_191:
	defb 0ffh,000h	;bfaa   no lo pide nadie
mensaje_192:
	defb 0ffh,000h	;bfac   no lo pide nadie
mensaje_193:
	defb 0ffh,000h	;bfae   no lo pide nadie
mensaje_194:
	defb 0ffh,000h	;bfb0   no lo pide nadie
mensaje_195:
	defb 0ffh,000h	;bfb2   no lo pide nadie
mensaje_196:
	defb 0ffh,000h	;bfb4   no lo pide nadie
mensaje_197:
	defb 0ffh,000h	;bfb6   no lo pide nadie
mensaje_198:
	defb 0ffh,000h	;bfb8   no lo pide nadie
mensaje_199:
	defb 0ffh,000h	;bfba   no lo pide nadie
mensaje_200:
	defb 0ffh,000h	;bfbc   no lo pide nadie
mensaje_201:
	defb 0ffh,000h	;bfbe   no lo pide nadie
mensaje_202:
	defb 0ffh,000h	;bfc0   no lo pide nadie
mensaje_203:
	defb 0ffh,000h	;bfc2   no lo pide nadie
mensaje_204:
	defb 0ffh,000h	;bfc4   no lo pide nadie
mensaje_205:
	defb 0ffh,000h	;bfc6   no lo pide nadie
mensaje_206:
	defb 0ffh,000h	;bfc8   no lo pide nadie
mensaje_207:
	defb 0ffh,000h	;bfca   no lo pide nadie
mensaje_208:
	defb 0ffh,000h	;bfcc   no lo pide nadie
mensaje_209:
	defb 0ffh,000h	;bfce   no lo pide nadie
mensaje_210:
	defb 0ffh,000h	;bfd0   no lo pide nadie
mensaje_211:
	defb 0ffh,000h	;bfd2   no lo pide nadie
mensaje_212:
	defb 0ffh,000h	;bfd4   no lo pide nadie
mensaje_213:
	defb 0ffh,000h	;bfd6   no lo pide nadie
mensaje_214:
	defb 0ffh,000h	;bfd8   no lo pide nadie
mensaje_215:
	defb 0ffh,000h	;bfda   no lo pide nadie
mensaje_216:
	defb 0ffh,000h	;bfdc   no lo pide nadie
mensaje_217:
	defb 0ffh,000h	;bfde   no lo pide nadie
mensaje_218:
	defb 0ffh,000h	;bfe0   no lo pide nadie
mensaje_219:
	defb 0ffh,000h	;bfe2   no lo pide nadie
mensaje_220:
	defb 0ffh,000h	;bfe4   no lo pide nadie
mensaje_221:
	defb 0ffh,000h	;bfe6   no lo pide nadie
mensaje_222:
	defb 0ffh,000h	;bfe8   no lo pide nadie
mensaje_223:
	defb 0ffh,000h	;bfea   no lo pide nadie
mensaje_224:
	defb 0ffh,000h	;bfec   no lo pide nadie
mensaje_225:
	defb 0ffh,000h	;bfee   no lo pide nadie
mensaje_226:
	defb 0ffh,000h	;bff0   no lo pide nadie
mensaje_227:
	defb 0ffh,000h	;bff2   no lo pide nadie
mensaje_228:
	defb 0ffh,000h	;bff4   no lo pide nadie
mensaje_229:
	defb 0ffh,000h	;bff6   no lo pide nadie
mensaje_230:
	defb 0ffh,000h	;bff8   no lo pide nadie
mensaje_231:
	defb 0ffh,000h	;bffa   no lo pide nadie
mensaje_232:
	defb 0ffh,000h	;bffc   no lo pide nadie
mensaje_233:
	defb 0ffh,000h	;bffe   no lo pide nadie

; ===== EL CODIGO MAQUINA =====
lc1eeh:	equ 0x0c1ee

entrada_creditos:
	jp escribe_mensaje	;c000

entrada_fin:
	jp escribe_cadena	;c003

entrada_imagen_final:
	jp dibuja	;c006

; El mensaje numero N, que llega como entero del BASIC
escribe_mensaje:
	push hl	;c009   ; donde esta el argumento: ahi se dejara el resultado
	inc hl	;c00a   ; el entero empieza dos bytes mas alla
	inc hl	;c00b
	push hl	;c00c
	ld b,(hl)	;c00d   ; que mensaje

busca_mensaje:
	ld hl,0a900h	;c00e   ; el primero

busca_mensaje_2:
	ld a,(hl)	;c011
	or a	;c012   ; un cero acaba cada mensaje
	inc hl	;c013
	jr z,busca_mensaje_3	;c014
	jr busca_mensaje_2	;c016

busca_mensaje_3:
	djnz busca_mensaje_2	;c018   ; todavia no es este
	ld a,(hl)	;c01a
	cp 02ah	;c01b   ; "*": no es un texto, es un numero para el BASIC
	jr z,es_un_numero	;c01d
	cp 023h	;c01f   ; "#": es el mismo que otro
	jr nz,es_un_texto	;c021
	inc hl	;c023
	ld a,(hl)	;c024
	ld b,a	;c025   ; el numero del otro
	jr busca_mensaje	;c026

es_un_numero:
	inc hl	;c028
	ld a,(hl)	;c029
	sub 030h	;c02a   ; de letra a numero
	jr devuelve_al_basic	;c02c

es_un_texto:
	cp 0a2h	;c02e   ; empieza por comillas: habla el ayudante
	jr nz,nombres_que_cambian	;c030
	push hl	;c032
	ld hl,0c1cch	;c033   ; su nombre delante
	xor a	;c036   ; sin cerrar las comillas
	call escribe_hasta_el_cero	;c037
	pop hl	;c03a
	jr escribe_el_texto	;c03b

nombres_que_cambian:
	cp 025h	;c03d   ; "%": la chica del lago
	jr nz,no_es_la_chica	;c03f
	push hl	;c041
	ld a,(0faf5h)	;c042   ; si ya se sabe como se llama la chica: lo apunta el BASIC
	or a	;c045
	jr z,L_C04D	;c046
	ld hl,0c1d0h	;c048   ; cuando ya se sabe como se llama
	jr L_C065	;c04b

L_C04D:
	ld hl,0c1d4h	;c04d   ; una mujer, mientras no se sepa
	jr L_C065	;c050

no_es_la_chica:
	cp 040h	;c052   ; "@": la mujer de Masuda
	jr nz,escribe_el_texto	;c054
	push hl	;c056
	ld a,(0faf6h)	;c057   ; si ya se sabe quien es la mujer: lo apunta el BASIC
	or a	;c05a
	jr z,L_C062	;c05b
	ld hl,0c1deh	;c05d   ; Tami Masuda
	jr L_C065	;c060

L_C062:
	ld hl,0c1d8h	;c062   ; la mujer, mientras no se sepa que es la de Masuda

L_C065:
	xor a	;c065
	call escribe_hasta_el_cero	;c066
	pop hl	;c069
	inc hl	;c06a

escribe_el_texto:
	call pita_sin_estropear	;c06b   ; un solo sonido a la vez
	scf	;c06e   ; al final, cierra las comillas
	call escribe_hasta_el_cero	;c06f
	xor a	;c072   ; devuelve cero

devuelve_al_basic:
	pop hl	;c073
	ld (hl),a	;c074   ; el resultado, byte bajo
	inc hl	;c075
	xor a	;c076
	ld (hl),a	;c077   ; y byte alto
	pop hl	;c078
	ret	;c079

; Escribe hasta un cero; con acarreo, cierra las comillas
escribe_hasta_el_cero:
	push af	;c07a   ; si hay que cerrar las comillas

escribe_hasta_el_cero_2:
	ld a,(hl)	;c07b
	or a	;c07c   ; el final
	jr z,cierra_las_comillas	;c07d
	call escribe_una_letra	;c07f
	inc hl	;c082
	jr escribe_hasta_el_cero_2	;c083

cierra_las_comillas:
	pop af	;c085
	ret nc	;c086   ; no hacia falta
	ld a,0a3h	;c087   ; las de cerrar

; Escribe una letra en la pantalla de dibujos
escribe_una_letra:
	push hl	;c089
	push af	;c08a
	ld hl,(0c1cah)	;c08b   ; columna y linea del texto
	ld h,000h	;c08e   ; la columna
	sla l	;c090   ; por ocho puntos
	rl h	;c092
	sla l	;c094   ; por ocho
	rl h	;c096
	sla l	;c098   ; en total
	rl h	;c09a
	ld (0fcb7h),hl	;c09c   ; donde escribira la BIOS, X
	ld hl,(0c1cbh)	;c09f   ; columna y linea del texto
	ld h,000h	;c0a2   ; la linea
	sla l	;c0a4   ; por ocho puntos
	rl h	;c0a6
	sla l	;c0a8   ; por ocho
	rl h	;c0aa
	sla l	;c0ac   ; en total
	rl h	;c0ae
	ld (0fcb9h),hl	;c0b0   ; y la Y
	call 0008dh	;c0b3   ; escribe una letra en la pantalla de dibujos
	call avanza_el_cursor	;c0b6
	pop af	;c0b9
	pop hl	;c0ba
	ret	;c0bb

avanza_el_cursor:
	ld a,(0c1cah)	;c0bc   ; columna y linea del texto
	inc a	;c0bf
	ld (0c1cah),a	;c0c0   ; columna y linea del texto
	cp 01fh	;c0c3   ; no cabe otra en la linea
	jr nz,cursor_avanzado	;c0c5
	ld a,001h	;c0c7   ; a la primera columna
	ld (0c1cah),a	;c0c9   ; columna y linea del texto
	ld a,(0c1cbh)	;c0cc   ; columna y linea del texto
	inc a	;c0cf
	ld (0c1cbh),a	;c0d0   ; columna y linea del texto
	cp 017h	;c0d3   ; ni otra linea en la pantalla
	jr nz,cursor_avanzado	;c0d5
	call sube_una_linea	;c0d7
	ld a,016h	;c0da   ; se queda en la ultima
	ld (0c1cbh),a	;c0dc   ; columna y linea del texto

cursor_avanzado:
	ret	;c0df

; Sube una linea todo el texto
sube_una_linea:
	push bc	;c0e0   ; no estropea nada
	push de	;c0e1
	push hl	;c0e2
	push af	;c0e3
	ld hl,(0f3cbh)	;c0e4   ; donde estan los dibujos en la VRAM
	call sube_una_linea_2	;c0e7
	pop af	;c0ea
	pop hl	;c0eb
	pop de	;c0ec
	pop bc	;c0ed   ; todo como estaba
	ret	;c0ee

sube_una_linea_2:
	ld de,01100h	;c0ef   ; la segunda linea del texto
	add hl,de	;c0f2
	push hl	;c0f3
	ld de,00100h	;c0f4   ; a la primera
	or a	;c0f7
	sbc hl,de	;c0f8
	ex de,hl	;c0fa
	pop hl	;c0fb
	ld c,007h	;c0fc   ; siete lineas

sube_una_linea_3:
	ld b,000h	;c0fe   ; de 256 bytes

sube_una_linea_4:
	call 0004ah	;c100   ; de la VRAM
	ex de,hl	;c103
	call 0004dh	;c104   ; a la VRAM, byte a byte: por eso tarda
	ex de,hl	;c107
	inc de	;c108
	inc hl	;c109
	djnz sube_una_linea_4	;c10a
	dec c	;c10c
	jr nz,sube_una_linea_3	;c10d
	ret	;c10f

; El texto que llega del BASIC, con cuatro letras especiales
escribe_cadena:
	call pita_sin_estropear	;c110   ; un solo sonido a la vez
	cp 003h	;c113   ; si no es un texto, nada
	ret nz	;c115
	push de	;c116
	push af	;c117
	ex de,hl	;c118
	ld b,(hl)	;c119   ; cuanto mide
	inc hl	;c11a
	ld a,(hl)	;c11b
	inc hl	;c11c
	ld h,(hl)	;c11d   ; y donde esta
	ld l,a	;c11e

letra_de_la_cadena:
	ld a,(hl)	;c11f
	cp 07ch	;c120   ; "|": a la linea siguiente
	jr nz,no_es_cambio_de_linea	;c122
	ld a,01eh	;c124   ; como si estuviera en la ultima columna
	ld (0c1cah),a	;c126   ; columna y linea del texto
	call avanza_el_cursor	;c129
	jr otra_letra	;c12c

no_es_cambio_de_linea:
	cp 07eh	;c12e   ; "~": limpia la zona del texto
	jr nz,no_es_limpiar	;c130
	call limpia_el_texto	;c132
	jr otra_letra	;c135

no_es_limpiar:
	cp 060h	;c137   ; "`": limpia el menu
	jr nz,no_es_limpiar_el_menu	;c139
	call limpia_el_menu	;c13b
	jr otra_letra	;c13e

no_es_limpiar_el_menu:
	cp 05fh	;c140   ; "_": detras van la columna y la linea
	jr nz,letra_corriente	;c142
	inc hl	;c144
	ld a,(hl)	;c145
	ld (0c1cah),a	;c146   ; la columna
	dec b	;c149
	jr z,fin_de_la_cadena	;c14a
	inc hl	;c14c
	ld a,(hl)	;c14d
	ld (0c1cbh),a	;c14e   ; la linea
	dec b	;c151
	jr z,fin_de_la_cadena	;c152
	jr otra_letra	;c154

letra_corriente:
	call escribe_una_letra	;c156

otra_letra:
	inc hl	;c159
	djnz letra_de_la_cadena	;c15a   ; hasta acabar

fin_de_la_cadena:
	pop af	;c15c
	pop de	;c15d
	ret	;c15e

; Limpia los ocho renglones de abajo
limpia_el_texto:
	push bc	;c15f
	push de	;c160
	push hl	;c161
	push af	;c162
	ld hl,(0f3cbh)	;c163   ; donde estan los dibujos en la VRAM
	ld de,01000h	;c166   ; el ultimo tercio
	add hl,de	;c169
	ld bc,00800h	;c16a   ; entero
	xor a	;c16d
	call 00056h	;c16e   ; llena un trozo de VRAM con A
	ld a,(0f3e9h)	;c171   ; el color de la letra
	sla a	;c174   ; a la mitad alta
	sla a	;c176   ; cuatro
	sla a	;c178   ; veces
	sla a	;c17a   ; en total
	ld b,a	;c17c
	ld a,(0f3eah)	;c17d   ; y el del fondo
	and 00fh	;c180
	or b	;c182
	ld hl,(0f3c9h)	;c183   ; donde estan los colores en la VRAM
	ld de,01000h	;c186   ; el ultimo tercio
	add hl,de	;c189
	ld bc,00800h	;c18a
	call 00056h	;c18d   ; llena un trozo de VRAM con A
	ld a,001h	;c190   ; primera columna
	ld (0c1cah),a	;c192   ; columna y linea del texto
	ld a,010h	;c195   ; linea 16
	ld (0c1cbh),a	;c197   ; columna y linea del texto
	pop af	;c19a
	pop hl	;c19b
	pop de	;c19c
	pop bc	;c19d
	ret	;c19e

; Limpia la columna del menu
limpia_el_menu:
	push bc	;c19f
	push de	;c1a0
	push hl	;c1a1
	push af	;c1a2
	ld hl,(0f3cbh)	;c1a3   ; donde estan los dibujos en la VRAM
	ld de,00090h	;c1a6   ; desde la columna 18
	add hl,de	;c1a9
	ld c,010h	;c1aa   ; dieciseis lineas

limpia_el_menu_2:
	ld b,070h	;c1ac   ; catorce letras

limpia_el_menu_3:
	xor a	;c1ae   ; un cero: nada dibujado
	call 0004dh	;c1af   ; escribe un byte en la VRAM
	inc hl	;c1b2
	djnz limpia_el_menu_3	;c1b3
	add hl,de	;c1b5   ; hasta la linea siguiente
	dec c	;c1b6
	jr nz,limpia_el_menu_2	;c1b7
	pop af	;c1b9
	pop hl	;c1ba
	pop de	;c1bb
	pop bc	;c1bc
	ret	;c1bd

; Un pitido de la BIOS, sin perder los registros
pita_sin_estropear:
	push bc	;c1be   ; la BIOS los cambia todos
	push de	;c1bf
	push hl	;c1c0
	push af	;c1c1
	call 000c0h	;c1c2   ; el pitido
	pop af	;c1c5
	pop hl	;c1c6
	pop de	;c1c7
	pop bc	;c1c8   ; y aqui vuelven
	ret	;c1c9

; Columna y linea del texto
cursor:
	defb 00dh,013h	;c1ca

; Shun
nombre_del_ayudante:
	defb 0bch,0adh,0ddh,000h	;c1cc

; Cuando ya se sabe como se llama
nombre_makiko:
	defb 0efh,097h,09ah,000h	;c1d0

; Una mujer, mientras no se sepa
nombre_onna:
	defb 095h,0fdh,0e5h,000h	;c1d4

; La mujer, mientras no se sepa que es la de Masuda
nombre_obasan:
	defb 095h,0eah,0deh,09bh,0fdh,000h	;c1d8

; Tami Masuda
nombre_masuda_tami:
	defb 0efh,09dh,0e0h,0deh,0e0h,0f0h,000h	;c1de

; Una lista de ordenes, cuya direccion llega del BASIC
dibuja:
	cp 002h	;c1e5   ; si no es un entero, nada
	ret nz	;c1e7
	inc hl	;c1e8   ; el entero empieza dos bytes mas alla
	inc hl	;c1e9
	ld a,(hl)	;c1ea
	inc hl	;c1eb
	ld h,(hl)	;c1ec   ; donde esta la lista
	ld l,a	;c1ed

L_C1EE:
	ld de,lc1eeh	;c1ee
	push de	;c1f1   ; al acabar cada orden se vuelve aqui
	ld a,(hl)	;c1f2
	inc hl	;c1f3
	cp 0ffh	;c1f4   ; el final
	jr nz,que_orden_es	;c1f6
	pop de	;c1f8   ; fuera la vuelta
	ret	;c1f9

que_orden_es:
	cp 0feh	;c1fa   ; una linea
	jr z,linea	;c1fc
	cp 0fdh	;c1fe   ; un punto
	jr z,punto	;c200
	cp 0fch	;c202   ; cambiar de color
	jr z,cambia_de_color	;c204
	cp 0fbh	;c206   ; un rectangulo lleno
	jr z,rectangulo_lleno	;c208
	cp 0fah	;c20a   ; un rectangulo
	jr z,rectangulo	;c20c
	cp 0f9h	;c20e   ; rellenar
	jr z,rellena	;c210
	ld bc,(0c28dh)	;c212   ; cualquier otra cosa: otra linea desde donde quedo
	ld de,(0c28fh)	;c216   ; la X y la Y de antes
	call punto_de_partida	;c21a
	dec hl	;c21d   ; lo leido ya era la X
	call lee_un_punto	;c21e
	jp 058fch	;c221   ; la rutina del BASIC para LINE

linea:
	call lee_un_punto	;c224
	call punto_de_partida	;c227
	call lee_un_punto	;c22a
	jp 058fch	;c22d   ; la rutina del BASIC para LINE

punto:
	call lee_un_punto	;c230
	jp 057f5h	;c233   ; la del BASIC para PSET

cambia_de_color:
	ld a,(hl)	;c236
	inc hl	;c237
	ld (0c291h),a	;c238   ; la X, la Y y el color de la ultima orden
	call 0011ah	;c23b   ; el color de dibujar
	ret	;c23e

rectangulo_lleno:
	call lee_un_punto	;c23f
	call punto_de_partida	;c242
	ld (0fcb7h),bc	;c245   ; la X
	ld (0fcb9h),de	;c249   ; la Y
	call lee_un_punto	;c24d
	jp 05912h	;c250   ; la del BASIC para LINE con BF

rectangulo:
	call lee_un_punto	;c253
	call punto_de_partida	;c256
	call lee_un_punto	;c259
	jp 058c1h	;c25c   ; la del BASIC para LINE con B

rellena:
	call lee_un_punto	;c25f
	ld a,(hl)	;c262
	call 0011ah	;c263   ; el color
	inc hl	;c266
	call 00129h	;c267   ; y el mismo para el borde
	call 059e3h	;c26a   ; la rutina del BASIC para PAINT
	ld a,(0c291h)	;c26d   ; otra vez el color de antes
	jp 0011ah	;c270   ; el color de dibujar

; Lee X e Y de la lista
lee_un_punto:
	ld b,000h	;c273   ; X
	ld c,(hl)	;c275
	inc hl	;c276
	ld d,000h	;c277   ; Y
	ld e,(hl)	;c279
	inc hl	;c27a
	ld (0c28dh),bc	;c27b   ; la X, la Y y el color de la ultima orden
	ld (0c28fh),de	;c27f   ; la X, la Y y el color de la ultima orden
	ret	;c283

; Deja el punto donde lo busca el BASIC
punto_de_partida:
	ld (0fcb3h),bc	;c284   ; la X de partida
	ld (0fcb5h),de	;c288   ; la Y de partida
	ret	;c28c

; La X, la Y y el color de la ultima orden
punto_y_color:
	defb 086h,000h,041h,000h,008h	;c28d

; Un trozo de datos que no usa nadie
resto_2:
	defb 0c6h,0ceh,0f8h,0dch,0ceh,000h,078h,0cch,0c0h,07ch,006h,0c6h,07ch,000h,07eh,018h	;c292
	defb 018h,018h,018h,018h,018h,000h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0c6h,0c6h	;c2a2
	defb 0c6h,0eeh,07ch,038h,010h,000h,0c6h,0c6h,0d6h,0feh,0feh,0eeh,0c6h,000h,0c6h,0eeh	;c2b2
	defb 07ch,038h,07ch,0eeh,0c6h,000h,066h,066h,066h,03ch,018h,018h,018h,000h,0feh,00eh	;c2c2
	defb 01ch,038h,070h,0e0h,0feh,000h,01ch,018h,018h,018h,018h,018h,01ch,000h,066h,066h	;c2d2
	defb 03ch,07eh,018h,07eh,018h,000h,038h,018h,018h,018h,018h,018h,038h,000h,010h,038h	;c2e2
	defb 06ch,0c6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh,000h,0d8h,0d8h	;c2f2
	defb 06ch,000h,000h,000h,000h,000h,038h,06ch,0c6h,0c6h,0feh,0c6h,0c6h,000h,0fch,0c6h	;c302
	defb 0c6h,0fch,0c6h,0c6h,0fch,000h,03ch,066h,0c0h,0c0h,0c0h,066h,03ch,000h,0f8h,0cch	;c312
	defb 0c6h,0c6h,0c6h,0cch,0f8h,000h,0feh,0c0h,0c0h,0fch,0c0h,0c0h,0feh,000h,0feh,0c0h	;c322
	defb 0c0h,0fch,0c0h,0c0h,0c0h,000h,03eh,060h,0c0h,0ceh,0c6h,066h,03eh,000h,0c6h,0c6h	;c332
	defb 0c6h,0feh,0c6h,0c6h,0c6h,000h,07eh,018h,018h,018h,018h,018h,07eh,000h,006h,006h	;c342
	defb 006h,006h,006h,0c6h,07ch,000h,0c6h,0cch,0d8h,0f0h,0f8h,0dch,0ceh,000h,060h,060h	;c352
	defb 060h,060h,060h,060h,07eh,000h,0c6h,0eeh,0feh,0feh,0d6h,0c6h,0c6h,000h,0c6h,0e6h	;c362
	defb 0f6h,0feh,0deh,0ceh,0c6h,000h,07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0fch,0c6h	;c372
	defb 0c6h,0c6h,0fch,0c0h,0c0h,000h,07ch,0c6h,0c6h,0c6h,0deh,0cch,07eh,000h,0fch,0c6h	;c382
	defb 0c6h,0ceh,0f8h,0dch,0ceh,000h,078h,0cch,0c0h,07ch,006h,0c6h,07ch,000h,07eh,018h	;c392
	defb 018h,018h,018h,018h,018h,000h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h,0c6h,0c6h	;c3a2
	defb 0c6h,0eeh,07ch,038h,010h,000h,0c6h,0c6h,0d6h,0feh,0feh,0eeh,0c6h,000h,0c6h,0eeh	;c3b2
	defb 07ch,038h,07ch,0eeh,0c6h,000h,066h,066h,066h,03ch,018h,018h,018h,000h,0feh,00eh	;c3c2
	defb 01ch,038h,070h,0e0h,0feh,000h,01ch,018h,018h,018h,018h,018h,01ch,000h,066h,066h	;c3d2
	defb 03ch,07eh,018h,07eh,018h,000h,038h,018h,018h,018h,018h,018h,038h,000h,010h,038h	;c3e2
	defb 06ch,0c6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh,000h	;c3f2

; ===== LOS DIBUJOS: listas de ordenes, que empiezan todas con su color =====

; Shunsuke Saruwatari, en el aeropuerto
dibujo_c400:
	defb 0fch,00ah	;c400   color 10
	defb 0fah,008h,008h,08fh,077h	;c402   rectangulo lleno de 8,8 a 143,119
	defb 0fch,001h	;c407   color 1
	defb 0feh,059h,008h,059h,063h	;c409   linea de 89,8 a 89,99
	defb 0fch,00bh	;c40e   color 11
	defb 0feh,02bh,043h,026h,03bh	;c410   linea de 43,67 a 38,59
	defb 024h,036h	;c415   sigue hasta 36,54
	defb 023h,035h	;c417   sigue hasta 35,53
	defb 020h,034h	;c419   sigue hasta 32,52
	defb 01eh,02eh	;c41b   sigue hasta 30,46
	defb 01ah,026h	;c41d   sigue hasta 26,38
	defb 019h,01fh	;c41f   sigue hasta 25,31
	defb 01bh,016h	;c421   sigue hasta 27,22
	defb 020h,014h	;c423   sigue hasta 32,20
	defb 025h,00fh	;c425   sigue hasta 37,15
	defb 032h,00eh	;c427   sigue hasta 50,14
	defb 040h,011h	;c429   sigue hasta 64,17
	defb 047h,018h	;c42b   sigue hasta 71,24
	defb 047h,025h	;c42d   sigue hasta 71,37
	defb 043h,02dh	;c42f   sigue hasta 67,45
	defb 043h,02fh	;c431   sigue hasta 67,47
	defb 040h,032h	;c433   sigue hasta 64,50
	defb 03fh,034h	;c435   sigue hasta 63,52
	defb 03dh,039h	;c437   sigue hasta 61,57
	defb 037h,03eh	;c439   sigue hasta 55,62
	defb 037h,043h	;c43b   sigue hasta 55,67
	defb 02bh,043h	;c43d   sigue hasta 43,67
	defb 0f9h,028h,01eh,00bh	;c43f   rellena desde 40,30 con el color 11
	defb 0fch,001h	;c443   color 1
	defb 0feh,01eh,02eh,020h,02eh	;c445   linea de 30,46 a 32,46
	defb 022h,030h	;c44a   sigue hasta 34,48
	defb 022h,02ah	;c44c   sigue hasta 34,42
	defb 024h,024h	;c44e   sigue hasta 36,36
	defb 025h,01ch	;c450   sigue hasta 37,28
	defb 02bh,022h	;c452   sigue hasta 43,34
	defb 040h,027h	;c454   sigue hasta 64,39
	defb 040h,02dh	;c456   sigue hasta 64,45
	defb 043h,02dh	;c458   sigue hasta 67,45
	defb 047h,025h	;c45a   sigue hasta 71,37
	defb 047h,018h	;c45c   sigue hasta 71,24
	defb 040h,011h	;c45e   sigue hasta 64,17
	defb 032h,00eh	;c460   sigue hasta 50,14
	defb 025h,00fh	;c462   sigue hasta 37,15
	defb 020h,014h	;c464   sigue hasta 32,20
	defb 01bh,016h	;c466   sigue hasta 27,22
	defb 019h,01fh	;c468   sigue hasta 25,31
	defb 01ah,026h	;c46a   sigue hasta 26,38
	defb 01eh,02eh	;c46c   sigue hasta 30,46
	defb 0f9h,028h,014h,001h	;c46e   rellena desde 40,20 con el color 1
	defb 0feh,025h,028h,027h,027h	;c472   linea de 37,40 a 39,39
	defb 02eh,028h	;c477   sigue hasta 46,40
	defb 0feh,034h,028h,03ah,027h	;c479   linea de 52,40 a 58,39
	defb 03ch,028h	;c47e   sigue hasta 60,40
	defb 0feh,027h,02ah,02ch,02ah	;c480   linea de 39,42 a 44,42
	defb 0fah,028h,02ah,02bh,02ch	;c485   rectangulo lleno de 40,42 a 43,44
	defb 0feh,036h,02ah,03bh,02ah	;c48a   linea de 54,42 a 59,42
	defb 0fah,037h,02ah,03ah,02ch	;c48f   rectangulo lleno de 55,42 a 58,44
	defb 0fdh,02fh,033h	;c494   punto en 47,51
	defb 0feh,030h,034h,031h,034h	;c497   linea de 48,52 a 49,52
	defb 0feh,02eh,038h,034h,038h	;c49c   linea de 46,56 a 52,56
	defb 0fch,00fh	;c4a1   color 15
	defb 0feh,008h,062h,00ch,050h	;c4a3   linea de 8,98 a 12,80
	defb 011h,049h	;c4a8   sigue hasta 17,73
	defb 027h,042h	;c4aa   sigue hasta 39,66
	defb 02bh,040h	;c4ac   sigue hasta 43,64
	defb 037h,040h	;c4ae   sigue hasta 55,64
	defb 03bh,043h	;c4b0   sigue hasta 59,67
	defb 051h,048h	;c4b2   sigue hasta 81,72
	defb 054h,04fh	;c4b4   sigue hasta 84,79
	defb 05dh,06dh	;c4b6   sigue hasta 93,109
	defb 05eh,077h	;c4b8   sigue hasta 94,119
	defb 008h,077h	;c4ba   sigue hasta 8,119
	defb 008h,062h	;c4bc   sigue hasta 8,98
	defb 0f9h,032h,043h,00fh	;c4be   rellena desde 50,67 con el color 15
	defb 0fch,004h	;c4c2   color 4
	defb 0feh,02fh,04ch,02eh,048h	;c4c4   linea de 47,76 a 46,72
	defb 031h,043h	;c4c9   sigue hasta 49,67
	defb 032h,043h	;c4cb   sigue hasta 50,67
	defb 035h,048h	;c4cd   sigue hasta 53,72
	defb 033h,04ch	;c4cf   sigue hasta 51,76
	defb 02fh,04ch	;c4d1   sigue hasta 47,76
	defb 0f9h,032h,049h,004h	;c4d3   rellena desde 50,73 con el color 4
	defb 0fah,02fh,04ch,033h,05dh	;c4d7   rectangulo lleno de 47,76 a 51,93
	defb 0feh,008h,062h,00ch,050h	;c4dc   linea de 8,98 a 12,80
	defb 011h,049h	;c4e1   sigue hasta 17,73
	defb 027h,042h	;c4e3   sigue hasta 39,66
	defb 030h,05dh	;c4e5   sigue hasta 48,93
	defb 03bh,042h	;c4e7   sigue hasta 59,66
	defb 051h,049h	;c4e9   sigue hasta 81,73
	defb 054h,04fh	;c4eb   sigue hasta 84,79
	defb 05dh,06dh	;c4ed   sigue hasta 93,109
	defb 05eh,077h	;c4ef   sigue hasta 94,119
	defb 008h,077h	;c4f1   sigue hasta 8,119
	defb 008h,062h	;c4f3   sigue hasta 8,98
	defb 0f9h,014h,050h,004h	;c4f5   rellena desde 20,80 con el color 4
	defb 0fch,005h	;c4f9   color 5
	defb 0feh,021h,046h,01eh,04ch	;c4fb   linea de 33,70 a 30,76
	defb 024h,04dh	;c500   sigue hasta 36,77
	defb 020h,052h	;c502   sigue hasta 32,82
	defb 02ch,05dh	;c504   sigue hasta 44,93
	defb 0feh,040h,046h,043h,04ch	;c506   linea de 64,70 a 67,76
	defb 03ch,04ch	;c50b   sigue hasta 60,76
	defb 042h,052h	;c50d   sigue hasta 66,82
	defb 02bh,066h	;c50f   sigue hasta 43,102
	defb 0feh,02fh,05eh,029h,065h	;c511   linea de 47,94 a 41,101
	defb 029h,077h	;c516   sigue hasta 41,119
	defb 0fch,00eh	;c518   color 14
	defb 0feh,08fh,012h,06bh,026h	;c51a   linea de 143,18 a 107,38
	defb 06bh,055h	;c51f   sigue hasta 107,85
	defb 08fh,06ch	;c521   sigue hasta 143,108
	defb 08fh,012h	;c523   sigue hasta 143,18
	defb 0f9h,078h,028h,00eh	;c525   rellena desde 120,40 con el color 14
	defb 0fch,00fh	;c529   color 15
	defb 0feh,078h,040h,070h,044h	;c52b   linea de 120,64 a 112,68
	defb 06fh,045h	;c530   sigue hasta 111,69
	defb 071h,045h	;c532   sigue hasta 113,69
	defb 07eh,042h	;c534   sigue hasta 126,66
	defb 086h,044h	;c536   sigue hasta 134,68
	defb 084h,047h	;c538   sigue hasta 132,71
	defb 08ah,045h	;c53a   sigue hasta 138,69
	defb 08ch,045h	;c53c   sigue hasta 140,69
	defb 08ch,041h	;c53e   sigue hasta 140,65
	defb 08eh,03bh	;c540   sigue hasta 142,59
	defb 088h,03dh	;c542   sigue hasta 136,61
	defb 079h,03ah	;c544   sigue hasta 121,58
	defb 077h,039h	;c546   sigue hasta 119,57
	defb 074h,039h	;c548   sigue hasta 116,57
	defb 072h,03ah	;c54a   sigue hasta 114,58
	defb 071h,03ch	;c54c   sigue hasta 113,60
	defb 074h,03dh	;c54e   sigue hasta 116,61
	defb 078h,040h	;c550   sigue hasta 120,64
	defb 0f9h,082h,03fh,00fh	;c552   rellena desde 130,63 con el color 15
	defb 0fch,007h	;c556   color 7
	defb 0feh,06ch,026h,06ch,034h	;c558   linea de 108,38 a 108,52
	defb 08fh,034h	;c55d   sigue hasta 143,52
	defb 08fh,012h	;c55f   sigue hasta 143,18
	defb 06ch,026h	;c561   sigue hasta 108,38
	defb 0f9h,078h,028h,007h	;c563   rellena desde 120,40 con el color 7
	defb 0fch,008h	;c567   color 8
	defb 0feh,078h,03eh,086h,041h	;c569   linea de 120,62 a 134,65
	defb 0ffh	;c56e   fin

; Yamabe. En la pared, «Paciencia»
dibujo_c56f:
	defb 0fch,00eh	;c56f   color 14
	defb 0fah,008h,008h,08fh,077h	;c571   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00fh	;c576   color 15
	defb 0fah,02eh,00eh,067h,027h	;c578   rectangulo lleno de 46,14 a 103,39
	defb 0fah,010h,02ch,028h,045h	;c57d   rectangulo lleno de 16,44 a 40,69
	defb 0fch,001h	;c582   color 1
	defb 0fbh,02eh,00eh,067h,027h	;c584   rectangulo de 46,14 a 103,39
	defb 0fbh,02fh,00fh,066h,026h	;c589   rectangulo de 47,15 a 102,38
	defb 0fbh,010h,02ch,028h,045h	;c58e   rectangulo de 16,44 a 40,69
	defb 0feh,015h,030h,022h,030h	;c593   linea de 21,48 a 34,48
	defb 0feh,016h,033h,021h,033h	;c598   linea de 22,51 a 33,51
	defb 0feh,016h,035h,021h,035h	;c59d   linea de 22,53 a 33,53
	defb 0feh,016h,037h,021h,037h	;c5a2   linea de 22,55 a 33,55
	defb 0feh,016h,039h,021h,039h	;c5a7   linea de 22,57 a 33,57
	defb 0feh,016h,03bh,021h,03bh	;c5ac   linea de 22,59 a 33,59
	defb 0feh,014h,040h,019h,040h	;c5b1   linea de 20,64 a 25,64
	defb 0feh,015h,042h,01bh,042h	;c5b6   linea de 21,66 a 27,66
	defb 0fch,008h	;c5bb   color 8
	defb 0fah,020h,041h,022h,043h	;c5bd   rectangulo lleno de 32,65 a 34,67
	defb 0fch,00dh	;c5c2   color 13
	defb 0fah,023h,069h,072h,06dh	;c5c4   rectangulo lleno de 35,105 a 114,109
	defb 0fah,026h,06dh,06fh,077h	;c5c9   rectangulo lleno de 38,109 a 111,119
	defb 0fch,004h	;c5ce   color 4
	defb 0feh,031h,068h,032h,05ah	;c5d0   linea de 49,104 a 50,90
	defb 035h,04dh	;c5d5   sigue hasta 53,77
	defb 038h,04ah	;c5d7   sigue hasta 56,74
	defb 042h,049h	;c5d9   sigue hasta 66,73
	defb 054h,049h	;c5db   sigue hasta 84,73
	defb 060h,04ah	;c5dd   sigue hasta 96,74
	defb 061h,04dh	;c5df   sigue hasta 97,77
	defb 063h,05ah	;c5e1   sigue hasta 99,90
	defb 064h,068h	;c5e3   sigue hasta 100,104
	defb 031h,068h	;c5e5   sigue hasta 49,104
	defb 0f9h,03ch,050h,004h	;c5e7   rellena desde 60,80 con el color 4
	defb 0fch,00bh	;c5eb   color 11
	defb 0feh,042h,049h,040h,046h	;c5ed   linea de 66,73 a 64,70
	defb 040h,042h	;c5f2   sigue hasta 64,66
	defb 03fh,041h	;c5f4   sigue hasta 63,65
	defb 03fh,03eh	;c5f6   sigue hasta 63,62
	defb 040h,03eh	;c5f8   sigue hasta 64,62
	defb 040h,038h	;c5fa   sigue hasta 64,56
	defb 042h,034h	;c5fc   sigue hasta 66,52
	defb 046h,032h	;c5fe   sigue hasta 70,50
	defb 051h,032h	;c600   sigue hasta 81,50
	defb 055h,034h	;c602   sigue hasta 85,52
	defb 057h,038h	;c604   sigue hasta 87,56
	defb 057h,03eh	;c606   sigue hasta 87,62
	defb 058h,03eh	;c608   sigue hasta 88,62
	defb 058h,041h	;c60a   sigue hasta 88,65
	defb 057h,042h	;c60c   sigue hasta 87,66
	defb 057h,046h	;c60e   sigue hasta 87,70
	defb 054h,049h	;c610   sigue hasta 84,73
	defb 050h,04bh	;c612   sigue hasta 80,75
	defb 04ch,04dh	;c614   sigue hasta 76,77
	defb 049h,04dh	;c616   sigue hasta 73,77
	defb 045h,04bh	;c618   sigue hasta 69,75
	defb 042h,049h	;c61a   sigue hasta 66,73
	defb 0f9h,046h,046h,00bh	;c61c   rellena desde 70,70 con el color 11
	defb 0fch,001h	;c620   color 1
	defb 0feh,040h,03dh,040h,038h	;c622   linea de 64,61 a 64,56
	defb 042h,038h	;c627   sigue hasta 66,56
	defb 042h,03eh	;c629   sigue hasta 66,62
	defb 040h,03dh	;c62b   sigue hasta 64,61
	defb 0f9h,041h,03ch,001h	;c62d   rellena desde 65,60 con el color 1
	defb 0feh,055h,03eh,055h,038h	;c631   linea de 85,62 a 85,56
	defb 057h,038h	;c636   sigue hasta 87,56
	defb 057h,03dh	;c638   sigue hasta 87,61
	defb 055h,03eh	;c63a   sigue hasta 85,62
	defb 0f9h,056h,03ch,001h	;c63c   rellena desde 86,60 con el color 1
	defb 0feh,044h,03ch,048h,03ch	;c640   linea de 68,60 a 72,60
	defb 045h,03bh	;c645   sigue hasta 69,59
	defb 044h,03ch	;c647   sigue hasta 68,60
	defb 0feh,04fh,03ch,053h,03ch	;c649   linea de 79,60 a 83,60
	defb 052h,03bh	;c64e   sigue hasta 82,59
	defb 04fh,03ch	;c650   sigue hasta 79,60
	defb 0feh,049h,043h,049h,044h	;c652   linea de 73,67 a 73,68
	defb 04dh,044h	;c657   sigue hasta 77,68
	defb 04dh,043h	;c659   sigue hasta 77,67
	defb 0feh,049h,047h,04dh,047h	;c65b   linea de 73,71 a 77,71
	defb 0fdh,04bh,049h	;c660   punto en 75,73
	defb 0feh,04ah,044h,047h,046h	;c663   linea de 74,68 a 71,70
	defb 044h,042h	;c668   sigue hasta 68,66
	defb 0feh,04ch,044h,04fh,046h	;c66a   linea de 76,68 a 79,70
	defb 053h,042h	;c66f   sigue hasta 83,66
	defb 0feh,044h,03eh,048h,03eh	;c671   linea de 68,62 a 72,62
	defb 0feh,04fh,03eh,053h,03eh	;c676   linea de 79,62 a 83,62
	defb 0fah,045h,03eh,047h,03fh	;c67b   rectangulo lleno de 69,62 a 71,63
	defb 0fah,050h,03eh,052h,03fh	;c680   rectangulo lleno de 80,62 a 82,63
	defb 0fch,00fh	;c685   color 15
	defb 0feh,047h,04dh,04ah,053h	;c687   linea de 71,77 a 74,83
	defb 04fh,04dh	;c68c   sigue hasta 79,77
	defb 047h,04dh	;c68e   sigue hasta 71,77
	defb 0f9h,04ah,050h,00fh	;c690   rellena desde 74,80 con el color 15
	defb 0fch,007h	;c694   color 7
	defb 0feh,03fh,04bh,03eh,04dh	;c696   linea de 63,75 a 62,77
	defb 042h,04eh	;c69b   sigue hasta 66,78
	defb 03fh,050h	;c69d   sigue hasta 63,80
	defb 04ah,057h	;c69f   sigue hasta 74,87
	defb 057h,04fh	;c6a1   sigue hasta 87,79
	defb 055h,04dh	;c6a3   sigue hasta 85,77
	defb 058h,04ch	;c6a5   sigue hasta 88,76
	defb 056h,04ah	;c6a7   sigue hasta 86,74
	defb 0feh,039h,05ah,038h,068h	;c6a9   linea de 57,90 a 56,104
	defb 0feh,05ah,05ah,05bh,068h	;c6ae   linea de 90,90 a 91,104
	defb 0fch,00ah	;c6b3   color 10
	defb 0fah,03bh,04ah,03fh,04bh	;c6b5   rectangulo lleno de 59,74 a 63,75
	defb 0fah,058h,04ah,05ch,04bh	;c6ba   rectangulo lleno de 88,74 a 92,75
	defb 0fah,049h,05ch,04ah,05dh	;c6bf   rectangulo lleno de 73,92 a 74,93
	defb 0fah,049h,064h,04ah,065h	;c6c4   rectangulo lleno de 73,100 a 74,101
	defb 0fch,00dh	;c6c9   color 13
	defb 0feh,08fh,06eh,07bh,06eh	;c6cb   linea de 143,110 a 123,110
	defb 07ch,077h	;c6d0   sigue hasta 124,119
	defb 08fh,077h	;c6d2   sigue hasta 143,119
	defb 08fh,06eh	;c6d4   sigue hasta 143,110
	defb 0f9h,082h,073h,00dh	;c6d6   rellena desde 130,115 con el color 13
	defb 0fch,00ch	;c6da   color 12
	defb 0feh,086h,06dh,089h,057h	;c6dc   linea de 134,109 a 137,87
	defb 08eh,049h	;c6e1   sigue hasta 142,73
	defb 08bh,057h	;c6e3   sigue hasta 139,87
	defb 089h,06dh	;c6e5   sigue hasta 137,109
	defb 086h,06dh	;c6e7   sigue hasta 134,109
	defb 0f9h,089h,05fh,00ch	;c6e9   rellena desde 137,95 con el color 12
	defb 0feh,089h,06dh,086h,058h	;c6ed   linea de 137,109 a 134,88
	defb 07eh,044h	;c6f2   sigue hasta 126,68
	defb 082h,053h	;c6f4   sigue hasta 130,83
	defb 086h,06dh	;c6f6   sigue hasta 134,109
	defb 089h,06dh	;c6f8   sigue hasta 137,109
	defb 0f9h,085h,05ah,00ch	;c6fa   rellena desde 133,90 con el color 12
	defb 0feh,086h,06dh,081h,05ch	;c6fe   linea de 134,109 a 129,92
	defb 07ah,050h	;c703   sigue hasta 122,80
	defb 083h,06dh	;c705   sigue hasta 131,109
	defb 086h,06dh	;c707   sigue hasta 134,109
	defb 0f9h,080h,05eh,00ch	;c709   rellena desde 128,94 con el color 12
	defb 0feh,083h,06dh,07bh,05eh	;c70d   linea de 131,109 a 123,94
	defb 080h,06dh	;c712   sigue hasta 128,109
	defb 083h,06dh	;c714   sigue hasta 131,109
	defb 0f9h,07fh,066h,00ch	;c716   rellena desde 127,102 con el color 12
	defb 0feh,089h,06dh,08eh,061h	;c71a   linea de 137,109 a 142,97
	defb 08bh,06dh	;c71f   sigue hasta 139,109
	defb 089h,06dh	;c721   sigue hasta 137,109
	defb 0fch,00eh	;c723   color 14
	defb 0feh,026h,06eh,070h,06eh	;c725   linea de 38,110 a 112,110
	defb 0fch,001h	;c72a   color 1
	defb 0feh,03ch,015h,03dh,016h	;c72c   linea de 60,21 a 61,22
	defb 045h,015h	;c731   sigue hasta 69,21
	defb 042h,01ah	;c733   sigue hasta 66,26
	defb 041h,01ah	;c735   sigue hasta 65,26
	defb 0feh,040h,016h,03fh,019h	;c737   linea de 64,22 a 63,25
	defb 03dh,01ah	;c73c   sigue hasta 61,26
	defb 0feh,03dh,018h,041h,019h	;c73e   linea de 61,24 a 65,25
	defb 0feh,03ch,01ch,03bh,01fh	;c743   linea de 60,28 a 59,31
	defb 0feh,03eh,01ch,040h,01fh	;c748   linea de 62,28 a 64,31
	defb 045h,020h	;c74d   sigue hasta 69,32
	defb 044h,01fh	;c74f   sigue hasta 68,31
	defb 0feh,042h,01ch,043h,01eh	;c751   linea de 66,28 a 67,30
	defb 0feh,045h,01ch,047h,01eh	;c756   linea de 69,28 a 71,30
	defb 0feh,04bh,017h,050h,016h	;c75b   linea de 75,23 a 80,22
	defb 0feh,04dh,017h,04bh,019h	;c760   linea de 77,23 a 75,25
	defb 04bh,01dh	;c765   sigue hasta 75,29
	defb 0feh,04bh,01ah,051h,019h	;c767   linea de 75,26 a 81,25
	defb 051h,01fh	;c76c   sigue hasta 81,31
	defb 050h,01fh	;c76e   sigue hasta 80,31
	defb 0feh,04dh,01ah,04dh,01dh	;c770   linea de 77,26 a 77,29
	defb 0feh,04fh,019h,04fh,01eh	;c775   linea de 79,25 a 79,30
	defb 0feh,052h,018h,058h,018h	;c77a   linea de 82,24 a 88,24
	defb 0feh,056h,014h,056h,01dh	;c77f   linea de 86,20 a 86,29
	defb 055h,01fh	;c784   sigue hasta 85,31
	defb 053h,023h	;c786   sigue hasta 83,35
	defb 050h,022h	;c788   sigue hasta 80,34
	defb 0feh,053h,01bh,054h,01dh	;c78a   linea de 83,27 a 84,29
	defb 0ffh	;c78f   fin

; La estación de Kushiro
dibujo_c790:
	defb 0fch,007h	;c790   color 7
	defb 0fah,008h,008h,08fh,077h	;c792   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00fh	;c797   color 15
	defb 0fah,008h,01dh,08fh,077h	;c799   rectangulo lleno de 8,29 a 143,119
	defb 0fch,005h	;c79e   color 5
	defb 0fah,00bh,02dh,013h,037h	;c7a0   rectangulo lleno de 11,45 a 19,55
	defb 0fah,015h,02dh,01dh,037h	;c7a5   rectangulo lleno de 21,45 a 29,55
	defb 0fah,01fh,02dh,027h,037h	;c7aa   rectangulo lleno de 31,45 a 39,55
	defb 0fah,029h,02dh,031h,037h	;c7af   rectangulo lleno de 41,45 a 49,55
	defb 0fah,033h,02dh,03bh,037h	;c7b4   rectangulo lleno de 51,45 a 59,55
	defb 0fah,03dh,02dh,045h,037h	;c7b9   rectangulo lleno de 61,45 a 69,55
	defb 0fah,047h,02dh,04fh,037h	;c7be   rectangulo lleno de 71,45 a 79,55
	defb 0fah,051h,02dh,059h,037h	;c7c3   rectangulo lleno de 81,45 a 89,55
	defb 0fah,05bh,02dh,063h,037h	;c7c8   rectangulo lleno de 91,45 a 99,55
	defb 0fah,065h,02dh,06dh,037h	;c7cd   rectangulo lleno de 101,45 a 109,55
	defb 0fah,06fh,02dh,077h,037h	;c7d2   rectangulo lleno de 111,45 a 119,55
	defb 0fah,079h,02dh,081h,037h	;c7d7   rectangulo lleno de 121,45 a 129,55
	defb 0fah,083h,02dh,08bh,037h	;c7dc   rectangulo lleno de 131,45 a 139,55
	defb 0fah,008h,02dh,009h,037h	;c7e1   rectangulo lleno de 8,45 a 9,55
	defb 0fah,08dh,02dh,08fh,037h	;c7e6   rectangulo lleno de 141,45 a 143,55
	defb 0fah,008h,046h,009h,050h	;c7eb   rectangulo lleno de 8,70 a 9,80
	defb 0fah,00bh,046h,013h,050h	;c7f0   rectangulo lleno de 11,70 a 19,80
	defb 0fah,015h,046h,01dh,050h	;c7f5   rectangulo lleno de 21,70 a 29,80
	defb 0fah,01fh,046h,027h,050h	;c7fa   rectangulo lleno de 31,70 a 39,80
	defb 0fah,029h,046h,031h,050h	;c7ff   rectangulo lleno de 41,70 a 49,80
	defb 0fah,033h,046h,03bh,050h	;c804   rectangulo lleno de 51,70 a 59,80
	defb 0fah,03dh,046h,045h,050h	;c809   rectangulo lleno de 61,70 a 69,80
	defb 0fah,047h,046h,04fh,050h	;c80e   rectangulo lleno de 71,70 a 79,80
	defb 0fah,051h,046h,059h,050h	;c813   rectangulo lleno de 81,70 a 89,80
	defb 0fah,05bh,046h,063h,050h	;c818   rectangulo lleno de 91,70 a 99,80
	defb 0fah,065h,046h,06dh,050h	;c81d   rectangulo lleno de 101,70 a 109,80
	defb 0fah,06fh,046h,077h,050h	;c822   rectangulo lleno de 111,70 a 119,80
	defb 0fah,079h,046h,081h,050h	;c827   rectangulo lleno de 121,70 a 129,80
	defb 0fah,083h,046h,08bh,050h	;c82c   rectangulo lleno de 131,70 a 139,80
	defb 0fah,08dh,046h,08fh,050h	;c831   rectangulo lleno de 141,70 a 143,80
	defb 0fch,00eh	;c836   color 14
	defb 0fah,008h,06eh,08fh,077h	;c838   rectangulo lleno de 8,110 a 143,119
	defb 0fah,008h,054h,04bh,05ah	;c83d   rectangulo lleno de 8,84 a 75,90
	defb 0fch,001h	;c842   color 1
	defb 0fah,014h,063h,027h,06dh	;c844   rectangulo lleno de 20,99 a 39,109
	defb 0fah,02ch,063h,03fh,06dh	;c849   rectangulo lleno de 44,99 a 63,109
	defb 0fah,057h,063h,08eh,06dh	;c84e   rectangulo lleno de 87,99 a 142,109
	defb 0fch,00eh	;c853   color 14
	defb 0fah,021h,00ah,070h,01dh	;c855   rectangulo lleno de 33,10 a 112,29
	defb 0feh,021h,01dh,070h,01dh	;c85a   linea de 33,29 a 112,29
	defb 0fch,001h	;c85f   color 1
	defb 0feh,02fh,013h,033h,00dh	;c861   linea de 47,19 a 51,13
	defb 036h,010h	;c866   sigue hasta 54,16
	defb 0feh,031h,011h,035h,011h	;c868   linea de 49,17 a 53,17
	defb 0feh,031h,013h,035h,013h	;c86d   linea de 49,19 a 53,19
	defb 0feh,033h,011h,033h,019h	;c872   linea de 51,17 a 51,25
	defb 0feh,031h,016h,031h,019h	;c877   linea de 49,22 a 49,25
	defb 0feh,035h,016h,035h,019h	;c87c   linea de 53,22 a 53,25
	defb 0feh,030h,019h,036h,019h	;c881   linea de 48,25 a 54,25
	defb 0feh,038h,00eh,038h,019h	;c886   linea de 56,14 a 56,25
	defb 0feh,03ah,00eh,03ah,019h	;c88b   linea de 58,14 a 58,25
	defb 0feh,03ch,00eh,03ch,019h	;c890   linea de 60,14 a 60,25
	defb 0fbh,041h,00dh,045h,012h	;c895   rectangulo de 65,13 a 69,18
	defb 0feh,043h,012h,043h,019h	;c89a   linea de 67,18 a 67,25
	defb 0feh,043h,017h,046h,017h	;c89f   linea de 67,23 a 70,23
	defb 0feh,041h,016h,041h,019h	;c8a4   linea de 65,22 a 65,25
	defb 0feh,041h,019h,046h,019h	;c8a9   linea de 65,25 a 70,25
	defb 0feh,047h,011h,04ah,00dh	;c8ae   linea de 71,17 a 74,13
	defb 04eh,00dh	;c8b3   sigue hasta 78,13
	defb 047h,015h	;c8b5   sigue hasta 71,21
	defb 0feh,049h,00fh,050h,015h	;c8b7   linea de 73,15 a 80,21
	defb 0fbh,049h,014h,04eh,019h	;c8bc   rectangulo de 73,20 a 78,25
	defb 0feh,058h,00dh,053h,00dh	;c8c1   linea de 88,13 a 83,13
	defb 053h,014h	;c8c6   sigue hasta 83,20
	defb 058h,014h	;c8c8   sigue hasta 88,20
	defb 058h,019h	;c8ca   sigue hasta 88,25
	defb 057h,019h	;c8cc   sigue hasta 87,25
	defb 0feh,056h,00dh,056h,014h	;c8ce   linea de 86,13 a 86,20
	defb 0feh,053h,00fh,058h,00fh	;c8d3   linea de 83,15 a 88,15
	defb 0feh,053h,011h,058h,011h	;c8d8   linea de 83,17 a 88,17
	defb 0feh,052h,017h,056h,017h	;c8dd   linea de 82,23 a 86,23
	defb 0fbh,05bh,00dh,060h,011h	;c8e2   rectangulo de 91,13 a 96,17
	defb 0feh,05bh,011h,05bh,019h	;c8e7   linea de 91,17 a 91,25
	defb 0feh,05bh,013h,05eh,017h	;c8ec   linea de 91,19 a 94,23
	defb 061h,019h	;c8f1   sigue hasta 97,25
	defb 0fch,009h	;c8f3   color 9
	defb 0fah,04bh,054h,08fh,05eh	;c8f5   rectangulo lleno de 75,84 a 143,94
	defb 0ffh	;c8fa   fin

; Okawacho: la vecina, y la mujer de Masuda
dibujo_c8fb:
	defb 0fch,007h	;c8fb   color 7
	defb 0fah,008h,008h,08fh,077h	;c8fd   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00bh	;c902   color 11
	defb 0fah,008h,046h,08fh,077h	;c904   rectangulo lleno de 8,70 a 143,119
	defb 0fch,00fh	;c909   color 15
	defb 0feh,037h,028h,037h,04dh	;c90b   linea de 55,40 a 55,77
	defb 04dh,046h	;c910   sigue hasta 77,70
	defb 04dh,02ch	;c912   sigue hasta 77,44
	defb 037h,028h	;c914   sigue hasta 55,40
	defb 0f9h,03ch,032h,00fh	;c916   rellena desde 60,50 con el color 15
	defb 0fch,00ch	;c91a   color 12
	defb 0feh,037h,01bh,037h,028h	;c91c   linea de 55,27 a 55,40
	defb 04dh,02ch	;c921   sigue hasta 77,44
	defb 051h,02ch	;c923   sigue hasta 81,44
	defb 049h,01eh	;c925   sigue hasta 73,30
	defb 037h,01bh	;c927   sigue hasta 55,27
	defb 0f9h,03ch,023h,00ch	;c929   rellena desde 60,35 con el color 12
	defb 0fch,001h	;c92d   color 1
	defb 0feh,040h,03ch,040h,04ah	;c92f   linea de 64,60 a 64,74
	defb 047h,048h	;c934   sigue hasta 71,72
	defb 047h,03ch	;c936   sigue hasta 71,60
	defb 040h,03ch	;c938   sigue hasta 64,60
	defb 0f9h,042h,041h,001h	;c93a   rellena desde 66,65 con el color 1
	defb 0fch,00eh	;c93e   color 14
	defb 0feh,008h,01fh,037h,028h	;c940   linea de 8,31 a 55,40
	defb 037h,053h	;c945   sigue hasta 55,83
	defb 008h,070h	;c947   sigue hasta 8,112
	defb 008h,01fh	;c949   sigue hasta 8,31
	defb 0fah,008h,028h,037h,053h	;c94b   rectangulo lleno de 8,40 a 55,83
	defb 0f9h,00ah,023h,00eh	;c950   rellena desde 10,35 con el color 14
	defb 0f9h,00ah,064h,00eh	;c954   rellena desde 10,100 con el color 14
	defb 0fch,009h	;c958   color 9
	defb 0feh,008h,01fh,037h,028h	;c95a   linea de 8,31 a 55,40
	defb 03eh,029h	;c95f   sigue hasta 62,41
	defb 02eh,008h	;c961   sigue hasta 46,8
	defb 008h,008h	;c963   sigue hasta 8,8
	defb 008h,01fh	;c965   sigue hasta 8,31
	defb 0f9h,014h,014h,009h	;c967   rellena desde 20,20 con el color 9
	defb 0fch,00fh	;c96b   color 15
	defb 0feh,028h,046h,028h,063h	;c96d   linea de 40,70 a 40,99
	defb 038h,063h	;c972   sigue hasta 56,99
	defb 040h,060h	;c974   sigue hasta 64,96
	defb 040h,04ah	;c976   sigue hasta 64,74
	defb 034h,04ah	;c978   sigue hasta 52,74
	defb 034h,045h	;c97a   sigue hasta 52,69
	defb 02dh,046h	;c97c   sigue hasta 45,70
	defb 028h,046h	;c97e   sigue hasta 40,70
	defb 0f9h,032h,055h,00fh	;c980   rellena desde 50,85 con el color 15
	defb 0fch,00eh	;c984   color 14
	defb 0feh,02ah,04dh,037h,04dh	;c986   linea de 42,77 a 55,77
	defb 037h,063h	;c98b   sigue hasta 55,99
	defb 0feh,02ah,04bh,034h,04ah	;c98d   linea de 42,75 a 52,74
	defb 0feh,037h,04dh,040h,04bh	;c992   linea de 55,77 a 64,75
	defb 0fch,00eh	;c997   color 14
	defb 0feh,08bh,008h,065h,013h	;c999   linea de 139,8 a 101,19
	defb 065h,05ah	;c99e   sigue hasta 101,90
	defb 08fh,071h	;c9a0   sigue hasta 143,113
	defb 08fh,008h	;c9a2   sigue hasta 143,8
	defb 08bh,008h	;c9a4   sigue hasta 139,8
	defb 0fah,065h,013h,08fh,05ah	;c9a6   rectangulo lleno de 101,19 a 143,90
	defb 0f9h,08ch,00ah,00eh	;c9ab   rellena desde 140,10 con el color 14
	defb 0f9h,078h,05fh,00eh	;c9af   rellena desde 120,95 con el color 14
	defb 0fch,00dh	;c9b3   color 13
	defb 0feh,08fh,008h,06fh,008h	;c9b5   linea de 143,8 a 111,8
	defb 065h,013h	;c9ba   sigue hasta 101,19
	defb 065h,024h	;c9bc   sigue hasta 101,36
	defb 08fh,01fh	;c9be   sigue hasta 143,31
	defb 08fh,008h	;c9c0   sigue hasta 143,8
	defb 0f9h,078h,00ah,00dh	;c9c2   rellena desde 120,10 con el color 13
	defb 0fch,00dh	;c9c6   color 13
	defb 0feh,010h,077h,011h,067h	;c9c8   linea de 16,119 a 17,103
	defb 015h,060h	;c9cd   sigue hasta 21,96
	defb 012h,05ah	;c9cf   sigue hasta 18,90
	defb 011h,051h	;c9d1   sigue hasta 17,81
	defb 012h,047h	;c9d3   sigue hasta 18,71
	defb 017h,042h	;c9d5   sigue hasta 23,66
	defb 028h,042h	;c9d7   sigue hasta 40,66
	defb 02bh,044h	;c9d9   sigue hasta 43,68
	defb 02bh,05eh	;c9db   sigue hasta 43,94
	defb 029h,060h	;c9dd   sigue hasta 41,96
	defb 02ah,077h	;c9df   sigue hasta 42,119
	defb 010h,077h	;c9e1   sigue hasta 16,119
	defb 0f9h,014h,050h,00dh	;c9e3   rellena desde 20,80 con el color 13
	defb 0fch,00bh	;c9e7   color 11
	defb 0feh,017h,042h,014h,03eh	;c9e9   linea de 23,66 a 20,62
	defb 011h,036h	;c9ee   sigue hasta 17,54
	defb 012h,02fh	;c9f0   sigue hasta 18,47
	defb 011h,02dh	;c9f2   sigue hasta 17,45
	defb 013h,028h	;c9f4   sigue hasta 19,40
	defb 017h,027h	;c9f6   sigue hasta 23,39
	defb 018h,029h	;c9f8   sigue hasta 24,41
	defb 01dh,027h	;c9fa   sigue hasta 29,39
	defb 026h,02ah	;c9fc   sigue hasta 38,42
	defb 02bh,033h	;c9fe   sigue hasta 43,51
	defb 02ah,037h	;ca00   sigue hasta 42,55
	defb 02ah,03dh	;ca02   sigue hasta 42,61
	defb 028h,042h	;ca04   sigue hasta 40,66
	defb 023h,045h	;ca06   sigue hasta 35,69
	defb 01ah,042h	;ca08   sigue hasta 26,66
	defb 017h,042h	;ca0a   sigue hasta 23,66
	defb 0f9h,01eh,032h,00bh	;ca0c   rellena desde 30,50 con el color 11
	defb 0fch,001h	;ca10   color 1
	defb 0feh,014h,03eh,011h,036h	;ca12   linea de 20,62 a 17,54
	defb 012h,02fh	;ca17   sigue hasta 18,47
	defb 011h,02dh	;ca19   sigue hasta 17,45
	defb 013h,028h	;ca1b   sigue hasta 19,40
	defb 017h,027h	;ca1d   sigue hasta 23,39
	defb 018h,029h	;ca1f   sigue hasta 24,41
	defb 01dh,027h	;ca21   sigue hasta 29,39
	defb 026h,02ah	;ca23   sigue hasta 38,42
	defb 02bh,033h	;ca25   sigue hasta 43,51
	defb 022h,02fh	;ca27   sigue hasta 34,47
	defb 01ch,031h	;ca29   sigue hasta 28,49
	defb 018h,036h	;ca2b   sigue hasta 24,54
	defb 014h,03eh	;ca2d   sigue hasta 20,62
	defb 0f9h,01bh,02dh,001h	;ca2f   rellena desde 27,45 con el color 1
	defb 0feh,01ah,039h,01ch,037h	;ca33   linea de 26,57 a 28,55
	defb 01eh,038h	;ca38   sigue hasta 30,56
	defb 0feh,024h,036h,025h,035h	;ca3a   linea de 36,54 a 37,53
	defb 027h,036h	;ca3f   sigue hasta 39,54
	defb 0fch,009h	;ca41   color 9
	defb 0feh,01dh,03eh,020h,041h	;ca43   linea de 29,62 a 32,65
	defb 024h,041h	;ca48   sigue hasta 36,65
	defb 026h,03dh	;ca4a   sigue hasta 38,61
	defb 01dh,03eh	;ca4c   sigue hasta 29,62
	defb 0f9h,023h,040h,009h	;ca4e   rellena desde 35,64 con el color 9
	defb 0fch,006h	;ca52   color 6
	defb 0feh,04bh,077h,04ch,06eh	;ca54   linea de 75,119 a 76,110
	defb 04fh,064h	;ca59   sigue hasta 79,100
	defb 058h,067h	;ca5b   sigue hasta 88,103
	defb 06ch,065h	;ca5d   sigue hasta 108,101
	defb 070h,06dh	;ca5f   sigue hasta 112,109
	defb 071h,077h	;ca61   sigue hasta 113,119
	defb 04bh,077h	;ca63   sigue hasta 75,119
	defb 0f9h,05ah,06eh,006h	;ca65   rellena desde 90,110 con el color 6
	defb 0fch,00bh	;ca69   color 11
	defb 0feh,059h,03dh,060h,03ch	;ca6b   linea de 89,61 a 96,60
	defb 05dh,037h	;ca70   sigue hasta 93,55
	defb 05bh,02fh	;ca72   sigue hasta 91,47
	defb 05ch,02ch	;ca74   sigue hasta 92,44
	defb 05ch,020h	;ca76   sigue hasta 92,32
	defb 05eh,01dh	;ca78   sigue hasta 94,29
	defb 069h,017h	;ca7a   sigue hasta 105,23
	defb 076h,017h	;ca7c   sigue hasta 118,23
	defb 07dh,020h	;ca7e   sigue hasta 125,32
	defb 07eh,02dh	;ca80   sigue hasta 126,45
	defb 07ch,031h	;ca82   sigue hasta 124,49
	defb 081h,035h	;ca84   sigue hasta 129,53
	defb 080h,03bh	;ca86   sigue hasta 128,59
	defb 07bh,041h	;ca88   sigue hasta 123,65
	defb 076h,042h	;ca8a   sigue hasta 118,66
	defb 07dh,045h	;ca8c   sigue hasta 125,69
	defb 07ch,048h	;ca8e   sigue hasta 124,72
	defb 075h,047h	;ca90   sigue hasta 117,71
	defb 073h,042h	;ca92   sigue hasta 115,66
	defb 070h,03fh	;ca94   sigue hasta 112,63
	defb 06ch,03dh	;ca96   sigue hasta 108,61
	defb 067h,03fh	;ca98   sigue hasta 103,63
	defb 05dh,03fh	;ca9a   sigue hasta 93,63
	defb 059h,03dh	;ca9c   sigue hasta 89,61
	defb 0f9h,064h,028h,00bh	;ca9e   rellena desde 100,40 con el color 11
	defb 0fch,00fh	;caa2   color 15
	defb 0feh,04fh,064h,04ch,056h	;caa4   linea de 79,100 a 76,86
	defb 04ch,053h	;caa9   sigue hasta 76,83
	defb 049h,04eh	;caab   sigue hasta 73,78
	defb 048h,04bh	;caad   sigue hasta 72,75
	defb 050h,03fh	;caaf   sigue hasta 80,63
	defb 059h,03dh	;cab1   sigue hasta 89,61
	defb 06ch,03dh	;cab3   sigue hasta 108,61
	defb 070h,03fh	;cab5   sigue hasta 112,63
	defb 073h,042h	;cab7   sigue hasta 115,66
	defb 077h,04eh	;cab9   sigue hasta 119,78
	defb 078h,055h	;cabb   sigue hasta 120,85
	defb 074h,05ah	;cabd   sigue hasta 116,90
	defb 06fh,05ch	;cabf   sigue hasta 111,92
	defb 06ch,065h	;cac1   sigue hasta 108,101
	defb 058h,067h	;cac3   sigue hasta 88,103
	defb 04fh,064h	;cac5   sigue hasta 79,100
	defb 0f9h,05ah,050h,00fh	;cac7   rellena desde 90,80 con el color 15
	defb 0feh,05ch,02ch,057h,02ah	;cacb   linea de 92,44 a 87,42
	defb 057h,021h	;cad0   sigue hasta 87,33
	defb 05dh,01bh	;cad2   sigue hasta 93,27
	defb 069h,017h	;cad4   sigue hasta 105,23
	defb 076h,017h	;cad6   sigue hasta 118,23
	defb 080h,020h	;cad8   sigue hasta 128,32
	defb 080h,031h	;cada   sigue hasta 128,49
	defb 076h,034h	;cadc   sigue hasta 118,52
	defb 079h,02dh	;cade   sigue hasta 121,45
	defb 078h,027h	;cae0   sigue hasta 120,39
	defb 06dh,020h	;cae2   sigue hasta 109,32
	defb 064h,01fh	;cae4   sigue hasta 100,31
	defb 05fh,023h	;cae6   sigue hasta 95,35
	defb 05eh,027h	;cae8   sigue hasta 94,39
	defb 05ch,02ch	;caea   sigue hasta 92,44
	defb 0f9h,06eh,01bh,00fh	;caec   rellena desde 110,27 con el color 15
	defb 0fch,001h	;caf0   color 1
	defb 0feh,05eh,027h,063h,023h	;caf2   linea de 94,39 a 99,35
	defb 06ah,01fh	;caf7   sigue hasta 106,31
	defb 064h,01fh	;caf9   sigue hasta 100,31
	defb 05fh,023h	;cafb   sigue hasta 95,35
	defb 05eh,027h	;cafd   sigue hasta 94,39
	defb 0f9h,061h,023h,001h	;caff   rellena desde 97,35 con el color 1
	defb 0feh,072h,022h,071h,027h	;cb03   linea de 114,34 a 113,39
	defb 073h,02fh	;cb08   sigue hasta 115,47
	defb 076h,034h	;cb0a   sigue hasta 118,52
	defb 079h,02dh	;cb0c   sigue hasta 121,45
	defb 078h,027h	;cb0e   sigue hasta 120,39
	defb 072h,022h	;cb10   sigue hasta 114,34
	defb 0f9h,075h,02ah,001h	;cb12   rellena desde 117,42 con el color 1
	defb 0feh,061h,02ah,063h,02ah	;cb16   linea de 97,42 a 99,42
	defb 065h,02bh	;cb1b   sigue hasta 101,43
	defb 0feh,06dh,02dh,070h,02eh	;cb1d   linea de 109,45 a 112,46
	defb 071h,02fh	;cb22   sigue hasta 113,47
	defb 0fdh,065h,032h	;cb24   punto en 101,50
	defb 0fch,009h	;cb27   color 9
	defb 0feh,063h,035h,063h,037h	;cb29   linea de 99,53 a 99,55
	defb 066h,036h	;cb2e   sigue hasta 102,54
	defb 063h,035h	;cb30   sigue hasta 99,53
	defb 0f9h,064h,036h,009h	;cb32   rellena desde 100,54 con el color 9
	defb 0fch,001h	;cb36   color 1
	defb 0fdh,079h,039h	;cb38   punto en 121,57
	defb 0fdh,07dh,03bh	;cb3b   punto en 125,59
	defb 0feh,076h,03ch,077h,03dh	;cb3e   linea de 118,60 a 119,61
	defb 0fch,003h	;cb43   color 3
	defb 0feh,054h,03eh,05bh,04ah	;cb45   linea de 84,62 a 91,74
	defb 04ch,056h	;cb4a   sigue hasta 76,86
	defb 04ch,059h	;cb4c   sigue hasta 76,89
	defb 05dh,04dh	;cb4e   sigue hasta 93,77
	defb 06eh,05ch	;cb50   sigue hasta 110,92
	defb 06fh,05ah	;cb52   sigue hasta 111,90
	defb 061h,04bh	;cb54   sigue hasta 97,75
	defb 06fh,040h	;cb56   sigue hasta 111,64
	defb 06ch,03eh	;cb58   sigue hasta 108,62
	defb 05eh,048h	;cb5a   sigue hasta 94,72
	defb 057h,03eh	;cb5c   sigue hasta 87,62
	defb 054h,03eh	;cb5e   sigue hasta 84,62
	defb 0f9h,05eh,04ah,003h	;cb60   rellena desde 94,74 con el color 3
	defb 0fch,001h	;cb64   color 1
	defb 0feh,076h,034h,072h,039h	;cb66   linea de 118,52 a 114,57
	defb 06dh,03ch	;cb6b   sigue hasta 109,60
	defb 0fch,00bh	;cb6d   color 11
	defb 0feh,019h,066h,01dh,069h	;cb6f   linea de 25,102 a 29,105
	defb 021h,068h	;cb74   sigue hasta 33,104
	defb 01fh,063h	;cb76   sigue hasta 31,99
	defb 019h,066h	;cb78   sigue hasta 25,102
	defb 0f9h,01fh,068h,00bh	;cb7a   rellena desde 31,104 con el color 11
	defb 0feh,018h,051h,020h,062h	;cb7e   linea de 24,81 a 32,98
	defb 0feh,018h,063h,019h,066h	;cb83   linea de 24,99 a 25,102
	defb 0ffh	;cb88   fin

; La estación de Abashiri
dibujo_cb89:
	defb 0fch,005h	;cb89   color 5
	defb 0fah,008h,008h,08fh,077h	;cb8b   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00fh	;cb90   color 15
	defb 0feh,008h,037h,028h,031h	;cb92   linea de 8,55 a 40,49
	defb 028h,01bh	;cb97   sigue hasta 40,27
	defb 062h,008h	;cb99   sigue hasta 98,8
	defb 08fh,008h	;cb9b   sigue hasta 143,8
	defb 08fh,077h	;cb9d   sigue hasta 143,119
	defb 008h,077h	;cb9f   sigue hasta 8,119
	defb 008h,037h	;cba1   sigue hasta 8,55
	defb 0fah,008h,038h,08fh,077h	;cba3   rectangulo lleno de 8,56 a 143,119
	defb 0fah,026h,01bh,08fh,037h	;cba8   rectangulo lleno de 38,27 a 143,55
	defb 0f9h,01eh,035h,00fh	;cbad   rellena desde 30,53 con el color 15
	defb 0f9h,050h,014h,00fh	;cbb1   rellena desde 80,20 con el color 15
	defb 0fch,001h	;cbb5   color 1
	defb 0feh,028h,031h,08fh,01dh	;cbb7   linea de 40,49 a 143,29
	defb 0feh,040h,034h,040h,04ah	;cbbc   linea de 64,52 a 64,74
	defb 08fh,047h	;cbc1   sigue hasta 143,71
	defb 08fh,028h	;cbc3   sigue hasta 143,40
	defb 040h,034h	;cbc5   sigue hasta 64,52
	defb 053h,034h	;cbc7   sigue hasta 83,52
	defb 0f9h,050h,03ch,001h	;cbc9   rellena desde 80,60 con el color 1
	defb 0fch,00eh	;cbcd   color 14
	defb 0feh,040h,034h,040h,04ah	;cbcf   linea de 64,52 a 64,74
	defb 053h,049h	;cbd4   sigue hasta 83,73
	defb 053h,034h	;cbd6   sigue hasta 83,52
	defb 040h,034h	;cbd8   sigue hasta 64,52
	defb 0f9h,046h,03ch,00eh	;cbda   rellena desde 70,60 con el color 14
	defb 0feh,040h,034h,053h,034h	;cbde   linea de 64,52 a 83,52
	defb 08fh,02fh	;cbe3   sigue hasta 143,47
	defb 08fh,028h	;cbe5   sigue hasta 143,40
	defb 040h,034h	;cbe7   sigue hasta 64,52
	defb 0f9h,05ah,032h,00eh	;cbe9   rellena desde 90,50 con el color 14
	defb 0feh,060h,031h,060h,049h	;cbed   linea de 96,49 a 96,73
	defb 065h,049h	;cbf2   sigue hasta 101,73
	defb 065h,033h	;cbf4   sigue hasta 101,51
	defb 060h,031h	;cbf6   sigue hasta 96,49
	defb 0f9h,064h,037h,00eh	;cbf8   rellena desde 100,55 con el color 14
	defb 0feh,080h,02ch,080h,048h	;cbfc   linea de 128,44 a 128,72
	defb 087h,047h	;cc01   sigue hasta 135,71
	defb 087h,030h	;cc03   sigue hasta 135,48
	defb 080h,02ch	;cc05   sigue hasta 128,44
	defb 0f9h,084h,032h,00eh	;cc07   rellena desde 132,50 con el color 14
	defb 0fch,00fh	;cc0b   color 15
	defb 0feh,059h,032h,059h,049h	;cc0d   linea de 89,50 a 89,73
	defb 05fh,049h	;cc12   sigue hasta 95,73
	defb 05fh,031h	;cc14   sigue hasta 95,49
	defb 059h,032h	;cc16   sigue hasta 89,50
	defb 0f9h,05eh,03ch,00fh	;cc18   rellena desde 94,60 con el color 15
	defb 0feh,075h,02eh,075h,048h	;cc1c   linea de 117,46 a 117,72
	defb 07fh,048h	;cc21   sigue hasta 127,72
	defb 07fh,02ch	;cc23   sigue hasta 127,44
	defb 075h,02eh	;cc25   sigue hasta 117,46
	defb 0f9h,078h,032h,00fh	;cc27   rellena desde 120,50 con el color 15
	defb 0fch,001h	;cc2b   color 1
	defb 0fah,04dh,052h,08fh,072h	;cc2d   rectangulo lleno de 77,82 a 143,114
	defb 0fch,00eh	;cc32   color 14
	defb 0fah,034h,052h,04ch,072h	;cc34   rectangulo lleno de 52,82 a 76,114
	defb 0feh,034h,052h,08fh,04eh	;cc39   linea de 52,82 a 143,78
	defb 08fh,051h	;cc3e   sigue hasta 143,81
	defb 034h,052h	;cc40   sigue hasta 52,82
	defb 0feh,04dh,052h,073h,052h	;cc42   linea de 77,82 a 115,82
	defb 0f9h,060h,051h,00eh	;cc47   rellena desde 96,81 con el color 14
	defb 0f9h,08ch,050h,00eh	;cc4b   rellena desde 140,80 con el color 14
	defb 0fah,008h,073h,08fh,077h	;cc4f   rectangulo lleno de 8,115 a 143,119
	defb 0fch,001h	;cc54   color 1
	defb 0fah,03ch,05ah,046h,072h	;cc56   rectangulo lleno de 60,90 a 70,114
	defb 0feh,008h,072h,04dh,072h	;cc5b   linea de 8,114 a 77,114
	defb 0feh,030h,01bh,02ch,021h	;cc60   linea de 48,27 a 44,33
	defb 030h,021h	;cc65   sigue hasta 48,33
	defb 0feh,032h,01fh,02ch,026h	;cc67   linea de 50,31 a 44,38
	defb 032h,024h	;cc6c   sigue hasta 50,36
	defb 0feh,031h,023h,033h,025h	;cc6e   linea de 49,35 a 51,37
	defb 0feh,030h,025h,030h,02ch	;cc73   linea de 48,37 a 48,44
	defb 0feh,02dh,028h,02dh,02ch	;cc78   linea de 45,40 a 45,44
	defb 0feh,033h,028h,033h,02bh	;cc7d   linea de 51,40 a 51,43
	defb 0feh,035h,02bh,035h,01bh	;cc82   linea de 53,43 a 53,27
	defb 03dh,018h	;cc87   sigue hasta 61,24
	defb 03dh,029h	;cc89   sigue hasta 61,41
	defb 0feh,038h,01ch,038h,01fh	;cc8b   linea de 56,28 a 56,31
	defb 0feh,03ah,01ch,03ah,01fh	;cc90   linea de 58,28 a 58,31
	defb 0feh,037h,020h,03bh,01fh	;cc95   linea de 55,32 a 59,31
	defb 0feh,039h,020h,039h,021h	;cc9a   linea de 57,32 a 57,33
	defb 0feh,037h,023h,03bh,021h	;cc9f   linea de 55,35 a 59,33
	defb 0feh,038h,023h,038h,025h	;cca4   linea de 56,35 a 56,37
	defb 03bh,025h	;cca9   sigue hasta 59,37
	defb 0feh,043h,017h,04dh,014h	;ccab   linea de 67,23 a 77,20
	defb 0feh,042h,01bh,04eh,017h	;ccb0   linea de 66,27 a 78,23
	defb 0feh,049h,012h,049h,022h	;ccb5   linea de 73,18 a 73,34
	defb 0feh,049h,01eh,04dh,01dh	;ccba   linea de 73,30 a 77,29
	defb 0feh,045h,01eh,044h,026h	;ccbf   linea de 69,30 a 68,38
	defb 0feh,045h,022h,04ch,023h	;ccc4   linea de 69,34 a 76,35
	defb 052h,022h	;ccc9   sigue hasta 82,34
	defb 0feh,05bh,00dh,055h,010h	;cccb   linea de 91,13 a 85,16
	defb 055h,019h	;ccd0   sigue hasta 85,25
	defb 05eh,016h	;ccd2   sigue hasta 94,22
	defb 05eh,01fh	;ccd4   sigue hasta 94,31
	defb 0feh,055h,013h,05bh,011h	;ccd6   linea de 85,19 a 91,17
	defb 0feh,055h,016h,05bh,014h	;ccdb   linea de 85,22 a 91,20
	defb 0feh,058h,00fh,058h,018h	;cce0   linea de 88,15 a 88,24
	defb 0feh,056h,01bh,056h,020h	;cce5   linea de 86,27 a 86,32
	defb 0feh,058h,01bh,058h,020h	;ccea   linea de 88,27 a 88,32
	defb 0feh,05ah,01ah,05ah,01fh	;ccef   linea de 90,26 a 90,31
	defb 0feh,05ch,01ah,05ch,01fh	;ccf4   linea de 92,26 a 92,31
	defb 0feh,060h,012h,065h,010h	;ccf9   linea de 96,18 a 101,16
	defb 065h,00ah	;ccfe   sigue hasta 101,10
	defb 060h,00ch	;cd00   sigue hasta 96,12
	defb 060h,01eh	;cd02   sigue hasta 96,30
	defb 0feh,060h,015h,068h,01bh	;cd04   linea de 96,21 a 104,27
	defb 06ch,01bh	;cd09   sigue hasta 108,27
	defb 0fch,007h	;cd0b   color 7
	defb 0feh,011h,03ah,037h,035h	;cd0d   linea de 17,58 a 55,53
	defb 037h,04ah	;cd12   sigue hasta 55,74
	defb 011h,04bh	;cd14   sigue hasta 17,75
	defb 011h,03ah	;cd16   sigue hasta 17,58
	defb 0f9h,014h,041h,007h	;cd18   rellena desde 20,65 con el color 7
	defb 0fch,00fh	;cd1c   color 15
	defb 0fah,021h,036h,023h,050h	;cd1e   rectangulo lleno de 33,54 a 35,80
	defb 0feh,019h,040h,011h,050h	;cd23   linea de 25,64 a 17,80
	defb 0feh,01ah,048h,016h,050h	;cd28   linea de 26,72 a 22,80
	defb 0feh,02fh,03dh,026h,04eh	;cd2d   linea de 47,61 a 38,78
	defb 0feh,033h,045h,02eh,04eh	;cd32   linea de 51,69 a 46,78
	defb 0ffh	;cd37   fin

; Kitahama: el empleado de la estación
dibujo_cd38:
	defb 0fch,007h	;cd38   color 7
	defb 0fah,008h,008h,08fh,02ch	;cd3a   rectangulo lleno de 8,8 a 143,44
	defb 0fch,00eh	;cd3f   color 14
	defb 0fah,008h,02dh,08fh,077h	;cd41   rectangulo lleno de 8,45 a 143,119
	defb 0fch,008h	;cd46   color 8
	defb 0feh,008h,02dh,028h,02dh	;cd48   linea de 8,45 a 40,45
	defb 018h,040h	;cd4d   sigue hasta 24,64
	defb 008h,04dh	;cd4f   sigue hasta 8,77
	defb 008h,02dh	;cd51   sigue hasta 8,45
	defb 0f9h,00ah,032h,008h	;cd53   rellena desde 10,50 con el color 8
	defb 0fch,00ah	;cd57   color 10
	defb 0feh,058h,037h,062h,03eh	;cd59   linea de 88,55 a 98,62
	defb 075h,03eh	;cd5e   sigue hasta 117,62
	defb 075h,01bh	;cd60   sigue hasta 117,27
	defb 06dh,00fh	;cd62   sigue hasta 109,15
	defb 05dh,00fh	;cd64   sigue hasta 93,15
	defb 058h,01dh	;cd66   sigue hasta 88,29
	defb 058h,037h	;cd68   sigue hasta 88,55
	defb 0f9h,064h,01eh,00ah	;cd6a   rellena desde 100,30 con el color 10
	defb 0fch,002h	;cd6e   color 2
	defb 0feh,062h,01ch,075h,01bh	;cd70   linea de 98,28 a 117,27
	defb 06dh,00fh	;cd75   sigue hasta 109,15
	defb 05dh,00fh	;cd77   sigue hasta 93,15
	defb 062h,01ch	;cd79   sigue hasta 98,28
	defb 0f9h,064h,014h,002h	;cd7b   rellena desde 100,20 con el color 2
	defb 0fch,00eh	;cd7f   color 14
	defb 0feh,062h,03eh,062h,01ch	;cd81   linea de 98,62 a 98,28
	defb 072h,01ch	;cd86   sigue hasta 114,28
	defb 0feh,068h,01dh,068h,03fh	;cd88   linea de 104,29 a 104,63
	defb 06fh,03fh	;cd8d   sigue hasta 111,63
	defb 06fh,01dh	;cd8f   sigue hasta 111,29
	defb 0fch,002h	;cd91   color 2
	defb 0feh,071h,008h,071h,00ch	;cd93   linea de 113,8 a 113,12
	defb 073h,00fh	;cd98   sigue hasta 115,15
	defb 074h,016h	;cd9a   sigue hasta 116,22
	defb 07bh,01ch	;cd9c   sigue hasta 123,28
	defb 07eh,02ah	;cd9e   sigue hasta 126,42
	defb 081h,02ah	;cda0   sigue hasta 129,42
	defb 086h,02dh	;cda2   sigue hasta 134,45
	defb 08fh,02dh	;cda4   sigue hasta 143,45
	defb 08fh,008h	;cda6   sigue hasta 143,8
	defb 071h,008h	;cda8   sigue hasta 113,8
	defb 0f9h,078h,00fh,002h	;cdaa   rellena desde 120,15 con el color 2
	defb 0fch,006h	;cdae   color 6
	defb 0feh,08fh,014h,08ch,017h	;cdb0   linea de 143,20 a 140,23
	defb 082h,00fh	;cdb5   sigue hasta 130,15
	defb 087h,01ah	;cdb7   sigue hasta 135,26
	defb 081h,01ah	;cdb9   sigue hasta 129,26
	defb 086h,01eh	;cdbb   sigue hasta 134,30
	defb 086h,042h	;cdbd   sigue hasta 134,66
	defb 081h,045h	;cdbf   sigue hasta 129,69
	defb 08bh,04ah	;cdc1   sigue hasta 139,74
	defb 08fh,047h	;cdc3   sigue hasta 143,71
	defb 08fh,014h	;cdc5   sigue hasta 143,20
	defb 0f9h,08ch,01eh,006h	;cdc7   rellena desde 140,30 con el color 6
	defb 0fch,00bh	;cdcb   color 11
	defb 0feh,027h,059h,027h,052h	;cdcd   linea de 39,89 a 39,82
	defb 021h,04ch	;cdd2   sigue hasta 33,76
	defb 01ch,041h	;cdd4   sigue hasta 28,65
	defb 017h,03bh	;cdd6   sigue hasta 23,59
	defb 018h,033h	;cdd8   sigue hasta 24,51
	defb 018h,02ah	;cdda   sigue hasta 24,42
	defb 050h,02ah	;cddc   sigue hasta 80,42
	defb 050h,033h	;cdde   sigue hasta 80,51
	defb 053h,034h	;cde0   sigue hasta 83,52
	defb 051h,03fh	;cde2   sigue hasta 81,63
	defb 04eh,042h	;cde4   sigue hasta 78,66
	defb 047h,04ch	;cde6   sigue hasta 71,76
	defb 03fh,052h	;cde8   sigue hasta 63,82
	defb 03fh,059h	;cdea   sigue hasta 63,89
	defb 027h,059h	;cdec   sigue hasta 39,89
	defb 0f9h,032h,032h,00bh	;cdee   rellena desde 50,50 con el color 11
	defb 0fch,004h	;cdf2   color 4
	defb 0feh,018h,02ah,018h,026h	;cdf4   linea de 24,42 a 24,38
	defb 015h,016h	;cdf9   sigue hasta 21,22
	defb 017h,012h	;cdfb   sigue hasta 23,18
	defb 027h,00eh	;cdfd   sigue hasta 39,14
	defb 040h,00eh	;cdff   sigue hasta 64,14
	defb 04eh,011h	;ce01   sigue hasta 78,17
	defb 052h,014h	;ce03   sigue hasta 82,20
	defb 050h,026h	;ce05   sigue hasta 80,38
	defb 050h,02ah	;ce07   sigue hasta 80,42
	defb 047h,02eh	;ce09   sigue hasta 71,46
	defb 041h,02dh	;ce0b   sigue hasta 65,45
	defb 026h,02ch	;ce0d   sigue hasta 38,44
	defb 01ch,02eh	;ce0f   sigue hasta 28,46
	defb 018h,02ah	;ce11   sigue hasta 24,42
	defb 0f9h,028h,01eh,004h	;ce13   rellena desde 40,30 con el color 4
	defb 0feh,008h,062h,024h,05bh	;ce17   linea de 8,98 a 36,91
	defb 027h,05ah	;ce1c   sigue hasta 39,90
	defb 03fh,05ah	;ce1e   sigue hasta 63,90
	defb 045h,05bh	;ce20   sigue hasta 69,91
	defb 063h,062h	;ce22   sigue hasta 99,98
	defb 072h,077h	;ce24   sigue hasta 114,119
	defb 008h,077h	;ce26   sigue hasta 8,119
	defb 008h,062h	;ce28   sigue hasta 8,98
	defb 0f9h,05ah,06eh,004h	;ce2a   rellena desde 90,110 con el color 4
	defb 0fch,00fh	;ce2e   color 15
	defb 0feh,024h,05bh,021h,05fh	;ce30   linea de 36,91 a 33,95
	defb 027h,077h	;ce35   sigue hasta 39,119
	defb 040h,077h	;ce37   sigue hasta 64,119
	defb 046h,05eh	;ce39   sigue hasta 70,94
	defb 044h,05bh	;ce3b   sigue hasta 68,91
	defb 03fh,05ah	;ce3d   sigue hasta 63,90
	defb 027h,05ah	;ce3f   sigue hasta 39,90
	defb 024h,05bh	;ce41   sigue hasta 36,91
	defb 0f9h,028h,064h,00fh	;ce43   rellena desde 40,100 con el color 15
	defb 0fch,003h	;ce47   color 3
	defb 0feh,033h,05ah,02ch,061h	;ce49   linea de 51,90 a 44,97
	defb 02eh,06bh	;ce4e   sigue hasta 46,107
	defb 02bh,077h	;ce50   sigue hasta 43,119
	defb 038h,077h	;ce52   sigue hasta 56,119
	defb 036h,06bh	;ce54   sigue hasta 54,107
	defb 039h,062h	;ce56   sigue hasta 57,98
	defb 033h,05ah	;ce58   sigue hasta 51,90
	defb 0f9h,032h,064h,003h	;ce5a   rellena desde 50,100 con el color 3
	defb 0fch,00fh	;ce5e   color 15
	defb 0feh,02eh,06bh,037h,06bh	;ce60   linea de 46,107 a 55,107
	defb 0fah,018h,024h,050h,028h	;ce65   rectangulo lleno de 24,36 a 80,40
	defb 0fch,00eh	;ce6a   color 14
	defb 0feh,016h,05fh,011h,068h	;ce6c   linea de 22,95 a 17,104
	defb 01ah,068h	;ce71   sigue hasta 26,104
	defb 011h,06fh	;ce73   sigue hasta 17,111
	defb 019h,077h	;ce75   sigue hasta 25,119
	defb 0feh,051h,05eh,057h,066h	;ce77   linea de 81,94 a 87,102
	defb 04ch,068h	;ce7c   sigue hasta 76,104
	defb 054h,06ch	;ce7e   sigue hasta 84,108
	defb 04dh,077h	;ce80   sigue hasta 77,119
	defb 0fch,001h	;ce82   color 1
	defb 0feh,020h,031h,024h,030h	;ce84   linea de 32,49 a 36,48
	defb 02ah,030h	;ce89   sigue hasta 42,48
	defb 02ch,031h	;ce8b   sigue hasta 44,49
	defb 0fah,024h,030h,02ah,036h	;ce8d   rectangulo lleno de 36,48 a 42,54
	defb 0feh,023h,036h,02bh,036h	;ce92   linea de 35,54 a 43,54
	defb 0feh,03ah,031h,03eh,030h	;ce97   linea de 58,49 a 62,48
	defb 044h,030h	;ce9c   sigue hasta 68,48
	defb 047h,031h	;ce9e   sigue hasta 71,49
	defb 0fah,03eh,030h,044h,036h	;cea0   rectangulo lleno de 62,48 a 68,54
	defb 0feh,03dh,036h,045h,036h	;cea5   linea de 61,54 a 69,54
	defb 0feh,02fh,040h,02fh,041h	;ceaa   linea de 47,64 a 47,65
	defb 031h,042h	;ceaf   sigue hasta 49,66
	defb 035h,041h	;ceb1   sigue hasta 53,65
	defb 035h,040h	;ceb3   sigue hasta 53,64
	defb 0fch,001h	;ceb5   color 1
	defb 0feh,02bh,048h,039h,048h	;ceb7   linea de 43,72 a 57,72
	defb 0fch,001h	;cebc   color 1
	defb 0feh,018h,02ch,018h,033h	;cebe   linea de 24,44 a 24,51
	defb 01bh,036h	;cec3   sigue hasta 27,54
	defb 01bh,02eh	;cec5   sigue hasta 27,46
	defb 018h,02ch	;cec7   sigue hasta 24,44
	defb 0f9h,019h,032h,001h	;cec9   rellena desde 25,50 con el color 1
	defb 0feh,04ch,02dh,04ch,036h	;cecd   linea de 76,45 a 76,54
	defb 04fh,033h	;ced2   sigue hasta 79,51
	defb 04fh,02ch	;ced4   sigue hasta 79,44
	defb 04ch,02dh	;ced6   sigue hasta 76,45
	defb 0f9h,04dh,032h,001h	;ced8   rellena desde 77,50 con el color 1
	defb 0ffh	;cedc   fin

; La playa de Kitahama: Iijima
dibujo_cedd:
	defb 0fch,007h	;cedd   color 7
	defb 0fah,008h,008h,08fh,077h	;cedf   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ch	;cee4   color 12
	defb 0feh,008h,021h,00eh,028h	;cee6   linea de 8,33 a 14,40
	defb 008h,028h	;ceeb   sigue hasta 8,40
	defb 008h,021h	;ceed   sigue hasta 8,33
	defb 0f9h,009h,025h,00ch	;ceef   rellena desde 9,37 con el color 12
	defb 0fch,005h	;cef3   color 5
	defb 0fah,008h,028h,08fh,02eh	;cef5   rectangulo lleno de 8,40 a 143,46
	defb 0fch,00ah	;cefa   color 10
	defb 0fah,008h,02fh,08fh,077h	;cefc   rectangulo lleno de 8,47 a 143,119
	defb 0fch,003h	;cf01   color 3
	defb 0feh,021h,032h,01dh,027h	;cf03   linea de 33,50 a 29,39
	defb 01bh,020h	;cf08   sigue hasta 27,32
	defb 021h,016h	;cf0a   sigue hasta 33,22
	defb 028h,015h	;cf0c   sigue hasta 40,21
	defb 038h,013h	;cf0e   sigue hasta 56,19
	defb 03dh,014h	;cf10   sigue hasta 61,20
	defb 040h,019h	;cf12   sigue hasta 64,25
	defb 042h,023h	;cf14   sigue hasta 66,35
	defb 041h,027h	;cf16   sigue hasta 65,39
	defb 03fh,028h	;cf18   sigue hasta 63,40
	defb 040h,032h	;cf1a   sigue hasta 64,50
	defb 024h,046h	;cf1c   sigue hasta 36,70
	defb 021h,032h	;cf1e   sigue hasta 33,50
	defb 0f9h,032h,01eh,003h	;cf20   rellena desde 50,30 con el color 3
	defb 0fch,00bh	;cf24   color 11
	defb 0feh,028h,015h,028h,00ch	;cf26   linea de 40,21 a 40,12
	defb 02bh,009h	;cf2b   sigue hasta 43,9
	defb 034h,009h	;cf2d   sigue hasta 52,9
	defb 037h,00ah	;cf2f   sigue hasta 55,10
	defb 037h,013h	;cf31   sigue hasta 55,19
	defb 037h,019h	;cf33   sigue hasta 55,25
	defb 033h,01bh	;cf35   sigue hasta 51,27
	defb 02dh,01bh	;cf37   sigue hasta 45,27
	defb 028h,019h	;cf39   sigue hasta 40,25
	defb 028h,015h	;cf3b   sigue hasta 40,21
	defb 0f9h,032h,00fh,00bh	;cf3d   rellena desde 50,15 con el color 11
	defb 0feh,02fh,022h,02ch,025h	;cf41   linea de 47,34 a 44,37
	defb 02bh,02ah	;cf46   sigue hasta 43,42
	defb 02fh,027h	;cf48   sigue hasta 47,39
	defb 02fh,022h	;cf4a   sigue hasta 47,34
	defb 0f9h,02eh,026h,00bh	;cf4c   rellena desde 46,38 con el color 11
	defb 0fch,001h	;cf50   color 1
	defb 0feh,028h,012h,028h,00ch	;cf52   linea de 40,18 a 40,12
	defb 02bh,009h	;cf57   sigue hasta 43,9
	defb 034h,009h	;cf59   sigue hasta 52,9
	defb 037h,00ah	;cf5b   sigue hasta 55,10
	defb 037h,011h	;cf5d   sigue hasta 55,17
	defb 036h,010h	;cf5f   sigue hasta 54,16
	defb 036h,00eh	;cf61   sigue hasta 54,14
	defb 032h,010h	;cf63   sigue hasta 50,16
	defb 02dh,010h	;cf65   sigue hasta 45,16
	defb 029h,00fh	;cf67   sigue hasta 41,15
	defb 029h,011h	;cf69   sigue hasta 41,17
	defb 0f9h,02dh,00ch,001h	;cf6b   rellena desde 45,12 con el color 1
	defb 0feh,02ah,012h,02dh,013h	;cf6f   linea de 42,18 a 45,19
	defb 0feh,031h,013h,034h,012h	;cf74   linea de 49,19 a 52,18
	defb 0fdh,02dh,015h	;cf79   punto en 45,21
	defb 0fdh,032h,015h	;cf7c   punto en 50,21
	defb 0fdh,02fh,017h	;cf7f   punto en 47,23
	defb 0feh,02eh,019h,030h,019h	;cf82   linea de 46,25 a 48,25
	defb 0fch,002h	;cf87   color 2
	defb 0feh,02fh,022h,035h,020h	;cf89   linea de 47,34 a 53,32
	defb 03ch,021h	;cf8e   sigue hasta 60,33
	defb 0feh,026h,01eh,025h,024h	;cf90   linea de 38,30 a 37,36
	defb 02ah,031h	;cf95   sigue hasta 42,49
	defb 0feh,030h,027h,040h,027h	;cf97   linea de 48,39 a 64,39
	defb 0fch,004h	;cf9c   color 4
	defb 0feh,00ah,049h,01bh,04ah	;cf9e   linea de 10,73 a 27,74
	defb 037h,04ah	;cfa3   sigue hasta 55,74
	defb 037h,04ch	;cfa5   sigue hasta 55,76
	defb 044h,04ch	;cfa7   sigue hasta 68,76
	defb 044h,04fh	;cfa9   sigue hasta 68,79
	defb 049h,050h	;cfab   sigue hasta 73,80
	defb 05dh,051h	;cfad   sigue hasta 93,81
	defb 061h,04ch	;cfaf   sigue hasta 97,76
	defb 05fh,047h	;cfb1   sigue hasta 95,71
	defb 05fh,041h	;cfb3   sigue hasta 95,65
	defb 05ch,039h	;cfb5   sigue hasta 92,57
	defb 04ch,034h	;cfb7   sigue hasta 76,52
	defb 046h,032h	;cfb9   sigue hasta 70,50
	defb 03fh,032h	;cfbb   sigue hasta 63,50
	defb 034h,037h	;cfbd   sigue hasta 52,55
	defb 01ch,03ch	;cfbf   sigue hasta 28,60
	defb 016h,03ch	;cfc1   sigue hasta 22,60
	defb 011h,03eh	;cfc3   sigue hasta 17,62
	defb 00bh,043h	;cfc5   sigue hasta 11,67
	defb 00ah,049h	;cfc7   sigue hasta 10,73
	defb 0f9h,03ch,03ch,004h	;cfc9   rellena desde 60,60 con el color 4
	defb 0fch,00bh	;cfcd   color 11
	defb 0feh,00ah,049h,00ah,04fh	;cfcf   linea de 10,73 a 10,79
	defb 010h,04fh	;cfd4   sigue hasta 16,79
	defb 016h,04ah	;cfd6   sigue hasta 22,74
	defb 018h,04ch	;cfd8   sigue hasta 24,76
	defb 01bh,04ah	;cfda   sigue hasta 27,74
	defb 018h,048h	;cfdc   sigue hasta 24,72
	defb 015h,046h	;cfde   sigue hasta 21,70
	defb 011h,045h	;cfe0   sigue hasta 17,69
	defb 00ch,047h	;cfe2   sigue hasta 12,71
	defb 00ah,049h	;cfe4   sigue hasta 10,73
	defb 0f9h,00fh,04bh,00bh	;cfe6   rellena desde 15,75 con el color 11
	defb 0feh,01eh,047h,023h,04ah	;cfea   linea de 30,71 a 35,74
	defb 027h,04ah	;cfef   sigue hasta 39,74
	defb 02eh,04dh	;cff1   sigue hasta 46,77
	defb 035h,04dh	;cff3   sigue hasta 53,77
	defb 039h,04ah	;cff5   sigue hasta 57,74
	defb 039h,045h	;cff7   sigue hasta 57,69
	defb 037h,040h	;cff9   sigue hasta 55,64
	defb 037h,03bh	;cffb   sigue hasta 55,59
	defb 034h,037h	;cffd   sigue hasta 52,55
	defb 031h,034h	;cfff   sigue hasta 49,52
	defb 027h,030h	;d001   sigue hasta 39,48
	defb 021h,032h	;d003   sigue hasta 33,50
	defb 01ch,03ch	;d005   sigue hasta 28,60
	defb 01eh,047h	;d007   sigue hasta 30,71
	defb 0f9h,028h,03ch,00bh	;d009   rellena desde 40,60 con el color 11
	defb 0feh,047h,048h,039h,04ah	;d00d   linea de 71,72 a 57,74
	defb 034h,04fh	;d012   sigue hasta 52,79
	defb 039h,04fh	;d014   sigue hasta 57,79
	defb 03fh,04eh	;d016   sigue hasta 63,78
	defb 047h,04dh	;d018   sigue hasta 71,77
	defb 047h,048h	;d01a   sigue hasta 71,72
	defb 0f9h,03ch,04ch,00bh	;d01c   rellena desde 60,76 con el color 11
	defb 0fch,001h	;d020   color 1
	defb 0feh,01eh,047h,023h,04ah	;d022   linea de 30,71 a 35,74
	defb 027h,04ah	;d027   sigue hasta 39,74
	defb 025h,049h	;d029   sigue hasta 37,73
	defb 022h,047h	;d02b   sigue hasta 34,71
	defb 020h,03eh	;d02d   sigue hasta 32,62
	defb 025h,03ch	;d02f   sigue hasta 37,60
	defb 02ch,035h	;d031   sigue hasta 44,53
	defb 02fh,036h	;d033   sigue hasta 47,54
	defb 032h,03ch	;d035   sigue hasta 50,60
	defb 035h,03ch	;d037   sigue hasta 53,60
	defb 034h,037h	;d039   sigue hasta 52,55
	defb 031h,034h	;d03b   sigue hasta 49,52
	defb 02bh,031h	;d03d   sigue hasta 43,49
	defb 027h,030h	;d03f   sigue hasta 39,48
	defb 021h,032h	;d041   sigue hasta 33,50
	defb 01ch,03ch	;d043   sigue hasta 28,60
	defb 01eh,047h	;d045   sigue hasta 30,71
	defb 0f9h,028h,037h,001h	;d047   rellena desde 40,55 con el color 1
	defb 0f9h,033h,03bh,001h	;d04b   rellena desde 51,59 con el color 1
	defb 0f9h,031h,037h,001h	;d04f   rellena desde 49,55 con el color 1
	defb 0feh,026h,048h,029h,048h	;d053   linea de 38,72 a 41,72
	defb 02ah,046h	;d058   sigue hasta 42,70
	defb 0feh,02dh,041h,030h,041h	;d05a   linea de 45,65 a 48,65
	defb 031h,03fh	;d05f   sigue hasta 49,63
	defb 0feh,02dh,048h,02fh,04ah	;d061   linea de 45,72 a 47,74
	defb 031h,049h	;d066   sigue hasta 49,73
	defb 0feh,032h,04bh,035h,049h	;d068   linea de 50,75 a 53,73
	defb 0fch,00eh	;d06d   color 14
	defb 0feh,061h,04ch,073h,04ch	;d06f   linea de 97,76 a 115,76
	defb 08fh,043h	;d074   sigue hasta 143,67
	defb 08fh,033h	;d076   sigue hasta 143,51
	defb 073h,036h	;d078   sigue hasta 115,54
	defb 067h,035h	;d07a   sigue hasta 103,53
	defb 058h,035h	;d07c   sigue hasta 88,53
	defb 05ch,039h	;d07e   sigue hasta 92,57
	defb 05fh,041h	;d080   sigue hasta 95,65
	defb 05fh,047h	;d082   sigue hasta 95,71
	defb 061h,04ch	;d084   sigue hasta 97,76
	defb 0f9h,064h,03ch,00eh	;d086   rellena desde 100,60 con el color 14
	defb 0feh,043h,047h,05ah,043h	;d08a   linea de 67,71 a 90,67
	defb 0feh,043h,036h,03fh,039h	;d08f   linea de 67,54 a 63,57
	defb 03eh,03ch	;d094   sigue hasta 62,60
	defb 0feh,041h,03ch,03fh,041h	;d096   linea de 65,60 a 63,65
	defb 0fch,00dh	;d09b   color 13
	defb 0feh,055h,008h,053h,04eh	;d09d   linea de 85,8 a 83,78
	defb 066h,04eh	;d0a2   sigue hasta 102,78
	defb 068h,008h	;d0a4   sigue hasta 104,8
	defb 055h,008h	;d0a6   sigue hasta 85,8
	defb 0f9h,05ah,014h,00dh	;d0a8   rellena desde 90,20 con el color 13
	defb 0feh,06ch,008h,06fh,013h	;d0ac   linea de 108,8 a 111,19
	defb 070h,04ch	;d0b1   sigue hasta 112,76
	defb 084h,04ch	;d0b3   sigue hasta 132,76
	defb 083h,008h	;d0b5   sigue hasta 131,8
	defb 06ch,008h	;d0b7   sigue hasta 108,8
	defb 0f9h,078h,014h,00dh	;d0b9   rellena desde 120,20 con el color 13
	defb 0fch,001h	;d0bd   color 1
	defb 0feh,056h,04fh,052h,057h	;d0bf   linea de 86,79 a 82,87
	defb 063h,057h	;d0c4   sigue hasta 99,87
	defb 063h,04fh	;d0c6   sigue hasta 99,79
	defb 056h,04fh	;d0c8   sigue hasta 86,79
	defb 0f9h,05ah,053h,001h	;d0ca   rellena desde 90,83 con el color 1
	defb 0feh,075h,04dh,073h,056h	;d0ce   linea de 117,77 a 115,86
	defb 084h,056h	;d0d3   sigue hasta 132,86
	defb 082h,04dh	;d0d5   sigue hasta 130,77
	defb 075h,04dh	;d0d7   sigue hasta 117,77
	defb 0f9h,078h,050h,001h	;d0d9   rellena desde 120,80 con el color 1
	defb 0ffh	;d0dd   fin

; Shinji, el hijo de Iijima
dibujo_d0de:
	defb 0fch,005h	;d0de   color 5
	defb 0fah,008h,008h,08fh,077h	;d0e0   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00bh	;d0e5   color 11
	defb 0feh,01eh,077h,023h,066h	;d0e7   linea de 30,119 a 35,102
	defb 027h,062h	;d0ec   sigue hasta 39,98
	defb 048h,055h	;d0ee   sigue hasta 72,85
	defb 048h,054h	;d0f0   sigue hasta 72,84
	defb 042h,052h	;d0f2   sigue hasta 66,82
	defb 03dh,04fh	;d0f4   sigue hasta 61,79
	defb 039h,04ah	;d0f6   sigue hasta 57,74
	defb 036h,04ah	;d0f8   sigue hasta 54,74
	defb 033h,048h	;d0fa   sigue hasta 51,72
	defb 02eh,041h	;d0fc   sigue hasta 46,65
	defb 024h,033h	;d0fe   sigue hasta 36,51
	defb 021h,029h	;d100   sigue hasta 33,41
	defb 024h,024h	;d102   sigue hasta 36,36
	defb 028h,022h	;d104   sigue hasta 40,34
	defb 02bh,01ah	;d106   sigue hasta 43,26
	defb 03dh,010h	;d108   sigue hasta 61,16
	defb 04bh,00dh	;d10a   sigue hasta 75,13
	defb 053h,011h	;d10c   sigue hasta 83,17
	defb 059h,018h	;d10e   sigue hasta 89,24
	defb 05eh,026h	;d110   sigue hasta 94,38
	defb 062h,02eh	;d112   sigue hasta 98,46
	defb 060h,034h	;d114   sigue hasta 96,52
	defb 061h,037h	;d116   sigue hasta 97,55
	defb 061h,03eh	;d118   sigue hasta 97,62
	defb 05eh,047h	;d11a   sigue hasta 94,71
	defb 064h,049h	;d11c   sigue hasta 100,73
	defb 083h,042h	;d11e   sigue hasta 131,66
	defb 08bh,043h	;d120   sigue hasta 139,67
	defb 08fh,04ch	;d122   sigue hasta 143,76
	defb 08fh,077h	;d124   sigue hasta 143,119
	defb 01eh,077h	;d126   sigue hasta 30,119
	defb 0fah,047h,059h,08fh,077h	;d128   rectangulo lleno de 71,89 a 143,119
	defb 0f9h,032h,064h,00bh	;d12d   rellena desde 50,100 con el color 11
	defb 0f9h,03ch,01eh,00bh	;d131   rellena desde 60,30 con el color 11
	defb 0fch,001h	;d135   color 1
	defb 0feh,035h,043h,02eh,041h	;d137   linea de 53,67 a 46,65
	defb 024h,033h	;d13c   sigue hasta 36,51
	defb 021h,029h	;d13e   sigue hasta 33,41
	defb 024h,024h	;d140   sigue hasta 36,36
	defb 028h,022h	;d142   sigue hasta 40,34
	defb 02bh,01ah	;d144   sigue hasta 43,26
	defb 03dh,010h	;d146   sigue hasta 61,16
	defb 04bh,00dh	;d148   sigue hasta 75,13
	defb 053h,011h	;d14a   sigue hasta 83,17
	defb 059h,018h	;d14c   sigue hasta 89,24
	defb 05eh,026h	;d14e   sigue hasta 94,38
	defb 05dh,02ch	;d150   sigue hasta 93,44
	defb 059h,023h	;d152   sigue hasta 89,35
	defb 054h,020h	;d154   sigue hasta 84,32
	defb 037h,02ah	;d156   sigue hasta 55,42
	defb 02eh,027h	;d158   sigue hasta 46,39
	defb 030h,02dh	;d15a   sigue hasta 48,45
	defb 02fh,035h	;d15c   sigue hasta 47,53
	defb 035h,043h	;d15e   sigue hasta 53,67
	defb 0f9h,03ch,01eh,001h	;d160   rellena desde 60,30 con el color 1
	defb 0f9h,05dh,028h,001h	;d164   rellena desde 93,40 con el color 1
	defb 0fch,00eh	;d168   color 14
	defb 0feh,01eh,077h,024h,066h	;d16a   linea de 30,119 a 36,102
	defb 027h,062h	;d16f   sigue hasta 39,98
	defb 048h,055h	;d171   sigue hasta 72,85
	defb 04ah,057h	;d173   sigue hasta 74,87
	defb 04fh,05ah	;d175   sigue hasta 79,90
	defb 058h,056h	;d177   sigue hasta 88,86
	defb 05dh,04fh	;d179   sigue hasta 93,79
	defb 05fh,049h	;d17b   sigue hasta 95,73
	defb 064h,049h	;d17d   sigue hasta 100,73
	defb 083h,042h	;d17f   sigue hasta 131,66
	defb 08bh,044h	;d181   sigue hasta 139,68
	defb 08fh,04ch	;d183   sigue hasta 143,76
	defb 08fh,077h	;d185   sigue hasta 143,119
	defb 01eh,077h	;d187   sigue hasta 30,119
	defb 0fah,046h,059h,08fh,077h	;d189   rectangulo lleno de 70,89 a 143,119
	defb 0f9h,032h,064h,00eh	;d18e   rellena desde 50,100 con el color 14
	defb 0f9h,082h,04bh,00eh	;d192   rellena desde 130,75 con el color 14
	defb 0fch,00fh	;d196   color 15
	defb 0feh,04dh,077h,046h,063h	;d198   linea de 77,119 a 70,99
	defb 046h,05fh	;d19d   sigue hasta 70,95
	defb 047h,059h	;d19f   sigue hasta 71,89
	defb 048h,055h	;d1a1   sigue hasta 72,85
	defb 04ah,057h	;d1a3   sigue hasta 74,87
	defb 04fh,05ah	;d1a5   sigue hasta 79,90
	defb 058h,056h	;d1a7   sigue hasta 88,86
	defb 05dh,04fh	;d1a9   sigue hasta 93,79
	defb 05fh,049h	;d1ab   sigue hasta 95,73
	defb 05eh,047h	;d1ad   sigue hasta 94,71
	defb 064h,049h	;d1af   sigue hasta 100,73
	defb 078h,077h	;d1b1   sigue hasta 120,119
	defb 04dh,077h	;d1b3   sigue hasta 77,119
	defb 0f9h,05ah,05ah,00fh	;d1b5   rellena desde 90,90 con el color 15
	defb 0fch,001h	;d1b9   color 1
	defb 0feh,031h,038h,037h,041h	;d1bb   linea de 49,56 a 55,65
	defb 045h,039h	;d1c0   sigue hasta 69,57
	defb 045h,036h	;d1c2   sigue hasta 69,54
	defb 042h,030h	;d1c4   sigue hasta 66,48
	defb 046h,02eh	;d1c6   sigue hasta 70,46
	defb 04bh,035h	;d1c8   sigue hasta 75,53
	defb 04dh,036h	;d1ca   sigue hasta 77,54
	defb 05bh,02fh	;d1cc   sigue hasta 91,47
	defb 05ch,02dh	;d1ce   sigue hasta 92,45
	defb 058h,024h	;d1d0   sigue hasta 88,36
	defb 047h,02ch	;d1d2   sigue hasta 71,44
	defb 046h,02eh	;d1d4   sigue hasta 70,46
	defb 042h,030h	;d1d6   sigue hasta 66,48
	defb 03fh,030h	;d1d8   sigue hasta 63,48
	defb 031h,038h	;d1da   sigue hasta 49,56
	defb 0feh,037h,03ah,038h,038h	;d1dc   linea de 55,58 a 56,56
	defb 03fh,035h	;d1e1   sigue hasta 63,53
	defb 0feh,03ah,037h,03ah,039h	;d1e3   linea de 58,55 a 58,57
	defb 03ch,039h	;d1e8   sigue hasta 60,57
	defb 03dh,038h	;d1ea   sigue hasta 61,56
	defb 03dh,037h	;d1ec   sigue hasta 61,55
	defb 0feh,04ch,02fh,04fh,02dh	;d1ee   linea de 76,47 a 79,45
	defb 053h,02ah	;d1f3   sigue hasta 83,42
	defb 056h,02ah	;d1f5   sigue hasta 86,42
	defb 0feh,04fh,02dh,050h,02eh	;d1f7   linea de 79,45 a 80,46
	defb 052h,02eh	;d1fc   sigue hasta 82,46
	defb 053h,02dh	;d1fe   sigue hasta 83,45
	defb 053h,02bh	;d200   sigue hasta 83,43
	defb 0feh,044h,043h,047h,03eh	;d202   linea de 68,67 a 71,62
	defb 048h,040h	;d207   sigue hasta 72,64
	defb 04ch,040h	;d209   sigue hasta 76,64
	defb 04eh,03eh	;d20b   sigue hasta 78,62
	defb 04fh,03ch	;d20d   sigue hasta 79,60
	defb 04eh,03ah	;d20f   sigue hasta 78,58
	defb 0feh,048h,049h,04bh,046h	;d211   linea de 72,73 a 75,70
	defb 050h,043h	;d216   sigue hasta 80,67
	defb 054h,043h	;d218   sigue hasta 84,67
	defb 0feh,04dh,048h,051h,046h	;d21a   linea de 77,72 a 81,70
	defb 0fch,006h	;d21f   color 6
	defb 0feh,04fh,05ah,053h,061h	;d221   linea de 79,90 a 83,97
	defb 059h,077h	;d226   sigue hasta 89,119
	defb 066h,077h	;d228   sigue hasta 102,119
	defb 059h,05fh	;d22a   sigue hasta 89,95
	defb 058h,056h	;d22c   sigue hasta 88,86
	defb 04fh,05ah	;d22e   sigue hasta 79,90
	defb 0f9h,055h,05dh,006h	;d230   rellena desde 85,93 con el color 6
	defb 0fch,00eh	;d234   color 14
	defb 0feh,046h,063h,04fh,05ah	;d236   linea de 70,99 a 79,90
	defb 0feh,058h,056h,069h,057h	;d23b   linea de 88,86 a 105,87
	defb 064h,049h	;d240   sigue hasta 100,73
	defb 0fch,00fh	;d242   color 15
	defb 0feh,03eh,059h,035h,065h	;d244   linea de 62,89 a 53,101
	defb 03dh,066h	;d249   sigue hasta 61,102
	defb 035h,06ch	;d24b   sigue hasta 53,108
	defb 03dh,077h	;d24d   sigue hasta 61,119
	defb 0feh,070h,046h,07dh,04ah	;d24f   linea de 112,70 a 125,74
	defb 075h,052h	;d254   sigue hasta 117,82
	defb 080h,054h	;d256   sigue hasta 128,84
	defb 07dh,077h	;d258   sigue hasta 125,119
	defb 0fch,00ah	;d25a   color 10
	defb 0feh,048h,054h,04fh,054h	;d25c   linea de 72,84 a 79,84
	defb 057h,04fh	;d261   sigue hasta 87,79
	defb 0fch,008h	;d263   color 8
	defb 0feh,053h,061h,059h,05fh	;d265   linea de 83,97 a 89,95
	defb 0ffh	;d26a   fin

; El puerto de Abashiri: Shiraki
dibujo_d26b:
	defb 0fch,007h	;d26b   color 7
	defb 0fah,008h,008h,08fh,077h	;d26d   rectangulo lleno de 8,8 a 143,119
	defb 0fch,005h	;d272   color 5
	defb 0fah,008h,033h,08fh,037h	;d274   rectangulo lleno de 8,51 a 143,55
	defb 0fch,00eh	;d279   color 14
	defb 0fah,008h,037h,08fh,077h	;d27b   rectangulo lleno de 8,55 a 143,119
	defb 0feh,040h,032h,05bh,036h	;d280   linea de 64,50 a 91,54
	defb 08fh,036h	;d285   sigue hasta 143,54
	defb 08fh,032h	;d287   sigue hasta 143,50
	defb 040h,032h	;d289   sigue hasta 64,50
	defb 0f9h,05ah,033h,00eh	;d28b   rellena desde 90,51 con el color 14
	defb 0fch,00fh	;d28f   color 15
	defb 0fah,04dh,02fh,04fh,030h	;d291   rectangulo lleno de 77,47 a 79,48
	defb 0fah,04eh,031h,04fh,032h	;d296   rectangulo lleno de 78,49 a 79,50
	defb 0fch,00ah	;d29b   color 10
	defb 0feh,058h,031h,06ch,031h	;d29d   linea de 88,49 a 108,49
	defb 0feh,074h,031h,088h,031h	;d2a2   linea de 116,49 a 136,49
	defb 0fch,001h	;d2a7   color 1
	defb 0feh,05ch,031h,05fh,031h	;d2a9   linea de 92,49 a 95,49
	defb 0feh,064h,031h,067h,031h	;d2ae   linea de 100,49 a 103,49
	defb 0feh,078h,031h,07bh,031h	;d2b3   linea de 120,49 a 123,49
	defb 0feh,080h,031h,083h,031h	;d2b8   linea de 128,49 a 131,49
	defb 0fch,00fh	;d2bd   color 15
	defb 0feh,008h,03fh,00fh,03dh	;d2bf   linea de 8,63 a 15,61
	defb 01ah,03dh	;d2c4   sigue hasta 26,61
	defb 022h,040h	;d2c6   sigue hasta 34,64
	defb 02ch,03fh	;d2c8   sigue hasta 44,63
	defb 03ah,03dh	;d2ca   sigue hasta 58,61
	defb 04bh,03dh	;d2cc   sigue hasta 75,61
	defb 05ah,03fh	;d2ce   sigue hasta 90,63
	defb 077h,043h	;d2d0   sigue hasta 119,67
	defb 080h,045h	;d2d2   sigue hasta 128,69
	defb 081h,044h	;d2d4   sigue hasta 129,68
	defb 088h,046h	;d2d6   sigue hasta 136,70
	defb 088h,047h	;d2d8   sigue hasta 136,71
	defb 08fh,048h	;d2da   sigue hasta 143,72
	defb 08fh,053h	;d2dc   sigue hasta 143,83
	defb 085h,051h	;d2de   sigue hasta 133,81
	defb 07dh,050h	;d2e0   sigue hasta 125,80
	defb 07ch,04fh	;d2e2   sigue hasta 124,79
	defb 058h,04fh	;d2e4   sigue hasta 88,79
	defb 053h,055h	;d2e6   sigue hasta 83,85
	defb 050h,058h	;d2e8   sigue hasta 80,88
	defb 050h,05bh	;d2ea   sigue hasta 80,91
	defb 04ah,05bh	;d2ec   sigue hasta 74,91
	defb 02eh,059h	;d2ee   sigue hasta 46,89
	defb 01eh,059h	;d2f0   sigue hasta 30,89
	defb 015h,059h	;d2f2   sigue hasta 21,89
	defb 008h,058h	;d2f4   sigue hasta 8,88
	defb 008h,03fh	;d2f6   sigue hasta 8,63
	defb 0f9h,014h,046h,00fh	;d2f8   rellena desde 20,70 con el color 15
	defb 0fch,003h	;d2fc   color 3
	defb 0feh,008h,03fh,00fh,03dh	;d2fe   linea de 8,63 a 15,61
	defb 01ah,03dh	;d303   sigue hasta 26,61
	defb 022h,040h	;d305   sigue hasta 34,64
	defb 020h,044h	;d307   sigue hasta 32,68
	defb 01eh,04ah	;d309   sigue hasta 30,74
	defb 01dh,054h	;d30b   sigue hasta 29,84
	defb 01eh,059h	;d30d   sigue hasta 30,89
	defb 015h,059h	;d30f   sigue hasta 21,89
	defb 008h,058h	;d311   sigue hasta 8,88
	defb 008h,03fh	;d313   sigue hasta 8,63
	defb 0f9h,014h,046h,003h	;d315   rellena desde 20,70 con el color 3
	defb 0fch,00bh	;d319   color 11
	defb 0feh,033h,054h,02eh,059h	;d31b   linea de 51,84 a 46,89
	defb 02ch,05dh	;d320   sigue hasta 44,93
	defb 02dh,060h	;d322   sigue hasta 45,96
	defb 035h,063h	;d324   sigue hasta 53,99
	defb 044h,064h	;d326   sigue hasta 68,100
	defb 055h,062h	;d328   sigue hasta 85,98
	defb 05bh,063h	;d32a   sigue hasta 91,99
	defb 060h,061h	;d32c   sigue hasta 96,97
	defb 067h,063h	;d32e   sigue hasta 103,99
	defb 068h,061h	;d330   sigue hasta 104,97
	defb 063h,05eh	;d332   sigue hasta 99,94
	defb 05ch,05ch	;d334   sigue hasta 92,92
	defb 054h,05ch	;d336   sigue hasta 84,92
	defb 04ah,05bh	;d338   sigue hasta 74,91
	defb 044h,05ah	;d33a   sigue hasta 68,90
	defb 040h,056h	;d33c   sigue hasta 64,86
	defb 039h,054h	;d33e   sigue hasta 57,84
	defb 033h,054h	;d340   sigue hasta 51,84
	defb 0f9h,032h,05ah,00bh	;d342   rellena desde 50,90 con el color 11
	defb 0feh,05ah,040h,057h,041h	;d346   linea de 90,64 a 87,65
	defb 056h,043h	;d34b   sigue hasta 86,67
	defb 055h,049h	;d34d   sigue hasta 85,73
	defb 054h,04eh	;d34f   sigue hasta 84,78
	defb 053h,055h	;d351   sigue hasta 83,85
	defb 058h,05bh	;d353   sigue hasta 88,91
	defb 05ch,05ch	;d355   sigue hasta 92,92
	defb 05eh,05bh	;d357   sigue hasta 94,91
	defb 067h,057h	;d359   sigue hasta 103,87
	defb 06fh,054h	;d35b   sigue hasta 111,84
	defb 073h,04fh	;d35d   sigue hasta 115,79
	defb 077h,04ah	;d35f   sigue hasta 119,74
	defb 078h,046h	;d361   sigue hasta 120,70
	defb 076h,041h	;d363   sigue hasta 118,65
	defb 06dh,03ah	;d365   sigue hasta 109,58
	defb 067h,037h	;d367   sigue hasta 103,55
	defb 061h,039h	;d369   sigue hasta 97,57
	defb 05ah,040h	;d36b   sigue hasta 90,64
	defb 0f9h,064h,046h,00bh	;d36d   rellena desde 100,70 con el color 11
	defb 0feh,088h,047h,08fh,048h	;d371   linea de 136,71 a 143,72
	defb 08fh,053h	;d376   sigue hasta 143,83
	defb 085h,051h	;d378   sigue hasta 133,81
	defb 088h,047h	;d37a   sigue hasta 136,71
	defb 0f9h,08ch,04bh,00bh	;d37c   rellena desde 140,75 con el color 11
	defb 0fch,001h	;d380   color 1
	defb 0feh,05ah,040h,05dh,045h	;d382   linea de 90,64 a 93,69
	defb 061h,041h	;d387   sigue hasta 97,65
	defb 05fh,03ah	;d389   sigue hasta 95,58
	defb 05ah,040h	;d38b   sigue hasta 90,64
	defb 0f9h,05eh,03fh,001h	;d38d   rellena desde 94,63 con el color 1
	defb 0feh,062h,046h,066h,04ah	;d391   linea de 98,70 a 102,74
	defb 0feh,06bh,050h,06eh,052h	;d396   linea de 107,80 a 110,82
	defb 0feh,061h,049h,061h,04ch	;d39b   linea de 97,73 a 97,76
	defb 064h,04dh	;d3a0   sigue hasta 100,77
	defb 0feh,06ah,054h,069h,054h	;d3a2   linea de 106,84 a 105,84
	defb 068h,052h	;d3a7   sigue hasta 104,82
	defb 065h,052h	;d3a9   sigue hasta 101,82
	defb 063h,055h	;d3ab   sigue hasta 99,85
	defb 061h,055h	;d3ad   sigue hasta 97,85
	defb 05fh,054h	;d3af   sigue hasta 95,84
	defb 0feh,05bh,054h,05dh,056h	;d3b1   linea de 91,84 a 93,86
	defb 0feh,046h,043h,042h,043h	;d3b6   linea de 70,67 a 66,67
	defb 03eh,046h	;d3bb   sigue hasta 62,70
	defb 03ah,04ch	;d3bd   sigue hasta 58,76
	defb 037h,04ch	;d3bf   sigue hasta 55,76
	defb 033h,054h	;d3c1   sigue hasta 51,84
	defb 0feh,03ah,04ch,042h,04dh	;d3c3   linea de 58,76 a 66,77
	defb 048h,050h	;d3c8   sigue hasta 72,80
	defb 04dh,056h	;d3ca   sigue hasta 77,86
	defb 04ah,05bh	;d3cc   sigue hasta 74,91
	defb 0feh,05eh,051h,059h,050h	;d3ce   linea de 94,81 a 89,80
	defb 057h,051h	;d3d3   sigue hasta 87,81
	defb 0ffh	;d3d5   fin

; Sakaguchi, el secretario
dibujo_d3d6:
	defb 0fch,008h	;d3d6   color 8
	defb 0fah,008h,008h,08fh,077h	;d3d8   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00bh	;d3dd   color 11
	defb 0feh,040h,050h,040h,045h	;d3df   linea de 64,80 a 64,69
	defb 037h,03fh	;d3e4   sigue hasta 55,63
	defb 034h,036h	;d3e6   sigue hasta 52,54
	defb 031h,034h	;d3e8   sigue hasta 49,52
	defb 02eh,02eh	;d3ea   sigue hasta 46,46
	defb 02bh,01ah	;d3ec   sigue hasta 43,26
	defb 02eh,012h	;d3ee   sigue hasta 46,18
	defb 032h,00dh	;d3f0   sigue hasta 50,13
	defb 03dh,009h	;d3f2   sigue hasta 61,9
	defb 04ch,009h	;d3f4   sigue hasta 76,9
	defb 059h,00bh	;d3f6   sigue hasta 89,11
	defb 061h,014h	;d3f8   sigue hasta 97,20
	defb 062h,01dh	;d3fa   sigue hasta 98,29
	defb 060h,02bh	;d3fc   sigue hasta 96,43
	defb 05fh,032h	;d3fe   sigue hasta 95,50
	defb 05ah,035h	;d400   sigue hasta 90,53
	defb 058h,03eh	;d402   sigue hasta 88,62
	defb 04fh,043h	;d404   sigue hasta 79,67
	defb 04fh,050h	;d406   sigue hasta 79,80
	defb 040h,050h	;d408   sigue hasta 64,80
	defb 0f9h,046h,014h,00bh	;d40a   rellena desde 70,20 con el color 11
	defb 0fch,001h	;d40e   color 1
	defb 0feh,02eh,02ch,02bh,01ah	;d410   linea de 46,44 a 43,26
	defb 02eh,012h	;d415   sigue hasta 46,18
	defb 032h,00dh	;d417   sigue hasta 50,13
	defb 03dh,009h	;d419   sigue hasta 61,9
	defb 04ch,009h	;d41b   sigue hasta 76,9
	defb 059h,00bh	;d41d   sigue hasta 89,11
	defb 061h,014h	;d41f   sigue hasta 97,20
	defb 062h,01dh	;d421   sigue hasta 98,29
	defb 060h,02bh	;d423   sigue hasta 96,43
	defb 05dh,02dh	;d425   sigue hasta 93,45
	defb 05eh,020h	;d427   sigue hasta 94,32
	defb 058h,019h	;d429   sigue hasta 88,25
	defb 04bh,01dh	;d42b   sigue hasta 75,29
	defb 04ch,022h	;d42d   sigue hasta 76,34
	defb 049h,020h	;d42f   sigue hasta 73,32
	defb 048h,01dh	;d431   sigue hasta 72,29
	defb 046h,022h	;d433   sigue hasta 70,34
	defb 048h,026h	;d435   sigue hasta 72,38
	defb 044h,022h	;d437   sigue hasta 68,34
	defb 044h,01eh	;d439   sigue hasta 68,30
	defb 041h,022h	;d43b   sigue hasta 65,34
	defb 041h,025h	;d43d   sigue hasta 65,37
	defb 041h,022h	;d43f   sigue hasta 65,34
	defb 041h,01dh	;d441   sigue hasta 65,29
	defb 035h,01bh	;d443   sigue hasta 53,27
	defb 031h,021h	;d445   sigue hasta 49,33
	defb 031h,02fh	;d447   sigue hasta 49,47
	defb 02eh,02ch	;d449   sigue hasta 46,44
	defb 0f9h,046h,014h,001h	;d44b   rellena desde 70,20 con el color 1
	defb 0feh,036h,023h,03ah,020h	;d44f   linea de 54,35 a 58,32
	defb 03fh,021h	;d454   sigue hasta 63,33
	defb 0feh,04eh,020h,054h,01eh	;d456   linea de 78,32 a 84,30
	defb 059h,020h	;d45b   sigue hasta 89,32
	defb 0feh,038h,028h,039h,025h	;d45d   linea de 56,40 a 57,37
	defb 03ch,024h	;d462   sigue hasta 60,36
	defb 040h,026h	;d464   sigue hasta 64,38
	defb 0feh,04fh,024h,052h,022h	;d466   linea de 79,36 a 82,34
	defb 056h,023h	;d46b   sigue hasta 86,35
	defb 058h,025h	;d46d   sigue hasta 88,37
	defb 0feh,03bh,028h,03bh,02bh	;d46f   linea de 59,40 a 59,43
	defb 03ch,02dh	;d474   sigue hasta 60,45
	defb 03fh,02dh	;d476   sigue hasta 63,45
	defb 03fh,02ah	;d478   sigue hasta 63,42
	defb 03eh,028h	;d47a   sigue hasta 62,40
	defb 03bh,028h	;d47c   sigue hasta 59,40
	defb 0f9h,03eh,02ah,001h	;d47e   rellena desde 62,42 con el color 1
	defb 0feh,052h,027h,051h,029h	;d482   linea de 82,39 a 81,41
	defb 052h,02ch	;d487   sigue hasta 82,44
	defb 055h,02ch	;d489   sigue hasta 85,44
	defb 056h,029h	;d48b   sigue hasta 86,41
	defb 055h,027h	;d48d   sigue hasta 85,39
	defb 052h,027h	;d48f   sigue hasta 82,39
	defb 0f9h,053h,029h,001h	;d491   rellena desde 83,41 con el color 1
	defb 0feh,040h,035h,044h,032h	;d495   linea de 64,53 a 68,50
	defb 044h,034h	;d49a   sigue hasta 68,52
	defb 04ah,034h	;d49c   sigue hasta 74,52
	defb 04ah,032h	;d49e   sigue hasta 74,50
	defb 04eh,035h	;d4a0   sigue hasta 78,53
	defb 0fch,00dh	;d4a2   color 13
	defb 0feh,042h,039h,041h,03eh	;d4a4   linea de 66,57 a 65,62
	defb 043h,041h	;d4a9   sigue hasta 67,65
	defb 04ch,041h	;d4ab   sigue hasta 76,65
	defb 04eh,03eh	;d4ad   sigue hasta 78,62
	defb 04dh,039h	;d4af   sigue hasta 77,57
	defb 047h,038h	;d4b1   sigue hasta 71,56
	defb 042h,039h	;d4b3   sigue hasta 66,57
	defb 0f9h,046h,03ch,00dh	;d4b5   rellena desde 70,60 con el color 13
	defb 0fch,003h	;d4b9   color 3
	defb 0feh,00dh,077h,01dh,059h	;d4bb   linea de 13,119 a 29,89
	defb 021h,052h	;d4c0   sigue hasta 33,82
	defb 02ah,04fh	;d4c2   sigue hasta 42,79
	defb 03bh,04bh	;d4c4   sigue hasta 59,75
	defb 03dh,047h	;d4c6   sigue hasta 61,71
	defb 040h,047h	;d4c8   sigue hasta 64,71
	defb 040h,04ah	;d4ca   sigue hasta 64,74
	defb 046h,04eh	;d4cc   sigue hasta 70,78
	defb 04ah,04eh	;d4ce   sigue hasta 74,78
	defb 04fh,04ah	;d4d0   sigue hasta 79,74
	defb 04fh,047h	;d4d2   sigue hasta 79,71
	defb 052h,047h	;d4d4   sigue hasta 82,71
	defb 053h,04bh	;d4d6   sigue hasta 83,75
	defb 06ch,04bh	;d4d8   sigue hasta 108,75
	defb 070h,04dh	;d4da   sigue hasta 112,77
	defb 082h,072h	;d4dc   sigue hasta 130,114
	defb 082h,077h	;d4de   sigue hasta 130,119
	defb 071h,077h	;d4e0   sigue hasta 113,119
	defb 06bh,06ah	;d4e2   sigue hasta 107,106
	defb 069h,077h	;d4e4   sigue hasta 105,119
	defb 02ah,077h	;d4e6   sigue hasta 42,119
	defb 028h,06ah	;d4e8   sigue hasta 40,106
	defb 022h,077h	;d4ea   sigue hasta 34,119
	defb 00dh,077h	;d4ec   sigue hasta 13,119
	defb 0f9h,032h,05ah,003h	;d4ee   rellena desde 50,90 con el color 3
	defb 0fch,00eh	;d4f2   color 14
	defb 0feh,046h,04eh,043h,051h	;d4f4   linea de 70,78 a 67,81
	defb 044h,058h	;d4f9   sigue hasta 68,88
	defb 043h,077h	;d4fb   sigue hasta 67,119
	defb 04fh,077h	;d4fd   sigue hasta 79,119
	defb 04bh,058h	;d4ff   sigue hasta 75,88
	defb 04dh,050h	;d501   sigue hasta 77,80
	defb 04ah,04eh	;d503   sigue hasta 74,78
	defb 046h,04eh	;d505   sigue hasta 70,78
	defb 0f9h,046h,064h,00eh	;d507   rellena desde 70,100 con el color 14
	defb 0feh,03bh,04ch,03ah,055h	;d50b   linea de 59,76 a 58,85
	defb 043h,051h	;d510   sigue hasta 67,81
	defb 0feh,04dh,050h,058h,054h	;d512   linea de 77,80 a 88,84
	defb 054h,04bh	;d517   sigue hasta 84,75
	defb 0feh,06bh,06ch,06ch,058h	;d519   linea de 107,108 a 108,88
	defb 0feh,028h,06dh,028h,05dh	;d51e   linea de 40,109 a 40,93
	defb 0ffh	;d523   fin

; El lago Mashu: Makiko
dibujo_d524:
	defb 0fch,007h	;d524   color 7
	defb 0fah,008h,008h,08fh,01dh	;d526   rectangulo lleno de 8,8 a 143,29
	defb 0fch,005h	;d52b   color 5
	defb 0fah,008h,01eh,08fh,077h	;d52d   rectangulo lleno de 8,30 a 143,119
	defb 0fch,00ch	;d532   color 12
	defb 0feh,008h,00fh,01ch,00eh	;d534   linea de 8,15 a 28,14
	defb 02dh,016h	;d539   sigue hasta 45,22
	defb 03ah,017h	;d53b   sigue hasta 58,23
	defb 045h,014h	;d53d   sigue hasta 69,20
	defb 058h,01ah	;d53f   sigue hasta 88,26
	defb 063h,018h	;d541   sigue hasta 99,24
	defb 06bh,019h	;d543   sigue hasta 107,25
	defb 076h,017h	;d545   sigue hasta 118,23
	defb 080h,019h	;d547   sigue hasta 128,25
	defb 088h,015h	;d549   sigue hasta 136,21
	defb 08fh,015h	;d54b   sigue hasta 143,21
	defb 08fh,01dh	;d54d   sigue hasta 143,29
	defb 008h,01dh	;d54f   sigue hasta 8,29
	defb 008h,00fh	;d551   sigue hasta 8,15
	defb 0f9h,046h,019h,00ch	;d553   rellena desde 70,25 con el color 12
	defb 0fch,003h	;d557   color 3
	defb 0feh,008h,00fh,014h,016h	;d559   linea de 8,15 a 20,22
	defb 018h,020h	;d55e   sigue hasta 24,32
	defb 008h,023h	;d560   sigue hasta 8,35
	defb 008h,00fh	;d562   sigue hasta 8,15
	defb 0f9h,00ah,019h,003h	;d564   rellena desde 10,25 con el color 3
	defb 0feh,08fh,011h,089h,014h	;d568   linea de 143,17 a 137,20
	defb 07eh,01fh	;d56d   sigue hasta 126,31
	defb 078h,021h	;d56f   sigue hasta 120,33
	defb 078h,025h	;d571   sigue hasta 120,37
	defb 07eh,026h	;d573   sigue hasta 126,38
	defb 083h,029h	;d575   sigue hasta 131,41
	defb 08fh,02ch	;d577   sigue hasta 143,44
	defb 08fh,011h	;d579   sigue hasta 143,17
	defb 0f9h,082h,01eh,003h	;d57b   rellena desde 130,30 con el color 3
	defb 0feh,053h,024h,04dh,02ah	;d57f   linea de 83,36 a 77,42
	defb 051h,02ch	;d584   sigue hasta 81,44
	defb 05dh,02dh	;d586   sigue hasta 93,45
	defb 05eh,029h	;d588   sigue hasta 94,41
	defb 059h,026h	;d58a   sigue hasta 89,38
	defb 053h,024h	;d58c   sigue hasta 83,36
	defb 0f9h,055h,028h,003h	;d58e   rellena desde 85,40 con el color 3
	defb 0fch,00eh	;d592   color 14
	defb 0feh,008h,036h,08fh,05fh	;d594   linea de 8,54 a 143,95
	defb 08fh,077h	;d599   sigue hasta 143,119
	defb 081h,077h	;d59b   sigue hasta 129,119
	defb 008h,050h	;d59d   sigue hasta 8,80
	defb 008h,036h	;d59f   sigue hasta 8,54
	defb 0f9h,032h,04bh,00eh	;d5a1   rellena desde 50,75 con el color 14
	defb 0fch,001h	;d5a5   color 1
	defb 0feh,008h,03ch,08fh,068h	;d5a7   linea de 8,60 a 143,104
	defb 0fch,00fh	;d5ac   color 15
	defb 0fah,058h,060h,05eh,077h	;d5ae   rectangulo lleno de 88,96 a 94,119
	defb 0feh,057h,061h,04dh,05fh	;d5b3   linea de 87,97 a 77,95
	defb 04ah,05bh	;d5b8   sigue hasta 74,91
	defb 04ah,058h	;d5ba   sigue hasta 74,88
	defb 04ch,056h	;d5bc   sigue hasta 76,86
	defb 063h,04ah	;d5be   sigue hasta 99,74
	defb 067h,049h	;d5c0   sigue hasta 103,73
	defb 06ah,04ch	;d5c2   sigue hasta 106,76
	defb 06eh,04bh	;d5c4   sigue hasta 110,75
	defb 072h,04ch	;d5c6   sigue hasta 114,76
	defb 074h,050h	;d5c8   sigue hasta 116,80
	defb 073h,054h	;d5ca   sigue hasta 115,84
	defb 067h,059h	;d5cc   sigue hasta 103,89
	defb 067h,060h	;d5ce   sigue hasta 103,96
	defb 062h,063h	;d5d0   sigue hasta 98,99
	defb 05eh,063h	;d5d2   sigue hasta 94,99
	defb 0f9h,05ah,055h,00fh	;d5d4   rellena desde 90,85 con el color 15
	defb 0fch,008h	;d5d8   color 8
	defb 0feh,00ch,077h,00fh,06eh	;d5da   linea de 12,119 a 15,110
	defb 00eh,063h	;d5df   sigue hasta 14,99
	defb 008h,06ah	;d5e1   sigue hasta 8,106
	defb 008h,051h	;d5e3   sigue hasta 8,81
	defb 00dh,049h	;d5e5   sigue hasta 13,73
	defb 014h,047h	;d5e7   sigue hasta 20,71
	defb 018h,047h	;d5e9   sigue hasta 24,71
	defb 02bh,047h	;d5eb   sigue hasta 43,71
	defb 030h,04ah	;d5ed   sigue hasta 48,74
	defb 032h,053h	;d5ef   sigue hasta 50,83
	defb 032h,058h	;d5f1   sigue hasta 50,88
	defb 030h,05ch	;d5f3   sigue hasta 48,92
	defb 02eh,064h	;d5f5   sigue hasta 46,100
	defb 02dh,06eh	;d5f7   sigue hasta 45,110
	defb 02eh,077h	;d5f9   sigue hasta 46,119
	defb 00ch,077h	;d5fb   sigue hasta 12,119
	defb 0f9h,01eh,05ah,008h	;d5fd   rellena desde 30,90 con el color 8
	defb 0fch,001h	;d601   color 1
	defb 0feh,019h,045h,014h,043h	;d603   linea de 25,69 a 20,67
	defb 010h,03dh	;d608   sigue hasta 16,61
	defb 00fh,034h	;d60a   sigue hasta 15,52
	defb 00fh,02eh	;d60c   sigue hasta 15,46
	defb 010h,025h	;d60e   sigue hasta 16,37
	defb 015h,01fh	;d610   sigue hasta 21,31
	defb 018h,01dh	;d612   sigue hasta 24,29
	defb 01ch,01eh	;d614   sigue hasta 28,30
	defb 020h,01ch	;d616   sigue hasta 32,28
	defb 029h,01ch	;d618   sigue hasta 41,28
	defb 030h,020h	;d61a   sigue hasta 48,32
	defb 034h,024h	;d61c   sigue hasta 52,36
	defb 035h,028h	;d61e   sigue hasta 53,40
	defb 034h,02eh	;d620   sigue hasta 52,46
	defb 032h,033h	;d622   sigue hasta 50,51
	defb 030h,039h	;d624   sigue hasta 48,57
	defb 02eh,039h	;d626   sigue hasta 46,57
	defb 020h,039h	;d628   sigue hasta 32,57
	defb 020h,045h	;d62a   sigue hasta 32,69
	defb 019h,045h	;d62c   sigue hasta 25,69
	defb 0f9h,028h,028h,001h	;d62e   rellena desde 40,40 con el color 1
	defb 0f9h,014h,041h,001h	;d632   rellena desde 20,65 con el color 1
	defb 0fch,00fh	;d636   color 15
	defb 0feh,019h,040h,01eh,042h	;d638   linea de 25,64 a 30,66
	defb 023h,044h	;d63d   sigue hasta 35,68
	defb 026h,043h	;d63f   sigue hasta 38,67
	defb 029h,042h	;d641   sigue hasta 41,66
	defb 02ah,044h	;d643   sigue hasta 42,68
	defb 02bh,047h	;d645   sigue hasta 43,71
	defb 029h,04ah	;d647   sigue hasta 41,74
	defb 023h,04ch	;d649   sigue hasta 35,76
	defb 01dh,04bh	;d64b   sigue hasta 29,75
	defb 018h,047h	;d64d   sigue hasta 24,71
	defb 019h,045h	;d64f   sigue hasta 25,69
	defb 019h,040h	;d651   sigue hasta 25,64
	defb 0f9h,01eh,046h,00fh	;d653   rellena desde 30,70 con el color 15
	defb 0feh,019h,045h,014h,047h	;d657   linea de 25,69 a 20,71
	defb 017h,04fh	;d65c   sigue hasta 23,79
	defb 018h,057h	;d65e   sigue hasta 24,87
	defb 018h,05eh	;d660   sigue hasta 24,94
	defb 016h,063h	;d662   sigue hasta 22,99
	defb 01eh,065h	;d664   sigue hasta 30,101
	defb 01fh,05bh	;d666   sigue hasta 31,91
	defb 01dh,052h	;d668   sigue hasta 29,82
	defb 01bh,04bh	;d66a   sigue hasta 27,75
	defb 019h,045h	;d66c   sigue hasta 25,69
	defb 0f9h,019h,050h,00fh	;d66e   rellena desde 25,80 con el color 15
	defb 0fch,00bh	;d672   color 11
	defb 0feh,019h,040h,019h,038h	;d674   linea de 25,64 a 25,56
	defb 018h,034h	;d679   sigue hasta 24,52
	defb 01dh,031h	;d67b   sigue hasta 29,49
	defb 023h,030h	;d67d   sigue hasta 35,48
	defb 026h,02dh	;d67f   sigue hasta 38,45
	defb 026h,02ah	;d681   sigue hasta 38,42
	defb 028h,02bh	;d683   sigue hasta 40,43
	defb 028h,02eh	;d685   sigue hasta 40,46
	defb 026h,031h	;d687   sigue hasta 38,49
	defb 02ch,031h	;d689   sigue hasta 44,49
	defb 02fh,02fh	;d68b   sigue hasta 47,47
	defb 02eh,036h	;d68d   sigue hasta 46,54
	defb 02eh,03bh	;d68f   sigue hasta 46,59
	defb 02dh,03fh	;d691   sigue hasta 45,63
	defb 02ah,041h	;d693   sigue hasta 42,65
	defb 026h,043h	;d695   sigue hasta 38,67
	defb 023h,044h	;d697   sigue hasta 35,68
	defb 01eh,042h	;d699   sigue hasta 30,66
	defb 019h,040h	;d69b   sigue hasta 25,64
	defb 0f9h,028h,037h,00bh	;d69d   rellena desde 40,55 con el color 11
	defb 0fch,001h	;d6a1   color 1
	defb 0feh,021h,033h,01eh,033h	;d6a3   linea de 33,51 a 30,51
	defb 01dh,034h	;d6a8   sigue hasta 29,52
	defb 01dh,037h	;d6aa   sigue hasta 29,55
	defb 01eh,038h	;d6ac   sigue hasta 30,56
	defb 01fh,038h	;d6ae   sigue hasta 31,56
	defb 01fh,034h	;d6b0   sigue hasta 31,52
	defb 01eh,033h	;d6b2   sigue hasta 30,51
	defb 0f9h,01eh,035h,001h	;d6b4   rellena desde 30,53 con el color 1
	defb 0feh,02ch,033h,029h,033h	;d6b8   linea de 44,51 a 41,51
	defb 028h,034h	;d6bd   sigue hasta 40,52
	defb 028h,038h	;d6bf   sigue hasta 40,56
	defb 029h,037h	;d6c1   sigue hasta 41,55
	defb 029h,033h	;d6c3   sigue hasta 41,51
	defb 0f9h,02fh,037h,001h	;d6c5   rellena desde 47,55 con el color 1
	defb 0fdh,026h,03bh	;d6c9   punto en 38,59
	defb 0fch,009h	;d6cc   color 9
	defb 0feh,023h,03eh,025h,040h	;d6ce   linea de 35,62 a 37,64
	defb 026h,03eh	;d6d3   sigue hasta 38,62
	defb 023h,03eh	;d6d5   sigue hasta 35,62
	defb 0fch,00ah	;d6d7   color 10
	defb 0feh,00ch,077h,00fh,06eh	;d6d9   linea de 12,119 a 15,110
	defb 018h,070h	;d6de   sigue hasta 24,112
	defb 022h,070h	;d6e0   sigue hasta 34,112
	defb 02dh,06eh	;d6e2   sigue hasta 45,110
	defb 02eh,077h	;d6e4   sigue hasta 46,119
	defb 00ch,077h	;d6e6   sigue hasta 12,119
	defb 0f9h,014h,076h,00ah	;d6e8   rellena desde 20,118 con el color 10
	defb 0fch,00eh	;d6ec   color 14
	defb 0feh,04ch,056h,04fh,056h	;d6ee   linea de 76,86 a 79,86
	defb 051h,059h	;d6f3   sigue hasta 81,89
	defb 052h,057h	;d6f5   sigue hasta 82,87
	defb 056h,057h	;d6f7   sigue hasta 86,87
	defb 058h,058h	;d6f9   sigue hasta 88,88
	defb 059h,05bh	;d6fb   sigue hasta 89,91
	defb 058h,05fh	;d6fd   sigue hasta 88,95
	defb 055h,060h	;d6ff   sigue hasta 85,96
	defb 0feh,052h,057h,06ah,04ch	;d701   linea de 82,87 a 106,76
	defb 0feh,04eh,059h,04dh,059h	;d706   linea de 78,89 a 77,89
	defb 04ch,05ah	;d70b   sigue hasta 76,90
	defb 04ch,05dh	;d70d   sigue hasta 76,93
	defb 04dh,05eh	;d70f   sigue hasta 77,94
	defb 04eh,05eh	;d711   sigue hasta 78,94
	defb 050h,05bh	;d713   sigue hasta 80,91
	defb 04eh,059h	;d715   sigue hasta 78,89
	defb 0f9h,04eh,05ch,00eh	;d717   rellena desde 78,92 con el color 14
	defb 0feh,054h,05ah,052h,05bh	;d71b   linea de 84,90 a 82,91
	defb 052h,05ch	;d720   sigue hasta 82,92
	defb 053h,05eh	;d722   sigue hasta 83,94
	defb 055h,05eh	;d724   sigue hasta 85,94
	defb 056h,05ch	;d726   sigue hasta 86,92
	defb 055h,05ah	;d728   sigue hasta 85,90
	defb 0f9h,054h,05dh,00eh	;d72a   rellena desde 84,93 con el color 14
	defb 0feh,068h,059h,068h,056h	;d72e   linea de 104,89 a 104,86
	defb 064h,056h	;d733   sigue hasta 100,86
	defb 060h,059h	;d735   sigue hasta 96,89
	defb 060h,061h	;d737   sigue hasta 96,97
	defb 05ah,060h	;d739   sigue hasta 90,96
	defb 0feh,062h,064h,062h,059h	;d73b   linea de 98,100 a 98,89
	defb 064h,056h	;d740   sigue hasta 100,86
	defb 0feh,058h,062h,05eh,063h	;d742   linea de 88,98 a 94,99
	defb 0feh,057h,05fh,060h,05dh	;d747   linea de 87,95 a 96,93
	defb 0ffh	;d74c   fin

; Monbetsu
dibujo_d74d:
	defb 0fch,007h	;d74d   color 7
	defb 0fah,008h,008h,08fh,077h	;d74f   rectangulo lleno de 8,8 a 143,119
	defb 0fch,005h	;d754   color 5
	defb 0fah,008h,03bh,08fh,077h	;d756   rectangulo lleno de 8,59 a 143,119
	defb 0fch,00bh	;d75b   color 11
	defb 0feh,008h,045h,041h,045h	;d75d   linea de 8,69 a 65,69
	defb 036h,046h	;d762   sigue hasta 54,70
	defb 032h,047h	;d764   sigue hasta 50,71
	defb 031h,049h	;d766   sigue hasta 49,73
	defb 038h,04dh	;d768   sigue hasta 56,77
	defb 04bh,04ch	;d76a   sigue hasta 75,76
	defb 05fh,04eh	;d76c   sigue hasta 95,78
	defb 067h,050h	;d76e   sigue hasta 103,80
	defb 08fh,052h	;d770   sigue hasta 143,82
	defb 08fh,077h	;d772   sigue hasta 143,119
	defb 008h,077h	;d774   sigue hasta 8,119
	defb 008h,045h	;d776   sigue hasta 8,69
	defb 0fah,008h,057h,08fh,077h	;d778   rectangulo lleno de 8,87 a 143,119
	defb 0f9h,014h,055h,00bh	;d77d   rellena desde 20,85 con el color 11
	defb 0fch,003h	;d781   color 3
	defb 0feh,008h,064h,037h,057h	;d783   linea de 8,100 a 55,87
	defb 046h,059h	;d788   sigue hasta 70,89
	defb 05eh,04eh	;d78a   sigue hasta 94,78
	defb 073h,04ch	;d78c   sigue hasta 115,76
	defb 082h,041h	;d78e   sigue hasta 130,65
	defb 086h,045h	;d790   sigue hasta 134,69
	defb 08fh,046h	;d792   sigue hasta 143,70
	defb 08fh,077h	;d794   sigue hasta 143,119
	defb 008h,077h	;d796   sigue hasta 8,119
	defb 008h,064h	;d798   sigue hasta 8,100
	defb 0fah,008h,064h,08fh,077h	;d79a   rectangulo lleno de 8,100 a 143,119
	defb 0f9h,07dh,04eh,003h	;d79f   rellena desde 125,78 con el color 3
	defb 0fch,002h	;d7a3   color 2
	defb 0feh,008h,033h,010h,038h	;d7a5   linea de 8,51 a 16,56
	defb 023h,059h	;d7aa   sigue hasta 35,89
	defb 04bh,062h	;d7ac   sigue hasta 75,98
	defb 05fh,05ch	;d7ae   sigue hasta 95,92
	defb 06dh,05bh	;d7b0   sigue hasta 109,91
	defb 082h,054h	;d7b2   sigue hasta 130,84
	defb 08fh,04dh	;d7b4   sigue hasta 143,77
	defb 08fh,077h	;d7b6   sigue hasta 143,119
	defb 008h,077h	;d7b8   sigue hasta 8,119
	defb 008h,033h	;d7ba   sigue hasta 8,51
	defb 0fah,008h,065h,08fh,077h	;d7bc   rectangulo lleno de 8,101 a 143,119
	defb 0f9h,00ah,059h,002h	;d7c1   rellena desde 10,89 con el color 2
	defb 0fch,00ah	;d7c5   color 10
	defb 0feh,008h,063h,026h,065h	;d7c7   linea de 8,99 a 38,101
	defb 065h,062h	;d7cc   sigue hasta 101,98
	defb 08fh,077h	;d7ce   sigue hasta 143,119
	defb 008h,077h	;d7d0   sigue hasta 8,119
	defb 008h,063h	;d7d2   sigue hasta 8,99
	defb 0fah,008h,06ch,08fh,077h	;d7d4   rectangulo lleno de 8,108 a 143,119
	defb 0f9h,00ah,065h,00ah	;d7d9   rellena desde 10,101 con el color 10
	defb 0fch,00ch	;d7dd   color 12
	defb 0feh,071h,051h,05eh,04eh	;d7df   linea de 113,81 a 94,78
	defb 056h,049h	;d7e4   sigue hasta 86,73
	defb 050h,041h	;d7e6   sigue hasta 80,65
	defb 04ah,027h	;d7e8   sigue hasta 74,39
	defb 049h,015h	;d7ea   sigue hasta 73,21
	defb 04dh,008h	;d7ec   sigue hasta 77,8
	defb 08fh,008h	;d7ee   sigue hasta 143,8
	defb 08fh,04ch	;d7f0   sigue hasta 143,76
	defb 087h,051h	;d7f2   sigue hasta 135,81
	defb 071h,051h	;d7f4   sigue hasta 113,81
	defb 0fah,05fh,008h,08fh,045h	;d7f6   rectangulo lleno de 95,8 a 143,69
	defb 0f9h,055h,032h,00ch	;d7fb   rellena desde 85,50 con el color 12
	defb 0fch,00dh	;d7ff   color 13
	defb 0feh,077h,077h,078h,06ah	;d801   linea de 119,119 a 120,106
	defb 06ch,045h	;d806   sigue hasta 108,69
	defb 061h,03ch	;d808   sigue hasta 97,60
	defb 062h,038h	;d80a   sigue hasta 98,56
	defb 06fh,03eh	;d80c   sigue hasta 111,62
	defb 06ah,027h	;d80e   sigue hasta 106,39
	defb 06bh,013h	;d810   sigue hasta 107,19
	defb 070h,010h	;d812   sigue hasta 112,16
	defb 074h,02dh	;d814   sigue hasta 116,45
	defb 080h,04ch	;d816   sigue hasta 128,76
	defb 085h,041h	;d818   sigue hasta 133,65
	defb 08ah,041h	;d81a   sigue hasta 138,65
	defb 085h,04fh	;d81c   sigue hasta 133,79
	defb 086h,05ah	;d81e   sigue hasta 134,90
	defb 087h,064h	;d820   sigue hasta 135,100
	defb 08fh,077h	;d822   sigue hasta 143,119
	defb 077h,077h	;d824   sigue hasta 119,119
	defb 0f9h,082h,06eh,00dh	;d826   rellena desde 130,110 con el color 13
	defb 0ffh	;d82a   fin

; Susukino, en Sapporo, y el Koropokkuri
dibujo_d82b:
	defb 0fch,007h	;d82b   color 7
	defb 0fah,008h,008h,08fh,034h	;d82d   rectangulo lleno de 8,8 a 143,52
	defb 0fch,00eh	;d832   color 14
	defb 0fah,008h,034h,08fh,077h	;d834   rectangulo lleno de 8,52 a 143,119
	defb 0fch,00fh	;d839   color 15
	defb 0feh,060h,008h,060h,057h	;d83b   linea de 96,8 a 96,87
	defb 08fh,062h	;d840   sigue hasta 143,98
	defb 08fh,008h	;d842   sigue hasta 143,8
	defb 060h,008h	;d844   sigue hasta 96,8
	defb 0fah,060h,008h,08fh,057h	;d846   rectangulo lleno de 96,8 a 143,87
	defb 0f9h,08ch,05ah,00fh	;d84b   rellena desde 140,90 con el color 15
	defb 0fch,00bh	;d84f   color 11
	defb 0feh,064h,025h,05ch,032h	;d851   linea de 100,37 a 92,50
	defb 08fh,02ch	;d856   sigue hasta 143,44
	defb 08fh,01eh	;d858   sigue hasta 143,30
	defb 064h,025h	;d85a   sigue hasta 100,37
	defb 0f9h,069h,028h,00bh	;d85c   rellena desde 105,40 con el color 11
	defb 0fch,005h	;d860   color 5
	defb 0feh,065h,033h,065h,050h	;d862   linea de 101,51 a 101,80
	defb 071h,052h	;d867   sigue hasta 113,82
	defb 071h,031h	;d869   sigue hasta 113,49
	defb 065h,033h	;d86b   sigue hasta 101,51
	defb 0f9h,06ah,037h,005h	;d86d   rellena desde 106,55 con el color 5
	defb 0fch,006h	;d871   color 6
	defb 0feh,079h,032h,079h,05ch	;d873   linea de 121,50 a 121,92
	defb 08bh,060h	;d878   sigue hasta 139,96
	defb 08bh,02fh	;d87a   sigue hasta 139,47
	defb 079h,032h	;d87c   sigue hasta 121,50
	defb 0f9h,07dh,033h,006h	;d87e   rellena desde 125,51 con el color 6
	defb 0fch,00fh	;d882   color 15
	defb 0feh,07bh,046h,07ah,047h	;d884   linea de 123,70 a 122,71
	defb 07ah,049h	;d889   sigue hasta 122,73
	defb 07ch,04bh	;d88b   sigue hasta 124,75
	defb 07eh,04bh	;d88d   sigue hasta 126,75
	defb 07fh,049h	;d88f   sigue hasta 127,73
	defb 07fh,047h	;d891   sigue hasta 127,71
	defb 07eh,046h	;d893   sigue hasta 126,70
	defb 07bh,046h	;d895   sigue hasta 123,70
	defb 0f9h,07ch,048h,00fh	;d897   rellena desde 124,72 con el color 15
	defb 0fch,00fh	;d89b   color 15
	defb 0feh,008h,00dh,02fh,00dh	;d89d   linea de 8,13 a 47,13
	defb 04fh,01ch	;d8a2   sigue hasta 79,28
	defb 04fh,04fh	;d8a4   sigue hasta 79,79
	defb 03ah,054h	;d8a6   sigue hasta 58,84
	defb 008h,054h	;d8a8   sigue hasta 8,84
	defb 008h,00dh	;d8aa   sigue hasta 8,13
	defb 0fah,00ah,01ch,04fh,04fh	;d8ac   rectangulo lleno de 10,28 a 79,79
	defb 0f9h,00ah,014h,00fh	;d8b1   rellena desde 10,20 con el color 15
	defb 0fch,006h	;d8b5   color 6
	defb 0feh,047h,050h,047h,03fh	;d8b7   linea de 71,80 a 71,63
	defb 041h,03dh	;d8bc   sigue hasta 65,61
	defb 041h,052h	;d8be   sigue hasta 65,82
	defb 047h,050h	;d8c0   sigue hasta 71,80
	defb 0f9h,046h,046h,006h	;d8c2   rellena desde 70,70 con el color 6
	defb 0fch,00bh	;d8c6   color 11
	defb 0feh,008h,017h,039h,025h	;d8c8   linea de 8,23 a 57,37
	defb 039h,057h	;d8cd   sigue hasta 57,87
	defb 008h,067h	;d8cf   sigue hasta 8,103
	defb 008h,017h	;d8d1   sigue hasta 8,23
	defb 0fah,00ah,025h,039h,057h	;d8d3   rectangulo lleno de 10,37 a 57,87
	defb 0f9h,00ah,01eh,00bh	;d8d8   rellena desde 10,30 con el color 11
	defb 0fch,001h	;d8dc   color 1
	defb 0feh,02fh,00dh,02fh,021h	;d8de   linea de 47,13 a 47,33
	defb 0fch,003h	;d8e3   color 3
	defb 0feh,008h,014h,008h,034h	;d8e5   linea de 8,20 a 8,52
	defb 038h,039h	;d8ea   sigue hasta 56,57
	defb 038h,021h	;d8ec   sigue hasta 56,33
	defb 008h,014h	;d8ee   sigue hasta 8,20
	defb 0f9h,014h,01eh,003h	;d8f0   rellena desde 20,30 con el color 3
	defb 0fch,00eh	;d8f4   color 14
	defb 0feh,008h,014h,038h,021h	;d8f6   linea de 8,20 a 56,33
	defb 0fch,001h	;d8fb   color 1
	defb 0feh,050h,04ch,05fh,04ch	;d8fd   linea de 80,76 a 95,76
	defb 0feh,013h,01bh,017h,01ch	;d902   linea de 19,27 a 23,28
	defb 015h,01eh	;d907   sigue hasta 21,30
	defb 017h,01fh	;d909   sigue hasta 23,31
	defb 017h,021h	;d90b   sigue hasta 23,33
	defb 013h,021h	;d90d   sigue hasta 19,33
	defb 0feh,01ah,01ch,019h,022h	;d90f   linea de 26,28 a 25,34
	defb 0feh,01bh,01dh,01fh,01eh	;d914   linea de 27,29 a 31,30
	defb 0feh,01dh,01dh,01dh,022h	;d919   linea de 29,29 a 29,34
	defb 01bh,022h	;d91e   sigue hasta 27,34
	defb 01bh,020h	;d920   sigue hasta 27,32
	defb 01fh,022h	;d922   sigue hasta 31,34
	defb 0feh,022h,01fh,027h,020h	;d924   linea de 34,31 a 39,32
	defb 0feh,024h,01eh,023h,023h	;d929   linea de 36,30 a 35,35
	defb 0feh,025h,021h,027h,022h	;d92e   linea de 37,33 a 39,34
	defb 0feh,025h,023h,027h,024h	;d933   linea de 37,35 a 39,36
	defb 0feh,00ch,027h,012h,028h	;d938   linea de 12,39 a 18,40
	defb 012h,032h	;d93d   sigue hasta 18,50
	defb 00ch,031h	;d93f   sigue hasta 12,49
	defb 0feh,015h,029h,015h,032h	;d941   linea de 21,41 a 21,50
	defb 01bh,033h	;d946   sigue hasta 27,51
	defb 01bh,02ah	;d948   sigue hasta 27,42
	defb 015h,029h	;d94a   sigue hasta 21,41
	defb 0feh,01dh,02bh,022h,02ch	;d94c   linea de 29,43 a 34,44
	defb 0feh,020h,029h,020h,033h	;d951   linea de 32,41 a 32,51
	defb 0feh,01eh,02dh,01eh,032h	;d956   linea de 30,45 a 30,50
	defb 0feh,022h,02eh,022h,032h	;d95b   linea de 34,46 a 34,50
	defb 0fbh,025h,029h,027h,02bh	;d960   rectangulo de 37,41 a 39,43
	defb 0feh,025h,02eh,025h,030h	;d965   linea de 37,46 a 37,48
	defb 0feh,027h,02eh,027h,030h	;d96a   linea de 39,46 a 39,48
	defb 0feh,028h,02fh,025h,033h	;d96f   linea de 40,47 a 37,51
	defb 0feh,029h,02fh,02ah,02ch	;d974   linea de 41,47 a 42,44
	defb 02ch,02dh	;d979   sigue hasta 44,45
	defb 02bh,032h	;d97b   sigue hasta 43,50
	defb 02ah,034h	;d97d   sigue hasta 42,52
	defb 0feh,02eh,02eh,02eh,031h	;d97f   linea de 46,46 a 46,49
	defb 0feh,030h,02eh,030h,033h	;d984   linea de 48,46 a 48,51
	defb 02fh,035h	;d989   sigue hasta 47,53
	defb 0fch,00fh	;d98b   color 15
	defb 0feh,00eh,064h,00eh,037h	;d98d   linea de 14,100 a 14,55
	defb 02ch,03ah	;d992   sigue hasta 44,58
	defb 02ch,05bh	;d994   sigue hasta 44,91
	defb 00eh,064h	;d996   sigue hasta 14,100
	defb 0fah,010h,03ah,02ch,05bh	;d998   rectangulo lleno de 16,58 a 44,91
	defb 0f9h,012h,038h,00fh	;d99d   rellena desde 18,56 con el color 15
	defb 0fch,004h	;d9a1   color 4
	defb 0feh,00eh,036h,00eh,040h	;d9a3   linea de 14,54 a 14,64
	defb 016h,040h	;d9a8   sigue hasta 22,64
	defb 018h,03ch	;d9aa   sigue hasta 24,60
	defb 019h,040h	;d9ac   sigue hasta 25,64
	defb 021h,040h	;d9ae   sigue hasta 33,64
	defb 023h,03ch	;d9b0   sigue hasta 35,60
	defb 025h,040h	;d9b2   sigue hasta 37,64
	defb 02ch,041h	;d9b4   sigue hasta 44,65
	defb 02ch,03ah	;d9b6   sigue hasta 44,58
	defb 00eh,036h	;d9b8   sigue hasta 14,54
	defb 0f9h,011h,03ch,004h	;d9ba   rellena desde 17,60 con el color 4
	defb 0ffh	;d9be   fin

; Gen, el doble de Masuda
dibujo_d9bf:
	defb 0fch,00dh	;d9bf   color 13
	defb 0fah,008h,008h,08fh,077h	;d9c1   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00bh	;d9c6   color 11
	defb 0feh,008h,065h,00dh,05dh	;d9c8   linea de 8,101 a 13,93
	defb 016h,055h	;d9cd   sigue hasta 22,85
	defb 021h,055h	;d9cf   sigue hasta 33,85
	defb 02dh,055h	;d9d1   sigue hasta 45,85
	defb 037h,053h	;d9d3   sigue hasta 55,83
	defb 03ah,050h	;d9d5   sigue hasta 58,80
	defb 03dh,044h	;d9d7   sigue hasta 61,68
	defb 05eh,044h	;d9d9   sigue hasta 94,68
	defb 05eh,051h	;d9db   sigue hasta 94,81
	defb 061h,055h	;d9dd   sigue hasta 97,85
	defb 069h,055h	;d9df   sigue hasta 105,85
	defb 073h,057h	;d9e1   sigue hasta 115,87
	defb 07eh,05ah	;d9e3   sigue hasta 126,90
	defb 083h,05dh	;d9e5   sigue hasta 131,93
	defb 089h,065h	;d9e7   sigue hasta 137,101
	defb 08fh,077h	;d9e9   sigue hasta 143,119
	defb 008h,077h	;d9eb   sigue hasta 8,119
	defb 008h,065h	;d9ed   sigue hasta 8,101
	defb 0fah,014h,05dh,07dh,077h	;d9ef   rectangulo lleno de 20,93 a 125,119
	defb 0f9h,046h,055h,00bh	;d9f4   rellena desde 70,85 con el color 11
	defb 0fch,00fh	;d9f8   color 15
	defb 0feh,019h,077h,01fh,06ch	;d9fa   linea de 25,119 a 31,108
	defb 021h,055h	;d9ff   sigue hasta 33,85
	defb 02ch,054h	;da01   sigue hasta 44,84
	defb 02eh,06ah	;da03   sigue hasta 46,106
	defb 033h,071h	;da05   sigue hasta 51,113
	defb 042h,075h	;da07   sigue hasta 66,117
	defb 05ah,075h	;da09   sigue hasta 90,117
	defb 061h,071h	;da0b   sigue hasta 97,113
	defb 068h,065h	;da0d   sigue hasta 104,101
	defb 069h,055h	;da0f   sigue hasta 105,85
	defb 073h,057h	;da11   sigue hasta 115,87
	defb 073h,067h	;da13   sigue hasta 115,103
	defb 076h,073h	;da15   sigue hasta 118,115
	defb 078h,077h	;da17   sigue hasta 120,119
	defb 019h,077h	;da19   sigue hasta 25,119
	defb 0f9h,028h,06eh,00fh	;da1b   rellena desde 40,110 con el color 15
	defb 0fch,00bh	;da1f   color 11
	defb 0feh,036h,035h,036h,02eh	;da21   linea de 54,53 a 54,46
	defb 038h,023h	;da26   sigue hasta 56,35
	defb 038h,01ch	;da28   sigue hasta 56,28
	defb 037h,00eh	;da2a   sigue hasta 55,14
	defb 03dh,00ah	;da2c   sigue hasta 61,10
	defb 064h,009h	;da2e   sigue hasta 100,9
	defb 06fh,00ch	;da30   sigue hasta 111,12
	defb 077h,00eh	;da32   sigue hasta 119,14
	defb 075h,013h	;da34   sigue hasta 117,19
	defb 072h,01eh	;da36   sigue hasta 114,30
	defb 072h,029h	;da38   sigue hasta 114,41
	defb 072h,030h	;da3a   sigue hasta 114,48
	defb 074h,031h	;da3c   sigue hasta 116,49
	defb 073h,03ah	;da3e   sigue hasta 115,58
	defb 06eh,03eh	;da40   sigue hasta 110,62
	defb 06bh,046h	;da42   sigue hasta 107,70
	defb 064h,04eh	;da44   sigue hasta 100,78
	defb 05ah,054h	;da46   sigue hasta 90,84
	defb 04fh,054h	;da48   sigue hasta 79,84
	defb 045h,04ch	;da4a   sigue hasta 69,76
	defb 03dh,044h	;da4c   sigue hasta 61,68
	defb 03ch,03dh	;da4e   sigue hasta 60,61
	defb 038h,03ah	;da50   sigue hasta 56,58
	defb 036h,035h	;da52   sigue hasta 54,53
	defb 0fah,041h,00fh,069h,041h	;da54   rectangulo lleno de 65,15 a 105,65
	defb 0f9h,03bh,032h,00bh	;da59   rellena desde 59,50 con el color 11
	defb 0fch,001h	;da5d   color 1
	defb 0feh,036h,02eh,038h,023h	;da5f   linea de 54,46 a 56,35
	defb 037h,00eh	;da64   sigue hasta 55,14
	defb 03dh,00ah	;da66   sigue hasta 61,10
	defb 064h,009h	;da68   sigue hasta 100,9
	defb 06fh,00ch	;da6a   sigue hasta 111,12
	defb 077h,00eh	;da6c   sigue hasta 119,14
	defb 075h,013h	;da6e   sigue hasta 117,19
	defb 072h,029h	;da70   sigue hasta 114,41
	defb 072h,030h	;da72   sigue hasta 114,48
	defb 06fh,030h	;da74   sigue hasta 111,48
	defb 06fh,029h	;da76   sigue hasta 111,41
	defb 06bh,029h	;da78   sigue hasta 107,41
	defb 05eh,02ah	;da7a   sigue hasta 94,42
	defb 04bh,02ah	;da7c   sigue hasta 75,42
	defb 03fh,027h	;da7e   sigue hasta 63,39
	defb 03dh,02dh	;da80   sigue hasta 61,45
	defb 03ch,032h	;da82   sigue hasta 60,50
	defb 036h,02eh	;da84   sigue hasta 54,46
	defb 0fah,03ch,00fh,071h,026h	;da86   rectangulo lleno de 60,15 a 113,38
	defb 0f9h,03ah,013h,001h	;da8b   rellena desde 58,19 con el color 1
	defb 0feh,041h,02dh,041h,02fh	;da8f   linea de 65,45 a 65,47
	defb 048h,02eh	;da94   sigue hasta 72,46
	defb 052h,02fh	;da96   sigue hasta 82,47
	defb 052h,02dh	;da98   sigue hasta 82,45
	defb 048h,02bh	;da9a   sigue hasta 72,43
	defb 041h,02dh	;da9c   sigue hasta 65,45
	defb 0f9h,048h,02ch,001h	;da9e   rellena desde 72,44 con el color 1
	defb 0feh,05bh,02eh,05bh,030h	;daa2   linea de 91,46 a 91,48
	defb 064h,02fh	;daa7   sigue hasta 100,47
	defb 06bh,031h	;daa9   sigue hasta 107,49
	defb 06ch,02fh	;daab   sigue hasta 108,47
	defb 064h,02ch	;daad   sigue hasta 100,44
	defb 05bh,02eh	;daaf   sigue hasta 91,46
	defb 0f9h,064h,02dh,001h	;dab1   rellena desde 100,45 con el color 1
	defb 0feh,045h,035h,049h,033h	;dab5   linea de 69,53 a 73,51
	defb 04dh,033h	;daba   sigue hasta 77,51
	defb 050h,034h	;dabc   sigue hasta 80,52
	defb 0feh,05dh,035h,061h,034h	;dabe   linea de 93,53 a 97,52
	defb 065h,034h	;dac3   sigue hasta 101,52
	defb 067h,036h	;dac5   sigue hasta 103,54
	defb 0feh,050h,03fh,04fh,040h	;dac7   linea de 80,63 a 79,64
	defb 056h,043h	;dacc   sigue hasta 86,67
	defb 05ah,042h	;dace   sigue hasta 90,66
	defb 05ah,03fh	;dad0   sigue hasta 90,63
	defb 0feh,04ch,047h,05dh,047h	;dad2   linea de 76,71 a 93,71
	defb 0feh,052h,04bh,057h,04bh	;dad7   linea de 82,75 a 87,75
	defb 0fch,00fh	;dadc   color 15
	defb 0feh,031h,028h,02fh,023h	;dade   linea de 49,40 a 47,35
	defb 033h,021h	;dae3   sigue hasta 51,33
	defb 030h,020h	;dae5   sigue hasta 48,32
	defb 033h,019h	;dae7   sigue hasta 51,25
	defb 038h,01ch	;dae9   sigue hasta 56,28
	defb 049h,01eh	;daeb   sigue hasta 73,30
	defb 061h,020h	;daed   sigue hasta 97,32
	defb 072h,01eh	;daef   sigue hasta 114,30
	defb 072h,029h	;daf1   sigue hasta 114,41
	defb 06bh,029h	;daf3   sigue hasta 107,41
	defb 05eh,02ah	;daf5   sigue hasta 94,42
	defb 04bh,02ah	;daf7   sigue hasta 75,42
	defb 03fh,027h	;daf9   sigue hasta 63,39
	defb 038h,024h	;dafb   sigue hasta 56,36
	defb 031h,028h	;dafd   sigue hasta 49,40
	defb 0f9h,050h,023h,00fh	;daff   rellena desde 80,35 con el color 15
	defb 0fch,00ah	;db03   color 10
	defb 0feh,041h,04ah,047h,051h	;db05   linea de 65,74 a 71,81
	defb 050h,054h	;db0a   sigue hasta 80,84
	defb 059h,054h	;db0c   sigue hasta 89,84
	defb 05dh,052h	;db0e   sigue hasta 93,82
	defb 0feh,032h,061h,043h,067h	;db10   linea de 50,97 a 67,103
	defb 0feh,04dh,06ah,050h,06bh	;db15   linea de 77,106 a 80,107
	defb 052h,069h	;db1a   sigue hasta 82,105
	defb 0feh,058h,067h,064h,063h	;db1c   linea de 88,103 a 100,99
	defb 0ffh	;db21   fin

; Memoria del autor: el cargador en BASIC, con su SAVE
resto_3:
	defb 05fh,0b1h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0b1h,05fh,026h	;db22
	defb 060h,09ch,08eh,092h,0f3h,024h,012h,0aeh,00ch,002h,00dh,0bfh,0f1h,0e5h,05fh,0b1h	;db32
	defb 05fh,026h,060h,09ch,09ch,092h,0f3h,024h,012h,0aeh,00ch,002h,00dh,0bfh,0f1h,022h	;db42
	defb 001h,000h,004h,0f3h,004h,00ch,055h,010h,040h,01dh,05eh,003h,001h,00ah,000h,095h	;db52
	defb 0edh,0d4h,0ffh,077h,076h,0e5h,05fh,0b1h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,09ch	;db62
	defb 09fh,092h,0f3h,010h,000h,0c0h,004h,084h,002h,08bh,0f3h,090h,0deh,010h,000h,0f3h	;db72
	defb 004h,065h,0dch,01dh,084h,0f3h,06bh,042h,000h,024h,06bh,01dh,084h,0dbh,062h,0f3h	;db82
	defb 062h,001h,046h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;db92
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;dba2
	defb 05ch,00fh,05ch,00fh,09dh,00dh,001h,000h,03fh,001h,07fh,004h,0ech,0fbh,0e1h,0fbh	;dbb2
	defb 05eh,00dh,0e8h,00ch,09fh,000h,000h,000h,000h,004h,0fch,000h,003h,000h,09fh,000h	;dbc2
	defb 093h,000h,0ffh,000h,031h,001h,00ah,00fh,085h,00dh,042h,00dh,081h,00ah,02bh,009h	;dbd2
	defb 0d3h,008h,042h,00dh,009h,00dh,047h,0d3h,06fh,0d0h,092h,0f3h,062h,002h,09eh,0deh	;dbe2
	defb 06bh,0dfh,009h,0c9h,048h,0d3h,06fh,0d0h,062h,024h,016h,0d8h,062h,024h,0c3h,038h	;dbf2
	defb 0d7h,0c3h,038h,0d7h,0c3h,00fh,0dch,0c3h,02ch,0dch,0c3h,043h,0dch,0edh,073h,004h	;dc02
	defb 0f3h,031h,000h,0dch,0cdh,068h,0f3h,0fbh,0cdh,034h,040h,0f5h,0cdh,06bh,0f3h,0fbh	;dc12
	defb 0f1h,0edh,07bh,004h,0f3h,03eh,000h,0c8h,03dh,0c9h,0edh,073h,004h,0f3h,031h,000h	;dc22
	defb 0dch,0cdh,068h,0f3h,0fbh,0cdh,078h,040h,0cdh,06bh,0f3h,0fbh,0edh,07bh,004h,0f3h	;dc32
	defb 0c9h,079h,0edh,073h,004h,0f3h,031h,000h,0dch,0cdh,068h,0f3h,0fbh,0cdh,08fh,040h	;dc42
	defb 0cdh,06bh,0f3h,0fbh,0edh,07bh,004h,0f3h,0c9h,000h,043h,04fh,04dh,04dh,041h,065h	;dc52
	defb 0dch,06eh,0ddh,000h,090h,0deh,0ffh,000h,000h,000h,000h,000h,0ffh,014h,080h,064h	;dc62
	defb 000h,03ah,08fh,0e6h,053h,041h,056h,045h,022h,04ch,04fh,041h,044h,045h,052h,000h	;dc72
	defb 021h,080h,06eh,000h,092h,020h,00fh,014h,02ch,00ch,0ffh,0a5h,000h,03dh,080h,078h	;dc82
	defb 000h,0c5h,020h,012h,03ah,0a0h,020h,00fh,01eh,03ah,0bdh,020h,00fh,00fh,02ch,012h	;dc92
	defb 02ch,012h,03ah,09fh,03ah,0cch,020h,0ebh,000h,04ch,080h,082h,000h,0cfh,022h,046h	;dca2
	defb 04fh,04eh,054h,02eh,04fh,042h,04ah,000h,069h,080h,08ch,000h,0c9h,028h,018h,029h	;dcb2
	defb 0efh,011h,03ah,0c9h,028h,016h,029h,0efh,00ch,000h,008h,03ah,0c9h,028h,017h,029h	;dcc2
	defb 0efh,00ch,000h,00bh,000h,071h,080h,096h,000h,0c5h,020h,012h,000h,077h,080h,0a0h	;dcd2
	defb 000h,08ch,000h,089h,080h,0aah,000h,082h,020h,049h,0efh,00ch,000h,0b0h,020h,0d9h	;dce2
	defb 020h,00ch,00ch,0b0h,000h,0a3h,080h,0b4h,000h,020h,087h,020h,044h,024h,03ah,098h	;dcf2
	defb 020h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h,029h,000h,0a9h	;dd02
	defb 080h,0beh,000h,083h,000h,0bch,080h,0c8h,000h,097h,020h,0ddh,0efh,00ch,000h,0b0h	;dd12
	defb 03ah,041h,0efh,0ddh,028h,011h,029h,000h,0c4h,080h,0d2h,000h,03ah,08fh,0e6h,000h	;dd22
	defb 0e5h,080h,0dch,000h,0d8h,020h,016h,02ch,01ah,03ah,091h,022h,04ch,04fh,047h,020h	;dd32
	defb 049h,04eh,020h,053h,04fh,046h,054h,020h,050h,052h,045h,053h,045h,04eh,054h,053h	;dd42
	defb 000h,009h,081h,0e6h,000h,091h,020h,0dfh,014h,029h,03bh,022h,04fh,048h,04fh,054h	;dd52
	defb 053h,055h,04bh,055h,020h,04eh,049h,020h,04bh,049h,059h,055h,000h,060h,09ch,09fh	;dd62
	defb 092h,0f3h,010h,000h,0c0h,004h,084h,002h,07dh,078h,09ch,001h,010h,004h,0f3h,004h	;dd72
	defb 00ch,055h,0e5h,05fh,0b1h,05fh,026h,060h,09ch,09fh,092h,0f3h,010h,008h,0c0h,004h	;dd82
	defb 084h,002h,038h,000h,000h,000h,008h,008h,0fch,000h,003h,000h,038h,000h,054h,006h	;dd92
	defb 0fch,000h,003h,000h,0a2h,000h,092h,0f3h,054h,00ah,0d5h,0ddh,0ddh,0e5h,0fdh,0e5h	;dda2
	defb 0e5h,0d5h,0c5h,0f5h,0d9h,008h,0f5h,0e5h,02ah,0d7h,0ddh,07dh,0b4h,0e1h,0ddh,021h	;ddb2
	defb 038h,000h,0fdh,02ah,0c0h,0fch,020h,023h,0f1h,0edh,073h,0d7h,0ddh,031h,0aeh,0ddh	;ddc2
	defb 0cdh,01ch,000h,0f3h,031h,000h,000h,0e5h,021h,000h,000h,022h,0d7h,0ddh,000h,000h	;ddd2
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	;dde2
	defb 001h,000h,000h,000h,001h,000h,000h,000h,000h,000h,001h,001h,001h,080h,0f3h,07bh	;ddf2
	defb 0c9h,0cdh,010h,0dfh,0cah,019h,0dfh,0e5h,0cdh,0e6h,0deh,0e3h,0c5h,0cdh,0f3h,0ddh	;de02
	defb 018h,021h,0d5h,0cdh,0c1h,0deh,0fah,024h,0deh,0d1h,0dbh,0a8h,057h,0a1h,0b0h,0c3h	;de12
	defb 085h,0f3h,0cdh,010h,0dfh,0cah,01fh,0dfh,0e3h,0e5h,0cdh,0e6h,0deh,0d1h,0e3h,0c5h	;de22
	defb 0cdh,014h,0deh,0c1h,0e3h,0f5h,078h,0e6h,03fh,0b1h,0cdh,046h,000h,0f1h,0e1h,0c9h	;de32
	defb 0e3h,0f5h,0d5h,07eh,0f5h,0fdh,0e1h,023h,05eh,023h,056h,023h,0d5h,0ddh,0e1h,0d1h	;de42
	defb 0f1h,0e3h,0d9h,008h,0fdh,0e5h,0f1h,0ddh,0e5h,0e1h,0cdh,0c1h,0deh,0fah,06bh,0deh	;de52
	defb 0dbh,0a8h,0f5h,0a1h,0b0h,0d9h,0c3h,08ch,0f3h,0cdh,010h,0dfh,0cah,027h,0dfh,0cdh	;de62
	defb 0e6h,0deh,0f5h,0fdh,0e1h,07ah,0feh,009h,0d2h,0c9h,06eh,0f7h,001h,0a7h,06ah,0e5h	;de72
	defb 0c3h,0f4h,06eh,07ah,0feh,009h,0d2h,095h,06eh,0f7h,001h,0e7h,069h,0c9h,000h,06fh	;de82
	defb 068h,06fh,073h,061h,076h,065h,072h,06fh,062h,06ah,000h,000h,001h,000h,068h,000h	;de92
	defb 000h,000h,03dh,00bh,000h,000h,040h,03ch,00ch,001h,00ch,001h,000h,000h,000h,068h	;dea2
	defb 000h,000h,000h,07dh,0a4h,0b2h,021h,0c5h,0fch,009h,077h,0e1h,079h,018h,0dah,0f3h	;deb2
	defb 0f5h,07ch,007h,007h,0e6h,003h,05fh,01ch,03eh,0c0h,007h,007h,01dh,020h,0fbh,05fh	;dec2
	defb 02fh,04fh,0f1h,0f5h,0e6h,003h,047h,004h,03eh,0abh,0c6h,055h,010h,0fch,057h,0a3h	;ded2
	defb 047h,0f1h,0a7h,0c9h,0f5h,07ah,0e6h,0c0h,04fh,0f1h,0f5h,057h,0dbh,0a8h,047h,0e6h	;dee2
	defb 03fh,0b1h,0f5h,07ah,00fh,00fh,0e6h,003h,057h,014h,03eh,0abh,0c6h,055h,015h,020h	;def2
	defb 0fbh,0a3h,057h,07bh,02fh,067h,0f1h,0cdh,03bh,000h,0f1h,0e6h,003h,0c9h,014h,015h	;df02
	defb 0c0h,047h,07bh,0feh,003h,078h,0c9h,0cdh,044h,0dfh,05eh,018h,005h,0d1h,0cdh,044h	;df12
	defb 0dfh,073h,078h,018h,02bh,0cdh,03ch,0dfh,0e5h,0c5h,008h,0d9h,0cdh,098h,0f3h,0d9h	;df22
	defb 008h,0c1h,0cdh,024h,0dfh,0e1h,070h,008h,0d9h,0c9h,0cdh,044h,0dfh,021h,0c5h,0fch	;df32
	defb 072h,0c9h,00fh,00fh,0e6h,003h,057h,03ah,0ffh,0ffh,02fh,047h,0e6h,0fch,0b2h,057h	;df42
	defb 032h,0ffh,0ffh,07bh,0c9h,018h,006h,0f5h,03ah,042h,0f3h,018h,004h,0f5h,03ah,048h	;df52
	defb 0f3h,0e5h,0d5h,0c5h,026h,040h,0cdh,024h,000h,0c1h,0d1h,0e1h,0f1h,0c9h,0f5h,0e5h	;df62
	defb 0d5h,0c5h,0cdh,02dh,040h,0f5h,026h,040h,03ah,042h,0f3h,0cdh,024h,000h,0f1h,0c1h	;df72
	defb 0d1h,0e1h,0edh,0b0h,0e5h,0d5h,0c5h,026h,040h,0cdh,024h,000h,0c1h,0d1h,0e1h,0f1h	;df82
	defb 0c9h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;df92
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;dfa2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;dfb2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;dfc2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;dfd2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;dfe2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;dff2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e002
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e012
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e022
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e032
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e042
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e052
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e062
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e072
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e082
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e092
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e0a2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e0b2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e0c2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e0d2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e0e2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e0f2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e102
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e112
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e122
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e132
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e142
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e152
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e162
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e172
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e182
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e192
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e1a2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e1b2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e1c2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e1d2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e1e2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e1f2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e202
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e212
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e222
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e232
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e242
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e252
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e262
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e272
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e282
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,09dh,0dch,0ffh,0f9h,0c6h,05eh	;e292
	defb 04dh,059h,002h,001h,059h,0f3h,092h,0f3h,010h,000h,0cfh,0feh,09dh,062h,023h,07dh	;e2a2
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e2b2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e2c2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e2d2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e2e2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e2f2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e302
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e312
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e322
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e332
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e342
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e352
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e362
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,082h,0e3h,08bh,0e4h	;e372
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e382
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e392
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e3a2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e3b2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e3c2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e3d2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e3e2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e3f2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e402
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e412
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e422
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e432
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e442
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e452
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e462
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e472
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e482
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e492
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e4a2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e4b2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e4c2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e4d2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e4e2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e4f2
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e502
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e512
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e522
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e532
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e542
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e552
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e562
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e572
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	;e582
	defb 0ffh,000h,000h,0f8h,0ffh,0ffh,003h,040h,000h,0ffh,06fh,000h,007h,080h,000h,009h	;e592
	defb 0a0h,000h,00bh,0f0h,0ffh,00dh,0f0h,0ffh,00fh,000h,001h,011h,020h,001h,013h,040h	;e5a2
	defb 001h,015h,060h,001h,0ffh,08fh,001h,019h,0a0h,001h,01bh,0c0h,001h,01dh,0e0h,001h	;e5b2
	defb 01fh,0f0h,0ffh,021h,020h,002h,023h,040h,002h,025h,060h,002h,027h,0f0h,0ffh,029h	;e5c2
	defb 0a0h,002h,02bh,0c0h,002h,02dh,0e0h,002h,02fh,0f0h,0ffh,031h,020h,003h,033h,040h	;e5d2
	defb 003h,0fbh,060h,003h,037h,080h,003h,039h,0a0h,003h,03bh,0c0h,003h,0ffh,0efh,003h	;e5e2
	defb 03fh,000h,004h,041h,020h,004h,043h,040h,004h,045h,0f0h,0ffh,047h,080h,004h,049h	;e5f2
	defb 0a0h,004h,04bh,0c0h,004h,04dh,0e0h,004h,04fh,0f0h,0ffh,051h,020h,005h,053h,040h	;e602
	defb 005h,055h,060h,005h,057h,080h,005h,059h,0f0h,0ffh,05bh,0c0h,005h,05dh,0f0h,0ffh	;e612
	defb 05fh,000h,006h,061h,020h,006h,0ffh,04fh,006h,065h,060h,006h,067h,080h,006h,0ffh	;e622
	defb 0afh,006h,06bh,0c0h,006h,06dh,0e0h,006h,06fh,0f0h,0ffh,071h,020h,007h,073h,040h	;e632
	defb 007h,075h,060h,007h,0ffh,08fh,007h,079h,0f0h,0ffh,07bh,0c0h,007h,07dh,0e0h,007h	;e642
	defb 07fh,000h,008h,0ffh,02fh,008h,083h,040h,008h,085h,060h,008h,0ffh,08fh,008h,089h	;e652
	defb 0a0h,008h,08bh,0c0h,008h,08dh,0f0h,0ffh,08fh,000h,009h,091h,020h,009h,093h,0f0h	;e662
	defb 0ffh,095h,060h,009h,097h,080h,009h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e672
	defb 09fh,000h,00ah,0ffh,02fh,00ah,0a3h,040h,00ah,0a5h,060h,00ah,0ffh,0ffh,0ffh,0ffh	;e682
	defb 0afh,00ah,0abh,0c0h,00ah,0adh,0e0h,00ah,0ffh,00fh,00bh,0b1h,020h,00bh,0b3h,040h	;e692
	defb 00bh,0b5h,060h,00bh,0b7h,080h,00bh,0b9h,0a0h,00bh,0ffh,0cfh,00bh,0bdh,0f0h,0ffh	;e6a2
	defb 0bfh,0f0h,0ffh,0c1h,020h,00ch,0c3h,040h,00ch,0c5h,0f0h,0ffh,0c7h,080h,00ch,0c9h	;e6b2
	defb 0a0h,00ch,0ffh,0cfh,00ch,0cdh,0e0h,00ch,0cfh,000h,00dh,0d1h,020h,00dh,0d3h,040h	;e6c2
	defb 00dh,0d5h,060h,00dh,0d7h,080h,00dh,0d9h,0a0h,00dh,0dbh,0c0h,00dh,0ffh,0ffh,0ffh	;e6d2
	defb 0dfh,0f0h,0ffh,0e1h,020h,00eh,0e3h,040h,00eh,0ffh,06fh,00eh,0e7h,080h,00eh,0e9h	;e6e2
	defb 0f0h,0ffh,0ebh,0c0h,00eh,0edh,0e0h,00eh,0ffh,00fh,00fh,0f1h,020h,00fh,0f3h,0f0h	;e6f2
	defb 0ffh,0f5h,060h,00fh,0f7h,080h,00fh,00ah,0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e702
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,04fh,010h,007h,0f1h,0ffh,0ffh,0ffh,0ffh,009h	;e712
	defb 0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,010h,00fh,0f1h,0ffh,0ffh,02fh,011h,013h,0f1h	;e722
	defb 0ffh,0ffh,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e732
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e742
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e752
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e762
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e772
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e782
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e792
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7a2
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7b2
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7c2
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7d2
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7e2
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e7f2
