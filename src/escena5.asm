; ==========================================================================
; Okhotsk ni Kiyu (ASCII, 1985) - escena5
; Generado por tools/genera.py. Da los 26.624 bytes que carga la cinta, de 8000h a E7FFh.
; ==========================================================================

	org 08000h

	defb 000h	;8000   asi empieza siempre un programa BASIC

; ===== EL PROGRAMA BASIC: 204 lineas. En limpio, src/escena5.lst =====

; ===== EL ARRANQUE =====
; La orden con la que el autor lo grababa: ACT5MSX.BAS
	defw 08019h,10	;8001   10
	defb 03ah,08fh,0e6h,053h,041h,056h,045h,022h,041h,043h,054h,035h,04dh,053h,058h,02eh	;8005   'SAVE"ACT5MSX.BAS
	defb 042h,041h,053h,000h	;8015
; Reserva la memoria desde 9A00h, y la pantalla de dibujos
	defw 08033h,20	;8019   20
	defb 092h,00fh,01eh,02ch,00ch,0ffh,099h,03ah,0c5h,013h,03ah,0bdh,020h,00fh,00fh,02ch	;801d   CLEAR30,&H99FF:SCREEN2:COLOR 15,1,1:CLS
	defb 012h,02ch,012h,03ah,09fh,000h	;802d
; CTRL y STOP no paran el programa: solo pita
	defw 0804ch,25	;8033   25
	defb 095h,020h,090h,020h,08dh,020h,00eh,010h,027h,03ah,090h,020h,095h,03ah,098h,00ch	;8037   ON STOP GOSUB 10000:STOP ON:POKE&HFBB1,0
	defb 0b1h,0fbh,02ch,011h,000h	;8047
; Casi todo son enteros; y un canal para escribir en la pantalla
	defw 08069h,30	;804c   30
	defb 0ach,020h,041h,0f2h,05ah,03ah,0b0h,020h,022h,067h,072h,070h,03ah,022h,082h,020h	;8050   DEFINT A-Z:OPEN "grp:"FOR OUTPUT AS #1
	defb 09ch,0b3h,020h,041h,053h,020h,023h,012h,000h	;8060
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 08076h,40	;8069   40
	defb 097h,020h,0ddh,011h,0efh,00ch,000h,0a6h,000h	;806d   DEF USR0=&HA600
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 08083h,50	;8076   50
	defb 097h,020h,0ddh,012h,0efh,00ch,003h,0a6h,000h	;807a   DEF USR1=&HA603
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 08090h,60	;8083   60
	defb 097h,020h,0ddh,013h,0efh,00ch,006h,0a6h,000h	;8087   DEF USR2=&HA606
; Las rutinas en codigo maquina: el mensaje N, un texto, un dibujo, y olvidar las teclas
	defw 0809dh,70	;8090   70
	defb 097h,020h,0ddh,014h,0efh,00ch,056h,001h,000h	;8094   DEF USR3=&H156
; Y tres mas para los creditos
	defw 080bch,71	;809d   71
	defb 097h,020h,0ddh,015h,0efh,00ch,009h,0a6h,03ah,097h,020h,0ddh,016h,0efh,00ch,00ch	;80a1   DEF USR4=&HA609:DEF USR5=&HA60C:DEF USR6=&HA60F
	defb 0a6h,03ah,097h,020h,0ddh,017h,0efh,00ch,00fh,0a6h,000h	;80b1
; "~": limpia la zona del texto
	defw 080cbh,80	;80bc   80
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07eh,022h,029h,000h	;80c0   U$=USR1("~")
; Los menus. Cosas solo hay dos
	defw 080ech,90	;80cb   90
	defb 086h,056h,024h,028h,00fh,00ah,029h,02ch,04fh,024h,028h,00fh,00ah,029h,02ch,056h	;80cf   DIMV$(10),O$(10),VS(10),OS(10)
	defb 053h,028h,00fh,00ah,029h,02ch,04fh,053h,028h,00fh,00ah,029h,000h	;80df
; Los menus. Cosas solo hay dos
	defw 08105h,100	;80ec   100
	defb 08ch,00eh,0c8h,005h,03ah,082h,049h,0efh,012h,0d9h,013h,03ah,087h,04fh,024h,028h	;80f0   RESTORE1480:FORI=1TO2:READO$(I):NEXT
	defb 049h,029h,03ah,083h,000h	;8100
; Se empieza en la primera de nueve partes
	defw 0810eh,110	;8105   110
	defb 053h,043h,0efh,012h,000h	;8109   SC=1

; ===== LAS NUEVE PARTES =====
; El dibujo de cada una
	defw 0813dh,120	;810e   120
	defb 08ch,00eh,082h,000h,03ah,082h,049h,0efh,012h,0d9h,053h,043h,03ah,087h,049h,024h	;8112   RESTORE130:FORI=1TOSC:READI$:NEXT:PA=VAL("&h"+I$):U=USR2(PA)
	defb 03ah,083h,03ah,050h,041h,0efh,0ffh,094h,028h,022h,026h,068h,022h,0f1h,049h,024h	;8122
	defb 029h,03ah,055h,0efh,0ddh,013h,028h,050h,041h,029h,000h	;8132
; El dibujo de cada una
	defw 08170h,130	;813d   130
	defb 084h,020h,062h,030h,030h,030h,02ch,062h,031h,065h,065h,02ch,062h,033h,035h,030h	;8141   DATA b000,b1ee,b350,b556,b6f7,b884,bb56,bdb6,bed5
	defb 02ch,062h,035h,035h,036h,02ch,062h,036h,066h,037h,02ch,062h,038h,038h,034h,02ch	;8151
	defb 062h,062h,035h,036h,02ch,062h,064h,062h,036h,02ch,062h,065h,064h,035h,000h	;8161
; "Jefe?": espera un verbo
	defw 08179h,140	;8170   140
	defb 08dh,00eh,08ah,002h,000h	;8174   GOSUB650
; Una detras de otra: aqui ya no hay vuelta atras
	defw 081a5h,150	;8179   150
	defb 095h,053h,043h,08dh,00eh,0beh,000h,02ch,00eh,004h,001h,02ch,00eh,036h,001h,02ch	;817d   ONSCGOSUB190,260,310,390,420,440,460,480,610
	defb 00eh,086h,001h,02ch,00eh,0a4h,001h,02ch,00eh,0b8h,001h,02ch,00eh,0cch,001h,02ch	;818d
	defb 00eh,0e0h,001h,02ch,00eh,062h,002h,000h	;819d
; Una detras de otra: aqui ya no hay vuelta atras
	defw 081b6h,160	;81a5   160
	defb 053h,043h,0efh,053h,043h,0f1h,012h,03ah,089h,00eh,078h,000h,000h	;81a9   SC=SC+1:GOTO120
; Sobra: nadie llega a esta linea
	defw 081dah,170	;81b6   170
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,0ceh,0deh,0bdh,03fh,020h,022h,029h,03ah	;81ba   U$=USR1("|ボス? "):C=0:GOSUB940:IFCTHEN170
	defb 043h,0efh,011h,03ah,08dh,00eh,0ach,003h,03ah,08bh,043h,0dah,00eh,0aah,000h,000h	;81ca
; La confesion de Urata
	defw 081e7h,180	;81da   180
	defb 08fh,02dh,02dh,053h,043h,035h,030h,027h,000h	;81de   REM--SC50'

; ===== URATA HABLA =====

urata_habla:
; Ocho mensajes: el contrabando de la ayuda americana, el barco hundido con sus pescadores dentro, y el chantaje de Masuda
	defw 0820dh,190	;81e7   190
	defb 082h,049h,0efh,012h,0d9h,019h,03ah,041h,0efh,0ddh,028h,049h,029h,03ah,08dh,00eh	;81eb   FORI=1TO8:A=USR(I):GOSUB1450:NEXT:A=USR(51):GOSUB1450
	defb 0aah,005h,03ah,083h,03ah,041h,0efh,0ddh,028h,00fh,033h,029h,03ah,08dh,00eh,0aah	;81fb
	defb 005h,000h	;820b
; En el pasillo, Shun lo junta todo: Tetsuji Nomura venga a su padre, y el siguiente es Akutsu
	defw 0822ch,200	;820d   200
	defb 050h,041h,0efh,00ch,0d6h,0b0h,03ah,055h,0efh,0ddh,013h,028h,050h,041h,029h,03ah	;8211   PA=&HB0D6:U=USR2(PA):U$=USR1("|")
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,000h	;8221
; En el pasillo, Shun lo junta todo: Tetsuji Nomura venga a su padre, y el siguiente es Akutsu
	defw 0824eh,210	;822c   210
	defb 082h,049h,0efh,00fh,02eh,0d9h,00fh,032h,03ah,041h,0efh,0ddh,028h,049h,029h,03ah	;8230   FORI=46TO50:A=USR(I):GOSUB1450:NEXT:A=USR(9)
	defb 08dh,00eh,0aah,005h,03ah,083h,03ah,041h,0efh,0ddh,028h,01ah,029h,000h	;8240
; La banda va hacia el lago Mashu: solo vale IR
	defw 0825ch,220	;824e   220
	defb 08dh,00eh,0d0h,002h,03ah,08dh,00eh,076h,002h,000h	;8252   GOSUB720:GOSUB630
; La banda va hacia el lago Mashu: solo vale IR
	defw 08273h,230	;825c   230
	defb 08bh,046h,0f0h,0eeh,012h,0dah,041h,0efh,0ddh,028h,00fh,00ah,029h,03ah,089h,00eh	;8260   IFF<>1THENA=USR(10):GOTO220
	defb 0dch,000h,000h	;8270
; Ya
	defw 08279h,240	;8273   240
	defb 08eh,000h	;8277   RETURN

; ===== EN EL LAGO =====
; Makiko
	defw 08285h,250	;8279   250
	defb 08fh,02dh,02dh,073h,063h,035h,033h,000h	;827d   REM--sc53

makiko_pide_ayuda:
; Mi padre esta en esa isla
	defw 082afh,260	;8285   260
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh	;8289   U$=USR1("|"):A=USR(11):U$=USR1("|"):A=USR(12)
	defb 00bh,029h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh	;8299
	defb 0ddh,028h,00fh,00ch,029h,000h	;82a9
; Solo vale IR, y a la isla
	defw 082bdh,270	;82af   270
	defb 08dh,00eh,0d0h,002h,03ah,08dh,00eh,076h,002h,000h	;82b3   GOSUB720:GOSUB630
; Solo vale IR, y a la isla
	defw 082d5h,280	;82bd   280
	defb 050h,052h,024h,0efh,022h,0b1h,022h,03ah,08dh,00eh,03eh,003h,03ah,08bh,043h,0dah	;82c1   PR$="ア":GOSUB830:IFCTHEN270
	defb 00eh,00eh,001h,000h	;82d1
; Ya
	defw 082dbh,290	;82d5   290
	defb 08eh,000h	;82d9   RETURN
; El diputado y su banda
	defw 082e7h,300	;82db   300
	defb 08fh,02dh,02dh,073h,063h,035h,034h,000h	;82df   REM--sc54

cara_a_cara:
; Akutsu Hideo, sorprendido
	defw 08308h,310	;82e7   310
	defb 082h,049h,0efh,00fh,00dh,0d9h,00fh,00fh,03ah,055h,024h,0efh,0ddh,012h,028h,022h	;82eb   FORI=13TO15:U$=USR1("|"):A=USR(I):NEXT
	defb 07ch,022h,029h,03ah,041h,0efh,0ddh,028h,049h,029h,03ah,083h,000h	;82fb
; Seis verbos nuevos: pelear, huir, detener, esconderse, cantar y tomarse un sake y dormir
	defw 08316h,320	;8308   320
	defb 08dh,00eh,0d0h,002h,03ah,08dh,00eh,076h,002h,000h	;830c   GOSUB720:GOSUB630
; Seis verbos nuevos: pelear, huir, detener, esconderse, cantar y tomarse un sake y dormir
	defw 0832bh,330	;8316   330
	defb 08ch,00eh,072h,001h,03ah,082h,049h,0efh,012h,0d9h,046h,03ah,087h,058h,03ah,083h	;831a   RESTORE370:FORI=1TOF:READX:NEXT
	defb 000h	;832a
; Pelear: adelante
	defw 08336h,340	;832b   340
	defb 08bh,058h,0efh,011h,0dah,08eh,000h	;832f   IFX=0THENRETURN
; El sake: Shun se harta y va el solo
	defw 08348h,350	;8336   350
	defb 08bh,046h,0efh,017h,0dah,041h,0efh,0ddh,028h,058h,029h,03ah,08eh,000h	;833a   IFF=6THENA=USR(X):RETURN
; Huir, esconderse o cantar: a probar otra vez
	defw 08358h,360	;8348   360
	defb 041h,0efh,0ddh,028h,058h,029h,03ah,089h,00eh,040h,001h,000h	;834c   A=USR(X):GOTO320
; El mensaje de cada uno. Detener no lleva: vale lo mismo que pelear
	defw 0836dh,370	;8358   370
	defb 084h,030h,02ch,031h,036h,02ch,030h,02ch,031h,030h,02ch,031h,037h,02ch,031h,038h	;835c   DATA0,16,0,10,17,18
	defb 000h	;836c
; La pelea
	defw 08379h,380	;836d   380
	defb 08fh,02dh,02dh,073h,063h,035h,035h,000h	;8371   REM--sc55

la_pelea:
; A golpes, y con una frase prestada: "ya estas muerto"
	defw 083b8h,390	;8379   390
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07eh,022h,029h,03ah,082h,049h,0efh,00fh,013h	;837d   U$=USR1("~"):FORI=19TO24:A=USR(I):U$=USR1("|"):FORX=0TO2000:NEXT:NEXT:A=USR(25)
	defb 0d9h,00fh,018h,03ah,041h,0efh,0ddh,028h,049h,029h,03ah,055h,024h,0efh,0ddh,012h	;838d
	defb 028h,022h,07ch,022h,029h,03ah,082h,058h,0efh,011h,0d9h,01ch,0d0h,007h,03ah,083h	;839d
	defb 03ah,083h,03ah,041h,0efh,0ddh,028h,00fh,019h,029h,000h	;83ad
; Ya
	defw 083beh,400	;83b8   400
	defb 08eh,000h	;83bc   RETURN
; Despues
	defw 083cah,410	;83be   410
	defb 08fh,02dh,02dh,073h,063h,035h,036h,000h	;83c2   REM--sc56

todo_ha_terminado:
; El hombre al que iban a matar es Tetsuji
	defw 083e8h,420	;83ca   420
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh	;83ce   U$=USR1("|"):A=USR(26):GOSUB1450:RETURN
	defb 01ah,029h,03ah,08dh,00eh,0aah,005h,03ah,08eh,000h	;83de
; El padre y la hija
	defw 083f4h,430	;83e8   430
	defb 08fh,02dh,02dh,073h,063h,035h,037h,000h	;83ec   REM--sc57

padre_e_hija:
; Tetsuji se entrega
	defw 0841ch,440	;83f4   440
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,082h,049h,0efh,00fh,01bh	;83f8   U$=USR1("|"):FORI=27TO30:A=USR(I):GOSUB1450:NEXT:RETURN
	defb 0d9h,00fh,01eh,03ah,041h,0efh,0ddh,028h,049h,029h,03ah,08dh,00eh,0aah,005h,03ah	;8408
	defb 083h,03ah,08eh,000h	;8418
; La despedida
	defw 08428h,450	;841c   450
	defb 08fh,02dh,02dh,073h,063h,035h,038h,000h	;8420   REM--sc58

la_despedida:
; A Tetsuji le queda poco de vida; si moria antes, irian a por su hija
	defw 08450h,460	;8428   460
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,082h,049h,0efh,00fh,01fh	;842c   U$=USR1("|"):FORI=31TO34:A=USR(I):GOSUB1450:NEXT:RETURN
	defb 0d9h,00fh,022h,03ah,041h,0efh,0ddh,028h,049h,029h,03ah,08dh,00eh,0aah,005h,03ah	;843c
	defb 083h,03ah,08eh,000h	;844c
; Un mes despues, en Tokio
	defw 0845ch,470	;8450   470
	defb 08fh,02dh,02dh,073h,063h,035h,039h,000h	;8454   REM--sc59

un_mes_despues:
; Kuroki, y el menu de siempre
	defw 08473h,480	;845c   480
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07eh,022h,029h,03ah,041h,0efh,0ddh,028h,00fh	;8460   U$=USR1("~"):A=USR(35)
	defb 023h,029h,000h	;8470
; Kuroki, y el menu de siempre
	defw 08481h,490	;8473   490
	defb 08dh,00eh,0d0h,002h,03ah,08dh,00eh,076h,002h,000h	;8477   GOSUB720:GOSUB630
; Ya ha llegado la carta
	defw 08498h,500	;8481   500
	defb 08bh,04ch,054h,020h,0f6h,028h,046h,0efh,015h,0f7h,046h,0efh,016h,029h,0dah,00eh	;8485   IFLT AND(F=4ORF=5)THEN570
	defb 03ah,002h,000h	;8495
; La quinta tiene otro mensaje
	defw 084aeh,510	;8498   510
	defb 08bh,046h,0efh,016h,0dah,041h,0efh,0ddh,028h,00fh,029h,029h,03ah,089h,00eh,012h	;849c   IFF=5THENA=USR(41):GOTO530
	defb 002h,000h	;84ac
; Apunta que verbos se han usado
	defw 084bch,520	;84ae   520
	defb 041h,0efh,0ddh,028h,046h,0f1h,00fh,023h,029h,000h	;84b2   A=USR(F+35)
; Apunta que verbos se han usado
	defw 084c8h,530	;84bc   530
	defb 03ah,043h,028h,046h,029h,0efh,012h,000h	;84c0   :C(F)=1
; Cuando se han usado los cinco: ha llegado una carta de Shun
	defw 084e3h,540	;84c8   540
	defb 058h,0efh,012h,03ah,082h,049h,0efh,012h,0d9h,016h,03ah,08bh,043h,028h,049h,029h	;84cc   X=1:FORI=1TO5:IFC(I)=0THENX=0
	defb 0efh,011h,0dah,058h,0efh,011h,000h	;84dc
; Cuando se han usado los cinco: ha llegado una carta de Shun
	defw 0850ah,550	;84e3   550
	defb 083h,03ah,08bh,04ch,054h,0efh,011h,0f6h,058h,0dah,055h,024h,0efh,0ddh,012h,028h	;84e7   NEXT:IFLT=0ANDXTHENU$=USR1("||"):A=USR(43):LT=1
	defb 022h,07ch,07ch,022h,029h,03ah,041h,0efh,0ddh,028h,00fh,02bh,029h,03ah,04ch,054h	;84f7
	defb 0efh,012h,000h	;8507
; Cuando se han usado los cinco: ha llegado una carta de Shun
	defw 08513h,560	;850a   560
	defb 089h,00eh,0eah,001h,000h	;850e   GOTO490
; Cogerla, o mirarla
	defw 0852fh,570	;8513   570
	defb 050h,052h,024h,0efh,022h,0b2h,022h,03ah,058h,0efh,046h,03ah,08dh,00eh,03eh,003h	;8517   PR$="イ":X=F:GOSUB830:IFCTHEN490
	defb 03ah,08bh,043h,0dah,00eh,0eah,001h,000h	;8527
; Cogerla, o mirarla
	defw 08545h,580	;852f   580
	defb 08bh,058h,0efh,015h,0dah,041h,0efh,0ddh,028h,00fh,028h,029h,03ah,089h,00eh,0eah	;8533   IFX=4THENA=USR(40):GOTO490
	defb 001h,000h	;8543
; No hay a quien
	defw 08553h,590	;8545   590
	defb 041h,0efh,0ddh,028h,00fh,02ah,029h,03ah,08eh,000h	;8549   A=USR(42):RETURN
; El final
	defw 0855fh,600	;8553   600
	defb 08fh,02dh,02dh,066h,069h,06eh,065h,000h	;8557   REM--fine

la_foto:
; La foto: Shun y Makiko, juntos. Kuroki nota que el jefe se ha puesto triste
	defw 08589h,610	;855f   610
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,07ch,022h,029h,03ah,041h,0efh,0ddh,028h	;8563   U$=USR1("||"):A=USR(44):GOSUB1450:A=USR(45):GOSUB1450
	defb 00fh,02ch,029h,03ah,08dh,00eh,0aah,005h,03ah,041h,0efh,0ddh,028h,00fh,02dh,029h	;8573
	defb 03ah,08dh,00eh,0aah,005h,000h	;8583
; La foto: Shun y Makiko, juntos. Kuroki nota que el jefe se ha puesto triste
	defw 08592h,620	;8589   620
	defb 089h,00eh,0e6h,005h,000h	;858d   GOTO1510

; ===== LA PREGUNTA =====

pregunta:
; "Jefe?": espera un verbo
	defw 085b6h,630	;8592   630
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,0ceh,0deh,0bdh,03fh,020h,022h,029h,03ah	;8596   U$=USR1("|ボス? "):C=0:GOSUB940:IFCTHEN220
	defb 043h,0efh,011h,03ah,08dh,00eh,0ach,003h,03ah,08bh,043h,0dah,00eh,0dch,000h,000h	;85a6
; "Jefe?": espera un verbo
	defw 085bch,640	;85b6   640
	defb 08eh,000h	;85ba   RETURN

que_verbos_valen:
; En las partes que solo se miran, ninguno
	defw 085d1h,650	;85bc   650
	defb 056h,0efh,011h,03ah,08bh,053h,043h,0eeh,014h,0f6h,053h,043h,0f0h,019h,0dah,08eh	;85c0   V=0:IFSC>3ANDSC<8THENRETURN
	defb 000h	;85d0
; Los seis de la pelea, o los cinco de siempre
	defw 085f5h,660	;85d1   660
	defb 08bh,053h,043h,0efh,014h,0dah,08ch,00eh,0dch,005h,03ah,082h,049h,0efh,012h,0d9h	;85d5   IFSC=3THENRESTORE1500:FORI=1TO6:READV$(I):NEXT:GOTO680
	defb 017h,03ah,087h,056h,024h,028h,049h,029h,03ah,083h,03ah,089h,00eh,0a8h,002h,000h	;85e5
; Los seis de la pelea, o los cinco de siempre
	defw 0860eh,670	;85f5   670
	defb 08ch,00eh,0d2h,005h,03ah,082h,049h,0efh,012h,0d9h,016h,03ah,087h,056h,024h,028h	;85f9   RESTORE1490:FORI=1TO5:READV$(I):NEXT
	defb 049h,029h,03ah,083h,000h	;8609
; Los cinco
	defw 08632h,680	;860e   680
	defb 08bh,053h,043h,0efh,012h,0f7h,053h,043h,0efh,019h,0dah,056h,0efh,016h,03ah,082h	;8612   IFSC=1ORSC=8THENV=5:FORI=1TO5:VS(I)=I:NEXT
	defb 049h,0efh,012h,0d9h,016h,03ah,056h,053h,028h,049h,029h,0efh,049h,03ah,083h,000h	;8622
; Solo IR
	defw 08648h,690	;8632   690
	defb 08bh,053h,043h,0efh,013h,0dah,056h,0efh,012h,03ah,056h,053h,028h,049h,029h,0efh	;8636   IFSC=2THENV=1:VS(I)=1
	defb 012h,000h	;8646
; Los seis
	defw 08667h,700	;8648   700
	defb 08bh,053h,043h,0efh,014h,0dah,056h,0efh,017h,03ah,082h,049h,0efh,012h,0d9h,017h	;864c   IFSC=3THENV=6:FORI=1TO6:VS(I)=I:NEXT
	defb 03ah,056h,053h,028h,049h,029h,0efh,049h,03ah,083h,000h	;865c
; Ya esta
	defw 0866dh,710	;8667   710
	defb 08eh,000h	;866b   RETURN

; ===== LOS MENUS Y EL TECLADO =====

menu_de_verbos:
; Sin verbos no hay menu
	defw 08678h,720	;866d   720
	defb 08bh,056h,0efh,011h,0dah,08eh,000h	;8671   IFV=0THENRETURN
; Un numero y la cosa en cada linea
	defw 08687h,730	;8678   730
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;867c   U$=USR1("`")
; Un numero y el verbo en cada linea
	defw 08692h,740	;8687   740
	defb 082h,049h,0efh,012h,0d9h,056h,000h	;868b   FORI=1TOV
; Un numero y la cosa en cada linea
	defw 086b5h,750	;8692   750
	defb 08bh,04ah,0efh,011h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h	;8696   IFJ=0THENPRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;86a6
; Un numero y el verbo en cada linea
	defw 086d5h,760	;86b5   760
	defb 0c3h,028h,00fh,0a0h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;86b9   PRESET(160,I*8):PRINT#1,":";V$(VS(I))
	defb 022h,03bh,056h,024h,028h,056h,053h,028h,049h,029h,029h,000h	;86c9
; Un numero y la cosa en cada linea
	defw 086dbh,770	;86d5   770
	defb 083h,000h	;86d9   NEXT
; Con el mando, un asterisco en la primera
	defw 086f7h,780	;86db   780
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;86df   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;86ef
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 08707h,790	;86f7   790
	defb 0d8h,04dh,058h,02ch,04dh,059h,03ah,053h,057h,0efh,012h,000h	;86fb   LOCATEMX,MY:SW=1
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 08715h,800	;8707   800
	defb 08bh,056h,0efh,00fh,00ah,0dah,00eh,034h,003h,000h	;870b   IFV=10THEN820
; SW a 1: es el menu de verbos; lo que sobra, a cero
	defw 0872dh,810	;8715   810
	defb 082h,049h,0efh,056h,0f1h,012h,0d9h,00fh,00ah,03ah,056h,053h,028h,049h,029h,0efh	;8719   FORI=V+1TO10:VS(I)=0:NEXT
	defb 011h,03ah,083h,000h	;8729
; Ya
	defw 08733h,820	;872d   820
	defb 08eh,000h	;8731   RETURN

menu_de_cosas:
; Cuantas hay
	defw 0875eh,830	;8733   830
	defb 04fh,0efh,0ffh,092h,028h,050h,052h,024h,029h,03ah,082h,049h,0efh,012h,0d9h,00fh	;8737   O=LEN(PR$):FORI=1TO10:OS(I)=0:NEXT:IFO>10THENO=10
	defb 00ah,03ah,04fh,053h,028h,049h,029h,0efh,011h,03ah,083h,03ah,08bh,04fh,0eeh,00fh	;8747
	defb 00ah,0dah,04fh,0efh,00fh,00ah,000h	;8757
; De cada letra, que cosa es
	defw 08784h,840	;875e   840
	defb 082h,049h,0efh,012h,0d9h,04fh,03ah,04fh,053h,028h,049h,029h,0efh,0ffh,095h,028h	;8762   FORI=1TOO:OS(I)=ASC(MID$(PR$,I,1))-176:NEXT
	defb 0ffh,083h,028h,050h,052h,024h,02ch,049h,02ch,012h,029h,029h,0f2h,00fh,0b0h,03ah	;8772
	defb 083h,000h	;8782
; Un numero y la cosa en cada linea
	defw 08793h,850	;8784   850
	defb 055h,024h,0efh,0ddh,012h,028h,022h,060h,022h,029h,000h	;8788   U$=USR1("`")
; Un numero y la cosa en cada linea
	defw 0879eh,860	;8793   860
	defb 082h,049h,0efh,012h,0d9h,04fh,000h	;8797   FORI=1TOO
; Un numero y la cosa en cada linea
	defw 087c3h,870	;879e   870
	defb 08bh,020h,04ah,0efh,011h,020h,0dah,0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h	;87a2   IF J=0 THENPRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 03ah,091h,023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,029h,02ch,012h,029h	;87b2
	defb 000h	;87c2
; El nombre de la cosa
	defw 087e3h,880	;87c3   880
	defb 0c3h,028h,00fh,0a0h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,022h,03ah	;87c7   PRESET(160,I*8):PRINT#1,":";O$(OS(I))
	defb 022h,03bh,04fh,024h,028h,04fh,053h,028h,049h,029h,029h,000h	;87d7
; Un numero y la cosa en cada linea
	defw 087e9h,890	;87e3   890
	defb 083h,000h	;87e7   NEXT
; Con el mando, un asterisco en la primera
	defw 08805h,900	;87e9   900
	defb 08bh,04ah,0dah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h,02ch,022h	;87ed   IFJTHENPRESET(152,8):PRINT#1,"*":SL=1
	defb 02ah,022h,03ah,053h,04ch,0efh,012h,000h	;87fd
; SW a 0: es el menu de cosas
	defw 08815h,910	;8805   910
	defb 0d8h,04dh,058h,02ch,04dh,059h,03ah,053h,057h,0efh,011h,000h	;8809   LOCATEMX,MY:SW=0
; Adonde?
	defw 08833h,920	;8815   920
	defb 08bh,046h,0efh,012h,0dah,055h,024h,0efh,0ddh,012h,028h,022h,0e4h,0deh,09ah,0e6h	;8819   IFF=1THENU$=USR1("どこに? "):GOTO940
	defb 03fh,020h,022h,029h,03ah,089h,00eh,0ach,003h,000h	;8829
; Adonde? A quien? Que?
	defw 08846h,930	;8833   930
	defb 055h,024h,0efh,0ddh,012h,028h,022h,0e5h,0e6h,086h,03fh,020h,022h,029h,000h	;8837   U$=USR1("なにを? ")

espera_respuesta:
; Olvida las teclas de antes
	defw 08852h,940	;8846   940
	defb 055h,0efh,0ddh,014h,028h,011h,029h,000h	;884a   U=USR3(0)
; Nada elegido todavia
	defw 0886ah,950	;8852   950
	defb 046h,0efh,011h,03ah,043h,0efh,011h,03ah,08dh,00eh,0cah,003h,03ah,08bh,046h,0f1h	;8856   F=0:C=0:GOSUB970:IFF+CTHENRETURN
	defb 043h,0dah,08eh,000h	;8866
; Nada elegido todavia
	defw 08873h,960	;886a   960
	defb 089h,00eh,0b6h,003h,000h	;886e   GOTO950

mira_teclado_y_mando:
; Con J se pasa al mando
	defw 0887eh,970	;8873   970
	defb 08bh,04ah,0dah,00eh,07eh,004h,000h	;8877   IFJTHEN1150
; Mira el teclado
	defw 08887h,980	;887e   980
	defb 054h,04dh,0efh,011h,000h	;8882   TM=0
; Mira el teclado
	defw 0889bh,990	;8887   990
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,022h,0dah,00eh,042h,004h,000h	;888b   I$=INKEY$:IFI$=""THEN1090
; J: a partir de ahora, con el mando
	defw 088b7h,1000	;889b   1000
	defb 08bh,049h,024h,0efh,022h,04ah,022h,0f7h,049h,024h,0efh,022h,06ah,022h,0dah,04ah	;889f   IFI$="J"ORI$="j"THENJ=1:GOTO1110
	defb 0efh,012h,03ah,089h,00eh,056h,004h,000h	;88af
; C: se arrepiente
	defw 088dbh,1010	;88b7   1010
	defb 08bh,049h,024h,0efh,022h,063h,022h,0f7h,049h,024h,0efh,022h,043h,022h,0dah,043h	;88bb   IFI$="c"ORI$="C"THENC=1:U$=USR1("|"):RETURN
	defb 0efh,012h,03ah,055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08eh,000h	;88cb
; Solo valen las cifras; el 0 es el diez
	defw 088f2h,1020	;88db   1020
	defb 08bh,049h,024h,0f0h,022h,030h,022h,0f7h,049h,024h,0eeh,022h,039h,022h,0dah,00eh	;88df   IFI$<"0"ORI$>"9"THEN990
	defb 0deh,003h,000h	;88ef
; El 0 es el diez. Verbos o cosas
	defw 08906h,1030	;88f2   1030
	defb 08bh,049h,024h,0efh,022h,030h,022h,0dah,049h,024h,0efh,022h,031h,030h,022h,000h	;88f6   IFI$="0"THENI$="10"
; El 0 es el diez. Verbos o cosas
	defw 08912h,1040	;8906   1040
	defb 08bh,053h,057h,0dah,00eh,02eh,004h,000h	;890a   IFSWTHEN1070
; La cosa elegida, y la escribe
	defw 0892ch,1050	;8912   1050
	defb 046h,0efh,04fh,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;8916   F=OS(VAL(I$)):IFF=0THEN1090
	defb 011h,0dah,00eh,042h,004h,000h	;8926
; La cosa elegida, y la escribe
	defw 0894ch,1060	;892c   1060
	defb 055h,024h,0efh,0ddh,012h,028h,04fh,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;8930   U$=USR1(O$(F)+"|"):F=VAL(I$):RETURN
	defb 03ah,046h,0efh,0ffh,094h,028h,049h,024h,029h,03ah,08eh,000h	;8940
; El verbo elegido, y lo escribe
	defw 08966h,1070	;894c   1070
	defb 046h,0efh,056h,053h,028h,0ffh,094h,028h,049h,024h,029h,029h,03ah,08bh,046h,0efh	;8950   F=VS(VAL(I$)):IFF=0THEN1090
	defb 011h,0dah,00eh,042h,004h,000h	;8960
; El verbo elegido, y lo escribe
	defw 08980h,1080	;8966   1080
	defb 055h,024h,0efh,0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h	;896a   U$=USR1(V$(F)+"|"):GOTO1100
	defb 03ah,089h,00eh,04ch,004h,000h	;897a
; Ocho vueltas sin nada, y sale
	defw 08996h,1090	;8980   1090
	defb 054h,04dh,0efh,054h,04dh,0f1h,012h,03ah,08bh,054h,04dh,0f0h,019h,0dah,00eh,0deh	;8984   TM=TM+1:IFTM<8THEN990
	defb 003h,000h	;8994
; Ya
	defw 0899ch,1100	;8996   1100
	defb 08eh,000h	;899a   RETURN
; Tapa los numeros del menu
	defw 089b5h,1110	;899c   1110
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;89a0   LINE(152,0)-(159,119),0,BF
	defb 011h,02ch,042h,046h,000h	;89b0
; La barra o el boton
	defw 089bdh,1120	;89b5   1120
	defb 03ah,08fh,0e6h,000h	;89b9   '
; El asterisco en el primero
	defw 089d5h,1130	;89bd   1130
	defb 053h,04ch,0efh,012h,03ah,0c3h,028h,00fh,098h,02ch,019h,029h,03ah,091h,023h,012h	;89c1   SL=1:PRESET(152,8):PRINT#1,"*
	defb 02ch,022h,02ah,000h	;89d1
; La barra o el boton
	defw 089ddh,1140	;89d5   1140
	defb 03ah,08fh,0e6h,000h	;89d9   '
; El asterisco en el primero
	defw 089e5h,1150	;89dd   1150
	defb 049h,0efh,011h,000h	;89e1   I=0
; La palanca y el boton del mando 1
	defw 089f9h,1160	;89e5   1160
	defb 053h,0efh,0ffh,0a2h,028h,012h,029h,03ah,054h,0efh,0ffh,0a3h,028h,012h,029h,000h	;89e9   S=STICK(1):T=STRIG(1)
; J: otra vez con el teclado
	defw 08a15h,1170	;89f9   1170
	defb 049h,024h,0efh,0ech,03ah,08bh,049h,024h,0efh,022h,04ah,022h,0f7h,049h,024h,0efh	;89fd   I$=INKEY$:IFI$="J"ORI$="j"THEN1390
	defb 022h,06ah,022h,0dah,00eh,06eh,005h,000h	;8a0d
; C o el segundo boton: se arrepiente
	defw 08a40h,1180	;8a15   1180
	defb 08bh,049h,024h,0efh,022h,063h,022h,0f7h,049h,024h,0efh,022h,043h,022h,0f7h,020h	;8a19   IFI$="c"ORI$="C"OR STRIG(3)THENC=1:U$=USR1("|"):RETURN
	defb 0ffh,0a3h,028h,014h,029h,0dah,043h,0efh,012h,03ah,055h,024h,0efh,0ddh,012h,028h	;8a29
	defb 022h,07ch,022h,029h,03ah,08eh,000h	;8a39
; Nada, o solo la palanca
	defw 08a4fh,1190	;8a40   1190
	defb 08bh,053h,0f1h,054h,0efh,011h,0dah,00eh,05ah,005h,000h	;8a44   IFS+T=0THEN1370
; Nada, o solo la palanca
	defw 08a5ch,1200	;8a4f   1200
	defb 08bh,054h,0efh,011h,0dah,00eh,0ceh,004h,000h	;8a53   IFT=0THEN1230
; El boton: el que tiene el asterisco
	defw 08a80h,1210	;8a5c   1210
	defb 08bh,053h,057h,0dah,046h,0efh,056h,053h,028h,053h,04ch,029h,03ah,055h,024h,0efh	;8a60   IFSWTHENF=VS(SL):U$=USR1(V$(F)+"|"):RETURN
	defb 0ddh,012h,028h,056h,024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,08eh,000h	;8a70
; La cosa que tiene el asterisco
	defw 08aaeh,1220	;8a80   1220
	defb 046h,0efh,04fh,053h,028h,053h,04ch,029h,03ah,055h,024h,0efh,0ddh,012h,028h,04fh	;8a84   F=OS(SL):U$=USR1(O$(F)+"|"):F=SL:I$=STR$(F):RETURN
	defb 024h,028h,046h,029h,0f1h,022h,07ch,022h,029h,03ah,046h,0efh,053h,04ch,03ah,049h	;8a94
	defb 024h,0efh,0ffh,093h,028h,046h,029h,03ah,08eh,000h	;8aa4
; La barra o el boton
	defw 08ab6h,1230	;8aae   1230
	defb 03ah,08fh,0e6h,000h	;8ab2   '
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 08ac4h,1240	;8ab6   1240
	defb 08bh,053h,0f0h,0eeh,012h,0dah,00eh,014h,005h,000h	;8aba   IFS<>1THEN1300
; Hacia abajo, lo mismo
	defw 08addh,1250	;8ac4   1250
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;8ac8   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;8ad8
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 08ae9h,1260	;8add   1260
	defb 053h,04ch,0efh,053h,04ch,0f2h,012h,000h	;8ae1   SL=SL-1
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 08afbh,1270	;8ae9   1270
	defb 08bh,053h,04ch,0f0h,012h,0f6h,053h,057h,0dah,053h,04ch,0efh,056h,000h	;8aed   IFSL<1ANDSWTHENSL=V
; Hacia arriba: quita el asterisco, sube uno y lo pone. Del primero, al ultimo
	defw 08b0fh,1280	;8afb   1280
	defb 08bh,053h,04ch,0f0h,012h,0f6h,053h,057h,0efh,011h,0dah,053h,04ch,0efh,04fh,000h	;8aff   IFSL<1ANDSW=0THENSL=O
; Hacia abajo, lo mismo
	defw 08b29h,1290	;8b0f   1290
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;8b13   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;8b23
; Hacia abajo, lo mismo
	defw 08b37h,1300	;8b29   1300
	defb 08bh,053h,0f0h,0eeh,016h,0dah,00eh,050h,005h,000h	;8b2d   IFS<>5THEN1360
; Hacia abajo, lo mismo
	defw 08b50h,1310	;8b37   1310
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,012h,03ah,091h,023h	;8b3b   PRESET(152,SL*8):COLOR1:PRINT#1,"*
	defb 012h,02ch,022h,02ah,000h	;8b4b
; Hacia abajo, lo mismo
	defw 08b5ch,1320	;8b50   1320
	defb 053h,04ch,0efh,053h,04ch,0f1h,012h,000h	;8b54   SL=SL+1
; Hacia abajo, lo mismo
	defw 08b6eh,1330	;8b5c   1330
	defb 08bh,053h,04ch,0eeh,056h,0f6h,053h,057h,0dah,053h,04ch,0efh,012h,000h	;8b60   IFSL>VANDSWTHENSL=1
; Hacia abajo, lo mismo
	defw 08b82h,1340	;8b6e   1340
	defb 08bh,053h,04ch,0eeh,04fh,0f6h,053h,057h,0efh,011h,0dah,053h,04ch,0efh,012h,000h	;8b72   IFSL>OANDSW=0THENSL=1
; Hacia abajo, lo mismo
	defw 08b9ch,1350	;8b82   1350
	defb 0c3h,028h,00fh,098h,02ch,053h,04ch,0f3h,019h,029h,03ah,0bdh,00fh,00fh,03ah,091h	;8b86   PRESET(152,SL*8):COLOR15:PRINT#1,"*
	defb 023h,012h,02ch,022h,02ah,000h	;8b96
; Recupera el sitio de la pantalla
	defw 08ba7h,1360	;8b9c   1360
	defb 0d8h,04dh,058h,02ch,04dh,059h,000h	;8ba0   LOCATEMX,MY
; Cinco vueltas, y sale
	defw 08bbah,1370	;8ba7   1370
	defb 049h,0efh,049h,0f1h,012h,03ah,08bh,049h,0f0h,016h,0dah,00eh,088h,004h,000h	;8bab   I=I+1:IFI<5THEN1160
; Ya
	defw 08bc0h,1380	;8bba   1380
	defb 08eh,000h	;8bbe   RETURN
; La barra o el boton
	defw 08bc8h,1390	;8bc0   1390
	defb 03ah,08fh,0e6h,000h	;8bc4   '
; Otra vez con los numeros
	defw 08be1h,1400	;8bc8   1400
	defb 0afh,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch	;8bcc   LINE(152,0)-(159,119),1,BF
	defb 012h,02ch,042h,046h,000h	;8bdc
; Otra vez con los numeros
	defw 08bf6h,1410	;8be1   1410
	defb 058h,0efh,04fh,03ah,08bh,053h,057h,0dah,058h,0efh,056h,03ah,089h,00eh,08ch,005h	;8be5   X=O:IFSWTHENX=V:GOTO1420
	defb 000h	;8bf5
; Otra vez con los numeros
	defw 08c01h,1420	;8bf6   1420
	defb 082h,049h,0efh,012h,0d9h,058h,000h	;8bfa   FORI=1TOX
; Otra vez con los numeros
	defw 08c1fh,1430	;8c01   1430
	defb 0c3h,028h,00fh,098h,02ch,049h,0f3h,019h,029h,03ah,091h,023h,012h,02ch,0ffh,082h	;8c05   PRESET(152,I*8):PRINT#1,RIGHT$(STR$(I),1)
	defb 028h,0ffh,093h,028h,049h,029h,02ch,012h,029h,000h	;8c15
; Otra vez con los numeros
	defw 08c35h,1440	;8c1f   1440
	defb 083h,03ah,04ah,0efh,011h,03ah,0d8h,04dh,058h,02ch,04dh,059h,03ah,089h,00eh,0cah	;8c23   NEXT:J=0:LOCATEMX,MY:GOTO970
	defb 003h,000h	;8c33

espera_el_boton:
; El letrero de apretar la barra
	defw 08c50h,1450	;8c35   1450
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,05bh,050h,055h,053h,048h,020h,053h,050h	;8c39   U$=USR1("|[PUSH SPACE]")
	defb 041h,043h,045h,05dh,022h,029h,000h	;8c49
; La barra o el boton
	defw 08c6bh,1460	;8c50   1460
	defb 053h,0efh,0ffh,0a3h,028h,011h,029h,0f1h,0ffh,0a3h,028h,012h,029h,03ah,08bh,053h	;8c54   S=STRIG(0)+STRIG(1):IFS=0THEN1460
	defb 0efh,011h,0dah,00eh,0b4h,005h,000h	;8c64
; La barra o el boton
	defw 08c7ch,1470	;8c6b   1470
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07ch,022h,029h,03ah,08eh,000h	;8c6f   U$=USR1("|"):RETURN
; La isla y la carta
	defw 08c8dh,1480	;8c7c   1480
	defb 084h,0b6h,0d1h,0b2h,0afh,0bch,0adh,02ch,0e3h,096h,0deh,0f0h,000h	;8c80   DATAカムイッシュ,てがみ
; Los cinco verbos de siempre
	defw 08ca6h,1490	;8c8d   1490
	defb 084h,092h,099h,02ch,09ch,0f7h,0edh,0deh,0fbh,02ch,097h,097h,09ah,0f0h,02ch,0e4h	;8c91   DATAいけ,しらべろ,ききこみ,とれ,みろ
	defb 0fah,02ch,0f0h,0fbh,000h	;8ca1
; Y los seis de la pelea
	defw 08cd0h,1500	;8ca6   1500
	defb 084h,0e0h,0e0h,096h,093h,02ch,0e6h,099h,0deh,0f9h,02ch,0e0h,092h,0eeh,09dh,0f9h	;8caa   DATAたたかう,にげる,たいほする,かくれる,うたをうたう,サケのんでねる
	defb 02ch,096h,098h,0fah,0f9h,02ch,093h,0e0h,086h,093h,0e0h,093h,02ch,0bbh,0b9h,0e9h	;8cba
	defb 0fdh,0e3h,0deh,0e8h,0f9h,000h	;8cca

; ===== LOS CREDITOS =====
; Limpia la zona del texto
	defw 08cdfh,1510	;8cd0   1510
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07eh,022h,029h,000h	;8cd4   U$=USR1("~")
; El titulo. La rutina copia 512 bytes a la pantalla, y estos POKE le cambian de donde y adonde
	defw 08cffh,1580	;8cdf   1580
	defb 098h,020h,00ch,05bh,0a8h,02ch,00ch,010h,000h,03ah,098h,020h,00ch,060h,0a8h,02ch	;8ce3   POKE &HA85B,&H10:POKE &HA860,&HC2:A=USR4(0)
	defb 00ch,0c2h,000h,03ah,041h,0efh,0ddh,015h,028h,011h,029h,000h	;8cf3
; Las demas copias van cuatro lineas de letras mas abajo
	defw 08d0ch,1590	;8cff   1590
	defb 098h,00ch,05bh,0a8h,02ch,00ch,014h,000h,000h	;8d03   POKE&HA85B,&H14
; La musica, compas a compas, mientras pasan los nombres
	defw 08d4bh,1600	;8d0c   1600
	defb 041h,024h,0efh,022h,073h,030h,06dh,031h,032h,030h,030h,030h,074h,031h,033h,034h	;8d10   A$="s0m12000t134L8O2co3co2co3c4co2co3co2eo3eo2eo3e4eo2eo3e
	defb 04ch,038h,04fh,032h,063h,06fh,033h,063h,06fh,032h,063h,06fh,033h,063h,034h,063h	;8d20
	defb 06fh,032h,063h,06fh,033h,063h,06fh,032h,065h,06fh,033h,065h,06fh,032h,065h,06fh	;8d30
	defb 033h,065h,034h,065h,06fh,032h,065h,06fh,033h,065h,000h	;8d40
; La musica, compas a compas, mientras pasan los nombres
	defw 08d88h,1610	;8d4b   1610
	defb 0c1h,020h,022h,074h,031h,033h,036h,06fh,034h,056h,031h,032h,045h,034h,02eh,052h	;8d4f   PLAY "t136o4V12E4.R8L8EFGO5C4.OLGFE","t138o4V12C2.E2.DC",A$
	defb 038h,04ch,038h,045h,046h,047h,04fh,035h,043h,034h,02eh,04fh,04ch,047h,046h,045h	;8d5f
	defb 022h,02ch,022h,074h,031h,033h,038h,06fh,034h,056h,031h,032h,043h,032h,02eh,045h	;8d6f
	defb 032h,02eh,044h,043h,022h,02ch,041h,024h,000h	;8d7f
; Guion: Yuji Horii
	defw 08d9dh,1620	;8d88   1620
	defb 098h,00ch,060h,0a8h,02ch,00ch,0c4h,000h,03ah,041h,0efh,0ddh,015h,028h,011h,029h	;8d8c   POKE&HA860,&HC4:A=USR4(0)
	defb 000h	;8d9c
; Mas musica
	defw 08dd4h,1630	;8d9d   1630
	defb 041h,024h,0efh,022h,04fh,031h,042h,06fh,032h,042h,06fh,031h,042h,06fh,032h,042h	;8da1   A$="O1Bo2Bo1Bo2BO2Eo3Eo2A-o3A-o2Ao3Ao2Ao3A4Ao2Go3G
	defb 04fh,032h,045h,06fh,033h,045h,06fh,032h,041h,02dh,06fh,033h,041h,02dh,06fh,032h	;8db1
	defb 041h,06fh,033h,041h,06fh,032h,041h,06fh,033h,041h,034h,041h,06fh,032h,047h,06fh	;8dc1
	defb 033h,047h,000h	;8dd1
; Mas musica
	defw 08e1fh,1640	;8dd4   1640
	defb 0c1h,020h,022h,074h,031h,033h,038h,044h,032h,04ch,036h,046h,045h,044h,038h,052h	;8dd8   PLAY "t138D2L6FED8R32D4.E16D16C4O3B8OC8","t139O3B2ODO3B2B8OC16O3B16A2",A$
	defb 033h,032h,044h,034h,02eh,045h,031h,036h,044h,031h,036h,043h,034h,04fh,033h,042h	;8de8
	defb 038h,04fh,043h,038h,022h,02ch,022h,074h,031h,033h,039h,04fh,033h,042h,032h,04fh	;8df8
	defb 044h,04fh,033h,042h,032h,042h,038h,04fh,043h,031h,036h,04fh,033h,042h,031h,036h	;8e08
	defb 041h,032h,022h,02ch,041h,024h,000h	;8e18
; Mas musica
	defw 08e4ch,1650	;8e1f   1650
	defb 041h,024h,0efh,022h,06fh,032h,046h,06fh,033h,046h,06fh,032h,046h,06fh,033h,046h	;8e23   A$="o2Fo3Fo2Fo3F4Fo2Fo3Fo2Eo3Eo2Eo3E4FGE
	defb 034h,046h,06fh,032h,046h,06fh,033h,046h,06fh,032h,045h,06fh,033h,045h,06fh,032h	;8e33
	defb 045h,06fh,033h,045h,034h,046h,047h,045h,000h	;8e43
; Mas musica
	defw 08e8bh,1660	;8e4c   1660
	defb 0c1h,020h,022h,074h,031h,033h,036h,04fh,04ch,038h,041h,02eh,052h,031h,036h,041h	;8e50   PLAY "t136OL8A.R16A.R16ABO5COG2O5COG4E4","t138OF1E2E8F8C4",A$
	defb 02eh,052h,031h,036h,041h,042h,04fh,035h,043h,04fh,047h,032h,04fh,035h,043h,04fh	;8e60
	defb 047h,034h,045h,034h,022h,02ch,022h,074h,031h,033h,038h,04fh,046h,031h,045h,032h	;8e70
	defb 045h,038h,046h,038h,043h,034h,022h,02ch,041h,024h,000h	;8e80
; Mas musica
	defw 08eb6h,1670	;8e8b   1670
	defb 041h,024h,0efh,022h,06fh,032h,044h,06fh,033h,044h,06fh,032h,044h,06fh,033h,044h	;8e8f   A$="o2Do3Do2Do3D4DFDo2Go3Go2Go3G4GDO2G
	defb 034h,044h,046h,044h,06fh,032h,047h,06fh,033h,047h,06fh,032h,047h,06fh,033h,047h	;8e9f
	defb 034h,047h,044h,04fh,032h,047h,000h	;8eaf
; Mas musica
	defw 08ed9h,1680	;8eb6   1680
	defb 0c1h,020h,022h,074h,031h,033h,038h,044h,031h,044h,031h,022h,02ch,022h,074h,031h	;8eba   PLAY "t138D1D1","t138F2A2B2G2",A$
	defb 033h,038h,046h,032h,041h,032h,042h,032h,047h,032h,022h,02ch,041h,024h,000h	;8eca
; Idea: Fumitaka Kojima
	defw 08eeeh,1685	;8ed9   1685
	defb 098h,00ch,060h,0a8h,02ch,00ch,0c6h,000h,03ah,041h,0efh,0ddh,015h,028h,011h,029h	;8edd   POKE&HA860,&HC6:A=USR4(0)
	defb 000h	;8eed
; Mas musica
	defw 08f25h,1690	;8eee   1690
	defb 041h,024h,0efh,022h,074h,031h,033h,034h,04ch,038h,04fh,032h,063h,06fh,033h,063h	;8ef2   A$="t134L8O2co3co2co3c4co2co3co2eo3eo2eo3e4eo2eo3e
	defb 06fh,032h,063h,06fh,033h,063h,034h,063h,06fh,032h,063h,06fh,033h,063h,06fh,032h	;8f02
	defb 065h,06fh,033h,065h,06fh,032h,065h,06fh,033h,065h,034h,065h,06fh,032h,065h,06fh	;8f12
	defb 033h,065h,000h	;8f22
; Mas musica
	defw 08f5eh,1700	;8f25   1700
	defb 0c1h,020h,022h,074h,031h,033h,036h,056h,031h,032h,045h,034h,02eh,052h,038h,04ch	;8f29   PLAY "t136V12E4.R8L8EFGO5C4.OLGFE","t138V12C2.E2.DC",A$
	defb 038h,045h,046h,047h,04fh,035h,043h,034h,02eh,04fh,04ch,047h,046h,045h,022h,02ch	;8f39
	defb 022h,074h,031h,033h,038h,056h,031h,032h,043h,032h,02eh,045h,032h,02eh,044h,043h	;8f49
	defb 022h,02ch,041h,024h,000h	;8f59
; Mas musica
	defw 08f95h,1710	;8f5e   1710
	defb 041h,024h,0efh,022h,04fh,031h,042h,06fh,032h,042h,06fh,031h,042h,06fh,032h,042h	;8f62   A$="O1Bo2Bo1Bo2BO2Eo3Eo2A-o3A-o2Ao3Ao2Ao3A4Ao2Go3G
	defb 04fh,032h,045h,06fh,033h,045h,06fh,032h,041h,02dh,06fh,033h,041h,02dh,06fh,032h	;8f72
	defb 041h,06fh,033h,041h,06fh,032h,041h,06fh,033h,041h,034h,041h,06fh,032h,047h,06fh	;8f82
	defb 033h,047h,000h	;8f92
; Mas musica
	defw 08fd8h,1720	;8f95   1720
	defb 0c1h,020h,022h,044h,032h,04ch,036h,046h,045h,044h,038h,052h,033h,032h,044h,034h	;8f99   PLAY "D2L6FED8R32D4.E16D16C4O3B8OC8","O3B2ODO3B2B8OC16O3B16A2",A$
	defb 02eh,045h,031h,036h,044h,031h,036h,043h,034h,04fh,033h,042h,038h,04fh,043h,038h	;8fa9
	defb 022h,02ch,022h,04fh,033h,042h,032h,04fh,044h,04fh,033h,042h,032h,042h,038h,04fh	;8fb9
	defb 043h,031h,036h,04fh,033h,042h,031h,036h,041h,032h,022h,02ch,041h,024h,000h	;8fc9
; Idea: Hiromi Miyano
	defw 08fedh,1725	;8fd8   1725
	defb 098h,00ch,060h,0a8h,02ch,00ch,0c8h,000h,03ah,041h,0efh,0ddh,015h,028h,011h,029h	;8fdc   POKE&HA860,&HC8:A=USR4(0)
	defb 000h	;8fec
; Mas musica
	defw 0901ah,1730	;8fed   1730
	defb 041h,024h,0efh,022h,06fh,032h,046h,06fh,033h,046h,06fh,032h,046h,06fh,033h,046h	;8ff1   A$="o2Fo3Fo2Fo3F4Fo2Fo3Fo2Eo3Eo2Eo3E4FGE
	defb 034h,046h,06fh,032h,046h,06fh,033h,046h,06fh,032h,045h,06fh,033h,045h,06fh,032h	;9001
	defb 045h,06fh,033h,045h,034h,046h,047h,045h,000h	;9011
; Mas musica
	defw 09051h,1740	;901a   1740
	defb 0c1h,020h,022h,04fh,04ch,038h,041h,02eh,052h,031h,036h,041h,02eh,052h,031h,036h	;901e   PLAY "OL8A.R16A.R16ABO5COG2O5COG4E4","OF1E2E8F8C4",A$
	defb 041h,042h,04fh,035h,043h,04fh,047h,032h,04fh,035h,043h,04fh,047h,034h,045h,034h	;902e
	defb 022h,02ch,022h,04fh,046h,031h,045h,032h,045h,038h,046h,038h,043h,034h,022h,02ch	;903e
	defb 041h,024h,000h	;904e
; Mas musica
	defw 090a4h,1750	;9051   1750
	defb 0c1h,020h,022h,044h,032h,047h,032h,04fh,035h,044h,034h,02eh,04fh,042h,038h,04ch	;9055   PLAY "D2G2O5D4.OB8LO5CD","F1G1","o2Do3Do2Do3Do2Do3Do2Do3Do2Go3Go2Go3Go2go3go2go3g
	defb 04fh,035h,043h,044h,022h,02ch,022h,046h,031h,047h,031h,022h,02ch,022h,06fh,032h	;9065
	defb 044h,06fh,033h,044h,06fh,032h,044h,06fh,033h,044h,06fh,032h,044h,06fh,033h,044h	;9075
	defb 06fh,032h,044h,06fh,033h,044h,06fh,032h,047h,06fh,033h,047h,06fh,032h,047h,06fh	;9085
	defb 033h,047h,06fh,032h,067h,06fh,033h,067h,06fh,032h,067h,06fh,033h,067h,000h	;9095
; Produccion: Gozo Shiozaki
	defw 090b9h,1755	;90a4   1755
	defb 098h,00ch,060h,0a8h,02ch,00ch,0cah,000h,03ah,041h,0efh,0ddh,015h,028h,011h,029h	;90a8   POKE&HA860,&HCA:A=USR4(0)
	defb 000h	;90b8
; Mas musica
	defw 090f7h,1760	;90b9   1760
	defb 0c1h,020h,022h,074h,031h,033h,038h,045h,034h,02eh,052h,038h,04ch,038h,045h,046h	;90bd   PLAY "t138E4.R8L8EFECD2LCD","t139G1F1","t138o2a4.a8a2G4.G8G2
	defb 045h,043h,044h,032h,04ch,043h,044h,022h,02ch,022h,074h,031h,033h,039h,047h,031h	;90cd
	defb 046h,031h,022h,02ch,022h,074h,031h,033h,038h,06fh,032h,061h,034h,02eh,061h,038h	;90dd
	defb 061h,032h,047h,034h,02eh,047h,038h,047h,032h,000h	;90ed
; Mas musica
	defw 09120h,1770	;90f7   1770
	defb 0c1h,020h,022h,04ch,038h,045h,02eh,052h,031h,036h,045h,02eh,052h,031h,036h,045h	;90fb   PLAY "L8E.R16E.R16EFG4","G2.E","f4.f8f2
	defb 046h,047h,034h,022h,02ch,022h,047h,032h,02eh,045h,022h,02ch,022h,066h,034h,02eh	;910b
	defb 066h,038h,066h,032h,000h	;911b
; Mas musica
	defw 0915dh,1780	;9120   1780
	defb 0c1h,020h,022h,074h,031h,033h,038h,044h,032h,052h,038h,04ch,038h,045h,044h,043h	;9124   PLAY "t138D2R8L8EDC1R8","t138F2.F8F8F1","Lg.g8gg8FL8FFFFFFF
	defb 031h,052h,038h,022h,02ch,022h,074h,031h,033h,038h,046h,032h,02eh,046h,038h,046h	;9134
	defb 038h,046h,031h,022h,02ch,022h,04ch,067h,02eh,067h,038h,067h,067h,038h,046h,04ch	;9144
	defb 038h,046h,046h,046h,046h,046h,046h,046h,000h	;9154
; Mas musica
	defw 0918fh,1790	;915d   1790
	defb 0c1h,020h,022h,04ch,045h,04fh,041h,04fh,035h,043h,044h,045h,032h,045h,038h,046h	;9161   PLAY "LEOAO5CDE2E8F8E4","C1D1","FFFFFFFFG4g4g4g4
	defb 038h,045h,034h,022h,02ch,022h,043h,031h,044h,031h,022h,02ch,022h,046h,046h,046h	;9171
	defb 046h,046h,046h,046h,046h,047h,034h,067h,034h,067h,034h,067h,034h,000h	;9181
; Programa: Toshiyuki Ueno
	defw 091a4h,1795	;918f   1795
	defb 098h,00ch,060h,0a8h,02ch,00ch,0cch,000h,03ah,041h,0efh,0ddh,015h,028h,011h,029h	;9193   POKE&HA860,&HCC:A=USR4(0)
	defb 000h	;91a3
; Mas musica
	defw 091d2h,1800	;91a4   1800
	defb 0c1h,020h,022h,04ch,044h,043h,04fh,042h,047h,022h,02ch,022h,046h,031h,022h,02ch	;91a8   PLAY "LDCOBG","F1","o2Go3Go2Go3Go2Go3Go2Go3G
	defb 022h,06fh,032h,047h,06fh,033h,047h,06fh,032h,047h,06fh,033h,047h,06fh,032h,047h	;91b8
	defb 06fh,033h,047h,06fh,032h,047h,06fh,033h,047h,000h	;91c8
; Mas musica
	defw 09205h,1810	;91d2   1810
	defb 041h,024h,0efh,022h,04ch,038h,04fh,032h,063h,06fh,033h,063h,06fh,032h,063h,06fh	;91d6   A$="L8O2co3co2co3c4co2co3co2eo3eo2eo3e4eo2eo3e
	defb 033h,063h,034h,063h,06fh,032h,063h,06fh,033h,063h,06fh,032h,065h,06fh,033h,065h	;91e6
	defb 06fh,032h,065h,06fh,033h,065h,034h,065h,06fh,032h,065h,06fh,033h,065h,000h	;91f6
; Mas musica
	defw 09236h,1820	;9205   1820
	defb 0c1h,020h,022h,056h,031h,032h,045h,034h,02eh,052h,038h,04ch,038h,045h,046h,047h	;9209   PLAY "V12E4.R8L8EFGO5C4.OLGFE","V12C2.E2.DC",A$
	defb 04fh,035h,043h,034h,02eh,04fh,04ch,047h,046h,045h,022h,02ch,022h,056h,031h,032h	;9219
	defb 043h,032h,02eh,045h,032h,02eh,044h,043h,022h,02ch,041h,024h,000h	;9229
; Mas musica
	defw 0926dh,1830	;9236   1830
	defb 041h,024h,0efh,022h,04fh,031h,042h,06fh,032h,042h,06fh,031h,042h,06fh,032h,042h	;923a   A$="O1Bo2Bo1Bo2BO2Eo3Eo2A-o3A-o2Ao3Ao2Ao3A4Ao2Go3G
	defb 04fh,032h,045h,06fh,033h,045h,06fh,032h,041h,02dh,06fh,033h,041h,02dh,06fh,032h	;924a
	defb 041h,06fh,033h,041h,06fh,032h,041h,06fh,033h,041h,034h,041h,06fh,032h,047h,06fh	;925a
	defb 033h,047h,000h	;926a
; Mas musica
	defw 092b0h,1840	;926d   1840
	defb 0c1h,020h,022h,044h,032h,04ch,036h,046h,045h,044h,038h,052h,033h,032h,044h,034h	;9271   PLAY "D2L6FED8R32D4.E16D16C4O3B8OC8","O3B2ODO3B2B8OC16O3B16A2",A$
	defb 02eh,045h,031h,036h,044h,031h,036h,043h,034h,04fh,033h,042h,038h,04fh,043h,038h	;9281
	defb 022h,02ch,022h,04fh,033h,042h,032h,04fh,044h,04fh,033h,042h,032h,042h,038h,04fh	;9291
	defb 043h,031h,036h,04fh,033h,042h,031h,036h,041h,032h,022h,02ch,041h,024h,000h	;92a1
; Colaboracion: Shigeto Motoyama
	defw 092c5h,1845	;92b0   1845
	defb 098h,00ch,060h,0a8h,02ch,00ch,0ceh,000h,03ah,041h,0efh,0ddh,015h,028h,011h,029h	;92b4   POKE&HA860,&HCE:A=USR4(0)
	defb 000h	;92c4
; Mas musica
	defw 092f2h,1850	;92c5   1850
	defb 041h,024h,0efh,022h,06fh,032h,046h,06fh,033h,046h,06fh,032h,046h,06fh,033h,046h	;92c9   A$="o2Fo3Fo2Fo3F4Fo2Fo3Fo2Eo3Eo2Eo3E4FGE
	defb 034h,046h,06fh,032h,046h,06fh,033h,046h,06fh,032h,045h,06fh,033h,045h,06fh,032h	;92d9
	defb 045h,06fh,033h,045h,034h,046h,047h,045h,000h	;92e9
; Mas musica
	defw 09329h,1860	;92f2   1860
	defb 0c1h,020h,022h,04fh,04ch,038h,041h,02eh,052h,031h,036h,041h,02eh,052h,031h,036h	;92f6   PLAY "OL8A.R16A.R16ABO5COG2O5COG4E4","OF1E2E8F8C4",A$
	defb 041h,042h,04fh,035h,043h,04fh,047h,032h,04fh,035h,043h,04fh,047h,034h,045h,034h	;9306
	defb 022h,02ch,022h,04fh,046h,031h,045h,032h,045h,038h,046h,038h,043h,034h,022h,02ch	;9316
	defb 041h,024h,000h	;9326
; Mas musica
	defw 0935ah,1870	;9329   1870
	defb 041h,024h,0efh,022h,06fh,032h,044h,06fh,033h,044h,06fh,032h,044h,06fh,033h,044h	;932d   A$="o2Do3Do2Do3D4Do2Fo3Do2Go3Go2Go3G4Go2DO2G
	defb 034h,044h,06fh,032h,046h,06fh,033h,044h,06fh,032h,047h,06fh,033h,047h,06fh,032h	;933d
	defb 047h,06fh,033h,047h,034h,047h,06fh,032h,044h,04fh,032h,047h,000h	;934d
; Mas musica
	defw 09375h,1880	;935a   1880
	defb 0c1h,020h,022h,044h,031h,044h,031h,022h,02ch,022h,046h,032h,041h,032h,042h,032h	;935e   PLAY "D1D1","F2A2B2G2",A$
	defb 047h,032h,022h,02ch,041h,024h,000h	;936e
; Borra el ultimo nombre
	defw 0938eh,1885	;9375   1885
	defb 0afh,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0afh,029h,02ch	;9379   LINE(0,160)-(255,175),1,BF
	defb 012h,02ch,042h,046h,000h	;9389
; El final de la musica
	defw 093c1h,1890	;938e   1890
	defb 041h,024h,0efh,022h,04ch,038h,04fh,032h,063h,06fh,033h,063h,06fh,032h,063h,06fh	;9392   A$="L8O2co3co2co3c4co2co3co2eo3eo2eo3e4eo2eo3e
	defb 033h,063h,034h,063h,06fh,032h,063h,06fh,033h,063h,06fh,032h,065h,06fh,033h,065h	;93a2
	defb 06fh,032h,065h,06fh,033h,065h,034h,065h,06fh,032h,065h,06fh,033h,065h,000h	;93b2
; El final de la musica
	defw 093f2h,1900	;93c1   1900
	defb 0c1h,020h,022h,056h,031h,032h,045h,034h,02eh,052h,038h,04ch,038h,045h,046h,047h	;93c5   PLAY "V12E4.R8L8EFGO5C4.OLGFE","V12C2.E2.DC",A$
	defb 04fh,035h,043h,034h,02eh,04fh,04ch,047h,046h,045h,022h,02ch,022h,056h,031h,032h	;93d5
	defb 043h,032h,02eh,045h,032h,02eh,044h,043h,022h,02ch,041h,024h,000h	;93e5
; El final de la musica
	defw 09429h,1910	;93f2   1910
	defb 041h,024h,0efh,022h,04fh,031h,042h,06fh,032h,042h,06fh,031h,042h,06fh,032h,042h	;93f6   A$="O1Bo2Bo1Bo2BO2Eo3Eo2A-o3A-o2Ao3Ao2Ao3A4Ao2Go3G
	defb 04fh,032h,045h,06fh,033h,045h,06fh,032h,041h,02dh,06fh,033h,041h,02dh,06fh,032h	;9406
	defb 041h,06fh,033h,041h,06fh,032h,041h,06fh,033h,041h,034h,041h,06fh,032h,047h,06fh	;9416
	defb 033h,047h,000h	;9426
; El final de la musica
	defw 0946ch,1920	;9429   1920
	defb 0c1h,020h,022h,044h,032h,04ch,036h,046h,045h,044h,038h,052h,033h,032h,044h,034h	;942d   PLAY "D2L6FED8R32D4.E16D16C4O3B8OC8","O3B2ODO3B2B8OC16O3B16A2",A$
	defb 02eh,045h,031h,036h,044h,031h,036h,043h,034h,04fh,033h,042h,038h,04fh,043h,038h	;943d
	defb 022h,02ch,022h,04fh,033h,042h,032h,04fh,044h,04fh,033h,042h,032h,042h,038h,04fh	;944d
	defb 043h,031h,036h,04fh,033h,042h,031h,036h,041h,032h,022h,02ch,041h,024h,000h	;945d
; El final de la musica
	defw 09499h,1930	;946c   1930
	defb 041h,024h,0efh,022h,06fh,032h,046h,06fh,033h,046h,06fh,032h,046h,06fh,033h,046h	;9470   A$="o2Fo3Fo2Fo3F4Fo2Fo3Fo2Eo3Eo2Eo3E4FGE
	defb 034h,046h,06fh,032h,046h,06fh,033h,046h,06fh,032h,045h,06fh,033h,045h,06fh,032h	;9480
	defb 045h,06fh,033h,045h,034h,046h,047h,045h,000h	;9490
; El final de la musica
	defw 094d0h,1940	;9499   1940
	defb 0c1h,020h,022h,04fh,04ch,038h,041h,02eh,052h,031h,036h,041h,02eh,052h,031h,036h	;949d   PLAY "OL8A.R16A.R16ABO5COG2O5COG4E4","OF1E2E8F8C4",A$
	defb 041h,042h,04fh,035h,043h,04fh,047h,032h,04fh,035h,043h,04fh,047h,034h,045h,034h	;94ad
	defb 022h,02ch,022h,04fh,046h,031h,045h,032h,045h,038h,046h,038h,043h,034h,022h,02ch	;94bd
	defb 041h,024h,000h	;94cd
; El final de la musica
	defw 0950bh,1950	;94d0   1950
	defb 0c1h,020h,022h,044h,034h,02eh,046h,034h,044h,038h,04ch,031h,036h,046h,045h,044h	;94d4   PLAY "D4.F4D8L16FED8","O3B2.G4","o1bo2bo1bo2bo1bo2bo1bo2b
	defb 038h,022h,02ch,022h,04fh,033h,042h,032h,02eh,047h,034h,022h,02ch,022h,06fh,031h	;94e4
	defb 062h,06fh,032h,062h,06fh,031h,062h,06fh,032h,062h,06fh,031h,062h,06fh,032h,062h	;94f4
	defb 06fh,031h,062h,06fh,032h,062h,000h	;9504
; El final de la musica
	defw 0952eh,1960	;950b   1960
	defb 0c1h,020h,022h,043h,032h,02eh,022h,02ch,022h,047h,032h,02eh,022h,02ch,022h,06fh	;950f   PLAY "C2.","G2.","o2co3co2co3co2c
	defb 032h,063h,06fh,033h,063h,06fh,032h,063h,06fh,033h,063h,06fh,032h,063h,000h	;951f
; Espera a que acabe
	defw 0953fh,1961	;952e   1961
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah,020h,00eh,0a9h,007h,000h	;9532   IF PLAY(0) THEN 1961
; Borra, y una sola letra: "fin"
	defw 09556h,1970	;953f   1970
	defb 055h,024h,0efh,0ddh,012h,028h,022h,07eh,022h,029h,03ah,041h,0efh,0ddh,016h,028h	;9543   U$=USR1("~"):A=USR5(0)
	defb 011h,029h,000h	;9553
; Espera el boton
	defw 09574h,1990	;9556   1990
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,0efh,011h,020h,0f6h,020h,0ffh,0a3h,028h,012h	;955a   IF STRIG(0)=0 AND STRIG(1)=0 THEN 1990
	defb 029h,0efh,011h,020h,0dah,020h,00eh,0c6h,007h,000h	;956a
; Y una ultima imagen, a toda pantalla. Aqui se queda
	defw 09582h,2000	;9574   2000
	defb 09fh,03ah,041h,0efh,0ddh,017h,028h,011h,029h,000h	;9578   CLS:A=USR6(0)
; Y una ultima imagen, a toda pantalla. Aqui se queda
	defw 0958ch,2010	;9582   2010
	defb 089h,020h,00eh,0dah,007h,000h	;9586   GOTO 2010

al_parar:
; Lo que haria CTRL y STOP: pitar
	defw 09594h,10000	;958c   10000
	defb 0c0h,03ah,08eh,000h	;9590   BEEP:RETURN

; No hay mas lineas
	defw 00000h	;9594

; Memoria del autor: el nombre de sus ficheros (ACT5MSX.BAS, y MACPAC) y el principio del programa, repetido
resto_1:
	defb 008h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,0abh,095h,010h	;9596
	defb 027h,0c0h,03ah,08eh,000h,000h,000h,003h,055h,000h,00dh,057h,08ch,002h,049h,000h	;95a6
	defb 001h,000h,002h,053h,043h,001h,000h,003h,049h,000h,004h,05ah,081h,002h,050h,041h	;95b6
	defb 000h,0b0h,002h,055h,000h,000h,0b0h,002h,056h,000h,005h,000h,002h,041h,000h,000h	;95c6
	defb 000h,002h,053h,000h,000h,000h,003h,056h,000h,024h,000h,001h,00bh,000h,000h,000h	;95d6
	defb 000h,002h,0a9h,08ch,005h,0ach,08ch,004h,0b2h,08ch,002h,0b7h,08ch,002h,0bah,08ch	;95e6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	;95f6
	defb 04fh,000h,024h,000h,001h,00bh,000h,000h,000h,000h,006h,098h,08ch,004h,09fh,08ch	;9606
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9616
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,056h,053h,019h,000h,001h,00bh,000h	;9626
	defb 000h,000h,001h,000h,002h,000h,003h,000h,004h,000h,005h,000h,000h,000h,000h,000h	;9636
	defb 000h,000h,000h,000h,000h,000h,002h,04fh,053h,019h,000h,001h,00bh,000h,000h,000h	;9646
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9656
	defb 000h,000h,000h,000h,000h,003h,000h,004h,000h,005h,000h,000h,000h,000h,000h,000h	;9666
	defb 000h,000h,000h,000h,000h,002h,04fh,053h,019h,000h,001h,00bh,000h,000h,000h,002h	;9676
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9686
	defb 000h,000h,000h,002h,043h,000h,019h,000h,001h,00bh,000h,000h,000h,001h,000h,001h	;9696
	defb 000h,001h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;96a6
	defb 000h,0ffh,0ffh,0ffh,0ffh,0e5h,05fh,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h	;96b6
	defb 060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh	;96c6
	defb 0fdh,092h,0f3h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0e5h,05fh,0b1h	;96d6
	defb 05fh,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h	;96e6
	defb 060h,042h,007h,092h,0f3h,0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0e5h,05fh,0b1h	;96f6
	defb 05fh,026h,060h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h	;9706
	defb 0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h	;9716
	defb 0a8h,047h,002h,0c7h,0fch,080h,0a8h,004h,0f3h,0c0h,004h,084h,002h,0c0h,0f1h,010h	;9726
	defb 002h,0a8h,0a8h,0e5h,05fh,0e5h,05fh,0b1h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h	;9736
	defb 060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh	;9746
	defb 0fdh,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,0e5h,05fh,0e5h,05fh,0b1h	;9756
	defb 05fh,026h,060h,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,0e5h,05fh,0e5h	;9766
	defb 05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h	;9776
	defb 0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h,0a0h,047h,002h,0c7h,0fch,080h,0a0h,004h	;9786
	defb 0f3h,0c0h,004h,084h,002h,08bh,0f3h,091h,0e2h,0a4h,0a0h,080h,0a0h,08ch,073h,04ch	;9796
	defb 01ah,036h,01ah,05ch,0e8h,0a0h,0a0h,0ach,097h,0ffh,0e7h,073h,04fh,040h,0e8h,097h	;97a6
	defb 005h,097h,032h,025h,0f4h,073h,04ch,099h,000h,091h,048h,0aah,008h,099h,095h,001h	;97b6
	defb 046h,000h,000h,000h,035h,04dh,053h,058h,02eh,042h,041h,053h,041h,043h,054h,035h	;97c6
	defb 04dh,053h,047h,035h,04dh,041h,043h,050h,041h,043h,035h,050h,049h,026h,068h,062h	;97d6
	defb 030h,030h,030h,0edh,097h,0f6h,098h,000h,091h,0e2h,000h,000h,000h,000h,000h,000h	;97e6
	defb 0ffh,019h,080h,00ah,000h,03ah,08fh,0e6h,053h,041h,056h,045h,022h,041h,043h,054h	;97f6
	defb 035h,04dh,053h,058h,02eh,042h,041h,053h,000h,033h,080h,014h,000h,092h,00fh,01eh	;9806
	defb 02ch,00ch,0ffh,099h,03ah,0c5h,013h,03ah,0bdh,020h,00fh,00fh,02ch,012h,02ch,012h	;9816
	defb 03ah,09fh,000h,063h,080h,019h,000h,03ah,08fh,0e6h,04fh,04eh,020h,053h,054h,04fh	;9826
	defb 050h,020h,047h,04fh,053h,055h,042h,020h,031h,030h,030h,030h,030h,03ah,053h,054h	;9836
	defb 04fh,050h,020h,04fh,04eh,03ah,050h,04fh,04bh,045h,026h,048h,046h,042h,042h,031h	;9846
	defb 02ch,030h,000h,080h,080h,01eh,000h,0ach,020h,041h,0f2h,05ah,03ah,0b0h,020h,022h	;9856
	defb 067h,072h,070h,03ah,022h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,012h,000h	;9866
	defb 08dh,080h,028h,000h,097h,020h,0ddh,011h,0efh,00ch,000h,0a6h,000h,09ah,080h,032h	;9876
	defb 000h,097h,020h,0ddh,012h,0efh,00ch,003h,0a6h,000h,0a7h,080h,03ch,000h,097h,020h	;9886
	defb 0ddh,013h,0efh,00ch,006h,0a6h,000h,0b4h,080h,046h,000h,097h,020h,0ddh,014h,0efh	;9896
	defb 00ch,056h,001h,000h,0d3h,080h,047h,000h,097h,020h,0ddh,015h,0efh,00ch,009h,0a6h	;98a6
	defb 03ah,097h,020h,0ddh,016h,0efh,00ch,00ch,0a6h,03ah,097h,020h,0ddh,017h,0efh,00ch	;98b6
	defb 00fh,0a6h,000h,0e2h,080h,050h,000h,055h,024h,0efh,0ddh,012h,028h,022h,07eh,022h	;98c6
	defb 029h,000h,003h,081h,05ah,000h,086h,056h,024h,028h,00fh,00ah,029h,02ch,04fh,024h	;98d6
	defb 028h,00fh,00ah,029h,02ch,056h,053h,028h,00fh,00ah,029h,02ch,04fh,053h,028h,00fh	;98e6
	defb 000h,000h,000h,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;98f6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9906
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9916
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9926
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9936
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9946
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9956
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9966
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9976
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9986
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;9996
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;99a6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;99b6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;99c6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;99d6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;99e6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,07eh	;99f6

; ===== LOS MENSAJES. Acaban en cero; el numero es el que usa el BASIC con USR =====
mensaje_0:
	defb 000h	;9a00   vacio
; 1: Urata: Fue poco después de la guerra...
mensaje_1:
	defb 093h,0f7h,0e0h,0a2h,091h,0fah,0eah,020h,09eh,0fdh,09ah,0deh,0efh,0f3h,0e5h,098h	;9a01   うらた「あれは せんごまもなくの ことじゃった..
	defb 0e9h,020h,09ah,0e4h,09ch,0deh,08ch,08fh,0e0h,02eh,02eh,000h	;9a11
; 2: Urata: No había de nada, y la ayuda que mandaba el ejército americano valía un tesoro.
mensaje_2:
	defb 093h,0f7h,0e0h,0a2h,0f3h,0e9h,0e9h,020h,0e5h,092h,020h,0f6h,0e9h,0e5h,096h,0e3h	;9a1d   うらた「ものの ない よのなかで べいぐんの きゅうえん・ぶっし は そりゃあ きちょうな ものじゃった
	defb 0deh,020h,0edh,0deh,092h,098h,0deh,0fdh,0e9h,020h,097h,08dh,093h,094h,0fdh,0a5h	;9a2d
	defb 0ech,0deh,08fh,09ch,020h,0eah,020h,09fh,0f8h,08ch,091h,020h,097h,0e1h,08eh,093h	;9a3d
	defb 0e5h,020h,0f3h,0e9h,09ch,0deh,08ch,08fh,0e0h,000h	;9a4d
; 3: Urata: Los barcos venían de América y descargaban en la bahía de Tokio. Pero por el camino unos sinvergüenzas desviaban la carga y se forraban. Dicen que hasta se quedaban bienes del ejército.
mensaje_3:
	defb 093h,0f7h,0e0h,0a2h,0b1h,0d2h,0d8h,0b6h,096h,0f7h,020h,0ech,0e8h,096h,0deh,098h	;9a57   うらた「アメリカから ふねがくる.その ふねが とうきょうわんに にあげする. だが わるいヤツが いるもので その とちゅう ぶっしを よこながしして おおもうけした れんちゅうが いる.なんでも そいつらは ぐんの いさんまで おうりょうしていたそうだ
	defb 0f9h,02eh,09fh,0e9h,020h,0ech,0e8h,096h,0deh,020h,0e4h,093h,097h,08eh,093h,0fch	;9a67
	defb 0fdh,0e6h,020h,0e6h,091h,099h,0deh,09dh,0f9h,02eh,020h,0e0h,0deh,096h,0deh,020h	;9a77
	defb 0fch,0f9h,092h,0d4h,0c2h,096h,0deh,020h,092h,0f9h,0f3h,0e9h,0e3h,0deh,020h,09fh	;9a87
	defb 0e9h,020h,0e4h,0e1h,08dh,093h,020h,0ech,0deh,08fh,09ch,086h,020h,0f6h,09ah,0e5h	;9a97
	defb 096h,0deh,09ch,09ch,0e3h,020h,095h,095h,0f3h,093h,099h,09ch,0e0h,020h,0fah,0fdh	;9aa7
	defb 0e1h,08dh,093h,096h,0deh,020h,092h,0f9h,02eh,0e5h,0fdh,0e3h,0deh,0f3h,020h,09fh	;9ab7
	defb 092h,0e2h,0f7h,0eah,020h,098h,0deh,0fdh,0e9h,020h,092h,09bh,0fdh,0efh,0e3h,0deh	;9ac7
	defb 020h,095h,093h,0f8h,08eh,093h,09ch,0e3h,092h,0e0h,09fh,093h,0e0h,0deh,000h	;9ad7
; 4: Urata: El que mandaba era un oficial, Hideo Akutsu. El que ahora va a ser ministro. Los barcos los ponía Kisuke Okumura, de Monbetsu. Y lo vendía todo Shiraki, que iba de vendedor ambulante.
mensaje_4:
	defb 093h,0f7h,0e0h,0a2h,09fh,0fah,086h,020h,09ch,097h,09ch,0e3h,092h,0e0h,0e9h,096h	;9ae6   うらた「それを しきしていたのが しょうこうだった あくつ・ひでお.こんど だいじんに なるそうじゃな.そして ふねを よういしていたのが もんべつの おくむら・きすけ.ものを さばいていたのが ぎょうしょうをしていた しらきだったか..
	defb 0deh,020h,09ch,08eh,093h,09ah,093h,0e0h,0deh,08fh,0e0h,020h,091h,098h,0e2h,0a5h	;9af6
	defb 0ebh,0e3h,0deh,095h,02eh,09ah,0fdh,0e4h,0deh,020h,0e0h,0deh,092h,09ch,0deh,0fdh	;9b06
	defb 0e6h,020h,0e5h,0f9h,09fh,093h,09ch,0deh,08ch,0e5h,02eh,09fh,09ch,0e3h,020h,0ech	;9b16
	defb 0e8h,086h,020h,0f6h,093h,092h,09ch,0e3h,092h,0e0h,0e9h,096h,0deh,020h,0f3h,0fdh	;9b26
	defb 0edh,0deh,0e2h,0e9h,020h,095h,098h,0f1h,0f7h,0a5h,097h,09dh,099h,02eh,0f3h,0e9h	;9b36
	defb 086h,020h,09bh,0eah,0deh,092h,0e3h,092h,0e0h,0e9h,096h,0deh,020h,097h,0deh,08eh	;9b46
	defb 093h,09ch,08eh,093h,086h,09ch,0e3h,092h,0e0h,020h,09ch,0f7h,097h,0e0h,0deh,08fh	;9b56
	defb 0e0h,096h,02eh,02eh,000h	;9b66
; 5: Urata: Pero estaban a punto de descubrirlos. Así que, tras uno de los viajes, hundieron el barco con los pescadores dentro. Para borrar las pruebas.
mensaje_5:
	defb 093h,0f7h,0e0h,0a2h,09ch,096h,09ch,020h,09ah,0e4h,096h,0deh,020h,0cah,0deh,0dah	;9b6b   うらた「しかし ことが バレそうになって なんかいめかの にあげのあと れんちゅうは つかっていた りょうし ともども ふねを しずめて しまった. しょうこ いんめつの ためじゃな
	defb 09fh,093h,0e6h,0e5h,08fh,0e3h,020h,0e5h,0fdh,096h,092h,0f2h,096h,0e9h,020h,0e6h	;9b7b
	defb 091h,099h,0deh,0e9h,091h,0e4h,020h,0fah,0fdh,0e1h,08dh,093h,0eah,020h,0e2h,096h	;9b8b
	defb 08fh,0e3h,092h,0e0h,020h,0f8h,08eh,093h,09ch,020h,0e4h,0f3h,0e4h,0deh,0f3h,020h	;9b9b
	defb 0ech,0e8h,086h,020h,09ch,09dh,0deh,0f2h,0e3h,020h,09ch,0efh,08fh,0e0h,02eh,020h	;9bab
	defb 09ch,08eh,093h,09ah,020h,092h,0fdh,0f2h,0e2h,0e9h,020h,0e0h,0f2h,09ch,0deh,08ch	;9bbb
	defb 0e5h,000h	;9bcb
; 6: Urata: El que lo contó como un simple accidente fue Iijima, de Kitahama, que era periodista en Monbetsu. El patrón del barco era Yasukichi Nomura, y tenía un hijo, Tetsuji.
mensaje_6:
	defb 093h,0f7h,0e0h,0a2h,09fh,09ch,0e3h,020h,09ah,0fah,086h,020h,0e0h,0e0h,0deh,0e9h	;9bcd   うらた「そして これを ただの じこ として かたずけたのが そのころ もんべつで しんぶんきしゃを しておった きたはまの いいじま.そのとき せんどうを していたのが のむら・やすきち という おとこで かれには てつじという むすこがいた
	defb 020h,09ch,0deh,09ah,020h,0e4h,09ch,0e3h,020h,096h,0e0h,09dh,0deh,099h,0e0h,0e9h	;9bdd
	defb 096h,0deh,020h,09fh,0e9h,09ah,0fbh,020h,0f3h,0fdh,0edh,0deh,0e2h,0e3h,0deh,020h	;9bed
	defb 09ch,0fdh,0ech,0deh,0fdh,097h,09ch,08ch,086h,020h,09ch,0e3h,095h,08fh,0e0h,020h	;9bfd
	defb 097h,0e0h,0eah,0efh,0e9h,020h,092h,092h,09ch,0deh,0efh,02eh,09fh,0e9h,0e4h,097h	;9c0d
	defb 020h,09eh,0fdh,0e4h,0deh,093h,086h,020h,09ch,0e3h,092h,0e0h,0e9h,096h,0deh,020h	;9c1d
	defb 0e9h,0f1h,0f7h,0a5h,0f4h,09dh,097h,0e1h,020h,0e4h,092h,093h,020h,095h,0e4h,09ah	;9c2d
	defb 0e3h,0deh,020h,096h,0fah,0e6h,0eah,020h,0e3h,0e2h,09ch,0deh,0e4h,092h,093h,020h	;9c3d
	defb 0f1h,09dh,09ah,096h,0deh,092h,0e0h,000h	;9c4d
; 7: Urata: A Nomura lo hundieron con el barco. El hijo salió adelante con su madre, pasando muchas fatigas, y se hizo un hombre de bien. ¿Por qué se venga ahora? No lo entiendo.
mensaje_7:
	defb 093h,0f7h,0e0h,0a2h,0e9h,0f1h,0f7h,0eah,020h,0ech,0e8h,0e4h,020h,092h,08fh,09ch	;9c55   うらた「のむらは ふねと いっしょに しずめられたんじゃが その むすこは ははおやと ふたりで くろうしてのー それは りっぱに そだったはずじゃ.なのに なぜ いまごろになって ふくしゅうなぞ..ワシには ふしぎで ならんわい..
	defb 08eh,0e6h,020h,09ch,09dh,0deh,0f2h,0f7h,0fah,0e0h,0fdh,09ch,0deh,08ch,096h,0deh	;9c65
	defb 020h,09fh,0e9h,020h,0f1h,09dh,09ah,0eah,020h,0eah,0eah,095h,0f4h,0e4h,020h,0ech	;9c75
	defb 0e0h,0f8h,0e3h,0deh,020h,098h,0fbh,093h,09ch,0e3h,0e9h,0b0h,020h,09fh,0fah,0eah	;9c85
	defb 020h,0f8h,08fh,0eah,0dfh,0e6h,020h,09fh,0e0h,0deh,08fh,0e0h,0eah,09dh,0deh,09ch	;9c95
	defb 0deh,08ch,02eh,0e5h,0e9h,0e6h,020h,0e5h,09eh,0deh,020h,092h,0efh,09ah,0deh,0fbh	;9ca5
	defb 0e6h,0e5h,08fh,0e3h,020h,0ech,098h,09ch,08dh,093h,0e5h,09fh,0deh,02eh,02eh,0dch	;9cb5
	defb 0bch,0e6h,0eah,020h,0ech,09ch,097h,0deh,0e3h,0deh,020h,0e5h,0f7h,0fdh,0fch,092h	;9cc5
	defb 02eh,02eh,000h	;9cd5
; 8: Urata: En cuanto a Masuda, estuvo aquí en mi misma celda, me oyó contarlo y vio negocio. Pero lo mataron a él.
mensaje_8:
	defb 093h,0f7h,0e0h,0a2h,0e4h,09ah,0fbh,0e3h,0deh,020h,0efh,09dh,0e0h,0deh,020h,0e9h	;9cd8   うらた「ところで ますだ のことじゃが まえに ここにきたときに ワシと おなじ ぼうに なっての ワシから この はなしを きいて カネになると おもったんじゃろ.しかし はんたいに ころされよった..
	defb 09ah,0e4h,09ch,0deh,08ch,096h,0deh,020h,0efh,094h,0e6h,020h,09ah,09ah,0e6h,097h	;9ce8
	defb 0e0h,0e4h,097h,0e6h,020h,0dch,0bch,0e4h,020h,095h,0e5h,09ch,0deh,020h,0eeh,0deh	;9cf8
	defb 093h,0e6h,020h,0e5h,08fh,0e3h,0e9h,020h,0dch,0bch,096h,0f7h,020h,09ah,0e9h,020h	;9d08
	defb 0eah,0e5h,09ch,086h,020h,097h,092h,0e3h,020h,0b6h,0c8h,0e6h,0e5h,0f9h,0e4h,020h	;9d18
	defb 095h,0f3h,08fh,0e0h,0fdh,09ch,0deh,08ch,0fbh,02eh,09ch,096h,09ch,020h,0eah,0fdh	;9d28
	defb 0e0h,092h,0e6h,020h,09ah,0fbh,09bh,0fah,0f6h,08fh,0e0h,02eh,02eh,000h	;9d38
; 9: ¡Jefe, malas noticias! ¡Los de Hokuryukai van hacia el lago Mashu! ¿No será...?
mensaje_9:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e0h,092h,0edh,0fdh,0e3h,0deh,09dh,021h,020h,0e5h,0fdh	;9d46   「ボス たいへんです! なんでも ほくりゅうかいの れんちゅうが ましゅうこのほうに うごきだしたそうです.もしや...!?
	defb 0e3h,0deh,0f3h,020h,0eeh,098h,0f8h,08dh,093h,096h,092h,0e9h,020h,0fah,0fdh,0e1h	;9d56
	defb 08dh,093h,096h,0deh,020h,0efh,09ch,08dh,093h,09ah,0e9h,0eeh,093h,0e6h,020h,093h	;9d66
	defb 09ah,0deh,097h,0e0h,0deh,09ch,0e0h,09fh,093h,0e3h,0deh,09dh,02eh,0f3h,09ch,0f4h	;9d76
	defb 02eh,02eh,02eh,021h,03fh,000h	;9d86
; 10: ¡Ahora no es momento para eso!
mensaje_10:
	defb 0a2h,09fh,0fdh,0e5h,09ah,0e4h,020h,092h,08fh,0e3h,0f9h,020h,0eah,0deh,091h,092h	;9d8c   「そんなこと いってる ばあいじゃ ないでしょっ!
	defb 09ch,0deh,08ch,020h,0e5h,092h,0e3h,0deh,09ch,08eh,08fh,021h,000h	;9d9c
; 11: ¡Hemos llegado al lago Mashu! ¡Eh! ¿Esa no es Makiko Nomura?
mensaje_11:
	defb 0a2h,0efh,09ch,08dh,093h,09ah,0e6h,020h,0e4h,093h,0e1h,08ch,098h,09ch,0efh,09ch	;9da9   「ましゅうこに とうちゃくしました! あれっ あの ひとは のむら・まきこさんでは?
	defb 0e0h,021h,020h,091h,0fah,08fh,020h,091h,0e9h,020h,0ebh,0e4h,0eah,020h,0e9h,0f1h	;9db9
	defb 0f7h,0a5h,0efh,097h,09ah,09bh,0fdh,0e3h,0deh,0eah,03fh,000h	;9dc9
; 12: Makiko: Mi padre está en esa isla... Que no haya más muertes... ¡Por favor!
mensaje_12:
	defb 0efh,097h,09ah,0a2h,0e1h,0e1h,096h,0deh,020h,091h,0e9h,020h,09ch,0efh,0e6h,02eh	;9dd5   まきこ「ちちが あの しまに..もう これいじょう ひとごろしは...けいじさんっ!
	defb 02eh,0f3h,093h,020h,09ah,0fah,092h,09ch,0deh,08eh,093h,020h,0ebh,0e4h,09ah,0deh	;9de5
	defb 0fbh,09ch,0eah,02eh,02eh,02eh,099h,092h,09ch,0deh,09bh,0fdh,08fh,021h,000h	;9df5
; 13: ¡Jefe! ¿Quiénes son esos?
mensaje_13:
	defb 0a2h,0ceh,0deh,0bdh,020h,091h,0fah,0eah,021h,03fh,000h	;9e04   「ボス あれは!?
; 14: Mafioso: ¡Señor Akutsu! ¡La policía!
mensaje_14:
	defb 0d4h,0b8h,0bbh,0deh,0a2h,0f4h,0eah,0deh,092h,021h,020h,091h,098h,0e2h,09eh,0fdh	;9e0f   ヤクザ「やばい! あくつせんせい ケイサツですぜ!
	defb 09eh,092h,020h,0b9h,0b2h,0bbh,0c2h,0e3h,0deh,09dh,09eh,0deh,021h,000h	;9e1f
; 15: Akutsu: ¿Qu-qué?
mensaje_15:
	defb 091h,098h,0e2h,0a2h,0e5h,0a4h,0e5h,0fdh,0e0h,0deh,0e4h,095h,0b0h,021h,000h	;9e2d   あくつ「な、なんだとおー!
; 16: ¡Jefe! ¿Lo dice en serio?
mensaje_16:
	defb 0a2h,0ceh,0deh,0bdh,020h,0eeh,0fdh,097h,0e3h,0deh,09dh,096h,08fh,021h,000h	;9e3c   「ボス ほんきですかっ!
; 17: ¡Jefe! ¡Me da usted vergüenza!
mensaje_17:
	defb 0a2h,0ceh,0deh,0bdh,08fh,021h,020h,0ceh,0deh,0b8h,0eah,020h,0e5h,09bh,099h,0e5h	;9e4b   「ボスっ! ボクは なさけない..
	defb 092h,02eh,02eh,000h	;9e5b
; 18: Pero ¿en qué está pensando? ¡Ya está bien! ¡Lo hago yo solo!
mensaje_18:
	defb 0a2h,091h,0e5h,0e0h,0eah,020h,092h,08fh,0e0h,092h,020h,0e5h,0e6h,096h,0fdh,096h	;9e5f   「あなたは いったい なにかんがえて いるんですか? もう いいです ボクひとりで やります!
	defb 0deh,094h,0e3h,020h,092h,0f9h,0fdh,0e3h,0deh,09dh,096h,03fh,020h,0f3h,093h,020h	;9e6f
	defb 092h,092h,0e3h,0deh,09dh,020h,0ceh,0deh,0b8h,0ebh,0e4h,0f8h,0e3h,0deh,020h,0f4h	;9e7f
	defb 0f8h,0efh,09dh,021h,000h	;9e8f
; 19: ¡Ata! ¡Atatatatá!
mensaje_19:
	defb 0a2h,091h,0e0h,021h,020h,091h,0e0h,0e0h,0e0h,0e0h,08fh,021h,000h	;9e94   「あた! あたたたたっ!
; 20: Mafioso A: ¡Maldito seas!
mensaje_20:
	defb 0d4h,0b8h,0bbh,0deh,041h,0a2h,098h,09fh,0abh,02dh,0a4h,09ah,0e9h,0f4h,0fbh,02dh	;9ea1   ヤクザA「くそォ-、このやろ-っ!
	defb 08fh,021h,000h	;9eb1
; 21: Tú ya estás muerto...
mensaje_21:
	defb 0a2h,095h,0efh,094h,0eah,020h,0f3h,093h,020h,09ch,0fdh,0e3h,0deh,092h,0f9h,02eh	;9eb4   「おまえは もう しんでいる..
	defb 02eh,000h	;9ec4
; 22: Mafioso A: ¡Aaah! ¡Crac!
mensaje_22:
	defb 0d4h,0b8h,0bbh,0deh,041h,0a2h,093h,0fch,02dh,020h,098h,0deh,09ch,08ch,021h,000h	;9ec6   ヤクザA「うわ- ぐしゃ!
; 23: Mafioso B: ¡A mí no me asustas!
mensaje_23:
	defb 0d4h,0b8h,0bbh,0deh,042h,0a2h,0e5h,0fdh,0eeh,0deh,0e9h,0f3h,0fdh,09ch,0deh,08ch	;9ed6   ヤクザB「なんぼのもんじゃーっ!
	defb 0b0h,08fh,021h,000h	;9ee6
; 24: ¡Achooo! ¡Zas! ¡Pum!
mensaje_24:
	defb 0a2h,091h,0e1h,08eh,02dh,021h,020h,0b6h,0deh,0bdh,08fh,021h,020h,0cbh,0deh,0bch	;9eea   「あちょ-! ガスっ! ビシュっ!
	defb 0adh,08fh,021h,000h	;9efa
; 25: Mafioso B: Ugh...
mensaje_25:
	defb 0d4h,0b8h,0bbh,0deh,042h,0a2h,093h,0deh,02eh,02eh,02eh,02eh,000h	;9efe   ヤクザB「う゛....
; 26: Jefe, perdone la espera. Al que iban a matar debe de ser Tetsuji, el hijo de Yasukichi Nomura. Está muy débil, parece enfermo.
mensaje_26:
	defb 0a2h,0ceh,0deh,0bdh,020h,095h,0efh,0e1h,0e4h,0deh,093h,09bh,0efh,0e3h,0deh,09ch	;9f0b   「ボス おまちどうさまでした.ヤクザたちに ころされようと していたのが のむら・やすきちの むすこ、てつじ だと おもわれます.びょうきなのか かなり すいじゃく しているようです
	defb 0e0h,02eh,0d4h,0b8h,0bbh,0deh,0e0h,0e1h,0e6h,020h,09ah,0fbh,09bh,0fah,0f6h,093h	;9f1b
	defb 0e4h,020h,09ch,0e3h,092h,0e0h,0e9h,096h,0deh,020h,0e9h,0f1h,0f7h,0a5h,0f4h,09dh	;9f2b
	defb 097h,0e1h,0e9h,020h,0f1h,09dh,09ah,0a4h,0e3h,0e2h,09ch,0deh,020h,0e0h,0deh,0e4h	;9f3b
	defb 020h,095h,0f3h,0fch,0fah,0efh,09dh,02eh,0ebh,0deh,08eh,093h,097h,0e5h,0e9h,096h	;9f4b
	defb 020h,096h,0e5h,0f8h,020h,09dh,092h,09ch,0deh,08ch,098h,020h,09ch,0e3h,092h,0f9h	;9f5b
	defb 0f6h,093h,0e3h,0deh,09dh,000h	;9f6b
; 27: Makiko: P-papá...
mensaje_27:
	defb 0efh,097h,09ah,0a2h,095h,0a4h,095h,0e4h,093h,09bh,0fdh,02eh,02eh,000h	;9f71   まきこ「お、おとうさん..
; 28: Tetsuji: Makiko... Está bien así... Dale también tú las gracias a este policía.
mensaje_28:
	defb 0e3h,0e2h,09ch,0deh,0a2h,0efh,097h,09ah,020h,096h,02eh,02eh,02eh,09ah,0fah,0e3h	;9f7f   てつじ「まきこ か...これでいいんだよ...まきこ、おまえからも この けいじさんに おれいを いっておくれ..
	defb 0deh,092h,092h,0fdh,0e0h,0deh,0f6h,02eh,02eh,02eh,0efh,097h,09ah,0a4h,095h,0efh	;9f8f
	defb 094h,096h,0f7h,0f3h,020h,09ah,0e9h,020h,099h,092h,09ch,0deh,09bh,0fdh,0e6h,020h	;9f9f
	defb 095h,0fah,092h,086h,020h,092h,08fh,0e3h,095h,098h,0fah,02eh,02eh,000h	;9faf
; 29: Makiko: Esto... Shunsuke Saruwatari, ¿verdad? Muchas gracias.
mensaje_29:
	defb 0efh,097h,09ah,0a2h,091h,0e9h,02eh,02eh,09bh,0f9h,0fch,0e0h,0f8h,0a5h,0bch,0adh	;9fbd   まきこ「あの..さるわたり・シュンスケさん でしたね.. どうも ありがとう ございました
	defb 0ddh,0bdh,0b9h,09bh,0fdh,020h,0e3h,0deh,09ch,0e0h,0e8h,02eh,02eh,020h,0e4h,0deh	;9fcd
	defb 093h,0f3h,020h,091h,0f8h,096h,0deh,0e4h,093h,020h,09ah,0deh,09bh,0deh,092h,0efh	;9fdd
	defb 09ch,0e0h,000h	;9fed
; 30: N-nada, mujer, ja, ja, ja.
mensaje_30:
	defb 0a2h,092h,0a4h,092h,0f4h,087h,02dh,020h,0eah,08fh,0eah,08fh,0eah,000h	;9ff0   「い、いやぁ- はっはっは
; 31: Jefe, gracias por todo este tiempo. Makiko dice que empezaron los de Akutsu: a punto de ser ministro, no le convenía que quedara nadie que supiera aquello.
mensaje_31:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e5h,096h,0deh,092h,091h,092h,0e0h,0deh,020h,09ah,0deh	;9ffe   「ボス ながいあいだ ごくろうさまでした.まきこさんの はなしによると さきに しかけてきたのは あくつたちだそうです.だいじんに なれるかもしれない というときに むかしのことを しっているものが いては マズイと..
	defb 098h,0fbh,093h,09bh,0efh,0e3h,0deh,09ch,0e0h,02eh,0efh,097h,09ah,09bh,0fdh,0e9h	;a00e
	defb 020h,0eah,0e5h,09ch,0e6h,0f6h,0f9h,0e4h,020h,09bh,097h,0e6h,020h,09ch,096h,099h	;a01e
	defb 0e3h,097h,0e0h,0e9h,0eah,020h,091h,098h,0e2h,0e0h,0e1h,0e0h,0deh,09fh,093h,0e3h	;a02e
	defb 0deh,09dh,02eh,0e0h,0deh,092h,09ch,0deh,0fdh,0e6h,020h,0e5h,0fah,0f9h,096h,0f3h	;a03e
	defb 09ch,0fah,0e5h,092h,020h,0e4h,092h,093h,0e4h,097h,0e6h,020h,0f1h,096h,09ch,0e9h	;a04e
	defb 09ah,0e4h,086h,020h,09ch,08fh,0e3h,092h,0f9h,0f3h,0e9h,096h,0deh,020h,092h,0e3h	;a05e
	defb 0eah,020h,0cfh,0bdh,0deh,0b2h,0e4h,02eh,02eh,000h	;a06e
; 32: Y no solo fueron a por Tetsuji: también quisieron matar a Makiko. Tetsuji tiene cáncer y le queda muy poco.
mensaje_32:
	defb 0a2h,09ch,096h,0f3h,020h,0f4h,0e2h,0f7h,0eah,020h,0e3h,0e2h,09ch,0deh,09bh,0fdh	;a078   「しかも やつらは てつじさんだけでなく まきこさんまでも ころそうと したそうです. てつじさんは ガンに おかされていて あと わずかの いのちだと いうのに..
	defb 0e0h,0deh,099h,0e3h,0deh,0e5h,098h,020h,0efh,097h,09ah,09bh,0fdh,0efh,0e3h,0deh	;a088
	defb 0f3h,020h,09ah,0fbh,09fh,093h,0e4h,020h,09ch,0e0h,09fh,093h,0e3h,0deh,09dh,02eh	;a098
	defb 020h,0e3h,0e2h,09ch,0deh,09bh,0fdh,0eah,020h,0b6h,0deh,0ddh,0e6h,020h,095h,096h	;a0a8
	defb 09bh,0fah,0e3h,092h,0e3h,020h,091h,0e4h,020h,0fch,09dh,0deh,096h,0e9h,020h,092h	;a0b8
	defb 0e9h,0e1h,0e0h,0deh,0e4h,020h,092h,093h,0e9h,0e6h,02eh,02eh,000h	;a0c8
; 33: Makiko: Sí. Pensaba que, cuando él muriera, Akutsu volvería a por mí, y así no podía morir tranquilo. Por eso decidió adelantarse.
mensaje_33:
	defb 0efh,097h,09ah,0a2h,094h,094h,020h,0e3h,0deh,0f3h,020h,09ch,0deh,0ech,0deh,0fdh	;a0d5   まきこ「ええ でも じぶんがしんだあと あくつたちが わたしに ふたたび てを だすかも..と かんがえると しにきれない.だから さきに こちらから やってやると..
	defb 096h,0deh,09ch,0fdh,0e0h,0deh,091h,0e4h,020h,091h,098h,0e2h,0e0h,0e1h,096h,0deh	;a0e5
	defb 020h,0fch,0e0h,09ch,0e6h,020h,0ech,0e0h,0e0h,0ebh,0deh,020h,0e3h,086h,020h,0e0h	;a0f5
	defb 0deh,09dh,096h,0f3h,02eh,02eh,0e4h,020h,096h,0fdh,096h,0deh,094h,0f9h,0e4h,020h	;a105
	defb 09ch,0e6h,097h,0fah,0e5h,092h,02eh,0e0h,0deh,096h,0f7h,020h,09bh,097h,0e6h,020h	;a115
	defb 09ah,0e1h,0f7h,096h,0f7h,020h,0f4h,08fh,0e3h,0f4h,0f9h,0e4h,02eh,02eh,000h	;a125
; 34: Jefe, es la hora de su avión. Cuídese mucho.
mensaje_34:
	defb 0a2h,0ceh,0deh,0bdh,020h,0e4h,0deh,093h,0f4h,0f7h,020h,0ebh,09ah,093h,097h,0e9h	;a134   「ボス どうやら ひこうきの じかんです.では おきをつけて..
	defb 020h,09ch,0deh,096h,0fdh,0e3h,0deh,09dh,02eh,0e3h,0deh,0eah,020h,095h,097h,086h	;a144
	defb 0e2h,099h,0e3h,02eh,02eh,000h	;a154
; 35: Kuroki: Jefe, pronto hará un mes que volvió de Hokkaido.
mensaje_35:
	defb 0b8h,0dbh,0b7h,0a2h,0ceh,0deh,0bdh,096h,0deh,020h,0eeh,08fh,096h,092h,0e4h,0deh	;a15a   クロキ「ボスが ほっかいどうから もどられて もう ひとつきに なりますね
	defb 093h,096h,0f7h,020h,0f3h,0e4h,0deh,0f7h,0fah,0e3h,020h,0f3h,093h,020h,0ebh,0e4h	;a16a
	defb 0e2h,097h,0e6h,020h,0e5h,0f8h,0efh,09dh,0e8h,000h	;a17a
; 36: Kuroki: ¿Ir? ¿Adónde quiere ir?
mensaje_36:
	defb 0b8h,0dbh,0b7h,0a2h,0e4h,0deh,09ah,0edh,020h,092h,09ah,093h,08fh,0e3h,020h,092h	;a184   クロキ「どこへ いこうって いうんですか?
	defb 093h,0fdh,0e3h,0deh,09dh,096h,03fh,000h	;a194
; 37: Kuroki: Sí, ya lo sé. El asesinato de ayer en Shinjuku, ¿no? Lo estamos investigando.
mensaje_37:
	defb 0b8h,0dbh,0b7h,0a2h,094h,094h,020h,0fch,096h,08fh,0e3h,0efh,09dh,0f6h,02eh,020h	;a19c   クロキ「ええ わかってますよ. きのう おきた しんじゅくの コロシの けんでしょ? いま しらべてる ところです
	defb 097h,0e9h,093h,020h,095h,097h,0e0h,020h,09ch,0fdh,09ch,0deh,08dh,098h,0e9h,020h	;a1ac
	defb 0bah,0dbh,0bch,0e9h,020h,099h,0fdh,0e3h,0deh,09ch,08eh,03fh,020h,092h,0efh,020h	;a1bc
	defb 09ch,0f7h,0edh,0deh,0e3h,0f9h,020h,0e4h,09ah,0fbh,0e3h,0deh,09dh,000h	;a1cc
; 38: Kuroki: Lo de Hokkaido... Akutsu está detenido por instigar los asesinatos. En la comisaría, jefe, cada vez le tienen en más.
mensaje_38:
	defb 0b8h,0dbh,0b7h,0a2h,0eeh,08fh,096h,092h,0e4h,0deh,093h,0e9h,020h,092h,08fh,099h	;a1da   クロキ「ほっかいどうの いっけん.あくつ も さつじん・きょうさ で たいほされたし.. しょないでの ボスの ひょうばんは あがる いっぼうですよ
	defb 0fdh,02eh,091h,098h,0e2h,020h,0f3h,020h,09bh,0e2h,09ch,0deh,0fdh,0a5h,097h,08eh	;a1ea
	defb 093h,09bh,020h,0e3h,0deh,020h,0e0h,092h,0eeh,09bh,0fah,0e0h,09ch,02eh,02eh,020h	;a1fa
	defb 09ch,08eh,0e5h,092h,0e3h,0deh,0e9h,020h,0ceh,0deh,0bdh,0e9h,020h,0ebh,08eh,093h	;a20a
	defb 0eah,0deh,0fdh,0eah,020h,091h,096h,0deh,0f9h,020h,092h,08fh,0eeh,0deh,093h,0e3h	;a21a
	defb 0deh,09dh,0f6h,000h	;a22a
; 39: Kuroki: ¿Coger? ¿Que pida comida? Para mí, un katsudon.
mensaje_39:
	defb 0b8h,0dbh,0b7h,0a2h,0e5h,0e6h,020h,0e4h,0fah,08fh,0e3h,092h,093h,0fdh,0e3h,0deh	;a22e   クロキ「なに とれっていうんですか? ボクは カツどんで いいですよ
	defb 09dh,096h,03fh,020h,0ceh,0deh,0b8h,0eah,020h,0b6h,0c2h,0e4h,0deh,0fdh,0e3h,0deh	;a23e
	defb 020h,092h,092h,0e3h,0deh,09dh,0f6h,000h	;a24e
; 40: Kuroki: Sí, aquí la tiene...
mensaje_40:
	defb 0b8h,0dbh,0b7h,0a2h,094h,094h,020h,09ah,09ah,0e6h,020h,091h,0f8h,0efh,09dh,096h	;a256   クロキ「ええ ここに ありますが
	defb 0deh,000h	;a266
; 41: Kuroki: ¿Jefe? ¿Qué le pasa? Es nuestra oficina de siempre.
mensaje_41:
	defb 0b8h,0dbh,0b7h,0a2h,0ceh,0deh,0bdh,03fh,020h,092h,08fh,0e0h,092h,020h,0e4h,0deh	;a268   クロキ「ボス? いったい どーしたと いうんですか? ここは みなれた デカべやです
	defb 0b0h,09ch,0e0h,0e4h,020h,092h,093h,0fdh,0e3h,0deh,09dh,096h,03fh,020h,09ah,09ah	;a278
	defb 0eah,020h,0f0h,0e5h,0fah,0e0h,020h,0c3h,0deh,0b6h,0edh,0deh,0f4h,0e3h,0deh,09dh	;a288
	defb 000h	;a298
; 42: Kuroki: A ver... ¿Eh? Viene una foto.
mensaje_42:
	defb 0b8h,0dbh,0b7h,0a2h,094h,02dh,08fh,0e4h,02eh,02eh,095h,0f4h,03fh,020h,09ch,08ch	;a299   クロキ「え-っと..おや? しゃしんが はいってますねえ
	defb 09ch,0fdh,096h,0deh,020h,0eah,092h,08fh,0e3h,0efh,09dh,0e8h,094h,000h	;a2a9
; 43: Kuroki: Ah, por cierto. Ha llegado una carta de Saruwatari, el de Hokkaido.
mensaje_43:
	defb 0b8h,0dbh,0b7h,0a2h,091h,08fh,020h,09fh,093h,09fh,093h,020h,0eeh,08fh,096h,092h	;a2b7   クロキ「あっ そうそう ほっかいどうけい の さるわたりクン から てがみが とどいてますよ
	defb 0e4h,0deh,093h,099h,092h,020h,0e9h,020h,09bh,0f9h,0fch,0e0h,0f8h,0b8h,0ddh,020h	;a2c7
	defb 096h,0f7h,020h,0e3h,096h,0deh,0f0h,096h,0deh,020h,0e4h,0e4h,0deh,092h,0e3h,0efh	;a2d7
	defb 09dh,0f6h,000h	;a2e7
; 44: Kuroki: Son Saruwatari y... la de al lado será Makiko, de la que me habló usted. Se les ve muy felices. ¿Eh? ¿Jefe? ¿Por qué se ha quedado tan callado?
mensaje_44:
	defb 0b8h,0dbh,0b7h,0a2h,09bh,0f9h,0fch,0e0h,0f8h,0b8h,0ddh,020h,0e4h,02eh,02eh,020h	;a2ea   クロキ「さるわたりクン と.. となりに いるのが ボスが いつか はなしてくれた まきこさん ですね?じつに しあわせそうな ふたりです.ありゃ? ボス? どーしたんですか しんみりしちゃってー
	defb 0e4h,0e5h,0f8h,0e6h,020h,092h,0f9h,0e9h,096h,0deh,020h,0ceh,0deh,0bdh,096h,0deh	;a2fa
	defb 020h,092h,0e2h,096h,020h,0eah,0e5h,09ch,0e3h,098h,0fah,0e0h,020h,0efh,097h,09ah	;a30a
	defb 09bh,0fdh,020h,0e3h,0deh,09dh,0e8h,03fh,09ch,0deh,0e2h,0e6h,020h,09ch,091h,0fch	;a31a
	defb 09eh,09fh,093h,0e5h,020h,0ech,0e0h,0f8h,0e3h,0deh,09dh,02eh,091h,0f8h,08ch,03fh	;a32a
	defb 020h,0ceh,0deh,0bdh,03fh,020h,0e4h,0deh,0b0h,09ch,0e0h,0fdh,0e3h,0deh,09dh,096h	;a33a
	defb 020h,09ch,0fdh,0f0h,0f8h,09ch,0e1h,08ch,08fh,0e3h,0b0h,000h	;a34a
; 45: Kuroki: N-no me diga que... ¿Jefe? ¿Usted también, de Makiko...? Venga, diga algo. Eh, jefe...
mensaje_45:
	defb 0b8h,0dbh,0b7h,0a2h,0efh,0a4h,0efh,09bh,096h,020h,0ceh,0deh,0bdh,02eh,02eh,03fh	;a356   クロキ「ま、まさか ボス..?? ボスも まきこさんを... ねえー なんとか いってくださいよお.ねえ ちょっとぉ ボスってばー
	defb 03fh,020h,0ceh,0deh,0bdh,0f3h,020h,0efh,097h,09ah,09bh,0fdh,086h,02eh,02eh,02eh	;a366
	defb 020h,0e8h,094h,0b0h,020h,0e5h,0fdh,0e4h,096h,020h,092h,08fh,0e3h,098h,0e0h,0deh	;a376
	defb 09bh,092h,0f6h,095h,02eh,0e8h,094h,020h,0e1h,08eh,08fh,0e4h,08bh,020h,0ceh,0deh	;a386
	defb 0bdh,08fh,0e3h,0eah,0deh,0b0h,000h	;a396
; 46: Así que Akutsu, en el caos de la posguerra, se quedaba la ayuda. Y cuando iban a descubrirlo hundió el barco con los pescadores que lo sabían.
mensaje_46:
	defb 0a2h,0efh,09bh,096h,020h,091h,0e9h,020h,091h,098h,0e2h,096h,0deh,020h,09eh,0fdh	;a39d   「まさか あの あくつが せんごの どさくさに ぶっしの おうりょうを していたとは.. そして それが バレそうに なったとき ひみつをしる りょうし ともども ふねを しずめた
	defb 09ah,0deh,0e9h,020h,0e4h,0deh,09bh,098h,09bh,0e6h,020h,0ech,0deh,08fh,09ch,0e9h	;a3ad
	defb 020h,095h,093h,0f8h,08eh,093h,086h,020h,09ch,0e3h,092h,0e0h,0e4h,0eah,02eh,02eh	;a3bd
	defb 020h,09fh,09ch,0e3h,020h,09fh,0fah,096h,0deh,020h,0cah,0deh,0dah,09fh,093h,0e6h	;a3cd
	defb 020h,0e5h,08fh,0e0h,0e4h,097h,020h,0ebh,0f0h,0e2h,086h,09ch,0f9h,020h,0f8h,08eh	;a3dd
	defb 093h,09ch,020h,0e4h,0f3h,0e4h,0deh,0f3h,020h,0ech,0e8h,086h,020h,09ch,09dh,0deh	;a3ed
	defb 0f2h,0e0h,000h	;a3fd
; 47: El patrón, Yasukichi Nomura, murió allí. Su hijo es Tetsuji. Habrá ido matando, uno a uno, a los que participaron, para vengar a su padre.
mensaje_47:
	defb 0a2h,09fh,0e9h,0e4h,097h,020h,09ch,0fdh,0e0h,0deh,020h,09eh,0fdh,0e4h,0deh,093h	;a400   「そのとき しんだ せんどう、のむら・やすきちの むすこが てつじ. たぶん てつじは ちちおやの ふくしゅうのため おうりょうに かかわった じんぶつを つぎつぎと ころしていったのでしょう
	defb 0a4h,0e9h,0f1h,0f7h,0a5h,0f4h,09dh,097h,0e1h,0e9h,020h,0f1h,09dh,09ah,096h,0deh	;a410
	defb 020h,0e3h,0e2h,09ch,0deh,02eh,020h,0e0h,0ech,0deh,0fdh,020h,0e3h,0e2h,09ch,0deh	;a420
	defb 0eah,020h,0e1h,0e1h,095h,0f4h,0e9h,020h,0ech,098h,09ch,08dh,093h,0e9h,0e0h,0f2h	;a430
	defb 020h,095h,093h,0f8h,08eh,093h,0e6h,020h,096h,096h,0fch,08fh,0e0h,020h,09ch,0deh	;a440
	defb 0fdh,0ech,0deh,0e2h,086h,020h,0e2h,097h,0deh,0e2h,097h,0deh,0e4h,020h,09ah,0fbh	;a450
	defb 09ch,0e3h,092h,08fh,0e0h,0e9h,0e3h,0deh,09ch,08eh,093h,000h	;a460
; 48: Mató a Shiraki en el lago Kussharo y se tomó el trabajo de echarlo al mar de Ojotsk. ¿Sería una ofrenda a su padre, que murió en ese mar?
mensaje_48:
	defb 0a2h,098h,08fh,09ch,08ch,0fbh,09ah,0e3h,0deh,020h,09ah,0fbh,09ch,0e0h,020h,09ch	;a46c   「くっしゃろこで ころした しらきを わざわざ オホーツクに なげこんだのは オホーツクで ころされた ちちおやの くよう とでも いうのでしょうか..
	defb 0f7h,097h,086h,020h,0fch,09bh,0deh,0fch,09bh,0deh,020h,0b5h,0ceh,0b0h,0c2h,0b8h	;a47c
	defb 0e6h,020h,0e5h,099h,0deh,09ah,0fdh,0e0h,0deh,0e9h,0eah,020h,0b5h,0ceh,0b0h,0c2h	;a48c
	defb 0b8h,0e3h,0deh,020h,09ah,0fbh,09bh,0fah,0e0h,020h,0e1h,0e1h,095h,0f4h,0e9h,020h	;a49c
	defb 098h,0f6h,093h,020h,0e4h,0e3h,0deh,0f3h,020h,092h,093h,0e9h,0e3h,0deh,09ch,08eh	;a4ac
	defb 093h,096h,02eh,02eh,000h	;a4bc
; 49: Y a Masuda y a Gen, que querían sacar dinero con esto, los mató la gente de Akutsu. Jefe, por fin lo vemos entero.
mensaje_49:
	defb 0a2h,09fh,09ch,0e3h,020h,0efh,09dh,0e0h,0deh,0f4h,020h,0b9h,0deh,0ddh,09bh,0fdh	;a4c1   「そして ますだや ゲンさんは このことで ひともうけを かんがえ あくつの てさきの ヤクザに ころされた. ボス やっと じけんの ぜんぼうが つかめましたね
	defb 0eah,020h,09ah,0e9h,09ah,0e4h,0e3h,0deh,020h,0ebh,0e4h,0f3h,093h,099h,086h,020h	;a4d1
	defb 096h,0fdh,096h,0deh,094h,020h,091h,098h,0e2h,0e9h,020h,0e3h,09bh,097h,0e9h,020h	;a4e1
	defb 0d4h,0b8h,0bbh,0deh,0e6h,020h,09ah,0fbh,09bh,0fah,0e0h,02eh,020h,0ceh,0deh,0bdh	;a4f1
	defb 020h,0f4h,08fh,0e4h,020h,09ch,0deh,099h,0fdh,0e9h,020h,09eh,0deh,0fdh,0eeh,0deh	;a501
	defb 093h,096h,0deh,020h,0e2h,096h,0f2h,0efh,09ch,0e0h,0e8h,000h	;a511
; 50: Pero entonces... ¡el siguiente para Tetsuji es Hideo Akutsu!
mensaje_50:
	defb 0a2h,0e3h,0deh,0f3h,02eh,02eh,020h,0e4h,09dh,0f9h,0e4h,020h,0e3h,0e2h,09ch,0deh	;a51d   「でも.. とすると てつじの つぎの もくひょうは あくつ・ひでお!?
	defb 0e9h,020h,0e2h,097h,0deh,0e9h,020h,0f3h,098h,0ebh,08eh,093h,0eah,020h,091h,098h	;a52d
	defb 0e2h,0a5h,0ebh,0e3h,0deh,095h,021h,03fh,000h	;a53d
; 51: Urata: Habrán sido Akutsu y los suyos. Es un presentimiento. Y no sé más. ¿Les basta? Pues váyanse ya.
mensaje_51:
	defb 093h,0f7h,0e0h,0a2h,0e0h,0ech,0deh,0fdh,020h,091h,098h,0e2h,020h,0e0h,0e1h,0e9h	;a546   うらた「たぶん あくつ たちの しわざじゃろ.まあ ワシの カンじゃがね.ワシの はなせるのは これだけじゃ.もう いいじゃろ.さあ かえってくれ
	defb 020h,09ch,0fch,09bh,0deh,09ch,0deh,08ch,0fbh,02eh,0efh,091h,020h,0dch,0bch,0e9h	;a556
	defb 020h,0b6h,0ddh,09ch,0deh,08ch,096h,0deh,0e8h,02eh,0dch,0bch,0e9h,020h,0eah,0e5h	;a566
	defb 09eh,0f9h,0e9h,0eah,020h,09ah,0fah,0e0h,0deh,099h,09ch,0deh,08ch,02eh,0f3h,093h	;a576
	defb 020h,092h,092h,09ch,0deh,08ch,0fbh,02eh,09bh,091h,020h,096h,094h,08fh,0e3h,098h	;a586
	defb 0fah,000h	;a596
mensaje_52:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a598   no lo pide nadie
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a5a8
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	;a5b8
mensaje_53:
	defb 000h	;a5c1   vacio
mensaje_54:
	defb 000h	;a5c2   vacio
mensaje_55:
	defb 000h	;a5c3   vacio
mensaje_56:
	defb 000h	;a5c4   vacio
mensaje_57:
	defb 000h	;a5c5   vacio
mensaje_58:
	defb 000h	;a5c6   vacio
mensaje_59:
	defb 000h	;a5c7   vacio
mensaje_60:
	defb 000h	;a5c8   vacio
mensaje_61:
	defb 000h	;a5c9   vacio
mensaje_62:
	defb 000h	;a5ca   vacio
mensaje_63:
	defb 000h	;a5cb   vacio
mensaje_64:
	defb 000h	;a5cc   vacio
mensaje_65:
	defb 000h	;a5cd   vacio
mensaje_66:
	defb 000h	;a5ce   vacio
mensaje_67:
	defb 000h	;a5cf   vacio
mensaje_68:
	defb 000h	;a5d0   vacio
mensaje_69:
	defb 000h	;a5d1   vacio
mensaje_70:
	defb 000h	;a5d2   vacio
mensaje_71:
	defb 000h	;a5d3   vacio
mensaje_72:
	defb 000h	;a5d4   vacio
mensaje_73:
	defb 000h	;a5d5   vacio
mensaje_74:
	defb 000h	;a5d6   vacio
mensaje_75:
	defb 000h	;a5d7   vacio
mensaje_76:
	defb 000h	;a5d8   vacio
mensaje_77:
	defb 000h	;a5d9   vacio
mensaje_78:
	defb 000h	;a5da   vacio
mensaje_79:
	defb 000h	;a5db   vacio
mensaje_80:
	defb 000h	;a5dc   vacio
mensaje_81:
	defb 000h	;a5dd   vacio
mensaje_82:
	defb 000h	;a5de   vacio
mensaje_83:
	defb 000h	;a5df   vacio
mensaje_84:
	defb 000h	;a5e0   vacio
mensaje_85:
	defb 000h	;a5e1   vacio
mensaje_86:
	defb 000h	;a5e2   vacio
mensaje_87:
	defb 000h	;a5e3   vacio
mensaje_88:
	defb 000h	;a5e4   vacio
mensaje_89:
	defb 000h	;a5e5   vacio
mensaje_90:
	defb 000h	;a5e6   vacio
mensaje_91:
	defb 000h	;a5e7   vacio
mensaje_92:
	defb 000h	;a5e8   vacio
mensaje_93:
	defb 000h	;a5e9   vacio
mensaje_94:
	defb 000h	;a5ea   vacio
mensaje_95:
	defb 000h	;a5eb   vacio
mensaje_96:
	defb 000h	;a5ec   vacio
mensaje_97:
	defb 000h	;a5ed   vacio
mensaje_98:
	defb 000h	;a5ee   vacio
mensaje_99:
	defb 000h	;a5ef   vacio
mensaje_100:
	defb 000h	;a5f0   vacio
mensaje_101:
	defb 000h	;a5f1   vacio
mensaje_102:
	defb 000h	;a5f2   vacio
mensaje_103:
	defb 000h	;a5f3   vacio
mensaje_104:
	defb 000h	;a5f4   vacio
mensaje_105:
	defb 000h	;a5f5   vacio
mensaje_106:
	defb 000h	;a5f6   vacio
mensaje_107:
	defb 000h	;a5f7   vacio
mensaje_108:
	defb 000h	;a5f8   vacio
mensaje_109:
	defb 000h	;a5f9   vacio
mensaje_110:
	defb 000h	;a5fa   vacio
mensaje_111:
	defb 000h	;a5fb   vacio
mensaje_112:
	defb 000h	;a5fc   vacio
mensaje_113:
	defb 000h	;a5fd   vacio
mensaje_114:
	defb 000h	;a5fe   vacio
mensaje_115:
	defb 07fh	;a5ff   vacio

; ===== EL CODIGO MAQUINA =====
la7b2h:	equ 0x0a7b2

entrada_mensaje:
	jp escribe_mensaje	;a600

entrada_texto:
	jp escribe_cadena	;a603

entrada_dibujo:
	jp dibuja	;a606

entrada_creditos:
	jp sube_un_nombre	;a609

entrada_fin:
	jp sube_el_fin	;a60c

entrada_imagen_final:
	jp sube_la_imagen_final	;a60f

; El mensaje numero N, que llega como entero del BASIC
escribe_mensaje:
	push hl	;a612   ; donde esta el argumento: ahi se dejara el resultado
	inc hl	;a613   ; el entero empieza dos bytes mas alla
	inc hl	;a614
	push hl	;a615
	ld b,(hl)	;a616   ; que mensaje

busca_mensaje:
	ld hl,09a00h	;a617   ; el primero

busca_mensaje_2:
	ld a,(hl)	;a61a
	or a	;a61b   ; un cero acaba cada mensaje
	inc hl	;a61c
	jr z,busca_mensaje_3	;a61d
	jr busca_mensaje_2	;a61f

busca_mensaje_3:
	djnz busca_mensaje_2	;a621   ; todavia no es este
	ld a,(hl)	;a623
	cp 02ah	;a624   ; "*": no es un texto, es un numero para el BASIC
	jr z,es_un_numero	;a626
	cp 023h	;a628   ; "#": es el mismo que otro
	jr nz,es_un_texto	;a62a
	inc hl	;a62c
	ld a,(hl)	;a62d
	ld b,a	;a62e   ; el numero del otro
	jr busca_mensaje	;a62f

es_un_numero:
	inc hl	;a631
	ld a,(hl)	;a632
	sub 030h	;a633   ; de letra a numero
	jr devuelve_al_basic	;a635

es_un_texto:
	cp 0a2h	;a637   ; empieza por comillas: habla el ayudante
	jr nz,escribe_el_texto	;a639
	push hl	;a63b
	ld hl,0a7a5h	;a63c   ; su nombre delante
	xor a	;a63f   ; sin cerrar las comillas
	call escribe_hasta_el_cero	;a640
	pop hl	;a643

escribe_el_texto:
	call pita_sin_estropear	;a644   ; un solo sonido a la vez
	scf	;a647   ; al final, cierra las comillas
	call escribe_hasta_el_cero	;a648
	xor a	;a64b   ; devuelve cero

devuelve_al_basic:
	pop hl	;a64c
	ld (hl),a	;a64d   ; el resultado, byte bajo
	inc hl	;a64e
	xor a	;a64f
	ld (hl),a	;a650   ; y byte alto
	pop hl	;a651
	ret	;a652

; Escribe hasta un cero; con acarreo, cierra las comillas
escribe_hasta_el_cero:
	push af	;a653   ; si hay que cerrar las comillas

escribe_hasta_el_cero_2:
	ld a,(hl)	;a654
	or a	;a655   ; el final
	jr z,cierra_las_comillas	;a656
	call escribe_una_letra	;a658
	inc hl	;a65b
	jr escribe_hasta_el_cero_2	;a65c

cierra_las_comillas:
	pop af	;a65e
	ret nc	;a65f   ; no hacia falta
	ld a,0a3h	;a660   ; las de cerrar

; Escribe una letra en la pantalla de dibujos
escribe_una_letra:
	push hl	;a662
	push af	;a663
	ld hl,(0a7a3h)	;a664   ; columna y linea del texto
	ld h,000h	;a667   ; la columna
	sla l	;a669   ; por ocho puntos
	rl h	;a66b
	sla l	;a66d   ; por ocho
	rl h	;a66f
	sla l	;a671   ; en total
	rl h	;a673
	ld (0fcb7h),hl	;a675   ; donde escribira la BIOS, X
	ld hl,(0a7a4h)	;a678   ; columna y linea del texto
	ld h,000h	;a67b   ; la linea
	sla l	;a67d   ; por ocho puntos
	rl h	;a67f
	sla l	;a681   ; por ocho
	rl h	;a683
	sla l	;a685   ; en total
	rl h	;a687
	ld (0fcb9h),hl	;a689   ; y la Y
	call 0008dh	;a68c   ; escribe una letra en la pantalla de dibujos
	call avanza_el_cursor	;a68f
	pop af	;a692
	pop hl	;a693
	ret	;a694

avanza_el_cursor:
	ld a,(0a7a3h)	;a695   ; columna y linea del texto
	inc a	;a698
	ld (0a7a3h),a	;a699   ; columna y linea del texto
	cp 01fh	;a69c   ; no cabe otra en la linea
	jr nz,cursor_avanzado	;a69e
	ld a,001h	;a6a0   ; a la primera columna
	ld (0a7a3h),a	;a6a2   ; columna y linea del texto
	ld a,(0a7a4h)	;a6a5   ; columna y linea del texto
	inc a	;a6a8
	ld (0a7a4h),a	;a6a9   ; columna y linea del texto
	cp 017h	;a6ac   ; ni otra linea en la pantalla
	jr nz,cursor_avanzado	;a6ae
	call sube_una_linea	;a6b0
	ld a,016h	;a6b3   ; se queda en la ultima
	ld (0a7a4h),a	;a6b5   ; columna y linea del texto

cursor_avanzado:
	ret	;a6b8

; Sube una linea todo el texto
sube_una_linea:
	push bc	;a6b9   ; no estropea nada
	push de	;a6ba
	push hl	;a6bb
	push af	;a6bc
	ld hl,(0f3cbh)	;a6bd   ; donde estan los dibujos en la VRAM
	call sube_una_linea_2	;a6c0
	pop af	;a6c3
	pop hl	;a6c4
	pop de	;a6c5
	pop bc	;a6c6   ; todo como estaba
	ret	;a6c7

sube_una_linea_2:
	ld de,01100h	;a6c8   ; la segunda linea del texto
	add hl,de	;a6cb
	push hl	;a6cc
	ld de,00100h	;a6cd   ; a la primera
	or a	;a6d0
	sbc hl,de	;a6d1
	ex de,hl	;a6d3
	pop hl	;a6d4
	ld c,007h	;a6d5   ; siete lineas

sube_una_linea_3:
	ld b,000h	;a6d7   ; de 256 bytes

sube_una_linea_4:
	call 0004ah	;a6d9   ; de la VRAM
	ex de,hl	;a6dc
	call 0004dh	;a6dd   ; a la VRAM, byte a byte: por eso tarda
	ex de,hl	;a6e0
	inc de	;a6e1
	inc hl	;a6e2
	djnz sube_una_linea_4	;a6e3
	dec c	;a6e5
	jr nz,sube_una_linea_3	;a6e6
	ret	;a6e8

; El texto que llega del BASIC, con cuatro letras especiales
escribe_cadena:
	call pita_sin_estropear	;a6e9   ; un solo sonido a la vez
	cp 003h	;a6ec   ; si no es un texto, nada
	ret nz	;a6ee
	push de	;a6ef
	push af	;a6f0
	ex de,hl	;a6f1
	ld b,(hl)	;a6f2   ; cuanto mide
	inc hl	;a6f3
	ld a,(hl)	;a6f4
	inc hl	;a6f5
	ld h,(hl)	;a6f6   ; y donde esta
	ld l,a	;a6f7

letra_de_la_cadena:
	ld a,(hl)	;a6f8
	cp 07ch	;a6f9   ; "|": a la linea siguiente
	jr nz,no_es_cambio_de_linea	;a6fb
	ld a,01eh	;a6fd   ; como si estuviera en la ultima columna
	ld (0a7a3h),a	;a6ff   ; columna y linea del texto
	call avanza_el_cursor	;a702
	jr otra_letra	;a705

no_es_cambio_de_linea:
	cp 07eh	;a707   ; "~": limpia la zona del texto
	jr nz,no_es_limpiar	;a709
	call limpia_el_texto	;a70b
	jr otra_letra	;a70e

no_es_limpiar:
	cp 060h	;a710   ; "`": limpia el menu
	jr nz,no_es_limpiar_el_menu	;a712
	call limpia_el_menu	;a714
	jr otra_letra	;a717

no_es_limpiar_el_menu:
	cp 05fh	;a719   ; "_": detras van la columna y la linea
	jr nz,letra_corriente	;a71b
	inc hl	;a71d
	ld a,(hl)	;a71e
	ld (0a7a3h),a	;a71f   ; la columna
	dec b	;a722
	jr z,fin_de_la_cadena	;a723
	inc hl	;a725
	ld a,(hl)	;a726
	ld (0a7a4h),a	;a727   ; la linea
	dec b	;a72a
	jr z,fin_de_la_cadena	;a72b
	jr otra_letra	;a72d

letra_corriente:
	call escribe_una_letra	;a72f

otra_letra:
	inc hl	;a732
	djnz letra_de_la_cadena	;a733   ; hasta acabar

fin_de_la_cadena:
	pop af	;a735
	pop de	;a736
	ret	;a737

; Limpia los ocho renglones de abajo
limpia_el_texto:
	push bc	;a738
	push de	;a739
	push hl	;a73a
	push af	;a73b
	ld hl,(0f3cbh)	;a73c   ; donde estan los dibujos en la VRAM
	ld de,01000h	;a73f   ; el ultimo tercio
	add hl,de	;a742
	ld bc,00800h	;a743   ; entero
	xor a	;a746
	call 00056h	;a747   ; llena un trozo de VRAM con A
	ld a,(0f3e9h)	;a74a   ; el color de la letra
	sla a	;a74d   ; a la mitad alta
	sla a	;a74f   ; cuatro
	sla a	;a751   ; veces
	sla a	;a753   ; en total
	ld b,a	;a755
	ld a,(0f3eah)	;a756   ; y el del fondo
	and 00fh	;a759
	or b	;a75b
	ld hl,(0f3c9h)	;a75c   ; donde estan los colores en la VRAM
	ld de,01000h	;a75f   ; el ultimo tercio
	add hl,de	;a762
	ld bc,00800h	;a763
	call 00056h	;a766   ; llena un trozo de VRAM con A
	ld a,001h	;a769   ; primera columna
	ld (0a7a3h),a	;a76b   ; columna y linea del texto
	ld a,010h	;a76e   ; linea 16
	ld (0a7a4h),a	;a770   ; columna y linea del texto
	pop af	;a773
	pop hl	;a774
	pop de	;a775
	pop bc	;a776
	ret	;a777

; Limpia la columna del menu
limpia_el_menu:
	push bc	;a778
	push de	;a779
	push hl	;a77a
	push af	;a77b
	ld hl,(0f3cbh)	;a77c   ; donde estan los dibujos en la VRAM
	ld de,00090h	;a77f   ; desde la columna 18
	add hl,de	;a782
	ld c,010h	;a783   ; dieciseis lineas

limpia_el_menu_2:
	ld b,070h	;a785   ; catorce letras

limpia_el_menu_3:
	xor a	;a787   ; un cero: nada dibujado
	call 0004dh	;a788   ; escribe un byte en la VRAM
	inc hl	;a78b
	djnz limpia_el_menu_3	;a78c
	add hl,de	;a78e   ; hasta la linea siguiente
	dec c	;a78f
	jr nz,limpia_el_menu_2	;a790
	pop af	;a792
	pop hl	;a793
	pop de	;a794
	pop bc	;a795
	ret	;a796

; Un pitido de la BIOS, sin perder los registros
pita_sin_estropear:
	push bc	;a797   ; la BIOS los cambia todos
	push de	;a798
	push hl	;a799
	push af	;a79a
	call 000c0h	;a79b   ; el pitido
	pop af	;a79e
	pop hl	;a79f
	pop de	;a7a0
	pop bc	;a7a1   ; y aqui vuelven
	ret	;a7a2

; Columna y linea del texto
cursor:
	defb 00dh,011h	;a7a3

; Shun
nombre_del_ayudante:
	defb 0bch,0adh,0ddh,000h	;a7a5

; Una lista de ordenes, cuya direccion llega del BASIC
dibuja:
	cp 002h	;a7a9   ; si no es un entero, nada
	ret nz	;a7ab
	inc hl	;a7ac   ; el entero empieza dos bytes mas alla
	inc hl	;a7ad
	ld a,(hl)	;a7ae
	inc hl	;a7af
	ld h,(hl)	;a7b0   ; donde esta la lista
	ld l,a	;a7b1

orden_de_dibujo:
	ld de,la7b2h	;a7b2
	push de	;a7b5   ; al acabar cada orden se vuelve aqui
	ld a,(hl)	;a7b6
	inc hl	;a7b7
	cp 0ffh	;a7b8   ; el final
	jr nz,que_orden_es	;a7ba
	pop de	;a7bc   ; fuera la vuelta
	ret	;a7bd

que_orden_es:
	cp 0feh	;a7be   ; una linea
	jr z,linea	;a7c0
	cp 0fdh	;a7c2   ; un punto
	jr z,punto	;a7c4
	cp 0fch	;a7c6   ; cambiar de color
	jr z,cambia_de_color	;a7c8
	cp 0fbh	;a7ca   ; un rectangulo lleno
	jr z,rectangulo_lleno	;a7cc
	cp 0fah	;a7ce   ; un rectangulo
	jr z,rectangulo	;a7d0
	cp 0f9h	;a7d2   ; rellenar
	jr z,rellena	;a7d4
	ld bc,(0a851h)	;a7d6   ; cualquier otra cosa: otra linea desde donde quedo
	ld de,(0a853h)	;a7da   ; la X y la Y de antes
	call punto_de_partida	;a7de
	dec hl	;a7e1   ; lo leido ya era la X
	call lee_un_punto	;a7e2
	jp 058fch	;a7e5   ; la rutina del BASIC para LINE

linea:
	call lee_un_punto	;a7e8
	call punto_de_partida	;a7eb
	call lee_un_punto	;a7ee
	jp 058fch	;a7f1   ; la rutina del BASIC para LINE

punto:
	call lee_un_punto	;a7f4
	jp 057f5h	;a7f7   ; la del BASIC para PSET

cambia_de_color:
	ld a,(hl)	;a7fa
	inc hl	;a7fb
	ld (0a855h),a	;a7fc   ; la X, la Y y el color de la ultima orden
	call 0011ah	;a7ff   ; el color de dibujar
	ret	;a802

rectangulo_lleno:
	call lee_un_punto	;a803
	call punto_de_partida	;a806
	ld (0fcb7h),bc	;a809   ; la X
	ld (0fcb9h),de	;a80d   ; la Y
	call lee_un_punto	;a811
	jp 05912h	;a814   ; la del BASIC para LINE con BF

rectangulo:
	call lee_un_punto	;a817
	call punto_de_partida	;a81a
	call lee_un_punto	;a81d
	jp 058c1h	;a820   ; la del BASIC para LINE con B

rellena:
	call lee_un_punto	;a823
	ld a,(hl)	;a826
	call 0011ah	;a827   ; el color
	inc hl	;a82a
	call 00129h	;a82b   ; y el mismo para el borde
	call 059e3h	;a82e   ; la rutina del BASIC para PAINT
	ld a,(0a855h)	;a831   ; otra vez el color de antes
	jp 0011ah	;a834   ; el color de dibujar

; Lee X e Y de la lista
lee_un_punto:
	ld b,000h	;a837   ; X
	ld c,(hl)	;a839
	inc hl	;a83a
	ld d,000h	;a83b   ; Y
	ld e,(hl)	;a83d
	inc hl	;a83e
	ld (0a851h),bc	;a83f   ; la X, la Y y el color de la ultima orden
	ld (0a853h),de	;a843   ; la X, la Y y el color de la ultima orden
	ret	;a847

; Deja el punto donde lo busca el BASIC
punto_de_partida:
	ld (0fcb3h),bc	;a848   ; la X de partida
	ld (0fcb5h),de	;a84c   ; la Y de partida
	ret	;a850

; La X, la Y y el color de la ultima orden
punto_y_color:
	defb 053h,000h,03dh,000h,001h	;a851

; 512 bytes de los creditos a la pantalla; el BASIC cambia dos de estos numeros antes de llamar
sube_un_nombre:
	ld hl,(0f3cbh)	;a856   ; donde estan los dibujos en la VRAM
	ld de,01000h	;a859   ; a que linea: lo cambia el BASIC
	add hl,de	;a85c
	ex de,hl	;a85d
	ld hl,0c200h	;a85e   ; que nombre: el byte alto lo cambia el BASIC
	ld bc,00200h	;a861   ; dos lineas de la pantalla
	jp 0005ch	;a864   ; copia de la RAM a la VRAM

; La letra de "fin", en dos mitades
sube_el_fin:
	ld hl,(0f3cbh)	;a867   ; donde estan los dibujos en la VRAM
	ld de,01278h	;a86a   ; en medio
	add hl,de	;a86d
	ex de,hl	;a86e
	ld hl,0d600h	;a86f   ; la mitad de arriba
	ld bc,00010h	;a872   ; dos caracteres
	call 0005ch	;a875   ; copia de la RAM a la VRAM
	ld hl,(0f3cbh)	;a878   ; donde estan los dibujos en la VRAM
	ld de,01378h	;a87b   ; debajo
	add hl,de	;a87e
	ex de,hl	;a87f
	ld hl,0d610h	;a880   ; la de abajo
	ld bc,00010h	;a883   ; dos caracteres
	jp 0005ch	;a886   ; copia de la RAM a la VRAM

sube_la_imagen_final:
	ld hl,(0f3c9h)	;a889   ; donde estan los colores en la VRAM
	ld bc,01700h	;a88c   ; casi toda la pantalla
	ld a,0f1h	;a88f   ; blanco sobre negro
	call 00056h	;a891   ; llena un trozo de VRAM con A
	ld hl,(0f3cbh)	;a894   ; donde estan los dibujos en la VRAM
	ld de,01000h	;a897   ; el ultimo tercio
	add hl,de	;a89a
	ex de,hl	;a89b
	ld hl,0d000h	;a89c   ; 1.536 bytes
	ld bc,00600h	;a89f   ; seis lineas
	jp 0005ch	;a8a2   ; copia de la RAM a la VRAM

; Casi todo, FFh
resto_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a8a5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;a8b5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8c5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8d5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a8e5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh	;a8f5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a905
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a915
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a925
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;a935
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a945
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a955
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a965
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,093h,0ffh,0ffh,0ffh,0ffh,0ffh	;a975
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a985
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a995
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;a9a5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;a9b5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a9c5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a9d5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;a9e5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh	;a9f5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;aa05
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;aa15
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;aa25
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;aa35
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;aa45
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;aa55
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;aa65
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d3h,0ffh,0ffh,0ffh,0ffh,0ffh	;aa75
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;aa85
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;aa95
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;aaa5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;aab5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;aac5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;aad5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;aae5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	;aaf5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ab05
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ab15
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ab25
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;ab35
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ab45
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ab55
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ab65
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0ffh,0ffh,0ffh,0ffh,0ffh	;ab75
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ab85
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ab95
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;aba5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;abb5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;abc5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;abd5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;abe5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;abf5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ac05
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ac15
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ac25
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;ac35
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ac45
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ac55
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ac65
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0ffh,0ffh,0ffh,0ffh,0ffh	;ac75
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ac85
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ac95
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;aca5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;acb5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;acc5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;acd5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ace5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bah,0ffh,0ffh,0ffh,0ffh,0ffh	;acf5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ad05
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ad15
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ad25
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;ad35
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ad45
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ad55
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ad65
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0ffh,0ffh,0ffh,0ffh,0ffh	;ad75
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ad85
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ad95
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ada5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;adb5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;adc5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;add5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ade5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh	;adf5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ae05
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ae15
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ae25
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;ae35
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ae45
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ae55
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ae65
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh	;ae75
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ae85
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;ae95
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;aea5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;aeb5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;aec5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;aed5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;aee5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	;aef5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;af05
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;af15
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;af25
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;af35
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;af45
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;af55
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;af65
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ah,0ffh,0ffh,0ffh,0ffh,0ffh	;af75
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;af85
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;af95
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;afa5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	;afb5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;afc5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;afd5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;afe5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh	;aff5

; ===== LOS DIBUJOS: listas de ordenes, que empiezan todas con su color =====

; El Eifuku Maru se hunde
dibujo_b000:
	defb 0fch,00fh	;b000   color 15
	defb 0fah,008h,008h,08fh,077h	;b002   rectangulo lleno de 8,8 a 143,119
	defb 0fch,008h	;b007   color 8
	defb 0feh,00ch,00fh,00ch,070h	;b009   linea de 12,15 a 12,112
	defb 00fh,073h	;b00e   sigue hasta 15,115
	defb 088h,073h	;b010   sigue hasta 136,115
	defb 08bh,070h	;b012   sigue hasta 139,112
	defb 08bh,00fh	;b014   sigue hasta 139,15
	defb 088h,00ch	;b016   sigue hasta 136,12
	defb 00fh,00ch	;b018   sigue hasta 15,12
	defb 00ch,00fh	;b01a   sigue hasta 12,15
	defb 0fah,00dh,012h,088h,06eh	;b01c   rectangulo lleno de 13,18 a 136,110
	defb 0f9h,017h,00eh,008h	;b021   rellena desde 23,14 con el color 8
	defb 0fch,00eh	;b025   color 14
	defb 0feh,030h,062h,030h,05bh	;b027   linea de 48,98 a 48,91
	defb 038h,050h	;b02c   sigue hasta 56,80
	defb 03dh,053h	;b02e   sigue hasta 61,83
	defb 040h,051h	;b030   sigue hasta 64,81
	defb 04ah,056h	;b032   sigue hasta 74,86
	defb 04ch,051h	;b034   sigue hasta 76,81
	defb 04dh,047h	;b036   sigue hasta 77,71
	defb 04bh,03dh	;b038   sigue hasta 75,61
	defb 05fh,014h	;b03a   sigue hasta 95,20
	defb 061h,026h	;b03c   sigue hasta 97,38
	defb 066h,032h	;b03e   sigue hasta 102,50
	defb 069h,039h	;b040   sigue hasta 105,57
	defb 071h,044h	;b042   sigue hasta 113,68
	defb 077h,046h	;b044   sigue hasta 119,70
	defb 06eh,05ah	;b046   sigue hasta 110,90
	defb 06eh,062h	;b048   sigue hasta 110,98
	defb 030h,062h	;b04a   sigue hasta 48,98
	defb 0f9h,05ah,03ch,00eh	;b04c   rellena desde 90,60 con el color 14
	defb 0fch,00ch	;b050   color 12
	defb 0feh,053h,063h,069h,039h	;b052   linea de 83,99 a 105,57
	defb 071h,044h	;b057   sigue hasta 113,68
	defb 061h,063h	;b059   sigue hasta 97,99
	defb 053h,063h	;b05b   sigue hasta 83,99
	defb 0f9h,064h,050h,00ch	;b05d   rellena desde 100,80 con el color 12
	defb 0fch,001h	;b061   color 1
	defb 0feh,03dh,053h,037h,05eh	;b063   linea de 61,83 a 55,94
	defb 0fch,004h	;b068   color 4
	defb 0feh,00ch,041h,013h,02fh	;b06a   linea de 12,65 a 19,47
	defb 017h,03dh	;b06f   sigue hasta 23,61
	defb 01ah,03ch	;b071   sigue hasta 26,60
	defb 01dh,041h	;b073   sigue hasta 29,65
	defb 025h,053h	;b075   sigue hasta 37,83
	defb 030h,05bh	;b077   sigue hasta 48,91
	defb 042h,058h	;b079   sigue hasta 66,88
	defb 055h,060h	;b07b   sigue hasta 85,96
	defb 05dh,05eh	;b07d   sigue hasta 93,94
	defb 063h,05fh	;b07f   sigue hasta 99,95
	defb 06eh,05ah	;b081   sigue hasta 110,90
	defb 07ch,059h	;b083   sigue hasta 124,89
	defb 08bh,05fh	;b085   sigue hasta 139,95
	defb 08bh,070h	;b087   sigue hasta 139,112
	defb 088h,073h	;b089   sigue hasta 136,115
	defb 00fh,073h	;b08b   sigue hasta 15,115
	defb 00ch,070h	;b08d   sigue hasta 12,112
	defb 00ch,041h	;b08f   sigue hasta 12,65
	defb 0fah,010h,063h,086h,06eh	;b091   rectangulo lleno de 16,99 a 134,110
	defb 0f9h,014h,046h,004h	;b096   rellena desde 20,70 con el color 4
	defb 0fch,00eh	;b09a   color 14
	defb 0feh,036h,053h,02eh,048h	;b09c   linea de 54,83 a 46,72
	defb 02eh,03eh	;b0a1   sigue hasta 46,62
	defb 0feh,02dh,04bh,032h,048h	;b0a3   linea de 45,75 a 50,72
	defb 0feh,04bh,03dh,045h,03ah	;b0a8   linea de 75,61 a 69,58
	defb 04dh,029h	;b0ad   sigue hasta 77,41
	defb 053h,02ch	;b0af   sigue hasta 83,44
	defb 0feh,049h,032h,04eh,035h	;b0b1   linea de 73,50 a 78,53
	defb 0feh,055h,026h,051h,023h	;b0b6   linea de 85,38 a 81,35
	defb 05ch,010h	;b0bb   sigue hasta 92,16
	defb 05fh,014h	;b0bd   sigue hasta 95,20
	defb 0feh,056h,01ah,05ah,01dh	;b0bf   linea de 86,26 a 90,29
	defb 0fch,001h	;b0c4   color 1
	defb 0feh,050h,03eh,053h,041h	;b0c6   linea de 80,62 a 83,65
	defb 057h,03bh	;b0cb   sigue hasta 87,59
	defb 052h,038h	;b0cd   sigue hasta 82,56
	defb 050h,03eh	;b0cf   sigue hasta 80,62
	defb 0f9h,053h,03dh,001h	;b0d1   rellena desde 83,61 con el color 1
	defb 0ffh	;b0d5   fin

; Shun ata los cabos
dibujo_b0d6:
	defb 0fch,00eh	;b0d6   color 14
	defb 0fah,008h,008h,08fh,077h	;b0d8   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ch	;b0dd   color 12
	defb 0fah,050h,00fh,088h,077h	;b0df   rectangulo lleno de 80,15 a 136,119
	defb 0fch,00fh	;b0e4   color 15
	defb 0feh,07eh,042h,07dh,043h	;b0e6   linea de 126,66 a 125,67
	defb 07dh,045h	;b0eb   sigue hasta 125,69
	defb 07eh,046h	;b0ed   sigue hasta 126,70
	defb 080h,046h	;b0ef   sigue hasta 128,70
	defb 081h,045h	;b0f1   sigue hasta 129,69
	defb 081h,043h	;b0f3   sigue hasta 129,67
	defb 080h,042h	;b0f5   sigue hasta 128,66
	defb 07eh,042h	;b0f7   sigue hasta 126,66
	defb 0f9h,080h,044h,00fh	;b0f9   rellena desde 128,68 con el color 15
	defb 0feh,019h,039h,015h,03dh	;b0fd   linea de 25,57 a 21,61
	defb 012h,050h	;b102   sigue hasta 18,80
	defb 013h,05fh	;b104   sigue hasta 19,95
	defb 018h,067h	;b106   sigue hasta 24,103
	defb 039h,067h	;b108   sigue hasta 57,103
	defb 040h,05dh	;b10a   sigue hasta 64,93
	defb 042h,04eh	;b10c   sigue hasta 66,78
	defb 041h,03dh	;b10e   sigue hasta 65,61
	defb 03ch,039h	;b110   sigue hasta 60,57
	defb 02fh,036h	;b112   sigue hasta 47,54
	defb 027h,036h	;b114   sigue hasta 39,54
	defb 020h,036h	;b116   sigue hasta 32,54
	defb 019h,039h	;b118   sigue hasta 25,57
	defb 0fah,019h,041h,039h,05fh	;b11a   rectangulo lleno de 25,65 a 57,95
	defb 0f9h,014h,050h,00fh	;b11f   rellena desde 20,80 con el color 15
	defb 0fch,001h	;b123   color 1
	defb 0feh,01eh,017h,01bh,01ah	;b125   linea de 30,23 a 27,26
	defb 01bh,024h	;b12a   sigue hasta 27,36
	defb 01eh,028h	;b12c   sigue hasta 30,40
	defb 020h,028h	;b12e   sigue hasta 32,40
	defb 037h,028h	;b130   sigue hasta 55,40
	defb 039h,028h	;b132   sigue hasta 57,40
	defb 03bh,023h	;b134   sigue hasta 59,35
	defb 03bh,01bh	;b136   sigue hasta 59,27
	defb 038h,015h	;b138   sigue hasta 56,21
	defb 027h,011h	;b13a   sigue hasta 39,17
	defb 022h,016h	;b13c   sigue hasta 34,22
	defb 01eh,017h	;b13e   sigue hasta 30,23
	defb 0f9h,028h,019h,001h	;b140   rellena desde 40,25 con el color 1
	defb 0fch,00bh	;b144   color 11
	defb 0feh,01eh,028h,01eh,02bh	;b146   linea de 30,40 a 30,43
	defb 020h,02ch	;b14b   sigue hasta 32,44
	defb 020h,02fh	;b14d   sigue hasta 32,47
	defb 024h,033h	;b14f   sigue hasta 36,51
	defb 027h,034h	;b151   sigue hasta 39,52
	defb 027h,036h	;b153   sigue hasta 39,54
	defb 02bh,038h	;b155   sigue hasta 43,56
	defb 02fh,036h	;b157   sigue hasta 47,54
	defb 02fh,034h	;b159   sigue hasta 47,52
	defb 033h,033h	;b15b   sigue hasta 51,51
	defb 036h,030h	;b15d   sigue hasta 54,48
	defb 037h,02ch	;b15f   sigue hasta 55,44
	defb 039h,02bh	;b161   sigue hasta 57,43
	defb 039h,028h	;b163   sigue hasta 57,40
	defb 037h,028h	;b165   sigue hasta 55,40
	defb 037h,024h	;b167   sigue hasta 55,36
	defb 032h,024h	;b169   sigue hasta 50,36
	defb 028h,020h	;b16b   sigue hasta 40,32
	defb 025h,01ch	;b16d   sigue hasta 37,28
	defb 022h,021h	;b16f   sigue hasta 34,33
	defb 020h,025h	;b171   sigue hasta 32,37
	defb 020h,028h	;b173   sigue hasta 32,40
	defb 01eh,028h	;b175   sigue hasta 30,40
	defb 0f9h,028h,028h,00bh	;b177   rellena desde 40,40 con el color 11
	defb 0fch,001h	;b17b   color 1
	defb 0feh,022h,024h,025h,023h	;b17d   linea de 34,36 a 37,35
	defb 028h,024h	;b182   sigue hasta 40,36
	defb 0feh,02eh,024h,032h,023h	;b184   linea de 46,36 a 50,35
	defb 034h,024h	;b189   sigue hasta 52,36
	defb 0feh,023h,026h,028h,026h	;b18b   linea de 35,38 a 40,38
	defb 0feh,02fh,026h,033h,026h	;b190   linea de 47,38 a 51,38
	defb 0fah,025h,026h,026h,027h	;b195   rectangulo lleno de 37,38 a 38,39
	defb 0fah,030h,026h,031h,027h	;b19a   rectangulo lleno de 48,38 a 49,39
	defb 0fdh,02bh,02ch	;b19f   punto en 43,44
	defb 0feh,029h,02fh,02dh,02fh	;b1a2   linea de 41,47 a 45,47
	defb 0fch,008h	;b1a7   color 8
	defb 0feh,028h,039h,029h,03bh	;b1a9   linea de 40,57 a 41,59
	defb 027h,050h	;b1ae   sigue hasta 39,80
	defb 029h,057h	;b1b0   sigue hasta 41,87
	defb 02ch,050h	;b1b2   sigue hasta 44,80
	defb 02bh,03bh	;b1b4   sigue hasta 43,59
	defb 02ch,039h	;b1b6   sigue hasta 44,57
	defb 028h,039h	;b1b8   sigue hasta 40,57
	defb 0f9h,028h,050h,008h	;b1ba   rellena desde 40,80 con el color 8
	defb 0fch,005h	;b1be   color 5
	defb 0feh,017h,077h,018h,066h	;b1c0   linea de 23,119 a 24,102
	defb 01ah,060h	;b1c5   sigue hasta 26,96
	defb 037h,060h	;b1c7   sigue hasta 55,96
	defb 037h,067h	;b1c9   sigue hasta 55,103
	defb 039h,077h	;b1cb   sigue hasta 57,119
	defb 028h,077h	;b1cd   sigue hasta 40,119
	defb 027h,06fh	;b1cf   sigue hasta 39,111
	defb 026h,077h	;b1d1   sigue hasta 38,119
	defb 017h,077h	;b1d3   sigue hasta 23,119
	defb 0f9h,028h,064h,005h	;b1d5   rellena desde 40,100 con el color 5
	defb 0fch,00eh	;b1d9   color 14
	defb 0feh,01ah,043h,019h,048h	;b1db   linea de 26,67 a 25,72
	defb 019h,054h	;b1e0   sigue hasta 25,84
	defb 01ah,05fh	;b1e2   sigue hasta 26,95
	defb 0feh,039h,043h,03ah,048h	;b1e4   linea de 57,67 a 58,72
	defb 03ah,055h	;b1e9   sigue hasta 58,85
	defb 037h,060h	;b1eb   sigue hasta 55,96
	defb 0ffh	;b1ed   fin

; Makiko pide ayuda
dibujo_b1ee:
	defb 0fch,00ch	;b1ee   color 12
	defb 0fah,008h,008h,08fh,01dh	;b1f0   rectangulo lleno de 8,8 a 143,29
	defb 0fch,005h	;b1f5   color 5
	defb 0fah,008h,01eh,08fh,077h	;b1f7   rectangulo lleno de 8,30 a 143,119
	defb 0fch,00ch	;b1fc   color 12
	defb 0feh,008h,01dh,01fh,01dh	;b1fe   linea de 8,29 a 31,29
	defb 00fh,022h	;b203   sigue hasta 15,34
	defb 008h,028h	;b205   sigue hasta 8,40
	defb 008h,01dh	;b207   sigue hasta 8,29
	defb 0f9h,00ah,022h,00ch	;b209   rellena desde 10,34 con el color 12
	defb 0fch,007h	;b20d   color 7
	defb 0feh,056h,008h,062h,00dh	;b20f   linea de 86,8 a 98,13
	defb 06bh,00eh	;b214   sigue hasta 107,14
	defb 077h,008h	;b216   sigue hasta 119,8
	defb 056h,008h	;b218   sigue hasta 86,8
	defb 0f9h,064h,00ah,007h	;b21a   rellena desde 100,10 con el color 7
	defb 0fch,00eh	;b21e   color 14
	defb 0fah,008h,050h,08fh,055h	;b220   rectangulo lleno de 8,80 a 143,85
	defb 0fah,010h,055h,017h,077h	;b225   rectangulo lleno de 16,85 a 23,119
	defb 0fah,046h,055h,04dh,077h	;b22a   rectangulo lleno de 70,85 a 77,119
	defb 0fah,068h,055h,06fh,077h	;b22f   rectangulo lleno de 104,85 a 111,119
	defb 0fah,08bh,055h,08fh,077h	;b234   rectangulo lleno de 139,85 a 143,119
	defb 0fch,00ah	;b239   color 10
	defb 0feh,018h,077h,01ah,06dh	;b23b   linea de 24,119 a 26,109
	defb 01eh,066h	;b240   sigue hasta 30,102
	defb 037h,066h	;b242   sigue hasta 55,102
	defb 03ah,077h	;b244   sigue hasta 58,119
	defb 018h,077h	;b246   sigue hasta 24,119
	defb 0f9h,028h,06eh,00ah	;b248   rellena desde 40,110 con el color 10
	defb 0fch,00bh	;b24c   color 11
	defb 0feh,054h,03ah,058h,039h	;b24e   linea de 84,58 a 88,57
	defb 063h,036h	;b253   sigue hasta 99,54
	defb 05eh,039h	;b255   sigue hasta 94,57
	defb 061h,03bh	;b257   sigue hasta 97,59
	defb 056h,03eh	;b259   sigue hasta 86,62
	defb 054h,03ah	;b25b   sigue hasta 84,58
	defb 0f9h,05ah,03bh,00bh	;b25d   rellena desde 90,59 con el color 11
	defb 0fch,008h	;b261   color 8
	defb 0feh,008h,065h,008h,057h	;b263   linea de 8,101 a 8,87
	defb 010h,04dh	;b268   sigue hasta 16,77
	defb 017h,047h	;b26a   sigue hasta 23,71
	defb 01eh,044h	;b26c   sigue hasta 30,68
	defb 024h,041h	;b26e   sigue hasta 36,65
	defb 036h,041h	;b270   sigue hasta 54,65
	defb 040h,040h	;b272   sigue hasta 64,64
	defb 049h,03eh	;b274   sigue hasta 73,62
	defb 056h,03ah	;b276   sigue hasta 86,58
	defb 056h,041h	;b278   sigue hasta 86,65
	defb 04fh,046h	;b27a   sigue hasta 79,70
	defb 03eh,050h	;b27c   sigue hasta 62,80
	defb 03ah,05ah	;b27e   sigue hasta 58,90
	defb 037h,067h	;b280   sigue hasta 55,103
	defb 034h,069h	;b282   sigue hasta 52,105
	defb 028h,06ah	;b284   sigue hasta 40,106
	defb 022h,068h	;b286   sigue hasta 34,104
	defb 01eh,066h	;b288   sigue hasta 30,102
	defb 01dh,055h	;b28a   sigue hasta 29,85
	defb 012h,05bh	;b28c   sigue hasta 18,91
	defb 008h,065h	;b28e   sigue hasta 8,101
	defb 0f9h,028h,050h,008h	;b290   rellena desde 40,80 con el color 8
	defb 0fch,001h	;b294   color 1
	defb 0feh,01ch,023h,01bh,02eh	;b296   linea de 28,35 a 27,46
	defb 01ch,03ch	;b29b   sigue hasta 28,60
	defb 020h,041h	;b29d   sigue hasta 32,65
	defb 024h,041h	;b29f   sigue hasta 36,65
	defb 02fh,041h	;b2a1   sigue hasta 47,65
	defb 02fh,036h	;b2a3   sigue hasta 47,54
	defb 03fh,036h	;b2a5   sigue hasta 63,54
	defb 040h,034h	;b2a7   sigue hasta 64,52
	defb 041h,02eh	;b2a9   sigue hasta 65,46
	defb 042h,024h	;b2ab   sigue hasta 66,36
	defb 03dh,01eh	;b2ad   sigue hasta 61,30
	defb 035h,01ch	;b2af   sigue hasta 53,28
	defb 031h,01dh	;b2b1   sigue hasta 49,29
	defb 02dh,01ch	;b2b3   sigue hasta 45,28
	defb 024h,01ch	;b2b5   sigue hasta 36,28
	defb 01ch,023h	;b2b7   sigue hasta 28,35
	defb 0f9h,028h,028h,001h	;b2b9   rellena desde 40,40 con el color 1
	defb 0fch,00fh	;b2bd   color 15
	defb 0feh,027h,03eh,024h,042h	;b2bf   linea de 39,62 a 36,66
	defb 026h,048h	;b2c4   sigue hasta 38,72
	defb 027h,055h	;b2c6   sigue hasta 39,85
	defb 026h,05ch	;b2c8   sigue hasta 38,92
	defb 02ch,05dh	;b2ca   sigue hasta 44,93
	defb 02eh,052h	;b2cc   sigue hasta 46,82
	defb 02ch,04bh	;b2ce   sigue hasta 44,75
	defb 02ah,046h	;b2d0   sigue hasta 42,70
	defb 030h,046h	;b2d2   sigue hasta 48,70
	defb 036h,044h	;b2d4   sigue hasta 54,68
	defb 036h,040h	;b2d6   sigue hasta 54,64
	defb 031h,041h	;b2d8   sigue hasta 49,65
	defb 027h,03eh	;b2da   sigue hasta 39,62
	defb 0f9h,028h,055h,00fh	;b2dc   rellena desde 40,85 con el color 15
	defb 0feh,027h,03fh,022h,043h	;b2e0   linea de 39,63 a 34,67
	defb 0fch,00bh	;b2e5   color 11
	defb 0feh,028h,031h,027h,034h	;b2e7   linea de 40,49 a 39,52
	defb 027h,03eh	;b2ec   sigue hasta 39,62
	defb 02bh,041h	;b2ee   sigue hasta 43,65
	defb 031h,041h	;b2f0   sigue hasta 49,65
	defb 036h,040h	;b2f2   sigue hasta 54,64
	defb 039h,03ch	;b2f4   sigue hasta 57,60
	defb 039h,038h	;b2f6   sigue hasta 57,56
	defb 03bh,031h	;b2f8   sigue hasta 59,49
	defb 035h,031h	;b2fa   sigue hasta 53,49
	defb 035h,02dh	;b2fc   sigue hasta 53,45
	defb 033h,029h	;b2fe   sigue hasta 51,41
	defb 032h,02dh	;b300   sigue hasta 50,45
	defb 030h,030h	;b302   sigue hasta 48,48
	defb 028h,031h	;b304   sigue hasta 40,49
	defb 0f9h,032h,037h,00bh	;b306   rellena desde 50,55 con el color 11
	defb 0fch,001h	;b30a   color 1
	defb 0feh,02bh,033h,02ch,032h	;b30c   linea de 43,51 a 44,50
	defb 02fh,032h	;b311   sigue hasta 47,50
	defb 0fah,02ch,032h,02dh,035h	;b313   rectangulo lleno de 44,50 a 45,53
	defb 0feh,035h,033h,036h,032h	;b318   linea de 53,51 a 54,50
	defb 038h,032h	;b31d   sigue hasta 56,50
	defb 0fah,036h,032h,037h,035h	;b31f   rectangulo lleno de 54,50 a 55,53
	defb 0fdh,033h,039h	;b324   punto en 51,57
	defb 0fch,008h	;b327   color 8
	defb 0feh,033h,03ch,030h,03ch	;b329   linea de 51,60 a 48,60
	defb 02fh,03eh	;b32e   sigue hasta 47,62
	defb 032h,03fh	;b330   sigue hasta 50,63
	defb 033h,03ch	;b332   sigue hasta 51,60
	defb 0f9h,030h,03dh,008h	;b334   rellena desde 48,61 con el color 8
	defb 0fch,002h	;b338   color 2
	defb 0feh,068h,029h,071h,02ah	;b33a   linea de 104,41 a 113,42
	defb 082h,02ah	;b33f   sigue hasta 130,42
	defb 082h,026h	;b341   sigue hasta 130,38
	defb 07ah,021h	;b343   sigue hasta 122,33
	defb 06eh,020h	;b345   sigue hasta 110,32
	defb 068h,024h	;b347   sigue hasta 104,36
	defb 068h,029h	;b349   sigue hasta 104,41
	defb 0f9h,078h,027h,002h	;b34b   rellena desde 120,39 con el color 2
	defb 0ffh	;b34f   fin

; En la isla
dibujo_b350:
	defb 0fch,007h	;b350   color 7
	defb 0fah,008h,008h,08fh,077h	;b352   rectangulo lleno de 8,8 a 143,119
	defb 0fch,002h	;b357   color 2
	defb 0feh,008h,048h,027h,051h	;b359   linea de 8,72 a 39,81
	defb 02fh,04bh	;b35e   sigue hasta 47,75
	defb 043h,04ch	;b360   sigue hasta 67,76
	defb 043h,043h	;b362   sigue hasta 67,67
	defb 056h,04ch	;b364   sigue hasta 86,76
	defb 05ah,049h	;b366   sigue hasta 90,73
	defb 05dh,047h	;b368   sigue hasta 93,71
	defb 08fh,04bh	;b36a   sigue hasta 143,75
	defb 08fh,077h	;b36c   sigue hasta 143,119
	defb 008h,077h	;b36e   sigue hasta 8,119
	defb 008h,048h	;b370   sigue hasta 8,72
	defb 0fah,008h,055h,08fh,077h	;b372   rectangulo lleno de 8,85 a 143,119
	defb 0f9h,00ah,052h,002h	;b377   rellena desde 10,82 con el color 2
	defb 0fch,00dh	;b37b   color 13
	defb 0feh,031h,077h,032h,050h	;b37d   linea de 49,119 a 50,80
	defb 03bh,035h	;b382   sigue hasta 59,53
	defb 040h,00fh	;b384   sigue hasta 64,15
	defb 03eh,008h	;b386   sigue hasta 62,8
	defb 055h,008h	;b388   sigue hasta 85,8
	defb 056h,00ah	;b38a   sigue hasta 86,10
	defb 05ch,008h	;b38c   sigue hasta 92,8
	defb 07bh,008h	;b38e   sigue hasta 123,8
	defb 05fh,012h	;b390   sigue hasta 95,18
	defb 055h,018h	;b392   sigue hasta 85,24
	defb 04eh,037h	;b394   sigue hasta 78,55
	defb 04ah,06ch	;b396   sigue hasta 74,108
	defb 04ch,077h	;b398   sigue hasta 76,119
	defb 031h,077h	;b39a   sigue hasta 49,119
	defb 0f9h,046h,032h,00dh	;b39c   rellena desde 70,50 con el color 13
	defb 0fch,00ch	;b3a0   color 12
	defb 0fah,008h,06bh,031h,077h	;b3a2   rectangulo lleno de 8,107 a 49,119
	defb 0feh,008h,068h,00dh,065h	;b3a7   linea de 8,104 a 13,101
	defb 024h,065h	;b3ac   sigue hasta 36,101
	defb 02ch,068h	;b3ae   sigue hasta 44,104
	defb 033h,06bh	;b3b0   sigue hasta 51,107
	defb 038h,072h	;b3b2   sigue hasta 56,114
	defb 03ah,077h	;b3b4   sigue hasta 58,119
	defb 008h,077h	;b3b6   sigue hasta 8,119
	defb 008h,068h	;b3b8   sigue hasta 8,104
	defb 0f9h,014h,067h,00ch	;b3ba   rellena desde 20,103 con el color 12
	defb 0f9h,035h,076h,00ch	;b3be   rellena desde 53,118 con el color 12
	defb 0fch,00bh	;b3c2   color 11
	defb 0feh,008h,050h,00fh,04bh	;b3c4   linea de 8,80 a 15,75
	defb 019h,049h	;b3c9   sigue hasta 25,73
	defb 023h,04bh	;b3cb   sigue hasta 35,75
	defb 027h,04fh	;b3cd   sigue hasta 39,79
	defb 028h,05ch	;b3cf   sigue hasta 40,92
	defb 02ah,05eh	;b3d1   sigue hasta 42,94
	defb 027h,060h	;b3d3   sigue hasta 39,96
	defb 028h,062h	;b3d5   sigue hasta 40,98
	defb 024h,065h	;b3d7   sigue hasta 36,101
	defb 01dh,06ah	;b3d9   sigue hasta 29,106
	defb 010h,069h	;b3db   sigue hasta 16,105
	defb 008h,066h	;b3dd   sigue hasta 8,102
	defb 008h,050h	;b3df   sigue hasta 8,80
	defb 0f9h,014h,050h,00bh	;b3e1   rellena desde 20,80 con el color 11
	defb 0fch,001h	;b3e5   color 1
	defb 0feh,008h,058h,00ch,058h	;b3e7   linea de 8,88 a 12,88
	defb 00ch,05eh	;b3ec   sigue hasta 12,94
	defb 00ah,05dh	;b3ee   sigue hasta 10,93
	defb 008h,05eh	;b3f0   sigue hasta 8,94
	defb 008h,058h	;b3f2   sigue hasta 8,88
	defb 0f9h,00ah,05ah,001h	;b3f4   rellena desde 10,90 con el color 1
	defb 0feh,013h,056h,014h,054h	;b3f8   linea de 19,86 a 20,84
	defb 019h,054h	;b3fd   sigue hasta 25,84
	defb 013h,056h	;b3ff   sigue hasta 19,86
	defb 0feh,01eh,053h,021h,050h	;b401   linea de 30,83 a 33,80
	defb 023h,051h	;b406   sigue hasta 35,81
	defb 01eh,053h	;b408   sigue hasta 30,83
	defb 0feh,016h,059h,018h,058h	;b40a   linea de 22,89 a 24,88
	defb 01ah,059h	;b40f   sigue hasta 26,89
	defb 0feh,020h,057h,021h,055h	;b411   linea de 32,87 a 33,85
	defb 024h,056h	;b416   sigue hasta 36,86
	defb 0feh,01bh,05fh,01bh,061h	;b418   linea de 27,95 a 27,97
	defb 0feh,01eh,05eh,01eh,060h	;b41d   linea de 30,94 a 30,96
	defb 0feh,021h,05dh,022h,05fh	;b422   linea de 33,93 a 34,95
	defb 0feh,023h,05ch,024h,05fh	;b427   linea de 35,92 a 36,95
	defb 0feh,01ch,064h,027h,060h	;b42c   linea de 28,100 a 39,96
	defb 0fch,00eh	;b431   color 14
	defb 0fah,078h,008h,07ah,019h	;b433   rectangulo lleno de 120,8 a 122,25
	defb 0fch,003h	;b438   color 3
	defb 0feh,06ch,039h,06ah,04bh	;b43a   linea de 108,57 a 106,75
	defb 06eh,04fh	;b43f   sigue hasta 110,79
	defb 071h,057h	;b441   sigue hasta 113,87
	defb 087h,057h	;b443   sigue hasta 135,87
	defb 087h,04eh	;b445   sigue hasta 135,78
	defb 08ch,04ch	;b447   sigue hasta 140,76
	defb 08fh,047h	;b449   sigue hasta 143,71
	defb 08fh,03fh	;b44b   sigue hasta 143,63
	defb 089h,032h	;b44d   sigue hasta 137,50
	defb 080h,02eh	;b44f   sigue hasta 128,46
	defb 06fh,02eh	;b451   sigue hasta 111,46
	defb 06fh,034h	;b453   sigue hasta 111,52
	defb 06ch,039h	;b455   sigue hasta 108,57
	defb 0f9h,078h,03ch,003h	;b457   rellena desde 120,60 con el color 3
	defb 0fch,00eh	;b45b   color 14
	defb 0feh,071h,057h,071h,065h	;b45d   linea de 113,87 a 113,101
	defb 074h,077h	;b462   sigue hasta 116,119
	defb 08fh,077h	;b464   sigue hasta 143,119
	defb 08fh,059h	;b466   sigue hasta 143,89
	defb 08dh,057h	;b468   sigue hasta 141,87
	defb 087h,052h	;b46a   sigue hasta 135,82
	defb 071h,057h	;b46c   sigue hasta 113,87
	defb 0f9h,078h,064h,00eh	;b46e   rellena desde 120,100 con el color 14
	defb 0fch,001h	;b472   color 1
	defb 0feh,068h,028h,068h,02dh	;b474   linea de 104,40 a 104,45
	defb 080h,028h	;b479   sigue hasta 128,40
	defb 07fh,01fh	;b47b   sigue hasta 127,31
	defb 07ch,019h	;b47d   sigue hasta 124,25
	defb 076h,019h	;b47f   sigue hasta 118,25
	defb 06ch,01ch	;b481   sigue hasta 108,28
	defb 066h,023h	;b483   sigue hasta 102,35
	defb 068h,028h	;b485   sigue hasta 104,40
	defb 0f9h,06eh,020h,001h	;b487   rellena desde 110,32 con el color 1
	defb 0fch,00bh	;b48b   color 11
	defb 0feh,069h,028h,06fh,034h	;b48d   linea de 105,40 a 111,52
	defb 072h,036h	;b492   sigue hasta 114,54
	defb 078h,036h	;b494   sigue hasta 120,54
	defb 07eh,031h	;b496   sigue hasta 126,49
	defb 07fh,02dh	;b498   sigue hasta 127,45
	defb 080h,025h	;b49a   sigue hasta 128,37
	defb 07eh,024h	;b49c   sigue hasta 126,36
	defb 07ch,027h	;b49e   sigue hasta 124,39
	defb 07ah,023h	;b4a0   sigue hasta 122,35
	defb 07ah,022h	;b4a2   sigue hasta 122,34
	defb 078h,021h	;b4a4   sigue hasta 120,33
	defb 06eh,026h	;b4a6   sigue hasta 110,38
	defb 069h,028h	;b4a8   sigue hasta 105,40
	defb 0f9h,078h,028h,00bh	;b4aa   rellena desde 120,40 con el color 11
	defb 0fch,001h	;b4ae   color 1
	defb 0feh,06ch,02ch,06eh,02ch	;b4b0   linea de 108,44 a 110,44
	defb 06fh,02bh	;b4b5   sigue hasta 111,43
	defb 0feh,074h,029h,077h,029h	;b4b7   linea de 116,41 a 119,41
	defb 078h,028h	;b4bc   sigue hasta 120,40
	defb 0feh,072h,030h,073h,031h	;b4be   linea de 114,48 a 115,49
	defb 074h,030h	;b4c3   sigue hasta 116,48
	defb 0feh,074h,033h,076h,032h	;b4c5   linea de 116,51 a 118,50
	defb 0fch,00eh	;b4ca   color 14
	defb 0feh,06eh,04dh,06eh,052h	;b4cc   linea de 110,77 a 110,82
	defb 087h,04fh	;b4d1   sigue hasta 135,79
	defb 087h,04bh	;b4d3   sigue hasta 135,75
	defb 06eh,04dh	;b4d5   sigue hasta 110,77
	defb 0f9h,078h,04eh,00eh	;b4d7   rellena desde 120,78 con el color 14
	defb 0fch,00bh	;b4db   color 11
	defb 0feh,06fh,077h,06eh,072h	;b4dd   linea de 111,119 a 110,114
	defb 06fh,06dh	;b4e2   sigue hasta 111,109
	defb 06fh,064h	;b4e4   sigue hasta 111,100
	defb 08ch,064h	;b4e6   sigue hasta 140,100
	defb 08fh,069h	;b4e8   sigue hasta 143,105
	defb 08fh,073h	;b4ea   sigue hasta 143,115
	defb 08ch,077h	;b4ec   sigue hasta 140,119
	defb 06fh,077h	;b4ee   sigue hasta 111,119
	defb 0f9h,082h,06eh,00bh	;b4f0   rellena desde 130,110 con el color 11
	defb 0fch,00fh	;b4f4   color 15
	defb 0feh,06fh,06dh,06ch,06bh	;b4f6   linea de 111,109 a 108,107
	defb 06bh,069h	;b4fb   sigue hasta 107,105
	defb 06ah,066h	;b4fd   sigue hasta 106,102
	defb 06bh,062h	;b4ff   sigue hasta 107,98
	defb 06dh,05fh	;b501   sigue hasta 109,95
	defb 072h,05eh	;b503   sigue hasta 114,94
	defb 077h,05fh	;b505   sigue hasta 119,95
	defb 07bh,062h	;b507   sigue hasta 123,98
	defb 07dh,05ch	;b509   sigue hasta 125,92
	defb 084h,059h	;b50b   sigue hasta 132,89
	defb 08bh,05ch	;b50d   sigue hasta 139,92
	defb 08ch,064h	;b50f   sigue hasta 140,100
	defb 088h,068h	;b511   sigue hasta 136,104
	defb 081h,069h	;b513   sigue hasta 129,105
	defb 07ch,067h	;b515   sigue hasta 124,103
	defb 078h,06dh	;b517   sigue hasta 120,109
	defb 073h,06eh	;b519   sigue hasta 115,110
	defb 06fh,06dh	;b51b   sigue hasta 111,109
	defb 0f9h,073h,069h,00fh	;b51d   rellena desde 115,105 con el color 15
	defb 0fch,001h	;b521   color 1
	defb 0feh,070h,064h,077h,067h	;b523   linea de 112,100 a 119,103
	defb 0feh,081h,064h,085h,05eh	;b528   linea de 129,100 a 133,94
	defb 0feh,08ch,069h,088h,074h	;b52d   linea de 140,105 a 136,116
	defb 0feh,089h,06bh,08ch,06ch	;b532   linea de 137,107 a 140,108
	defb 0feh,088h,06eh,08ch,06fh	;b537   linea de 136,110 a 140,111
	defb 0feh,087h,071h,08ah,072h	;b53c   linea de 135,113 a 138,114
	defb 0feh,074h,071h,075h,075h	;b541   linea de 116,113 a 117,117
	defb 0feh,07ah,070h,07bh,074h	;b546   linea de 122,112 a 123,116
	defb 0feh,07fh,06fh,080h,073h	;b54b   linea de 127,111 a 128,115
	defb 0feh,084h,06eh,085h,073h	;b550   linea de 132,110 a 133,115
	defb 0ffh	;b555   fin

; ¡Atatatatá!
dibujo_b556:
	defb 0fch,006h	;b556   color 6
	defb 0fah,008h,008h,08fh,077h	;b558   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00fh	;b55d   color 15
	defb 0feh,031h,077h,037h,06bh	;b55f   linea de 49,119 a 55,107
	defb 037h,064h	;b564   sigue hasta 55,100
	defb 031h,05ch	;b566   sigue hasta 49,92
	defb 030h,054h	;b568   sigue hasta 48,84
	defb 030h,037h	;b56a   sigue hasta 48,55
	defb 043h,036h	;b56c   sigue hasta 67,54
	defb 059h,03ah	;b56e   sigue hasta 89,58
	defb 065h,03bh	;b570   sigue hasta 101,59
	defb 072h,03fh	;b572   sigue hasta 114,63
	defb 076h,043h	;b574   sigue hasta 118,67
	defb 073h,043h	;b576   sigue hasta 115,67
	defb 06ah,041h	;b578   sigue hasta 106,65
	defb 064h,044h	;b57a   sigue hasta 100,68
	defb 058h,057h	;b57c   sigue hasta 88,87
	defb 053h,05bh	;b57e   sigue hasta 83,91
	defb 051h,062h	;b580   sigue hasta 81,98
	defb 052h,067h	;b582   sigue hasta 82,103
	defb 058h,070h	;b584   sigue hasta 88,112
	defb 05bh,077h	;b586   sigue hasta 91,119
	defb 031h,077h	;b588   sigue hasta 49,119
	defb 0f9h,046h,050h,00fh	;b58a   rellena desde 70,80 con el color 15
	defb 0fch,00eh	;b58e   color 14
	defb 0feh,037h,06bh,037h,064h	;b590   linea de 55,107 a 55,100
	defb 031h,05ch	;b595   sigue hasta 49,92
	defb 030h,054h	;b597   sigue hasta 48,84
	defb 030h,052h	;b599   sigue hasta 48,82
	defb 036h,052h	;b59b   sigue hasta 54,82
	defb 039h,05bh	;b59d   sigue hasta 57,91
	defb 040h,05eh	;b59f   sigue hasta 64,94
	defb 04ah,06bh	;b5a1   sigue hasta 74,107
	defb 037h,06bh	;b5a3   sigue hasta 55,107
	defb 0f9h,03ch,063h,00eh	;b5a5   rellena desde 60,99 con el color 14
	defb 0f9h,034h,055h,00eh	;b5a9   rellena desde 52,85 con el color 14
	defb 0fch,004h	;b5ad   color 4
	defb 0feh,031h,077h,037h,06bh	;b5af   linea de 49,119 a 55,107
	defb 042h,066h	;b5b4   sigue hasta 66,102
	defb 04bh,065h	;b5b6   sigue hasta 75,101
	defb 052h,067h	;b5b8   sigue hasta 82,103
	defb 058h,070h	;b5ba   sigue hasta 88,112
	defb 05bh,077h	;b5bc   sigue hasta 91,119
	defb 031h,077h	;b5be   sigue hasta 49,119
	defb 0f9h,046h,06eh,004h	;b5c0   rellena desde 70,110 con el color 4
	defb 0fch,005h	;b5c4   color 5
	defb 0feh,031h,077h,037h,06bh	;b5c6   linea de 49,119 a 55,107
	defb 042h,066h	;b5cb   sigue hasta 66,102
	defb 045h,065h	;b5cd   sigue hasta 69,101
	defb 040h,06bh	;b5cf   sigue hasta 64,107
	defb 03eh,073h	;b5d1   sigue hasta 62,115
	defb 040h,077h	;b5d3   sigue hasta 64,119
	defb 031h,077h	;b5d5   sigue hasta 49,119
	defb 0f9h,039h,073h,005h	;b5d7   rellena desde 57,115 con el color 5
	defb 0f9h,040h,069h,005h	;b5db   rellena desde 64,105 con el color 5
	defb 0fch,001h	;b5df   color 1
	defb 0feh,043h,036h,038h,036h	;b5e1   linea de 67,54 a 56,54
	defb 038h,02eh	;b5e6   sigue hasta 56,46
	defb 03dh,023h	;b5e8   sigue hasta 61,35
	defb 043h,018h	;b5ea   sigue hasta 67,24
	defb 04fh,011h	;b5ec   sigue hasta 79,17
	defb 055h,014h	;b5ee   sigue hasta 85,20
	defb 061h,013h	;b5f0   sigue hasta 97,19
	defb 068h,01bh	;b5f2   sigue hasta 104,27
	defb 068h,031h	;b5f4   sigue hasta 104,49
	defb 063h,039h	;b5f6   sigue hasta 99,57
	defb 059h,03ah	;b5f8   sigue hasta 89,58
	defb 043h,036h	;b5fa   sigue hasta 67,54
	defb 0f9h,050h,01eh,001h	;b5fc   rellena desde 80,30 con el color 1
	defb 0fch,00bh	;b600   color 11
	defb 0feh,043h,033h,040h,031h	;b602   linea de 67,51 a 64,49
	defb 040h,02ch	;b607   sigue hasta 64,44
	defb 043h,02bh	;b609   sigue hasta 67,43
	defb 043h,030h	;b60b   sigue hasta 67,48
	defb 045h,02ch	;b60d   sigue hasta 69,44
	defb 050h,021h	;b60f   sigue hasta 80,33
	defb 052h,028h	;b611   sigue hasta 82,40
	defb 05dh,035h	;b613   sigue hasta 93,53
	defb 056h,03dh	;b615   sigue hasta 86,61
	defb 051h,03fh	;b617   sigue hasta 81,63
	defb 04ah,040h	;b619   sigue hasta 74,64
	defb 043h,036h	;b61b   sigue hasta 67,54
	defb 043h,033h	;b61d   sigue hasta 67,51
	defb 0f9h,050h,032h,00bh	;b61f   rellena desde 80,50 con el color 11
	defb 0feh,012h,045h,012h,03dh	;b623   linea de 18,69 a 18,61
	defb 016h,038h	;b628   sigue hasta 22,56
	defb 017h,033h	;b62a   sigue hasta 23,51
	defb 01ch,030h	;b62c   sigue hasta 28,48
	defb 01ch,02eh	;b62e   sigue hasta 28,46
	defb 020h,02ah	;b630   sigue hasta 32,42
	defb 028h,029h	;b632   sigue hasta 40,41
	defb 02ah,026h	;b634   sigue hasta 42,38
	defb 02dh,024h	;b636   sigue hasta 45,36
	defb 034h,026h	;b638   sigue hasta 52,38
	defb 03ah,030h	;b63a   sigue hasta 58,48
	defb 041h,037h	;b63c   sigue hasta 65,55
	defb 041h,044h	;b63e   sigue hasta 65,68
	defb 036h,052h	;b640   sigue hasta 54,82
	defb 032h,057h	;b642   sigue hasta 50,87
	defb 02fh,055h	;b644   sigue hasta 47,85
	defb 02eh,04fh	;b646   sigue hasta 46,79
	defb 02bh,04fh	;b648   sigue hasta 43,79
	defb 028h,050h	;b64a   sigue hasta 40,80
	defb 025h,052h	;b64c   sigue hasta 37,82
	defb 023h,052h	;b64e   sigue hasta 35,82
	defb 012h,045h	;b650   sigue hasta 18,69
	defb 0f9h,028h,03ch,00bh	;b652   rellena desde 40,60 con el color 11
	defb 0fch,001h	;b656   color 1
	defb 0feh,04ch,02bh,050h,030h	;b658   linea de 76,43 a 80,48
	defb 0feh,054h,031h,059h,031h	;b65d   linea de 84,49 a 89,49
	defb 0feh,04eh,032h,04fh,033h	;b662   linea de 78,50 a 79,51
	defb 0feh,053h,034h,056h,034h	;b667   linea de 83,52 a 86,52
	defb 0feh,052h,037h,051h,038h	;b66c   linea de 82,55 a 81,56
	defb 04fh,038h	;b671   sigue hasta 79,56
	defb 0feh,03ah,030h,03bh,036h	;b673   linea de 58,48 a 59,54
	defb 03bh,03fh	;b678   sigue hasta 59,63
	defb 039h,042h	;b67a   sigue hasta 57,66
	defb 035h,043h	;b67c   sigue hasta 53,67
	defb 031h,03ch	;b67e   sigue hasta 49,60
	defb 02eh,034h	;b680   sigue hasta 46,52
	defb 0feh,035h,043h,031h,048h	;b682   linea de 53,67 a 49,72
	defb 02eh,048h	;b687   sigue hasta 46,72
	defb 024h,03ah	;b689   sigue hasta 36,58
	defb 0feh,02eh,048h,02fh,04bh	;b68b   linea de 46,72 a 47,75
	defb 02bh,04fh	;b690   sigue hasta 43,79
	defb 028h,04fh	;b692   sigue hasta 40,79
	defb 01eh,044h	;b694   sigue hasta 30,68
	defb 0feh,051h,03ch,050h,03bh	;b696   linea de 81,60 a 80,59
	defb 04bh,03ch	;b69b   sigue hasta 75,60
	defb 0fch,003h	;b69d   color 3
	defb 0feh,04bh,041h,04dh,044h	;b69f   linea de 75,65 a 77,68
	defb 050h,04ah	;b6a4   sigue hasta 80,74
	defb 059h,04eh	;b6a6   sigue hasta 89,78
	defb 065h,051h	;b6a8   sigue hasta 101,81
	defb 05eh,049h	;b6aa   sigue hasta 94,73
	defb 056h,049h	;b6ac   sigue hasta 86,73
	defb 051h,044h	;b6ae   sigue hasta 81,68
	defb 04fh,041h	;b6b0   sigue hasta 79,65
	defb 04bh,041h	;b6b2   sigue hasta 75,65
	defb 0f9h,05ah,04ch,003h	;b6b4   rellena desde 90,76 con el color 3
	defb 0fch,00fh	;b6b8   color 15
	defb 0feh,008h,00fh,022h,01eh	;b6ba   linea de 8,15 a 34,30
	defb 0feh,008h,01bh,015h,022h	;b6bf   linea de 8,27 a 21,34
	defb 0feh,008h,06fh,016h,061h	;b6c4   linea de 8,111 a 22,97
	defb 0feh,012h,077h,026h,05eh	;b6c9   linea de 18,119 a 38,94
	defb 0feh,073h,077h,064h,068h	;b6ce   linea de 115,119 a 100,104
	defb 0feh,08eh,077h,06ah,05dh	;b6d3   linea de 142,119 a 106,93
	defb 0feh,08fh,058h,081h,052h	;b6d8   linea de 143,88 a 129,82
	defb 0feh,08fh,051h,08ah,04fh	;b6dd   linea de 143,81 a 138,79
	defb 0feh,08fh,028h,07ah,034h	;b6e2   linea de 143,40 a 122,52
	defb 0feh,08fh,020h,083h,02ah	;b6e7   linea de 143,32 a 131,42
	defb 0feh,079h,008h,073h,012h	;b6ec   linea de 121,8 a 115,18
	defb 0feh,036h,008h,038h,010h	;b6f1   linea de 54,8 a 56,16
	defb 0ffh	;b6f6   fin

; Se acabó la pelea
dibujo_b6f7:
	defb 0fch,007h	;b6f7   color 7
	defb 0fah,008h,008h,08fh,077h	;b6f9   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00ah	;b6fe   color 10
	defb 0fah,008h,063h,08fh,077h	;b700   rectangulo lleno de 8,99 a 143,119
	defb 0fch,006h	;b705   color 6
	defb 0feh,07bh,008h,064h,03eh	;b707   linea de 123,8 a 100,62
	defb 046h,077h	;b70c   sigue hasta 70,119
	defb 088h,077h	;b70e   sigue hasta 136,119
	defb 07fh,06dh	;b710   sigue hasta 127,109
	defb 07bh,05ah	;b712   sigue hasta 123,90
	defb 085h,023h	;b714   sigue hasta 133,35
	defb 08fh,008h	;b716   sigue hasta 143,8
	defb 07bh,008h	;b718   sigue hasta 123,8
	defb 0f9h,082h,00ah,006h	;b71a   rellena desde 130,10 con el color 6
	defb 0fch,003h	;b71e   color 3
	defb 0feh,008h,04dh,008h,063h	;b720   linea de 8,77 a 8,99
	defb 01eh,063h	;b725   sigue hasta 30,99
	defb 01eh,056h	;b727   sigue hasta 30,86
	defb 01dh,050h	;b729   sigue hasta 29,80
	defb 019h,050h	;b72b   sigue hasta 25,80
	defb 018h,053h	;b72d   sigue hasta 24,83
	defb 011h,04fh	;b72f   sigue hasta 17,79
	defb 008h,04dh	;b731   sigue hasta 8,77
	defb 0f9h,00ah,055h,003h	;b733   rellena desde 10,85 con el color 3
	defb 0fch,00fh	;b737   color 15
	defb 0feh,008h,055h,008h,063h	;b739   linea de 8,85 a 8,99
	defb 02fh,063h	;b73e   sigue hasta 47,99
	defb 02fh,059h	;b740   sigue hasta 47,89
	defb 021h,059h	;b742   sigue hasta 33,89
	defb 019h,052h	;b744   sigue hasta 25,82
	defb 00bh,053h	;b746   sigue hasta 11,83
	defb 008h,055h	;b748   sigue hasta 8,85
	defb 0f9h,014h,05ah,00fh	;b74a   rellena desde 20,90 con el color 15
	defb 0fch,00bh	;b74e   color 11
	defb 0feh,00bh,053h,00ah,05dh	;b750   linea de 11,83 a 10,93
	defb 00bh,061h	;b755   sigue hasta 11,97
	defb 00eh,063h	;b757   sigue hasta 14,99
	defb 014h,063h	;b759   sigue hasta 20,99
	defb 017h,061h	;b75b   sigue hasta 23,97
	defb 018h,05bh	;b75d   sigue hasta 24,91
	defb 016h,051h	;b75f   sigue hasta 22,81
	defb 011h,04fh	;b761   sigue hasta 17,79
	defb 00dh,050h	;b763   sigue hasta 13,80
	defb 00bh,053h	;b765   sigue hasta 11,83
	defb 0f9h,014h,05ah,00bh	;b767   rellena desde 20,90 con el color 11
	defb 0fch,001h	;b76b   color 1
	defb 0feh,010h,05eh,016h,05ah	;b76d   linea de 16,94 a 22,90
	defb 0feh,010h,05ah,016h,05eh	;b772   linea de 16,90 a 22,94
	defb 0feh,010h,055h,015h,055h	;b777   linea de 16,85 a 21,85
	defb 0fch,005h	;b77c   color 5
	defb 0feh,02ch,063h,02fh,036h	;b77e   linea de 44,99 a 47,54
	defb 03ch,02eh	;b783   sigue hasta 60,46
	defb 043h,02eh	;b785   sigue hasta 67,46
	defb 048h,033h	;b787   sigue hasta 72,51
	defb 048h,06eh	;b789   sigue hasta 72,110
	defb 041h,06eh	;b78b   sigue hasta 65,110
	defb 033h,06ch	;b78d   sigue hasta 51,108
	defb 033h,067h	;b78f   sigue hasta 51,103
	defb 02ch,063h	;b791   sigue hasta 44,99
	defb 0f9h,03ch,05ah,005h	;b793   rellena desde 60,90 con el color 5
	defb 0fch,005h	;b797   color 5
	defb 0fah,041h,05dh,063h,077h	;b799   rectangulo lleno de 65,93 a 99,119
	defb 0fch,00bh	;b79e   color 11
	defb 0feh,06ah,055h,06ah,060h	;b7a0   linea de 106,85 a 106,96
	defb 06dh,06fh	;b7a5   sigue hasta 109,111
	defb 06dh,072h	;b7a7   sigue hasta 109,114
	defb 06ch,077h	;b7a9   sigue hasta 108,119
	defb 074h,077h	;b7ab   sigue hasta 116,119
	defb 073h,071h	;b7ad   sigue hasta 115,113
	defb 073h,05eh	;b7af   sigue hasta 115,94
	defb 072h,055h	;b7b1   sigue hasta 114,85
	defb 06ah,055h	;b7b3   sigue hasta 106,85
	defb 0f9h,06eh,05fh,00bh	;b7b5   rellena desde 110,95 con el color 11
	defb 0fch,00fh	;b7b9   color 15
	defb 0feh,041h,05dh,03dh,05dh	;b7bb   linea de 65,93 a 61,93
	defb 037h,059h	;b7c0   sigue hasta 55,89
	defb 036h,050h	;b7c2   sigue hasta 54,80
	defb 036h,046h	;b7c4   sigue hasta 54,70
	defb 038h,03bh	;b7c6   sigue hasta 56,59
	defb 03ah,038h	;b7c8   sigue hasta 58,56
	defb 040h,034h	;b7ca   sigue hasta 64,52
	defb 049h,033h	;b7cc   sigue hasta 73,51
	defb 04ah,02fh	;b7ce   sigue hasta 74,47
	defb 057h,02fh	;b7d0   sigue hasta 87,47
	defb 05ah,033h	;b7d2   sigue hasta 90,51
	defb 05eh,033h	;b7d4   sigue hasta 94,51
	defb 067h,036h	;b7d6   sigue hasta 103,54
	defb 070h,04dh	;b7d8   sigue hasta 112,77
	defb 074h,053h	;b7da   sigue hasta 116,83
	defb 06ah,05ah	;b7dc   sigue hasta 106,90
	defb 066h,053h	;b7de   sigue hasta 102,83
	defb 063h,04ah	;b7e0   sigue hasta 99,74
	defb 063h,05dh	;b7e2   sigue hasta 99,93
	defb 041h,05dh	;b7e4   sigue hasta 65,93
	defb 0fah,041h,03ch,063h,05dh	;b7e6   rectangulo lleno de 65,60 a 99,93
	defb 0f9h,069h,046h,00fh	;b7eb   rellena desde 105,70 con el color 15
	defb 0fch,008h	;b7ef   color 8
	defb 0feh,04fh,034h,04fh,040h	;b7f1   linea de 79,52 a 79,64
	defb 04dh,059h	;b7f6   sigue hasta 77,89
	defb 051h,05dh	;b7f8   sigue hasta 81,93
	defb 055h,059h	;b7fa   sigue hasta 85,89
	defb 053h,040h	;b7fc   sigue hasta 83,64
	defb 053h,034h	;b7fe   sigue hasta 83,52
	defb 04fh,034h	;b800   sigue hasta 79,52
	defb 0f9h,050h,055h,008h	;b802   rellena desde 80,85 con el color 8
	defb 0fch,001h	;b806   color 1
	defb 0feh,041h,020h,048h,02dh	;b808   linea de 65,32 a 72,45
	defb 059h,030h	;b80d   sigue hasta 89,48
	defb 05fh,030h	;b80f   sigue hasta 95,48
	defb 060h,026h	;b811   sigue hasta 96,38
	defb 062h,01bh	;b813   sigue hasta 98,27
	defb 05dh,012h	;b815   sigue hasta 93,18
	defb 054h,010h	;b817   sigue hasta 84,16
	defb 04fh,013h	;b819   sigue hasta 79,19
	defb 047h,013h	;b81b   sigue hasta 71,19
	defb 041h,020h	;b81d   sigue hasta 65,32
	defb 0f9h,050h,01eh,001h	;b81f   rellena desde 80,30 con el color 1
	defb 0fch,00bh	;b823   color 11
	defb 0feh,048h,026h,048h,02dh	;b825   linea de 72,38 a 72,45
	defb 04ah,02fh	;b82a   sigue hasta 74,47
	defb 051h,033h	;b82c   sigue hasta 81,51
	defb 057h,030h	;b82e   sigue hasta 87,48
	defb 059h,02eh	;b830   sigue hasta 89,46
	defb 05ah,027h	;b832   sigue hasta 90,39
	defb 051h,023h	;b834   sigue hasta 81,35
	defb 04ch,01ch	;b836   sigue hasta 76,28
	defb 048h,026h	;b838   sigue hasta 72,38
	defb 0f9h,050h,028h,00bh	;b83a   rellena desde 80,40 con el color 11
	defb 0fch,001h	;b83e   color 1
	defb 0feh,04ah,023h,04bh,022h	;b840   linea de 74,35 a 75,34
	defb 04eh,022h	;b845   sigue hasta 78,34
	defb 0fbh,04dh,025h,04eh,026h	;b847   rectangulo de 77,37 a 78,38
	defb 0fdh,051h,02ah	;b84c   punto en 81,42
	defb 0feh,04fh,02dh,054h,02dh	;b84f   linea de 79,45 a 84,45
	defb 0fch,00bh	;b854   color 11
	defb 0feh,03ah,057h,03bh,04ch	;b856   linea de 58,87 a 59,76
	defb 03dh,03eh	;b85b   sigue hasta 61,62
	defb 03ah,038h	;b85d   sigue hasta 58,56
	defb 040h,034h	;b85f   sigue hasta 64,52
	defb 03fh,031h	;b861   sigue hasta 63,49
	defb 042h,030h	;b863   sigue hasta 66,48
	defb 046h,034h	;b865   sigue hasta 70,52
	defb 043h,03dh	;b867   sigue hasta 67,61
	defb 044h,04fh	;b869   sigue hasta 68,79
	defb 043h,054h	;b86b   sigue hasta 67,84
	defb 03dh,059h	;b86d   sigue hasta 61,89
	defb 03ah,057h	;b86f   sigue hasta 58,87
	defb 0f9h,03fh,04fh,00bh	;b871   rellena desde 63,79 con el color 11
	defb 0fch,00fh	;b875   color 15
	defb 0feh,048h,037h,05ah,037h	;b877   linea de 72,55 a 90,55
	defb 0fch,004h	;b87c   color 4
	defb 0feh,052h,06bh,052h,077h	;b87e   linea de 82,107 a 82,119
	defb 0ffh	;b883   fin

; Makiko, Tetsuji y Shun
dibujo_b884:
	defb 0fch,007h	;b884   color 7
	defb 0fah,008h,008h,08fh,077h	;b886   rectangulo lleno de 8,8 a 143,119
	defb 0fch,003h	;b88b   color 3
	defb 0feh,008h,034h,019h,034h	;b88d   linea de 8,52 a 25,52
	defb 027h,03bh	;b892   sigue hasta 39,59
	defb 041h,03bh	;b894   sigue hasta 65,59
	defb 05ah,030h	;b896   sigue hasta 90,48
	defb 080h,030h	;b898   sigue hasta 128,48
	defb 080h,02fh	;b89a   sigue hasta 128,47
	defb 08fh,02fh	;b89c   sigue hasta 143,47
	defb 08fh,077h	;b89e   sigue hasta 143,119
	defb 008h,077h	;b8a0   sigue hasta 8,119
	defb 008h,034h	;b8a2   sigue hasta 8,52
	defb 0fah,008h,041h,08fh,077h	;b8a4   rectangulo lleno de 8,65 a 143,119
	defb 0f9h,019h,03bh,003h	;b8a9   rellena desde 25,59 con el color 3
	defb 0fch,004h	;b8ad   color 4
	defb 0feh,008h,034h,010h,034h	;b8af   linea de 8,52 a 16,52
	defb 013h,03ch	;b8b4   sigue hasta 19,60
	defb 013h,048h	;b8b6   sigue hasta 19,72
	defb 010h,057h	;b8b8   sigue hasta 16,87
	defb 010h,05fh	;b8ba   sigue hasta 16,95
	defb 011h,060h	;b8bc   sigue hasta 17,96
	defb 00fh,077h	;b8be   sigue hasta 15,119
	defb 008h,077h	;b8c0   sigue hasta 8,119
	defb 008h,034h	;b8c2   sigue hasta 8,52
	defb 0f9h,00fh,03ch,004h	;b8c4   rellena desde 15,60 con el color 4
	defb 0fch,001h	;b8c8   color 1
	defb 0fah,008h,057h,010h,05eh	;b8ca   rectangulo lleno de 8,87 a 16,94
	defb 0feh,008h,037h,010h,034h	;b8cf   linea de 8,55 a 16,52
	defb 010h,031h	;b8d4   sigue hasta 16,49
	defb 012h,02ah	;b8d6   sigue hasta 18,42
	defb 012h,021h	;b8d8   sigue hasta 18,33
	defb 014h,017h	;b8da   sigue hasta 20,23
	defb 008h,017h	;b8dc   sigue hasta 8,23
	defb 008h,037h	;b8de   sigue hasta 8,55
	defb 0f9h,00ah,028h,001h	;b8e0   rellena desde 10,40 con el color 1
	defb 0fch,00bh	;b8e4   color 11
	defb 0feh,008h,02eh,00ah,025h	;b8e6   linea de 8,46 a 10,37
	defb 00dh,026h	;b8eb   sigue hasta 13,38
	defb 00ch,02bh	;b8ed   sigue hasta 12,43
	defb 00ah,02bh	;b8ef   sigue hasta 10,43
	defb 00ch,031h	;b8f1   sigue hasta 12,49
	defb 010h,031h	;b8f3   sigue hasta 16,49
	defb 010h,034h	;b8f5   sigue hasta 16,52
	defb 008h,034h	;b8f7   sigue hasta 8,52
	defb 008h,02eh	;b8f9   sigue hasta 8,46
	defb 0f9h,00ah,033h,00bh	;b8fb   rellena desde 10,51 con el color 11
	defb 0f9h,00bh,028h,00bh	;b8ff   rellena desde 11,40 con el color 11
	defb 0fch,008h	;b903   color 8
	defb 0feh,029h,077h,029h,06dh	;b905   linea de 41,119 a 41,109
	defb 02ah,067h	;b90a   sigue hasta 42,103
	defb 026h,056h	;b90c   sigue hasta 38,86
	defb 026h,04fh	;b90e   sigue hasta 38,79
	defb 029h,046h	;b910   sigue hasta 41,70
	defb 035h,046h	;b912   sigue hasta 53,70
	defb 03ah,04bh	;b914   sigue hasta 58,75
	defb 03bh,048h	;b916   sigue hasta 59,72
	defb 040h,04ah	;b918   sigue hasta 64,74
	defb 040h,059h	;b91a   sigue hasta 64,89
	defb 03ch,060h	;b91c   sigue hasta 60,96
	defb 03ch,065h	;b91e   sigue hasta 60,101
	defb 03dh,068h	;b920   sigue hasta 61,104
	defb 03dh,077h	;b922   sigue hasta 61,119
	defb 029h,077h	;b924   sigue hasta 41,119
	defb 0f9h,032h,05ah,008h	;b926   rellena desde 50,90 con el color 8
	defb 0fch,00fh	;b92a   color 15
	defb 0feh,028h,041h,028h,046h	;b92c   linea de 40,65 a 40,70
	defb 036h,047h	;b931   sigue hasta 54,71
	defb 037h,044h	;b933   sigue hasta 55,68
	defb 036h,041h	;b935   sigue hasta 54,65
	defb 028h,041h	;b937   sigue hasta 40,65
	defb 0f9h,032h,044h,00fh	;b939   rellena desde 50,68 con el color 15
	defb 0fch,001h	;b93d   color 1
	defb 0feh,028h,046h,023h,03eh	;b93f   linea de 40,70 a 35,62
	defb 020h,035h	;b944   sigue hasta 32,53
	defb 020h,02eh	;b946   sigue hasta 32,46
	defb 022h,027h	;b948   sigue hasta 34,39
	defb 029h,021h	;b94a   sigue hasta 41,33
	defb 032h,01fh	;b94c   sigue hasta 50,31
	defb 03ah,022h	;b94e   sigue hasta 58,34
	defb 03fh,028h	;b950   sigue hasta 63,40
	defb 03fh,02eh	;b952   sigue hasta 63,46
	defb 03dh,031h	;b954   sigue hasta 61,49
	defb 035h,031h	;b956   sigue hasta 53,49
	defb 035h,035h	;b958   sigue hasta 53,53
	defb 02fh,03ah	;b95a   sigue hasta 47,58
	defb 02fh,040h	;b95c   sigue hasta 47,64
	defb 02dh,045h	;b95e   sigue hasta 45,69
	defb 028h,046h	;b960   sigue hasta 40,70
	defb 0f9h,028h,032h,001h	;b962   rellena desde 40,50 con el color 1
	defb 0fch,00bh	;b966   color 11
	defb 0feh,02fh,034h,035h,032h	;b968   linea de 47,52 a 53,50
	defb 03ah,032h	;b96d   sigue hasta 58,50
	defb 039h,035h	;b96f   sigue hasta 57,53
	defb 039h,036h	;b971   sigue hasta 57,54
	defb 03bh,038h	;b973   sigue hasta 59,56
	defb 03ah,03dh	;b975   sigue hasta 58,61
	defb 036h,041h	;b977   sigue hasta 54,65
	defb 02fh,040h	;b979   sigue hasta 47,64
	defb 02fh,034h	;b97b   sigue hasta 47,52
	defb 0f9h,034h,03bh,00bh	;b97d   rellena desde 52,59 con el color 11
	defb 0feh,03bh,049h,03bh,041h	;b981   linea de 59,73 a 59,65
	defb 03dh,03dh	;b986   sigue hasta 61,61
	defb 040h,040h	;b988   sigue hasta 64,64
	defb 040h,046h	;b98a   sigue hasta 64,70
	defb 03fh,04ah	;b98c   sigue hasta 63,74
	defb 03bh,049h	;b98e   sigue hasta 59,73
	defb 0f9h,03eh,041h,00bh	;b990   rellena desde 62,65 con el color 11
	defb 0fch,00ah	;b994   color 10
	defb 0feh,029h,077h,029h,06dh	;b996   linea de 41,119 a 41,109
	defb 02ah,067h	;b99b   sigue hasta 42,103
	defb 037h,067h	;b99d   sigue hasta 55,103
	defb 03ch,065h	;b99f   sigue hasta 60,101
	defb 03dh,068h	;b9a1   sigue hasta 61,104
	defb 03dh,06eh	;b9a3   sigue hasta 61,110
	defb 03dh,077h	;b9a5   sigue hasta 61,119
	defb 029h,077h	;b9a7   sigue hasta 41,119
	defb 0f9h,032h,06eh,00ah	;b9a9   rellena desde 50,110 con el color 10
	defb 0fch,006h	;b9ad   color 6
	defb 0feh,034h,051h,036h,058h	;b9af   linea de 52,81 a 54,88
	defb 03ah,04bh	;b9b4   sigue hasta 58,75
	defb 0fch,005h	;b9b6   color 5
	defb 0feh,075h,077h,075h,066h	;b9b8   linea de 117,119 a 117,102
	defb 06eh,065h	;b9bd   sigue hasta 110,101
	defb 06eh,041h	;b9bf   sigue hasta 110,65
	defb 071h,036h	;b9c1   sigue hasta 113,54
	defb 077h,032h	;b9c3   sigue hasta 119,50
	defb 07eh,032h	;b9c5   sigue hasta 126,50
	defb 08fh,032h	;b9c7   sigue hasta 143,50
	defb 08fh,077h	;b9c9   sigue hasta 143,119
	defb 075h,077h	;b9cb   sigue hasta 117,119
	defb 0f9h,082h,046h,005h	;b9cd   rellena desde 130,70 con el color 5
	defb 0fch,001h	;b9d1   color 1
	defb 0feh,08fh,016h,08ah,013h	;b9d3   linea de 143,22 a 138,19
	defb 081h,012h	;b9d8   sigue hasta 129,18
	defb 07ch,015h	;b9da   sigue hasta 124,21
	defb 077h,016h	;b9dc   sigue hasta 119,22
	defb 073h,01dh	;b9de   sigue hasta 115,29
	defb 074h,021h	;b9e0   sigue hasta 116,33
	defb 077h,024h	;b9e2   sigue hasta 119,36
	defb 080h,024h	;b9e4   sigue hasta 128,36
	defb 080h,031h	;b9e6   sigue hasta 128,49
	defb 088h,031h	;b9e8   sigue hasta 136,49
	defb 08fh,031h	;b9ea   sigue hasta 143,49
	defb 08fh,016h	;b9ec   sigue hasta 143,22
	defb 0f9h,082h,01eh,001h	;b9ee   rellena desde 130,30 con el color 1
	defb 0fch,00fh	;b9f2   color 15
	defb 0feh,07eh,033h,07ch,03dh	;b9f4   linea de 126,51 a 124,61
	defb 07eh,047h	;b9f9   sigue hasta 126,71
	defb 087h,039h	;b9fb   sigue hasta 135,57
	defb 089h,032h	;b9fd   sigue hasta 137,50
	defb 07eh,033h	;b9ff   sigue hasta 126,51
	defb 0f9h,07fh,03ch,00fh	;ba01   rellena desde 127,60 con el color 15
	defb 0fch,00bh	;ba05   color 11
	defb 0feh,078h,024h,078h,02eh	;ba07   linea de 120,36 a 120,46
	defb 07bh,030h	;ba0c   sigue hasta 123,48
	defb 080h,032h	;ba0e   sigue hasta 128,50
	defb 080h,032h	;ba10   sigue hasta 128,50
	defb 088h,031h	;ba12   sigue hasta 136,49
	defb 088h,02dh	;ba14   sigue hasta 136,45
	defb 08ah,02dh	;ba16   sigue hasta 138,45
	defb 08ch,02ah	;ba18   sigue hasta 140,42
	defb 08ah,027h	;ba1a   sigue hasta 138,39
	defb 088h,028h	;ba1c   sigue hasta 136,40
	defb 088h,025h	;ba1e   sigue hasta 136,37
	defb 07eh,020h	;ba20   sigue hasta 126,32
	defb 07dh,01dh	;ba22   sigue hasta 125,29
	defb 078h,024h	;ba24   sigue hasta 120,36
	defb 0f9h,082h,028h,00bh	;ba26   rellena desde 130,40 con el color 11
	defb 0fch,001h	;ba2a   color 1
	defb 0feh,035h,035h,036h,034h	;ba2c   linea de 53,53 a 54,52
	defb 037h,034h	;ba31   sigue hasta 55,52
	defb 037h,037h	;ba33   sigue hasta 55,55
	defb 0feh,079h,025h,07ch,025h	;ba35   linea de 121,37 a 124,37
	defb 0feh,081h,025h,085h,025h	;ba3a   linea de 129,37 a 133,37
	defb 0fdh,07bh,027h	;ba3f   punto en 123,39
	defb 0fdh,083h,027h	;ba42   punto en 131,39
	defb 0fdh,07eh,02ch	;ba45   punto en 126,44
	defb 0feh,07eh,02eh,081h,02eh	;ba48   linea de 126,46 a 129,46
	defb 0fbh,07dh,050h,07eh,051h	;ba4d   rectangulo de 125,80 a 126,81
	defb 0fbh,07dh,05ch,07eh,05dh	;ba52   rectangulo de 125,92 a 126,93
	defb 0fch,002h	;ba57   color 2
	defb 0feh,04ah,077h,04ah,06dh	;ba59   linea de 74,119 a 74,109
	defb 047h,062h	;ba5e   sigue hasta 71,98
	defb 047h,049h	;ba60   sigue hasta 71,73
	defb 04ch,042h	;ba62   sigue hasta 76,66
	defb 057h,03fh	;ba64   sigue hasta 87,63
	defb 065h,03fh	;ba66   sigue hasta 101,63
	defb 073h,044h	;ba68   sigue hasta 115,68
	defb 075h,053h	;ba6a   sigue hasta 117,83
	defb 06fh,05dh	;ba6c   sigue hasta 111,93
	defb 06fh,077h	;ba6e   sigue hasta 111,119
	defb 04ah,077h	;ba70   sigue hasta 74,119
	defb 0f9h,05ah,05ah,002h	;ba72   rellena desde 90,90 con el color 2
	defb 0fch,00fh	;ba76   color 15
	defb 0feh,057h,041h,055h,047h	;ba78   linea de 87,65 a 85,71
	defb 059h,044h	;ba7d   sigue hasta 89,68
	defb 05eh,048h	;ba7f   sigue hasta 94,72
	defb 065h,03eh	;ba81   sigue hasta 101,62
	defb 059h,042h	;ba83   sigue hasta 89,66
	defb 057h,041h	;ba85   sigue hasta 87,65
	defb 0f9h,057h,043h,00fh	;ba87   rellena desde 87,67 con el color 15
	defb 0fch,00eh	;ba8b   color 14
	defb 0fah,04ah,06eh,06fh,077h	;ba8d   rectangulo lleno de 74,110 a 111,119
	defb 0fch,001h	;ba92   color 1
	defb 0feh,04eh,021h,050h,028h	;ba94   linea de 78,33 a 80,40
	defb 050h,033h	;ba99   sigue hasta 80,51
	defb 058h,033h	;ba9b   sigue hasta 88,51
	defb 058h,03ah	;ba9d   sigue hasta 88,58
	defb 067h,03ah	;ba9f   sigue hasta 103,58
	defb 069h,02fh	;baa1   sigue hasta 105,47
	defb 069h,026h	;baa3   sigue hasta 105,38
	defb 067h,020h	;baa5   sigue hasta 103,32
	defb 062h,01eh	;baa7   sigue hasta 98,30
	defb 054h,01eh	;baa9   sigue hasta 84,30
	defb 04eh,021h	;baab   sigue hasta 78,33
	defb 0f9h,05ah,023h,001h	;baad   rellena desde 90,35 con el color 1
	defb 0fch,00bh	;bab1   color 11
	defb 0feh,050h,028h,050h,033h	;bab3   linea de 80,40 a 80,51
	defb 053h,03bh	;bab8   sigue hasta 83,59
	defb 055h,03bh	;baba   sigue hasta 85,59
	defb 057h,03dh	;babc   sigue hasta 87,61
	defb 057h,03fh	;babe   sigue hasta 87,63
	defb 059h,043h	;bac0   sigue hasta 89,67
	defb 065h,03eh	;bac2   sigue hasta 101,62
	defb 064h,035h	;bac4   sigue hasta 100,53
	defb 067h,032h	;bac6   sigue hasta 103,50
	defb 067h,02eh	;bac8   sigue hasta 103,46
	defb 065h,02ch	;baca   sigue hasta 101,44
	defb 064h,02eh	;bacc   sigue hasta 100,46
	defb 063h,025h	;bace   sigue hasta 99,37
	defb 052h,025h	;bad0   sigue hasta 82,37
	defb 050h,028h	;bad2   sigue hasta 80,40
	defb 0f9h,052h,032h,00bh	;bad4   rellena desde 82,50 con el color 11
	defb 0feh,04ch,063h,04bh,066h	;bad8   linea de 76,99 a 75,102
	defb 04bh,06ch	;badd   sigue hasta 75,108
	defb 04ch,06dh	;badf   sigue hasta 76,109
	defb 051h,06dh	;bae1   sigue hasta 81,109
	defb 053h,06bh	;bae3   sigue hasta 83,107
	defb 053h,067h	;bae5   sigue hasta 83,103
	defb 051h,065h	;bae7   sigue hasta 81,101
	defb 04fh,063h	;bae9   sigue hasta 79,99
	defb 04ch,063h	;baeb   sigue hasta 76,99
	defb 0f9h,052h,067h,00bh	;baed   rellena desde 82,103 con el color 11
	defb 0feh,058h,063h,057h,067h	;baf1   linea de 88,99 a 87,103
	defb 056h,068h	;baf6   sigue hasta 86,104
	defb 057h,06dh	;baf8   sigue hasta 87,109
	defb 05ch,06dh	;bafa   sigue hasta 92,109
	defb 05fh,06ah	;bafc   sigue hasta 95,106
	defb 05fh,065h	;bafe   sigue hasta 95,101
	defb 05dh,063h	;bb00   sigue hasta 93,99
	defb 058h,063h	;bb02   sigue hasta 88,99
	defb 0f9h,05ah,069h,00bh	;bb04   rellena desde 90,105 con el color 11
	defb 0fch,001h	;bb08   color 1
	defb 0feh,052h,02bh,056h,02bh	;bb0a   linea de 82,43 a 86,43
	defb 0feh,05ch,02bh,061h,02bh	;bb0f   linea de 92,43 a 97,43
	defb 0feh,052h,02dh,056h,02dh	;bb14   linea de 82,45 a 86,45
	defb 0fah,053h,02dh,054h,02eh	;bb19   rectangulo lleno de 83,45 a 84,46
	defb 0feh,05ch,02dh,061h,02dh	;bb1e   linea de 92,45 a 97,45
	defb 0fah,05dh,02dh,05fh,02eh	;bb23   rectangulo lleno de 93,45 a 95,46
	defb 0feh,058h,036h,05ch,036h	;bb28   linea de 88,54 a 92,54
	defb 0fch,00ch	;bb2d   color 12
	defb 0feh,05ch,062h,066h,057h	;bb2f   linea de 92,98 a 102,87
	defb 068h,04bh	;bb34   sigue hasta 104,75
	defb 0feh,06fh,05eh,064h,06dh	;bb36   linea de 111,94 a 100,109
	defb 05dh,06dh	;bb3b   sigue hasta 93,109
	defb 0fch,00fh	;bb3d   color 15
	defb 0feh,079h,034h,077h,039h	;bb3f   linea de 121,52 a 119,57
	defb 079h,03ah	;bb44   sigue hasta 121,58
	defb 077h,03dh	;bb46   sigue hasta 119,61
	defb 07bh,046h	;bb48   sigue hasta 123,70
	defb 0feh,08dh,033h,08eh,039h	;bb4a   linea de 141,51 a 142,57
	defb 08ah,03ah	;bb4f   sigue hasta 138,58
	defb 08ch,03dh	;bb51   sigue hasta 140,61
	defb 082h,046h	;bb53   sigue hasta 130,70
	defb 0ffh	;bb55   fin

; La despedida
dibujo_bb56:
	defb 0fch,007h	;bb56   color 7
	defb 0fah,008h,008h,08fh,077h	;bb58   rectangulo lleno de 8,8 a 143,119
	defb 0fch,00fh	;bb5d   color 15
	defb 0feh,008h,041h,041h,041h	;bb5f   linea de 8,65 a 65,65
	defb 04ch,03ah	;bb64   sigue hasta 76,58
	defb 04dh,036h	;bb66   sigue hasta 77,54
	defb 053h,036h	;bb68   sigue hasta 83,54
	defb 05ch,036h	;bb6a   sigue hasta 92,54
	defb 062h,036h	;bb6c   sigue hasta 98,54
	defb 06ah,038h	;bb6e   sigue hasta 106,56
	defb 073h,041h	;bb70   sigue hasta 115,65
	defb 079h,044h	;bb72   sigue hasta 121,68
	defb 07eh,046h	;bb74   sigue hasta 126,70
	defb 084h,04ah	;bb76   sigue hasta 132,74
	defb 086h,050h	;bb78   sigue hasta 134,80
	defb 086h,055h	;bb7a   sigue hasta 134,85
	defb 083h,059h	;bb7c   sigue hasta 131,89
	defb 008h,059h	;bb7e   sigue hasta 8,89
	defb 008h,041h	;bb80   sigue hasta 8,65
	defb 0fah,008h,041h,069h,059h	;bb82   rectangulo lleno de 8,65 a 105,89
	defb 0f9h,07dh,050h,00fh	;bb87   rellena desde 125,80 con el color 15
	defb 0fch,008h	;bb8b   color 8
	defb 0fah,008h,051h,083h,055h	;bb8d   rectangulo lleno de 8,81 a 131,85
	defb 0fch,005h	;bb92   color 5
	defb 0fah,05fh,03eh,062h,040h	;bb94   rectangulo lleno de 95,62 a 98,64
	defb 0fah,064h,03eh,067h,040h	;bb99   rectangulo lleno de 100,62 a 103,64
	defb 0fah,069h,03eh,06dh,040h	;bb9e   rectangulo lleno de 105,62 a 109,64
	defb 0feh,06dh,03eh,06eh,040h	;bba3   linea de 109,62 a 110,64
	defb 0fch,00eh	;bba8   color 14
	defb 0fah,008h,05ah,08fh,077h	;bbaa   rectangulo lleno de 8,90 a 143,119
	defb 0fah,028h,008h,037h,077h	;bbaf   rectangulo lleno de 40,8 a 55,119
	defb 0fch,001h	;bbb4   color 1
	defb 0feh,016h,046h,013h,044h	;bbb6   linea de 22,70 a 19,68
	defb 011h,040h	;bbbb   sigue hasta 17,64
	defb 010h,03bh	;bbbd   sigue hasta 16,59
	defb 010h,02eh	;bbbf   sigue hasta 16,46
	defb 015h,029h	;bbc1   sigue hasta 21,41
	defb 019h,029h	;bbc3   sigue hasta 25,41
	defb 01fh,027h	;bbc5   sigue hasta 31,39
	defb 022h,027h	;bbc7   sigue hasta 34,39
	defb 029h,02ch	;bbc9   sigue hasta 41,44
	defb 02bh,033h	;bbcb   sigue hasta 43,51
	defb 029h,037h	;bbcd   sigue hasta 41,55
	defb 027h,046h	;bbcf   sigue hasta 39,70
	defb 016h,046h	;bbd1   sigue hasta 22,70
	defb 0f9h,01eh,032h,001h	;bbd3   rellena desde 30,50 con el color 1
	defb 0fch,008h	;bbd7   color 8
	defb 0feh,010h,077h,010h,066h	;bbd9   linea de 16,119 a 16,102
	defb 00ch,066h	;bbde   sigue hasta 12,102
	defb 00ah,063h	;bbe0   sigue hasta 10,99
	defb 00ah,05fh	;bbe2   sigue hasta 10,95
	defb 00eh,04ch	;bbe4   sigue hasta 14,76
	defb 011h,049h	;bbe6   sigue hasta 17,73
	defb 01ah,046h	;bbe8   sigue hasta 26,70
	defb 022h,046h	;bbea   sigue hasta 34,70
	defb 028h,046h	;bbec   sigue hasta 40,70
	defb 02ah,047h	;bbee   sigue hasta 42,71
	defb 02ch,04ah	;bbf0   sigue hasta 44,74
	defb 02fh,051h	;bbf2   sigue hasta 47,81
	defb 02fh,06eh	;bbf4   sigue hasta 47,110
	defb 02dh,06eh	;bbf6   sigue hasta 45,110
	defb 02dh,076h	;bbf8   sigue hasta 45,118
	defb 02ah,077h	;bbfa   sigue hasta 42,119
	defb 010h,077h	;bbfc   sigue hasta 16,119
	defb 0f9h,01eh,05ah,008h	;bbfe   rellena desde 30,90 con el color 8
	defb 0fch,00fh	;bc02   color 15
	defb 0feh,010h,077h,010h,066h	;bc04   linea de 16,119 a 16,102
	defb 027h,065h	;bc09   sigue hasta 39,101
	defb 02ah,077h	;bc0b   sigue hasta 42,119
	defb 010h,077h	;bc0d   sigue hasta 16,119
	defb 0f9h,01eh,06eh,00fh	;bc0f   rellena desde 30,110 con el color 15
	defb 0fch,00bh	;bc13   color 11
	defb 0feh,019h,045h,019h,040h	;bc15   linea de 25,69 a 25,64
	defb 018h,037h	;bc1a   sigue hasta 24,55
	defb 01fh,035h	;bc1c   sigue hasta 31,53
	defb 020h,031h	;bc1e   sigue hasta 32,49
	defb 022h,035h	;bc20   sigue hasta 34,53
	defb 026h,036h	;bc22   sigue hasta 38,54
	defb 027h,038h	;bc24   sigue hasta 39,56
	defb 026h,040h	;bc26   sigue hasta 38,64
	defb 022h,043h	;bc28   sigue hasta 34,67
	defb 022h,045h	;bc2a   sigue hasta 34,69
	defb 01eh,048h	;bc2c   sigue hasta 30,72
	defb 019h,045h	;bc2e   sigue hasta 25,69
	defb 0f9h,01eh,03ch,00bh	;bc30   rellena desde 30,60 con el color 11
	defb 0feh,011h,066h,010h,05fh	;bc34   linea de 17,102 a 16,95
	defb 012h,05dh	;bc39   sigue hasta 18,93
	defb 015h,05eh	;bc3b   sigue hasta 21,94
	defb 014h,065h	;bc3d   sigue hasta 20,101
	defb 011h,066h	;bc3f   sigue hasta 17,102
	defb 0f9h,012h,062h,00bh	;bc41   rellena desde 18,98 con el color 11
	defb 0feh,029h,06fh,02ah,077h	;bc45   linea de 41,111 a 42,119
	defb 02dh,076h	;bc4a   sigue hasta 45,118
	defb 02dh,06fh	;bc4c   sigue hasta 45,111
	defb 029h,06fh	;bc4e   sigue hasta 41,111
	defb 0f9h,02bh,072h,00bh	;bc50   rellena desde 43,114 con el color 11
	defb 0fch,001h	;bc54   color 1
	defb 0feh,01eh,037h,01dh,037h	;bc56   linea de 30,55 a 29,55
	defb 01dh,039h	;bc5b   sigue hasta 29,57
	defb 01ch,039h	;bc5d   sigue hasta 28,57
	defb 01ch,037h	;bc5f   sigue hasta 28,55
	defb 0feh,024h,039h,024h,037h	;bc61   linea de 36,57 a 36,55
	defb 025h,037h	;bc66   sigue hasta 37,55
	defb 023h,037h	;bc68   sigue hasta 35,55
	defb 023h,039h	;bc6a   sigue hasta 35,57
	defb 0fdh,022h,03ch	;bc6c   punto en 34,60
	defb 0feh,020h,03fh,022h,03fh	;bc6f   linea de 32,63 a 34,63
	defb 0fch,00dh	;bc74   color 13
	defb 0feh,00ch,067h,00bh,071h	;bc76   linea de 12,103 a 11,113
	defb 00dh,074h	;bc7b   sigue hasta 13,116
	defb 011h,073h	;bc7d   sigue hasta 17,115
	defb 013h,067h	;bc7f   sigue hasta 19,103
	defb 00ch,067h	;bc81   sigue hasta 12,103
	defb 0f9h,00eh,071h,00dh	;bc83   rellena desde 14,113 con el color 13
	defb 0feh,015h,048h,015h,053h	;bc87   linea de 21,72 a 21,83
	defb 012h,05ch	;bc8c   sigue hasta 18,92
	defb 0fch,006h	;bc8e   color 6
	defb 0feh,02ah,051h,02bh,057h	;bc90   linea de 42,81 a 43,87
	defb 029h,05ah	;bc95   sigue hasta 41,90
	defb 027h,065h	;bc97   sigue hasta 39,101
	defb 0fch,005h	;bc99   color 5
	defb 0feh,03dh,077h,03dh,070h	;bc9b   linea de 61,119 a 61,112
	defb 03bh,06fh	;bca0   sigue hasta 59,111
	defb 03bh,060h	;bca2   sigue hasta 59,96
	defb 038h,05dh	;bca4   sigue hasta 56,93
	defb 036h,053h	;bca6   sigue hasta 54,83
	defb 038h,041h	;bca8   sigue hasta 56,65
	defb 040h,03bh	;bcaa   sigue hasta 64,59
	defb 045h,03bh	;bcac   sigue hasta 69,59
	defb 048h,03bh	;bcae   sigue hasta 72,59
	defb 051h,03bh	;bcb0   sigue hasta 81,59
	defb 058h,03bh	;bcb2   sigue hasta 88,59
	defb 05eh,03dh	;bcb4   sigue hasta 94,61
	defb 062h,041h	;bcb6   sigue hasta 98,65
	defb 066h,073h	;bcb8   sigue hasta 102,115
	defb 05fh,073h	;bcba   sigue hasta 95,115
	defb 05fh,077h	;bcbc   sigue hasta 95,119
	defb 03dh,077h	;bcbe   sigue hasta 61,119
	defb 0fah,041h,041h,05ah,077h	;bcc0   rectangulo lleno de 65,65 a 90,119
	defb 0f9h,03bh,059h,005h	;bcc5   rellena desde 59,89 con el color 5
	defb 0fch,00fh	;bcc9   color 15
	defb 0feh,045h,03bh,04ch,04bh	;bccb   linea de 69,59 a 76,75
	defb 054h,03bh	;bcd0   sigue hasta 84,59
	defb 051h,03ah	;bcd2   sigue hasta 81,58
	defb 048h,03ah	;bcd4   sigue hasta 72,58
	defb 045h,03bh	;bcd6   sigue hasta 69,59
	defb 0f9h,04bh,041h,00fh	;bcd8   rellena desde 75,65 con el color 15
	defb 0fch,001h	;bcdc   color 1
	defb 0feh,043h,032h,040h,02eh	;bcde   linea de 67,50 a 64,46
	defb 03eh,028h	;bce3   sigue hasta 62,40
	defb 041h,01bh	;bce5   sigue hasta 65,27
	defb 044h,019h	;bce7   sigue hasta 68,25
	defb 04ah,019h	;bce9   sigue hasta 74,25
	defb 04eh,018h	;bceb   sigue hasta 78,24
	defb 057h,01ah	;bced   sigue hasta 87,26
	defb 05ah,021h	;bcef   sigue hasta 90,33
	defb 059h,02bh	;bcf1   sigue hasta 89,43
	defb 057h,02eh	;bcf3   sigue hasta 87,46
	defb 054h,032h	;bcf5   sigue hasta 84,50
	defb 043h,032h	;bcf7   sigue hasta 67,50
	defb 0f9h,04bh,023h,001h	;bcf9   rellena desde 75,35 con el color 1
	defb 0fch,00bh	;bcfd   color 11
	defb 0feh,043h,02ah,047h,023h	;bcff   linea de 67,42 a 71,35
	defb 04dh,028h	;bd04   sigue hasta 77,40
	defb 055h,02bh	;bd06   sigue hasta 85,43
	defb 055h,032h	;bd08   sigue hasta 85,50
	defb 051h,037h	;bd0a   sigue hasta 81,55
	defb 051h,03ah	;bd0c   sigue hasta 81,58
	defb 04ch,03dh	;bd0e   sigue hasta 76,61
	defb 048h,03ah	;bd10   sigue hasta 72,58
	defb 048h,037h	;bd12   sigue hasta 72,55
	defb 043h,032h	;bd14   sigue hasta 67,50
	defb 043h,02ah	;bd16   sigue hasta 67,42
	defb 0f9h,04bh,032h,00bh	;bd18   rellena desde 75,50 con el color 11
	defb 0feh,039h,03dh,03dh,03bh	;bd1c   linea de 57,61 a 61,59
	defb 042h,042h	;bd21   sigue hasta 66,66
	defb 046h,040h	;bd23   sigue hasta 70,64
	defb 043h,048h	;bd25   sigue hasta 67,72
	defb 03ch,048h	;bd27   sigue hasta 60,72
	defb 03ah,044h	;bd29   sigue hasta 58,68
	defb 039h,03dh	;bd2b   sigue hasta 57,61
	defb 0f9h,03fh,044h,00bh	;bd2d   rellena desde 63,68 con el color 11
	defb 0f9h,03bh,03dh,00bh	;bd31   rellena desde 59,61 con el color 11
	defb 0feh,05dh,077h,05dh,074h	;bd35   linea de 93,119 a 93,116
	defb 065h,074h	;bd3a   sigue hasta 101,116
	defb 063h,077h	;bd3c   sigue hasta 99,119
	defb 05dh,077h	;bd3e   sigue hasta 93,119
	defb 0f9h,062h,076h,00bh	;bd40   rellena desde 98,118 con el color 11
	defb 0fch,001h	;bd44   color 1
	defb 0feh,045h,029h,049h,029h	;bd46   linea de 69,41 a 73,41
	defb 0fah,048h,02bh,047h,02ch	;bd4b   rectangulo lleno de 72,43 a 71,44
	defb 0feh,046h,02bh,048h,02bh	;bd50   linea de 70,43 a 72,43
	defb 0feh,04fh,029h,052h,029h	;bd55   linea de 79,41 a 82,41
	defb 0fah,050h,02bh,051h,02ch	;bd5a   rectangulo lleno de 80,43 a 81,44
	defb 0feh,04fh,02bh,052h,02bh	;bd5f   linea de 79,43 a 82,43
	defb 0fdh,04ch,030h	;bd64   punto en 76,48
	defb 0feh,04ah,033h,04eh,033h	;bd67   linea de 74,51 a 78,51
	defb 0fch,004h	;bd6c   color 4
	defb 0feh,05dh,04bh,05dh,06eh	;bd6e   linea de 93,75 a 93,110
	defb 0feh,03ah,04ah,045h,04ah	;bd73   linea de 58,74 a 69,74
	defb 043h,05dh	;bd78   sigue hasta 67,93
	defb 03eh,060h	;bd7a   sigue hasta 62,96
	defb 03ch,060h	;bd7c   sigue hasta 60,96
	defb 0fch,00fh	;bd7e   color 15
	defb 0feh,04ah,046h,04dh,04ah	;bd80   linea de 74,70 a 77,74
	defb 04fh,046h	;bd85   sigue hasta 79,70
	defb 0feh,057h,03ch,059h,043h	;bd87   linea de 87,60 a 89,67
	defb 054h,045h	;bd8c   sigue hasta 84,69
	defb 056h,04ah	;bd8e   sigue hasta 86,74
	defb 04bh,050h	;bd90   sigue hasta 75,80
	defb 0feh,048h,04dh,04bh,050h	;bd92   linea de 72,77 a 75,80
	defb 0fch,005h	;bd97   color 5
	defb 0fah,04bh,03eh,04eh,04bh	;bd99   rectangulo lleno de 75,62 a 78,75
	defb 0feh,04ch,03dh,04dh,03dh	;bd9e   linea de 76,61 a 77,61
	defb 0fch,004h	;bda3   color 4
	defb 0feh,03dh,070h,045h,072h	;bda5   linea de 61,112 a 69,114
	defb 04bh,069h	;bdaa   sigue hasta 75,105
	defb 052h,071h	;bdac   sigue hasta 82,113
	defb 05ch,06eh	;bdae   sigue hasta 92,110
	defb 0feh,04bh,050h,04bh,069h	;bdb0   linea de 75,80 a 75,105
	defb 0ffh	;bdb5   fin

; Kuroki, un mes después
dibujo_bdb6:
	defb 0fch,00fh	;bdb6   color 15
	defb 0fah,008h,008h,08fh,077h	;bdb8   rectangulo lleno de 8,8 a 143,119
	defb 0fch,007h	;bdbd   color 7
	defb 0fah,008h,008h,025h,059h	;bdbf   rectangulo lleno de 8,8 a 37,89
	defb 0fah,032h,008h,088h,059h	;bdc4   rectangulo lleno de 50,8 a 136,89
	defb 0fch,006h	;bdc9   color 6
	defb 0fah,014h,06ah,08ch,072h	;bdcb   rectangulo lleno de 20,106 a 140,114
	defb 0fah,018h,073h,088h,077h	;bdd0   rectangulo lleno de 24,115 a 136,119
	defb 0fch,00ah	;bdd5   color 10
	defb 0feh,018h,073h,088h,073h	;bdd7   linea de 24,115 a 136,115
	defb 0fch,00eh	;bddc   color 14
	defb 0fah,008h,019h,012h,059h	;bdde   rectangulo lleno de 8,25 a 18,89
	defb 0fah,014h,008h,024h,059h	;bde3   rectangulo lleno de 20,8 a 36,89
	defb 0fah,06bh,019h,087h,059h	;bde8   rectangulo lleno de 107,25 a 135,89
	defb 0feh,041h,008h,069h,00ch	;bded   linea de 65,8 a 105,12
	defb 041h,00ch	;bdf2   sigue hasta 65,12
	defb 041h,008h	;bdf4   sigue hasta 65,8
	defb 0f9h,046h,00ah,00eh	;bdf6   rellena desde 70,10 con el color 14
	defb 0fah,041h,00ch,069h,059h	;bdfa   rectangulo lleno de 65,12 a 105,89
	defb 0fah,033h,008h,040h,059h	;bdff   rectangulo lleno de 51,8 a 64,89
	defb 0fch,007h	;be04   color 7
	defb 0feh,035h,069h,03ah,04fh	;be06   linea de 53,105 a 58,79
	defb 040h,049h	;be0b   sigue hasta 64,73
	defb 04bh,047h	;be0d   sigue hasta 75,71
	defb 04eh,045h	;be0f   sigue hasta 78,69
	defb 059h,045h	;be11   sigue hasta 89,69
	defb 05ch,047h	;be13   sigue hasta 92,71
	defb 069h,04ah	;be15   sigue hasta 105,74
	defb 06ch,04dh	;be17   sigue hasta 108,77
	defb 072h,066h	;be19   sigue hasta 114,102
	defb 06fh,069h	;be1b   sigue hasta 111,105
	defb 035h,069h	;be1d   sigue hasta 53,105
	defb 0fah,041h,050h,064h,069h	;be1f   rectangulo lleno de 65,80 a 100,105
	defb 0f9h,050h,04bh,007h	;be24   rellena desde 80,75 con el color 7
	defb 0fch,001h	;be28   color 1
	defb 0feh,043h,024h,047h,02fh	;be2a   linea de 67,36 a 71,47
	defb 047h,036h	;be2f   sigue hasta 71,54
	defb 05dh,036h	;be31   sigue hasta 93,54
	defb 05eh,036h	;be33   sigue hasta 94,54
	defb 060h,033h	;be35   sigue hasta 96,51
	defb 061h,033h	;be37   sigue hasta 97,51
	defb 062h,029h	;be39   sigue hasta 98,41
	defb 060h,023h	;be3b   sigue hasta 96,35
	defb 059h,01fh	;be3d   sigue hasta 89,31
	defb 052h,01fh	;be3f   sigue hasta 82,31
	defb 04ah,022h	;be41   sigue hasta 74,34
	defb 045h,021h	;be43   sigue hasta 69,33
	defb 043h,024h	;be45   sigue hasta 67,36
	defb 0f9h,050h,028h,001h	;be47   rellena desde 80,40 con el color 1
	defb 0fch,005h	;be4b   color 5
	defb 0feh,052h,049h,050h,04bh	;be4d   linea de 82,73 a 80,75
	defb 050h,064h	;be52   sigue hasta 80,100
	defb 054h,064h	;be54   sigue hasta 84,100
	defb 054h,04bh	;be56   sigue hasta 84,75
	defb 052h,049h	;be58   sigue hasta 82,73
	defb 0f9h,052h,05ah,005h	;be5a   rellena desde 82,90 con el color 5
	defb 0fch,00bh	;be5e   color 11
	defb 0feh,054h,062h,049h,067h	;be60   linea de 84,98 a 73,103
	defb 049h,069h	;be65   sigue hasta 73,105
	defb 057h,069h	;be67   sigue hasta 87,105
	defb 057h,066h	;be69   sigue hasta 87,102
	defb 054h,062h	;be6b   sigue hasta 84,98
	defb 0f9h,050h,067h,00bh	;be6d   rellena desde 80,103 con el color 11
	defb 0feh,047h,02fh,047h,03dh	;be71   linea de 71,47 a 71,61
	defb 04eh,043h	;be76   sigue hasta 78,67
	defb 04eh,045h	;be78   sigue hasta 78,69
	defb 052h,049h	;be7a   sigue hasta 82,73
	defb 059h,045h	;be7c   sigue hasta 89,69
	defb 059h,041h	;be7e   sigue hasta 89,65
	defb 05bh,03fh	;be80   sigue hasta 91,63
	defb 05dh,03bh	;be82   sigue hasta 93,59
	defb 060h,03ah	;be84   sigue hasta 96,58
	defb 061h,034h	;be86   sigue hasta 97,52
	defb 060h,033h	;be88   sigue hasta 96,51
	defb 05eh,036h	;be8a   sigue hasta 94,54
	defb 05dh,036h	;be8c   sigue hasta 93,54
	defb 05dh,02dh	;be8e   sigue hasta 93,45
	defb 059h,029h	;be90   sigue hasta 89,41
	defb 053h,02bh	;be92   sigue hasta 83,43
	defb 04fh,02bh	;be94   sigue hasta 79,43
	defb 049h,029h	;be96   sigue hasta 73,41
	defb 047h,02fh	;be98   sigue hasta 71,47
	defb 0f9h,050h,032h,00bh	;be9a   rellena desde 80,50 con el color 11
	defb 0fch,001h	;be9e   color 1
	defb 0feh,04ah,033h,04bh,031h	;bea0   linea de 74,51 a 75,49
	defb 04eh,031h	;bea5   sigue hasta 78,49
	defb 04fh,033h	;bea7   sigue hasta 79,51
	defb 0feh,054h,033h,055h,031h	;bea9   linea de 84,51 a 85,49
	defb 058h,031h	;beae   sigue hasta 88,49
	defb 059h,033h	;beb0   sigue hasta 89,51
	defb 0feh,050h,038h,052h,038h	;beb2   linea de 80,56 a 82,56
	defb 0feh,04dh,03ch,056h,03ch	;beb7   linea de 77,60 a 86,60
	defb 053h,040h	;bebc   sigue hasta 83,64
	defb 051h,040h	;bebe   sigue hasta 81,64
	defb 04dh,03ch	;bec0   sigue hasta 77,60
	defb 0fch,005h	;bec2   color 5
	defb 0feh,063h,055h,063h,05fh	;bec4   linea de 99,85 a 99,95
	defb 069h,063h	;bec9   sigue hasta 105,99
	defb 063h,05fh	;becb   sigue hasta 99,95
	defb 058h,062h	;becd   sigue hasta 88,98
	defb 0feh,041h,055h,041h,069h	;becf   linea de 65,85 a 65,105
	defb 0ffh	;bed4   fin

; La foto
dibujo_bed5:
	defb 0fch,00fh	;bed5   color 15
	defb 0fah,008h,008h,0f7h,077h	;bed7   rectangulo lleno de 8,8 a 247,119
	defb 0fch,003h	;bedc   color 3
	defb 0feh,044h,008h,00ch,024h	;bede   linea de 68,8 a 12,36
	defb 031h,077h	;bee3   sigue hasta 49,119
	defb 008h,077h	;bee5   sigue hasta 8,119
	defb 008h,008h	;bee7   sigue hasta 8,8
	defb 044h,008h	;bee9   sigue hasta 68,8
	defb 0f9h,014h,05ah,003h	;beeb   rellena desde 20,90 con el color 3
	defb 0feh,0e7h,008h,0f7h,032h	;beef   linea de 231,8 a 247,50
	defb 0f7h,008h	;bef4   sigue hasta 247,8
	defb 0e7h,008h	;bef6   sigue hasta 231,8
	defb 0f9h,0f0h,00ah,003h	;bef8   rellena desde 240,10 con el color 3
	defb 0feh,0f7h,060h,0c2h,077h	;befc   linea de 247,96 a 194,119
	defb 0f7h,077h	;bf01   sigue hasta 247,119
	defb 0f7h,060h	;bf03   sigue hasta 247,96
	defb 0f9h,0e6h,06fh,003h	;bf05   rellena desde 230,111 con el color 3
	defb 0fch,007h	;bf09   color 7
	defb 0feh,019h,028h,03ch,077h	;bf0b   linea de 25,40 a 60,119
	defb 0aah,077h	;bf10   sigue hasta 170,119
	defb 0f7h,052h	;bf12   sigue hasta 247,82
	defb 0f7h,047h	;bf14   sigue hasta 247,71
	defb 0dah,008h	;bf16   sigue hasta 218,8
	defb 05ah,008h	;bf18   sigue hasta 90,8
	defb 019h,028h	;bf1a   sigue hasta 25,40
	defb 0fah,03ch,01eh,0aah,077h	;bf1c   rectangulo lleno de 60,30 a 170,119
	defb 0fah,05ah,008h,0dah,05dh	;bf21   rectangulo lleno de 90,8 a 218,93
	defb 0f9h,028h,028h,007h	;bf26   rellena desde 40,40 con el color 7
	defb 0f9h,0e6h,03ch,007h	;bf2a   rellena desde 230,60 con el color 7
	defb 0fch,00fh	;bf2e   color 15
	defb 0feh,076h,020h,070h,015h	;bf30   linea de 118,32 a 112,21
	defb 063h,01bh	;bf35   sigue hasta 99,27
	defb 060h,015h	;bf37   sigue hasta 96,21
	defb 06eh,00fh	;bf39   sigue hasta 110,15
	defb 06bh,008h	;bf3b   sigue hasta 107,8
	defb 071h,008h	;bf3d   sigue hasta 113,8
	defb 073h,00ch	;bf3f   sigue hasta 115,12
	defb 07dh,008h	;bf41   sigue hasta 125,8
	defb 081h,008h	;bf43   sigue hasta 129,8
	defb 083h,00ch	;bf45   sigue hasta 131,12
	defb 076h,012h	;bf47   sigue hasta 118,18
	defb 07ch,01dh	;bf49   sigue hasta 124,29
	defb 080h,01dh	;bf4b   sigue hasta 128,29
	defb 080h,020h	;bf4d   sigue hasta 128,32
	defb 076h,020h	;bf4f   sigue hasta 118,32
	defb 0f9h,072h,012h,00fh	;bf51   rellena desde 114,18 con el color 15
	defb 0fch,00dh	;bf55   color 13
	defb 0feh,06ch,077h,06ch,036h	;bf57   linea de 108,119 a 108,54
	defb 06ch,025h	;bf5c   sigue hasta 108,37
	defb 08ch,017h	;bf5e   sigue hasta 140,23
	defb 0a0h,025h	;bf60   sigue hasta 160,37
	defb 0a0h,077h	;bf62   sigue hasta 160,119
	defb 06ch,077h	;bf64   sigue hasta 108,119
	defb 0fah,06ch,025h,0a0h,077h	;bf66   rectangulo lleno de 108,37 a 160,119
	defb 0f9h,07dh,023h,00dh	;bf6b   rellena desde 125,35 con el color 13
	defb 0fch,001h	;bf6f   color 1
	defb 0feh,04ah,03ch,04ah,046h	;bf71   linea de 74,60 a 74,70
	defb 04fh,050h	;bf76   sigue hasta 79,80
	defb 056h,059h	;bf78   sigue hasta 86,89
	defb 059h,05ch	;bf7a   sigue hasta 89,92
	defb 07bh,04eh	;bf7c   sigue hasta 123,78
	defb 077h,041h	;bf7e   sigue hasta 119,65
	defb 077h,03bh	;bf80   sigue hasta 119,59
	defb 075h,034h	;bf82   sigue hasta 117,52
	defb 06fh,02ch	;bf84   sigue hasta 111,44
	defb 066h,029h	;bf86   sigue hasta 102,41
	defb 05ah,02ch	;bf88   sigue hasta 90,44
	defb 050h,033h	;bf8a   sigue hasta 80,51
	defb 04ah,03ch	;bf8c   sigue hasta 74,60
	defb 0f9h,05ah,03ch,001h	;bf8e   rellena desde 90,60 con el color 1
	defb 0fch,00fh	;bf92   color 15
	defb 0feh,05bh,077h,05ch,070h	;bf94   linea de 91,119 a 92,112
	defb 05ah,06bh	;bf99   sigue hasta 90,107
	defb 05ch,063h	;bf9b   sigue hasta 92,99
	defb 063h,061h	;bf9d   sigue hasta 99,97
	defb 068h,05ch	;bf9f   sigue hasta 104,92
	defb 068h,052h	;bfa1   sigue hasta 104,82
	defb 077h,052h	;bfa3   sigue hasta 119,82
	defb 078h,057h	;bfa5   sigue hasta 120,87
	defb 07fh,056h	;bfa7   sigue hasta 127,86
	defb 083h,055h	;bfa9   sigue hasta 131,85
	defb 089h,05ch	;bfab   sigue hasta 137,92
	defb 08ch,05fh	;bfad   sigue hasta 140,95
	defb 091h,077h	;bfaf   sigue hasta 145,119
	defb 05bh,077h	;bfb1   sigue hasta 91,119
	defb 0fah,089h,05ch,098h,077h	;bfb3   rectangulo lleno de 137,92 a 152,119
	defb 0f9h,06eh,06eh,00fh	;bfb8   rellena desde 110,110 con el color 15
	defb 0fch,00bh	;bfbc   color 11
	defb 0feh,068h,03ah,069h,03eh	;bfbe   linea de 104,58 a 105,62
	defb 069h,042h	;bfc3   sigue hasta 105,66
	defb 060h,048h	;bfc5   sigue hasta 96,72
	defb 05fh,04ch	;bfc7   sigue hasta 95,76
	defb 064h,055h	;bfc9   sigue hasta 100,85
	defb 06ch,057h	;bfcb   sigue hasta 108,87
	defb 073h,054h	;bfcd   sigue hasta 115,84
	defb 076h,04eh	;bfcf   sigue hasta 118,78
	defb 076h,049h	;bfd1   sigue hasta 118,73
	defb 073h,043h	;bfd3   sigue hasta 115,67
	defb 073h,03eh	;bfd5   sigue hasta 115,62
	defb 06dh,041h	;bfd7   sigue hasta 109,65
	defb 06ch,03dh	;bfd9   sigue hasta 108,61
	defb 068h,03ah	;bfdb   sigue hasta 104,58
	defb 0f9h,06eh,050h,00bh	;bfdd   rellena desde 110,80 con el color 11
	defb 0fch,00fh	;bfe1   color 15
	defb 0feh,054h,040h,054h,039h	;bfe3   linea de 84,64 a 84,57
	defb 057h,034h	;bfe8   sigue hasta 87,52
	defb 059h,035h	;bfea   sigue hasta 89,53
	defb 05ah,031h	;bfec   sigue hasta 90,49
	defb 061h,02eh	;bfee   sigue hasta 97,46
	defb 064h,02fh	;bff0   sigue hasta 100,47
	defb 065h,02dh	;bff2   sigue hasta 101,45
	defb 06ah,02eh	;bff4   sigue hasta 106,46
	defb 06dh,032h	;bff6   sigue hasta 109,50
	defb 066h,034h	;bff8   sigue hasta 102,52
	defb 05ah,03ah	;bffa   sigue hasta 90,58
	defb 054h,040h	;bffc   sigue hasta 84,64
	defb 0f9h,05fh,032h,00fh	;bffe   rellena desde 95,50 con el color 15
	defb 0fch,001h	;c002   color 1
	defb 0feh,068h,047h,065h,048h	;c004   linea de 104,71 a 101,72
	defb 064h,04ah	;c009   sigue hasta 100,74
	defb 065h,04ch	;c00b   sigue hasta 101,76
	defb 067h,04bh	;c00d   sigue hasta 103,75
	defb 067h,049h	;c00f   sigue hasta 103,73
	defb 065h,048h	;c011   sigue hasta 101,72
	defb 0f9h,066h,04ah,001h	;c013   rellena desde 102,74 con el color 1
	defb 0feh,071h,042h,06fh,043h	;c017   linea de 113,66 a 111,67
	defb 06eh,044h	;c01c   sigue hasta 110,68
	defb 06eh,046h	;c01e   sigue hasta 110,70
	defb 06fh,047h	;c020   sigue hasta 111,71
	defb 070h,046h	;c022   sigue hasta 112,70
	defb 070h,044h	;c024   sigue hasta 112,68
	defb 06fh,043h	;c026   sigue hasta 111,67
	defb 0f9h,06fh,045h,001h	;c028   rellena desde 111,69 con el color 1
	defb 0fdh,06eh,04ch	;c02c   punto en 110,76
	defb 0fch,008h	;c02f   color 8
	defb 0feh,06dh,050h,06fh,051h	;c031   linea de 109,80 a 111,81
	defb 06fh,04fh	;c036   sigue hasta 111,79
	defb 06dh,050h	;c038   sigue hasta 109,80
	defb 0f9h,06eh,050h,008h	;c03a   rellena desde 110,80 con el color 8
	defb 0fch,001h	;c03e   color 1
	defb 0feh,091h,077h,089h,062h	;c040   linea de 145,119 a 137,98
	defb 088h,05ah	;c045   sigue hasta 136,90
	defb 088h,051h	;c047   sigue hasta 136,81
	defb 089h,04ch	;c049   sigue hasta 137,76
	defb 094h,040h	;c04b   sigue hasta 148,64
	defb 09ah,03ch	;c04d   sigue hasta 154,60
	defb 0a9h,034h	;c04f   sigue hasta 169,52
	defb 0afh,033h	;c051   sigue hasta 175,51
	defb 0bah,031h	;c053   sigue hasta 186,49
	defb 0c0h,032h	;c055   sigue hasta 192,50
	defb 0c3h,034h	;c057   sigue hasta 195,52
	defb 0d3h,051h	;c059   sigue hasta 211,81
	defb 0d6h,059h	;c05b   sigue hasta 214,89
	defb 0d7h,061h	;c05d   sigue hasta 215,97
	defb 0a8h,077h	;c05f   sigue hasta 168,119
	defb 091h,077h	;c061   sigue hasta 145,119
	defb 0f9h,0b4h,050h,001h	;c063   rellena desde 180,80 con el color 1
	defb 0fch,00fh	;c067   color 15
	defb 0feh,09ah,03ch,0a4h,04ah	;c069   linea de 154,60 a 164,74
	defb 0ach,052h	;c06e   sigue hasta 172,82
	defb 0abh,045h	;c070   sigue hasta 171,69
	defb 0a7h,034h	;c072   sigue hasta 167,52
	defb 09ah,03ch	;c074   sigue hasta 154,60
	defb 0f9h,0a5h,041h,00fh	;c076   rellena desde 165,65 con el color 15
	defb 0fch,001h	;c07a   color 1
	defb 0feh,088h,02fh,082h,029h	;c07c   linea de 136,47 a 130,41
	defb 080h,022h	;c081   sigue hasta 128,34
	defb 080h,01bh	;c083   sigue hasta 128,27
	defb 082h,017h	;c085   sigue hasta 130,23
	defb 084h,016h	;c087   sigue hasta 132,22
	defb 086h,012h	;c089   sigue hasta 134,18
	defb 08ch,00eh	;c08b   sigue hasta 140,14
	defb 095h,00bh	;c08d   sigue hasta 149,11
	defb 09eh,00dh	;c08f   sigue hasta 158,13
	defb 0a4h,011h	;c091   sigue hasta 164,17
	defb 0a8h,016h	;c093   sigue hasta 168,22
	defb 0aah,01bh	;c095   sigue hasta 170,27
	defb 0aah,023h	;c097   sigue hasta 170,35
	defb 091h,02fh	;c099   sigue hasta 145,47
	defb 088h,02fh	;c09b   sigue hasta 136,47
	defb 0f9h,096h,014h,001h	;c09d   rellena desde 150,20 con el color 1
	defb 0fch,00bh	;c0a1   color 11
	defb 0feh,09bh,03ch,09bh,038h	;c0a3   linea de 155,60 a 155,56
	defb 094h,036h	;c0a8   sigue hasta 148,54
	defb 090h,033h	;c0aa   sigue hasta 144,51
	defb 08bh,032h	;c0ac   sigue hasta 139,50
	defb 088h,02fh	;c0ae   sigue hasta 136,47
	defb 08ch,02fh	;c0b0   sigue hasta 140,47
	defb 08ch,028h	;c0b2   sigue hasta 140,40
	defb 08ch,01eh	;c0b4   sigue hasta 140,30
	defb 097h,020h	;c0b6   sigue hasta 151,32
	defb 0a1h,01eh	;c0b8   sigue hasta 161,30
	defb 0a6h,01fh	;c0ba   sigue hasta 166,31
	defb 0a8h,022h	;c0bc   sigue hasta 168,34
	defb 0aah,01eh	;c0be   sigue hasta 170,30
	defb 0ach,022h	;c0c0   sigue hasta 172,34
	defb 0a9h,026h	;c0c2   sigue hasta 169,38
	defb 0a8h,02dh	;c0c4   sigue hasta 168,45
	defb 0a6h,033h	;c0c6   sigue hasta 166,51
	defb 0a7h,034h	;c0c8   sigue hasta 167,52
	defb 0a7h,03ch	;c0ca   sigue hasta 167,60
	defb 09bh,03ch	;c0cc   sigue hasta 155,60
	defb 0f9h,096h,028h,00bh	;c0ce   rellena desde 150,40 con el color 11
	defb 0fch,001h	;c0d2   color 1
	defb 0feh,098h,039h,09bh,040h	;c0d4   linea de 152,57 a 155,64
	defb 0a1h,03ch	;c0d9   sigue hasta 161,60
	defb 0a4h,03bh	;c0db   sigue hasta 164,59
	defb 0abh,039h	;c0dd   sigue hasta 171,57
	defb 0a9h,034h	;c0df   sigue hasta 169,52
	defb 0a3h,037h	;c0e1   sigue hasta 163,55
	defb 09fh,039h	;c0e3   sigue hasta 159,57
	defb 098h,039h	;c0e5   sigue hasta 152,57
	defb 0f9h,0a0h,03bh,001h	;c0e7   rellena desde 160,59 con el color 1
	defb 0f9h,09dh,03eh,001h	;c0eb   rellena desde 157,62 con el color 1
	defb 0fah,098h,039h,09ah,03bh	;c0ef   rectangulo lleno de 152,57 a 154,59
	defb 0feh,08eh,028h,090h,026h	;c0f4   linea de 142,40 a 144,38
	defb 094h,025h	;c0f9   sigue hasta 148,37
	defb 0feh,09ah,022h,09fh,01eh	;c0fb   linea de 154,34 a 159,30
	defb 0feh,090h,029h,091h,028h	;c100   linea de 144,41 a 145,40
	defb 093h,027h	;c105   sigue hasta 147,39
	defb 094h,026h	;c107   sigue hasta 148,38
	defb 0feh,09ch,023h,09dh,022h	;c109   linea de 156,35 a 157,34
	defb 0a0h,021h	;c10e   sigue hasta 160,33
	defb 0a1h,021h	;c110   sigue hasta 161,33
	defb 0feh,091h,028h,092h,02ah	;c112   linea de 145,40 a 146,42
	defb 094h,029h	;c117   sigue hasta 148,41
	defb 093h,027h	;c119   sigue hasta 147,39
	defb 0fah,091h,028h,093h,029h	;c11b   rectangulo lleno de 145,40 a 147,41
	defb 0feh,09dh,022h,09eh,024h	;c120   linea de 157,34 a 158,36
	defb 0a0h,023h	;c125   sigue hasta 160,35
	defb 0a0h,021h	;c127   sigue hasta 160,33
	defb 09dh,022h	;c129   sigue hasta 157,34
	defb 0f9h,09fh,022h,001h	;c12b   rellena desde 159,34 con el color 1
	defb 0feh,09ah,02ch,09bh,02dh	;c12f   linea de 154,44 a 155,45
	defb 09ch,02dh	;c134   sigue hasta 156,45
	defb 0feh,09bh,030h,09fh,02eh	;c136   linea de 155,48 a 159,46
	defb 0fch,00fh	;c13b   color 15
	defb 0feh,09fh,03ah,0a1h,03ch	;c13d   linea de 159,58 a 161,60
	defb 0feh,0a3h,038h,0a5h,03bh	;c142   linea de 163,56 a 165,59
	defb 0fch,00eh	;c147   color 14
	defb 0feh,095h,059h,09ch,06ah	;c149   linea de 149,89 a 156,106
	defb 0a0h,077h	;c14e   sigue hasta 160,119
	defb 0feh,0c0h,041h,0c9h,058h	;c150   linea de 192,65 a 201,88
	defb 0cah,05fh	;c155   sigue hasta 202,95
	defb 0ceh,065h	;c157   sigue hasta 206,101
	defb 0feh,0b0h,05bh,0b1h,05dh	;c159   linea de 176,91 a 177,93
	defb 0b3h,05ch	;c15e   sigue hasta 179,92
	defb 0b3h,05ah	;c160   sigue hasta 179,90
	defb 0b0h,05bh	;c162   sigue hasta 176,91
	defb 0feh,0b6h,069h,0b7h,06ah	;c164   linea de 182,105 a 183,106
	defb 0b9h,069h	;c169   sigue hasta 185,105
	defb 0b8h,068h	;c16b   sigue hasta 184,104
	defb 0b6h,069h	;c16d   sigue hasta 182,105
	defb 0fch,008h	;c16f   color 8
	defb 0feh,090h,02dh,090h,02eh	;c171   linea de 144,45 a 144,46
	defb 0feh,092h,02dh,092h,02eh	;c176   linea de 146,45 a 146,46
	defb 0feh,0a4h,025h,0a4h,028h	;c17b   linea de 164,37 a 164,40
	defb 0feh,0a6h,025h,0a6h,027h	;c180   linea de 166,37 a 166,39
	defb 0ffh	;c185   fin

; Un trozo de datos que no usa nadie
resto_3:
	defb 038h,000h,018h,038h,018h,018h,018h,018h,07eh,000h,07ch,0c6h,00eh,03ch,070h,0e0h	;c186
	defb 0feh,000h,07eh,00ch,018h,03ch,006h,0c6h,07ch,000h,01ch,03ch,06ch,0cch,0feh,00ch	;c196
	defb 00ch,000h,0fch,0c0h,0fch,006h,006h,0c6h,07ch,000h,03ch,060h,0c0h,0fch,0c6h,0c6h	;c1a6
	defb 07ch,000h,0feh,0c6h,00ch,018h,030h,030h,030h,000h,078h,0c4h,0e4h,078h,09eh,086h	;c1b6
	defb 07ch,000h,07ch,0c6h,0c6h,07eh,006h,00ch,078h,000h,000h,018h,018h,000h,000h,018h	;c1c6
	defb 018h,000h,000h,018h,018h,000h,000h,018h,018h,010h,01eh,038h,070h,0e0h,070h,038h	;c1d6
	defb 01eh,000h,000h,000h,07ch,000h,000h,07ch,000h,000h,0f0h,038h,01ch,00eh,01ch,038h	;c1e6
	defb 0f0h,000h,07ch,0c6h,006h,01ch,030h,000h,030h,000h	;c1f6

; El titulo, en dos lineas de 32 caracteres: lo sube la 1580 del BASIC
credito_titulo:
	defb 002h,002h,002h,002h,07eh,002h,002h,002h,020h,020h,020h,021h,026h,038h,020h,020h	;c200
	defb 020h,010h,009h,001h,042h,024h,010h,000h,080h,080h,0ffh,000h,000h,0feh,092h,092h	;c210
	defb 001h,040h,027h,010h,003h,002h,002h,073h,004h,088h,0ffh,040h,0fch,004h,004h,0fch	;c220
	defb 000h,040h,027h,010h,003h,002h,002h,073h,020h,020h,0ffh,020h,0feh,022h,022h,0feh	;c230
	defb 008h,014h,022h,041h,000h,03eh,008h,008h,008h,049h,02ah,008h,07eh,042h,042h,07eh	;c240
	defb 001h,01ah,004h,01ah,061h,008h,008h,008h,03ch,024h,024h,025h,045h,047h,080h,000h	;c250
	defb 000h,000h,000h,001h,001h,001h,002h,002h,080h,080h,080h,040h,040h,040h,020h,020h	;c260
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c270
	defb 000h,000h,000h,000h,03fh,000h,000h,000h,000h,020h,020h,020h,0feh,020h,060h,0a0h	;c280
	defb 000h,000h,000h,000h,03fh,000h,000h,004h,000h,080h,080h,080h,0feh,080h,080h,090h	;c290
	defb 000h,000h,000h,000h,000h,000h,020h,01fh,000h,000h,000h,000h,000h,000h,07eh,080h	;c2a0
	defb 000h,000h,002h,021h,011h,010h,008h,008h,000h,000h,000h,004h,004h,084h,084h,004h	;c2b0
	defb 000h,001h,001h,001h,002h,002h,004h,018h,000h,000h,000h,0fch,004h,004h,004h,008h	;c2c0
	defb 000h,000h,020h,011h,010h,010h,010h,020h,000h,000h,000h,03ch,0c8h,010h,000h,000h	;c2d0
	defb 020h,011h,008h,000h,040h,021h,011h,001h,010h,012h,092h,094h,010h,0feh,002h,002h	;c2e0
	defb 000h,000h,020h,010h,010h,013h,024h,024h,000h,040h,020h,020h,0f8h,024h,022h,022h	;c2f0
	defb 002h,002h,002h,00eh,072h,002h,002h,002h,020h,020h,020h,021h,021h,021h,021h,01eh	;c300
	defb 000h,00bh,009h,011h,011h,021h,020h,040h,092h,0ffh,022h,022h,022h,0ffh,002h,03ch	;c310
	defb 012h,012h,013h,012h,012h,013h,028h,047h,004h,004h,0fch,004h,004h,0fch,000h,0ffh	;c320
	defb 012h,012h,013h,010h,017h,010h,02ch,043h,022h,022h,0feh,020h,0ffh,020h,020h,0ffh	;c330
	defb 07fh,008h,02ah,02ah,028h,00eh,078h,040h,042h,042h,07eh,042h,042h,07eh,024h,0c3h	;c340
	defb 07eh,008h,01ch,02ah,029h,048h,008h,009h,0feh,002h,044h,044h,028h,010h,06ch,083h	;c350
	defb 002h,004h,004h,008h,008h,010h,020h,040h,020h,010h,010h,008h,008h,004h,002h,001h	;c360
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c370
	defb 000h,001h,002h,00ch,030h,000h,000h,000h,0a0h,020h,020h,020h,020h,020h,0e0h,000h	;c380
	defb 004h,008h,008h,010h,010h,020h,000h,000h,090h,088h,088h,084h,084h,082h,080h,000h	;c390
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c3a0
	defb 000h,000h,000h,000h,000h,000h,007h,000h,004h,008h,008h,010h,020h,0c0h,000h,000h	;c3b0
	defb 000h,000h,000h,000h,000h,001h,00eh,000h,008h,010h,010h,020h,040h,080h,000h,000h	;c3c0
	defb 020h,021h,021h,029h,028h,030h,010h,000h,000h,000h,000h,000h,080h,07ch,000h,000h	;c3d0
	defb 001h,009h,009h,011h,011h,021h,021h,041h,0feh,002h,002h,0feh,002h,002h,002h,00eh	;c3e0
	defb 028h,02ah,031h,010h,000h,001h,006h,000h,022h,022h,0a4h,078h,040h,080h,000h,000h	;c3f0

; Guion: Yuji Horii
credito_guion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c400
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c410
	defb 000h,01fh,010h,010h,013h,012h,012h,013h,000h,0ffh,020h,040h,0fch,004h,004h,0fch	;c420
	defb 008h,008h,008h,010h,010h,021h,052h,010h,040h,040h,040h,0ffh,0a0h,020h,020h,03eh	;c430
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,004h,008h,010h,020h,040h	;c440
	defb 000h,01ch,003h,000h,000h,000h,01ch,003h,000h,000h,000h,000h,002h,002h,002h,004h	;c450
	defb 000h,000h,000h,000h,000h,03fh,000h,000h,000h,040h,040h,040h,040h,0feh,040h,040h	;c460
	defb 000h,000h,008h,008h,008h,008h,008h,008h,000h,008h,008h,008h,008h,008h,008h,008h	;c470
	defb 000h,000h,000h,000h,03fh,000h,000h,000h,000h,020h,020h,020h,0feh,020h,060h,0a0h	;c480
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c490
	defb 010h,011h,011h,011h,011h,07dh,011h,011h,000h,0ffh,001h,001h,0ffh,000h,008h,049h	;c4a0
	defb 004h,004h,004h,004h,03fh,004h,004h,004h,010h,010h,010h,010h,0feh,010h,010h,010h	;c4b0
	defb 008h,008h,008h,07fh,010h,010h,015h,014h,024h,024h,028h,07fh,048h,0c8h,048h,07eh	;c4c0
	defb 000h,000h,01fh,000h,000h,000h,000h,000h,000h,000h,0fch,000h,000h,000h,000h,000h	;c4d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c4e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c4f0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c500
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c510
	defb 012h,012h,013h,020h,022h,022h,044h,008h,004h,004h,0fch,020h,024h,022h,021h,0e1h	;c520
	defb 010h,010h,010h,010h,010h,010h,010h,010h,020h,020h,020h,03eh,020h,020h,020h,020h	;c530
	defb 000h,001h,002h,004h,008h,010h,020h,040h,080h,000h,000h,000h,000h,000h,000h,000h	;c540
	defb 000h,000h,000h,000h,000h,001h,01eh,000h,004h,004h,008h,010h,060h,080h,000h,000h	;c550
	defb 000h,000h,000h,000h,001h,006h,018h,000h,040h,080h,080h,080h,000h,000h,000h,000h	;c560
	defb 008h,008h,000h,000h,000h,000h,007h,000h,008h,008h,010h,010h,020h,0c0h,000h,000h	;c570
	defb 000h,001h,002h,00ch,030h,000h,000h,000h,0a0h,020h,020h,020h,020h,020h,0e0h,000h	;c580
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c590
	defb 011h,011h,015h,019h,031h,042h,002h,004h,049h,049h,07fh,008h,049h,049h,049h,07fh	;c5a0
	defb 004h,004h,07fh,008h,008h,010h,010h,060h,010h,010h,0ffh,010h,010h,010h,010h,010h	;c5b0
	defb 014h,024h,028h,028h,04ah,011h,03fh,001h,048h,048h,048h,07eh,048h,048h,048h,07fh	;c5c0
	defb 000h,000h,000h,000h,000h,07fh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h	;c5d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c5e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c5f0

; Idea: Fumitaka Kojima
credito_idea_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c600
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c610
	defb 000h,001h,002h,002h,004h,008h,030h,040h,080h,040h,020h,020h,010h,008h,086h,081h	;c620
	defb 000h,07fh,000h,000h,027h,024h,024h,024h,000h,0ffh,080h,080h,0f2h,092h,092h,092h	;c630
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c640
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c650
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c660
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c670
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c680
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c690
	defb 000h,000h,000h,000h,000h,008h,008h,010h,080h,080h,080h,080h,080h,088h,088h,084h	;c6a0
	defb 002h,004h,01fh,010h,01fh,010h,01fh,010h,000h,000h,0f8h,008h,0f8h,008h,0f8h,000h	;c6b0
	defb 000h,000h,000h,07fh,008h,008h,008h,004h,080h,080h,080h,0ffh,008h,008h,008h,010h	;c6c0
	defb 000h,07ch,044h,045h,048h,048h,050h,049h,040h,07ch,084h,048h,028h,010h,06ch,083h	;c6d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c6e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c6f0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c700
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c710
	defb 000h,008h,008h,008h,008h,008h,008h,07fh,080h,080h,0fch,080h,080h,080h,080h,0ffh	;c720
	defb 027h,024h,024h,024h,027h,020h,020h,03fh,0f2h,092h,092h,092h,0f2h,002h,002h,0feh	;c730
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c740
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c750
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c760
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c770
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c780
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c790
	defb 010h,020h,040h,000h,000h,000h,000h,003h,084h,082h,081h,080h,080h,080h,080h,080h	;c7a0
	defb 01fh,010h,01fh,002h,042h,042h,07fh,000h,0feh,000h,0ffh,001h,011h,011h,0f1h,006h	;c7b0
	defb 004h,002h,001h,000h,001h,006h,018h,060h,010h,020h,040h,080h,040h,030h,00ch,003h	;c7c0
	defb 044h,044h,045h,044h,058h,040h,040h,043h,050h,0feh,010h,010h,0feh,010h,010h,0ffh	;c7d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c7e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c7f0

; Idea: Hiromi Miyano
credito_idea_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c800
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c810
	defb 000h,001h,002h,002h,004h,008h,030h,040h,080h,040h,020h,020h,010h,008h,086h,081h	;c820
	defb 000h,07fh,000h,000h,027h,024h,024h,024h,000h,0ffh,080h,080h,0f2h,092h,092h,092h	;c830
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c840
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c850
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c860
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c870
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c880
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c890
	defb 000h,000h,07fh,040h,040h,00fh,008h,008h,080h,080h,0ffh,001h,001h,0f8h,008h,008h	;c8a0
	defb 000h,07fh,049h,049h,07fh,049h,049h,07fh,000h,07eh,002h,004h,028h,010h,07fh,009h	;c8b0
	defb 041h,020h,010h,007h,040h,020h,010h,003h,004h,084h,088h,0ffh,020h,020h,020h,0feh	;c8c0
	defb 004h,002h,03fh,000h,000h,01fh,000h,000h,010h,020h,0feh,080h,080h,0fch,080h,080h	;c8d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c8e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c8f0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c900
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c910
	defb 000h,008h,008h,008h,008h,008h,008h,07fh,080h,080h,0fch,080h,080h,080h,080h,0ffh	;c920
	defb 027h,024h,024h,024h,027h,020h,020h,03fh,0f2h,092h,092h,092h,0f2h,002h,002h,0feh	;c930
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c940
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c950
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c960
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c970
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c980
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c990
	defb 00fh,000h,001h,01fh,010h,010h,010h,01fh,0f8h,080h,000h,0fch,004h,004h,004h,0fch	;c9a0
	defb 008h,008h,03eh,008h,008h,00fh,078h,000h,00ah,008h,008h,008h,008h,008h,008h,038h	;c9b0
	defb 000h,010h,010h,017h,020h,020h,020h,040h,020h,020h,020h,0ffh,020h,020h,020h,020h	;c9c0
	defb 07fh,000h,001h,07fh,002h,004h,018h,060h,0ffh,080h,000h,0ffh,020h,010h,00ch,003h	;c9d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c9e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;c9f0

; Produccion: Gozo Shiozaki
credito_produccion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ca00
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ca10
	defb 000h,000h,000h,03fh,000h,000h,000h,000h,006h,009h,009h,0feh,004h,004h,004h,008h	;ca20
	defb 000h,000h,000h,01fh,010h,010h,010h,010h,000h,000h,000h,0fch,004h,004h,004h,004h	;ca30
	defb 000h,000h,03fh,000h,000h,000h,07fh,001h,002h,001h,0e8h,004h,000h,000h,0fch,000h	;ca40
	defb 000h,000h,000h,000h,000h,000h,01fh,000h,000h,000h,000h,000h,000h,000h,080h,080h	;ca50
	defb 000h,000h,000h,000h,000h,000h,020h,01fh,000h,000h,000h,000h,000h,000h,07eh,080h	;ca60
	defb 000h,000h,01fh,000h,000h,000h,000h,000h,000h,000h,0f8h,008h,008h,010h,010h,020h	;ca70
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ca80
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ca90
	defb 010h,010h,011h,011h,012h,07ch,010h,010h,080h,080h,0ffh,000h,0fch,084h,084h,084h	;caa0
	defb 010h,010h,010h,054h,054h,054h,054h,055h,010h,010h,0feh,028h,044h,082h,000h,0ffh	;cab0
	defb 000h,07fh,040h,051h,04ah,040h,07fh,044h,001h,0c1h,049h,049h,049h,049h,0c9h,049h	;cac0
	defb 000h,000h,03fh,000h,000h,000h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,000h	;cad0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cae0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;caf0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cb00
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cb10
	defb 000h,000h,000h,000h,000h,003h,01ch,000h,008h,010h,010h,020h,0c0h,000h,000h,000h	;cb20
	defb 010h,010h,010h,010h,010h,01fh,000h,000h,004h,004h,004h,004h,004h,0fch,000h,000h	;cb30
	defb 001h,001h,001h,002h,002h,004h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cb40
	defb 000h,000h,000h,000h,000h,03fh,000h,000h,080h,080h,080h,080h,080h,0f0h,000h,000h	;cb50
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cb60
	defb 000h,000h,000h,001h,002h,00ch,030h,000h,020h,040h,0a0h,010h,008h,004h,002h,000h	;cb70
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cb80
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cb90
	defb 010h,010h,015h,019h,031h,041h,001h,003h,0fch,000h,0feh,04ah,04ah,04ah,04ah,0ffh	;cba0
	defb 054h,054h,054h,054h,07ch,000h,000h,000h,002h,002h,0f2h,092h,092h,092h,0f2h,006h	;cbb0
	defb 044h,055h,055h,055h,05fh,040h,040h,040h,049h,049h,049h,049h,041h,041h,041h,0c7h	;cbc0
	defb 01fh,000h,000h,000h,000h,000h,07fh,000h,0fch,000h,000h,000h,000h,000h,0ffh,000h	;cbd0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cbe0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cbf0

; Programa: Toshiyuki Ueno
credito_programa:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cc00
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cc10
	defb 000h,000h,000h,03fh,000h,000h,000h,000h,006h,009h,009h,0feh,004h,004h,004h,008h	;cc20
	defb 000h,000h,000h,01fh,010h,010h,010h,010h,000h,000h,000h,0fch,004h,004h,004h,004h	;cc30
	defb 000h,001h,001h,001h,002h,002h,004h,018h,012h,009h,000h,0fch,004h,004h,004h,008h	;cc40
	defb 000h,000h,01fh,000h,000h,000h,03fh,000h,000h,000h,0fch,000h,000h,000h,0feh,002h	;cc50
	defb 000h,000h,000h,000h,001h,001h,001h,002h,000h,080h,080h,080h,000h,000h,000h,020h	;cc60
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cc70
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cc80
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cc90
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,080h,0feh,080h	;cca0
	defb 000h,07fh,049h,049h,07fh,049h,049h,07fh,000h,07eh,002h,004h,028h,010h,07fh,009h	;ccb0
	defb 003h,03ch,004h,004h,004h,07fh,004h,00ch,002h,002h,022h,022h,022h,0a2h,022h,022h	;ccc0
	defb 000h,000h,01fh,000h,000h,07fh,004h,002h,080h,080h,0fch,080h,080h,0ffh,010h,010h	;ccd0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cce0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ccf0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cd00
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cd10
	defb 000h,000h,000h,000h,000h,003h,01ch,000h,008h,010h,010h,020h,0c0h,000h,000h,000h	;cd20
	defb 010h,010h,010h,010h,010h,01fh,000h,000h,004h,004h,004h,004h,004h,0fch,000h,000h	;cd30
	defb 000h,000h,000h,000h,000h,001h,00eh,000h,008h,010h,010h,020h,040h,080h,000h,000h	;cd40
	defb 000h,000h,000h,000h,000h,000h,007h,000h,002h,004h,004h,008h,030h,0c0h,000h,000h	;cd50
	defb 002h,004h,004h,008h,008h,03fh,000h,000h,010h,008h,008h,00ch,074h,082h,002h,000h	;cd60
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cd70
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cd80
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cd90
	defb 000h,000h,000h,000h,000h,000h,07fh,000h,080h,080h,080h,080h,080h,080h,0ffh,000h	;cda0
	defb 008h,008h,03eh,008h,008h,00fh,078h,000h,00ah,008h,008h,008h,008h,008h,008h,038h	;cdb0
	defb 00eh,015h,024h,044h,004h,004h,004h,004h,022h,022h,022h,022h,002h,002h,002h,00eh	;cdc0
	defb 002h,07fh,000h,000h,01fh,000h,000h,000h,020h,0ffh,080h,080h,0fch,080h,080h,080h	;cdd0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cde0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cdf0

; Colaboracion: Shigeto Motoyama
credito_colaboracion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ce00
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ce10
	defb 010h,011h,010h,010h,010h,07ch,011h,010h,020h,0feh,022h,022h,042h,082h,00ch,000h	;ce20
	defb 001h,001h,001h,001h,07fh,001h,001h,001h,000h,000h,000h,000h,0feh,002h,002h,002h	;ce30
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ce40
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ce50
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ce60
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ce70
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ce80
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ce90
	defb 000h,000h,000h,07fh,000h,001h,002h,002h,080h,080h,080h,0ffh,080h,0c0h,0a0h,0a0h	;cea0
	defb 000h,000h,000h,000h,020h,020h,020h,020h,080h,080h,080h,080h,082h,082h,082h,082h	;ceb0
	defb 000h,01fh,000h,07fh,000h,01fh,010h,010h,01ch,0e0h,080h,0ffh,080h,0fch,084h,084h	;cec0
	defb 000h,000h,000h,001h,001h,001h,002h,002h,080h,080h,080h,040h,040h,040h,020h,020h	;ced0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cee0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cef0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cf00
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cf10
	defb 011h,017h,011h,011h,012h,012h,014h,015h,004h,0dfh,045h,045h,049h,049h,051h,096h	;cf20
	defb 002h,002h,004h,004h,008h,010h,020h,040h,002h,002h,002h,002h,002h,002h,004h,038h	;cf30
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cf40
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cf50
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cf60
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cf70
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cf80
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cf90
	defb 004h,008h,008h,010h,027h,040h,000h,000h,090h,088h,088h,084h,0f2h,081h,080h,080h	;cfa0
	defb 020h,020h,020h,020h,020h,020h,03fh,000h,082h,082h,082h,082h,082h,082h,0feh,000h	;cfb0
	defb 01fh,010h,010h,01fh,000h,01fh,000h,07fh,0fch,084h,084h,0fch,080h,0fch,080h,0ffh	;cfc0
	defb 002h,004h,004h,008h,008h,010h,020h,040h,020h,010h,010h,008h,008h,004h,002h,001h	;cfd0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cfe0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;cff0

; La ultima imagen, seis lineas de 32 caracteres
imagen_final:
	defb 000h,000h,004h,003h,000h,000h,000h,000h,000h,000h,018h,0e0h,040h,080h,000h,000h	;d000
	defb 000h,000h,001h,006h,008h,010h,010h,021h,000h,000h,0e0h,098h,084h,082h,082h,002h	;d010
	defb 004h,004h,024h,024h,03fh,024h,044h,005h,020h,020h,020h,07fh,055h,055h,095h,025h	;d020
	defb 03ch,001h,000h,07eh,000h,000h,03ch,000h,000h,0ffh,010h,010h,0feh,022h,022h,042h	;d030
	defb 000h,000h,020h,010h,012h,011h,010h,020h,000h,020h,010h,012h,01ch,0f0h,010h,010h	;d040
	defb 000h,000h,000h,03fh,000h,000h,000h,000h,000h,000h,000h,0fch,004h,004h,004h,008h	;d050
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,020h,020h	;d060
	defb 000h,001h,001h,001h,002h,002h,004h,018h,000h,000h,000h,0fch,004h,004h,004h,008h	;d070
	defb 000h,01ch,003h,000h,000h,000h,01ch,003h,000h,000h,000h,000h,002h,002h,002h,004h	;d080
	defb 000h,000h,000h,000h,000h,01fh,000h,000h,000h,000h,000h,000h,000h,0e0h,020h,020h	;d090
	defb 000h,000h,018h,006h,001h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,002h	;d0a0
	defb 000h,000h,000h,023h,01ch,000h,000h,000h,000h,000h,07eh,098h,022h,041h,088h,084h	;d0b0
	defb 000h,002h,001h,011h,00fh,002h,002h,007h,000h,000h,008h,070h,080h,000h,0f0h,04ch	;d0c0
	defb 000h,008h,004h,004h,009h,009h,00ah,00ah,000h,000h,060h,090h,008h,008h,008h,008h	;d0d0
	defb 01fh,000h,021h,012h,00ch,008h,017h,060h,088h,090h,062h,024h,018h,008h,0f4h,003h	;d0e0
	defb 010h,010h,010h,010h,07ch,010h,010h,013h,000h,0feh,082h,0feh,082h,0feh,000h,0ffh	;d0f0
	defb 000h,008h,010h,010h,00ch,003h,000h,000h,000h,000h,000h,000h,004h,0f8h,000h,000h	;d100
	defb 021h,021h,022h,012h,00ch,000h,000h,000h,002h,002h,004h,004h,018h,0e0h,000h,000h	;d110
	defb 004h,005h,00eh,034h,005h,004h,004h,004h,025h,029h,049h,089h,011h,021h,041h,086h	;d120
	defb 001h,03ch,000h,07ch,044h,044h,044h,07ch,0ffh,000h,000h,0feh,082h,082h,082h,0feh	;d130
	defb 020h,020h,020h,028h,029h,031h,010h,000h,010h,008h,008h,0f8h,00ch,00ah,0f0h,000h	;d140
	defb 000h,000h,000h,000h,000h,003h,01ch,000h,008h,010h,010h,020h,0c0h,000h,000h,000h	;d150
	defb 000h,001h,006h,038h,000h,000h,000h,000h,040h,080h,080h,080h,080h,080h,080h,000h	;d160
	defb 000h,000h,000h,000h,000h,001h,00eh,000h,008h,010h,010h,020h,040h,080h,000h,000h	;d170
	defb 000h,000h,000h,000h,000h,001h,01eh,000h,004h,004h,008h,010h,060h,080h,000h,000h	;d180
	defb 000h,00fh,000h,000h,000h,01fh,000h,000h,020h,0e0h,020h,020h,020h,0e0h,000h,000h	;d190
	defb 000h,000h,000h,000h,000h,001h,00eh,000h,004h,004h,008h,010h,060h,080h,000h,000h	;d1a0
	defb 001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,080h,07ch,000h,000h	;d1b0
	defb 00ah,012h,011h,021h,026h,018h,000h,000h,042h,042h,082h,082h,004h,018h,0e0h,000h	;d1c0
	defb 00ah,00ch,004h,000h,000h,000h,003h,000h,008h,008h,010h,010h,020h,0c0h,000h,000h	;d1d0
	defb 000h,00fh,008h,008h,00fh,002h,002h,07fh,000h,0f8h,008h,008h,0f8h,020h,020h,0ffh	;d1e0
	defb 010h,014h,019h,032h,044h,000h,001h,000h,080h,080h,0ffh,025h,045h,089h,011h,026h	;d1f0
	defb 000h,001h,000h,040h,03fh,000h,000h,007h,000h,080h,040h,07eh,0c0h,040h,040h,0c0h	;d200
	defb 000h,000h,008h,007h,000h,000h,001h,003h,000h,000h,0f0h,020h,040h,080h,000h,0f0h	;d210
	defb 004h,005h,009h,009h,011h,011h,029h,049h,000h,0ffh,001h,011h,011h,0ffh,011h,011h	;d220
	defb 000h,000h,000h,001h,001h,001h,002h,002h,080h,080h,080h,040h,040h,040h,020h,020h	;d230
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d240
	defb 000h,03fh,020h,020h,020h,020h,02fh,020h,000h,0feh,002h,022h,022h,022h,0fah,022h	;d250
	defb 008h,008h,008h,017h,010h,020h,050h,010h,020h,020h,020h,0ffh,020h,070h,0a8h,0a8h	;d260
	defb 010h,01fh,028h,044h,000h,01fh,000h,000h,020h,03fh,048h,084h,080h,0fch,080h,080h	;d270
	defb 000h,000h,001h,006h,008h,010h,010h,021h,000h,000h,0e0h,098h,084h,082h,082h,002h	;d280
	defb 001h,001h,003h,004h,01ch,062h,001h,000h,000h,000h,0f8h,008h,010h,020h,040h,080h	;d290
	defb 006h,038h,008h,008h,008h,07eh,009h,018h,040h,040h,040h,0ffh,090h,090h,010h,010h	;d2a0
	defb 000h,000h,020h,010h,012h,011h,010h,020h,000h,020h,010h,012h,01ch,0f0h,010h,010h	;d2b0
	defb 000h,001h,000h,040h,03fh,000h,000h,007h,000h,080h,040h,07eh,0c0h,040h,040h,0c0h	;d2c0
	defb 000h,000h,000h,000h,003h,004h,008h,050h,000h,004h,002h,010h,008h,080h,040h,040h	;d2d0
	defb 000h,000h,000h,023h,01ch,000h,000h,000h,000h,000h,07eh,098h,020h,040h,080h,080h	;d2e0
	defb 008h,008h,07fh,011h,011h,021h,046h,000h,000h,07eh,042h,042h,042h,042h,07eh,080h	;d2f0
	defb 008h,008h,007h,000h,000h,003h,00ch,000h,040h,040h,0c0h,040h,080h,000h,000h,000h	;d300
	defb 006h,008h,010h,001h,002h,002h,001h,000h,008h,004h,004h,0c4h,024h,028h,0f0h,000h	;d310
	defb 009h,009h,009h,009h,009h,009h,009h,009h,07dh,045h,045h,045h,045h,07dh,001h,0ffh	;d320
	defb 002h,004h,004h,008h,008h,010h,020h,040h,020h,010h,010h,008h,008h,004h,002h,001h	;d330
	defb 000h,000h,000h,000h,020h,010h,008h,004h,000h,000h,000h,000h,000h,000h,000h,000h	;d340
	defb 024h,022h,021h,020h,020h,020h,020h,03fh,022h,022h,022h,022h,022h,0e2h,002h,0feh	;d350
	defb 010h,011h,011h,012h,014h,010h,010h,010h,0a8h,024h,024h,022h,0f9h,020h,020h,020h	;d360
	defb 07fh,000h,000h,03fh,000h,008h,004h,000h,0ffh,010h,010h,0feh,010h,010h,010h,070h	;d370
	defb 021h,021h,022h,012h,00ch,000h,000h,000h,002h,002h,004h,004h,018h,0e0h,000h,000h	;d380
	defb 003h,00ch,033h,002h,002h,002h,002h,003h,000h,000h,0feh,002h,002h,002h,002h,0feh	;d390
	defb 01ch,02ah,028h,048h,009h,00ah,008h,008h,054h,054h,092h,092h,011h,010h,010h,030h	;d3a0
	defb 020h,020h,020h,028h,029h,031h,010h,000h,010h,008h,008h,0f8h,00ch,00ah,0f0h,000h	;d3b0
	defb 008h,008h,007h,000h,000h,003h,00ch,000h,040h,040h,0c0h,040h,080h,000h,000h,000h	;d3c0
	defb 020h,000h,000h,000h,000h,000h,000h,000h,020h,010h,010h,008h,006h,000h,000h,000h	;d3d0
	defb 001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,080h,07ch,000h,000h	;d3e0
	defb 000h,07fh,001h,002h,004h,018h,060h,000h,080h,0ffh,0c0h,0a0h,090h,08ch,083h,080h	;d3f0
	defb 000h,000h,07fh,042h,042h,004h,004h,008h,080h,080h,0ffh,041h,041h,040h,042h,03ch	;d400
	defb 000h,000h,001h,006h,008h,010h,010h,021h,000h,000h,0e0h,098h,084h,082h,082h,002h	;d410
	defb 000h,002h,001h,001h,011h,00fh,002h,012h,000h,000h,000h,000h,000h,0c0h,008h,004h	;d420
	defb 000h,000h,001h,006h,008h,010h,010h,021h,000h,000h,0e0h,098h,084h,082h,082h,002h	;d430
	defb 000h,000h,000h,023h,01ch,000h,000h,000h,000h,000h,07eh,098h,022h,041h,088h,084h	;d440
	defb 000h,001h,000h,040h,03fh,000h,000h,007h,000h,080h,040h,07eh,0c0h,040h,040h,0c0h	;d450
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d460
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d470
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d480
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d490
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d4a0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d4b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d4c0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d4d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d4e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d4f0
	defb 030h,000h,01fh,000h,000h,000h,000h,07fh,000h,000h,0fch,080h,080h,080h,080h,0ffh	;d500
	defb 021h,021h,022h,012h,00ch,000h,000h,000h,002h,002h,004h,004h,018h,0e0h,000h,000h	;d510
	defb 022h,01fh,004h,004h,004h,002h,001h,000h,042h,082h,002h,004h,004h,008h,0f0h,000h	;d520
	defb 021h,021h,022h,012h,00ch,000h,000h,000h,002h,002h,004h,004h,018h,0e0h,000h,000h	;d530
	defb 001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,080h,07ch,000h,000h	;d540
	defb 008h,008h,007h,000h,000h,003h,00ch,000h,040h,040h,0c0h,040h,080h,000h,000h,000h	;d550
	defb 000h,000h,000h,01ch,022h,022h,022h,01ch,000h,000h,000h,000h,000h,000h,000h,000h	;d560
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d570
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d580
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d590
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d5a0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d5b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d5c0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d5d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d5e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d5f0

; La letra de fin, en cuatro caracteres
letra_fin:
	defb 000h,000h,07fh,040h,040h,00fh,000h,000h,080h,080h,0ffh,001h,001h,0f8h,000h,000h	;d600
	defb 07fh,002h,002h,004h,004h,008h,010h,060h,0ffh,040h,040h,040h,041h,041h,041h,03eh	;d610

; Memoria del autor: un pedazo del MSX-DOS, con sus mensajes, y el cargador en BASIC
resto_4:
	defb 000h,002h,001h,001h,011h,00fh,002h,012h,000h,000h,000h,000h,000h,0c0h,008h,004h	;d620
	defb 000h,000h,001h,006h,008h,010h,010h,021h,000h,000h,0e0h,098h,084h,082h,082h,002h	;d630
	defb 000h,000h,000h,023h,01ch,000h,000h,000h,000h,000h,07eh,098h,022h,041h,088h,084h	;d640
	defb 000h,001h,000h,040h,03fh,000h,000h,007h,000h,080h,040h,07eh,0c0h,040h,040h,0c0h	;d650
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d660
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d670
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d680
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d690
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d6a0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d6b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d6c0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d6d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d6e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d6f0
	defb 030h,000h,01fh,000h,000h,000h,000h,07fh,000h,000h,0fch,080h,080h,080h,080h,0ffh	;d700
	defb 021h,021h,022h,012h,00ch,000h,000h,000h,002h,002h,004h,004h,018h,0e0h,000h,000h	;d710
	defb 022h,01fh,004h,004h,004h,002h,001h,000h,042h,082h,002h,004h,004h,008h,0f0h,000h	;d720
	defb 021h,021h,022h,012h,00ch,000h,000h,000h,002h,002h,004h,004h,018h,0e0h,000h,000h	;d730
	defb 001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,080h,07ch,000h,000h	;d740
	defb 008h,008h,007h,000h,000h,003h,00ch,000h,040h,040h,0c0h,040h,080h,000h,000h,000h	;d750
	defb 000h,000h,000h,01ch,022h,022h,022h,01ch,000h,000h,000h,000h,000h,000h,000h,000h	;d760
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d770
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d780
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d790
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d7a0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d7b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d7c0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d7d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d7e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;d7f0
	defb 000h,000h,07fh,040h,040h,00fh,000h,000h,080h,080h,0ffh,001h,001h,0f8h,000h,000h	;d800
	defb 07fh,002h,002h,004h,004h,008h,010h,060h,0ffh,040h,040h,040h,041h,041h,041h,03eh	;d810
	defb 0feh,007h,0c2h,0dfh,067h,07dh,0e6h,03eh,0f6h,080h,000h,002h,07dh,0cdh,0b4h,070h	;d820
	defb 0f6h,040h,04fh,02ah,0feh,0a5h,07eh,023h,066h,06fh,01eh,03dh,0cdh,062h,04ah,0c1h	;d830
	defb 0f1h,0cdh,0fah,043h,022h,0f4h,0a5h,0e1h,0e5h,001h,008h,000h,009h,07eh,0e1h,0e5h	;d840
	defb 0feh,057h,0c2h,008h,068h,0e5h,021h,000h,000h,0cdh,0b7h,043h,021h,000h,000h,0cdh	;d850
	defb 0b7h,043h,0e1h,0cdh,0b7h,043h,0c3h,049h,068h,02ah,096h,0a9h,001h,0fah,0ffh,009h	;d860
	defb 0ebh,02ah,09ah,0a9h,07bh,095h,07ah,09ch,0dah,049h,068h,02ah,000h,0a6h,04dh,044h	;d870
	defb 021h,002h,000h,019h,0d5h,011h,060h,0a9h,0cdh,0ddh,04fh,02ah,0fah,0a5h,001h,006h	;d880
	defb 000h,009h,0ebh,02ah,0f4h,0a5h,0ebh,07eh,0b3h,04fh,023h,07eh,0b2h,047h,0e1h,07eh	;d890
	defb 0b1h,077h,023h,07eh,0b0h,077h,02bh,0c3h,00bh,068h,0e1h,023h,023h,05eh,023h,056h	;d8a0
	defb 0ebh,022h,0fah,0a5h,0ebh,0c3h,054h,066h,0d1h,0c3h,038h,066h,03ah,002h,0a6h,0c9h	;d8b0
	defb 0afh,032h,005h,0a6h,021h,000h,000h,022h,00ah,0a6h,02ah,086h,0a9h,0ebh,021h,0e8h	;d8c0
	defb 0ffh,019h,0ebh,02ah,084h,0a9h,07bh,095h,07ah,09ch,0dah,05eh,069h,021h,002h,000h	;d8d0
	defb 019h,07eh,023h,066h,06fh,022h,006h,0a6h,0d5h,05dh,054h,023h,023h,023h,023h,07eh	;d8e0
	defb 0e6h,080h,0cah,05ah,069h,0d5h,02ah,00ah,0a6h,022h,00ah,0a6h,07dh,0b4h,0cah,0c6h	;d8f0
	defb 068h,0e5h,02ah,006h,0a6h,0ebh,0e1h,0e5h,001h,00ch,000h,009h,07eh,023h,066h,06fh	;d900
	defb 0cdh,08dh,04fh,0ebh,0c1h,021h,00dh,0e3h,0aah,086h,028h,002h,09fh,0e2h,06ch,0e3h	;d910
	defb 009h,0c9h,048h,0d7h,06fh,0d4h,062h,000h,038h,05bh,000h,0c7h,07eh,02ah,00ah,0a6h	;d920
	defb 04dh,044h,0feh,061h,0cah,0deh,068h,0feh,060h,0cah,0f6h,068h,0c3h,04ch,069h,021h	;d930
	defb 00ch,000h,019h,036h,000h,023h,036h,000h,021h,00eh,000h,019h,071h,023h,070h,0ebh	;d940
	defb 022h,00ah,0a6h,0ebh,0c3h,04ch,069h,021h,00eh,000h,019h,0c5h,07eh,023h,066h,06fh	;d950
	defb 022h,008h,0a6h,001h,00ch,000h,009h,0c1h,07eh,023h,0b6h,0c2h,04ch,069h,02ah,008h	;d960
	defb 0a6h,079h,0bdh,0c2h,017h,069h,078h,0bch,0cah,02dh,069h,021h,00ch,000h,009h,036h	;d970
	defb 0feh,023h,036h,0ffh,021h,00eh,000h,009h,04eh,023h,046h,0c3h,00dh,069h,0e5h,001h	;d980
	defb 00eh,000h,009h,04eh,023h,046h,069h,060h,022h,00ah,0a6h,021h,008h,000h,019h,036h	;d990
	defb 056h,0e1h,001h,008h,000h,009h,036h,057h,03eh,001h,032h,005h,0a6h,021h,002h,000h	;d9a0
	defb 019h,07eh,023h,066h,06fh,022h,006h,0a6h,0c3h,088h,068h,0d1h,0c3h,06dh,068h,03ah	;d9b0
	defb 005h,0a6h,0c9h,032h,00ch,0a6h,0cdh,0e3h,059h,02ah,084h,0a9h,0ebh,02ah,086h,0a9h	;d9c0
	defb 07bh,095h,07ah,09ch,0d0h,06bh,062h,0d5h,05eh,023h,056h,0ebh,022h,00dh,0a6h,0ebh	;d9d0
	defb 021h,004h,000h,019h,07eh,0e6h,080h,0cah,0eah,069h,021h,008h,000h,019h,07eh,0d5h	;d9e0
	defb 0feh,05ch,0cah,09eh,069h,021h,008h,000h,019h,07eh,0feh,061h,0c2h,0deh,069h,021h	;d9f0
	defb 000h,000h,000h,000h,000h,000h,0c3h,0b9h,0dbh,09bh,0dah,09bh,0dah,09bh,0dah,09bh	;da00
	defb 0dah,008h,0dbh,000h,0c7h,024h,008h,0fch,02fh,000h,001h,000h,000h,000h,000h,000h	;da10
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da20
	defb 041h,055h,054h,04fh,045h,058h,045h,043h,042h,041h,054h,000h,000h,000h,000h,000h	;da30
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da40
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da50
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da60
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da70
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;da80
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c6h,041h,0cbh,079h,020h	;da90
	defb 05bh,032h,0aah,0ddh,021h,051h,0ddh,011h,09ch,0ddh,079h,0cbh,047h,001h,004h,000h	;daa0
	defb 028h,003h,021h,055h,0ddh,0edh,0b0h,0feh,00ah,011h,075h,0ddh,0f5h,028h,011h,0e6h	;dab0
	defb 0feh,011h,059h,0ddh,028h,00ah,0feh,002h,011h,069h,0ddh,028h,003h,011h,08eh,0ddh	;dac0
	defb 0cdh,0c9h,0f1h,011h,095h,0ddh,0cdh,0c9h,0f1h,0f1h,00eh,002h,0c8h,011h,0aeh,0ddh	;dad0
	defb 0cdh,0c9h,0f1h,0cdh,045h,054h,0f5h,0cdh,083h,051h,0f1h,0e6h,05fh,00eh,000h,0feh	;dae0
	defb 049h,0c8h,00ch,0feh,052h,0c8h,00ch,0feh,041h,0c8h,018h,0e1h,032h,04dh,0ddh,011h	;daf0
	defb 03ch,0ddh,0cdh,0c9h,0f1h,00eh,002h,0c9h,0cdh,068h,0f3h,0fbh,031h,000h,0e0h,03eh	;db00
	defb 003h,0cdh,05dh,053h,03ah,019h,0dah,0b7h,028h,017h,011h,0d9h,0dch,0cdh,0c9h,0f1h	;db10
	defb 0cdh,045h,054h,0e6h,05fh,0feh,04eh,028h,008h,0feh,059h,020h,0edh,0afh,032h,019h	;db20
	defb 0dah,0cdh,06bh,0f3h,0fbh,0c3h,000h,000h,031h,000h,0e0h,0cdh,068h,0f3h,0fbh,021h	;db30
	defb 003h,0e0h,022h,001h,000h,021h,006h,0dah,022h,006h,000h,03eh,0c3h,032h,000h,000h	;db40
	defb 032h,005h,000h,0cdh,0a9h,050h,02ah,013h,0dah,0edh,04bh,015h,0dah,011h,000h,000h	;db50
	defb 07eh,023h,083h,05fh,07eh,023h,08ah,057h,00bh,078h,0b1h,020h,0f3h,02ah,017h,0dah	;db60
	defb 0edh,052h,020h,008h,02ah,013h,0dah,0cdh,06bh,0f3h,0fbh,0e9h,011h,05bh,0e0h,0cdh	;db70
	defb 062h,044h,0b7h,028h,00bh,011h,0f8h,0dch,0cdh,0c9h,0f1h,0cdh,04eh,054h,018h,0ech	;db80
	defb 021h,000h,000h,022h,07ch,0e0h,022h,07eh,0e0h,023h,022h,069h,0e0h,021h,000h,001h	;db90
	defb 022h,03dh,0f2h,011h,05bh,0e0h,021h,000h,0d9h,0cdh,0b2h,047h,0b7h,028h,0d6h,0cdh	;dba0
	defb 06bh,0f3h,0fbh,0c3h,000h,001h,0afh,047h,0c9h,03eh,001h,032h,006h,0f3h,079h,0feh	;dbb0
	defb 031h,030h,0f3h,0edh,073h,004h,0f3h,031h,000h,0e0h,0feh,011h,020h,004h,0edh,053h	;dbc0
	defb 007h,0f3h,0feh,012h,020h,004h,0edh,05bh,007h,0f3h,0e5h,021h,012h,0dch,0e3h,0e5h	;dbd0
	defb 021h,046h,0dch,006h,000h,009h,009h,009h,07eh,023h,046h,023h,066h,068h,0e3h,032h	;dbe0
	defb 0c5h,0ddh,0b7h,028h,018h,0e5h,0ebh,022h,0c6h,0ddh,011h,0c8h,0ddh,006h,000h,04fh	;dbf0
	defb 03ch,020h,004h,07eh,04fh,003h,003h,0edh,0b0h,0e1h,011h,0c8h,0ddh,0cdh,068h,0f3h	;dc00
	defb 0fbh,0c9h,0f5h,0cdh,06bh,0f3h,0fbh,03ah,0c5h,0ddh,0b7h,028h,015h,04fh,006h,000h	;dc10
	defb 0e5h,0edh,05bh,0c6h,0ddh,021h,0c8h,0ddh,03ch,020h,004h,01ah,04fh,003h,003h,0edh	;dc20
	defb 0b0h,0e1h,03ah,006h,0f3h,0b7h,028h,008h,0f1h,06fh,060h,0edh,07bh,004h,0f3h,0c9h	;dc30
	defb 0f1h,0edh,07bh,004h,0f3h,0c9h,000h,000h,000h,000h,045h,054h,000h,0a7h,053h,000h	;dc40
	defb 06eh,054h,000h,074h,054h,000h,065h,054h,000h,054h,054h,000h,062h,054h,000h,04eh	;dc50
	defb 054h,000h,0c9h,0f1h,0ffh,0e0h,050h,000h,03ch,054h,000h,0efh,041h,000h,09fh,050h	;dc60
	defb 000h,0d5h,050h,020h,062h,044h,020h,06fh,045h,00fh,0b8h,04fh,00fh,006h,050h,020h	;dc70
	defb 06ch,043h,021h,075h,047h,021h,07dh,047h,020h,01dh,046h,020h,092h,043h,000h,04eh	;dc80
	defb 050h,000h,0c4h,050h,000h,058h,050h,000h,05dh,050h,000h,0b6h,0dbh,000h,0b6h,0dbh	;dc90
	defb 000h,0b6h,0dbh,000h,0b6h,0dbh,000h,0b6h,0dbh,024h,088h,047h,024h,093h,047h,024h	;dca0
	defb 01eh,050h,024h,0c8h,050h,000h,0b6h,0dbh,025h,0beh,047h,025h,0b2h,047h,024h,0d1h	;dcb0
	defb 047h,000h,0b6h,0dbh,000h,03ch,055h,000h,052h,055h,000h,0dbh,055h,000h,0e6h,055h	;dcc0
	defb 000h,0ffh,055h,000h,0bah,046h,000h,020h,047h,00dh,00ah,054h,065h,072h,06dh,069h	;dcd0
	defb 06eh,061h,074h,065h,020h,062h,061h,074h,063h,068h,020h,066h,069h,06ch,065h,020h	;dce0
	defb 028h,059h,02fh,04eh,029h,03fh,020h,024h,00dh,00ah,049h,06eh,073h,065h,072h,074h	;dcf0
	defb 020h,044h,04fh,053h,020h,064h,069h,073h,06bh,020h,069h,06eh,020h,064h,065h,066h	;dd00
	defb 061h,075h,06ch,074h,020h,064h,072h,069h,076h,065h,00dh,00ah,061h,06eh,064h,020h	;dd10
	defb 073h,074h,072h,069h,06bh,065h,020h,061h,06eh,079h,020h,06bh,065h,079h,020h,077h	;dd20
	defb 068h,065h,06eh,020h,072h,065h,061h,064h,079h,00dh,00ah,024h,00dh,00ah,042h,061h	;dd30
	defb 064h,020h,046h,041h,054h,02ch,020h,064h,072h,069h,076h,065h,020h,041h,00dh,00ah	;dd40
	defb 024h,072h,065h,061h,064h,077h,072h,069h,074h,00dh,00ah,057h,072h,069h,074h,065h	;dd50
	defb 020h,070h,072h,06fh,074h,065h,063h,074h,024h,00dh,00ah,04eh,06fh,074h,020h,072h	;dd60
	defb 065h,061h,064h,079h,024h,00dh,00ah,055h,06eh,073h,075h,070h,070h,06fh,072h,074h	;dd70
	defb 065h,064h,020h,06dh,065h,064h,069h,061h,020h,074h,079h,070h,065h,024h,00dh,00ah	;dd80
	defb 044h,069h,073h,06bh,024h,020h,065h,072h,072h,06fh,072h,020h,072h,065h,061h,064h	;dd90
	defb 069h,06eh,067h,020h,064h,072h,069h,076h,065h,020h,041h,00dh,00ah,024h,041h,062h	;dda0
	defb 06fh,072h,074h,02ch,020h,052h,065h,074h,072h,079h,02ch,020h,049h,067h,06eh,06fh	;ddb0
	defb 072h,065h,03fh,020h,024h,000h,057h,0d7h,080h,005h,062h,061h,073h,069h,063h,00dh	;ddc0
	defb 0e1h,07bh,0b2h,0cah,03bh,067h,079h,0e6h,0c0h,0feh,0c0h,0c2h,015h,067h,021h,008h	;ddd0
	defb 000h,019h,036h,037h,0c3h,01bh,067h,021h,008h,000h,019h,036h,03dh,021h,00ah,000h	;dde0
	defb 019h,03ah,004h,0a6h,077h,021h,009h,000h,019h,0d5h,071h,02ah,0feh,0a5h,0cdh,0b2h	;ddf0
	defb 04ah,0e1h,0cdh,0a9h,048h,03eh,001h,032h,002h,0a6h,0c3h,0e6h,067h,0c5h,001h,008h	;de00
	defb 000h,009h,036h,054h,02ah,0feh,0a5h,022h,0feh,0a5h,001h,008h,000h,009h,036h,055h	;de10
	defb 03ah,004h,0a6h,0c1h,0c5h,02ah,0feh,0a5h,032h,004h,0a6h,0b9h,0cah,0a8h,067h,079h	;de20
	defb 0e6h,03fh,0feh,007h,0c2h,0a8h,067h,03ah,004h,0a6h,04fh,0e6h,001h,0cah,0a8h,067h	;de30
	defb 0c5h,0e5h,02ah,0f6h,0a5h,0ebh,079h,0e6h,03eh,0f6h,000h,000h,000h,000h,000h,000h	;de40
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de50
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de60
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de70
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de80
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;de90
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;dea0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;deb0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;dec0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;ded0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;dee0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e5h,05fh,0e5h,05fh,0e5h,05fh	;def0
	defb 0e5h,05fh,0b1h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h	;df00
	defb 010h,0a8h,047h,002h,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h	;df10
	defb 092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh,0fdh,092h,0f3h	;df20
	defb 010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,004h,0f3h,0c0h,004h,084h,002h,0c0h,0f1h	;df30
	defb 010h,002h,0a8h,0a8h,0f3h,008h,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h	;df40
	defb 092h,0f3h,010h,0a8h,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,042h,007h,092h,0f3h	;df50
	defb 010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h,0a0h	;df60
	defb 047h,002h,0c7h,0fch,080h,0a0h,004h,0f3h,0c0h,004h,084h,002h,08bh,0f3h,091h,0e2h	;df70
	defb 0a4h,0a0h,080h,0a0h,066h,0e0h,01dh,084h,0f3h,06bh,042h,000h,024h,06bh,01dh,084h	;df80
	defb 0dbh,062h,0f3h,062h,001h,046h,000h,000h,000h,000h,000h,000h,0e5h,05fh,0e5h,05fh	;df90
	defb 0b1h,05fh,026h,060h,042h,007h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h	;dfa0
	defb 008h,0f3h,05ch,00fh,09dh,00dh,001h,000h,03fh,001h,07fh,004h,0ech,0fbh,0e1h,0fbh	;dfb0
	defb 05eh,00dh,0e8h,00ch,09fh,000h,000h,000h,0a8h,0a8h,0fch,000h,003h,000h,09fh,000h	;dfc0
	defb 042h,001h,0ffh,000h,02ah,001h,00ah,008h,0a2h,00bh,085h,00dh,042h,00dh,081h,00ah	;dfd0
	defb 02bh,009h,0d3h,008h,042h,00dh,009h,00dh,047h,0d7h,00dh,0e3h,0aah,082h,06ch,002h	;dfe0
	defb 09fh,0e2h,06ch,0e3h,009h,0c9h,048h,0d7h,06fh,0d4h,062h,024h,016h,0dch,062h,024h	;dff0
	defb 0c3h,038h,0dbh,0c3h,038h,0dbh,0c3h,00fh,0e0h,0c3h,02ch,0e0h,0c3h,043h,0e0h,0edh	;e000
	defb 073h,004h,0f3h,031h,000h,0e0h,0cdh,068h,0f3h,0fbh,0cdh,034h,040h,0f5h,0cdh,06bh	;e010
	defb 0f3h,0fbh,0f1h,0edh,07bh,004h,0f3h,03eh,000h,0c8h,03dh,0c9h,0edh,073h,004h,0f3h	;e020
	defb 031h,000h,0e0h,0cdh,068h,0f3h,0fbh,0cdh,078h,040h,0cdh,06bh,0f3h,0fbh,0edh,07bh	;e030
	defb 004h,0f3h,0c9h,079h,0edh,073h,004h,0f3h,031h,000h,0e0h,0cdh,068h,0f3h,0fbh,0cdh	;e040
	defb 08fh,040h,0cdh,06bh,0f3h,0fbh,0edh,07bh,004h,0f3h,0c9h,000h,043h,04fh,04dh,04dh	;e050
	defb 041h,04eh,066h,0e0h,06fh,0e1h,000h,091h,0e2h,0ffh,000h,080h,000h,000h,000h,0ffh	;e060
	defb 014h,080h,064h,000h,03ah,08fh,0e6h,053h,041h,056h,045h,022h,04ch,04fh,041h,044h	;e070
	defb 045h,052h,000h,021h,080h,06eh,000h,092h,020h,00fh,014h,02ch,00ch,0ffh,0a5h,000h	;e080
	defb 03dh,080h,078h,000h,0c5h,020h,012h,03ah,0a0h,020h,00fh,01eh,03ah,0bdh,020h,00fh	;e090
	defb 00fh,02ch,012h,02ch,012h,03ah,09fh,03ah,0cch,020h,0ebh,000h,04ch,080h,082h,000h	;e0a0
	defb 0cfh,022h,046h,04fh,04eh,054h,02eh,04fh,042h,04ah,000h,069h,080h,08ch,000h,0c9h	;e0b0
	defb 028h,018h,029h,0efh,011h,03ah,0c9h,028h,016h,029h,0efh,00ch,000h,008h,03ah,0c9h	;e0c0
	defb 028h,017h,029h,0efh,00ch,000h,00bh,000h,071h,080h,096h,000h,0c5h,020h,012h,000h	;e0d0
	defb 077h,080h,0a0h,000h,08ch,000h,089h,080h,0aah,000h,082h,020h,049h,0efh,00ch,000h	;e0e0
	defb 0b0h,020h,0d9h,020h,00ch,00ch,0b0h,000h,0a3h,080h,0b4h,000h,020h,087h,020h,044h	;e0f0
	defb 024h,03ah,098h,020h,049h,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h	;e100
	defb 029h,000h,0a9h,080h,0beh,000h,083h,000h,0bch,080h,0c8h,000h,097h,020h,0ddh,0efh	;e110
	defb 00ch,000h,0b0h,03ah,041h,0efh,0ddh,028h,011h,029h,000h,0c4h,080h,0d2h,000h,03ah	;e120
	defb 08fh,0e6h,000h,0e5h,080h,0dch,000h,0d8h,020h,016h,02ch,01ah,03ah,091h,022h,04ch	;e130
	defb 04fh,047h,020h,049h,04eh,020h,053h,04fh,046h,054h,020h,050h,052h,045h,053h,045h	;e140
	defb 04eh,054h,053h,000h,009h,081h,0e6h,000h,091h,020h,0dfh,014h,029h,03bh,022h,04fh	;e150
	defb 048h,04fh,054h,053h,055h,04bh,055h,020h,04eh,049h,020h,04bh,049h,059h,055h,000h	;e160
	defb 05fh,0b1h,05fh,026h,060h,042h,000h,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h	;e170
	defb 0a8h,008h,0f3h,04dh,0fdh,092h,0f3h,010h,0a8h,047h,002h,0c7h,0fch,080h,0a8h,004h	;e180
	defb 0f3h,0c0h,004h,084h,002h,038h,000h,000h,000h,0a8h,0a8h,0fch,000h,003h,000h,038h	;e190
	defb 000h,054h,0aah,0fch,000h,003h,000h,0b7h,000h,092h,0f3h,054h,0aah,0d6h,0e1h,0fdh	;e1a0
	defb 0e5h,0ddh,0e5h,0e5h,0d5h,0c5h,0f5h,0d9h,008h,0f5h,0e5h,02ah,0d8h,0e1h,07dh,0b4h	;e1b0
	defb 0e1h,0ddh,021h,038h,000h,0fdh,02ah,0c0h,0fch,020h,023h,0f1h,0edh,073h,0d8h,0e1h	;e1c0
	defb 031h,0afh,0e1h,0cdh,01ch,000h,0f3h,031h,000h,000h,0e5h,021h,000h,000h,022h,0d8h	;e1d0
	defb 0e1h,0e1h,008h,0d9h,0f1h,0c1h,0d1h,0e1h,0ddh,0e1h,0fdh,0e1h,0fbh,0c9h,0f1h,0cdh	;e1e0
	defb 01ch,000h,018h,0eeh,0cdh,0c2h,0e2h,0fah,004h,0e2h,0dbh,0a8h,057h,0a1h,0b0h,0cdh	;e1f0
	defb 080h,0f3h,07bh,0c9h,0cdh,011h,0e3h,0cah,01ah,0e3h,0e5h,0cdh,0e7h,0e2h,0e3h,0c5h	;e200
	defb 0cdh,0f4h,0e1h,018h,021h,0d5h,0cdh,0c2h,0e2h,0fah,025h,0e2h,0d1h,0dbh,0a8h,057h	;e210
	defb 0a1h,0b0h,0c3h,085h,0f3h,0cdh,011h,0e3h,0cah,020h,0e3h,0e3h,0e5h,0cdh,0e7h,0e2h	;e220
	defb 0d1h,0e3h,0c5h,0cdh,015h,0e2h,0c1h,0e3h,0f5h,078h,0e6h,03fh,0b1h,0cdh,046h,000h	;e230
	defb 0f1h,0e1h,0c9h,0e3h,0f5h,0d5h,07eh,0f5h,0fdh,0e1h,023h,05eh,023h,056h,023h,0d5h	;e240
	defb 0ddh,0e1h,0d1h,0f1h,0e3h,0d9h,008h,0fdh,0e5h,0f1h,0ddh,0e5h,0e1h,0cdh,0c2h,0e2h	;e250
	defb 0fah,06ch,0e2h,0dbh,0a8h,0f5h,0a1h,0b0h,0d9h,0c3h,08ch,0f3h,0cdh,011h,0e3h,0cah	;e260
	defb 028h,0e3h,0cdh,0e7h,0e2h,0f5h,0fdh,0e1h,07ah,0feh,009h,0d2h,0c9h,06eh,0f7h,086h	;e270
	defb 0a7h,06ah,0e5h,0c3h,0f4h,06eh,07ah,0feh,009h,0d2h,095h,06eh,0f7h,086h,0e7h,069h	;e280
	defb 0c9h,000h,06fh,068h,06fh,073h,061h,076h,065h,072h,06fh,062h,06ah,000h,000h,001h	;e290
	defb 000h,068h,000h,000h,000h,03dh,00bh,000h,000h,040h,03ch,00ch,001h,00ch,001h,000h	;e2a0
	defb 000h,000h,068h,000h,000h,000h,07dh,0a4h,0b2h,021h,0c5h,0fch,009h,077h,0e1h,079h	;e2b0
	defb 018h,0dah,0f3h,0f5h,07ch,007h,007h,0e6h,003h,05fh,01ch,03eh,0c0h,007h,007h,01dh	;e2c0
	defb 020h,0fbh,05fh,02fh,04fh,0f1h,0f5h,0e6h,003h,047h,004h,03eh,0abh,0c6h,055h,010h	;e2d0
	defb 0fch,057h,0a3h,047h,0f1h,0a7h,0c9h,0f5h,07ah,0e6h,0c0h,04fh,0f1h,0f5h,057h,0dbh	;e2e0
	defb 0a8h,047h,0e6h,03fh,0b1h,0f5h,07ah,00fh,00fh,0e6h,003h,057h,014h,03eh,0abh,0c6h	;e2f0
	defb 055h,015h,020h,0fbh,0a3h,057h,07bh,02fh,067h,0f1h,0cdh,03bh,000h,0f1h,0e6h,003h	;e300
	defb 0c9h,014h,015h,0c0h,047h,07bh,0feh,003h,078h,0c9h,0cdh,045h,0e3h,05eh,018h,005h	;e310
	defb 0d1h,0cdh,045h,0e3h,073h,078h,018h,02bh,0cdh,03dh,0e3h,0e5h,0c5h,008h,0d9h,0cdh	;e320
	defb 098h,0f3h,0d9h,008h,0c1h,0cdh,025h,0e3h,0e1h,070h,008h,0d9h,0c9h,0cdh,045h,0e3h	;e330
	defb 021h,0c5h,0fch,072h,0c9h,00fh,00fh,0e6h,003h,057h,03ah,0ffh,0ffh,02fh,047h,0e6h	;e340
	defb 0fch,0b2h,057h,032h,0ffh,0ffh,07bh,0c9h,018h,006h,0f5h,03ah,042h,0f3h,018h,004h	;e350
	defb 0f5h,03ah,048h,0f3h,0e5h,0d5h,0c5h,026h,040h,0cdh,024h,000h,0c1h,0d1h,0e1h,0f1h	;e360
	defb 0c9h,0f5h,0e5h,0d5h,0c5h,0cdh,02dh,040h,0f5h,026h,040h,03ah,042h,0f3h,0cdh,024h	;e370
	defb 000h,0f1h,0c1h,0d1h,0e1h,0edh,0b0h,0e5h,0d5h,0c5h,026h,040h,0cdh,024h,000h,0c1h	;e380
	defb 0d1h,0e1h,0f1h,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e390
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e3a0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e3b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e3c0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e3d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e3e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,052h	;e3f0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e400
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e410
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e420
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e430
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e440
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e450
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e460
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bfh	;e470
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e480
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,096h,0e0h,0ffh,0fbh,0c6h,05eh,04dh,059h,002h,001h,059h	;e490
	defb 0f3h,092h,0f3h,010h,0a0h,047h,002h,0c7h,0fch,080h,0a0h,000h,0f3h,0cfh,0feh,09dh	;e4a0
	defb 062h,023h,07dh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e4b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e4c0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e4d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e4e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h	;e4f0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e500
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e510
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e520
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e530
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e540
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e550
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e560
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,083h	;e570
	defb 0e5h,08ch,0e6h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh	;e580
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e590
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e5a0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e5b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e5c0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e5d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e5e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,032h	;e5f0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e600
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e610
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e620
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e630
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e640
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e650
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e660
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0beh	;e670
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	;e680
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e690
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e6a0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e6b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e6c0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e6d0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e6e0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,062h	;e6f0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e700
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e710
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e720
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e730
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e740
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e750
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	;e760
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh	;e770
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	;e780
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,0f8h,0ffh,0ffh,003h,040h,000h,0ffh,06fh,000h,007h	;e790
	defb 080h,000h,009h,0a0h,000h,00bh,0f0h,0ffh,00dh,0f0h,0ffh,00fh,000h,001h,011h,020h	;e7a0
	defb 001h,013h,040h,001h,015h,060h,001h,0ffh,08fh,001h,019h,0a0h,001h,01bh,0c0h,001h	;e7b0
	defb 01dh,0e0h,001h,01fh,0f0h,0ffh,021h,020h,002h,023h,040h,002h,025h,060h,002h,027h	;e7c0
	defb 0f0h,0ffh,029h,0a0h,002h,02bh,0c0h,002h,02dh,0e0h,002h,02fh,0f0h,0ffh,031h,020h	;e7d0
	defb 003h,033h,040h,003h,0fbh,060h,003h,037h,080h,003h,039h,0a0h,003h,03bh,0c0h,003h	;e7e0
	defb 0ffh,0efh,003h,03fh,000h,004h,041h,020h,004h,043h,040h,004h,045h,0f0h,0ffh,047h	;e7f0
