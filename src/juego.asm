; ==========================================================================
; WELLS & FARGO - MSX (Topo Soft) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
laf1ah:	equ 0x0af1a
lb3b5h:	equ 0x0b3b5

; ----------------------------------------------------------------------
; DATOS letras: De ocho por ocho, desde el espacio hasta la Z; las 34 a 47 son
;   el logotipo de Topo Soft
;   0x6000..0x61d8  (472 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07ch,044h,064h,064h,0d6h,0a2h,0f5h,0fdh	; 6000  ........|Ddd....
	defb 000h,000h,000h,030h,0cdh,0a0h,0f2h,0fah,000h,000h,000h,060h,09bh,040h,0e5h,0f5h	; 6010  ...0.......`.@..
	defb 000h,000h,000h,0c0h,030h,080h,0c8h,0f8h,081h,0c6h,02eh,02fh,017h,00bh,006h,001h	; 6020  ....0....../....
	defb 000h,002h,089h,033h,0c9h,0d2h,0a9h,0d2h,001h,085h,0ebh,0b0h,040h,080h,000h,000h	; 6030  ...3........@...
	defb 008h,090h,0f0h,0c0h,000h,000h,000h,005h,000h,000h,000h,080h,000h,080h,080h,0d0h	; 6040  ................
	defb 036h,075h,063h,000h,000h,000h,000h,000h,077h,062h,042h,000h,000h,000h,000h,000h	; 6050  6uc.....wbB.....
	defb 080h,080h,080h,000h,080h,000h,000h,000h,000h,000h,000h,000h,07ch,000h,000h,000h	; 6060  ............|...
	defb 000h,000h,000h,000h,000h,030h,030h,000h,03ch,062h,0ddh,000h,0d1h,0ddh,062h,03ch	; 6070  .....00.<b....b<
	defb 028h,06ch,04ch,054h,054h,064h,06ch,028h,018h,018h,038h,010h,008h,018h,018h,03ch	; 6080  (lLTTdl(..8....<
	defb 028h,06ch,04ch,00ch,018h,020h,06ch,07ch,06ch,06ch,048h,018h,004h,044h,06ch,028h	; 6090  (lL.. l|llH..Dl(
	defb 004h,008h,000h,024h,06ch,07eh,00ch,01eh,06ch,06ch,044h,078h,00ch,04ch,06ch,038h	; 60a0  ...$l~..llDx.Ll8
	defb 028h,06ch,044h,068h,06ch,064h,06ch,028h,06ch,06ch,044h,008h,010h,030h,020h,070h	; 60b0  (lDhldl(llD..0 p
	defb 028h,06ch,064h,028h,06ch,064h,06ch,028h,028h,06ch,04ch,06ch,02ch,044h,06ch,028h	; 60c0  (ld(ldl((lLl,Dl(
	defb 000h,030h,030h,000h,000h,030h,030h,000h,000h,06ch,0feh,0feh,0feh,07ch,038h,010h	; 60d0  .00..00..l...|8.
	defb 030h,030h,000h,030h,030h,030h,030h,030h,010h,010h,0feh,07ch,038h,038h,044h,000h	; 60e0  00.00000...|88D.
	defb 030h,030h,030h,030h,030h,000h,030h,030h,00fh,007h,07fh,0cdh,084h,084h,0cch,078h	; 60f0  00000.00.......x
	defb 00ch,018h,030h,07eh,00ch,018h,010h,020h,038h,038h,010h,028h,028h,07ch,0c6h,0c6h	; 6100  ..0~... 88.((|..
	defb 068h,06ch,024h,028h,024h,024h,06ch,068h,028h,06ch,064h,060h,060h,064h,06ch,028h	; 6110  hl$($$lh(ld``dl(
	defb 068h,06ch,024h,024h,024h,024h,06ch,068h,06ch,06ch,024h,030h,020h,024h,06ch,06ch	; 6120  hl$$$$lhll$0 $ll
	defb 06ch,06ch,024h,030h,020h,020h,070h,070h,028h,06ch,064h,060h,06ch,064h,06ch,02ch	; 6130  ll$0  pp(ld`ldl,
	defb 06eh,06eh,024h,02ch,024h,024h,06eh,06eh,038h,038h,010h,010h,010h,010h,038h,038h	; 6140  nn$,$$nn88....88
	defb 00eh,00eh,004h,004h,004h,044h,06ch,028h,070h,076h,024h,028h,028h,024h,076h,076h	; 6150  .....Dl(pv$(($vv
	defb 070h,070h,020h,020h,020h,020h,066h,076h,086h,0c6h,04ch,05ch,054h,044h,0eeh,0eeh	; 6160  pp    fv..L\TD..
	defb 046h,066h,034h,02ch,024h,024h,076h,076h,028h,06ch,064h,064h,064h,064h,06ch,028h	; 6170  Ff4,$$vv(lddddl(
	defb 068h,06ch,024h,02ch,028h,020h,070h,070h,028h,06ch,044h,044h,054h,04ch,06ch,02ch	; 6180  hl$,( pp(lDDTLl,
	defb 068h,06ch,024h,02ch,038h,028h,064h,066h,028h,068h,040h,068h,02ch,044h,06ch,068h	; 6190  hl$,8(df(h@h,Dlh
	defb 074h,074h,054h,010h,010h,010h,038h,038h,0eeh,0eeh,044h,044h,044h,044h,06ch,028h	; 61a0  ttT...88..DDDDl(
	defb 0eeh,0eeh,044h,028h,028h,010h,038h,038h,0c6h,0c6h,082h,082h,044h,054h,06ch,044h	; 61b0  ..D((.88....DTlD
	defb 0cch,0cch,048h,020h,020h,048h,0cch,0cch,0eeh,0eeh,044h,020h,010h,010h,038h,038h	; 61c0  ..H  H....D ..88
	defb 06ch,06ch,044h,008h,020h,044h,06ch,06ch	; 61d0  llD. Dll

; ----------------------------------------------------------------------
; DATOS sierra: Las montanias del horizonte: 16 lineas de 32 bytes, que el
;   juego gira aqui mismo
;   0x61d8..0x63d8  (512 bytes)
DATA_sierra:
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 61d8  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0eah,0aah,0aah,0aah,0aah,0aah,0aah	; 61e8  ................
	defb 055h,055h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 61f8  UU.UUUUUUUUUUUUU
	defb 055h,055h,005h,055h,055h,055h,055h,055h,055h,0f5h,055h,055h,055h,055h,055h,055h	; 6208  UU.UUUUUU.UUUUUU
	defb 00ah,0aah,002h,0aah,0a8h,02ah,0aah,0aah,00ah,0aah,0aah,0aah,0aah,0a8h,020h,0aah	; 6218  .....*........ .
	defb 0aah,0aah,002h,0aah,0aah,0aah,0aah,0aah,0abh,0eeh,0aah,0aah,0aah,0aah,08ah,0a8h	; 6228  ................
	defb 005h,010h,000h,050h,050h,011h,055h,05ch,005h,055h,054h,015h,055h,070h,04ch,075h	; 6238  ...PP.U\.UT.UpLu
	defb 055h,044h,004h,055h,055h,055h,050h,054h,017h,0e7h,055h,055h,054h,055h,001h,054h	; 6248  UD.UUUPT..UUTU.T
	defb 082h,038h,08eh,020h,020h,0e0h,0aah,0beh,080h,00ah,0a8h,088h,0a8h,020h,06eh,0fah	; 6258  .8.  ........ n.
	defb 00ah,082h,000h,022h,082h,0aah,0a0h,038h,00bh,0e6h,0a2h,08ah,0a8h,00ah,000h,0a0h	; 6268  ..."...8........
	defb 0c0h,07dh,0dfh,000h,007h,0f0h,005h,05dh,0c4h,004h,01dh,0c0h,054h,0b0h,07fh,0fch	; 6278  .}.....]....T...
	defb 004h,000h,000h,001h,001h,0d0h,054h,07ch,007h,0f6h,041h,0c4h,014h,011h,001h,0c1h	; 6288  ......T|..A.....
	defb 0e3h,0ffh,0ffh,0a0h,03fh,0fch,022h,03fh,0ceh,0a0h,02fh,0f8h,008h,0b0h,0ffh,0fdh	; 6298  ....?."?../.....
	defb 002h,000h,01eh,000h,083h,0e0h,00eh,0feh,03fh,0f6h,023h,0c0h,028h,030h,083h,0efh	; 62a8  ........?.#.(0..
	defb 0f7h,0ffh,0ffh,0e0h,07fh,0fch,030h,07fh,0fdh,0e0h,07fh,0ffh,001h,0f0h,0ffh,0ffh	; 62b8  ......0.........
	defb 007h,0f0h,03fh,0fch,01fh,0f0h,07fh,0ffh,0ffh,0f7h,007h,0e0h,001h,0f0h,01fh,0ffh	; 62c8  ..?.............
	defb 0ffh,0ffh,0ffh,0f0h,07fh,0feh,031h,0ffh,0ffh,0e0h,03fh,0ffh,0fbh,0f8h,0ffh,0ffh	; 62d8  ......1...?.....
	defb 00fh,0f8h,03fh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0ffh,08fh,0feh,00fh,0f8h,03fh,0ffh	; 62e8  ..?...........?.
	defb 0ffh,0ffh,0ffh,0f0h,07fh,0ffh,071h,0ffh,0ffh,0fdh,07fh,0ffh,0ffh,0f9h,0ffh,0ffh	; 62f8  ......q.........
	defb 0dfh,0fch,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,07fh,0ffh,07fh,0ffh	; 6308  ................
	defb 0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh	; 6318  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6328  ................
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6338  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6348  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6358  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6368  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6378  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6388  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6398  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 63a8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 63b8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 63c8  ................

; ----------------------------------------------------------------------
; DATOS trozos_del_decorado: 50 de 32 por 32 puntos: 128 bytes de puntos y 16
;   colores del Spectrum
;   0x63d8..0x7ff8  (7200 bytes)
DATA_trozos_del_decorado:
	defb 0ffh,096h,0ffh,0ffh,09fh,0e1h,097h,0f6h,0b7h,035h,03dh,07dh,04ah,0e0h,018h,01eh	; 63d8  .........5=}J...
	defb 094h,080h,021h,057h,029h,004h,084h,089h,000h,041h,000h,025h,001h,000h,011h,036h	; 63e8  ..!W)....A.%...6
	defb 008h,088h,044h,0f3h,090h,018h,0b8h,05fh,000h,084h,052h,07bh,004h,050h,008h,0d7h	; 63f8  ..D...._..R{.P..
	defb 04ch,022h,063h,0bfh,000h,0b5h,07ah,0dfh,0a0h,066h,051h,07fh,002h,0cah,08bh,0ffh	; 6408  L"c...z..fQ.....
	defb 084h,0a5h,056h,0ffh,0a2h,04eh,0fbh,07fh,056h,056h,03dh,0fdh,0b8h,0ddh,0dfh,0ffh	; 6418  ..V..N..VV=.....
	defb 07dh,0e5h,0ffh,0fah,0ach,02fh,0ffh,0edh,0f3h,05eh,0feh,0d7h,0e5h,0ffh,0dfh,0fch	; 6428  }..../...^......
	defb 0ffh,0fdh,0f7h,04bh,07bh,0dbh,0beh,036h,0efh,0afh,07fh,05fh,09dh,04ah,0f4h,0cfh	; 6438  ...K{..6..._.J..
	defb 0d7h,02ah,0deh,0feh,0ffh,0b4h,0e9h,0fdh,0edh,091h,0bdh,097h,09bh,041h,0ffh,06fh	; 6448  .*...........A.o
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,020h,050h,020h,020h	; 6458  ```````````` P  
	defb 07eh,04bh,0ffh,0ffh,0ffh,0a3h,0ffh,0ffh,0ffh,0c3h,0ffh,0bbh,0ffh,087h,0cdh,0fdh	; 6468  ~K..............
	defb 0ffh,097h,0afh,0f6h,0f9h,0c7h,09fh,0bfh,0ffh,08fh,0d7h,0d7h,0bbh,0cbh,0e6h,0eeh	; 6478  ................
	defb 07ch,08ah,0d7h,0dfh,0bah,08ah,0b3h,097h,0aeh,0c3h,0bbh,0eeh,0fdh,053h,06fh,0edh	; 6488  |............So.
	defb 0f6h,097h,0e7h,0eeh,0fdh,095h,06fh,0cdh,0d7h,095h,057h,0d7h,0a3h,099h,0a7h,0eah	; 6498  ......o...W.....
	defb 0f7h,02bh,05fh,0f5h,0dbh,03bh,09fh,0fah,0efh,011h,0f7h,07fh,0b7h,065h,0bdh,0ebh	; 64a8  .+_..;.......e..
	defb 0efh,045h,0dfh,097h,0dfh,00fh,0ffh,0abh,0ffh,0aeh,0f7h,0dch,0f7h,07fh,0ffh,0ebh	; 64b8  .E..............
	defb 06fh,0ffh,0fdh,0fdh,0ffh,0ffh,0ffh,0feh,0bfh,0afh,0efh,07dh,0fdh,055h,0d5h,0d7h	; 64c8  o..........}.U..
	defb 06ah,0eah,0eah,0aah,0d0h,054h,055h,045h,080h,008h,088h,010h,002h,000h,022h,000h	; 64d8  j....TUE......".
	defb 020h,050h,020h,020h,060h,050h,060h,060h,030h,050h,030h,030h,070h,070h,070h,070h	; 64e8   P  `P``0P00pppp
	defb 0ffh,0ffh,0ffh,0f1h,0ddh,0ffh,0ffh,045h,0b7h,03fh,0feh,010h,053h,0edh,0ech,0a2h	; 64f8  .......E.?..S...
	defb 04fh,0e7h,0b4h,000h,097h,07bh,0fch,004h,060h,0bch,071h,009h,0a5h,07fh,090h,020h	; 6508  O....{..`.q.... 
	defb 048h,0efh,0b8h,0d0h,015h,02fh,0a0h,004h,052h,05fh,0d2h,002h,0c7h,0ffh,0c8h,080h	; 6518  H..../..R_......
	defb 093h,07fh,0a0h,001h,06dh,0bfh,0d5h,00ah,097h,0efh,088h,040h,03fh,0efh,0ach,0e5h	; 6528  ....m......@?...
	defb 0d9h,057h,03dh,074h,06ch,0efh,04ah,048h,0ffh,0feh,062h,0e2h,0feh,0fdh,05dh,095h	; 6538  .W=tl.JH..b...].
	defb 0dfh,0bfh,029h,066h,0beh,0fbh,05bh,0d2h,0ffh,0f7h,088h,0f4h,0ffh,0ffh,0b6h,061h	; 6548  ..)f..[........a
	defb 0d9h,0efh,024h,09bh,0dfh,03fh,0cdh,0deh,03fh,0ffh,0f8h,06fh,0ffh,0ffh,0fdh,0a5h	; 6558  ..$..?..?..o....
	defb 0fdh,0ffh,0ffh,0ffh,0ffh,0fbh,0feh,0f4h,0aeh,0ffh,06dh,0d5h,05bh,0d6h,0b3h,06fh	; 6568  ..........m.[..o
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6578                  
	defb 06fh,06ch,0edh,07eh,0dah,0fah,0f2h,0b7h,0beh,011h,0dah,02bh,076h,033h,0edh,04dh	; 6588  ol.~.......+v3.M
	defb 090h,001h,0feh,0a2h,0e0h,082h,0ddh,0e8h,074h,000h,03ah,0d1h,0c0h,000h,0dfh,0f4h	; 6598  ........t.:.....
	defb 0e8h,002h,02fh,0deh,0d0h,028h,01eh,08fh,054h,048h,055h,005h,0a0h,044h,088h,013h	; 65a8  ../..(..THU..D..
	defb 0c0h,0e2h,0f7h,005h,000h,0c6h,0f4h,0afh,088h,030h,0f9h,057h,0a0h,05ah,0beh,07bh	; 65b8  .........0.W.Z.{
	defb 088h,057h,0bdh,07fh,0d5h,007h,0ffh,0ffh,041h,003h,0ebh,0fdh,0a0h,0b2h,0f7h,0ffh	; 65c8  .W......A.......
	defb 0f5h,01ah,0bfh,0d6h,05fh,0afh,076h,0bbh,0ffh,0bfh,0dfh,05eh,0ebh,0efh,0ffh,0ffh	; 65d8  ...._.v....^....
	defb 07dh,0ffh,0ffh,0feh,0bah,0bfh,0bbh,0f9h,051h,02bh,0ddh,050h,024h,077h,0fah,085h	; 65e8  }.......Q+.P$w..
	defb 008h,08eh,044h,028h,001h,092h,000h,020h,040h,040h,020h,084h,004h,000h,005h,000h	; 65f8  ..D(... @@ .....
	defb 060h,060h,020h,020h,060h,060h,060h,060h,060h,060h,060h,030h,070h,070h,070h,070h	; 6608  ``  ```````0pppp
	defb 01fh,0ffh,0ffh,0ffh,071h,0ffh,0ffh,0ffh,007h,0ffh,0ffh,0ffh,0b5h,03fh,0ffh,0ffh	; 6618  ....q........?..
	defb 05ah,0efh,0ffh,0ffh,005h,0ffh,0ffh,0ffh,0b0h,0f3h,0fbh,0ffh,025h,05fh,0f5h,07fh	; 6628  Z...........%_..
	defb 045h,09ah,0abh,0bfh,010h,06bh,067h,0ffh,082h,0dch,0afh,0dfh,085h,0ffh,0d5h,0f7h	; 6638  E....kg.........
	defb 04bh,05fh,0abh,0bbh,087h,0afh,0d5h,07fh,019h,097h,0fbh,0feh,045h,0c7h,0f5h,0f7h	; 6648  K_..........E...
	defb 013h,07fh,0fah,0fch,005h,0aeh,0fdh,0fbh,049h,04dh,0fah,0f4h,082h,001h,0fdh,05ah	; 6658  ........IM.....Z
	defb 050h,08fh,0fbh,0bdh,0a3h,03eh,0f5h,075h,0f9h,089h,0ffh,0aeh,08eh,055h,07fh,0dfh	; 6668  P....>.u.....U..
	defb 0dah,0e6h,0fbh,0f6h,0fbh,02dh,0fdh,0ffh,0edh,001h,0ffh,0ffh,054h,000h,07fh,073h	; 6678  .....-......T..s
	defb 0b8h,020h,0aeh,008h,010h,090h,039h,013h,081h,004h,088h,004h,020h,00eh,0d8h,081h	; 6688  . ....9..... ...
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,060h,060h,020h,060h	; 6698              `` `
	defb 060h,01bh,042h,049h,088h,082h,080h,000h,020h,007h,028h,011h,0b8h,019h,000h,020h	; 66a8  `.BI.... .(.... 
	defb 048h,009h,000h,00ah,00ch,010h,000h,011h,094h,000h,021h,001h,02ah,09ah,002h,048h	; 66b8  H.........!.*..H
	defb 06bh,004h,010h,062h,01eh,008h,021h,021h,05fh,0a2h,080h,01ah,01bh,000h,04ah,03ah	; 66c8  k..b..!!_.....J:
	defb 05fh,041h,000h,08ch,06fh,024h,000h,026h,0deh,051h,0a0h,048h,07dh,03ch,0cch,02dh	; 66d8  _A..o$.&.Q.H}<.-
	defb 0ffh,0ffh,021h,011h,0ffh,0ffh,044h,043h,0fdh,0ffh,0adh,08eh,0fah,0dfh,0fbh,054h	; 66e8  ..!...DC.......T
	defb 0efh,0f5h,07dh,0edh,0fbh,06bh,0fbh,0efh,0f5h,0d4h,07eh,0fdh,0dah,06ah,0bdh,0fdh	; 66f8  ..}..k....~..j..
	defb 06eh,0a0h,0dfh,0ffh,065h,044h,04fh,0bdh,088h,000h,01fh,056h,020h,000h,088h,023h	; 6708  n...eDO....V ..#
	defb 080h,080h,005h,014h,000h,000h,010h,002h,000h,000h,000h,040h,008h,001h,000h,000h	; 6718  ...........@....
	defb 060h,060h,060h,060h,060h,020h,060h,020h,030h,030h,020h,020h,070h,070h,070h,070h	; 6728  ````` ` 00  pppp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h	; 6738  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0e5h,0ffh,0ffh,0ffh,0e2h,0ffh,0ffh,0ffh,0d0h	; 6748  ................
	defb 0ffh,0ffh,0ffh,081h,0feh,0ffh,0feh,004h,0f1h,03fh,0fch,089h,0f7h,0d7h,0c5h,003h	; 6758  .........?......
	defb 0d2h,0ffh,0b2h,040h,060h,0bdh,06fh,014h,0d2h,0cfh,0f8h,069h,0a4h,09fh,09eh,0b8h	; 6768  ...@`.o....i....
	defb 0c2h,077h,0efh,07dh,050h,02dh,0f7h,0fbh,0a1h,092h,0fdh,0afh,010h,0afh,0eah,0feh	; 6778  .w.}P-..........
	defb 040h,07bh,0dfh,0fbh,001h,025h,0ffh,0fah,08ah,052h,0feh,0fdh,027h,08fh,0fdh,0f2h	; 6788  @{...%...R..'...
	defb 0dfh,0d5h,07fh,0edh,05fh,0fah,0ffh,0ebh,0e2h,0fdh,0feh,077h,035h,0f7h,0f0h,0aeh	; 6798  ...._......w5...
	defb 044h,0beh,0f9h,0b3h,0dbh,05dh,09ah,00ah,0b2h,08bh,0e3h,004h,09dh,026h,0e0h,090h	; 67a8  D....].......&..
	defb 078h,078h,078h,020h,020h,020h,060h,060h,020h,020h,020h,020h,060h,020h,060h,060h	; 67b8  xxx   ``    ` ``
	defb 02eh,09ah,049h,009h,04dh,042h,0e4h,0c3h,06ah,090h,020h,084h,0bdh,062h,005h,012h	; 67c8  ..I.MB..j. ..b..
	defb 03fh,080h,002h,045h,05bh,044h,010h,00ah,01eh,080h,081h,02ch,013h,000h,005h,059h	; 67d8  ?..E[D.....,...Y
	defb 07ch,002h,011h,0eah,04bh,000h,002h,0a6h,0b6h,081h,015h,049h,0f2h,002h,020h,06bh	; 67e8  |...K......I.. k
	defb 0deh,002h,02ah,09eh,03ch,085h,050h,04bh,0f5h,04bh,0b9h,025h,0adh,085h,03ch,0bfh	; 67f8  ..*.<.PK.K.%..<.
	defb 04eh,015h,068h,016h,0d7h,08ah,071h,06bh,0bah,07dh,02bh,0fdh,0f7h,0d9h,046h,0f7h	; 6808  N.h...qk.}+...F.
	defb 0d1h,02ah,0b9h,0ffh,0dah,055h,03fh,0feh,07bh,0d2h,0cdh,0ffh,0beh,0aeh,0dfh,0ffh	; 6818  .*...U?.{.......
	defb 0afh,055h,077h,0ffh,057h,0e7h,0ceh,0eeh,0abh,0c9h,0ffh,0dbh,037h,0d6h,05fh,07dh	; 6828  .Uw.W.......7._}
	defb 061h,0feh,0ffh,0a8h,054h,0ffh,0feh,0d5h,009h,0ddh,0ffh,0e8h,080h,04ah,0d7h,022h	; 6838  a...T........J."
	defb 020h,060h,060h,060h,020h,060h,060h,060h,060h,060h,060h,020h,070h,060h,020h,070h	; 6848   ``` `````` p` p
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6858  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6868  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6878  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6888  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6898  ................
	defb 06fh,09fh,0ffh,0ffh,07ah,027h,0ffh,0c7h,07ah,08ah,0ffh,011h,02fh,0d5h,031h,0ach	; 68a8  o...z'..z.../.1.
	defb 00dh,0eah,0cah,0feh,057h,0b3h,077h,0eah,01ah,0ffh,0feh,064h,081h,0f5h,0e1h,057h	; 68b8  ....W.w....d...W
	defb 033h,0ffh,0fah,0ceh,005h,07bh,0ffh,014h,040h,0efh,0fch,0abh,019h,0ffh,0e0h,002h	; 68c8  3....{..@.......
	defb 078h,078h,078h,078h,078h,078h,078h,078h,060h,060h,060h,060h,060h,060h,030h,030h	; 68d8  xxxxxxxx``````00
	defb 03eh,06eh,0f1h,010h,019h,0d5h,0fch,081h,00ah,0efh,0ffh,022h,003h,0ffh,0efh,000h	; 68e8  >n........."....
	defb 025h,0d6h,05fh,088h,013h,068h,083h,0c4h,002h,0d8h,015h,040h,025h,0b1h,00ah,0eah	; 68f8  %._..h.....@%...
	defb 003h,014h,041h,079h,045h,064h,022h,0f8h,00bh,0c8h,009h,0ech,01ah,0a0h,000h,085h	; 6908  ..AyEd".........
	defb 08eh,048h,015h,0aah,025h,020h,0a3h,08eh,00ah,080h,051h,05fh,09ch,009h,00ah,0afh	; 6918  .H..% ....Q_....
	defb 025h,020h,056h,07fh,06ah,014h,03ah,0ffh,054h,0a0h,0fdh,07fh,0afh,0d2h,07eh,0ffh	; 6928  % V.j.:.T.....~.
	defb 036h,0abh,0feh,0fdh,06fh,0f0h,0ffh,0feh,03fh,07ah,03dh,0eah,07dh,0edh,07fh,0dch	; 6938  6...o...?z=.}...
	defb 0fbh,0dfh,0ffh,0e8h,0fch,0adh,0f5h,020h,0aah,012h,0cah,042h,0d0h,004h,020h,000h	; 6948  ....... ...B.. .
	defb 040h,090h,049h,000h,082h,000h,000h,001h,000h,000h,000h,000h,010h,002h,000h,010h	; 6958  @.I.............
	defb 060h,060h,060h,030h,060h,060h,060h,060h,060h,060h,060h,030h,070h,070h,070h,070h	; 6968  ```0```````0pppp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6978  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6988  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6998  ................
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0f9h,0ffh,0ffh,0ffh,0eah	; 69a8  ................
	defb 0ffh,0ffh,0ffh,0d0h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0fdh,003h,0ffh,0ffh,0cah,008h	; 69b8  ................
	defb 0ffh,0ffh,0c2h,062h,0ffh,0ffh,0a2h,02bh,0ffh,0ffh,061h,057h,0ffh,0ffh,014h,09fh	; 69c8  ...b...+..aW....
	defb 06bh,06dh,0e0h,0a9h,0edh,0b7h,0f9h,0d3h,097h,0edh,0f0h,0f6h,06bh,07bh,0e0h,07ah	; 69d8  km..........k{.z
	defb 0aeh,0ddh,000h,0efh,055h,09ch,021h,0dfh,022h,073h,081h,0eeh,094h,0d7h,080h,0d7h	; 69e8  ....U.!."s......
	defb 078h,078h,078h,078h,078h,078h,078h,060h,078h,070h,060h,060h,030h,030h,060h,060h	; 69f8  xxxxxxx`xp``00``
	defb 001h,07fh,081h,06fh,020h,01fh,042h,077h,008h,043h,0d1h,0fbh,001h,011h,0fdh,0ffh	; 6a08  ...o .Bw.C......
	defb 022h,003h,09bh,0d5h,010h,054h,0efh,0fbh,08ah,0adh,0f5h,02dh,055h,068h,07ch,095h	; 6a18  "....T.....-Uh|.
	defb 022h,042h,092h,01eh,004h,000h,079h,02fh,080h,024h,0c4h,057h,000h,00fh,051h,02dh	; 6a28  "B....y/.$.W..Q-
	defb 011h,009h,088h,00bh,000h,08fh,020h,0a3h,044h,016h,081h,085h,080h,02ch,020h,0cbh	; 6a38  ...... .D...., .
	defb 010h,0d4h,000h,04fh,041h,060h,048h,097h,007h,083h,081h,06bh,08fh,0e5h,000h,05bh	; 6a48  ...OA`H....k...[
	defb 03bh,0b3h,0c2h,037h,04fh,0efh,089h,066h,017h,07fh,052h,0dbh,084h,0bfh,0fbh,0ffh	; 6a58  ;..7O..f..R.....
	defb 001h,0f6h,0ffh,0ffh,020h,0a9h,05fh,0ffh,000h,040h,093h,0ebh,010h,008h,004h,084h	; 6a68  .... ._..@......
	defb 020h,010h,000h,000h,001h,000h,010h,081h,000h,000h,088h,000h,002h,000h,002h,004h	; 6a78   ...............
	defb 030h,030h,060h,060h,030h,030h,060h,060h,030h,060h,060h,060h,070h,070h,070h,070h	; 6a88  00``00``0```pppp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6a98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6aa8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ab8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ac8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ad8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ae8  ................
	defb 066h,0ddh,06dh,06eh,0b7h,076h,0c6h,0f7h,065h,08eh,05ah,0bbh,0c9h,066h,0a2h,02fh	; 6af8  f.mn.v..e.Z..f./
	defb 055h,051h,021h,065h,0a8h,092h,008h,024h,0c2h,040h,050h,08ah,039h,0a5h,082h,018h	; 6b08  UQ!e...$.@P.9...
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,030h,030h,030h,030h	; 6b18  xxxxxxxxxxxx0000
	defb 0a2h,04ah,04ah,0a4h,084h,090h,081h,014h,024h,028h,011h,0a8h,001h,012h,042h,04bh	; 6b28  .JJ.....$(....BK
	defb 06ah,028h,08dh,014h,000h,060h,024h,052h,095h,011h,000h,080h,008h,088h,091h,0c8h	; 6b38  j(...`$R........
	defb 041h,021h,044h,010h,028h,048h,001h,005h,031h,006h,092h,040h,086h,080h,000h,001h	; 6b48  A!D.(H..1..@....
	defb 048h,001h,031h,028h,001h,068h,001h,040h,002h,0d1h,000h,030h,0a9h,003h,030h,021h	; 6b58  H.1(.h.@...0..0!
	defb 040h,058h,020h,002h,011h,024h,030h,0a0h,062h,000h,000h,041h,002h,002h,002h,015h	; 6b68  @X ..$0.b..A....
	defb 020h,048h,0a0h,080h,000h,000h,005h,040h,004h,044h,008h,002h,000h,000h,004h,010h	; 6b78   H.....@.D......
	defb 004h,012h,000h,002h,011h,000h,000h,080h,000h,044h,002h,020h,020h,000h,024h,004h	; 6b88  .........D.  .$.
	defb 008h,000h,000h,040h,000h,022h,000h,000h,010h,000h,008h,000h,021h,000h,000h,080h	; 6b98  ...@."......!...
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,070h,070h,070h,070h	; 6ba8  000000000000pppp
	defb 0fdh,092h,011h,04ah,07fh,0c4h,0a8h,024h,07fh,092h,082h,002h,05dh,0e1h,010h,0c9h	; 6bb8  ...J...$....]...
	defb 06ah,0f2h,0a4h,090h,0b5h,0f4h,009h,049h,05ah,0ffh,040h,020h,037h,0ffh,0e4h,002h	; 6bc8  j......IZ.@ 7...
	defb 09bh,0fbh,0f9h,010h,02dh,075h,078h,021h,0cah,0bbh,0fdh,090h,075h,05dh,0feh,0c0h	; 6bd8  ....-ux!....u]..
	defb 0aeh,0bah,0ffh,0c2h,05fh,07dh,0ffh,0b0h,0afh,0deh,0ffh,0c4h,057h,0ffh,07fh,009h	; 6be8  ...._}......W...
	defb 0afh,0feh,0afh,0a0h,07fh,0ffh,055h,082h,0ffh,0e5h,0beh,080h,0ffh,0e1h,0dfh,0d1h	; 6bf8  ......U.........
	defb 0ffh,0d7h,0ebh,0fch,0ffh,085h,075h,07eh,0ffh,08eh,0feh,0beh,0feh,03dh,0bfh,05eh	; 6c08  ......u~.....=.^
	defb 0feh,0aah,0ffh,0bfh,0b7h,075h,0ffh,0ffh,0ddh,02bh,0ffh,072h,07fh,055h,0fdh,0a4h	; 6c18  .....u...+.r.U..
	defb 019h,0ebh,0eah,040h,080h,0ffh,0d4h,011h,021h,03dh,0a0h,040h,000h,03ah,002h,004h	; 6c28  ...@....!=.@.:..
	defb 078h,030h,030h,030h,078h,078h,030h,030h,078h,078h,078h,030h,070h,078h,070h,070h	; 6c38  x000xx00xxx0pxpp
	defb 004h,021h,020h,03eh,020h,088h,012h,0e3h,080h,020h,0a4h,094h,011h,001h,001h,0c0h	; 6c48  .! > .... ......
	defb 044h,084h,04ah,080h,020h,000h,022h,011h,042h,027h,08eh,084h,000h,00dh,07ah,02bh	; 6c58  D.J. .".B'....z+
	defb 008h,0f8h,003h,046h,081h,094h,059h,08dh,001h,040h,02fh,09ah,027h,002h,0d7h,0d5h	; 6c68  ...F..Y..@/.'...
	defb 004h,084h,0afh,0dbh,01ch,021h,05fh,0efh,012h,092h,0afh,00bh,029h,07dh,05eh,04ch	; 6c78  .....!_.....)}^L
	defb 061h,0eah,0feh,010h,043h,055h,07eh,081h,0d6h,0afh,0ffh,002h,08dh,07fh,0ffh,048h	; 6c88  a...CU~........H
	defb 0cah,0feh,07fh,027h,0ddh,0e9h,01eh,00dh,0dah,0c0h,026h,05ah,075h,0c4h,081h,035h	; 6c98  ...'......&Zu..5
	defb 01fh,0d7h,00ch,06ah,023h,08dh,0f7h,0d5h,004h,09ah,0aah,0afh,010h,0f5h,055h,057h	; 6ca8  ...j#.........UW
	defb 000h,0eah,0abh,0bfh,000h,0f5h,07fh,0ffh,002h,07bh,0f7h,0ffh,040h,09fh,0e0h,0f8h	; 6cb8  .........{..@...
	defb 030h,030h,030h,078h,030h,078h,078h,078h,078h,078h,078h,078h,070h,078h,078h,078h	; 6cc8  000x0xxxxxxxpxxx
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6cd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ce8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6cf8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6d08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0e4h,017h,0ffh,0ffh,0e8h,088h,0ffh	; 6d18  ................
	defb 0ffh,0c1h,042h,0ffh,0ffh,080h,0a1h,07fh,0ffh,080h,010h,03fh,0ffh,044h,000h,07fh	; 6d28  ..B........?.D..
	defb 0bah,008h,045h,0bah,061h,007h,083h,0eeh,0d0h,006h,0d6h,0f7h,080h,00dh,04dh,079h	; 6d38  ..E.a.........My
	defb 0c0h,01ah,0fah,0b0h,044h,04dh,055h,068h,0a8h,02ah,0abh,0e4h,081h,015h,05dh,0c8h	; 6d48  ....DMUh.*....].
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 6d58  xxxxxxxxxxxxxxxx
	defb 0c0h,03ah,0bfh,0a0h,000h,015h,05fh,082h,004h,00ah,0ffh,044h,040h,055h,07ch,0c0h	; 6d68  .:...._....D@U|.
	defb 023h,0aah,0f8h,020h,005h,057h,0fah,000h,04ah,0afh,0fch,022h,0f5h,057h,0fdh,070h	; 6d78  #.. .W..J..".W.p
	defb 0abh,0bfh,0fch,047h,057h,0ffh,0fah,08dh,0bfh,0f7h,0f0h,01ah,0ffh,0e9h,0d4h,075h	; 6d88  ...GW..........u
	defb 0ffh,0c6h,0a2h,02ah,0ffh,005h,040h,055h,0f3h,046h,0d0h,0eah,07dh,00bh,064h,055h	; 6d98  ...*..@U.F..}.dU
	defb 0aah,091h,0bah,0fah,05dh,001h,057h,00fh,06eh,082h,0aah,01bh,0bdh,007h,05eh,077h	; 6da8  ....].W.n.....^w
	defb 07eh,092h,0a8h,0abh,0ffh,049h,058h,0dfh,0ffh,0b3h,0f1h,07fh,07fh,0ffh,0fdh,0ffh	; 6db8  ~....IX.........
	defb 0ffh,0ffh,047h,0cch,0ffh,0f0h,01ah,022h,0ffh,0c3h,02fh,008h,0fch,096h,01ch,011h	; 6dc8  ..G...."../.....
	defb 0e9h,0c0h,021h,018h,05dh,0f0h,080h,020h,093h,0c4h,004h,000h,000h,000h,000h,002h	; 6dd8  ..!.].. ........
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,038h,070h,070h,070h,070h	; 6de8  xxxxxxxxxxx8pppp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6df8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,0a7h,0ffh,0ffh,0feh,00bh,0ffh,0ffh	; 6e28  ................
	defb 0fdh,021h,0ffh,0ffh,0feh,01eh,0c7h,0ffh,0fch,0ebh,00bh,0ffh,0f0h,0d5h,057h,0ffh	; 6e38  .!............W.
	defb 0e9h,0abh,0f9h,0ffh,083h,057h,0b5h,0ffh,042h,0bah,01fh,0ffh,02bh,076h,043h,0efh	; 6e48  .....W..B...+vC.
	defb 086h,0beh,081h,087h,00dh,07ch,002h,03ah,026h,0f2h,090h,06bh,0d5h,0f0h,060h,0d5h	; 6e58  .....|.:&..k..`.
	defb 07eh,0e1h,0b5h,0abh,01fh,0e5h,05ah,0d7h,07fh,052h,0afh,0aah,07fh,0a3h,055h,051h	; 6e68  ~.....Z..R....UQ
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 6e78  xxxxxxxxxxxxxxxx
	defb 0d2h,05eh,0f8h,0a0h,067h,0f3h,08eh,06ah,09ch,0a8h,05bh,044h,032h,010h,00dh,091h	; 6e88  .^..g..j..[D2...
	defb 060h,004h,02bh,005h,090h,002h,05dh,042h,0a8h,008h,02ah,0b4h,080h,010h,055h,07dh	; 6e98  `.+...]B..*...U}
	defb 0d2h,002h,0bah,0aeh,060h,02fh,0d5h,057h,045h,05ah,0aah,0afh,04ah,035h,055h,05bh	; 6ea8  ....`/.WEZ..J5U[
	defb 0e1h,0eah,0aah,0feh,0d7h,055h,077h,0ffh,0aah,0abh,0abh,0dfh,095h,075h,05fh,0bfh	; 6eb8  .....Uw......u_.
	defb 0bah,0bfh,0afh,03eh,095h,05fh,0ffh,07eh,0dah,0ffh,0fbh,0feh,0edh,07fh,0f6h,0feh	; 6ec8  ...>._.~........
	defb 0fbh,0ffh,0ffh,0ffh,0f5h,07fh,0ffh,0ffh,0feh,0bfh,0efh,0feh,07fh,0feh,0dfh,0ffh	; 6ed8  ................
	defb 03fh,0f5h,09fh,0ffh,04fh,0a3h,0ffh,0d9h,005h,048h,0feh,0e5h,010h,022h,03bh,088h	; 6ee8  ?...O....H...";.
	defb 001h,004h,011h,0c1h,020h,061h,01fh,010h,002h,030h,000h,040h,000h,000h,040h,002h	; 6ef8  .... a...0.@..@.
	defb 078h,078h,078h,038h,078h,078h,078h,078h,078h,078h,078h,078h,070h,070h,070h,070h	; 6f08  xxx8xxxxxxxxpppp
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f48  ................
	defb 0ffh,0ffh,0bdh,0ffh,0ffh,0ffh,05eh,0ffh,0efh,0ffh,0d7h,0ffh,0e7h,0ffh,0c3h,0ffh	; 6f58  ......^.........
	defb 06fh,0ffh,055h,0ffh,025h,0ffh,057h,0ffh,06ch,0ffh,053h,0ffh,025h,0ffh,017h,0ffh	; 6f68  o.U.%.W.l.S.%...
	defb 0cbh,03dh,045h,06eh,0fbh,076h,017h,0f7h,06fh,02eh,04bh,0bbh,01eh,046h,057h,02fh	; 6f78  .=En.v..o.K..FW/
	defb 058h,0b1h,055h,065h,0bah,012h,017h,024h,0d8h,040h,047h,08ah,03fh,025h,057h,018h	; 6f88  X.Ue...$.@G.?%W.
	defb 078h,038h,078h,038h,038h,078h,038h,078h,060h,038h,060h,038h,030h,030h,020h,030h	; 6f98  x8x88x8x`8`800 0
	defb 044h,042h,08dh,022h,091h,014h,056h,089h,022h,020h,095h,010h,088h,085h,047h,004h	; 6fa8  DB."..V." ....G.
	defb 000h,048h,0d3h,041h,02ah,000h,047h,02ah,034h,022h,015h,000h,0f8h,0bch,057h,092h	; 6fb8  .H.A*.G*4"....W.
	defb 008h,04eh,0d7h,001h,012h,017h,057h,018h,080h,0c3h,045h,02ch,034h,047h,057h,070h	; 6fc8  .N....W...E,4GWp
	defb 059h,017h,047h,002h,011h,053h,053h,0c8h,0a0h,047h,017h,000h,002h,017h,057h,061h	; 6fd8  Y.G..SS..G....Wa
	defb 000h,05bh,017h,084h,040h,0d3h,055h,0c0h,080h,057h,017h,020h,019h,053h,095h,088h	; 6fe8  .[..@.U..W. .S..
	defb 00ch,049h,057h,001h,038h,0efh,0d7h,000h,012h,075h,0d5h,020h,000h,03fh,0dfh,000h	; 6ff8  .IW.8....u. .?..
	defb 001h,00fh,017h,082h,020h,000h,017h,000h,040h,004h,05fh,010h,008h,040h,0dfh,001h	; 7008  .... ...@._..@..
	defb 002h,020h,05fh,000h,000h,005h,07fh,0f8h,000h,000h,0ffh,0feh,040h,020h,07eh,0f0h	; 7018  . _.........@ ~.
	defb 030h,030h,060h,030h,030h,060h,060h,030h,030h,060h,060h,030h,070h,070h,060h,070h	; 7028  00`00``00``0pp`p
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7038  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7048  ................
	defb 0ffh,0bbh,0ffh,0ffh,0ffh,05dh,0ffh,0ffh,0ffh,08fh,0ffh,0ffh,0ffh,057h,0ffh,0ffh	; 7058  .....].......W..
	defb 0ffh,0cbh,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,015h,0ffh,0ffh,0ffh,057h,0ffh,0ffh	; 7068  .....O.......W..
	defb 0ffh,0d7h,0b7h,0ffh,0ffh,057h,0dbh,0ffh,0dfh,045h,09dh,0ffh,077h,057h,0abh,0ffh	; 7078  .....W...E..wW..
	defb 08bh,047h,08bh,0ffh,017h,053h,0a9h,0ffh,043h,017h,0abh,0ffh,057h,057h,087h,0ffh	; 7088  .G...S..C...WW..
	defb 057h,017h,0cbh,06eh,017h,055h,08bh,0f7h,0c3h,017h,0a1h,0bbh,047h,095h,0abh,02fh	; 7098  W..n.U......G../
	defb 097h,056h,00bh,065h,053h,054h,02bh,024h,047h,055h,077h,08ah,097h,05fh,0beh,018h	; 70a8  .V.eST+$GUw.._..
	defb 078h,078h,078h,078h,078h,060h,078h,078h,060h,060h,060h,078h,060h,060h,060h,030h	; 70b8  xxxxx`xx```x```0
	defb 05bh,017h,0fch,0a4h,053h,053h,0f1h,014h,057h,017h,011h,0a8h,053h,095h,042h,04bh	; 70c8  [...SS..W...S.BK
	defb 049h,057h,08dh,014h,06fh,0d7h,024h,052h,0f5h,0ddh,000h,080h,03fh,0d7h,091h,0c8h	; 70d8  IW..o.$R....?...
	defb 04fh,055h,044h,010h,028h,057h,001h,005h,031h,01fh,092h,040h,086h,057h,000h,001h	; 70e8  OUD.(W..1..@.W..
	defb 048h,013h,023h,028h,001h,017h,011h,040h,002h,057h,084h,030h,0a9h,027h,030h,021h	; 70f8  H.#(...@.W.0.'0!
	defb 040h,017h,062h,002h,011h,017h,010h,0a0h,042h,05fh,020h,041h,002h,0dfh,002h,015h	; 7108  @.b.....B_ A....
	defb 020h,05fh,0bfh,040h,000h,07fh,0ffh,0a8h,004h,0ffh,0fdh,042h,000h,07eh,0eah,000h	; 7118   _.@.......B.~..
	defb 004h,012h,000h,002h,011h,000h,000h,080h,000h,044h,002h,020h,020h,000h,024h,004h	; 7128  .........D.  .$.
	defb 008h,000h,000h,040h,000h,022h,000h,000h,010h,000h,008h,000h,021h,000h,000h,080h	; 7138  ...@."......!...
	defb 060h,060h,030h,030h,030h,060h,030h,030h,030h,060h,030h,030h,070h,070h,070h,070h	; 7148  ``000`000`00pppp
	defb 080h,000h,020h,000h,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0cch,0cch,0cch,0cch	; 7158  .. .............
	defb 099h,099h,099h,099h,088h,088h,0c8h,088h,09dh,099h,099h,099h,088h,088h,08ch,08ch	; 7168  ................
	defb 099h,09dh,099h,099h,08ch,088h,08ch,088h,099h,099h,099h,0d9h,088h,0c8h,088h,088h	; 7178  ................
	defb 099h,099h,099h,099h,0cfh,088h,0f8h,0ffh,0fch,0ffh,0cfh,0c8h,08fh,088h,0f8h,0ffh	; 7188  ................
	defb 0ffh,0ffh,0ffh,0f7h,0fah,0f7h,0afh,0aah,055h,055h,055h,055h,0b8h,00ah,082h,0bch	; 7198  ........UUUU....
	defb 003h,0d7h,0c0h,041h,084h,082h,016h,008h,0ffh,08bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 71a8  ...A............
	defb 0ffh,0d7h,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0d5h,046h,0aah,0aah	; 71b8  .............F..
	defb 0ffh,0cfh,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,055h,047h,055h,055h,0aah,0c6h,0aeh,0aah	; 71c8  ........UGUU....
	defb 050h,050h,050h,050h,050h,050h,050h,050h,038h,038h,038h,038h,030h,038h,030h,030h	; 71d8  PPPPPPPP88880800
	defb 0ffh,0d7h,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0d5h,047h,055h,055h,0aah,0ceh,0aah,0aah	; 71e8  .........GUU....
	defb 0ffh,0c7h,0ffh,0ffh,055h,047h,055h,055h,0aah,0c6h,0aeh,0aah,010h,056h,004h,004h	; 71f8  ....UGUU.....V..
	defb 0ffh,0c7h,0ffh,0ffh,0d5h,057h,055h,055h,0aah,0d6h,0aah,0aah,081h,056h,000h,000h	; 7208  .....WUU.....V..
	defb 0ffh,0d7h,0ffh,0ffh,055h,047h,055h,055h,020h,046h,004h,000h,004h,066h,024h,004h	; 7218  ....UGUU F...f$.
	defb 0ffh,0c7h,0ffh,0bfh,0bah,0d7h,05ah,0d6h,055h,0c6h,0b5h,06bh,010h,0d7h,0ffh,0e2h	; 7228  ......Z.U..k....
	defb 019h,0d7h,0fdh,046h,012h,0bfh,0d0h,042h,050h,082h,010h,042h,0ffh,0fdh,0efh,0fdh	; 7238  ...F...BP..B....
	defb 012h,092h,014h,052h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7248  ...R............
	defb 0fdh,0ffh,0ffh,0ffh,05ah,0dbh,0b4h,0ebh,020h,024h,06ah,014h,004h,080h,000h,041h	; 7258  ....Z... $j....A
	defb 030h,038h,030h,030h,030h,038h,030h,030h,070h,038h,070h,070h,070h,070h,070h,070h	; 7268  08000800p8pppppp
	defb 080h,000h,020h,000h,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0cch,0cch,0cch,0cch	; 7278  .. .............
	defb 099h,099h,099h,099h,088h,088h,0c8h,088h,09dh,099h,099h,099h,08ah,088h,088h,0cch	; 7288  ................
	defb 0ffh,0ffh,0ffh,0ffh,005h,000h,004h,010h,07fh,0ffh,0ffh,0feh,040h,000h,000h,002h	; 7298  ............@...
	defb 04eh,0f9h,09ch,0fbh,05eh,0fbh,0deh,0fah,052h,0aah,04ah,05bh,05ch,022h,04ah,072h	; 72a8  N...^...R.J[\"Jr
	defb 0cch,022h,04eh,052h,052h,022h,04ch,04ah,05eh,073h,0dah,0fah,05ch,071h,09bh,0fah	; 72b8  ."NRR"LJ^s..\q..
	defb 0c0h,000h,000h,002h,07fh,0ffh,0ffh,0feh,004h,010h,004h,008h,0ffh,0ffh,0ffh,0ffh	; 72c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0efh,055h,0ffh,0f7h,0c7h,0fch,0ffh,0f3h	; 72d8  .........U......
	defb 0efh,0ddh,0ffh,0f7h,0e7h,0fch,0ffh,0f3h,04fh,0ddh,0ffh,0f7h,0a7h,0fch,0ffh,0f2h	; 72e8  ........O.......
	defb 050h,050h,050h,050h,060h,060h,060h,020h,020h,020h,020h,020h,030h,010h,038h,030h	; 72f8  PPPP```     0.80
	defb 0efh,055h,0ffh,0f7h,0e7h,0fch,0ffh,0f3h,0cfh,0ddh,0ffh,0f7h,0a7h,0fch,0ffh,0f2h	; 7308  .U..............
	defb 0efh,001h,0ffh,0f7h,047h,002h,0ffh,0f3h,0afh,004h,0ffh,0f6h,007h,0aah,0ffh,0f2h	; 7318  ....G...........
	defb 0efh,004h,0ffh,0f7h,0c7h,002h,0ffh,0f3h,0afh,004h,0ffh,0f6h,087h,002h,0ffh,0f2h	; 7328  ................
	defb 0efh,054h,0ffh,0f7h,047h,0aah,0ffh,0f3h,02fh,000h,0ffh,0f6h,007h,0ffh,0ffh,0f2h	; 7338  .T..G.../.......
	defb 0cfh,0d6h,0b5h,0f7h,0bah,0abh,05ah,0deh,055h,0d6h,0b5h,06bh,010h,082h,010h,042h	; 7348  ......Z.U..k...B
	defb 019h,082h,030h,046h,012h,082h,010h,0c2h,050h,08ah,010h,042h,0ffh,0fdh,0efh,0fdh	; 7358  ..0F....P..B....
	defb 012h,092h,014h,052h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7368  ...R............
	defb 0fdh,0ffh,0ffh,0ffh,05ah,0dbh,0b4h,0ebh,020h,024h,06ah,014h,004h,080h,000h,041h	; 7378  ....Z... $j....A
	defb 030h,010h,038h,030h,030h,010h,038h,030h,070h,070h,070h,070h,070h,070h,070h,070h	; 7388  0.800.80pppppppp
	defb 080h,000h,020h,000h,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0cch,0cch,0cch,0cch	; 7398  .. .............
	defb 099h,099h,099h,099h,088h,088h,0c8h,088h,09dh,099h,099h,099h,088h,088h,08ch,08ch	; 73a8  ................
	defb 099h,09dh,099h,099h,08ch,088h,08ch,088h,099h,099h,099h,0d9h,088h,0c8h,088h,088h	; 73b8  ................
	defb 099h,099h,099h,099h,0cfh,088h,0f8h,0ffh,0fch,0ffh,0cfh,0c8h,08fh,088h,0f8h,0ffh	; 73c8  ................
	defb 0ffh,0ffh,0ffh,0f7h,0fah,0f7h,0afh,0aah,055h,055h,055h,055h,0b8h,00ah,082h,0bch	; 73d8  ........UUUU....
	defb 003h,017h,0c0h,041h,084h,002h,016h,008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 73e8  ...A............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,055h,055h,07fh,0ffh,0a7h,087h,0ffh,0d7h,059h,039h,06ah	; 73f8  .....UU......Y9j
	defb 0ffh,0e7h,0c7h,07fh,0ffh,07fh,03fh,0ffh,057h,0ffh,0ffh,055h,0abh,0abh,0abh,06ah	; 7408  ......?.W..U...j
	defb 050h,050h,050h,050h,050h,050h,050h,050h,038h,038h,038h,038h,030h,028h,028h,030h	; 7418  PPPPPPPP88880((0
	defb 0ffh,052h,001h,07fh,0ffh,0ffh,0ffh,07fh,0d7h,0ffh,0ffh,0d5h,0abh,0ffh,0ffh,06ah	; 7428  .R.............j
	defb 0ffh,0ffh,0ffh,07fh,057h,0ffh,0ffh,055h,0abh,0ffh,0ffh,06ah,013h,0ffh,0ffh,044h	; 7438  ....W..U...j...D
	defb 0feh,0a4h,000h,0ffh,0d8h,000h,000h,035h,0aah,0aah,0aah,0bah,08dh,055h,055h,058h	; 7448  .......5.....UUX
	defb 0ffh,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0fdh,020h,010h,084h,020h,004h,001h,024h,004h	; 7458  ....U... .. ..$.
	defb 0ffh,0ffh,0ffh,0ffh,0bah,0abh,05ah,0d6h,055h,0d6h,0b5h,06bh,010h,082h,010h,062h	; 7468  ......Z.U..k...b
	defb 019h,0a2h,031h,046h,012h,086h,018h,042h,050h,082h,010h,042h,0ffh,0fdh,0efh,0fdh	; 7478  ..1F...BP..B....
	defb 012h,092h,014h,052h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7488  ...R............
	defb 0fdh,0ffh,0ffh,0ffh,05ah,0dbh,0b4h,0ebh,020h,024h,06ah,014h,004h,080h,000h,041h	; 7498  ....Z... $j....A
	defb 030h,068h,068h,030h,030h,030h,030h,030h,070h,070h,070h,070h,070h,070h,070h,070h	; 74a8  0hh00000pppppppp
	defb 080h,000h,020h,000h,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0cch,0cch,0cch,0cch	; 74b8  .. .............
	defb 099h,099h,099h,099h,088h,088h,0c8h,088h,09dh,099h,099h,099h,08ah,088h,088h,0cch	; 74c8  ................
	defb 0ffh,0ffh,0ffh,0ffh,084h,002h,005h,001h,07fh,0ffh,0ffh,0feh,080h,000h,000h,001h	; 74d8  ................
	defb 037h,0fdh,0cfh,0feh,052h,094h,0a4h,0aah,033h,098h,0a4h,0cch,04ah,094h,0c4h,088h	; 74e8  7...R...3...J...
	defb 077h,0fdh,0afh,0d8h,000h,000h,000h,000h,000h,03dh,0bch,000h,013h,0c5h,0a3h,0c8h	; 74f8  w........=......
	defb 080h,000h,000h,001h,07fh,0ffh,0ffh,0feh,085h,000h,040h,001h,0ffh,0ffh,0ffh,0ffh	; 7508  ..........@.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0efh,055h,0ffh,0f7h,0c7h,0fch,0ffh,0f3h	; 7518  .........U......
	defb 0efh,0ddh,0ffh,0f7h,0e7h,0fch,0ffh,0f3h,04fh,0ddh,0ffh,0f7h,0a7h,0fch,0ffh,0f2h	; 7528  ........O.......
	defb 050h,050h,050h,050h,068h,068h,068h,028h,028h,028h,028h,028h,030h,010h,038h,030h	; 7538  PPPPhhh(((((0.80
	defb 080h,0f8h,01fh,000h,0aah,0e3h,08bh,0aah,0ffh,0cch,027h,0ffh,0cch,0c9h,013h,0ach	; 7548  ..........'.....
	defb 099h,099h,095h,0d9h,088h,099h,013h,0e8h,09ch,0c8h,005h,0d9h,089h,0cch,023h,0ech	; 7558  ..............#.
	defb 0ffh,0e3h,087h,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 7568  ................
	defb 037h,0ddh,0feh,0b7h,077h,0ddh,0ffh,0f7h,055h,049h,055h,0dah,031h,01ch,045h,05eh	; 7578  7...w...UIU.1.E^
	defb 049h,014h,045h,0d6h,07bh,0beh,0efh,0fah,073h,0b6h,0eeh,0bah,000h,000h,000h,000h	; 7588  I.E.{...s.......
	defb 010h,000h,080h,020h,0ffh,0ffh,0ffh,0ffh,044h,000h,000h,010h,0ffh,0ffh,0ffh,0ffh	; 7598  ... ....D.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0efh,055h,0ffh,0f7h,0c7h,0fch,0ffh,0f3h	; 75a8  .........U......
	defb 0efh,0ddh,0ffh,0f7h,0e7h,0fch,0ffh,0f3h,04fh,0ddh,0ffh,0f7h,0a7h,0fch,0ffh,0f2h	; 75b8  ........O.......
	defb 050h,070h,030h,050h,070h,070h,070h,030h,030h,030h,030h,030h,030h,010h,038h,030h	; 75c8  Pp0Pppp000000.80
	defb 003h,0ffh,0ffh,0ffh,0abh,08bh,0ffh,0ffh,0ffh,005h,0ffh,0ffh,08fh,0fah,0ffh,0ffh	; 75d8  ................
	defb 097h,005h,0ffh,0ffh,08fh,08bh,0ffh,0ffh,097h,087h,0ffh,0ffh,08fh,08bh,0ffh,0ffh	; 75e8  ................
	defb 097h,0d7h,0f7h,0ffh,08fh,0cfh,017h,0ffh,097h,0f8h,02fh,0ffh,08fh,0c0h,02fh,0ffh	; 75f8  ........../.../.
	defb 097h,080h,02bh,0ffh,08fh,080h,00dh,0ffh,0ffh,080h,05bh,0ffh,087h,022h,016h,0ffh	; 7608  ..+.......[.."..
	defb 07fh,000h,03eh,0ffh,0bfh,0b5h,056h,0ffh,05fh,000h,05fh,0ffh,03fh,0aah,03ah,0ffh	; 7618  ..>...V._._.?.:.
	defb 05fh,055h,05fh,0ffh,0bfh,0ffh,0fbh,0ffh,0ffh,0feh,05dh,0ffh,0ffh,0d4h,06fh,0ffh	; 7628  _U_.......]...o.
	defb 0ffh,0eah,03fh,035h,0ffh,0ffh,0abh,0a8h,0ffh,0ffh,0f6h,05dh,0bfh,05fh,0ffh,092h	; 7638  ..?5.......]._..
	defb 0ffh,0f5h,05fh,049h,0ffh,0feh,0f7h,0a2h,0bfh,0fbh,0ebh,0f8h,0bfh,0d7h,075h,0f2h	; 7648  .._I..........u.
	defb 050h,028h,078h,078h,050h,068h,028h,078h,038h,028h,028h,078h,030h,068h,068h,030h	; 7658  P(xxPh(x8((x0hh0
	defb 0ffh,0fdh,0aah,0f9h,0ffh,07fh,0fdh,07ch,0bfh,0feh,0d6h,09ah,0bfh,0f7h,0fbh,02dh	; 7668  .......|.......-
	defb 0ffh,0ffh,06dh,056h,0ffh,0fbh,0edh,0abh,0bfh,0ffh,0b6h,0d5h,0bfh,0fdh,052h,000h	; 7678  ..mV..........R.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0eah,0bfh,0ffh,0ffh,074h	; 7688  ...............t
	defb 0ffh,0ffh,0ffh,0b0h,0ffh,0ffh,0fah,0e4h,0bfh,0ffh,0f5h,031h,0ffh,0ffh,0f8h,0e0h	; 7698  ...........1....
	defb 0fah,0ffh,0d0h,00ch,0b5h,0ffh,0e9h,026h,050h,0ffh,0b2h,009h,010h,0fdh,050h,042h	; 76a8  .......&P.....PB
	defb 031h,0feh,0c2h,020h,010h,0fbh,091h,000h,012h,0feh,004h,002h,0ffh,0edh,000h,004h	; 76b8  1.. ............
	defb 050h,0f4h,002h,040h,0ffh,0f8h,011h,002h,0ffh,0eah,020h,000h,0ffh,0d0h,004h,001h	; 76c8  P..@...... .....
	defb 0ffh,0a0h,020h,010h,05eh,010h,000h,020h,002h,002h,000h,002h,020h,090h,004h,000h	; 76d8  .. .^.. .... ...
	defb 030h,070h,070h,070h,030h,070h,030h,030h,070h,030h,030h,030h,030h,070h,070h,070h	; 76e8  0ppp0p00p0000ppp
	defb 080h,000h,020h,000h,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0cch,0cch,0cch,0cch	; 76f8  .. .............
	defb 099h,099h,099h,099h,088h,088h,0c8h,088h,09dh,099h,099h,099h,0ffh,0ffh,0ffh,0ffh	; 7708  ................
	defb 000h,000h,000h,000h,088h,003h,0c0h,000h,08fh,05dh,057h,032h,0dch,089h,012h,0d7h	; 7718  .........]W2....
	defb 056h,069h,0abh,0c5h,074h,099h,03bh,05fh,05fh,0ebh,0aeh,0b2h,000h,000h,000h,010h	; 7728  Vi..t.;__.......
	defb 0ffh,085h,0a1h,0ffh,0ffh,070h,000h,0ffh,055h,02ah,06eh,0d5h,0b9h,02dh,084h,0fch	; 7738  .....p..U*n..-..
	defb 003h,035h,064h,0c1h,085h,025h,094h,0c8h,0ffh,072h,0e4h,0ffh,0ffh,080h,001h,0ffh	; 7748  .5d..%...r......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0efh,055h,0ffh,0f7h,0c7h,0fch,0ffh,0f3h	; 7758  .........U......
	defb 0efh,0ddh,0ffh,0f7h,0e7h,0fch,0ffh,0f3h,04fh,0ddh,0ffh,0f7h,0a7h,0fch,0ffh,0f2h	; 7768  ........O.......
	defb 050h,050h,050h,050h,078h,078h,078h,038h,038h,078h,038h,038h,030h,010h,038h,030h	; 7778  PPPPxxx88x880.80
	defb 0ffh,041h,001h,07fh,0ffh,0a1h,081h,07fh,0d7h,047h,007h,055h,0abh,0b9h,0b9h,0eah	; 7788  .A.......G.U....
	defb 0ffh,0d7h,0d7h,07fh,057h,0bfh,0bfh,055h,0abh,0ffh,0ffh,06ah,013h,0ffh,0ffh,044h	; 7798  ....W..U...j...D
	defb 0feh,0a4h,000h,0ffh,0d8h,000h,000h,035h,0aah,0aah,0aah,0bah,08dh,055h,055h,058h	; 77a8  .......5.....UUX
	defb 0ffh,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0fdh,020h,010h,084h,020h,004h,001h,024h,004h	; 77b8  ....U... .. ..$.
	defb 0ffh,0ffh,0ffh,0ffh,0bah,0abh,05ah,0d6h,055h,0d6h,0b5h,06bh,03fh,0ffh,0ffh,0fah	; 77c8  ......Z.U..k?...
	defb 078h,000h,000h,02eh,07dh,055h,055h,063h,0ffh,0ffh,0ffh,0ffh,090h,000h,040h,029h	; 77d8  x...}UUc......@)
	defb 0b2h,092h,014h,05bh,0dfh,0ffh,0ffh,0fbh,0c8h,000h,040h,017h,0d8h,042h,008h,013h	; 77e8  ...[......@..B..
	defb 0afh,0ffh,0ffh,0f7h,024h,008h,004h,02fh,02dh,000h,0a0h,0a7h,01fh,0ffh,0ffh,0fch	; 77f8  ....$../-.......
	defb 030h,068h,068h,030h,030h,030h,030h,030h,070h,070h,070h,070h,030h,030h,030h,030h	; 7808  0hh00000pppp0000
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7818  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7828  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7838  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7848  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0fch	; 7858  ................
	defb 0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7868  ................
	defb 066h,0ddh,06dh,06eh,0b7h,076h,0c6h,0f7h,065h,08eh,05ah,0bbh,0c9h,066h,0a2h,02fh	; 7878  f.mn.v..e.Z..f./
	defb 055h,051h,021h,065h,0a8h,092h,008h,025h,0c2h,040h,050h,08bh,039h,0a5h,082h,019h	; 7888  UQ!e...%.@P.9...
	defb 078h,038h,078h,060h,038h,078h,038h,078h,078h,038h,078h,078h,030h,030h,030h,030h	; 7898  x8x`8x8xx8xx0000
	defb 0a2h,04ah,04ah,0a4h,084h,090h,081h,015h,024h,028h,011h,0a9h,001h,012h,042h,04bh	; 78a8  .JJ.....$(....BK
	defb 06ah,028h,08dh,015h,000h,060h,024h,053h,095h,011h,000h,081h,008h,088h,091h,0c9h	; 78b8  j(...`$S........
	defb 041h,021h,044h,010h,028h,048h,001h,005h,031h,006h,092h,041h,086h,080h,000h,001h	; 78c8  A!D.(H..1..A....
	defb 048h,001h,031h,028h,001h,068h,001h,041h,002h,0d1h,000h,03fh,0a9h,003h,030h,049h	; 78d8  H.1(.h.A...?..0I
	defb 040h,058h,020h,051h,011h,024h,030h,0d1h,062h,000h,000h,053h,002h,002h,002h,041h	; 78e8  @X Q.$0.b..S...A
	defb 020h,048h,0a0h,0c1h,000h,000h,005h,045h,004h,044h,008h,055h,000h,000h,004h,07fh	; 78f8   H.....E.D.U....
	defb 004h,012h,000h,042h,011h,000h,000h,0bfh,000h,044h,002h,00fh,020h,000h,024h,003h	; 7908  ...B.....D.. .$.
	defb 008h,000h,000h,045h,000h,022h,000h,012h,010h,000h,008h,000h,021h,000h,000h,088h	; 7918  ...E."......!...
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,070h,070h,070h,070h,070h	; 7928  00000000000ppppp
	defb 07bh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh	; 7938  {...............
	defb 0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh	; 7948  ................
	defb 0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh	; 7958  ................
	defb 0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh	; 7968  ................
	defb 0ffh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh	; 7978  ........W.......
	defb 007h,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7988  ................
	defb 0fah,06bh,0abh,02ah,0feh,0b6h,0d6h,0b7h,0fbh,049h,00dh,0c9h,0bdh,093h,0a2h,0a3h	; 7998  .k.*.....I......
	defb 0fah,044h,093h,016h,0fch,0aah,044h,041h,0b8h,060h,080h,0a4h,0bdh,048h,022h,049h	; 79a8  .D....DA.`...H"I
	defb 020h,078h,078h,078h,020h,078h,078h,078h,038h,078h,078h,078h,030h,030h,030h,030h	; 79b8   xxx xxx8xxx0000
	defb 0f8h,0a2h,089h,010h,0fdh,008h,054h,045h,0bah,052h,00ah,088h,0b9h,021h,020h,022h	; 79c8  ......TE.R...! "
	defb 0fbh,004h,008h,054h,0fch,04eh,091h,000h,0bah,081h,042h,022h,0b8h,051h,000h,040h	; 79d8  ...T.N....B".Q.@
	defb 0fdh,024h,0a9h,008h,0fbh,042h,040h,080h,0bfh,0f5h,088h,022h,0bfh,0ffh,072h,000h	; 79e8  .$...B@...."..r.
	defb 0ffh,0ffh,0efh,040h,0ffh,0ffh,0ffh,0e1h,0bfh,0ffh,0ffh,0d4h,0bah,0ffh,0ffh,0a9h	; 79f8  ...@............
	defb 0f5h,0ffh,0ffh,072h,0b8h,0ffh,0ffh,0f4h,010h,0ffh,0fdh,0c0h,010h,0ffh,0ffh,051h	; 7a08  ...r...........Q
	defb 012h,0ffh,0d6h,020h,031h,0ffh,0fah,000h,010h,0ffh,0e0h,004h,0ffh,0feh,090h,020h	; 7a18  ... 1.......... 
	defb 050h,0ffh,001h,000h,0ffh,0fch,000h,090h,0ffh,0f0h,080h,002h,0ffh,0f8h,050h,000h	; 7a28  P.............P.
	defb 0ffh,0e0h,001h,000h,0beh,049h,002h,008h,009h,000h,020h,000h,000h,002h,001h,000h	; 7a38  .....I.... .....
	defb 030h,030h,030h,030h,030h,030h,030h,030h,070h,030h,030h,030h,070h,070h,070h,070h	; 7a48  00000000p000pppp
	defb 000h,083h,000h,040h,0ffh,0ffh,0ffh,0ffh,0aah,0d7h,0aah,0aah,055h,056h,0d5h,055h	; 7a58  ...@........UV.U
	defb 000h,046h,080h,000h,0ffh,0d7h,0ffh,0ffh,0aah,0c7h,0aah,0aah,000h,046h,000h,002h	; 7a68  .F...........F..
	defb 008h,046h,008h,002h,0ffh,0c7h,0ffh,0ffh,055h,067h,055h,055h,080h,046h,040h,000h	; 7a78  .F......UgUU.F@.
	defb 000h,04eh,040h,010h,0ffh,0c7h,0ffh,0ffh,0aah,0ceh,0aah,0aah,000h,056h,000h,002h	; 7a88  .N@..........V..
	defb 0ffh,0c7h,0ffh,0ffh,022h,0ffh,085h,030h,000h,000h,000h,001h,0b8h,00ah,082h,0bch	; 7a98  ...."..0........
	defb 003h,0d7h,0c8h,041h,090h,000h,006h,008h,0ffh,0ffh,0ffh,0ffh,0fch,0c7h,03fh,0ffh	; 7aa8  ...A..........?.
	defb 0feh,056h,07fh,0ffh,0ffh,014h,0ffh,0ffh,0ffh,085h,0ffh,0ffh,0d5h,046h,0aah,0aah	; 7ab8  .V...........F..
	defb 0ffh,0cfh,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,055h,047h,055h,055h,0aah,0c6h,0aeh,0aah	; 7ac8  ........UGUU....
	defb 038h,078h,038h,038h,038h,078h,038h,038h,078h,078h,078h,078h,038h,078h,038h,038h	; 7ad8  8x888x88xxxx8x88
	defb 0ffh,0d7h,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0d5h,047h,055h,055h,0aah,0ceh,0aah,0aah	; 7ae8  .........GUU....
	defb 0ffh,0c7h,0ffh,0ffh,055h,047h,055h,055h,0aah,0c6h,0aeh,0aah,010h,056h,004h,004h	; 7af8  ....UGUU.....V..
	defb 0ffh,0c7h,0ffh,0ffh,0d5h,057h,055h,055h,0aah,0d6h,0aah,0aah,081h,056h,000h,000h	; 7b08  .....WUU.....V..
	defb 0ffh,0d7h,0ffh,0ffh,055h,047h,055h,055h,020h,046h,004h,000h,004h,066h,024h,004h	; 7b18  ....UGUU F...f$.
	defb 0ffh,0c7h,0ffh,0bfh,0bah,0d7h,05ah,0d6h,055h,0c6h,0b5h,06bh,010h,0d7h,0ffh,0e2h	; 7b28  ......Z.U..k....
	defb 019h,0d7h,0fdh,046h,012h,0bfh,0d0h,042h,050h,082h,010h,042h,0ffh,0fdh,0efh,0fdh	; 7b38  ...F...BP..B....
	defb 012h,092h,014h,052h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b48  ...R............
	defb 0fdh,0ffh,0ffh,0ffh,05ah,0dbh,0b4h,0ebh,020h,024h,06ah,014h,004h,080h,000h,041h	; 7b58  ....Z... $j....A
	defb 038h,078h,038h,038h,038h,078h,038h,038h,070h,078h,070h,070h,070h,070h,070h,070h	; 7b68  8x888x88pxpppppp
	defb 000h,000h,000h,040h,0ffh,0ffh,0ffh,0ffh,0aah,0abh,0aah,0aah,055h,055h,055h,055h	; 7b78  ...@........UUUU
	defb 000h,001h,000h,000h,0ffh,0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,003h,0ffh,0ffh,0e0h	; 7b88  ................
	defb 0fch,014h,000h,03fh,0c3h,0ffh,0ffh,0d3h,03ch,000h,000h,03ch,040h,06eh,022h,082h	; 7b98  ...?....<..<@n".
	defb 0ceh,0eeh,077h,0ceh,05eh,044h,055h,06eh,052h,064h,055h,06bh,05ch,0adh,075h,05ah	; 7ba8  ..w.^DUnRdUk\.uZ
	defb 04ch,0efh,027h,05ah,053h,0b0h,002h,04ah,0dfh,000h,000h,0ebh,05ch,01dh,070h,0eah	; 7bb8  L.'ZS..J....\.p.
	defb 040h,000h,000h,002h,07fh,0ffh,0ffh,0feh,004h,000h,014h,000h,0ffh,0ffh,0ffh,0ffh	; 7bc8  @...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0f7h,0c7h,0ffh,0ffh,0f3h	; 7bd8  ................
	defb 0efh,0ffh,0ffh,0f7h,0e7h,0ffh,0ffh,0f3h,04fh,0ffh,0ffh,0f7h,0a7h,0ffh,0ffh,0f2h	; 7be8  ........O.......
	defb 038h,038h,038h,038h,058h,058h,058h,050h,050h,050h,050h,050h,038h,078h,078h,038h	; 7bf8  8888XXXPPPPP8xx8
	defb 0efh,0ffh,0ffh,0f7h,0e7h,01fh,0fah,0f3h,0cfh,0c5h,0a7h,0f7h,0a7h,031h,09dh,0f2h	; 7c08  .............1..
	defb 0efh,0fdh,0bfh,0f7h,047h,005h,0a2h,0f3h,0afh,0f9h,0bfh,0f6h,007h,005h,0a5h,0f2h	; 7c18  ....G...........
	defb 0efh,0f9h,0bfh,0f7h,0c7h,005h,0a2h,0f3h,0afh,0fdh,0bfh,0f6h,087h,001h,085h,0f2h	; 7c28  ................
	defb 0efh,0ffh,0ffh,0f7h,047h,0ffh,0ffh,0f3h,02fh,0ffh,0ffh,0f6h,007h,0ffh,0ffh,0f2h	; 7c38  ....G.../.......
	defb 0cfh,0d6h,0b5h,0f7h,0bah,0abh,05ah,0deh,055h,0d6h,0b5h,06bh,010h,082h,010h,042h	; 7c48  ......Z.U..k...B
	defb 019h,082h,030h,046h,012h,082h,010h,0c2h,050h,08ah,010h,042h,0ffh,0fdh,0efh,0fdh	; 7c58  ..0F....P..B....
	defb 012h,092h,014h,052h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c68  ...R............
	defb 0fdh,0ffh,0ffh,0ffh,05ah,0dbh,0b4h,0ebh,020h,024h,06ah,014h,004h,080h,000h,041h	; 7c78  ....Z... $j....A
	defb 038h,058h,058h,038h,038h,058h,058h,038h,070h,070h,070h,070h,070h,070h,070h,070h	; 7c88  8XX88XX8pppppppp
	defb 000h,000h,000h,040h,0ffh,0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7c98  ...@........UUUU
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,000h,000h,000h,002h	; 7ca8  ................
	defb 008h,040h,008h,002h,0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,080h,000h,040h,000h	; 7cb8  .@......UUUU..@.
	defb 000h,000h,040h,010h,0ffh,0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,000h,000h,000h,002h	; 7cc8  ..@.............
	defb 0ffh,0ffh,0ffh,0ffh,020h,044h,005h,030h,000h,000h,03ah,001h,09ch,00ah,080h,08ch	; 7cd8  .... D.0..:.....
	defb 000h,0d7h,0c8h,041h,084h,000h,006h,008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ce8  ...A............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,06ah,0d5h,0ffh,0f5h,040h,081h,0a7h,0e8h,060h,0c1h,001h	; 7cf8  .....j...@...`..
	defb 0f1h,0c3h,087h,08dh,0e6h,06ch,0d9h,031h,079h,0f3h,0e7h,0cdh,0e7h,0cfh,09fh,03dh	; 7d08  .....l.1y......=
	defb 038h,038h,038h,038h,038h,038h,038h,038h,078h,078h,078h,078h,028h,028h,028h,028h	; 7d18  88888888xxxx((((
	defb 0ffh,0ffh,0ffh,0fdh,0eah,0eah,0d5h,0abh,0f0h,040h,081h,001h,0e9h,0e3h,0c7h,08dh	; 7d28  .........@......
	defb 0f6h,04ch,099h,031h,069h,0f3h,0e7h,0cdh,0f7h,0cfh,09fh,03dh,07fh,0ffh,0ffh,0fdh	; 7d38  .L.1i......=....
	defb 0ffh,0ffh,0ffh,0ffh,0feh,090h,000h,003h,0f0h,000h,000h,002h,080h,000h,000h,001h	; 7d48  ................
	defb 0aah,0aah,0aah,0abh,07fh,0ffh,0ffh,0ffh,055h,055h,055h,055h,000h,000h,024h,000h	; 7d58  ........UUUU..$.
	defb 0ffh,0ffh,0ffh,0ffh,0bah,0abh,05ah,0d6h,055h,0d6h,0b5h,06bh,010h,082h,010h,042h	; 7d68  ......Z.U..k...B
	defb 019h,082h,010h,046h,012h,083h,010h,042h,050h,0a2h,010h,042h,0ffh,0fdh,0efh,0fdh	; 7d78  ...F...BP..B....
	defb 012h,092h,014h,052h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d88  ...R............
	defb 0fdh,0ffh,0ffh,0ffh,05ah,0dbh,0b4h,0ebh,020h,024h,06ah,014h,004h,080h,000h,041h	; 7d98  ....Z... $j....A
	defb 028h,068h,068h,068h,038h,038h,038h,038h,070h,070h,070h,070h,070h,070h,070h,070h	; 7da8  (hhh8888pppppppp
	defb 000h,000h,000h,040h,0ffh,0ffh,0ffh,0ffh,0aah,0abh,0aah,0aah,055h,055h,055h,055h	; 7db8  ...@........UUUU
	defb 000h,001h,000h,000h,0ffh,0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,0f0h,07fh,0ffh,007h	; 7dc8  ................
	defb 01fh,094h,001h,0f8h,01ch,07fh,0feh,039h,023h,080h,001h,0c0h,01ch,01dh,0b8h,039h	; 7dd8  .......9#......9
	defb 060h,000h,000h,006h,04fh,01ch,0cdh,082h,04fh,09ch,0cdh,0b3h,045h,088h,068h,0b2h	; 7de8  `...O...O...E.h.
	defb 047h,014h,058h,0c2h,045h,09ch,048h,0a2h,0cfh,0b6h,0edh,0b3h,04fh,036h,0edh,0b2h	; 7df8  G.X.E.H.....O6..
	defb 040h,000h,000h,002h,07fh,0ffh,0ffh,0feh,008h,050h,000h,010h,0ffh,0ffh,0ffh,0ffh	; 7e08  @........P......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0efh,055h,0ffh,0f7h,0c7h,0fch,0ffh,0f3h	; 7e18  .........U......
	defb 0efh,0ddh,0ffh,0f7h,0e7h,0fch,0ffh,0f3h,04fh,0ddh,0ffh,0f7h,0a7h,0fch,0ffh,0f2h	; 7e28  ........O.......
	defb 038h,038h,038h,038h,060h,060h,060h,020h,020h,020h,020h,020h,030h,050h,038h,030h	; 7e38  8888```     0P80
	defb 000h,000h,000h,040h,0ffh,0ffh,0ffh,0ffh,0aah,0abh,0aah,0aah,055h,055h,055h,055h	; 7e48  ...@........UUUU
	defb 000h,001h,000h,000h,0ffh,0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,0f0h,07fh,07fh,007h	; 7e58  ................
	defb 01fh,081h,081h,0f8h,01ch,07eh,07eh,039h,023h,081h,081h,0c0h,07ch,000h,000h,03fh	; 7e68  .....~~9#...|..?
	defb 040h,013h,0efh,002h,0dfh,0bbh,0efh,072h,05fh,0bah,0a5h,072h,0c9h,028h,086h,023h	; 7e78  @......r_..r.(.#
	defb 04fh,028h,084h,022h,049h,039h,0c5h,02ah,05fh,0b9h,0cfh,07bh,05fh,091h,0cfh,07ah	; 7e88  O(."I9.*_..{_..z
	defb 040h,000h,000h,003h,07fh,0ffh,0ffh,0feh,001h,002h,080h,090h,0ffh,0ffh,0ffh,0ffh	; 7e98  @...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0efh,055h,0ffh,0f7h,0c7h,0fch,0ffh,0f3h	; 7ea8  .........U......
	defb 0efh,0ddh,0ffh,0f7h,0e7h,0fch,0ffh,0f3h,04fh,0ddh,0ffh,0f7h,0a7h,0fch,0ffh,0f2h	; 7eb8  ........O.......
	defb 038h,038h,038h,038h,068h,068h,068h,060h,060h,060h,060h,060h,030h,050h,038h,030h	; 7ec8  8888hhh`````0P80
	defb 07bh,0ffh,0ffh,0feh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh	; 7ed8  {...............
	defb 0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh	; 7ee8  ................
	defb 0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh	; 7ef8  ................
	defb 0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh	; 7f08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0fch,057h,0ffh,0ffh,0fch,00fh,0ffh,0ffh,0fch	; 7f18  ........W.......
	defb 007h,0ffh,0ffh,0fch,0afh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f28  ................
	defb 0fah,06bh,0adh,06eh,0feh,0b6h,0d6h,0f7h,0fbh,049h,00ah,0bbh,0bdh,093h,0a2h,02fh	; 7f38  .k.n.....I...../
	defb 0fah,044h,091h,065h,0fch,0aah,04ah,025h,0b8h,060h,080h,08bh,0bdh,048h,022h,019h	; 7f48  .D.e..J%.`...H".
	defb 020h,078h,078h,020h,020h,078h,078h,078h,038h,078h,078h,078h,030h,030h,030h,030h	; 7f58   xx  xxx8xxx0000
	defb 0f8h,0a2h,089h,0a4h,0fdh,008h,054h,015h,0bah,052h,00ah,0a9h,0b9h,021h,020h,04bh	; 7f68  ......T..R...! K
	defb 0fbh,004h,008h,015h,0fch,04eh,091h,053h,0bah,081h,042h,081h,0b8h,051h,000h,0c9h	; 7f78  .....N.S..B..Q..
	defb 0fdh,024h,0a9h,010h,0fbh,042h,040h,005h,0bfh,0f5h,088h,041h,0bfh,0ffh,072h,001h	; 7f88  .$...B@....A..r.
	defb 0ffh,0ffh,0efh,028h,0ffh,0ffh,0ffh,0f1h,0bfh,0ffh,0ffh,0ffh,0bah,0ffh,0ffh,0c9h	; 7f98  ...(............
	defb 0f5h,0ffh,0ffh,0d1h,0b8h,0ffh,0ffh,0d1h,010h,0ffh,0fdh,0d3h,010h,0ffh,0ffh,041h	; 7fa8  ...............A
	defb 012h,0ffh,0d6h,0c1h,031h,0ffh,0fah,045h,010h,0ffh,0e0h,055h,0ffh,0feh,090h,07fh	; 7fb8  ....1..E...U....
	defb 050h,0ffh,001h,042h,0ffh,0fch,000h,0bfh,0ffh,0f0h,080h,00fh,0ffh,0f8h,050h,003h	; 7fc8  P..B..........P.
	defb 0ffh,0e0h,001h,045h,0beh,049h,002h,012h,009h,000h,020h,000h,000h,002h,001h,088h	; 7fd8  ...E.I.... .....
	defb 030h,030h,030h,030h,030h,030h,030h,030h,070h,030h,030h,070h,070h,070h,070h,070h	; 7fe8  00000000p00ppppp

; ----------------------------------------------------------------------
; DATOS relleno_7FF8: Ocho bytes entre los trozos y las baldosas
;   0x7ff8..0x8000  (8 bytes)
DATA_relleno_7FF8:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7ff8  ........

; ----------------------------------------------------------------------
; DATOS baldosas_del_suelo: 32 de 16 por 16 puntos: 32 bytes de puntos y 4
;   colores del Spectrum
;   0x8000..0x8480  (1152 bytes)
DATA_baldosas_del_suelo:
	defb 000h,000h,010h,000h,000h,000h,001h,000h,000h,000h,020h,03ch,000h,06fh,081h,0ffh	; 8000  .......... <.o..
	defb 00eh,023h,01fh,005h,01bh,012h,077h,01eh,07fh,089h,0dfh,013h,0ffh,02fh,0ffh,0ffh	; 8010  .#....w....../..
	defb 070h,074h,034h,020h,000h,000h,000h,000h,000h,000h,020h,008h,000h,000h,000h,044h	; 8020  pt4 ...... ....D
	defb 017h,000h,0bfh,080h,05fh,0c0h,037h,0d8h,088h,0feh,07bh,0feh,075h,0ffh,029h,0ffh	; 8030  ...._.7...{.u.).
	defb 0e7h,0ffh,0efh,0ffh,070h,070h,020h,030h,000h,00eh,000h,015h,007h,027h,007h,0ffh	; 8040  ....pp 0.....'..
	defb 00eh,0dfh,03fh,0feh,03bh,0bfh,03fh,0ffh,06eh,000h,05dh,001h,05fh,00bh,0efh,004h	; 8050  ..?.;.?.n.]._...
	defb 0ffh,069h,0dfh,03eh,0ffh,05fh,07fh,0bfh,074h,074h,074h,060h,000h,000h,098h,000h	; 8060  .i.>._..ttt`....
	defb 0fch,001h,0feh,0d0h,07fh,060h,0ffh,0e8h,0ffh,07ah,0ffh,0beh,000h,06eh,022h,0bfh	; 8070  .....`...z...n".
	defb 085h,0ffh,0d7h,07fh,0beh,0feh,07bh,0ffh,07fh,0ffh,0ffh,0feh,074h,070h,020h,060h	; 8080  ......{.....tp `
	defb 000h,000h,000h,000h,000h,000h,000h,004h,010h,000h,020h,040h,000h,001h,081h,080h	; 8090  .......... @....
	defb 00fh,0ech,007h,07ah,037h,01fh,06fh,037h,03fh,06fh,0ffh,03bh,05fh,0dfh,07fh,0b7h	; 80a0  ...z7.o7?o.;_...
	defb 070h,070h,074h,060h,000h,081h,007h,0e0h,017h,070h,00fh,0dch,037h,0feh,07fh,07eh	; 80b0  ppt`.....p..7..~
	defb 05fh,07eh,03fh,0fch,042h,0deh,001h,0feh,005h,07fh,082h,0bfh,093h,0ffh,01fh,07fh	; 80c0  _~?.B...........
	defb 08dh,0ffh,0b6h,0ffh,074h,070h,020h,060h,000h,000h,000h,000h,000h,001h,080h,090h	; 80d0  ....tp `........
	defb 008h,018h,060h,000h,006h,080h,089h,004h,013h,088h,00fh,0c2h,0a0h,00ch,00ch,017h	; 80e0  ..`.............
	defb 000h,04eh,040h,0c0h,08ch,008h,016h,022h,070h,070h,030h,030h,000h,080h,000h,0c0h	; 80f0  .N@...."pp00....
	defb 018h,000h,02ch,008h,01ch,01ch,000h,001h,004h,000h,080h,020h,001h,001h,026h,004h	; 8100  ..,........ ..&.
	defb 009h,048h,017h,080h,003h,001h,008h,04ch,041h,002h,0e0h,010h,070h,070h,030h,030h	; 8110  .H.....LA...pp00
	defb 000h,03dh,001h,056h,000h,0abh,040h,09bh,001h,0afh,004h,0abh,001h,0afh,094h,0abh	; 8120  .=.V..@.........
	defb 0b8h,0cbh,054h,0abh,0aah,0afh,08eh,0abh,0eeh,0efh,0beh,0abh,0afh,0bbh,054h,06bh	; 8130  ..T...........Tk
	defb 070h,060h,060h,060h,000h,000h,000h,000h,000h,008h,000h,004h,000h,040h,081h,080h	; 8140  p```.........@..
	defb 010h,024h,000h,0b8h,084h,055h,008h,0aah,080h,03eh,001h,02eh,020h,02fh,002h,066h	; 8150  .$...U...>.. /.f
	defb 086h,02eh,030h,0afh,070h,070h,030h,060h,000h,000h,000h,000h,002h,000h,000h,000h	; 8160  ..0.pp0`........
	defb 000h,000h,000h,000h,010h,002h,000h,000h,004h,010h,040h,004h,000h,040h,000h,000h	; 8170  ..........@..@..
	defb 084h,004h,010h,041h,048h,090h,0a2h,02ah,070h,070h,030h,030h,000h,000h,003h,080h	; 8180  ...AH..*pp00....
	defb 006h,0c0h,004h,0c0h,005h,0c0h,0aah,0eah,054h,0f5h,0fdh,0efh,0feh,0fbh,045h,0c4h	; 8190  ........T.....E.
	defb 005h,0c0h,004h,0c0h,085h,0c4h,016h,0c1h,04dh,0d0h,0a7h,0eah,070h,070h,030h,030h	; 81a0  ........M...pp00
	defb 000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,0aah,0aah,055h,055h,0efh,0deh	; 81b0  ............UU..
	defb 0ffh,0ffh,040h,004h,000h,040h,000h,000h,084h,004h,010h,041h,048h,090h,0a2h,02ah	; 81c0  ..@..@.....AH..*
	defb 070h,070h,030h,030h,000h,07ch,000h,083h,004h,0a0h,001h,008h,043h,000h,00ch,083h	; 81d0  pp00.|......C...
	defb 019h,036h,020h,05dh,064h,06ah,050h,055h,040h,0aah,0abh,055h,086h,0bah,085h,05fh	; 81e0  .6 ]djPU@..U..._
	defb 0aah,0bbh,04dh,07fh,070h,078h,078h,078h,03ch,000h,0e6h,002h,01bh,080h,035h,0f0h	; 81f0  ..M.pxxx<.....5.
	defb 02bh,0f0h,055h,0fch,0aah,0fch,04dh,07ch,0abh,07eh,056h,0feh,0bbh,0ffh,05fh,0ffh	; 8200  +.U...M|.~V..._.
	defb 0afh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,078h,070h,078h,030h,002h,000h,000h,000h	; 8210  ........xpx0....
	defb 000h,000h,000h,010h,040h,004h,000h,040h,00fh,000h,012h,0e0h,028h,03ch,022h,016h	; 8220  ....@..@....(<".
	defb 040h,0abh,091h,0d7h,0ceh,0bfh,095h,0dfh,02bh,0ffh,0bfh,0ffh,070h,070h,078h,078h	; 8230  @.......+...ppxx
	defb 010h,01fh,080h,0e0h,0c1h,008h,022h,001h,07dh,002h,0eeh,0a0h,0bfh,008h,05dh,003h	; 8240  ......".}.....].
	defb 0bch,01eh,05ch,035h,0beh,02ah,0ffh,055h,0feh,0ebh,0ffh,0d7h,0ffh,0fdh,0ffh,0ffh	; 8250  ..\5.*.U........
	defb 070h,078h,078h,078h,03ch,080h,027h,039h,040h,0cch,044h,00eh,090h,035h,0a2h,01eh	; 8260  pxxx<.'9@.D..5..
	defb 066h,02eh,0c5h,03eh,0cah,0ffh,0d5h,077h,08bh,0efh,0bfh,0bfh,0efh,07fh,0ffh,0bfh	; 8270  f..>...w........
	defb 0beh,0ffh,0ffh,0ffh,078h,038h,078h,078h,000h,020h,004h,000h,000h,000h,000h,000h	; 8280  ....x8xx. ......
	defb 020h,000h,002h,000h,000h,084h,07fh,0ffh,090h,000h,080h,017h,0fdh,000h,080h,008h	; 8290   ...............
	defb 07fh,0ffh,047h,0ffh,047h,0ffh,04fh,011h,070h,070h,078h,038h,004h,000h,000h,000h	; 82a0  ..G.G.O.ppx8....
	defb 000h,080h,000h,000h,010h,008h,000h,000h,040h,040h,0ffh,0ffh,010h,004h,0a0h,001h	; 82b0  ........@@......
	defb 001h,058h,074h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,011h,011h,070h,070h,038h,038h	; 82c0  .Xt.........pp88
	defb 004h,000h,000h,020h,020h,000h,000h,000h,080h,002h,000h,040h,021h,004h,0ffh,0feh	; 82d0  ...  ......@!...
	defb 000h,009h,0e8h,001h,000h,0bfh,010h,001h,0ffh,0ffh,0ffh,0e3h,0ffh,0e3h,011h,033h	; 82e0  ...............3
	defb 070h,070h,038h,038h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h	; 82f0  pp88............
	defb 010h,002h,000h,000h,004h,010h,0a0h,004h,080h,040h,0c0h,000h,0e4h,004h,0e0h,041h	; 8300  .........@.....A
	defb 0f0h,090h,0fah,02ah,070h,070h,030h,030h,0f8h,078h,08fh,08fh,098h,098h,089h,0c9h	; 8310  ...*pp00.x......
	defb 098h,09ch,0c9h,089h,098h,098h,089h,0c9h,098h,098h,08dh,0c9h,098h,098h,089h,08dh	; 8320  ................
	defb 098h,098h,0c9h,089h,098h,0d8h,089h,089h,050h,050h,050h,050h,0f8h,078h,08fh,08fh	; 8330  ........PPPP.x..
	defb 098h,098h,089h,0c9h,098h,09ch,0c9h,089h,098h,098h,07fh,0ffh,090h,000h,080h,017h	; 8340  ................
	defb 0fdh,000h,080h,008h,0ffh,0ffh,0c7h,0ffh,0c7h,0ffh,0cfh,011h,050h,050h,078h,038h	; 8350  ............PPx8
	defb 0f8h,078h,08fh,08fh,098h,098h,089h,0c9h,098h,09ch,0c9h,089h,098h,098h,0ffh,0ffh	; 8360  .x..............
	defb 010h,004h,0a0h,001h,001h,058h,074h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,011h,011h	; 8370  .....Xt.........
	defb 050h,050h,038h,038h,0f8h,078h,08fh,08fh,098h,098h,089h,0c9h,098h,09ch,0c9h,089h	; 8380  PP88.x..........
	defb 098h,098h,0ffh,0feh,000h,009h,0e8h,001h,000h,0bfh,010h,001h,0ffh,0ffh,0ffh,0e3h	; 8390  ................
	defb 0ffh,0e3h,011h,033h,050h,050h,038h,038h,0f8h,078h,08fh,08fh,098h,098h,089h,0c9h	; 83a0  ...3PP88.x......
	defb 098h,09ch,0c9h,089h,098h,098h,089h,0c9h,098h,098h,08dh,0c9h,0d8h,098h,0e9h,08dh	; 83b0  ................
	defb 0f8h,098h,0f9h,089h,0fch,0d8h,0ffh,089h,050h,050h,050h,050h,000h,000h,000h,000h	; 83c0  ........PPPP....
	defb 082h,000h,080h,000h,0c0h,000h,0e0h,000h,0e0h,002h,0f2h,000h,0f8h,010h,0f8h,004h	; 83d0  ................
	defb 0fch,040h,0feh,000h,0ffh,004h,0ffh,001h,0ffh,090h,0ffh,0eah,070h,070h,030h,030h	; 83e0  .@..........pp00
	defb 000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,010h,002h,0f8h,0f8h	; 83f0  ................
	defb 08fh,09fh,098h,088h,089h,099h,098h,0c8h,089h,09dh,0d8h,088h,089h,099h,098h,0c8h	; 8400  ................
	defb 070h,070h,050h,050h,001h,0ffh,003h,088h,017h,099h,08bh,0c8h,01fh,059h,02fh,06ch	; 8410  ppPP.........Y/l
	defb 05fh,079h,0ffh,0b8h,0b1h,019h,08eh,01ch,083h,029h,0ffh,0cch,090h,035h,080h,00eh	; 8420  _y.......)...5..
	defb 081h,002h,0ffh,0ffh,072h,050h,050h,050h,0ffh,000h,088h,0c0h,099h,0e8h,089h,0f1h	; 8430  ....rPPP........
	defb 09ah,0f8h,0abh,0fch,09dh,0feh,08fh,0feh,09bh,0f7h,0afh,0dfh,097h,07fh,09dh,0ffh	; 8440  ................
	defb 0abh,0b6h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,050h,070h,050h,050h,040h,000h,000h,000h	; 8450  ........PpPP@...
	defb 004h,002h,001h,0c0h,003h,0e1h,00fh,0f8h,01fh,0fch,07fh,0feh,080h,05fh,080h,0efh	; 8460  ............._..
	defb 088h,05fh,080h,0ebh,088h,05fh,0c0h,0aah,088h,05dh,080h,0eah,072h,070h,050h,050h	; 8470  ._..._...]..rpPP

; ----------------------------------------------------------------------
; DATOS figuras: 48: alto, ancho en bytes y, en cada linea, las mascaras y
;   luego los puntos. La 11, un jinete que apunta a la izquierda, no se usa
;   0x8480..0xa784  (8964 bytes)
DATA_figuras:
	defb 018h,003h,0ffh,0ffh,00fh,000h,000h,000h,0ffh,0e0h,02fh,000h,000h,020h,0ffh,0cfh	; 8480  ........../.. ..
	defb 06fh,000h,00fh,060h,0ffh,0dfh,0efh,000h,01fh,0e0h,0ffh,0d0h,0cfh,000h,010h,0c0h	; 8490  o..`............
	defb 0ffh,097h,09fh,000h,017h,080h,0ffh,0a1h,0cfh,000h,021h,0c0h,0ffh,0b1h,027h,000h	; 84a0  ..........!...'.
	defb 031h,020h,0ffh,032h,097h,000h,032h,090h,0fch,07dh,017h,000h,07dh,010h,0f9h,0f6h	; 84b0  1 .2..2..}..}...
	defb 017h,001h,0f6h,010h,0f3h,058h,027h,003h,058h,020h,0e6h,000h,06fh,006h,000h,060h	; 84c0  .....X'.X ..o..`
	defb 0cdh,0c1h,0afh,00dh,0c1h,0a0h,098h,03eh,06fh,018h,03eh,060h,0a3h,090h,0cfh,020h	; 84d0  .......>o.>`... 
	defb 010h,0c0h,08fh,03fh,08fh,000h,03fh,080h,0ffh,07fh,02fh,000h,07fh,020h,0ffh,078h	; 84e0  ...?..?.../.. .x
	defb 0cfh,000h,078h,0c0h,0ffh,07bh,0efh,000h,07bh,0e0h,0ffh,03bh,02fh,000h,03bh,020h	; 84f0  ..x..{..{..;/.; 
	defb 0ffh,0b0h,00fh,000h,030h,000h,0ffh,03bh,0ffh,000h,038h,000h,0ffh,063h,0ffh,000h	; 8500  ....0..;..8..c..
	defb 060h,000h,018h,003h,0ffh,0f1h,07fh,000h,001h,000h,0ffh,083h,07fh,000h,003h,000h	; 8510  `...............
	defb 0ffh,02bh,07fh,000h,02bh,000h,0feh,06eh,07fh,000h,06eh,000h,0feh,0bah,07fh,000h	; 8520  .+..+..n..n.....
	defb 0bah,000h,0feh,0c6h,0ffh,000h,0c6h,000h,0f8h,0feh,03fh,000h,0feh,000h,0f3h,0d7h	; 8530  ..........?.....
	defb 09fh,003h,0d7h,080h,0f4h,044h,04fh,004h,044h,040h,0e4h,000h,02fh,004h,000h,020h	; 8540  .....DO.D@../.. 
	defb 0e8h,02ah,02fh,008h,02ah,020h,0e8h,0b2h,02fh,008h,0b2h,020h,0e8h,074h,02fh,008h	; 8550  .*/.* ../.. .t/.
	defb 074h,020h,0e4h,034h,02fh,004h,034h,020h,0f3h,024h,04fh,003h,024h,040h,0f8h,0ech	; 8560  t .4/.4 .$O.$@..
	defb 09fh,000h,0ech,080h,0f3h,07fh,03fh,003h,07fh,000h,0f7h,066h,0bfh,007h,066h,080h	; 8570  ......?....f..f.
	defb 0f7h,025h,0bfh,007h,025h,080h,0f7h,03bh,09fh,007h,03bh,080h,0f3h,0a3h,0dfh,003h	; 8580  .%..%..;..;.....
	defb 0a3h,0c0h,0fbh,0abh,0dfh,003h,0a3h,0c0h,0f9h,0a9h,0dfh,001h,0a1h,0c0h,0fbh,00ch	; 8590  ................
	defb 0dfh,003h,000h,0c0h,018h,003h,0fch,07fh,0ffh,000h,000h,000h,0fdh,007h,0ffh,001h	; 85a0  ................
	defb 000h,000h,0fch,0f3h,0ffh,000h,0f0h,000h,0fdh,0fbh,0ffh,001h,0f8h,000h,0fdh,00bh	; 85b0  ................
	defb 0ffh,001h,008h,000h,0f9h,0e9h,0ffh,001h,0e8h,000h,0f3h,085h,0ffh,003h,084h,000h	; 85c0  ................
	defb 0e4h,08dh,0ffh,004h,08ch,000h,0e9h,06ch,0ffh,009h,06ch,000h,0e8h,0beh,07fh,008h	; 85d0  .......l..l.....
	defb 0beh,000h,0e8h,0ffh,01fh,008h,0ffh,000h,0e4h,077h,0cfh,004h,077h,0c0h,0f4h,003h	; 85e0  .........w..w...
	defb 067h,004h,003h,060h,0f7h,01dh,033h,007h,01dh,030h,0f4h,0e8h,0d9h,004h,0e8h,0d8h	; 85f0  g..`..3..0......
	defb 0f3h,012h,004h,003h,010h,004h,0f1h,0fch,0f9h,001h,0fch,000h,0f4h,0feh,0ffh,004h	; 8600  ................
	defb 0feh,000h,0f3h,01eh,0ffh,003h,01eh,000h,0f7h,0deh,0ffh,007h,0deh,000h,0f4h,0dch	; 8610  ................
	defb 0ffh,004h,0dch,000h,0f0h,00dh,0ffh,000h,00ch,000h,0ffh,0dch,0ffh,000h,01ch,000h	; 8620  ................
	defb 0ffh,0c6h,0ffh,000h,006h,000h,018h,003h,0ffh,080h,07fh,000h,000h,000h,0ffh,0bbh	; 8630  ................
	defb 07fh,000h,03bh,000h,0ffh,0bfh,03fh,000h,03fh,000h,0ffh,09fh,09fh,000h,01fh,080h	; 8640  ..;...?.?.......
	defb 0ffh,0c5h,0dfh,000h,005h,0c0h,0ffh,0dah,09fh,000h,01ah,080h,0ffh,090h,05fh,000h	; 8650  .............._.
	defb 010h,040h,0ffh,0b9h,0cfh,000h,039h,0c0h,0ffh,03bh,06fh,000h,03bh,060h,0fch,076h	; 8660  .@....9..;o.;`.v
	defb 0efh,000h,076h,0e0h,0f9h,0d9h,0efh,001h,0d9h,0e0h,0f3h,027h,0cfh,003h,027h,0c0h	; 8670  ..v........'..'.
	defb 0e6h,07fh,09fh,006h,07fh,080h,0cdh,0bfh,05fh,00dh,0bfh,040h,098h,000h,09fh,018h	; 8680  ........_..@....
	defb 000h,080h,0a3h,08fh,0bfh,020h,01fh,080h,08fh,03fh,08fh,000h,03fh,080h,0ffh,07fh	; 8690  ..... ...?..?...
	defb 02fh,000h,07fh,020h,0ffh,078h,0cfh,000h,078h,0c0h,0ffh,07bh,0efh,000h,07bh,0e0h	; 86a0  /.. .x..x..{..{.
	defb 0ffh,03bh,02fh,000h,03bh,020h,0ffh,0b0h,00fh,000h,030h,000h,0ffh,03bh,0ffh,000h	; 86b0  .;/.; ....0..;..
	defb 038h,000h,0ffh,063h,0ffh,000h,060h,000h,018h,003h,0ffh,083h,0ffh,000h,000h,000h	; 86c0  8..c..`.........
	defb 0ffh,03bh,0ffh,000h,038h,000h,0fch,068h,07fh,000h,068h,000h,0fdh,06bh,07fh,001h	; 86d0  .;..8..h..h..k..
	defb 06bh,000h,0fdh,0bbh,07fh,001h,0bbh,000h,0fdh,0c7h,07fh,001h,0c7h,000h,0fch,0feh	; 86e0  k...............
	defb 07fh,000h,0feh,000h,0f8h,054h,03fh,000h,054h,000h,0fbh,083h,09fh,003h,083h,080h	; 86f0  .....T?.T.......
	defb 0f3h,0c7h,0dfh,003h,0c7h,0c0h,0f7h,0edh,0dfh,007h,0edh,0c0h,0f7h,07dh,0dfh,007h	; 8700  .............}..
	defb 07dh,0c0h,0f7h,0bbh,0dfh,007h,0bbh,0c0h,0f3h,0fbh,0dfh,003h,0fbh,0c0h,0fbh,0fbh	; 8710  }...............
	defb 09fh,003h,0fbh,080h,0f9h,0b7h,03fh,001h,0b7h,000h,0f2h,07fh,03fh,002h,07fh,000h	; 8720  ......?.....?...
	defb 0f7h,066h,0bfh,007h,066h,080h,0f7h,025h,0bfh,007h,025h,080h,0f7h,03bh,09fh,007h	; 8730  .f..f..%..%..;..
	defb 03bh,080h,0f3h,0a3h,0dfh,003h,0a3h,0c0h,0fbh,0abh,0dfh,003h,0a3h,0c0h,0f9h,0a9h	; 8740  ;...............
	defb 0dfh,001h,0a1h,0c0h,0fbh,00ch,0dfh,003h,000h,0c0h,018h,003h,0fch,001h,0ffh,000h	; 8750  ................
	defb 000h,000h,0fdh,0ddh,0ffh,001h,0dch,000h,0fch,0fdh,0ffh,000h,0fch,000h,0f1h,0f9h	; 8760  ................
	defb 0ffh,001h,0f8h,000h,0f7h,0a3h,0ffh,007h,0a0h,000h,0f1h,05bh,0ffh,001h,058h,000h	; 8770  ...........[..X.
	defb 0e6h,009h,0ffh,006h,008h,000h,0efh,09dh,0ffh,00fh,09ch,000h,0eeh,0dch,0ffh,00eh	; 8780  ................
	defb 0dch,000h,0efh,07eh,03fh,00fh,07eh,000h,0e7h,0f7h,09fh,007h,0f7h,080h,0f7h,0f1h	; 8790  ...~?.~.........
	defb 0cfh,007h,0f1h,0c0h,0f1h,0cbh,067h,001h,0cbh,060h,0fah,03dh,033h,002h,03dh,030h	; 87a0  ......g..`.=3.=0
	defb 0f9h,0f8h,0d9h,001h,0f8h,0d8h,0f9h,0fah,005h,001h,0f8h,004h,0f1h,0fch,0f9h,001h	; 87b0  ................
	defb 0fch,000h,0f4h,0feh,0ffh,004h,0feh,000h,0f3h,01eh,0ffh,003h,01eh,000h,0f7h,0deh	; 87c0  ................
	defb 0ffh,007h,0deh,000h,0f4h,0dch,0ffh,004h,0dch,000h,0f0h,00dh,0ffh,000h,00ch,000h	; 87d0  ................
	defb 0ffh,0dch,0ffh,000h,01ch,000h,0ffh,0c6h,0ffh,000h,006h,000h,020h,005h,0ffh,0ffh	; 87e0  ............ ...
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 87f0  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 8800  ................
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0e0h,0ffh,000h,000h,000h,000h,000h	; 8810  ................
	defb 0ffh,0ffh,0feh,00eh,00fh,000h,000h,000h,00eh,000h,0ffh,0ffh,0e0h,0f1h,0efh,000h	; 8820  ................
	defb 000h,000h,0f1h,0e0h,0ffh,0ffh,08dh,098h,027h,000h,000h,00dh,098h,020h,0ffh,086h	; 8830  ........'.... ..
	defb 033h,080h,0d3h,000h,000h,033h,080h,0d0h,0ffh,030h,0d8h,047h,0b9h,000h,030h,0d8h	; 8840  3....3...0.G..0.
	defb 047h,0b8h,0ffh,078h,060h,02eh,0fch,000h,078h,060h,02eh,0fch,0ffh,04bh,08ch,073h	; 8850  G..x`...x`...K.s
	defb 03ah,000h,04bh,08ch,073h,03ah,0feh,05eh,059h,0fch,0f6h,000h,05eh,059h,0fch,0f6h	; 8860  :.K.s:.^Y...^Y..
	defb 080h,0bbh,0fbh,0ffh,0c4h,000h,0bbh,0fbh,0ffh,0c4h,03bh,0c1h,05bh,0feh,011h,03bh	; 8870  ..........;.[..;
	defb 0c1h,05bh,0feh,000h,047h,0fah,0a7h,0fch,0ffh,047h,0fah,0a7h,0fch,000h,08bh,0fdh	; 8880  .[..G....G......
	defb 057h,0f9h,0ffh,08bh,0fdh,057h,0f8h,000h,09bh,0feh,0a7h,0cbh,0ffh,09bh,0feh,0a7h	; 8890  W....W..........
	defb 0c8h,000h,08dh,0fbh,00fh,03bh,0ffh,08dh,0fbh,00fh,038h,000h,045h,0f5h,0afh,0f8h	; 88a0  .....;....8.E...
	defb 07fh,045h,0f5h,0afh,0f8h,000h,025h,0efh,0b5h,0ffh,00fh,025h,0efh,0b5h,0ffh,000h	; 88b0  .E....%....%....
	defb 0a6h,0f8h,00eh,0ffh,0e7h,026h,0f8h,00eh,0ffh,0e0h,096h,0f3h,0d3h,00fh,0f3h,016h	; 88c0  .....&..........
	defb 0f0h,013h,00fh,0f0h,095h,0c7h,0dch,070h,0f9h,015h,0c0h,01ch,070h,0f8h,03bh,09fh	; 88d0  .......p....p.;.
	defb 0c1h,01fh,01dh,03bh,080h,000h,01fh,01ch,077h,03fh,0ffh,0cfh,09ch,077h,000h,000h	; 88e0  ...;....w?...w..
	defb 00fh,09ch,067h,07fh,0ffh,0e3h,0ceh,067h,000h,000h,003h,0ceh,04eh,07fh,0ffh,0f8h	; 88f0  ..g....g....N...
	defb 0e0h,04eh,000h,000h,000h,0e0h,00eh,07fh,0ffh,0feh,073h,00eh,000h,000h,000h,070h	; 8900  .N........s....p
	defb 0e9h,07fh,0ffh,0ffh,039h,009h,000h,000h,000h,038h,0efh,07fh,0ffh,0ffh,0bdh,00fh	; 8910  ....9....8......
	defb 000h,000h,000h,03ch,0e0h,07fh,0ffh,0ffh,081h,000h,000h,000h,000h,000h,020h,005h	; 8920  ...<.......... .
	defb 0ffh,0ffh,0ffh,0c4h,043h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0d1h,018h,000h	; 8930  ....C...........
	defb 000h,000h,011h,018h,0ffh,0ffh,0ffh,08ah,0e6h,000h,000h,000h,00ah,0e6h,0ffh,0ffh	; 8940  ................
	defb 0ffh,034h,000h,000h,000h,000h,034h,008h,0ffh,0ffh,0f8h,040h,0f3h,000h,000h,000h	; 8950  .4....4....@....
	defb 040h,0f0h,0ffh,0ffh,0e3h,081h,0b9h,000h,000h,003h,081h,0b8h,0ffh,0ffh,0ech,007h	; 8960  @...............
	defb 0fch,000h,000h,00ch,007h,0fch,0ffh,0e1h,0c2h,08fh,07ah,000h,000h,002h,08fh,07ah	; 8970  ..........z....z
	defb 0ffh,0cch,01ch,07fh,0b6h,000h,00ch,01ch,07fh,0b6h,0ffh,09eh,063h,027h,0c6h,000h	; 8980  ............c'..
	defb 01eh,063h,027h,0c6h,0ffh,013h,006h,079h,0c8h,000h,013h,006h,079h,0c8h,0feh,057h	; 8990  .c'....y....y..W
	defb 0feh,0feh,073h,000h,057h,0feh,0feh,070h,0fch,0edh,056h,0ffh,087h,000h,0edh,056h	; 89a0  ..s.W..p..V....V
	defb 0ffh,080h,0e1h,0f0h,0adh,0ffh,0bfh,001h,0f0h,0adh,0ffh,080h,0cfh,0feh,055h,0ffh	; 89b0  ..............U.
	defb 03fh,00fh,0feh,055h,0ffh,000h,093h,0feh,0adh,0ffh,07fh,013h,0feh,0adh,0ffh,000h	; 89c0  ?..U............
	defb 027h,0ffh,055h,0ffh,07fh,027h,0ffh,055h,0ffh,000h,04dh,0fdh,0abh,0ffh,07fh,04dh	; 89d0  '.U..'.U..M....M
	defb 0fdh,0abh,0ffh,000h,04dh,0fdh,0c3h,0ffh,07fh,04dh,0fdh,0c3h,0ffh,000h,046h,07eh	; 89e0  ....M....M....F~
	defb 0ebh,0f8h,01fh,046h,07eh,0ebh,0f8h,000h,021h,0bfh,069h,0ffh,0cfh,021h,0bfh,069h	; 89f0  ...F~...!.i..!.i
	defb 0ffh,0c0h,090h,0dfh,06dh,0ffh,0efh,010h,0dfh,06dh,0ffh,0e0h,0c8h,067h,082h,0f8h	; 8a00  ....m....m...g..
	defb 0e7h,008h,067h,082h,0f8h,0e0h,098h,0bbh,0b4h,081h,0d7h,018h,0bbh,084h,085h,0d0h	; 8a10  ..g.............
	defb 0a0h,0bbh,0c7h,0a3h,0b7h,020h,0bbh,0c7h,083h,0b0h,091h,03bh,0f0h,00eh,073h,011h	; 8a20  ..... .....;..s.
	defb 03bh,0f0h,00eh,070h,0ceh,039h,0f9h,0dch,039h,00eh,039h,0f8h,01ch,038h,0e0h,09ch	; 8a30  ;..p.9..9.9..8..
	defb 07ch,0d9h,09dh,000h,01ch,07ch,018h,01ch,0ffh,0ceh,012h,0d3h,0cch,000h,00eh,012h	; 8a40  |....|..........
	defb 010h,00ch,0ffh,0e5h,00eh,0c7h,0e6h,000h,005h,00eh,000h,006h,0ffh,0f7h,0a0h,0ffh	; 8a50  ................
	defb 0f7h,000h,007h,080h,000h,007h,0ffh,0f0h,03fh,0ffh,0f0h,000h,000h,000h,000h,000h	; 8a60  ........?.......
	defb 020h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 8a70   ...............
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0f8h,00fh,000h,000h,000h,000h,000h	; 8a80  ................
	defb 0ffh,0ffh,0fch,042h,0e7h,000h,000h,000h,002h,0e0h,0ffh,0ffh,0f9h,01dh,017h,000h	; 8a90  ...B............
	defb 000h,001h,01dh,010h,0ffh,0ffh,0fah,0e2h,007h,000h,000h,002h,0e2h,000h,0ffh,0ffh	; 8aa0  ................
	defb 0e1h,001h,0f3h,000h,000h,001h,001h,0f0h,0ffh,0c3h,0cch,083h,0b9h,000h,000h,00ch	; 8ab0  ................
	defb 083h,0b8h,0ffh,099h,0d0h,087h,0fch,000h,018h,010h,087h,0fch,0ffh,0bdh,0d3h,04fh	; 8ac0  ...............O
	defb 07ah,000h,03ch,013h,04fh,07ah,0ffh,0a6h,006h,02fh,0b6h,000h,026h,006h,02fh,0b6h	; 8ad0  z.<.Oz.../..&./.
	defb 0feh,02fh,0feh,077h,086h,000h,02fh,0feh,077h,086h,0f8h,0dah,0adh,0f9h,090h,000h	; 8ae0  ./.w../.w.......
	defb 0dah,0adh,0f9h,090h,0f3h,0e1h,05dh,0feh,067h,003h,0e1h,05dh,0feh,060h,0c7h,0fch	; 8af0  ......].g..].`..
	defb 0abh,0ffh,00fh,007h,0fch,0abh,0ffh,000h,09fh,0fdh,05bh,0feh,07fh,01fh,0fdh,05bh	; 8b00  ..........[....[
	defb 0feh,000h,02fh,0feh,0abh,0feh,0ffh,02fh,0feh,0abh,0feh,000h,04fh,0efh,057h,0fah	; 8b10  ../..../....O.W.
	defb 0ffh,04fh,0efh,057h,0fah,000h,097h,0efh,087h,0feh,0ffh,097h,0efh,087h,0feh,000h	; 8b20  .O.W............
	defb 099h,0f7h,0d7h,0fah,07fh,099h,0f7h,0d7h,0fah,000h,08eh,0fbh,0d2h,0f7h,07fh,08eh	; 8b30  ................
	defb 0fbh,0d2h,0f7h,000h,081h,07fh,01ah,0f7h,03fh,081h,07fh,01ah,0f7h,000h,040h,0feh	; 8b40  ........?.....@.
	defb 045h,0e3h,0bfh,040h,0feh,005h,0e3h,080h,021h,0f8h,0e9h,0ebh,0bfh,021h,0f8h,009h	; 8b50  E..@....!....!..
	defb 0e3h,080h,099h,0c3h,0eeh,0c9h,0bfh,019h,0c0h,00eh,0c1h,080h,0c6h,0e7h,0e3h,0d1h	; 8b60  ................
	defb 0bfh,006h,0e0h,003h,0c1h,080h,0f1h,073h,0cfh,007h,03fh,001h,070h,00fh,007h,000h	; 8b70  .......s..?.p...
	defb 0f9h,0a9h,0dfh,00eh,07fh,001h,0a8h,01fh,00eh,000h,0fbh,0a5h,0dch,038h,0ffh,003h	; 8b80  .............8..
	defb 0a4h,01ch,038h,000h,0fbh,099h,0d1h,0b3h,0ffh,003h,098h,010h,030h,000h,0f9h,003h	; 8b90  ..8.........0...
	defb 0c7h,0a7h,0ffh,001h,000h,000h,020h,000h,0fch,07fh,0ffh,08fh,0ffh,000h,000h,000h	; 8ba0  ...... .........
	defb 000h,000h,020h,002h,0ffh,0ffh,000h,000h,0fch,007h,000h,000h,0f9h,097h,001h,090h	; 8bb0  .. .............
	defb 0fbh,0d7h,003h,0d0h,0f1h,0e7h,001h,0e0h,0f7h,087h,007h,080h,0f1h,0f7h,001h,0f0h	; 8bc0  ................
	defb 0fdh,017h,001h,010h,0f8h,097h,000h,090h,0fbh,057h,003h,050h,0e3h,0b7h,003h,0b0h	; 8bd0  .........W.P....
	defb 08dh,0a0h,00dh,0a0h,0bdh,0c6h,03dh,0c6h,09fh,0f9h,01fh,0f9h,0cdh,0f9h,00dh,0f9h	; 8be0  ......=.........
	defb 0e0h,0f7h,000h,0f7h,0f9h,020h,001h,020h,0fbh,047h,003h,040h,0fah,0b7h,002h,0b0h	; 8bf0  ..... . .G.@....
	defb 0fah,0f3h,002h,0f0h,0f9h,0fbh,001h,0f8h,0fch,0f9h,000h,0f8h,0feh,07dh,000h,07ch	; 8c00  .............}.|
	defb 0ffh,03dh,000h,03ch,0ffh,0bdh,000h,03ch,0ffh,0b1h,000h,030h,0ffh,09bh,000h,018h	; 8c10  .=.<...<...0....
	defb 0ffh,0dbh,000h,018h,0ffh,0d9h,000h,018h,0ffh,0cdh,000h,00ch,0ffh,0e1h,000h,000h	; 8c20  ................
	defb 0ffh,0ffh,000h,000h,020h,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 8c30  .... ...........
	defb 000h,000h,0fch,007h,0ffh,000h,000h,000h,0f9h,097h,0ffh,001h,090h,000h,0fbh,097h	; 8c40  ................
	defb 0ffh,003h,090h,000h,0f1h,0e7h,0ffh,001h,0e0h,000h,0f7h,087h,0ffh,007h,080h,000h	; 8c50  ................
	defb 0f1h,0f7h,0f8h,001h,0f0h,000h,0f9h,017h,002h,001h,010h,002h,0fbh,0f0h,07eh,003h	; 8c60  ..............~.
	defb 0f0h,07eh,0f3h,0ffh,088h,003h,0ffh,088h,0e5h,0ffh,09bh,005h,0ffh,098h,08fh,03eh	; 8c70  .~.............>
	defb 063h,00fh,03eh,060h,0bfh,0e9h,00fh,03fh,0e9h,000h,08eh,0fdh,07fh,00eh,0fdh,000h	; 8c80  c.>`...?........
	defb 0e5h,0f7h,07fh,005h,0f7h,000h,0f1h,020h,07fh,001h,020h,000h,0fbh,047h,0ffh,003h	; 8c90  ....... .. ..G..
	defb 040h,000h,0fah,0b7h,0ffh,002h,0b0h,000h,0fah,0f3h,0ffh,002h,0f0h,000h,0f9h,0fbh	; 8ca0  @...............
	defb 0ffh,001h,0f8h,000h,0fch,0f9h,0ffh,000h,0f8h,000h,0feh,07dh,0ffh,000h,07ch,000h	; 8cb0  ...........}..|.
	defb 0ffh,03dh,0ffh,000h,03ch,000h,0ffh,0bdh,0ffh,000h,03ch,000h,0ffh,0b1h,0ffh,000h	; 8cc0  .=..<.....<.....
	defb 030h,000h,0ffh,09bh,0ffh,000h,018h,000h,0ffh,0dbh,0ffh,000h,018h,000h,0ffh,0d9h	; 8cd0  0...............
	defb 0ffh,000h,018h,000h,0ffh,0cdh,0ffh,000h,00ch,000h,0ffh,0e1h,0ffh,000h,000h,000h	; 8ce0  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,020h,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f8h	; 8cf0  ...... .........
	defb 00fh,000h,000h,000h,0ffh,0fah,067h,000h,002h,060h,0ffh,0fah,0f7h,000h,002h,0f0h	; 8d00  ......g..`......
	defb 0ffh,0f9h,0e3h,000h,001h,0e0h,0ffh,0fch,07bh,000h,000h,078h,0c7h,0f9h,0f3h,000h	; 8d10  ........{..x....
	defb 001h,0f0h,0d0h,03ah,017h,010h,002h,010h,0dfh,082h,027h,01fh,082h,020h,0c4h,07fh	; 8d20  ...:......'.. ..
	defb 067h,004h,07fh,060h,0f3h,07fh,0d7h,003h,07fh,0d0h,0f9h,0cfh,0b7h,001h,0cfh,0b0h	; 8d30  g..`............
	defb 0fch,011h,0f0h,000h,001h,0f0h,0ffh,0e7h,0feh,000h,007h,0feh,0ffh,0efh,0d9h,000h	; 8d40  ................
	defb 00fh,0d9h,0ffh,0e2h,0ddh,000h,002h,0ddh,0ffh,0f9h,007h,000h,001h,007h,0ffh,0fbh	; 8d50  ................
	defb 040h,000h,003h,040h,0ffh,0fah,0b7h,000h,002h,0b0h,0ffh,0fah,0f3h,000h,002h,0f0h	; 8d60  @..@............
	defb 0ffh,0f9h,0fbh,000h,001h,0f8h,0ffh,0fch,0f9h,000h,000h,0f8h,0ffh,0feh,07dh,000h	; 8d70  ..............}.
	defb 000h,07ch,0ffh,0ffh,03dh,000h,000h,03ch,0ffh,0ffh,0bdh,000h,000h,03ch,0ffh,0ffh	; 8d80  .|..=..<.....<..
	defb 0b1h,000h,000h,030h,0ffh,0ffh,09bh,000h,000h,018h,0ffh,0ffh,0dbh,000h,000h,018h	; 8d90  ...0............
	defb 0ffh,0ffh,0d9h,000h,000h,018h,0ffh,0ffh,0cdh,000h,000h,00ch,0ffh,0ffh,0e1h,000h	; 8da0  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,020h,002h,0feh,03fh,000h,000h,0f8h,0bfh	; 8db0  ........ ..?....
	defb 000h,080h,0fbh,007h,003h,000h,0e1h,0f7h,001h,0f0h,0efh,0f7h,00fh,0f0h,0e6h,0a7h	; 8dc0  ................
	defb 006h,0a0h,0f7h,0efh,007h,0e0h,0f4h,02fh,004h,020h,0f6h,02fh,006h,020h,0e7h,04fh	; 8dd0  ......./. ./. .O
	defb 007h,040h,0efh,0a0h,00fh,0a0h,0ceh,0e6h,00eh,0e6h,01eh,0d9h,01eh,0d9h,06eh,0ddh	; 8de0  .@............n.
	defb 06eh,0ddh,03dh,0dfh,03dh,0dfh,04ch,0c0h,04ch,0c0h,05dh,02fh,05dh,020h,03bh,047h	; 8df0  n.=.=.L.L.]/] ;G
	defb 03bh,040h,082h,0b7h,002h,0b0h,0fah,0f3h,002h,0f0h,0f9h,0fbh,001h,0f8h,0fch,0f9h	; 8e00  ;@..............
	defb 000h,0f8h,0feh,07dh,000h,07ch,0ffh,03dh,000h,03ch,0ffh,0bdh,000h,03ch,0ffh,0b1h	; 8e10  ...}.|.=.<...<..
	defb 000h,030h,0ffh,09bh,000h,018h,0ffh,0dbh,000h,018h,0ffh,0d9h,000h,018h,0ffh,0cdh	; 8e20  .0..............
	defb 000h,00ch,0ffh,0e1h,000h,000h,0ffh,0ffh,000h,000h,020h,002h,0ffh,0ffh,000h,000h	; 8e30  .......... .....
	defb 0f0h,03fh,000h,000h,0e6h,09fh,006h,080h,0eeh,0d1h,00eh,0c0h,0c7h,0d5h,007h,0c4h	; 8e40  .?..............
	defb 0dfh,0a5h,01fh,084h,0c7h,08ch,007h,08ch,0e2h,04ah,002h,04ah,0ebh,052h,00bh,052h	; 8e50  .........J.J.R.R
	defb 0efh,0fah,00fh,0fah,0cfh,0ech,00fh,0ech,0dfh,07dh,01fh,07ch,09fh,078h,01fh,078h	; 8e60  .........}.|.x.x
	defb 0bfh,0bah,03fh,0bah,08fh,0b9h,00fh,0b9h,0e5h,0c5h,005h,0c5h,0f2h,057h,002h,047h	; 8e70  ..?..........W.G
	defb 0fbh,040h,003h,040h,0fah,0b7h,002h,0b0h,0fah,0f3h,002h,0f0h,0f9h,0fbh,001h,0f8h	; 8e80  .@.@............
	defb 0fch,0f9h,000h,0f8h,0feh,07dh,000h,07ch,0ffh,03dh,000h,03ch,0ffh,0bdh,000h,03ch	; 8e90  .....}.|.=.<...<
	defb 0ffh,0b1h,000h,030h,0ffh,09bh,000h,018h,0ffh,0dbh,000h,018h,0ffh,0d9h,000h,018h	; 8ea0  ...0............
	defb 0ffh,0cdh,000h,00ch,0ffh,0e1h,000h,000h,0ffh,0ffh,000h,000h,016h,004h,0ffh,0ffh	; 8eb0  ................
	defb 0ffh,0e1h,000h,000h,000h,000h,0ffh,0ffh,0ffh,00ch,000h,000h,000h,00ch,0ffh,0ffh	; 8ec0  ................
	defb 0f8h,07eh,000h,000h,000h,07eh,0ffh,0ffh,0e3h,0b0h,000h,000h,003h,0b0h,0ffh,0ffh	; 8ed0  .~...~..........
	defb 0cfh,087h,000h,000h,00fh,080h,0feh,01ch,01fh,03fh,000h,000h,01fh,000h,0feh,0c1h	; 8ee0  .........?......
	defb 03eh,07fh,000h,0c1h,03eh,000h,0feh,0f7h,0bch,07fh,000h,0f7h,0bch,000h,0feh,07bh	; 8ef0  >...>..........{
	defb 05fh,01fh,000h,07bh,05fh,000h,0feh,0b2h,0dfh,0cfh,000h,0b2h,0dfh,0c0h,0fch,097h	; 8f00  _..{_...........
	defb 0dfh,0e7h,000h,097h,0dfh,0e0h,0f9h,0fdh,0efh,0f3h,001h,0fdh,0efh,0f0h,0fah,01ch	; 8f10  ................
	defb 0e5h,0f9h,002h,01ch,0e5h,0f8h,0f3h,027h,094h,074h,003h,027h,094h,074h,007h,07dh	; 8f20  .......'.t.'.t.}
	defb 089h,00fh,007h,07dh,088h,00fh,075h,0ddh,0c3h,0e3h,075h,0ddh,0c0h,003h,07bh,0cfh	; 8f30  ...}..u...u...{.
	defb 0dfh,0f8h,07bh,0cfh,0c0h,000h,01ah,083h,0dfh,0ffh,01ah,083h,0c0h,000h,03ch,038h	; 8f40  ..{...........<8
	defb 01fh,0ffh,03ch,000h,000h,000h,06dh,0ffh,0ffh,0ffh,06ch,000h,000h,000h,035h,0ffh	; 8f50  ..<...m...l...5.
	defb 0ffh,0ffh,034h,000h,000h,000h,081h,0ffh,0ffh,0ffh,000h,000h,000h,000h,028h,009h	; 8f60  ..4...........(.
	defb 0ffh,0ffh,081h,0ffh,0ffh,0ffh,0ffh,007h,0ffh,000h,000h,000h,000h,000h,000h,000h	; 8f70  ................
	defb 000h,000h,0ffh,0ffh,03ch,000h,000h,000h,000h,073h,0ffh,000h,000h,03ch,000h,000h	; 8f80  ....<....s...<..
	defb 000h,000h,070h,000h,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,000h,000h,07fh	; 8f90  ..p.............
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,000h,0ffh,0fch,07fh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,000h	; 8fa0  ................
	defb 000h,07fh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,0ffh,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh	; 8fb0  ................
	defb 0ffh,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,0ffh,0fah,01fh,0ffh,0ffh,0ffh	; 8fc0  ................
	defb 0ffh,01bh,0ffh,000h,002h,01fh,0ffh,0ffh,0ffh,0ffh,018h,000h,0ffh,0f9h,0c0h,000h	; 8fd0  ................
	defb 000h,000h,000h,0cbh,0ffh,000h,001h,0c0h,000h,000h,000h,000h,0c8h,000h,0ffh,0fah	; 8fe0  ................
	defb 0aah,0aah,0aah,0aah,0aah,0abh,0ffh,000h,002h,0aah,0aah,0aah,0aah,0aah,0a8h,000h	; 8ff0  ................
	defb 0ffh,0c2h,0ffh,0ffh,0ffh,0ffh,0ffh,0ebh,0ffh,000h,002h,0ffh,0ffh,0ffh,0ffh,0ffh	; 9000  ................
	defb 0e8h,000h,0ffh,09eh,0aah,0aah,0c5h,04dh,055h,068h,00fh,000h,01eh,0aah,0aah,0c5h	; 9010  .......MUh......
	defb 04dh,055h,068h,000h,0ffh,0beh,0ffh,0ffh,0dfh,0efh,0ffh,0efh,0efh,000h,03eh,0ffh	; 9020  MUh...........>.
	defb 0ffh,0dfh,0efh,0ffh,0efh,0e0h,0ffh,0aah,0afh,0feh,0ffh,0fdh,0ffh,0aah,02fh,000h	; 9030  ............../.
	defb 02ah,0aeh,002h,0f8h,03dh,003h,0aah,020h,0ffh,0b5h,06fh,0feh,0dfh,0edh,0ffh,0a8h	; 9040  *...=.. ..o.....
	defb 0a7h,000h,035h,06fh,002h,0d8h,02dh,007h,0a8h,0a0h,0ffh,0adh,0afh,0ffh,0dfh,0fdh	; 9050  ..5o..-.........
	defb 0ffh,0cah,031h,000h,02dh,0afh,003h,0d8h,03dh,007h,0cah,030h,0f0h,035h,057h,0feh	; 9060  ..1.-...=..0.5W.
	defb 0dfh,0efh,0ffh,04ah,0ach,000h,035h,057h,082h,0d8h,02fh,00fh,04ah,0ach,0e7h,0ebh	; 9070  ...J..5W../.J...
	defb 0b7h,0feh,0ffh,0edh,0ffh,04fh,0e3h,007h,0ebh,0b7h,0c2h,0f8h,02dh,01fh,04fh,0e3h	; 9080  .....O......-.O.
	defb 0efh,0fbh,013h,0feh,0dfh,0fdh,0ffh,088h,02eh,00fh,0fbh,013h,0f2h,0d8h,03dh,07fh	; 9090  ..............=.
	defb 088h,02eh,0cfh,0fah,08bh,0feh,0ffh,0edh,0feh,08fh,0fah,00fh,0fah,08bh,0feh,0f8h	; 90a0  ................
	defb 02dh,0feh,08fh,0fah,0dfh,0f5h,045h,0feh,0dfh,0edh,0fdh,000h,0b2h,01fh,0f5h,045h	; 90b0  -.....E........E
	defb 0feh,0dfh,0edh,0fdh,000h,0b2h,0d7h,076h,006h,0feh,0dfh,0fdh,0fah,001h,06ah,017h	; 90c0  .......v......j.
	defb 076h,006h,0feh,0dfh,0fdh,0fah,001h,06ah,0d5h,06dh,053h,03eh,0dfh,0edh,0e4h,000h	; 90d0  v......j.mS>....
	defb 0f2h,015h,06dh,053h,03eh,0dfh,0edh,0e4h,000h,0f2h,0d7h,05ah,021h,0c8h,0dfh,0ech	; 90e0  ..mS>......Z!...
	defb 038h,041h,06eh,017h,05ah,021h,0c8h,0dfh,0ech,038h,041h,06eh,0d5h,055h,050h,07fh	; 90f0  8An.Z!...8An.UP.
	defb 0dfh,0efh,0e0h,012h,0f2h,015h,055h,050h,07fh,0dfh,0efh,0e0h,012h,0f2h,0d5h,0f8h	; 9100  ......UP........
	defb 0aah,00ah,0c0h,00dh,000h,001h,0cch,015h,0f8h,0aah,00ah,0c0h,00dh,000h,001h,0cch	; 9110  ................
	defb 0d5h,0b5h,051h,004h,05bh,0eah,0a0h,0a3h,031h,015h,0b5h,051h,004h,05bh,0eah,0a0h	; 9120  ..Q.[...1..Q.[..
	defb 0a3h,030h,0ddh,0abh,08bh,0a0h,0edh,0cdh,045h,055h,0c7h,01dh,0abh,08bh,0a0h,0edh	; 9130  .0......EU......
	defb 0cdh,045h,055h,0c0h,0d5h,055h,055h,050h,055h,06ah,0abh,0fah,09fh,015h,055h,055h	; 9140  .EU..UUPUj....UU
	defb 050h,055h,06ah,0abh,0fah,080h,096h,0eah,0eah,08ah,0eeh,0cdh,056h,015h,0bfh,016h	; 9150  PUj.........V...
	defb 0eah,0eah,08ah,0eeh,0cdh,056h,015h,080h,0b5h,09dh,0d5h,0dch,075h,06bh,0abh,0fbh	; 9160  .....V......uk..
	defb 0bfh,035h,09dh,0d5h,0dch,075h,06bh,0abh,0fbh,080h,03bh,06bh,0eah,0eah,0eah,0adh	; 9170  .5...uk...;k....
	defb 056h,01dh,08fh,03bh,06bh,0eah,0eah,0eah,0adh,056h,01dh,080h,076h,0dbh,0b7h,0ddh	; 9180  V..;k....V..v...
	defb 07dh,05eh,0bbh,0fbh,0e7h,076h,0dbh,0b7h,0ddh,07dh,05eh,0bbh,0fbh,0e0h,05dh,0ffh	; 9190  }^...v...}^...].
	defb 0fbh,0aah,0ffh,0afh,0d5h,057h,0f0h,05dh,0ffh,0fbh,0aah,0ffh,0afh,0d5h,057h,0f0h	; 91a0  .....W.]......W.
	defb 04bh,0ffh,0ffh,055h,07dh,0dfh,07bh,0afh,0d7h,04bh,0ffh,0ffh,055h,07dh,0dfh,07bh	; 91b0  K..U}.{..K..U}.{
	defb 0afh,0d7h,02dh,0ffh,0dbh,0beh,0ffh,0efh,0f7h,0dfh,0ffh,02dh,0ffh,0dbh,0beh,0ffh	; 91c0  ..-........-....
	defb 0efh,0f7h,0dfh,0ffh,0a7h,0ffh,0efh,05dh,07fh,0ffh,0ffh,0ffh,0dfh,027h,0ffh,0efh	; 91d0  .......].....'..
	defb 05dh,07fh,0ffh,0ffh,0ffh,0dfh,097h,0ffh,0ffh,0ffh,0afh,057h,0ffh,0ffh,0ffh,017h	; 91e0  ]..........W....
	defb 0ffh,0ffh,0ffh,0afh,057h,0ffh,0ffh,0ffh,0d3h,0ffh,0ffh,0f7h,0dfh,0ffh,0ffh,0ffh	; 91f0  ....W...........
	defb 0ffh,013h,0ffh,0ffh,0f7h,0dfh,0ffh,0ffh,0ffh,0ffh,0cbh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9200  ................
	defb 0ffh,0ffh,0ffh,00bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh	; 9210  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0ffh	; 9220  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh	; 9230  ................
	defb 018h,003h,0ffh,000h,0ffh,000h,000h,000h,0fch,07eh,03fh,000h,07eh,000h,0f1h,081h	; 9240  .........~?.~...
	defb 08fh,001h,081h,080h,0e6h,07eh,067h,006h,07eh,060h,0c9h,081h,093h,009h,081h,090h	; 9250  .....~g.~`......
	defb 0d6h,000h,06bh,016h,077h,068h,094h,000h,029h,014h,0fbh,028h,0a8h,000h,015h,029h	; 9260  ..k.wh..)..(...)
	defb 0f6h,094h,028h,000h,014h,02bh,0c1h,074h,050h,03ch,00ah,053h,0bch,0aah,056h,066h	; 9270  ..(..+.tP<.S..Vf
	defb 06ah,051h,066h,08ah,057h,05ah,0eah,050h,05ah,00ah,057h,05ah,0eah,050h,05ah,00ah	; 9280  jQf.WZ.PZ.WZ.PZ.
	defb 057h,066h,0cah,050h,066h,00ah,050h,03dh,08ah,05ah,0bch,02ah,028h,003h,094h,02dh	; 9290  Wf.Pf.P=.Z.*(..-
	defb 040h,014h,0a8h,04fh,015h,02ah,090h,054h,094h,04eh,029h,015h,020h,0a8h,0d6h,04eh	; 92a0  @..O.*.T.N). ..N
	defb 06bh,016h,090h,068h,0c9h,081h,093h,009h,081h,090h,0e6h,07eh,067h,006h,07eh,060h	; 92b0  k..h.......~g.~`
	defb 0f1h,081h,08fh,001h,081h,080h,0fch,07eh,03fh,000h,07eh,000h,0ffh,000h,0ffh,000h	; 92c0  .......~?.~.....
	defb 000h,000h,018h,003h,0ffh,000h,0ffh,000h,000h,000h,0fch,07eh,03fh,000h,07eh,000h	; 92d0  ...........~?.~.
	defb 0f1h,081h,08fh,001h,081h,080h,0e6h,07eh,067h,006h,07eh,060h,0c9h,081h,093h,009h	; 92e0  .......~g.~`....
	defb 081h,090h,0d6h,000h,06bh,016h,078h,068h,094h,000h,029h,014h,0ffh,028h,0a8h,000h	; 92f0  ....k.xh..)..(..
	defb 015h,02bh,07fh,0d4h,028h,000h,014h,02ah,0c3h,0d4h,050h,03ch,00ah,053h,03dh,0eah	; 9300  .+..(..*..P<.S=.
	defb 050h,066h,00ah,05bh,066h,00ah,050h,05ah,00ah,055h,05bh,05ah,050h,05ah,00ah,05ah	; 9310  Pf.[f.PZ.U[ZPZ.Z
	defb 0dah,0aah,056h,066h,00ah,051h,066h,05ah,057h,0bch,00ah,050h,03dh,02ah,02bh,0c2h	; 9320  ..Vf.QfZW..P=*+.
	defb 054h,028h,000h,094h,0aah,0feh,055h,028h,001h,014h,094h,01eh,029h,015h,000h,0a8h	; 9330  T(....U(....)...
	defb 0d6h,00eh,06bh,016h,060h,068h,0c9h,081h,093h,009h,081h,090h,0e6h,07eh,067h,006h	; 9340  ..k.`h.......~g.
	defb 07eh,060h,0f1h,081h,08fh,001h,081h,080h,0fch,07eh,03fh,000h,07eh,000h,0ffh,000h	; 9350  ~`.......~?.~...
	defb 0ffh,000h,000h,000h,018h,003h,0ffh,000h,0ffh,000h,000h,000h,0fch,07eh,03fh,000h	; 9360  .............~?.
	defb 07eh,000h,0f1h,081h,08fh,001h,081h,080h,0e6h,07eh,067h,006h,07eh,060h,0c9h,081h	; 9370  ~........~g.~`..
	defb 093h,009h,0a9h,090h,0d6h,000h,06bh,016h,02eh,068h,094h,000h,029h,015h,0d7h,028h	; 9380  ......k..h..)..(
	defb 0a8h,000h,015h,029h,06bh,094h,028h,000h,014h,02ah,08bh,0d4h,050h,03ch,00ah,057h	; 9390  ...)k.(..*..P<.W
	defb 0bdh,0cah,056h,066h,06ah,051h,066h,08ah,057h,05ah,0eah,050h,05ah,00ah,057h,05ah	; 93a0  ..VfjQf.WZ.PZ.WZ
	defb 0eah,050h,05ah,00ah,053h,066h,0eah,050h,066h,00ah,051h,0bdh,0eah,054h,03ch,00ah	; 93b0  .PZ.Sf.Pf.Q..T<.
	defb 029h,0c0h,054h,028h,012h,094h,0a8h,0c6h,015h,02ah,029h,054h,094h,063h,0a9h,015h	; 93c0  ).T(.....*)T.c..
	defb 014h,028h,0d6h,060h,06bh,016h,00ah,068h,0c9h,081h,093h,009h,095h,090h,0e6h,07eh	; 93d0  .(.`k..h.......~
	defb 067h,006h,07eh,060h,0f1h,081h,08fh,001h,081h,080h,0fch,07eh,03fh,000h,07eh,000h	; 93e0  g.~`.......~?.~.
	defb 0ffh,000h,0ffh,000h,000h,000h,028h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 93f0  ......(.........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 9400  ................
	defb 0ffh,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; 9410  ................
	defb 0c7h,0ffh,0ffh,0e0h,0ffh,0c0h,000h,000h,000h,000h,070h,0ffh,0feh,00eh,00fh,070h	; 9420  ..........p....p
	defb 000h,000h,00eh,000h,01eh,01fh,0e0h,0f1h,0efh,01eh,000h,000h,0f1h,0e0h,0c7h,0c3h	; 9430  ................
	defb 0cdh,018h,027h,007h,0c0h,00dh,018h,020h,0f1h,0b8h,013h,080h,0d3h,001h,0b8h,013h	; 9440  ..'.... ........
	defb 080h,0d0h,0fch,067h,098h,007h,0b9h,000h,067h,098h,007h,0b8h,0ffh,018h,064h,01fh	; 9450  ...g....g.....d.
	defb 0fch,000h,018h,064h,01fh,0fch,0ffh,0c7h,081h,0fdh,01ah,000h,007h,081h,0fdh,01ah	; 9460  ...d............
	defb 0ffh,0c1h,082h,062h,006h,000h,001h,082h,062h,006h,080h,01fh,06fh,000h,004h,000h	; 9470  ...b....b...o...
	defb 01fh,06fh,000h,004h,03bh,0dfh,0b0h,001h,0f1h,03bh,0dfh,0b0h,001h,0f0h,047h,0efh	; 9480  .o..;....;....G.
	defb 0ach,003h,0b9h,047h,0efh,0ach,003h,0b8h,08bh,0efh,0c3h,007h,0fch,08bh,0efh,0c3h	; 9490  ...G............
	defb 007h,0fch,09bh,0efh,0d8h,0e7h,07ah,09bh,0efh,0d8h,0e7h,07ah,08dh,0c0h,0a0h,019h	; 94a0  ......z....z....
	defb 0b6h,08dh,0c0h,0a0h,019h,0b6h,0c5h,02fh,000h,07eh,006h,0c5h,02fh,000h,07eh,006h	; 94b0  ......./.~../.~.
	defb 0e4h,0efh,0b5h,0ffh,080h,0e4h,0efh,0b5h,0ffh,080h,0e3h,0f7h,0b3h,0ffh,067h,0e3h	; 94c0  ..............g.
	defb 0f7h,0b3h,0ffh,060h,0e7h,0f7h,0dbh,0ffh,073h,0e7h,0f7h,0dbh,0ffh,070h,0dfh,0f7h	; 94d0  ...`....s....p..
	defb 0d9h,0feh,0f9h,0dfh,0f7h,0d9h,0feh,0f8h,02ah,0a2h,0a9h,0feh,01dh,02ah,0a2h,0a9h	; 94e0  ........*....*..
	defb 0feh,01ch,04fh,0efh,0f9h,0fah,09ch,04fh,0efh,0f9h,0fah,09ch,097h,0efh,0f9h,0feh	; 94f0  ..O....O........
	defb 0ceh,097h,0efh,0f9h,0feh,0ceh,099h,0f7h,0fbh,0fah,0e0h,099h,0f7h,0fbh,0fah,0e0h	; 9500  ................
	defb 08eh,0fbh,0f2h,0f7h,073h,08eh,0fbh,0f2h,0f7h,070h,081h,07fh,016h,0f7h,039h,081h	; 9510  ....s....p....9.
	defb 07fh,016h,0f7h,038h,040h,0feh,040h,0e3h,0bdh,040h,0feh,000h,0e3h,0bch,021h,0f8h	; 9520  ...8@.@..@....!.
	defb 0feh,0ebh,081h,021h,0f8h,000h,0e3h,080h,099h,0c3h,0f8h,0c9h,0bfh,019h,0c0h,000h	; 9530  ...!............
	defb 0c1h,080h,0c6h,0e6h,063h,0d1h,0bfh,006h,0e0h,003h,0c1h,080h,0f1h,073h,04fh,007h	; 9540  ....c........sO.
	defb 03fh,001h,070h,00fh,007h,000h,0f9h,0a9h,05fh,00eh,07fh,001h,0a8h,01fh,00eh,000h	; 9550  ?.p....._.......
	defb 0fbh,0a5h,05ch,038h,0ffh,003h,0a4h,01ch,038h,000h,0fbh,099h,051h,0b3h,0ffh,003h	; 9560  ..\8....8...Q...
	defb 098h,010h,030h,000h,0f9h,003h,047h,0a7h,0ffh,001h,000h,000h,020h,000h,0fch,07eh	; 9570  ..0...G..... ..~
	defb 07fh,08fh,0ffh,000h,000h,000h,000h,000h,028h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 9580  ........(.......
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh	; 9590  ................
	defb 0ffh,0f8h,00fh,000h,000h,000h,000h,000h,01fh,0ffh,0fch,042h,0e7h,000h,000h,000h	; 95a0  ...........B....
	defb 002h,0e0h,0c7h,0ffh,0f9h,01dh,017h,0c0h,000h,001h,01dh,010h,070h,0ffh,0fah,0e2h	; 95b0  ............p...
	defb 007h,070h,000h,002h,0e2h,000h,01eh,003h,0e1h,001h,0f3h,01eh,000h,001h,001h,0f0h	; 95c0  .p..............
	defb 0c7h,0f8h,00ch,083h,0b9h,007h,0f8h,00ch,083h,0b8h,0f1h,0e7h,0f3h,007h,0fch,001h	; 95d0  ................
	defb 0e7h,0f3h,007h,0fch,0fch,038h,018h,02dh,0ceh,000h,038h,018h,02dh,0ceh,0ffh,086h	; 95e0  .....8.-..8.-...
	defb 060h,018h,002h,000h,006h,060h,018h,002h,0feh,03fh,080h,060h,016h,000h,03fh,080h	; 95f0  `....`...?.`..?.
	defb 060h,016h,0f8h,0bfh,060h,081h,0e0h,000h,0bfh,060h,081h,0e0h,0f3h,0dfh,059h,003h	; 9600  `...`....`....Y.
	defb 073h,003h,0dfh,059h,003h,070h,0c7h,0dfh,0b7h,00fh,0f9h,007h,0dfh,0b7h,00fh,0f8h	; 9610  s..Y.p..........
	defb 09fh,0efh,0bch,0ceh,0f5h,01fh,0efh,0bch,0ceh,0f4h,02fh,0efh,038h,031h,06dh,02fh	; 9620  ........../.81m/
	defb 0efh,038h,031h,06ch,04fh,0eeh,0c0h,07eh,00dh,04fh,0eeh,0c0h,07eh,00ch,097h,007h	; 9630  .81lO..~.O..~...
	defb 030h,0ffh,0a1h,097h,007h,030h,0ffh,080h,098h,0f0h,003h,0ffh,03fh,098h,0f0h,003h	; 9640  0....0......?...
	defb 0ffh,000h,08dh,0f7h,0b7h,0ffh,07fh,08dh,0f7h,0b7h,0ffh,000h,083h,0fbh,0b3h,0ffh	; 9650  ................
	defb 03fh,083h,0fbh,0b3h,0ffh,000h,0dfh,0fbh,0dbh,0feh,0bfh,0dfh,0fbh,0dbh,0feh,080h	; 9660  ?...............
	defb 0e7h,0fbh,0d9h,0feh,0bfh,0e7h,0fbh,0d9h,0feh,080h,0cdh,051h,051h,0feh,0bfh,0cdh	; 9670  ...........QQ...
	defb 051h,051h,0feh,080h,09bh,0fbh,0f9h,0feh,0bfh,09bh,0fbh,0f9h,0feh,080h,09bh,0fbh	; 9680  QQ..............
	defb 0f9h,0feh,03fh,09bh,0fbh,0f9h,0feh,000h,08ch,0fdh,0f9h,0f0h,03fh,08ch,0fdh,0f9h	; 9690  ..?.........?...
	defb 0f0h,000h,043h,07eh,0fbh,0ffh,09fh,043h,07eh,0fbh,0ffh,080h,021h,0beh,0f3h,0ffh	; 96a0  ..C~...C~...!...
	defb 0dfh,021h,0beh,0f3h,0ffh,0c0h,090h,0cfh,003h,0f1h,0cfh,010h,0cfh,003h,0f1h,0c0h	; 96b0  .!..............
	defb 031h,077h,038h,00bh,0afh,031h,077h,000h,00bh,0a0h,041h,077h,08fh,0c7h,06fh,041h	; 96c0  1w8..1w...Aw..oA
	defb 077h,080h,007h,060h,022h,077h,0e7h,09ch,0e7h,022h,077h,0e0h,01ch,0e0h,09ch,073h	; 96d0  w..`"w..."w....s
	defb 0f3h,0b8h,073h,01ch,073h,0f0h,038h,070h,0c1h,038h,0f9h,0b3h,03bh,000h,038h,0f8h	; 96e0  ..s.s.8p.8..;.8.
	defb 030h,038h,0ffh,09ch,025h,0a7h,099h,000h,01ch,024h,020h,018h,0ffh,0cah,01dh,08fh	; 96f0  08..%....$ .....
	defb 0cch,000h,00ah,01ch,000h,00ch,0ffh,0efh,041h,0ffh,0eeh,000h,00fh,000h,000h,00eh	; 9700  ........A.......
	defb 0ffh,0e0h,07fh,0ffh,0e0h,000h,000h,000h,000h,000h,028h,005h,0ffh,0ffh,0ffh,088h	; 9710  ..........(.....
	defb 087h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0a2h,031h,000h,000h,000h,022h,030h	; 9720  ..........1..."0
	defb 0ffh,0ffh,0ffh,015h,0cdh,000h,000h,000h,015h,0cch,01fh,0ffh,0fch,068h,011h,000h	; 9730  .............h..
	defb 000h,000h,068h,010h,0c7h,0ffh,0f1h,081h,0e7h,0c0h,000h,001h,081h,0e0h,070h,0ffh	; 9740  ..h...........p.
	defb 0e6h,003h,073h,070h,000h,006h,003h,070h,01eh,00fh,0e8h,00fh,0f9h,01eh,000h,008h	; 9750  ..sp...p........
	defb 00fh,0f8h,0c7h,0e0h,08ch,01eh,0f5h,007h,0e0h,00ch,01eh,0f4h,0f1h,09eh,030h,03fh	; 9760  ..............0?
	defb 06dh,001h,09eh,030h,03fh,06ch,0fch,061h,0c0h,07fh,09dh,000h,061h,0c0h,07fh,09ch	; 9770  m..0?l.a....a...
	defb 0feh,01ch,040h,07fh,081h,000h,01ch,040h,07fh,080h,0fch,0eah,0c3h,0ffh,03fh,000h	; 9780  ..@....@......?.
	defb 0eah,0c3h,0ffh,000h,0f9h,0efh,033h,0ffh,07fh,001h,0efh,033h,0ffh,000h,0c3h,0f7h	; 9790  ......3....3....
	defb 0cfh,0f1h,01fh,003h,0f7h,0cfh,0f1h,000h,09fh,0f7h,0f8h,018h,0cfh,01fh,0f7h,0f8h	; 97a0  ................
	defb 018h,0c0h,027h,0f7h,0e6h,000h,027h,027h,0f7h,0e6h,000h,020h,04fh,0f7h,031h,080h	; 97b0  ..'...''... O.1.
	defb 0d3h,04fh,0f7h,031h,080h,0d0h,09ah,0aah,0d8h,067h,0b9h,09ah,0aah,0d8h,067h,0b8h	; 97c0  .O.1.....g....g.
	defb 09bh,0fah,064h,01eh,0fch,09bh,0fah,064h,01eh,0fch,08ch,0fdh,090h,073h,03ah,08ch	; 97d0  ..d....d.....s:.
	defb 0fdh,090h,073h,03ah,0c3h,040h,041h,0fch,076h,0c3h,040h,041h,0fch,076h,0c0h,02fh	; 97e0  ..s:.@A.v.@A.v./
	defb 087h,0ffh,004h,0c0h,02fh,087h,0ffh,004h,0fbh,0efh,0b7h,0feh,0c1h,0fbh,0efh,0b7h	; 97f0  ..../...........
	defb 0feh,0c0h,0c7h,0efh,0b3h,0fdh,0afh,0c7h,0efh,0b3h,0fdh,0a0h,08ah,0aah,0a3h,0fbh	; 9800  ................
	defb 06fh,08ah,0aah,0a3h,0fbh,060h,09bh,0ffh,0f3h,0c8h,0e7h,09bh,0ffh,0f3h,0c8h,0e0h	; 9810  o....`..........
	defb 08dh,0fbh,0f7h,03ah,073h,08dh,0fbh,0f7h,038h,070h,045h,0f5h,0e7h,0f8h,03bh,045h	; 9820  ...:s...8pE...;E
	defb 0f5h,0e7h,0f8h,038h,025h,0efh,0edh,0ffh,019h,025h,0efh,0edh,0ffh,018h,0a6h,0f8h	; 9830  ...8%....%......
	defb 01eh,0ffh,0ech,026h,0f8h,01eh,0ffh,0ech,096h,0f7h,007h,00fh,0f6h,016h,0f7h,007h	; 9840  ...&............
	defb 00fh,0f6h,095h,0c0h,070h,070h,0f8h,015h,0c0h,000h,070h,0f8h,03bh,09fh,0ffh,01fh	; 9850  ....pp....p.;...
	defb 01dh,03bh,080h,000h,01fh,01ch,077h,03fh,0ffh,0cfh,09ch,077h,000h,000h,00fh,09ch	; 9860  .;....w?...w....
	defb 067h,07fh,0ffh,0e3h,0ceh,067h,000h,000h,003h,0ceh,04eh,07fh,0ffh,0f8h,0e0h,04eh	; 9870  g....g....N....N
	defb 000h,000h,000h,0e0h,00eh,07fh,0ffh,0feh,073h,00eh,000h,000h,000h,070h,0e9h,07fh	; 9880  ........s....p..
	defb 0ffh,0ffh,039h,009h,000h,000h,000h,038h,0efh,07fh,0ffh,0ffh,0bdh,00fh,000h,000h	; 9890  ..9....8........
	defb 000h,03ch,0e0h,07fh,0ffh,0ffh,081h,000h,000h,000h,000h,000h,010h,004h,0ffh,0ffh	; 98a0  .<..............
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,001h,000h,0f8h,000h,0ffh,0ffh	; 98b0  ................
	defb 0ffh,0ffh,000h,015h,0efh,020h,0ffh,0ffh,0ffh,0ffh,008h,0f3h,0bch,088h,0ffh,0ffh	; 98c0  ..... ..........
	defb 0ffh,0ffh,007h,0ebh,052h,012h,0ffh,0ffh,0ffh,0ffh,03dh,0d0h,020h,000h,0ffh,0ffh	; 98d0  ....R.....=. ...
	defb 0ffh,0ffh,00fh,060h,050h,028h,0ffh,0ffh,0ffh,0ffh,001h,088h,004h,0c0h,0ffh,0ffh	; 98e0  ...`P(..........
	defb 0ffh,0ffh,002h,055h,000h,000h,0ffh,0ffh,0ffh,0ffh,020h,038h,019h,000h,0ffh,0ffh	; 98f0  ...U...... 8....
	defb 0ffh,0ffh,008h,000h,0a0h,004h,0ffh,0ffh,0ffh,0ffh,000h,0a0h,0c0h,040h,0ffh,0ffh	; 9900  .............@..
	defb 0ffh,0ffh,000h,008h,000h,000h,0ffh,0ffh,0ffh,0ffh,005h,080h,002h,000h,0ffh,0ffh	; 9910  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,013h,003h	; 9920  ................
	defb 0ffh,0ffh,0ffh,000h,020h,000h,0ffh,0ffh,0ffh,003h,084h,000h,0ffh,0ffh,0ffh,00ch	; 9930  .... ...........
	defb 0c0h,000h,0ffh,0ffh,0ffh,00ah,0e0h,000h,0ffh,0ffh,0ffh,035h,078h,004h,0ffh,0ffh	; 9940  ...........5x...
	defb 0ffh,00fh,0f0h,038h,0ffh,0ffh,0ffh,010h,044h,04ch,0ffh,0ffh,0ffh,002h,006h,096h	; 9950  ...8....DL......
	defb 0ffh,0ffh,0ffh,084h,000h,07fh,0ffh,0ffh,0ffh,000h,061h,01ch,0ffh,0ffh,0ffh,000h	; 9960  ..........a.....
	defb 0b0h,002h,0ffh,0ffh,0ffh,008h,0f8h,000h,0ffh,0ffh,0ffh,000h,020h,0c0h,0ffh,0ffh	; 9970  ............ ...
	defb 0ffh,024h,009h,060h,0ffh,0ffh,0ffh,030h,050h,0e8h,0ffh,0ffh,0ffh,000h,078h,000h	; 9980  .$.`...0P.....x.
	defb 0ffh,0ffh,0ffh,000h,097h,000h,0ffh,0ffh,0ffh,001h,02bh,080h,0ffh,0ffh,0ffh,000h	; 9990  ..........+.....
	defb 0ffh,0e0h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 99a0  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 99b0  ................
	defb 000h,000h,0ffh,0f8h,0ffh,000h,000h,000h,0ffh,0fah,01fh,000h,002h,000h,0ffh,0fah	; 99c0  ................
	defb 0cfh,000h,002h,0c0h,0ffh,0f9h,02fh,000h,001h,020h,0ffh,0fbh,0a3h,000h,003h,0a0h	; 99d0  ....../.. ......
	defb 08ch,062h,0fbh,000h,002h,0f8h,021h,00ah,063h,021h,00ah,060h,07eh,0dfh,0cfh,07eh	; 99e0  .b....!.c!.`~..~
	defb 0dfh,0c0h,004h,07eh,063h,004h,07eh,060h,0f3h,08ch,078h,003h,08ch,078h,0f8h,060h	; 99f0  ...~c.~`..x..x.`
	defb 0feh,000h,060h,0feh,0ffh,01fh,07ch,000h,01fh,07ch,0ffh,0c2h,07dh,000h,002h,07ch	; 9a00  ..`...|..|..}..|
	defb 0ffh,087h,039h,000h,007h,038h,0ffh,038h,023h,000h,038h,020h,0ffh,040h,037h,000h	; 9a10  ..9..8.8#.8 .@7.
	defb 040h,030h,0ffh,041h,0f7h,000h,041h,0f0h,0ffh,04fh,0e1h,000h,04fh,0e0h,0ffh,029h	; 9a20  @0.A..A..O..O..)
	defb 03ch,000h,029h,03ch,0ffh,0aah,066h,000h,02ah,066h,0ffh,02ah,00eh,000h,02ah,00eh	; 9a30  <.)<..f.*f.*..*.
	defb 0feh,07ah,036h,000h,07ah,036h,0feh,0f9h,0c2h,000h,0f9h,0c2h,0feh,000h,018h,000h	; 9a40  .z6.z6..........
	defb 000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 9a50  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9a60  ................
	defb 000h,000h,0c3h,0e1h,0ffh,000h,000h,000h,0dbh,0cch,07fh,018h,00ch,000h,0c8h,0d3h	; 9a70  ................
	defb 0bfh,008h,013h,080h,0e6h,016h,09fh,006h,016h,080h,0f3h,094h,05fh,003h,094h,040h	; 9a80  ............_..@
	defb 0fah,0d2h,0cfh,002h,0d2h,0c0h,0fah,0e9h,02fh,002h,0e9h,020h,0f9h,0bch,063h,001h	; 9a90  ......../.. ..c.
	defb 0bch,060h,0fdh,067h,09bh,001h,067h,098h,0fdh,007h,0cbh,001h,007h,0c8h,0fdh,01fh	; 9aa0  .`.g..g.........
	defb 0f3h,001h,01fh,0f0h,0fch,0e7h,0c7h,000h,0e7h,0c0h,0feh,027h,0e7h,000h,027h,0e0h	; 9ab0  ...........'..'.
	defb 0fch,03bh,0f7h,000h,03bh,0f0h,0f9h,0c0h,067h,001h,0c0h,060h,0fah,001h,04fh,002h	; 9ac0  .;..;...g..`..O.
	defb 001h,040h,0fah,0c6h,05fh,002h,0c6h,040h,0fah,07eh,05fh,002h,07eh,040h,0f9h,044h	; 9ad0  .@.._..@.~_.~@.D
	defb 087h,001h,044h,080h,0fdh,054h,0b7h,001h,044h,0b0h,0fdh,044h,0f7h,001h,044h,0f0h	; 9ae0  ..D..T..D..D..D.
	defb 0fch,0e4h,0e7h,000h,0e4h,0e0h,0fdh,0e3h,04fh,001h,0e3h,040h,0fch,008h,01fh,000h	; 9af0  ........O..@....
	defb 000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 9b00  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9b10  ................
	defb 000h,000h,0ffh,083h,0ffh,000h,000h,000h,0ffh,0b9h,0ffh,000h,038h,000h,0feh,024h	; 9b20  ............8..$
	defb 0ffh,000h,024h,000h,0fch,0c6h,07fh,000h,0c6h,000h,0fdh,039h,07fh,001h,039h,000h	; 9b30  ..$........9..9.
	defb 0fch,082h,07fh,000h,082h,000h,0feh,07ch,0ffh,000h,07ch,000h,0fch,03ch,07fh,000h	; 9b40  .......|..|..<..
	defb 03ch,000h,0f9h,0cfh,03fh,001h,0cfh,000h,0fah,0feh,09fh,002h,0feh,080h,0fah,0fch	; 9b50  <...?...........
	defb 04fh,002h,0fch,040h,0f9h,0ffh,02fh,001h,0ffh,020h,0f9h,0ffh,0afh,001h,0ffh,0a0h	; 9b60  O..@../.. ......
	defb 0f3h,0ach,0efh,003h,0ach,0e0h,0f7h,0fch,00fh,007h,0fch,000h,0f1h,004h,0ffh,001h	; 9b70  ................
	defb 004h,000h,0fch,0e2h,0ffh,000h,0e2h,000h,0feh,072h,07fh,000h,072h,000h,0ffh,071h	; 9b80  .........r..r..q
	defb 07fh,000h,071h,000h,0ffh,061h,07fh,000h,061h,000h,0feh,076h,07fh,000h,076h,000h	; 9b90  ..q..a..a..v..v.
	defb 0feh,0f0h,0ffh,000h,0f0h,000h,0feh,0bbh,0ffh,000h,0b8h,000h,0feh,003h,0ffh,000h	; 9ba0  ................
	defb 000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c3h,0e1h,000h,000h,000h	; 9bb0  ................
	defb 0feh,019h,0edh,000h,018h,00ch,0feh,0e5h,089h,000h,0e4h,008h,0fch,0b4h,033h,000h	; 9bc0  ..............3.
	defb 0b4h,030h,0fdh,014h,0e7h,001h,014h,0e0h,0f9h,0a5h,0afh,001h,0a5h,0a0h,0fah,04bh	; 9bd0  .0.............K
	defb 02fh,002h,04bh,020h,0f9h,01fh,0cfh,001h,01fh,0c0h,0fdh,0e0h,09fh,001h,0e0h,080h	; 9be0  /.K ............
	defb 0f9h,081h,0bfh,001h,081h,080h,0fbh,0d7h,03fh,003h,0d7h,000h,0f3h,0fch,07fh,003h	; 9bf0  ........?.......
	defb 0fch,000h,0e7h,0e9h,0ffh,007h,0e8h,000h,0edh,0ebh,0ffh,00dh,0e8h,000h,0e3h,0d3h	; 9c00  ................
	defb 0ffh,003h,0d0h,000h,0f9h,0c9h,0ffh,001h,0c8h,000h,0fdh,084h,0ffh,001h,084h,000h	; 9c10  ................
	defb 0fdh,0c2h,07fh,001h,0c2h,000h,0f9h,0e1h,07fh,001h,0e1h,000h,0fah,0d9h,07fh,002h	; 9c20  ................
	defb 0d9h,000h,0fah,045h,07fh,002h,045h,000h,0fah,049h,07fh,002h,049h,000h,0fah,089h	; 9c30  ...E..E..I..I...
	defb 07fh,002h,089h,000h,0fah,0aah,07fh,002h,08ah,000h,0f2h,0aah,07fh,002h,08ah,000h	; 9c40  ................
	defb 0f7h,02fh,07fh,007h,00fh,000h,0f7h,0afh,07fh,007h,08fh,000h,0f0h,020h,07fh,000h	; 9c50  ./........... ..
	defb 000h,000h,01dh,003h,0ffh,0c7h,0ffh,000h,000h,000h,0feh,017h,0ffh,000h,010h,000h	; 9c60  ................
	defb 0fch,0d7h,0ffh,000h,0d0h,000h,0fdh,027h,0ffh,001h,020h,000h,0f1h,077h,0f1h,001h	; 9c70  .......'.. ..w..
	defb 070h,000h,0f7h,0d0h,004h,007h,0d0h,004h,0f1h,0dfh,0feh,001h,0dfh,0feh,0e6h,07fh	; 9c80  p...............
	defb 090h,006h,07fh,090h,0e8h,011h,0e7h,008h,011h,0e0h,0e4h,003h,08fh,004h,003h,080h	; 9c90  ................
	defb 0f3h,0feh,03fh,003h,0feh,000h,0c7h,0d8h,0ffh,007h,0d8h,000h,01fh,093h,0ffh,01fh	; 9ca0  ..?.............
	defb 090h,000h,07fh,097h,0ffh,07fh,090h,000h,01fh,067h,0ffh,01fh,060h,000h,0c6h,027h	; 9cb0  .........g..`..'
	defb 0ffh,006h,020h,000h,0f3h,017h,0ffh,003h,010h,000h,0fbh,093h,0ffh,003h,090h,000h	; 9cc0  .. .............
	defb 0fbh,08bh,0ffh,003h,088h,000h,0fbh,0c9h,0ffh,003h,0c8h,000h,0f2h,0e5h,0ffh,002h	; 9cd0  ................
	defb 0e4h,000h,0f4h,0e5h,0ffh,004h,0e4h,000h,0f4h,0a5h,0ffh,004h,0a4h,000h,0f5h,0a9h	; 9ce0  ................
	defb 0ffh,005h,0a8h,000h,0f5h,02bh,0ffh,005h,028h,000h,0e7h,029h,0ffh,007h,028h,000h	; 9cf0  .....+..(..)..(.
	defb 0eeh,03ch,0ffh,00eh,03ch,000h,0efh,03eh,0ffh,00fh,03eh,000h,0e0h,000h,0ffh,000h	; 9d00  .<..<..>..>.....
	defb 000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 9d10  ................
	defb 0ffh,00fh,0ffh,000h,000h,000h,0feh,063h,0ffh,000h,060h,000h,0f8h,0b9h,0ffh,000h	; 9d20  .......c..`.....
	defb 0b8h,000h,0fah,0c4h,0ffh,002h,0c4h,000h,0f9h,0b2h,0ffh,001h,0b2h,000h,0f0h,0ech	; 9d30  ................
	defb 0ffh,000h,0ech,000h,0e6h,0c9h,0ffh,006h,0c8h,000h,0e9h,0d3h,0ffh,009h,0d0h,000h	; 9d40  ................
	defb 0e8h,073h,0ffh,008h,070h,000h,0e4h,039h,0ffh,004h,038h,000h,0e7h,084h,0ffh,007h	; 9d50  .s..p..9..8.....
	defb 084h,000h,0cfh,062h,03fh,00fh,062h,000h,09fh,01fh,09fh,01fh,01fh,080h,0beh,0deh	; 9d60  ...b?.b.........
	defb 04fh,03eh,0deh,040h,09ch,013h,067h,01ch,013h,060h,0cch,048h,0f1h,00ch,048h,0f0h	; 9d70  O>.@..g..`.H..H.
	defb 0e2h,028h,00dh,002h,028h,00ch,0f9h,025h,0e5h,001h,024h,004h,0f9h,0a5h,0f1h,001h	; 9d80  .(..(..%..$.....
	defb 0a4h,000h,0fah,069h,0ffh,002h,068h,000h,0fah,06bh,0ffh,002h,068h,000h,0fah,04bh	; 9d90  ...i..h..k..h..K
	defb 0ffh,002h,048h,000h,0f2h,0d3h,0ffh,002h,0d0h,000h,0f7h,0d7h,0ffh,007h,0d0h,000h	; 9da0  ..H.............
	defb 0f7h,073h,0ffh,007h,070h,000h,0f6h,07bh,0ffh,006h,078h,000h,0f1h,003h,0ffh,000h	; 9db0  .s..p..{..x.....
	defb 000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 9dc0  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9dd0  ................
	defb 000h,000h,0ffh,0c1h,0ffh,000h,000h,000h,0ffh,09ch,0ffh,000h,01ch,000h,0feh,026h	; 9de0  ...............&
	defb 03fh,000h,026h,000h,0feh,0a2h,0bfh,000h,0a2h,080h,0feh,0ffh,0bfh,000h,0ffh,080h	; 9df0  ?.&.............
	defb 0feh,07fh,03fh,000h,07fh,000h,0feh,02ah,07fh,000h,02ah,000h,0f8h,0e6h,03fh,000h	; 9e00  ..?....*..*...?.
	defb 0e6h,000h,0f3h,076h,09fh,003h,076h,080h,0f4h,0efh,05fh,004h,0efh,040h,0f4h,073h	; 9e10  ...v..v..._..@.s
	defb 05fh,004h,073h,040h,0f2h,03ah,05fh,002h,03ah,040h,0f1h,096h,05fh,001h,096h,040h	; 9e20  _.s@.:_.:@.._..@
	defb 0f7h,0e1h,04fh,007h,0e1h,040h,0f3h,0b8h,06fh,003h,0b8h,060h,0f9h,01ch,0afh,001h	; 9e30  ..O..@..o..`....
	defb 01ch,0a0h,0fdh,01fh,02fh,001h,01fh,020h,0fdh,014h,04fh,001h,014h,040h,0fch,094h	; 9e40  ..../.. ..O..@..
	defb 09fh,000h,094h,080h,0fdh,0f5h,03fh,001h,0f5h,000h,0f9h,0e9h,07fh,001h,0e9h,000h	; 9e50  ......?.........
	defb 0fbh,0ceh,07fh,003h,0ceh,000h,0fbh,007h,07fh,003h,007h,000h,0f8h,070h,07fh,000h	; 9e60  .............p..
	defb 000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 9e70  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9e80  ................
	defb 000h,000h,0ffh,003h,0ffh,000h,000h,000h,0feh,078h,0ffh,000h,078h,000h,0feh,086h	; 9e90  .........x..x...
	defb 07fh,000h,086h,000h,0feh,0bbh,07fh,000h,0bbh,000h,0feh,07dh,03fh,000h,07dh,000h	; 9ea0  ...........}?.}.
	defb 0ffh,027h,0bfh,000h,027h,080h,0ffh,0abh,0bfh,000h,02bh,080h,0ffh,097h,03fh,000h	; 9eb0  .'..'.....+...?.
	defb 017h,000h,0feh,03dh,0bfh,000h,03dh,080h,0fch,0f8h,09fh,000h,0f8h,080h,0f9h,0d8h	; 9ec0  ...=..=.........
	defb 0dfh,001h,0d8h,0c0h,0f2h,0e1h,0cfh,002h,0e1h,0c0h,0e6h,003h,0e7h,006h,003h,0e0h	; 9ed0  ................
	defb 08dh,0fdh,0f7h,00dh,0fdh,0f0h,0b0h,071h,0c7h,030h,071h,0c0h,0a6h,080h,05fh,020h	; 9ee0  .......q.0q..._ 
	defb 080h,040h,08eh,083h,09fh,000h,083h,080h,0feh,05fh,027h,000h,05fh,000h,0ffh,04fh	; 9ef0  .@......._'._..O
	defb 013h,000h,04fh,010h,0ffh,02eh,07bh,000h,02eh,078h,0ffh,0afh,0f3h,000h,02fh,0f0h	; 9f00  ..O...{..x..../.
	defb 0ffh,01bh,0f7h,000h,01bh,0f0h,0ffh,073h,0a7h,000h,073h,0a0h,0ffh,000h,00fh,000h	; 9f10  .......s..s.....
	defb 000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 9f20  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,081h,0ffh,000h,000h,000h,0ffh,025h,0ffh,000h	; 9f30  .............%..
	defb 024h,000h,0f8h,055h,0ffh,000h,054h,000h,0fah,089h,0ffh,002h,088h,000h,0f9h,0fbh	; 9f40  $..U..T.........
	defb 0ffh,001h,0f8h,000h,0fch,06bh,0ffh,000h,068h,000h,0feh,0cbh,0ffh,000h,0c8h,000h	; 9f50  .....k..h.......
	defb 0feh,06ah,01fh,000h,068h,000h,0ffh,090h,0cfh,001h,090h,0c0h,0ffh,08dh,0efh,001h	; 9f60  .j..h...........
	defb 08dh,0e0h,0ffh,0c7h,027h,001h,0c7h,020h,0ffh,0f0h,037h,003h,0f0h,030h,0ffh,0efh	; 9f70  ....'.. ..7..0..
	defb 0f3h,003h,0efh,0f0h,0ffh,0fch,01bh,007h,0fch,018h,0ffh,0e2h,09bh,003h,0e2h,018h	; 9f80  ................
	defb 0feh,0deh,059h,002h,0deh,018h,0feh,001h,055h,002h,001h,014h,0ffh,001h,055h,003h	; 9f90  ..Y.....U.....U.
	defb 001h,014h,0ffh,0f2h,04dh,001h,0f2h,00ch,0ffh,0f2h,0ech,000h,032h,00ch,0ffh,0e4h	; 9fa0  ....M.......2...
	defb 0e6h,000h,024h,006h,0ffh,0e6h,036h,000h,026h,006h,0ffh,0efh,002h,000h,02fh,002h	; 9fb0  ..$...6.&...../.
	defb 0ffh,0f8h,0e1h,000h,038h,001h,0ffh,0fdh,0f9h,000h,07ch,001h,0ffh,0ffh,0fch,000h	; 9fc0  ....8.....|.....
	defb 000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; 9fd0  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0f8h,01fh,0ffh,000h,000h,000h,0e2h,05fh,0ffh,002h	; 9fe0  ............._..
	defb 040h,000h,0edh,05fh,0ffh,00dh,040h,000h,0c9h,09fh,0ffh,009h,080h,000h,0cbh,0bfh	; 9ff0  @.._..@.........
	defb 0ffh,00bh,080h,000h,0c6h,0bfh,0ffh,006h,080h,000h,0dch,0bfh,0ffh,01ch,080h,000h	; a000  ................
	defb 0c6h,080h,0ffh,006h,080h,000h,0ffh,0dah,07fh,007h,0dah,000h,0f9h,0e7h,07fh,009h	; a010  ................
	defb 0e7h,000h,0f8h,0c7h,07fh,008h,0c7h,000h,0fch,09fh,03fh,004h,09fh,000h,0feh,03ah	; a020  ..........?....:
	defb 0bfh,006h,03ah,080h,0ffh,07ah,09fh,003h,07ah,080h,0ffh,0f1h,05fh,003h,0f1h,040h	; a030  ..:..z..z..._..@
	defb 0ffh,099h,04fh,003h,099h,040h,0ffh,00dh,0afh,003h,00ch,0a0h,0ffh,086h,0e7h,000h	; a040  ..O..@..........
	defb 086h,0e0h,0ffh,0e3h,057h,000h,063h,050h,0ffh,0f1h,033h,000h,011h,030h,0ffh,0f9h	; a050  ....W.cP..3..0..
	defb 0d9h,000h,009h,0d8h,0ffh,0fch,0ech,000h,004h,0ech,0ffh,0fdh,0c6h,000h,005h,0c6h	; a060  ................
	defb 0ffh,0ffh,003h,000h,003h,003h,0ffh,0ffh,0f9h,000h,000h,001h,0ffh,0ffh,0feh,000h	; a070  ................
	defb 000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; a080  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,081h,0ffh,000h,000h,000h,0ffh,025h,0ffh,000h	; a090  .............%..
	defb 024h,000h,0f8h,054h,01fh,000h,054h,000h,0fah,088h,0c7h,002h,088h,0c0h,0f9h,0f9h	; a0a0  $..T..T.........
	defb 033h,001h,0f9h,030h,0fch,069h,03bh,000h,069h,038h,0feh,0c9h,079h,000h,0c9h,078h	; a0b0  3..0.i;.i8..y..x
	defb 0fch,06ah,0d5h,000h,06ah,0d4h,0fdh,09ch,095h,001h,09ch,094h,0fdh,081h,094h,001h	; a0c0  .j..j...........
	defb 081h,094h,0f9h,0e7h,00ah,001h,0e7h,00ah,0fbh,0dch,06ah,003h,0dch,00ah,0fbh,0d1h	; a0d0  ..........j.....
	defb 0eah,003h,0d0h,00ah,0ffh,0dch,0eah,007h,0dch,00ah,0ffh,0e2h,0e6h,003h,0e2h,006h	; a0e0  ................
	defb 0feh,09eh,064h,002h,09eh,004h,0feh,001h,06ch,002h,001h,00ch,0ffh,001h,06ah,003h	; a0f0  ..d.....l.....j.
	defb 001h,00ah,0ffh,0f2h,06ah,001h,0f2h,00ah,0ffh,0f2h,0eah,000h,032h,00ah,0ffh,0e7h	; a100  ....j.......2...
	defb 065h,000h,024h,005h,0ffh,0e4h,035h,000h,024h,005h,0ffh,0efh,083h,000h,02eh,003h	; a110  e.$...5.$.......
	defb 0ffh,0ffh,0e1h,000h,038h,001h,0ffh,0ffh,0f9h,000h,07ch,001h,0ffh,0ffh,0fch,000h	; a120  ....8.....|.....
	defb 070h,000h,00ch,004h,0ffh,0ffh,0feh,01fh,000h,000h,000h,000h,0ffh,0ffh,0fch,0cfh	; a130  p...............
	defb 000h,000h,000h,0c0h,0ffh,0feh,031h,023h,000h,000h,001h,020h,0f8h,0fch,085h,06bh	; a140  ......1#... ...k
	defb 000h,000h,085h,068h,0e2h,021h,0f3h,0f3h,002h,001h,0f3h,0f0h,0efh,08fh,0ffh,0a7h	; a150  ...h.!..........
	defb 00fh,08fh,0ffh,0a0h,0c9h,0fbh,0f3h,023h,009h,0fbh,0f3h,020h,0d8h,031h,0f0h,0f9h	; a160  .......#... .1..
	defb 018h,031h,0f0h,0f8h,0deh,001h,018h,005h,01eh,001h,018h,004h,0d5h,086h,0ffh,0e5h	; a170  .1..............
	defb 015h,086h,0ffh,0e4h,0c0h,078h,000h,019h,000h,078h,000h,018h,0ffh,003h,0ffh,0c3h	; a180  .....x...x......
	defb 000h,000h,000h,000h,00ch,004h,0f8h,07fh,0ffh,0ffh,000h,000h,000h,000h,0f3h,03fh	; a190  ...............?
	defb 0ffh,0ffh,003h,000h,000h,000h,0c4h,08ch,07fh,0ffh,004h,080h,000h,000h,0d6h,0a1h	; a1a0  ................
	defb 03fh,01fh,016h,0a1h,000h,000h,0cfh,0cfh,084h,047h,00fh,0cfh,080h,040h,0e5h,0ffh	; a1b0  ?........G...@..
	defb 0f1h,0f7h,005h,0ffh,0f1h,0f0h,0c4h,0cfh,0dfh,093h,004h,0cfh,0dfh,090h,09fh,00fh	; a1c0  ................
	defb 08ch,01bh,01fh,00fh,08ch,018h,0a0h,018h,080h,07bh,020h,018h,080h,078h,0a7h,0ffh	; a1d0  .........{ ..x..
	defb 061h,0abh,027h,0ffh,061h,0a8h,098h,000h,01eh,003h,018h,000h,01eh,000h,0c3h,0ffh	; a1e0  a.'.a...........
	defb 0c0h,0ffh,000h,000h,000h,000h,013h,004h,0c3h,0ffh,0ffh,0ffh,000h,000h,000h,000h	; a1f0  ................
	defb 099h,0ffh,0ffh,0ffh,018h,000h,000h,000h,024h,03fh,0ffh,0ffh,024h,000h,000h,000h	; a200  ........$?..$...
	defb 06dh,09fh,0ffh,0ffh,06dh,080h,000h,000h,06fh,0c0h,0ffh,0ffh,06fh,0c0h,000h,000h	; a210  m...m...o...o...
	defb 06dh,026h,07fh,0ffh,06dh,026h,000h,000h,026h,019h,021h,0ffh,026h,019h,000h,000h	; a220  m&..m&..&.!.&...
	defb 097h,016h,08ch,07fh,017h,016h,08ch,000h,0cdh,0e3h,0ffh,01fh,00dh,0e3h,0ffh,000h	; a230  ................
	defb 0e0h,058h,0f8h,0c1h,000h,058h,0f8h,0c0h,0feh,04ch,062h,035h,000h,04ch,062h,034h	; a240  .X...X...Lb5.Lb4
	defb 0feh,09eh,09bh,00dh,000h,09eh,09bh,00ch,0feh,097h,004h,0e9h,000h,097h,004h,0e8h	; a250  ................
	defb 0feh,0a6h,022h,01bh,000h,0a6h,022h,018h,0feh,051h,031h,0a3h,000h,051h,031h,0a0h	; a260  .."..."..Q1..Q1.
	defb 0ffh,048h,0ech,06fh,000h,048h,0ech,060h,0ffh,024h,003h,04fh,000h,024h,003h,040h	; a270  .H.o.H.`.$.O.$.@
	defb 0ffh,09dh,0f8h,0dfh,000h,01ch,000h,0c0h,0ffh,0c1h,0feh,01fh,000h,000h,000h,000h	; a280  ................
	defb 01dh,002h,0f8h,00fh,000h,000h,0f3h,02fh,003h,020h,0c4h,0afh,004h,0a0h,0d5h,0cfh	; a290  ......./. ......
	defb 015h,0c0h,0cfh,05fh,00fh,040h,0e6h,05fh,006h,040h,0f6h,05fh,006h,040h,0f3h,09fh	; a2a0  ..._.@._.@._.@..
	defb 003h,080h,0e7h,05fh,007h,040h,0e9h,04fh,009h,040h,0c9h,06fh,009h,060h,0d9h,067h	; a2b0  ..._.@.O.@.o.`.g
	defb 019h,060h,093h,077h,013h,070h,0b6h,071h,036h,070h,0b6h,05dh,036h,05ch,097h,08dh	; a2c0  .`.w.p.q6p.]6\..
	defb 017h,08ch,0d2h,001h,012h,000h,0cch,04fh,00ch,040h,0e2h,02fh,002h,020h,0fbh,027h	; a2d0  .......O.@./. .'
	defb 003h,020h,0f3h,017h,003h,010h,0f4h,097h,004h,090h,0e5h,093h,005h,090h,0c9h,04bh	; a2e0  . .............K
	defb 009h,048h,0dah,048h,01ah,048h,0dch,04eh,01ch,04eh,0c6h,03ch,006h,03ch,0f8h,0b1h	; a2f0  .H.H.H.N.N.<.<..
	defb 000h,030h,0ffh,087h,000h,000h,01dh,002h,0f8h,00fh,000h,000h,0f3h,02fh,003h,020h	; a300  .0.........../. 
	defb 0c4h,0afh,004h,0a0h,0d5h,0cfh,015h,0c0h,0cfh,05fh,00fh,040h,0e6h,05fh,006h,040h	; a310  ........._.@._.@
	defb 0f6h,05fh,006h,040h,0f3h,09fh,003h,080h,0f7h,0dfh,007h,0c0h,0f4h,0dfh,004h,0c0h	; a320  ._.@............
	defb 0e4h,0dfh,004h,0c0h,0ech,0dfh,00ch,0c0h,0edh,0dfh,00dh,0c0h,0cch,0dfh,00ch,0c0h	; a330  ................
	defb 0deh,0cfh,01eh,0c0h,0ceh,06fh,00eh,060h,0e6h,06fh,006h,060h,0f5h,0cfh,005h,0c0h	; a340  .....o.`.o.`....
	defb 0f4h,04fh,004h,040h,0f2h,06fh,002h,060h,0fah,06fh,002h,060h,0f2h,06fh,002h,060h	; a350  .O.@.o.`.o.`.o.`
	defb 0f6h,04fh,006h,040h,0e4h,09fh,004h,080h,0ech,0bfh,00ch,080h,0e4h,0bfh,004h,080h	; a360  .O.@............
	defb 0f7h,09fh,007h,080h,0f1h,0dfh,001h,0c0h,0fch,01fh,000h,000h,01dh,002h,0f8h,00fh	; a370  ................
	defb 000h,000h,0f3h,02fh,003h,020h,0c4h,0afh,004h,0a0h,0d5h,0cfh,015h,0c0h,0cfh,05fh	; a380  .../. ........._
	defb 00fh,040h,0e6h,05fh,006h,040h,0f6h,05fh,006h,040h,0e7h,09fh,007h,080h,0efh,0dfh	; a390  .@._.@._.@......
	defb 00fh,0c0h,0eeh,05fh,00eh,040h,0ceh,05fh,00eh,040h,0deh,04fh,01eh,040h,09fh,02fh	; a3a0  ..._.@._.@.O.@./
	defb 01fh,020h,0bfh,023h,03fh,020h,0afh,019h,02fh,018h,0aeh,0c5h,02eh,0c4h,0b4h,075h	; a3b0  . .#? ../......u
	defb 034h,074h,084h,049h,004h,048h,0f4h,0e3h,004h,0e0h,0e4h,0e7h,004h,0e0h,0e9h,0f7h	; a3c0  4t.I.H..........
	defb 009h,0f0h,0c9h,077h,009h,070h,012h,077h,012h,070h,064h,077h,064h,070h,069h,037h	; a3d0  ...w.p.w.pdwdpi7
	defb 068h,030h,033h,0b3h,030h,030h,0b7h,0b9h,030h,038h,097h,0bdh,010h,03ch,0c7h,081h	; a3e0  h03.00..08...<..
	defb 000h,000h,01dh,002h,0f0h,01fh,000h,000h,0f4h,0cfh,004h,0c0h,0f5h,023h,005h,020h	; a3f0  .............#. 
	defb 0f3h,0abh,003h,0a8h,0fah,0f3h,002h,0f0h,0fah,067h,002h,060h,0fah,06fh,002h,060h	; a400  .........g.`.o.`
	defb 0f9h,0cfh,001h,0c0h,0fah,0e7h,002h,0e0h,0f2h,097h,002h,090h,0f6h,093h,006h,090h	; a410  ................
	defb 0e6h,09bh,006h,098h,0eeh,0c9h,00eh,0c8h,08eh,06dh,00eh,06ch,0bah,06dh,03ah,06ch	; a420  .........m.l.m:l
	defb 0b1h,0e9h,031h,0e8h,080h,04bh,000h,048h,0f2h,033h,002h,030h,0f4h,047h,004h,040h	; a430  ..1..K.H.3.0.G.@
	defb 0e4h,0dfh,004h,0c0h,0e8h,0cfh,008h,0c0h,0e9h,02fh,009h,020h,0c9h,0a7h,009h,0a0h	; a440  ........./. ....
	defb 0d2h,093h,012h,090h,012h,05bh,012h,058h,072h,03bh,072h,038h,03ch,063h,03ch,060h	; a450  .....[.Xr;r8<c<`
	defb 08dh,01fh,00ch,000h,0e1h,0ffh,000h,000h,01dh,002h,0f0h,01fh,000h,000h,0f4h,0cfh	; a460  ................
	defb 004h,0c0h,0f5h,023h,005h,020h,0f3h,0abh,003h,0a8h,0fah,0f3h,002h,0f0h,0fah,067h	; a470  ...#. .........g
	defb 002h,060h,0fah,06fh,002h,060h,0f9h,0cfh,001h,0c0h,0fbh,0efh,003h,0e0h,0fbh,02fh	; a480  .`.o.`........./
	defb 003h,020h,0fbh,027h,003h,020h,0fbh,037h,003h,030h,0fbh,0b7h,003h,0b0h,0fbh,033h	; a490  . .'. .7.0.....3
	defb 003h,030h,0f3h,07bh,003h,078h,0f6h,073h,006h,070h,0f6h,067h,006h,060h,0f3h,0afh	; a4a0  .0.{.x.s.p.g.`..
	defb 003h,0a0h,0f2h,02fh,002h,020h,0f6h,04fh,006h,040h,0f6h,05fh,006h,040h,0f6h,04fh	; a4b0  .../. .O.@._.@.O
	defb 006h,040h,0f2h,06fh,002h,060h,0f9h,027h,001h,020h,0fdh,037h,001h,030h,0fdh,027h	; a4c0  .@.o.`.'. .7.0.'
	defb 001h,020h,0f9h,0efh,001h,0e0h,0fbh,08fh,003h,080h,0f8h,03fh,000h,000h,01dh,002h	; a4d0  . .........?....
	defb 0f0h,01fh,000h,000h,0f4h,0cfh,004h,0c0h,0f5h,023h,005h,020h,0f3h,0abh,003h,0a8h	; a4e0  .........#. ....
	defb 0fah,0f3h,002h,0f0h,0fah,067h,002h,060h,0fah,06fh,002h,060h,0f9h,0e7h,001h,0e0h	; a4f0  .....g.`.o.`....
	defb 0fbh,0f7h,003h,0f0h,0fah,077h,002h,070h,0fah,073h,002h,070h,0f2h,07bh,002h,078h	; a500  .....w.p.s.p.{.x
	defb 0f4h,0f9h,004h,0f8h,0c4h,0fdh,004h,0fch,098h,0f5h,018h,0f4h,0a3h,075h,023h,074h	; a510  .............u#t
	defb 0aeh,02dh,02eh,02ch,092h,021h,012h,020h,0c7h,02fh,007h,020h,0e7h,027h,007h,020h	; a520  .-.,.!. ./. .'. 
	defb 0efh,097h,00fh,090h,0eeh,093h,00eh,090h,0eeh,048h,00eh,048h,0eeh,026h,00eh,026h	; a530  .........H.H.&.&
	defb 0ech,096h,00ch,016h,0cdh,0cch,00ch,00ch,09dh,0edh,01ch,00ch,0bdh,0e9h,03ch,008h	; a540  ..............<.
	defb 081h,0e3h,000h,000h,006h,001h,08fh,000h,027h,020h,077h,070h,027h,020h,08fh,000h	; a550  ........' wp' ..
	defb 0ffh,000h,020h,003h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0abh,09fh,0fdh	; a560  .. .............
	defb 000h,00fh,0e0h,0ffh,030h,01fh,0fch,00fh,0e0h,002h,051h,09dh,0fch,00fh,0e0h,003h	; a570  ....0.....Q.....
	defb 0f3h,09dh,0fch,00fh,0e0h,002h,0d7h,0ddh,07ch,00fh,0e0h,082h,0d3h,09fh,03ch,00fh	; a580  ........|.....<.
	defb 0e0h,0c3h,0d3h,0ddh,00ch,00fh,0e0h,0f2h,0d7h,0fdh,000h,000h,000h,0ffh,0dfh,0fdh	; a590  ................
	defb 000h,000h,000h,0feh,0dfh,0fdh,000h,000h,000h,0ffh,0dfh,0fdh,000h,000h,000h,03eh	; a5a0  ...............>
	defb 0dfh,0fdh,000h,000h,000h,0cbh,0dfh,0fch,000h,000h,000h,07eh,09fh,0ffh,000h,000h	; a5b0  ...........~....
	defb 000h,00bh,01fh,0fdh,000h,000h,000h,007h,0bfh,0fah,000h,000h,000h,0a3h,05fh,0fdh	; a5c0  .............._.
	defb 000h,000h,000h,053h,0bfh,0fah,000h,000h,000h,08bh,05fh,0fdh,000h,000h,000h,0dfh	; a5d0  ...S......_.....
	defb 0bfh,0fbh,000h,000h,000h,0ebh,05fh,0fdh,000h,000h,000h,0dfh,0bfh,0feh,000h,000h	; a5e0  ......_.........
	defb 000h,0abh,05fh,0ffh,000h,000h,000h,057h,0bfh,0ffh,0c0h,000h,003h,03fh,0dfh,0fch	; a5f0  .._....W.....?..
	defb 0f0h,000h,00fh,00fh,0b4h,000h,0f8h,000h,01fh,007h,05fh,040h,0fch,000h,03fh,003h	; a600  .........._@..?.
	defb 0bfh,0c0h,0fch,000h,03fh,003h,07fh,0c0h,0feh,000h,07fh,001h,0ffh,080h,0feh,000h	; a610  ....?...........
	defb 07fh,001h,0c0h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,00fh,0ffh,000h	; a620  ................
	defb 000h,000h,0feh,067h,0ffh,000h,060h,000h,0fch,09bh,0ffh,000h,098h,000h,0f9h,025h	; a630  ...g..`........%
	defb 0ffh,001h,024h,000h,0fah,042h,0ffh,002h,042h,000h,0fah,09ah,0ffh,002h,09ah,000h	; a640  ..$..B..B.......
	defb 0fah,08ah,0ffh,002h,08ah,000h,0fah,0d2h,08fh,002h,0d2h,00ch,0fah,0c4h,037h,002h	; a650  ..............7.
	defb 0c4h,034h,0f9h,0ffh,0c7h,001h,0ffh,0c4h,0fdh,0fch,01fh,001h,0fch,018h,0f9h,0f8h	; a660  .4..............
	defb 02fh,001h,0f8h,020h,0fbh,07fh,0cfh,003h,07fh,0c0h,0e3h,0d8h,01fh,003h,0d8h,000h	; a670  /.. ............
	defb 0cch,0fbh,0ffh,00ch,0f8h,000h,090h,07bh,0ffh,010h,078h,000h,0a0h,013h,0ffh,020h	; a680  .......{..x.... 
	defb 010h,000h,0a3h,019h,0ffh,023h,018h,000h,0a4h,0c5h,0ffh,024h,0c4h,000h,0a4h,045h	; a690  .....#.....$...E
	defb 0ffh,024h,044h,000h,0a5h,034h,0ffh,024h,034h,000h,01dh,092h,0ffh,01ch,012h,000h	; a6a0  .$D..4.$4.......
	defb 07dh,0d2h,0ffh,07ch,012h,000h,019h,0cah,07fh,018h,00ah,000h,0c3h,0ebh,01fh,000h	; a6b0  }..|............
	defb 00bh,000h,0ffh,0e7h,0dfh,000h,007h,0c0h,0ffh,0f3h,09fh,000h,003h,080h,0ffh,0f8h	; a6c0  ................
	defb 03fh,000h,000h,000h,01dh,003h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a6d0  ?...............
	defb 000h,000h,0ffh,0c3h,0ffh,000h,000h,000h,0ffh,098h,0ffh,000h,018h,000h,0ffh,0b6h	; a6e0  ................
	defb 07fh,000h,036h,000h,0ffh,025h,07fh,000h,025h,000h,0feh,071h,07fh,000h,071h,000h	; a6f0  ..6..%..%..q..q.
	defb 0feh,086h,07fh,000h,086h,000h,0f8h,0cah,0ffh,000h,0cah,000h,0f3h,07ch,0ffh,003h	; a700  .............|..
	defb 07ch,000h,0e4h,07eh,07fh,004h,07eh,000h,0e8h,0fdh,07fh,008h,0fdh,000h,0e7h,0fdh	; a710  |..~..~.........
	defb 03fh,007h,0fdh,000h,0f0h,0fch,0bfh,000h,0fch,080h,0fdh,0aeh,09fh,001h,0aeh,080h	; a720  ?...............
	defb 0fch,0fdh,04fh,000h,0fdh,040h,0f9h,083h,027h,001h,083h,020h,0f2h,001h,097h,002h	; a730  ..O..@..'.. ....
	defb 001h,090h,0e4h,039h,067h,004h,039h,060h,0c8h,072h,00fh,008h,072h,000h,0d1h,092h	; a740  ...9g.9`.r..r...
	defb 0ffh,011h,092h,000h,092h,014h,0ffh,012h,014h,000h,0a4h,0deh,0ffh,024h,01eh,000h	; a750  .............$..
	defb 025h,0dch,0ffh,024h,01ch,000h,04dh,0c1h,0ffh,04ch,000h,000h,039h,0ffh,0ffh,038h	; a760  %..$..M..L..9..8
	defb 000h,000h,073h,0ffh,0ffh,070h,000h,000h,067h,0ffh,0ffh,060h,000h,000h,00fh,0ffh	; a770  ..s..p..g..`....
	defb 0ffh,000h,000h,000h	; a780

; ======================================================================
; CODIGO 0xa784..0xa7f8  (116 bytes)
; ======================================================================


arranque:		; La pantalla, el menu, el marco y la primera fase
	di			;a784   ; sin la BIOS debajo, una interrupcion aqui seria mortal
	ld sp,0fffah		;a785   ; la pila, justo debajo del registro de ranuras
	call prepara_la_pantalla		;a788   ; SCREEN 2 en columnas
	call pon_la_interrupcion		;a78b   ; la interrupcion propia, y la musica del menu
	call menu		;a78e   ; hasta que se elige jugar
	call calla_la_musica		;a791   ; al jugar, silencio
	call prepara_la_pantalla		;a794   ; la pantalla, otra vez en negro
	call pinta_el_marco		;a797   ; el marcador y las columnas
	call prepara_la_fase		;a79a   ; las listas de la fase 1
	call fichas_del_principio		;a79d   ; el coche y los hombres en su sitio
	call partida_nueva		;a7a0   ; siete vidas para cada uno
vuelta_principal:		; Todo lo que pasa en una vuelta: catorce cuadros de los de 50 por segundo
	ld sp,0fffah		;a7a3   ; la pila, limpia en cada vuelta
	call galope_y_final		;a7a6   ; se acabaron las vidas de los dos?
	call marcador		;a7a9   ; los siete puntos de cada pantalla y las cifras
	call pinta_el_fondo		;a7ac   ; el fondo entero, en el bufer
	ld a,(0a82bh)		;a7af   ; 0xFF: ya no quedan pantallas
	and a			;a7b2   ; ha llegado a la posta?
	jp nz,llega_a_la_posta		;a7b3   ; si: la escena del final de la fase
	call pon_un_bache		;a7b6   ; a lo mejor, un bache
	call pon_un_bandido		;a7b9   ; a lo mejor, un bandido de a pie
	call pon_un_jinete		;a7bc   ; a lo mejor, un jinete
	call pon_otro_jinete		;a7bf   ; a lo mejor, el que cruza
	call baches_de_detras		;a7c2   ; lo que va detras del coche se pinta antes
	call bandido_de_a_pie		;a7c5   ; el de a pie siempre va detras
	call jinete_1		;a7c8   ; el jinete 1, si va por detras
	call jinete_2		;a7cb   ; el jinete 2, si va por detras
	call jugadores_y_coche		;a7ce   ; el coche, encima de todo eso
	call baches_de_delante		;a7d1   ; y ahora, lo que pasa por delante
	call jinete_1_delante		;a7d4   ; el jinete 1, si va por delante
	call jinete_2_delante		;a7d7   ; el jinete 2, si va por delante
	call mueve_las_balas		;a7da   ; las balas van encima de todo
	call coche_contra_baches		;a7dd   ; si el coche pisa uno, bota
	call balas_contra_todos		;a7e0   ; las de los dos bandos
	call a_la_pantalla		;a7e3   ; la ventana entera de una vez: es lo mas caro de la vuelta
	call tecla_h		;a7e6   ; la H
	call mira_el_truco		;a7e9   ; W, E, S y T a la vez
	ld a,(0a82ch)		;a7ec   ; la espera entre disparo y disparo
	and a			;a7ef   ; es cero? (la espera entre disparo y disparo)
	jr z,vuelta_principal		;a7f0   ; ya puede disparar
	dec a			;a7f2
	ld (0a82ch),a		;a7f3   ; una vuelta menos de espera
	jr vuelta_principal		;a7f6   ; todo lo que pasa en una vuelta

; ----------------------------------------------------------------------
; DATOS variables: Por donde va el camino, las vidas, los puntos y las fichas
;   de todo lo que se mueve
;   0xa7f8..0xa8ab  (179 bytes)
DATA_variables:
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7f8  ................
	defb 000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a808  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a818  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a828  ................
	defb 000h,000h,000h,000h,000h,005h,010h,048h,000h,000h,0ffh,000h,000h,018h,000h,000h	; a838  .......H........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a848  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a858  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a868  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a878  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a888  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a898  ................
	defb 000h,000h,000h	; a8a8

; ======================================================================
; CODIGO 0xa8ab..0xa926  (123 bytes)
; ======================================================================


prepara_la_fase:		; Las listas de la primera fase, y nadie a la vista
	ld hl,0d63ch		;a8ab   ; la tira del suelo de la fase 1
	ld (0a7fbh),hl		;a8ae   ; donde se lee
	ld hl,0d4bbh		;a8b1   ; el decorado de la fase 1
	ld (0a7ffh),hl		;a8b4   ; donde se lee
	call primer_decorado		;a8b7   ; por la primera pantalla
	call primera_tira		;a8ba   ; por la primera tira
	ld a,003h		;a8bd   ; asi la primera vuelta pinta el trozo desde su ultima columna
	ld (0a7f8h),a		;a8bf   ; guarda en cual de las cuatro columnas del trozo va el decorado
	xor a			;a8c2   ; A a cero, para las rayas que le faltan al coche
	ld (0a837h),a		;a8c3   ; guarda las rayas que le faltan al coche
	ld (0a8a6h),a		;a8c6   ; guarda el hombre que cae, o el que sale del coche
	ld (0a8a3h),a		;a8c9   ; guarda el jinete que cae del caballo
	ld (0a88bh),a		;a8cc   ; guarda la ficha del jinete 1
	ld (0a880h),a		;a8cf   ; guarda los dos baches
	ld (0a883h),a		;a8d2
	ld (0a886h),a		;a8d5   ; guarda la ficha del bandido
	ld (0a832h),a		;a8d8   ; guarda si el coche va dando un bote
	ret			;a8db   ; fin de prepara_la_fase
fichas_del_principio:		; El coche, los caballos, las ruedas y los dos hombres en su sitio
	ld hl,0a926h		;a8dc   ; el coche: columna 8, linea 64
	ld de,0a84fh		;a8df   ; la ficha del coche
	ld bc,00008h		;a8e2   ; ocho bytes
	ldir		;a8e5   ; a su ficha
	ld hl,0a92eh		;a8e7   ; los caballos: columna 26, linea 96
	ld de,0a85fh		;a8ea   ; la ficha de los caballos
	ld bc,00008h		;a8ed   ; ocho bytes
	ldir		;a8f0   ; a su ficha
	ld hl,0a936h		;a8f2   ; las ruedas: columna 10, linea 128
	ld de,0a857h		;a8f5   ; la ficha de las ruedas
	ld bc,00008h		;a8f8   ; ocho bytes
	ldir		;a8fb   ; a su ficha
	ld hl,0a93eh		;a8fd   ; el jugador 1 empieza de cochero
	ld de,0a83dh		;a900   ; la ficha del jugador 1
	ld bc,00009h		;a903   ; nueve bytes
	ldir		;a906   ; a su ficha
	ld hl,0a947h		;a908   ; el jugador 2 empieza con el rifle
	ld de,0a846h		;a90b   ; la ficha del jugador 2
	ld bc,00009h		;a90e   ; nueve bytes
	ldir		;a911   ; a su ficha
	ld a,0fbh		;a913   ; el codigo de ei
	ld (0aec4h),a		;a915   ; la escena de la posta lo deja en nop
	ld hl,0a867h		;a918   ; desde las balas
	ld de,0a868h		;a91b   ; al byte siguiente: cada uno copia el anterior
	ld (hl),000h		;a91e   ; el primero, a cero
	ld bc,00043h		;a920   ; 67 mas: balas, baches, bandido, jinetes y muertos
	ldir		;a923   ; todos fuera
	ret			;a925   ; fin de fichas_del_principio

; ----------------------------------------------------------------------
; DATOS fichas_de_salida: El coche, los caballos, las ruedas, el cochero y el
;   pistolero
;   0xa926..0xa950  (42 bytes)
DATA_fichas_de_salida:
	defb 001h,008h,040h,000h,000h,0ffh,000h,000h,004h,01ah,060h,000h,000h,0ffh,000h,000h	; a926  ..@.......`.....
	defb 002h,00ah,080h,000h,000h,0ffh,000h,000h,005h,000h,000h,000h,000h,0ffh,000h,000h	; a936  ................
	defb 020h,006h,000h,000h,000h,000h,0ffh,000h,000h,018h	; a946   .........

; ======================================================================
; CODIGO 0xa950..0xaafb  (427 bytes)
; ======================================================================


ensenia_los_creditos:		; Si nadie toca nada en el menu
	call escribe_los_creditos		;a950   ; quien lo hizo, el logotipo de Topo y el anio
	ld b,064h		;a953   ; cien copias de 16 K: unos diez segundos
espera_mirando_teclas:		; Copia la memoria sobre si misma 64 veces, o hasta que se toque algo
	push bc			;a955   ; guarda BC mientras llama a hay_alguna_tecla
	ld hl,00001h		;a956   ; de un sitio
	ld de,00001h		;a959   ; al mismo sitio: solo gasta tiempo
	ld bc,03fffh		;a95c   ; 16.383 bytes
	ldir		;a95f   ; copia de un sitio en: al mismo sitio: solo gasta tiempo
	call hay_alguna_tecla		;a961   ; con NZ si la hay
	pop bc			;a964   ; BC otra vez: hasta que no haya ninguna
	jr nz,espera_mirando_teclas_1		;a965   ; no: adelante, a 0xA969: hasta que no haya ninguna
	djnz espera_mirando_teclas		;a967   ; repite desde 0xA955, 100 vueltas: de un sitio
espera_mirando_teclas_1:
	call espera_que_suelten		;a969   ; hasta que no haya ninguna
menu:		; Uno o dos jugadores, y jugar
	call pantalla_en_negro		;a96c   ; los colores, a 1
menu_1:
	ld bc,001f4h		;a96f   ; 500 miradas sin tocar nada y salen los creditos
menu_2:
	ld (0ab65h),bc		;a972   ; guarda la cuenta para los creditos
	call escribe_el_menu		;a976   ; las tres opciones
	call lee_el_menu		;a979   ; 1, 2 y 0
	ld a,e			;a97c
	bit 0,e		;a97d   ; el 0: a jugar
	ret nz			;a97f   ; sale de menu si no es cero: el 0: a jugar
	push af			;a980   ; guarda A y banderas mientras llama a un_jugador
	bit 2,e		;a981   ; el 1?
	call nz,un_jugador		;a983   ; si: un jugador
	pop af			;a986   ; A y banderas otra vez: el 2
	push af			;a987   ; guarda A y banderas mientras llama a dos_jugadores
	jr nz,menu_3		;a988   ; no: adelante, a 0xA98F: la cuenta para los creditos
	bit 1,e		;a98a   ; el 2?
	call nz,dos_jugadores		;a98c   ; si: dos jugadores
menu_3:
	pop af			;a98f   ; A y banderas otra vez: la cuenta para los creditos
	and a			;a990   ; mira si A es cero
	jr nz,menu_1		;a991   ; no: atras, a 0xA96F: 500 miradas sin tocar nada y salen
	ld bc,(0ab65h)		;a993   ; la cuenta para los creditos
	dec bc			;a997   ; BC, una vuelta menos
	ld a,b			;a998   ; queda algo en BC?
	or c			;a999   ; cero si los dos bytes de BC lo son
	jr z,ensenia_los_creditos		;a99a   ; si: si nadie toca nada en el menu
	jr menu_2		;a99c   ; atras, a 0xA972: la cuenta para los creditos
un_jugador:		; Elige teclado o joystick; los dos hombres hacen caso al mismo mando
	xor a			;a99e   ; uno solo
	ld (0a829h),a		;a99f   ; guarda si juegan dos; nadie lo lee
	call pantalla_en_negro		;a9a2   ; los colores, a 1
	call escribe_mandos_del_1		;a9a5   ; JUGADOR 1, teclado o joystick
espera_eleccion_1:		; Teclado, joystick o RETURN
	call lee_1_o_2		;a9a8   ; un bit de E por tecla
	bit 1,e		;a9ab   ; el 1, teclado
	jr nz,teclado_para_el_1		;a9ad   ; no: Y su linea, en blanco
	bit 0,e		;a9af   ; el 2, joystick
	jr nz,joystick_para_el_1		;a9b1   ; no: Y su linea, en blanco
	jr espera_eleccion_1		;a9b3   ; teclado, joystick o RETURN
confirma_1:		; Con RETURN; si no, otra vez a elegir
	call escribe_mandos_del_1		;a9b5   ; JUGADOR 1, teclado o joystick
	call escribe_pulsa_enter		;a9b8   ; PULSA ENTER PARA CONFIRMAR
	call espera_que_suelten		;a9bb   ; hasta que no haya ninguna
	call espera_una_tecla		;a9be   ; hasta que haya alguna
	ld ix,0ac51h		;a9c1   ; RETURN
	ld e,000h		;a9c5
	ld b,001h		;a9c7
	call lee_esas_teclas		;a9c9   ; B teclas de la tabla IX
	ld a,e			;a9cc
	and 001h		;a9cd   ; A: solo los bits de 1
	jr z,un_jugador		;a9cf   ; no: vuelve a elegir
	ld hl,(0b942h)		;a9d1   ; el mando elegido para el 1
	ld (0b946h),hl		;a9d4   ; vale tambien para el 2: uno solo lleva las riendas y el rifle a la vez
	jp pantalla_en_negro		;a9d7   ; los colores, a 1
teclado_para_el_1:		; Y su linea, en blanco
	call espera_que_suelten		;a9da   ; hasta que no haya ninguna
	ld hl,0dcedh		;a9dd   ; la rutina del teclado
	ld (0b942h),hl		;a9e0   ; guarda la rutina que lee el mando del jugador 1
	ld a,047h		;a9e3   ; 0x47, blanco: lo elegido
	ld (0abc8h),a		;a9e5   ; guarda el color de la linea del teclado, jugador 1
	ld a,045h		;a9e8   ; 0x45, azul claro: lo otro
	ld (0abe0h),a		;a9ea   ; guarda el color de la linea del joystick, jugador 1
	jr confirma_1		;a9ed   ; con RETURN
joystick_para_el_1:		; Y su linea, en blanco
	call espera_que_suelten		;a9ef   ; hasta que no haya ninguna
	ld hl,0dd23h		;a9f2   ; la rutina del joystick
	ld (0b942h),hl		;a9f5   ; guarda la rutina que lee el mando del jugador 1
	ld a,047h		;a9f8   ; 0x47, blanco: lo elegido
	ld (0abe0h),a		;a9fa   ; guarda el color de la linea del joystick, jugador 1
	ld a,045h		;a9fd   ; 0x45, azul claro: lo otro
	ld (0abc8h),a		;a9ff   ; guarda el color de la linea del teclado, jugador 1
	jr confirma_1		;aa02   ; con RETURN
dos_jugadores:		; Primero elige el 1 y luego el 2
	call un_jugador		;aa04   ; primero, el jugador 1
	ld a,001h		;aa07   ; dos jugadores, pero esto no lo lee nadie
	ld (0a829h),a		;aa09   ; guarda si juegan dos; nadie lo lee
dos_jugadores_1:
	call pantalla_en_negro		;aa0c   ; los colores, a 1
	call escribe_mandos_del_2		;aa0f   ; JUGADOR 2, teclado o joystick
espera_eleccion_2:		; Teclado, joystick o RETURN
	call lee_1_o_2		;aa12   ; un bit de E por tecla
	bit 1,e		;aa15   ; el 2, joystick
	jr nz,teclado_para_el_2		;aa17   ; no: Y su linea, en blanco
	bit 0,e		;aa19   ; el 1, teclado
	jr nz,joystick_para_el_2		;aa1b   ; no: Y su linea, en blanco
	jr espera_eleccion_2		;aa1d   ; teclado, joystick o RETURN
confirma_2:		; Con RETURN; si no, otra vez a elegir
	call escribe_mandos_del_2		;aa1f   ; JUGADOR 2, teclado o joystick
	call escribe_pulsa_enter		;aa22   ; PULSA ENTER PARA CONFIRMAR
	call espera_que_suelten		;aa25   ; hasta que no haya ninguna
	call espera_una_tecla		;aa28   ; hasta que haya alguna
	ld ix,0ac51h		;aa2b   ; RETURN
	ld e,000h		;aa2f
	ld b,001h		;aa31
	call lee_esas_teclas		;aa33   ; B teclas de la tabla IX
	ld a,e			;aa36
	and 001h		;aa37   ; A: solo los bits de 1
	jr z,dos_jugadores_1		;aa39   ; no: vuelve a elegir
	jp pantalla_en_negro		;aa3b   ; los colores, a 1
teclado_para_el_2:		; Y su linea, en blanco
	call espera_que_suelten		;aa3e   ; hasta que no haya ninguna
	ld hl,0dcedh		;aa41   ; la rutina del teclado
	ld (0b946h),hl		;aa44   ; guarda la rutina que lee el mando del jugador 2
	ld a,047h		;aa47   ; 0x47, blanco: lo elegido
	ld (0abd4h),a		;aa49   ; guarda el color de la linea del teclado, jugador 2
	ld a,045h		;aa4c   ; 0x45, azul claro: lo otro
	ld (0abedh),a		;aa4e   ; guarda el color de la linea del joystick, jugador 2
	jr confirma_2		;aa51   ; con RETURN
joystick_para_el_2:		; Y su linea, en blanco
	call espera_que_suelten		;aa53   ; hasta que no haya ninguna
	ld hl,0dd23h		;aa56   ; la rutina del joystick
	ld (0b946h),hl		;aa59   ; guarda la rutina que lee el mando del jugador 2
	ld a,047h		;aa5c   ; 0x47, blanco: lo elegido
	ld (0abedh),a		;aa5e   ; guarda el color de la linea del joystick, jugador 2
	ld a,045h		;aa61   ; 0x45, azul claro: lo otro
	ld (0abd4h),a		;aa63   ; guarda el color de la linea del teclado, jugador 2
	jr confirma_2		;aa66   ; con RETURN
escribe_pulsa_enter:		; PULSA ENTER PARA CONFIRMAR
	ld hl,010f0h		;aa68
	ld de,0ac16h		;aa6b
	jp escribe		;aa6e   ; el texto de DE en HL
escribe_el_menu:		; Las tres opciones
	ld hl,00a00h		;aa71
	ld de,0ab9dh		;aa74   ; el color, las letras y, en la ultima, el bit 7
	call escribe		;aa77   ; el texto de DE en HL
	ld hl,00a20h		;aa7a
	ld de,0abach		;aa7d
	call escribe		;aa80   ; el texto de DE en HL
	ld hl,01200h		;aa83
	ld de,0abbeh		;aa86
	jp escribe		;aa89   ; el texto de DE en HL
escribe_los_creditos:		; Quien lo hizo, el logotipo de Topo y el anio
	call pantalla_en_negro		;aa8c   ; los colores, a 1
	ld de,0aafbh		;aa8f   ; el color, las letras y, en la ultima, el bit 7
	ld hl,000d8h		;aa92
	call escribe		;aa95   ; el texto de DE en HL
	ld de,0ab0bh		;aa98
	ld hl,003a8h		;aa9b
	call escribe		;aa9e   ; el texto de DE en HL
	ld de,0ab1bh		;aaa1
	ld hl,000f8h		;aaa4
	call escribe		;aaa7   ; el texto de DE en HL
	ld de,0ab29h		;aaaa
	ld hl,00b88h		;aaad
	call escribe		;aab0   ; el texto de DE en HL
	ld de,0ab37h		;aab3
	ld hl,008d8h		;aab6
	call escribe		;aab9   ; el texto de DE en HL
	ld de,0ab43h		;aabc
	ld hl,00ba8h		;aabf
	call escribe		;aac2   ; el texto de DE en HL
	ld de,0ab4dh		;aac5
	ld hl,00ab8h		;aac8
	call escribe		;aacb   ; el texto de DE en HL
	ld de,0ab63h		;aace
	ld hl,01388h		;aad1
	call escribe		;aad4   ; el texto de DE en HL
	ld de,0ab52h		;aad7
	ld hl,01280h		;aada
	call escribe		;aadd   ; el texto de DE en HL
	ld de,0ab61h		;aae0
	ld hl,01380h		;aae3
	call escribe		;aae6   ; el texto de DE en HL
	ld de,0ab57h		;aae9
	ld hl,01308h		;aaec
	call escribe		;aaef   ; el texto de DE en HL
	ld de,0ab5ah		;aaf2
	ld hl,01400h		;aaf5
	jp escribe		;aaf8   ; el texto de DE en HL

; ----------------------------------------------------------------------
; DATOS textos_de_los_creditos: El color, las letras y, en la ultima, el bit 7
;   0xaafb..0xab65  (106 bytes)
DATA_textos_de_los_creditos:
	defb 042h,050h,052h,04fh,047h,052h,041h,04dh,041h,044h,04fh,020h,050h,04fh,052h,0bah	; aafb  BPROGRAMADO POR.
	defb 047h,045h,04dh,049h,04ch,049h,04fh,020h,04dh,041h,052h,054h,049h,04eh,045h,0dah	; ab0b  GEMILIO MARTINE.
	defb 042h,047h,052h,041h,046h,049h,043h,04fh,053h,020h,050h,04fh,052h,0bah,047h,04bh	; ab1b  BGRAFICOS POR.GK
	defb 041h,04eh,054h,058h,04fh,020h,044h,045h,053h,049h,047h,0ceh,042h,04dh,055h,053h	; ab2b  ANTXO DESIG.BMUS
	defb 049h,043h,041h,020h,050h,04fh,052h,0bah,047h,047h,04fh,04dh,049h,04eh,04fh,04ch	; ab3b  ICA POR.GGOMINOL
	defb 041h,0d3h,045h,021h,022h,023h,0a4h,044h,025h,026h,027h,0a8h,042h,02ah,0abh,007h	; ab4b  A.E!"#.D%&'.B*..
	defb 02fh,020h,031h,039h,038h,0b8h,047h,0a9h,047h,0ach	; ab5b  / 198.G.G.

; ----------------------------------------------------------------------
; DATOS cuenta_del_menu: Lo que falta para los creditos
;   0xab65..0xab67  (2 bytes)
DATA_cuenta_del_menu:
	defb 000h,000h	; ab65

; ======================================================================
; CODIGO 0xab67..0xab9d  (54 bytes)
; ======================================================================


escribe_mandos_del_1:		; JUGADOR 1, teclado o joystick
	ld hl,00220h		;ab67
	ld de,0abfah		;ab6a
	call escribe		;ab6d   ; el texto de DE en HL
	ld hl,00a08h		;ab70
	ld de,0abc8h		;ab73   ; el color de la linea del teclado, jugador 1
	call escribe		;ab76   ; el texto de DE en HL
	ld hl,00a30h		;ab79
	ld de,0abe0h		;ab7c   ; el color de la linea del joystick, jugador 1
	jp escribe		;ab7f   ; el texto de DE en HL
escribe_mandos_del_2:		; JUGADOR 2, teclado o joystick
	ld hl,00220h		;ab82
	ld de,0ac08h		;ab85
	call escribe		;ab88   ; el texto de DE en HL
	ld hl,00a08h		;ab8b
	ld de,0abd4h		;ab8e   ; el color de la linea del teclado, jugador 2
	call escribe		;ab91   ; el texto de DE en HL
	ld hl,00a30h		;ab94
	ld de,0abedh		;ab97   ; el color de la linea del joystick, jugador 2
	jp escribe		;ab9a   ; el texto de DE en HL

; ----------------------------------------------------------------------
; DATOS textos_del_menu: El color, las letras y, en la ultima, el bit 7
;   0xab9d..0xac31  (148 bytes)
DATA_textos_del_menu:
	defb 046h,031h,02eh,02dh,020h,055h,04eh,020h,04ah,055h,047h,041h,044h,04fh,0d2h,046h	; ab9d  F1.- UN JUGADO.F
	defb 032h,02eh,02dh,020h,044h,04fh,053h,020h,04ah,055h,047h,041h,044h,04fh,052h,045h	; abad  2.- DOS JUGADORE
	defb 0d3h,044h,030h,02eh,02dh,020h,04ah,055h,047h,041h,0d2h,047h,031h,02eh,02dh,020h	; abbd  .D0.- JUGA.G1.- 
	defb 054h,045h,043h,04ch,041h,044h,0cfh,047h,031h,02eh,02dh,020h,054h,045h,043h,04ch	; abcd  TECLAD.G1.- TECL
	defb 041h,044h,0cfh,045h,032h,02eh,02dh,020h,04ah,04fh,059h,053h,054h,049h,043h,0cbh	; abdd  AD.E2.- JOYSTIC.
	defb 045h,032h,02eh,02dh,020h,04ah,04fh,059h,053h,054h,049h,043h,0cbh,046h,02dh,020h	; abed  E2.- JOYSTIC.F- 
	defb 04ah,055h,047h,041h,044h,04fh,052h,020h,031h,020h,0adh,046h,02dh,020h,04ah,055h	; abfd  JUGADOR 1 .F- JU
	defb 047h,041h,044h,04fh,052h,020h,032h,020h,0adh,046h,050h,055h,04ch,053h,041h,020h	; ac0d  GADOR 2 .FPULSA 
	defb 045h,04eh,054h,045h,052h,020h,050h,041h,052h,041h,020h,043h,04fh,04eh,046h,049h	; ac1d  ENTER PARA CONFI
	defb 052h,04dh,041h,0d2h	; ac2d

; ======================================================================
; CODIGO 0xac31..0xac47  (22 bytes)
; ======================================================================


lee_1_o_2:		; Un bit de E por tecla
	ld ix,0ac4dh		;ac31   ; 1 y 2
	ld e,000h		;ac35
	ld b,002h		;ac37
	jp lee_esas_teclas		;ac39   ; B teclas de la tabla IX
lee_el_menu:		; 1, 2 y 0
	ld ix,0ac47h		;ac3c   ; 1, 2 y 0
	ld e,000h		;ac40
	ld b,003h		;ac42
	jp lee_esas_teclas		;ac44   ; B teclas de la tabla IX

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: 1, 2 y 0
;   0xac47..0xac4d  (6 bytes)
DATA_teclas_del_menu:
	defb 0f0h,002h,0f0h,004h,0f0h,001h	; ac47

; ----------------------------------------------------------------------
; DATOS teclas_de_eleccion: 1 y 2
;   0xac4d..0xac51  (4 bytes)
DATA_teclas_de_eleccion:
	defb 0f0h,002h,0f0h,004h	; ac4d

; ----------------------------------------------------------------------
; DATOS tecla_return: RETURN
;   0xac51..0xac53  (2 bytes)
DATA_tecla_return:
	defb 0f7h,080h	; ac51

; ======================================================================
; CODIGO 0xac53..0xaffa  (935 bytes)
; ======================================================================


mueve_la_sierra:		; Las montanias del fondo, un punto a la izquierda y a la pantalla
	ld a,(0a82bh)		;ac53   ; ha llegado a la posta?
	and a			;ac56   ; es cero? (ha llegado a la posta)
	jr nz,saca_la_sierra		;ac57   ; si no hay camino, el horizonte solo se vuelve a sacar
	ld hl,061d8h		;ac59   ; la sierra se guarda en la memoria y gira ella misma
	ld b,010h		;ac5c   ; dieciseis lineas
	ld de,0001fh		;ac5e   ; al ultimo byte de la linea
mueve_la_sierra_1:
	push hl			;ac61   ; el principio de la linea
	ld a,(hl)			;ac62   ; el primer byte
	rla			;ac63   ; su punto de la izquierda, al acarreo
	push af			;ac64   ; se guarda el punto que se va
	add hl,de			;ac65   ; al final de la linea
	pop af			;ac66   ; el punto que se fue
	rl (hl)		;ac67   ; entra por el otro lado, y asi 32 bytes: la linea entera gira un punto
	dec hl			;ac69   ; HL, al byte de antes de la sierra
	rl (hl)		;ac6a   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac6c   ; HL, al byte de antes de la sierra
	rl (hl)		;ac6d   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac6f   ; HL, al byte de antes de la sierra
	rl (hl)		;ac70   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac72   ; HL, al byte de antes de la sierra
	rl (hl)		;ac73   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac75   ; HL, al byte de antes de la sierra
	rl (hl)		;ac76   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac78   ; HL, al byte de antes de la sierra
	rl (hl)		;ac79   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac7b   ; HL, al byte de antes de la sierra
	rl (hl)		;ac7c   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac7e   ; HL, al byte de antes de la sierra
	rl (hl)		;ac7f   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac81   ; HL, al byte de antes de la sierra
	rl (hl)		;ac82   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac84   ; HL, al byte de antes de la sierra
	rl (hl)		;ac85   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac87   ; HL, al byte de antes de la sierra
	rl (hl)		;ac88   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac8a   ; HL, al byte de antes de la sierra
	rl (hl)		;ac8b   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac8d   ; HL, al byte de antes de la sierra
	rl (hl)		;ac8e   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac90   ; HL, al byte de antes de la sierra
	rl (hl)		;ac91   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac93   ; HL, al byte de antes de la sierra
	rl (hl)		;ac94   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac96   ; HL, al byte de antes de la sierra
	rl (hl)		;ac97   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac99   ; HL, al byte de antes de la sierra
	rl (hl)		;ac9a   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac9c   ; HL, al byte de antes de la sierra
	rl (hl)		;ac9d   ; la sierra: a la izquierda, con el acarreo
	dec hl			;ac9f   ; HL, al byte de antes de la sierra
	rl (hl)		;aca0   ; la sierra: a la izquierda, con el acarreo
	dec hl			;aca2   ; HL, al byte de antes de la sierra
	rl (hl)		;aca3   ; la sierra: a la izquierda, con el acarreo
	dec hl			;aca5   ; HL, al byte de antes de la sierra
	rl (hl)		;aca6   ; la sierra: a la izquierda, con el acarreo
	dec hl			;aca8   ; HL, al byte de antes de la sierra
	rl (hl)		;aca9   ; la sierra: a la izquierda, con el acarreo
	dec hl			;acab   ; HL, al byte de antes de la sierra
	rl (hl)		;acac   ; la sierra: a la izquierda, con el acarreo
	dec hl			;acae   ; HL, al byte de antes de la sierra
	rl (hl)		;acaf   ; la sierra: a la izquierda, con el acarreo
	dec hl			;acb1   ; HL, al byte de antes de la sierra
	rl (hl)		;acb2   ; la sierra: a la izquierda, con el acarreo
	dec hl			;acb4   ; HL, al byte de antes de la sierra
	rl (hl)		;acb5   ; la sierra: a la izquierda, con el acarreo
	dec hl			;acb7   ; HL, al byte de antes de la sierra
	rl (hl)		;acb8   ; la sierra: a la izquierda, con el acarreo
	dec hl			;acba   ; HL, al byte de antes de la sierra
	rl (hl)		;acbb   ; la sierra: a la izquierda, con el acarreo
	dec hl			;acbd   ; HL, al byte de antes de la sierra
	rl (hl)		;acbe   ; la sierra: a la izquierda, con el acarreo
	dec hl			;acc0   ; HL, al byte de antes de la sierra
	rl (hl)		;acc1   ; la sierra: a la izquierda, con el acarreo
	dec hl			;acc3   ; HL, al byte de antes de la sierra
	rl (hl)		;acc4   ; la sierra: a la izquierda, con el acarreo
	pop hl			;acc6   ; HL otra vez: no puede haber interrupciones mientras
	add hl,de			;acc7   ; HL + al ultimo byte de la linea
	inc hl			;acc8   ; HL al byte siguiente, para la proxima
	djnz mueve_la_sierra_1		;acc9   ; repite desde 0xAC61, 16 vueltas: el principio de la linea
saca_la_sierra:		; 28 columnas de 16 lineas a la VRAM
	di			;accb   ; no puede haber interrupciones mientras se escribe en la VRAM
	ld de,061d8h		;accc   ; la sierra
	ld hl,00098h		;accf   ; la VRAM: linea 24, tercera columna
	ld b,01ch		;acd2   ; 28 columnas
saca_la_sierra_1:
	push bc			;acd4   ; guarda BC mientras llama a apunta_a_la_vram
	push de			;acd5   ; guarda DE mientras llama a apunta_a_la_vram
	push hl			;acd6   ; guarda HL mientras llama a apunta_a_la_vram
	call apunta_a_la_vram		;acd7   ; para escribir en HL
	ex de,hl			;acda   ; HL pasa a DE: para escribir en HL
	ld c,010h		;acdb   ; dieciseis lineas
saca_la_sierra_2:
	push bc			;acdd   ; guarda BC: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;acde   ; lee el byte que toca: a la VRAM
	out (098h),a		;acdf   ; a la VRAM
	ld bc,00020h		;ace1   ; la misma columna, linea de abajo: 32 bytes y el que cuenta B
	add hl,bc			;ace4   ; HL + la misma columna
	pop bc			;ace5   ; BC otra vez: 64 bytes de VRAM por columna
	dec c			;ace6
	jr nz,saca_la_sierra_2		;ace7   ; no: atras, a 0xACDD: a la VRAM
	pop hl			;ace9   ; HL otra vez: 64 bytes de VRAM por columna
	ld de,00040h		;acea   ; 64 bytes de VRAM por columna
	add hl,de			;aced   ; HL + 64 bytes de VRAM por columna
	pop de			;acee   ; DE otra vez: la columna de al lado
	inc de			;acef   ; la columna de al lado
	pop bc			;acf0   ; BC otra vez, como en 0xACD4
	djnz saca_la_sierra_1		;acf1   ; repite desde 0xACD4, 28 vueltas: para escribir en HL
	ei			;acf3   ; vuelven las interrupciones, y con ellas la musica
	ret			;acf4   ; fin de saca_la_sierra
pinta_el_decorado:		; Las casas, los arboles y las rocas: 32 columnas en el bufer
	ld hl,(0a7ffh)		;acf5   ; por que pantalla va
	inc hl			;acf8   ; la siguiente
	ld a,(hl)			;acf9   ; cual es
	cp 0ffh		;acfa   ; 0xFF: el final de la lista?
	jr nz,pinta_el_decorado_1		;acfc   ; todavia no
	ld (0a82bh),a		;acfe   ; el camino se ha acabado
	ld a,0c9h		;ad01   ; ret
	ld (avanza_el_decorado),a		;ad03   ; tapa el avance del decorado
	xor a			;ad06   ; nop
	ld (laf1ah),a		;ad07   ; tapa el avance del suelo
	xor a			;ad0a   ; la primera columna del trozo
	ld (0a7f8h),a		;ad0b   ; guarda en cual de las cuatro columnas del trozo va el decorado
	jr pinta_el_decorado_2		;ad0e   ; adelante, a 0xAD14: el primer trozo que se ve
pinta_el_decorado_1:
	xor a			;ad10   ; sigue el camino
	ld (0a82bh),a		;ad11   ; guarda el camino se ha acabado
pinta_el_decorado_2:
	ld hl,(0a801h)		;ad14   ; el primer trozo que se ve
	ld (0a803h),hl		;ad17   ; donde se va leyendo
	ld hl,0ea00h		;ad1a   ; el bufer de los puntos
	ld de,0e900h		;ad1d   ; el de los colores
	ld b,008h		;ad20   ; ocho trozos: uno mas de los siete que se ven
pinta_el_decorado_3:
	push bc			;ad22   ; guarda BC mientras llama a copia_trozo y copia_colores_de_trozo
	push de			;ad23   ; guarda DE mientras llama a copia_trozo y copia_colores_de_trozo
	push hl			;ad24   ; guarda HL mientras llama a copia_trozo y copia_colores_de_trozo
	ld c,002h		;ad25   ; dos, uno encima de otro
pinta_el_decorado_4:
	push bc			;ad27   ; guarda BC mientras llama a copia_trozo y copia_colores_de_trozo
	push de			;ad28   ; guarda DE mientras llama a copia_trozo
	push hl			;ad29   ; guarda HL: hace falta para otra cosa (el trozo que se esta pintando)
	ld hl,(0a803h)		;ad2a   ; el trozo que se esta pintando
	ld a,(hl)			;ad2d   ; lee el trozo que se esta pintando
	ld (0a835h),a		;ad2e   ; guarda el trozo del decorado que toca
	res 7,a		;ad31   ; el bit 7 es el ultimo de la pantalla
	inc hl			;ad33   ; HL al byte siguiente de el trozo que se esta pintando
	ld (0a803h),hl		;ad34   ; guarda el trozo que se esta pintando
	ld l,a			;ad37   ; el trozo que se esta pintando, a L
	ld h,000h		;ad38   ; H a cero, para multiplicar solo L
	add hl,hl			;ad3a   ; x 16: el trozo que se esta pintando
	add hl,hl			;ad3b   ; x 16: el trozo que se esta pintando
	add hl,hl			;ad3c   ; x 16: el trozo que se esta pintando
	add hl,hl			;ad3d   ; x 16: el trozo que se esta pintando
	ld d,h			;ad3e   ; H a cero, para multiplicar solo L, a D
	ld e,l			;ad3f   ; el trozo que se esta pintando, a E
	add hl,hl			;ad40   ; HL x 2, y quedan 2
	add hl,hl			;ad41   ; HL x 2, y quedan 1
	add hl,hl			;ad42   ; HL x 2, y ya esta
	add hl,de			;ad43   ; por 144: 128 de puntos y 16 de colores
	ld de,063d8h		;ad44   ; donde empiezan los trozos
	add hl,de			;ad47   ; HL + 50 de 32 por 32 puntos
	ex de,hl			;ad48   ; HL pasa a DE: donde empiezan los trozos
	pop hl			;ad49   ; HL otra vez: 32 lineas de cuatro bytes
	push de			;ad4a   ; guarda DE, que saldra en HL
	push hl			;ad4b   ; guarda HL mientras llama a copia_trozo
	call copia_trozo		;ad4c   ; 32 lineas de cuatro bytes
	pop hl			;ad4f   ; HL otra vez: 32 lineas mas abajo
	ld a,004h		;ad50   ; 32 lineas mas abajo
	add a,h			;ad52   ; 32 lineas mas abajo + H
	ld h,a			;ad53
	exx			;ad54   ; cambia al otro juego de registros: 128: cuatro filas de colores
	pop hl			;ad55   ; HL, con lo que habia en DE
	ld de,00080h		;ad56   ; 128: cuatro filas de colores
	add hl,de			;ad59   ; HL + 128: cuatro filas de colores
	pop de			;ad5a   ; DE otra vez: cuatro filas de cuatro
	push de			;ad5b   ; guarda DE mientras llama a copia_colores_de_trozo
	call copia_colores_de_trozo		;ad5c   ; cuatro filas de cuatro
	exx			;ad5f   ; vuelve a los de antes: los colores van detras de los puntos
	pop de			;ad60   ; DE otra vez: los colores van detras de los puntos
	ex de,hl			;ad61   ; HL pasa a DE, y al reves
	ld bc,00080h		;ad62   ; los colores van detras de los puntos
	add hl,bc			;ad65   ; HL + los colores van detras de los puntos
	ex de,hl			;ad66   ; HL pasa a DE: los colores van detras de los puntos
	pop bc			;ad67   ; BC otra vez: el trozo del decorado que toca
	dec c			;ad68
	jr nz,pinta_el_decorado_4		;ad69   ; no: atras, a 0xAD27: el trozo que se esta pintando
sigue_en_la_pantalla_siguiente:		; Si ese trozo era el ultimo de la suya
	ld a,(0a835h)		;ad6b   ; el trozo del decorado que toca
	bit 7,a		;ad6e   ; bit 7 del trozo del decorado que toca?
	call nz,pantalla_siguiente		;ad70   ; donde empiezan los trozos de la que viene detras
	pop hl			;ad73   ; HL otra vez: cuatro columnas a la derecha
	inc hl			;ad74   ; cuatro columnas a la derecha
	inc hl			;ad75   ; HL al byte siguiente, para la proxima
	inc hl			;ad76   ; HL al byte siguiente, para la proxima
	inc hl			;ad77   ; HL al byte siguiente, para la proxima
	pop de			;ad78   ; DE otra vez, como en 0xAD23
	inc de			;ad79   ; DE al byte siguiente, para la proxima
	inc de			;ad7a   ; DE al byte siguiente, para la proxima
	inc de			;ad7b   ; DE al byte siguiente, para la proxima
	inc de			;ad7c   ; DE al byte siguiente, para la proxima
	pop bc			;ad7d   ; BC otra vez: aqui se escribe un ret en la escena
	djnz pinta_el_decorado_3		;ad7e   ; repite desde 0xAD22, 8 vueltas: dos, uno encima de otro
avanza_el_decorado:		; Una columna por vuelta; cada cuatro, un trozo. En la escena de la posta se tapa con un ret
	ld a,(0a7f8h)		;ad80   ; aqui se escribe un ret en la escena de la posta
	inc a			;ad83   ; la columna siguiente
	and 003h		;ad84   ; de 0 a 3
	cp 003h		;ad86   ; la 3 es la ultima: toca cambiar de trozo
	ld (0a7f8h),a		;ad88   ; guarda en cual de las cuatro columnas del trozo va el decorado
	ret nz			;ad8b   ; todavia no
	ld hl,(0a801h)		;ad8c   ; el trozo siguiente
	inc hl			;ad8f   ; HL al byte siguiente de por que trozo de la pantalla va
	bit 7,(hl)		;ad90   ; el de abajo lleva el bit 7 si es el ultimo
	jr nz,avanza_el_decorado_1		;ad92   ; no: adelante, a 0xAD99: la pantalla siguiente
	inc hl			;ad94   ; HL al byte siguiente de por que trozo de la pantalla va
	ld (0a801h),hl		;ad95   ; guarda por que trozo de la pantalla va
	ret			;ad98   ; fin de avanza_el_decorado
avanza_el_decorado_1:
	ld hl,(0a7ffh)		;ad99   ; la pantalla siguiente
	inc hl			;ad9c   ; HL al byte siguiente de por que pantalla del decorado va
	ld (0a7ffh),hl		;ad9d   ; guarda por que pantalla del decorado va
	ld a,(hl)			;ada0   ; lee por que pantalla del decorado va
	ld l,a			;ada1   ; por que pantalla del decorado va, a L
	ld h,000h		;ada2   ; H a cero, para multiplicar solo L
	add hl,hl			;ada4   ; x 2: por que pantalla del decorado va
	ld e,l			;ada5   ; por que pantalla del decorado va, a E
	ld d,h			;ada6   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;ada7   ; HL x 2, y ya esta
	add hl,de			;ada8   ; HL + DE
	add hl,hl			;ada9   ; por 14: siete parejas
	add hl,de			;adaa   ; HL + DE
	ld de,0cff7h		;adab   ; donde empiezan las pantallas
	add hl,de			;adae   ; HL + 36
	ld (0a801h),hl		;adaf   ; guarda por que trozo de la pantalla va
	ret			;adb2   ; fin de avanza_el_decorado
pantalla_siguiente:		; Donde empiezan los trozos de la que viene detras
	ld hl,(0a7ffh)		;adb3   ; por que pantalla del decorado va
	inc hl			;adb6   ; HL al byte siguiente de por que pantalla del decorado va
	ld a,(hl)			;adb7   ; lee por que pantalla del decorado va
	ld l,a			;adb8   ; por que pantalla del decorado va, a L
	ld h,000h		;adb9   ; H a cero, para multiplicar solo L
	add hl,hl			;adbb   ; x 2: por que pantalla del decorado va
	ld e,l			;adbc   ; por que pantalla del decorado va, a E
	ld d,h			;adbd   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;adbe   ; HL x 2, y ya esta
	add hl,de			;adbf   ; HL + DE
	add hl,hl			;adc0   ; HL x 2, y ya esta
	add hl,de			;adc1   ; HL + DE
	ld de,0cff7h		;adc2   ; 36
	add hl,de			;adc5   ; HL + 36
	ld (0a803h),hl		;adc6   ; guarda el trozo que se esta pintando
	ret			;adc9   ; fin de pantalla_siguiente
corre_media_casilla:		; El bufer, cuatro puntos a la izquierda en los pasos impares. Nadie la llama
	ld a,(0a7f8h)		;adca   ; en cual de las cuatro columnas del trozo va el decorado
	bit 0,a		;adcd   ; bit 0 de en cual de las cuatro columnas del trozo va el?
	ret z			;adcf   ; sale de corre_media_casilla si es cero: en cual de las cuatro columnas del trozo va
	ld hl,0ea1fh		;add0
	ld c,040h		;add3
	ld de,00040h		;add5   ; 64: para sumarlo
corre_media_casilla_1:
	xor a			;add8   ; A a cero, y sin acarreo
	ld b,020h		;add9   ; 32 vueltas
corre_media_casilla_2:
	rld		;addb
	dec hl			;addd   ; HL, al byte de antes
	djnz corre_media_casilla_2		;adde   ; repite desde 0xADDB, 32 vueltas
	add hl,de			;ade0   ; HL + 64: para sumarlo
	dec c			;ade1
	jr nz,corre_media_casilla_1		;ade2   ; no: atras, a 0xADD8: 32 vueltas
	ret			;ade4   ; fin de corre_media_casilla
pinta_una_figura:		; La A en la columna C, de cuatro en cuatro puntos, y la linea B; mascara y puntos
	add a,a			;ade5   ; dos bytes por figura
	ld l,a			;ade6
	ld h,000h		;ade7
	ld de,0affah		;ade9   ; donde esta la lista
	add hl,de			;adec   ; HL + la direccion de cada una de las 48
	ld a,(hl)			;aded   ; lee el byte que toca
	inc hl			;adee   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;adef   ; H, de la direccion de cada una de las 48
	ld l,a			;adf0   ; la direccion de cada una de las 48, a L
	ld a,(hl)			;adf1   ; el alto
	ld (0a810h),a		;adf2   ; guarda el alto de la figura
	inc hl			;adf5   ; HL al byte siguiente: el ancho
	ld a,(hl)			;adf6   ; el ancho
	inc hl			;adf7   ; HL al byte siguiente, para la proxima
	ld (0a80fh),a		;adf8   ; guarda el ancho de la figura, en bytes
	ld (0a811h),hl		;adfb   ; donde empiezan los puntos
	ld a,c			;adfe
	and 001h		;adff   ; la columna va de cuatro en cuatro puntos
	ld (0a827h),a		;ae01   ; guarda si la columna es impar
	srl c		;ae04   ; en casillas
	and a			;ae06   ; impar: hay que correr la figura medio byte
	push af			;ae07   ; guarda A y banderas mientras llama a sitio_en_el_bufer
	call sitio_en_el_bufer		;ae08   ; donde cae
	ld a,(0a810h)		;ae0b   ; el alto de la figura
	ld b,a			;ae0e   ; el alto de la figura, a B
	ld a,(0a80fh)		;ae0f   ; el ancho de la figura, en bytes
	ld c,a			;ae12   ; el ancho de la figura, en bytes, a C
	pop af			;ae13   ; A y banderas otra vez: justa en la casilla: sin mover
	jp z,pinta_sin_mover		;ae14   ; justa en la casilla: sin mover
pinta_una_figura_1:
	push bc			;ae17   ; guarda BC: el bucle lo gasta
	push hl			;ae18   ; guarda HL: el bucle lo gasta
	push hl			;ae19   ; guarda HL: el bucle lo gasta
	push hl			;ae1a   ; guarda HL: el bucle lo gasta
	ld a,c			;ae1b   ; el ancho de la figura, en bytes, a A
	ld b,000h		;ae1c   ; 0 vueltas
	ld hl,(0a811h)		;ae1e   ; por donde va la figura
	ld de,0a813h		;ae21   ; copia la linea a un sitio aparte
	ldir		;ae24   ; copia por donde va la figura en: una linea de la figura
	ex de,hl			;ae26   ; HL pasa a DE: por donde va la figura
	ld (hl),0ffh		;ae27   ; la mascara lleva detras un 0xFF: deja lo que hay
	ex de,hl			;ae29   ; HL pasa a DE: la mascara lleva detras
	inc de			;ae2a   ; DE al byte siguiente, para la proxima
	ld c,a			;ae2b   ; el ancho de la figura, en bytes, a C
	ldir		;ae2c   ; copia BC bytes de HL a DE
	ex de,hl			;ae2e   ; HL pasa a DE, y al reves
	ld (hl),000h		;ae2f   ; y los puntos, un 0: no pintan nada
	ex de,hl			;ae31   ; HL pasa a DE: y los puntos, un 0: no pintan nada
	ld (0a811h),hl		;ae32   ; guarda por donde va la figura
	ld c,a			;ae35   ; el ancho de la figura, en bytes, a C
	inc c			;ae36   ; el ancho de la figura, en bytes + 1
	push bc			;ae37   ; guarda BC: hace falta para otra cosa (lo que entra por la izquierda)
	ld a,0ffh		;ae38   ; lo que entra por la izquierda de la mascara: transparente
	ld hl,0a813h		;ae3a   ; una linea de la figura, corrida cuatro puntos
pinta_una_figura_2:
	rrd		;ae3d   ; medio byte a la derecha
	inc hl			;ae3f   ; HL al byte siguiente de una linea de la figura
	dec c			;ae40   ; el ancho de la figura, en bytes - 1
	jp nz,pinta_una_figura_2		;ae41   ; no: atras, a 0xAE3D: medio byte a la derecha
	pop bc			;ae44   ; BC otra vez: lo que entra por la izquierda de los puntos
	xor a			;ae45   ; lo que entra por la izquierda de los puntos: nada
pinta_una_figura_3:
	rrd		;ae46   ; medio byte a la derecha
	inc hl			;ae48   ; HL al byte siguiente de una linea de la figura
	dec c			;ae49
	jp nz,pinta_una_figura_3		;ae4a   ; no: atras, a 0xAE46: medio byte a la derecha
	pop hl			;ae4d   ; HL otra vez: una linea de la figura
	ld de,0a813h		;ae4e   ; una linea de la figura, corrida cuatro puntos
	ld a,(0a80fh)		;ae51   ; el ancho de la figura, en bytes
	inc a			;ae54   ; un byte mas ancho que la figura
	ld b,a			;ae55   ; el ancho de la figura, en bytes, a B
	ld c,a			;ae56   ; el ancho de la figura, en bytes, a C
pinta_una_figura_4:
	ld a,(de)			;ae57   ; la mascara: deja el fondo donde la figura es transparente
	and (hl)			;ae58   ; el ancho de la figura, en bytes, solo lo comun con .
	ld (hl),a			;ae59   ; lo guarda donde apunta HL: la mascara
	inc hl			;ae5a   ; HL al byte siguiente, para la proxima
	inc de			;ae5b   ; DE al byte siguiente de una linea de la figura
	djnz pinta_una_figura_4		;ae5c   ; repite desde 0xAE57, B vueltas: la mascara
	pop hl			;ae5e   ; HL otra vez: y encima, los puntos
	ld b,c			;ae5f   ; el ancho de la figura, en bytes, a B
pinta_una_figura_5:
	ld a,(de)			;ae60   ; y encima, los puntos
	or (hl)			;ae61   ; el ancho de la figura, en bytes, junto con .
	ld (hl),a			;ae62   ; lo guarda donde apunta HL: y encima, los puntos
	inc hl			;ae63   ; HL al byte siguiente, para la proxima
	inc de			;ae64   ; DE al byte siguiente de una linea de la figura
	djnz pinta_una_figura_5		;ae65   ; repite desde 0xAE60, B vueltas: y encima, los puntos
	pop hl			;ae67   ; HL otra vez: 32 bytes por linea del bufer
	ld de,00020h		;ae68   ; 32 bytes por linea del bufer
	add hl,de			;ae6b   ; HL + 32 bytes por linea del bufer
	pop bc			;ae6c   ; BC otra vez, como en 0xAE17
	djnz pinta_una_figura_1		;ae6d   ; repite desde 0xAE17, B vueltas
	ret			;ae6f   ; fin de pinta_una_figura
pinta_sin_mover:		; La figura cae justa en su casilla
	push bc			;ae70   ; guarda BC: el bucle lo gasta
	push hl			;ae71   ; guarda HL: el bucle lo gasta
	push hl			;ae72   ; guarda HL: el bucle lo gasta
	ld b,c			;ae73   ; el ancho de la figura, en bytes, a B
	ld de,(0a811h)		;ae74   ; por donde va la figura
pinta_sin_mover_1:
	ld a,(de)			;ae78   ; la mascara: deja el fondo donde la figura es transparente
	and (hl)			;ae79
	ld (hl),a			;ae7a   ; lo guarda donde apunta HL: la mascara
	inc hl			;ae7b   ; HL al byte siguiente, para la proxima
	inc de			;ae7c   ; DE al byte siguiente de por donde va la figura
	djnz pinta_sin_mover_1		;ae7d   ; repite desde 0xAE78, B vueltas: la mascara
	ld b,c			;ae7f   ; el ancho de la figura, en bytes, a B
	pop hl			;ae80   ; HL otra vez: y encima, los puntos
pinta_sin_mover_2:
	ld a,(de)			;ae81   ; y encima, los puntos
	or (hl)			;ae82
	ld (hl),a			;ae83   ; lo guarda donde apunta HL: y encima, los puntos
	inc hl			;ae84   ; HL al byte siguiente, para la proxima
	inc de			;ae85   ; DE al byte siguiente de por donde va la figura
	djnz pinta_sin_mover_2		;ae86   ; repite desde 0xAE81, B vueltas: y encima, los puntos
	ld (0a811h),de		;ae88   ; guarda por donde va la figura
	pop hl			;ae8c   ; HL otra vez: la linea de abajo del bufer
	ld de,00020h		;ae8d   ; la linea de abajo del bufer
	add hl,de			;ae90   ; HL + la linea de abajo del bufer
	pop bc			;ae91   ; BC otra vez, como en 0xAE70
	djnz pinta_sin_mover		;ae92   ; repite desde 0xAE70, B vueltas: por donde va la figura
	ret			;ae94   ; fin de pinta_sin_mover
sitio_en_el_bufer:		; HL, la linea B y la columna C
	ld l,b			;ae95   ; la linea
	ld h,000h		;ae96   ; H a cero, para multiplicar solo L
	add hl,hl			;ae98   ; x 32: la linea
	add hl,hl			;ae99   ; x 32: la linea
	add hl,hl			;ae9a   ; x 32: la linea
	add hl,hl			;ae9b   ; x 32: la linea
	add hl,hl			;ae9c   ; por 32: lo que ocupa cada linea
	ld b,000h		;ae9d   ; B a cero: solo cuenta C
	add hl,bc			;ae9f   ; y la columna
	ld bc,0ea00h		;aea0   ; donde empieza el bufer
	add hl,bc			;aea3   ; HL + el bufer de los puntos
	ld a,(0a7f8h)		;aea4   ; lo mismo que lleva corrido el decorado, para que la figura no tiemble con el
	ld c,a			;aea7   ; en cual de las cuatro columnas del trozo va el, a C
	ld b,000h		;aea8   ; B a cero: solo cuenta C
	add hl,bc			;aeaa   ; el bufer de los puntos + BC
	ret			;aeab   ; fin de sitio_en_el_bufer
borra_el_camino:		; Las 72 lineas de debajo del decorado, a cero y con la pila
	di			;aeac   ; con la pila cambiada, una interrupcion escribiria en el bufer
	ld (0a7f9h),sp		;aead   ; la pila de verdad
	ld hl,00000h		;aeb1   ; dos bytes a cero cada vez
	ld bc,00480h		;aeb4   ; 1.152 veces: 2.304 bytes
	ld sp,0fb00h		;aeb7   ; el final del bufer: se borra hacia atras
borra_el_camino_1:
	push hl			;aeba   ; guarda HL: se saca mas adelante, en otra parte
	dec bc			;aebb   ; BC, una vuelta menos
	ld a,b			;aebc   ; queda algo en BC?
	or c			;aebd   ; cero si los dos bytes de BC lo son
	jr nz,borra_el_camino_1		;aebe   ; no: atras, a 0xAEBA
	ld sp,(0a7f9h)		;aec0   ; la pila, mientras se usa para borrar
	ei			;aec4   ; en la escena de la posta es un nop
	ret			;aec5   ; fin de borra_el_camino
mueve_el_suelo:		; La tira de abajo, una baldosa de 16 puntos por vuelta, y a la pantalla
	ld hl,(0a7fdh)		;aec6   ; la primera baldosa que se ve
	ld (0a803h),hl		;aec9   ; guarda el trozo que se esta pintando
	ld de,0d47bh		;aecc   ; los colores de la tira
	ld hl,0d27bh		;aecf   ; sus puntos
	ld b,010h		;aed2   ; dieciseis baldosas
mueve_el_suelo_1:
	push bc			;aed4   ; guarda BC mientras llama a copia_baldosa y copia_colores_de_baldosa
	push de			;aed5   ; guarda DE mientras llama a copia_baldosa
	push hl			;aed6   ; guarda HL: hace falta para otra cosa (el trozo que se esta pintando)
	ld hl,(0a803h)		;aed7   ; el trozo que se esta pintando
	ld a,(hl)			;aeda   ; lee el trozo que se esta pintando
	ld (0a836h),a		;aedb   ; guarda la baldosa que toca
	res 7,a		;aede   ; el bit 7 es la ultima de la tira
	inc hl			;aee0   ; HL al byte siguiente de el trozo que se esta pintando
	ld (0a803h),hl		;aee1   ; guarda el trozo que se esta pintando
	ld l,a			;aee4   ; el trozo que se esta pintando, a L
	ld h,000h		;aee5   ; H a cero, para multiplicar solo L
	add hl,hl			;aee7   ; x 4: el trozo que se esta pintando
	add hl,hl			;aee8   ; x 4: el trozo que se esta pintando
	ld d,h			;aee9   ; H a cero, para multiplicar solo L, a D
	ld e,l			;aeea   ; el trozo que se esta pintando, a E
	add hl,hl			;aeeb   ; por 36: 32 de puntos y 4 de colores
	add hl,hl			;aeec   ; x 8: por 36: 32 de puntos y 4 de colores
	add hl,hl			;aeed   ; x 8: por 36: 32 de puntos y 4 de colores
	add hl,de			;aeee   ; HL + DE
	ld de,08000h		;aeef   ; 32 de 16 por 16 puntos
	add hl,de			;aef2   ; HL + 32 de 16 por 16 puntos
	ex de,hl			;aef3   ; donde empiezan las baldosas
	pop hl			;aef4   ; HL otra vez: 16 lineas de dos bytes
	push de			;aef5   ; guarda DE, que saldra en HL
	push hl			;aef6   ; guarda HL mientras llama a copia_baldosa
	call copia_baldosa		;aef7   ; 16 lineas de dos bytes
	pop hl			;aefa   ; HL otra vez: dos columnas a la derecha
	inc hl			;aefb   ; dos columnas a la derecha
	inc hl			;aefc   ; HL al byte siguiente, para la proxima
	exx			;aefd   ; cambia al otro juego de registros: 32: la fila de colores de abajo
	pop hl			;aefe   ; HL, con lo que habia en DE
	ld de,00020h		;aeff   ; 32: la fila de colores de abajo
	add hl,de			;af02   ; HL + 32: la fila de colores de abajo
	pop de			;af03   ; DE otra vez: dos filas de dos
	push de			;af04   ; guarda DE mientras llama a copia_colores_de_baldosa y tira_siguiente
	call copia_colores_de_baldosa		;af05   ; dos filas de dos
	exx			;af08   ; vuelve a los de antes: la baldosa que toca
	ld a,(0a836h)		;af09   ; la baldosa que toca
	bit 7,a		;af0c   ; bit 7 de la baldosa que toca?
	call nz,tira_siguiente		;af0e   ; donde empiezan las baldosas de la que viene detras
	pop de			;af11   ; DE otra vez, como en 0xAF04
	inc de			;af12   ; DE al byte siguiente, para la proxima
	inc de			;af13   ; DE al byte siguiente, para la proxima
	pop bc			;af14   ; BC otra vez: la baldosa siguiente
	djnz mueve_el_suelo_1		;af15   ; repite desde 0xAED4, 16 vueltas: el trozo que se esta pintando
	ld hl,(0a7fdh)		;af17   ; la baldosa siguiente: 16 puntos por vuelta, el doble que el decorado
L_AF1A:
	inc hl			;af1a   ; en la escena de la posta es un nop, y el suelo se para
	ld (0a7fdh),hl		;af1b   ; guarda por que baldosa de la tira va
	bit 7,(hl)		;af1e   ; era la ultima?
	jr z,saca_el_suelo		;af20   ; no: los puntos y los colores de la tira
	ld hl,(0a7fbh)		;af22   ; la tira siguiente
	inc hl			;af25   ; HL al byte siguiente de por que tira del suelo va
	ld (0a7fbh),hl		;af26   ; guarda por que tira del suelo va
	ld a,(hl)			;af29   ; lee por que tira del suelo va
	ld l,a			;af2a   ; por que tira del suelo va, a L
	ld h,000h		;af2b   ; H a cero, para multiplicar solo L
	add hl,hl			;af2d   ; x 2: por que tira del suelo va
	ld e,l			;af2e   ; por que tira del suelo va, a E
	ld d,h			;af2f   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;af30   ; HL x 2, y ya esta
	add hl,de			;af31   ; HL + DE
	add hl,hl			;af32   ; HL x 2, y ya esta
	add hl,de			;af33   ; HL + DE
	add hl,hl			;af34   ; por 28 baldosas
	ld de,0d1efh		;af35   ; cinco de 28 baldosas
	add hl,de			;af38   ; HL + cinco de 28 baldosas
	ld (0a7fdh),hl		;af39   ; guarda por que baldosa de la tira va
saca_el_suelo:		; Los puntos y los colores de la tira
	di			;af3c   ; sin interrupciones mientras escribe en la VRAM
	ld de,0d27bh		;af3d   ; 16 lineas de 32 bytes y dos filas de colores
	ld hl,010b0h		;af40   ; la VRAM: linea 176, tercera columna
	ld b,01ch		;af43   ; 28 columnas
saca_el_suelo_1:
	push bc			;af45   ; guarda BC mientras llama a apunta_a_la_vram
	push de			;af46   ; guarda DE mientras llama a apunta_a_la_vram
	push hl			;af47   ; guarda HL mientras llama a apunta_a_la_vram
	call apunta_a_la_vram		;af48   ; para escribir en HL
	ld c,010h		;af4b   ; dieciseis lineas
	ex de,hl			;af4d   ; HL pasa a DE: dieciseis lineas
saca_el_suelo_2:
	push bc			;af4e   ; guarda BC: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;af4f   ; lee el byte que toca: a la VRAM
	out (098h),a		;af50   ; a la VRAM
	ld de,00020h		;af52   ; 32: para sumarlo
	add hl,de			;af55   ; HL + 32: para sumarlo
	pop bc			;af56   ; BC otra vez, como en 0xAF4E
	dec c			;af57
	jr nz,saca_el_suelo_2		;af58   ; no: atras, a 0xAF4E: a la VRAM
	pop hl			;af5a   ; HL otra vez, como en 0xAF47
	ld de,00040h		;af5b   ; 64: para sumarlo
	add hl,de			;af5e   ; HL + 64: para sumarlo
	pop de			;af5f   ; DE otra vez: los colores de la tira
	inc de			;af60   ; DE al byte siguiente, para la proxima
	pop bc			;af61   ; los colores de la tira
	djnz saca_el_suelo_1		;af62   ; repite desde 0xAF45, 28 vueltas: para escribir en HL
	ld de,0d47bh		;af64
	ld hl,030b0h		;af67   ; sus colores en la VRAM
	ld b,01ch		;af6a   ; 28 vueltas
saca_el_suelo_3:
	push bc			;af6c   ; guarda BC mientras llama a apunta_a_la_vram y color_al_msx
	push de			;af6d   ; guarda DE mientras llama a apunta_a_la_vram y color_al_msx
	push hl			;af6e   ; guarda HL mientras llama a apunta_a_la_vram y color_al_msx
	call apunta_a_la_vram		;af6f   ; para escribir en HL
	ld c,002h		;af72   ; dos filas
	ex de,hl			;af74   ; HL pasa a DE: dos filas
saca_el_suelo_4:
	push bc			;af75   ; guarda BC mientras llama a color_al_msx
	ld a,(hl)			;af76   ; lee el byte que toca: del color del Spectrum al del MSX
	call color_al_msx		;af77   ; del color del Spectrum al del MSX
	ld b,008h		;af7a   ; el mismo en las ocho lineas
saca_el_suelo_5:
	out (098h),a		;af7c   ; a la VRAM
	ex (sp),hl			;af7e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;af7f   ; tiempo muerto: el VDP no va mas deprisa
	djnz saca_el_suelo_5		;af80   ; repite desde 0xAF7C, 8 vueltas: a la VRAM
	ld bc,00020h		;af82   ; 32: para sumarlo
	add hl,bc			;af85   ; HL + 32: para sumarlo
	pop bc			;af86   ; BC otra vez, como en 0xAF75
	dec c			;af87
	jr nz,saca_el_suelo_4		;af88   ; no: atras, a 0xAF75: del color del Spectrum al del MSX
	pop hl			;af8a   ; HL otra vez, como en 0xAF6E
	ld de,00040h		;af8b   ; 64: para sumarlo
	add hl,de			;af8e   ; HL + 64: para sumarlo
	pop de			;af8f   ; DE otra vez, como en 0xAF6D
	inc de			;af90   ; DE al byte siguiente, para la proxima
	pop bc			;af91   ; BC otra vez, como en 0xAF6C
	djnz saca_el_suelo_3		;af92   ; repite desde 0xAF6C, 28 vueltas: para escribir en HL
	ei			;af94   ; vuelven las interrupciones, y con ellas la musica
	ret			;af95   ; fin de saca_el_suelo
tira_siguiente:		; Donde empiezan las baldosas de la que viene detras
	push hl			;af96   ; guarda HL: hace falta para otra cosa (por que tira del suelo va)
	ld hl,(0a7fbh)		;af97   ; por que tira del suelo va
	inc hl			;af9a   ; HL al byte siguiente de por que tira del suelo va
	ld a,(hl)			;af9b   ; lee por que tira del suelo va
	ld l,a			;af9c   ; por que tira del suelo va, a L
	ld h,000h		;af9d   ; H a cero, para multiplicar solo L
	add hl,hl			;af9f   ; x 2: por que tira del suelo va
	ld e,l			;afa0   ; por que tira del suelo va, a E
	ld d,h			;afa1   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;afa2   ; HL x 2, y ya esta
	add hl,de			;afa3   ; HL + DE
	add hl,hl			;afa4   ; HL x 2, y ya esta
	add hl,de			;afa5   ; HL + DE
	add hl,hl			;afa6   ; HL x 2, y ya esta
	ld de,0d1efh		;afa7   ; cinco de 28 baldosas
	add hl,de			;afaa   ; HL + cinco de 28 baldosas
	ld (0a803h),hl		;afab   ; guarda el trozo que se esta pintando
	pop hl			;afae   ; HL otra vez, como en 0xAF96
	ret			;afaf   ; fin de tira_siguiente
copia_baldosa:		; 16 lineas de dos bytes
	ex de,hl			;afb0   ; HL pasa a DE, y al reves
	ld a,010h		;afb1
copia_baldosa_1:
	ldi		;afb3   ; copia un byte
	ldi		;afb5   ; copia un byte
	ex de,hl			;afb7   ; HL pasa a DE, y al reves
	ld bc,0001eh		;afb8   ; 30: para sumarlo
	add hl,bc			;afbb   ; HL + 30: para sumarlo
	ex de,hl			;afbc   ; HL pasa a DE, y al reves
	dec a			;afbd
	jr nz,copia_baldosa_1		;afbe   ; no: atras, a 0xAFB3
	ret			;afc0   ; fin de copia_baldosa
copia_colores_de_baldosa:		; Dos filas de dos
	ld a,002h		;afc1
copia_colores_de_baldosa_1:
	ldi		;afc3   ; copia un byte
	ldi		;afc5   ; copia un byte
	ex de,hl			;afc7   ; HL pasa a DE, y al reves
	ld bc,0001eh		;afc8   ; 30: para sumarlo
	add hl,bc			;afcb   ; HL + 30: para sumarlo
	ex de,hl			;afcc   ; HL pasa a DE, y al reves
	dec a			;afcd
	jr nz,copia_colores_de_baldosa_1		;afce   ; no: atras, a 0xAFC3
	ret			;afd0   ; fin de copia_colores_de_baldosa
copia_trozo:		; 32 lineas de cuatro bytes
	ex de,hl			;afd1   ; HL pasa a DE, y al reves
	ld a,020h		;afd2
copia_trozo_1:
	ldi		;afd4   ; copia un byte
	ldi		;afd6   ; copia un byte
	ldi		;afd8   ; copia un byte
	ldi		;afda   ; copia un byte
	ex de,hl			;afdc   ; HL pasa a DE, y al reves
	ld bc,0001ch		;afdd   ; 28: para sumarlo
	add hl,bc			;afe0   ; HL + 28: para sumarlo
	ex de,hl			;afe1   ; HL pasa a DE, y al reves
	dec a			;afe2
	jr nz,copia_trozo_1		;afe3   ; no: atras, a 0xAFD4
	ret			;afe5   ; fin de copia_trozo
copia_colores_de_trozo:		; Cuatro filas de cuatro
	ld a,004h		;afe6
copia_colores_de_trozo_1:
	ldi		;afe8   ; copia un byte
	ldi		;afea   ; copia un byte
	ldi		;afec   ; copia un byte
	ldi		;afee   ; copia un byte
	ex de,hl			;aff0   ; HL pasa a DE, y al reves
	ld bc,0001ch		;aff1   ; 28: para sumarlo
	add hl,bc			;aff4   ; HL + 28: para sumarlo
	ex de,hl			;aff5   ; HL pasa a DE, y al reves
	dec a			;aff6
	jr nz,copia_colores_de_trozo_1		;aff7   ; no: atras, a 0xAFE8
	ret			;aff9   ; fin de copia_colores_de_trozo

; ----------------------------------------------------------------------
; DATOS donde_estan_las_figuras: La direccion de cada una de las 48
;   0xaffa..0xb05a  (96 bytes)
DATA_donde_estan_las_figuras:
	defb 080h,084h,012h,085h,0a4h,085h,036h,086h,0c8h,086h,05ah,087h,0ech,087h,02eh,089h	; affa  ......6...Z.....
	defb 070h,08ah,0b2h,08bh,034h,08ch,0f6h,08ch,0b8h,08dh,03ah,08eh,0bch,08eh,06eh,08fh	; b00a  p...4.....:...n.
	defb 040h,092h,0d2h,092h,064h,093h,0f6h,093h,088h,095h,01ah,097h,0ach,098h,02eh,099h	; b01a  @...d...........
	defb 0a2h,099h,052h,09ah,002h,09bh,0b2h,09bh,062h,09ch,012h,09dh,0c2h,09dh,072h,09eh	; b02a  ..R.....b.....r.
	defb 022h,09fh,0d2h,09fh,082h,0a0h,032h,0a1h,094h,0a1h,0f6h,0a1h,090h,0a2h,006h,0a3h	; b03a  ".....2.........
	defb 07ch,0a3h,0f2h,0a3h,068h,0a4h,0deh,0a4h,062h,0a5h,024h,0a6h,0d4h,0a6h,054h,0a5h	; b04a  |...h...b.$...T.

; ======================================================================
; CODIGO 0xb05a..0xb3c5  (875 bytes)
; ======================================================================


pinta_colores:		; Un rectangulo de la pantalla de un solo color
	call color_al_msx		;b05a   ; del color del Spectrum al del MSX
	di			;b05d   ; sin interrupciones mientras: para escribir en HL
pinta_colores_1:
	push bc			;b05e   ; guarda BC mientras llama a apunta_a_la_vram y linea_de_abajo
	push hl			;b05f   ; guarda HL mientras llama a apunta_a_la_vram y linea_de_abajo
pinta_colores_2:
	push bc			;b060   ; guarda BC mientras llama a apunta_a_la_vram y linea_de_abajo
	push hl			;b061   ; guarda HL mientras llama a apunta_a_la_vram
	call apunta_a_la_vram		;b062   ; para escribir en HL
	ld b,008h		;b065   ; 8 vueltas
pinta_colores_3:
	out (098h),a		;b067   ; a la VRAM
	ex (sp),hl			;b069   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;b06a   ; tiempo muerto: el VDP no va mas deprisa
	djnz pinta_colores_3		;b06b   ; repite desde 0xB067, 8 vueltas: a la VRAM
	pop hl			;b06d   ; HL otra vez: 8 vueltas
	ld b,008h		;b06e   ; 8 vueltas
pinta_colores_4:
	call linea_de_abajo		;b070   ; cada 64 lineas salta al tercio siguiente
	djnz pinta_colores_4		;b073   ; repite desde 0xB070, 8 vueltas: cada 64 lineas salta al tercio siguiente
	pop bc			;b075   ; BC otra vez, como en 0xB060
	djnz pinta_colores_2		;b076   ; repite desde 0xB060, B vueltas: para escribir en HL
	pop hl			;b078   ; HL otra vez, como en 0xB05F
	ld bc,00040h		;b079   ; 64: para sumarlo
	add hl,bc			;b07c   ; HL + 64: para sumarlo
	pop bc			;b07d   ; BC otra vez, como en 0xB05E
	dec c			;b07e
	jr nz,pinta_colores_1		;b07f   ; no: atras, a 0xB05E: para escribir en HL
	ei			;b081   ; vuelven las interrupciones, y con ellas la musica
	ret			;b082   ; fin de pinta_colores
pinta_el_marco:		; El marcador, las columnas de los lados y sus colores
	call pantalla_en_negro		;b083   ; los colores a negro, para que no se vea pintar
	di			;b086   ; sin interrupciones mientras: los colores del marcador
	ld de,0db40h		;b087   ; los colores del marcador
	ld hl,02000h		;b08a   ; la VRAM de los colores
	ld b,020h		;b08d   ; 32 columnas
pinta_el_marco_1:
	push bc			;b08f   ; guarda BC mientras llama a apunta_a_la_vram y color_al_msx
	push de			;b090   ; guarda DE mientras llama a apunta_a_la_vram y color_al_msx
	push hl			;b091   ; guarda HL mientras llama a apunta_a_la_vram y color_al_msx
	call apunta_a_la_vram		;b092   ; para escribir en HL
	ex de,hl			;b095   ; HL pasa a DE: para escribir en HL
	ld c,003h		;b096   ; tres filas
pinta_el_marco_2:
	push bc			;b098   ; guarda BC mientras llama a color_al_msx
	ld a,(hl)			;b099   ; lee el byte que toca: del color del Spectrum al del MSX
	call color_al_msx		;b09a   ; del color del Spectrum al del MSX
	ld b,008h		;b09d   ; 8 vueltas
pinta_el_marco_3:
	out (098h),a		;b09f   ; a la VRAM
	ex (sp),hl			;b0a1   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;b0a2   ; tiempo muerto: el VDP no va mas deprisa
	djnz pinta_el_marco_3		;b0a3   ; repite desde 0xB09F, 8 vueltas: a la VRAM
	ld bc,00020h		;b0a5   ; 32: para sumarlo
	add hl,bc			;b0a8   ; HL + 32: para sumarlo
	pop bc			;b0a9   ; BC otra vez, como en 0xB098
	dec c			;b0aa
	jr nz,pinta_el_marco_2		;b0ab   ; no: atras, a 0xB098: del color del Spectrum al del MSX
	pop hl			;b0ad   ; HL otra vez, como en 0xB091
	ld de,00040h		;b0ae   ; 64: para sumarlo
	add hl,de			;b0b1   ; HL + 64: para sumarlo
	pop de			;b0b2   ; DE otra vez: las columnas de los lados: 21 filas
	inc de			;b0b3   ; DE al byte siguiente, para la proxima
	pop bc			;b0b4   ; BC otra vez: las columnas de los lados: 21 filas
	djnz pinta_el_marco_1		;b0b5   ; repite desde 0xB08F, 32 vueltas: para escribir en HL
	ei			;b0b7   ; las columnas de los lados: 21 filas
	ld b,015h		;b0b8
	ld c,001h		;b0ba
	ld a,070h		;b0bc   ; 0x70, amarillo oscuro y negro
	ld hl,02018h		;b0be
	push bc			;b0c1   ; guarda BC mientras llama a pinta_colores
	push af			;b0c2   ; guarda A y banderas mientras llama a pinta_colores
	call pinta_colores		;b0c3   ; un rectangulo de la pantalla de un solo color
	pop af			;b0c6   ; A y banderas otra vez: un rectangulo de la pantalla de un solo
	pop bc			;b0c7   ; BC otra vez: un rectangulo de la pantalla de un solo
	ld hl,02798h		;b0c8
	push bc			;b0cb   ; guarda BC mientras llama a pinta_colores
	call pinta_colores		;b0cc   ; un rectangulo de la pantalla de un solo color
	pop bc			;b0cf   ; BC otra vez: 0x30, el centro de las columnas, mas oscuro
	ld a,030h		;b0d0   ; 0x30, el centro de las columnas, mas oscuro
	ld hl,02058h		;b0d2
	push bc			;b0d5   ; guarda BC mientras llama a pinta_colores
	push af			;b0d6   ; guarda A y banderas mientras llama a pinta_colores
	call pinta_colores		;b0d7   ; un rectangulo de la pantalla de un solo color
	pop af			;b0da   ; A y banderas otra vez: un rectangulo de la pantalla de un solo
	pop bc			;b0db   ; BC otra vez: un rectangulo de la pantalla de un solo
	ld hl,027d8h		;b0dc
	call pinta_colores		;b0df   ; un rectangulo de la pantalla de un solo color
	ld b,018h		;b0e2
	ld c,00eh		;b0e4
	ld de,0d6f0h		;b0e6   ; la mitad izquierda del marcador
	ld hl,00000h		;b0e9
	push bc			;b0ec   ; guarda BC mientras llama a pinta_un_dibujo
	call pinta_un_dibujo		;b0ed   ; B lineas por C columnas, desde DE
	ld b,018h		;b0f0
	ld c,004h		;b0f2   ; el coche pequenio de en medio
	ld de,0d840h		;b0f4   ; 24 lineas por 4 columnas
	ld hl,00380h		;b0f7
	call pinta_un_dibujo		;b0fa   ; B lineas por C columnas, desde DE
	pop bc			;b0fd   ; BC otra vez: la mitad derecha
	ld de,0d8a0h		;b0fe   ; la mitad derecha
	ld hl,00480h		;b101
	call pinta_un_dibujo		;b104   ; B lineas por C columnas, desde DE
	ld b,0a8h		;b107   ; la columna de la izquierda: 168 lineas
	ld c,002h		;b109
	push bc			;b10b   ; guarda BC mientras llama a pinta_un_dibujo
	ld de,0d9f0h		;b10c   ; 168 lineas por 2 columnas
	push de			;b10f   ; guarda DE mientras llama a pinta_un_dibujo
	ld hl,00018h		;b110
	call pinta_un_dibujo		;b113   ; B lineas por C columnas, desde DE
	pop de			;b116   ; DE otra vez: la de la derecha es el mismo dibujo
	pop bc			;b117   ; BC otra vez: la de la derecha es el mismo dibujo
	ld hl,00798h		;b118   ; la de la derecha es el mismo dibujo
	call pinta_un_dibujo		;b11b   ; B lineas por C columnas, desde DE
	ld b,002h		;b11e
	ld c,01ch		;b120
	ld a,078h		;b122   ; la sierra: blanco sobre negro
	ld hl,02098h		;b124
	call pinta_colores		;b127   ; un rectangulo de la pantalla de un solo color
	ld b,009h		;b12a
	ld c,01ch		;b12c
	ld a,070h		;b12e   ; el camino: negro sobre amarillo
	ld hl,028a8h		;b130
	call pinta_colores		;b133   ; un rectangulo de la pantalla de un solo color
	ld b,002h		;b136
	ld c,01ch		;b138
	ld a,066h		;b13a   ; el suelo
	ld hl,030b0h		;b13c
	jp pinta_colores		;b13f   ; un rectangulo de la pantalla de un solo color
jugadores_y_coche:		; Lo que hace cada hombre, y luego se pinta todo el grupo
	ld ix,0a83dh		;b142   ; el jugador 1
	ld a,(ix+000h)		;b146   ; a que se dedica
	and a			;b149   ; esta en juego?
	jr z,jugadores_y_coche_3		;b14a   ; si: adelante, a 0xB175: el jugador 2, lo mismo
	ld a,(ix+005h)		;b14c   ; que esta haciendo?
	cp 0ffh		;b14f   ; 0xFF: nada, y puede hacer caso al mando
	jr z,jugadores_y_coche_1		;b151   ; si: adelante, a 0xB158: la C
	call hace_lo_que_estaba_haciendo		;b153   ; acaba lo que tenia entre manos
	jr jugadores_y_coche_3		;b156   ; adelante, a 0xB175: el jugador 2, lo mismo
jugadores_y_coche_1:
	call cambio_de_puesto		;b158   ; la C?
	ld a,(ix+005h)		;b15b   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 0ffh		;b15e   ; es 0xFF? (lo que hace)
	jr nz,jugadores_y_coche_3		;b160   ; no: adelante, a 0xB175: el jugador 2, lo mismo
	ld a,(ix+000h)		;b162   ; el cambio acaba de empezar: esta vuelta ya no mira el mando
	cp 005h		;b165   ; 5, el cochero
	jr nz,jugadores_y_coche_2		;b167   ; no: adelante, a 0xB16E: 6, el pistolero
	call cochero_1		;b169   ; lee el mando del jugador 1 y lleva el coche
	jr jugadores_y_coche_3		;b16c   ; adelante, a 0xB175: el jugador 2, lo mismo
jugadores_y_coche_2:
	cp 006h		;b16e   ; 6, el pistolero
	jr nz,jugadores_y_coche_3		;b170   ; no: adelante, a 0xB175: el jugador 2, lo mismo
	call pistolero_1		;b172   ; lee el mando del jugador 1 y apunta
jugadores_y_coche_3:
	ld ix,0a846h		;b175   ; el jugador 2, lo mismo
	ld a,(ix+000h)		;b179   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b17c   ; es cero? (su oficio)
	jr z,pinta_el_coche		;b17d   ; si: el coche, los caballos y las dos ruedas, con el bote si lo hay
	ld a,(ix+005h)		;b17f   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 0ffh		;b182   ; es 0xFF? (lo que hace)
	jr z,jugadores_y_coche_4		;b184   ; si: adelante, a 0xB18B: con la C
	call hace_lo_que_estaba_haciendo		;b186   ; girar, cambiar de puesto, caer o salir del coche
	jr pinta_el_coche		;b189   ; el coche, los caballos y las dos ruedas, con el bote si lo hay
jugadores_y_coche_4:
	call cambio_de_puesto		;b18b   ; con la C, el que se ha quedado solo pasa de las riendas al rifle, o al reves
	ld a,(ix+005h)		;b18e   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 0ffh		;b191   ; es 0xFF? (lo que hace)
	jr nz,pinta_el_coche		;b193   ; no: el coche, los caballos y las dos ruedas, con el bote si lo hay
	ld a,(ix+000h)		;b195   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	cp 005h		;b198   ; 5, el cochero
	jr nz,jugadores_y_coche_5		;b19a   ; no: adelante, a 0xB1A1: 6, el pistolero
	call cochero_2		;b19c   ; lee el mando del jugador 2 y lleva el coche
	jr pinta_el_coche		;b19f   ; el coche, los caballos y las dos ruedas, con el bote si lo hay
jugadores_y_coche_5:
	cp 006h		;b1a1   ; 6, el pistolero
	jr nz,pinta_el_coche		;b1a3   ; no: el coche, los caballos y las dos ruedas, con el bote si lo hay
	call pistolero_2		;b1a5   ; lee el mando del jugador 2 y apunta
pinta_el_coche:		; El coche, los caballos y las dos ruedas, con el bote si lo hay
	ld ix,0a84fh		;b1a8   ; el coche
	call altura_con_bote		;b1ac   ; su columna y su linea, con el bote
	ld a,00fh		;b1af   ; la figura del coche
	call pinta_una_figura		;b1b1   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	ld iy,0a85fh		;b1b4   ; los caballos
	ld a,(ix+001h)		;b1b8   ; su columna
	add a,012h		;b1bb   ; van 18 pasos mas a la derecha
	ld c,a			;b1bd   ; su columna, a C
	ld a,(ix+002h)		;b1be   ; su linea
	add a,00ch		;b1c1   ; y 12 lineas mas abajo
	ld b,a			;b1c3   ; su linea, a B
	ld a,(iy+003h)		;b1c4   ; su paso
	inc a			;b1c7   ; su paso + 1
	cp 003h		;b1c8   ; tres pasos
	jr c,pinta_el_coche_1		;b1ca   ; si: adelante, a 0xB1CD: su paso
	xor a			;b1cc   ; A a cero, para su paso
pinta_el_coche_1:
	ld (iy+003h),a		;b1cd   ; guarda su paso
	ld hl,0b3d4h		;b1d0   ; los tres del galope
	ld e,a			;b1d3
	ld d,000h		;b1d4   ; D a cero: solo cuenta E
	add hl,de			;b1d6   ; las figuras del galope + DE
	ld a,(hl)			;b1d7   ; lee las figuras del galope
	call pinta_una_figura		;b1d8   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	ld iy,0a857h		;b1db   ; las dos ruedas
	ld hl,044edh		;b1df   ; el codigo de neg
	ld (lb3b5h),hl		;b1e2   ; las ruedas botan al reves que la caja
	call altura_con_bote		;b1e5   ; la linea del coche, o la que diga el bote
	ld a,002h		;b1e8
	add a,c			;b1ea
	ld c,a			;b1eb
	ld a,020h		;b1ec
	add a,b			;b1ee   ; 32 lineas mas abajo que el coche
	ld b,a			;b1ef
	ld a,(iy+003h)		;b1f0   ; su paso
	inc a			;b1f3   ; su paso + 1
	cp 003h		;b1f4   ; tres pasos
	jr c,pinta_el_coche_2		;b1f6   ; si: adelante, a 0xB1F9: su paso
	xor a			;b1f8   ; A a cero, para su paso
pinta_el_coche_2:
	ld (iy+003h),a		;b1f9   ; guarda su paso
	ld hl,0b3d7h		;b1fc   ; los tres de la rueda
	ld e,a			;b1ff
	ld d,000h		;b200   ; D a cero: solo cuenta E
	add hl,de			;b202   ; las figuras de la rueda + DE
	ld a,(hl)			;b203   ; lee las figuras de la rueda
	call pinta_una_figura		;b204   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	call altura_con_bote		;b207   ; la linea del coche, o la que diga el bote
	ld a,00ah		;b20a   ; la de delante, diez pasos a la derecha
	add a,c			;b20c   ; la de delante, diez pasos a la derecha + C
	ld c,a			;b20d
	ld a,020h		;b20e
	add a,b			;b210
	ld b,a			;b211
	ld a,(iy+003h)		;b212   ; su paso
	inc a			;b215   ; su paso + 1
	cp 003h		;b216   ; su paso: 3?
	jr c,pinta_el_coche_3		;b218   ; si: adelante, a 0xB21B: las figuras de la rueda
	xor a			;b21a   ; A a cero, y sin acarreo
pinta_el_coche_3:
	ld hl,0b3d7h		;b21b   ; las figuras de la rueda
	ld e,a			;b21e
	ld d,000h		;b21f   ; dos nop: deshace el neg
	add hl,de			;b221   ; las figuras de la rueda + DE
	ld a,(hl)			;b222   ; lee las figuras de la rueda
	ld hl,00000h		;b223
	ld (lb3b5h),hl		;b226   ; guarda el neg que da la vuelta al bote para las ruedas de detras
	push af			;b229   ; guarda A y banderas: hace falta para otra cosa (si el coche va dando un bote)
	ld a,(0a832h)		;b22a   ; si el coche va dando un bote
	and a			;b22d   ; es cero? (si el coche va dando un bote)
	jr z,pinta_el_coche_4		;b22e   ; si: adelante, a 0xB237: pinta la rueda de delante
	ld hl,(0a833h)		;b230   ; el bote, un paso mas alla
	inc hl			;b233   ; HL al byte siguiente de por donde va el bote
	ld (0a833h),hl		;b234   ; guarda por donde va el bote
pinta_el_coche_4:
	pop af			;b237   ; pinta la rueda de delante
	call pinta_una_figura		;b238   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	ld iy,0a83dh		;b23b   ; donde va el jugador 1
	ld a,(iy+000h)		;b23f   ; su clase
	and a			;b242   ; es cero? (su clase)
	jr z,pinta_el_coche_7		;b243   ; si: adelante, a 0xB263: donde va el jugador 2
	ld a,(iy+005h)		;b245
	cp 0ffh		;b248   ; es 0xFF?
	jr z,pinta_el_coche_5		;b24a   ; si: adelante, a 0xB250: su clase
	cp 008h		;b24c   ; girando el rifle tambien va en su sitio
	jr nc,pinta_el_coche_7		;b24e   ; no: adelante, a 0xB263: donde va el jugador 2
pinta_el_coche_5:
	ld a,(iy+000h)		;b250   ; su clase
	cp 005h		;b253   ; el cochero, en el pescante
	jr nz,pinta_el_coche_6		;b255   ; no: adelante, a 0xB25C: el pistolero, en el techo
	call sube_al_pescante		;b257   ; el cochero, delante
	jr pinta_el_coche_7		;b25a   ; adelante, a 0xB263: donde va el jugador 2
pinta_el_coche_6:
	cp 006h		;b25c   ; el pistolero, en el techo
	jr nz,pinta_el_coche_7		;b25e   ; no: adelante, a 0xB263: donde va el jugador 2
	call sube_al_techo		;b260   ; el pistolero, encima del coche
pinta_el_coche_7:
	ld iy,0a846h		;b263   ; donde va el jugador 2
	ld a,(iy+000h)		;b267   ; su clase
	and a			;b26a   ; es cero? (su clase)
	jr z,pinta_el_coche_10		;b26b   ; si: adelante, a 0xB28B: acaba de salir uno: la portezuela, abierta
	ld a,(iy+005h)		;b26d
	cp 0ffh		;b270   ; es 0xFF?
	jr z,pinta_el_coche_8		;b272   ; si: adelante, a 0xB278: su clase
	cp 008h		;b274   ; 8?
	jr nc,pinta_el_coche_10		;b276   ; no: adelante, a 0xB28B: acaba de salir uno: la portezuela, abierta
pinta_el_coche_8:
	ld a,(iy+000h)		;b278   ; su clase
	cp 005h		;b27b   ; su clase: 5?
	jr nz,pinta_el_coche_9		;b27d   ; no: adelante, a 0xB284: el pistolero, encima del coche
	call sube_al_pescante		;b27f   ; el cochero, delante
	jr pinta_el_coche_10		;b282   ; adelante, a 0xB28B: acaba de salir uno: la portezuela, abierta
pinta_el_coche_9:
	cp 006h		;b284   ; su clase: 6?
	jr nz,pinta_el_coche_10		;b286   ; no: adelante, a 0xB28B: acaba de salir uno: la portezuela, abierta
	call sube_al_techo		;b288   ; el pistolero, encima del coche
pinta_el_coche_10:
	ld a,(0a83bh)		;b28b   ; acaba de salir uno: la portezuela, abierta?
	and a			;b28e   ; es cero? (acaba de salir uno: la portezuela, abierta)
	jr z,pinta_a_los_hombres		;b28f   ; si: al que toque y como este
	xor a			;b291   ; A a cero, para la portezuela, abierta
	ld (0a83bh),a		;b292   ; guarda la portezuela, abierta
	ld a,(ix+001h)		;b295   ; su columna
	add a,006h		;b298   ; su columna + 6
	ld c,a			;b29a   ; su columna, a C
	ld a,(ix+002h)		;b29b   ; su linea
	add a,008h		;b29e   ; su linea + 8
	ld b,a			;b2a0   ; su linea, a B
	ld a,02ch		;b2a1   ; la figura de la portezuela
	call pinta_una_figura		;b2a3   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
pinta_a_los_hombres:		; Al que toque y como este
	ld ix,0a83dh		;b2a6   ; la ficha del jugador 1
	ld a,(ix+000h)		;b2aa   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b2ad   ; es cero? (su oficio)
	jr z,pinta_a_los_hombres_6		;b2ae   ; si: adelante, a 0xB2EF: la ficha del jugador 2
	ld a,(ix+005h)		;b2b0   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 0ffh		;b2b3   ; es 0xFF? (lo que hace)
	jr z,pinta_a_los_hombres_1		;b2b5   ; si: adelante, a 0xB2BB: el pistolero se pinta de otra manera si va
	cp 009h		;b2b7   ; lo que hace: 9?
	jr nc,pinta_a_los_hombres_6		;b2b9   ; no: adelante, a 0xB2EF: la ficha del jugador 2
pinta_a_los_hombres_1:
	ld a,(ix+000h)		;b2bb   ; el pistolero se pinta de otra manera si va tumbado
	cp 006h		;b2be   ; el pistolero se pinta de otra manera si va tumbado: 6?
	ld b,(ix+002h)		;b2c0   ; su linea
	ld c,(ix+001h)		;b2c3   ; su columna
	jr z,pinta_a_los_hombres_3		;b2c6   ; si: adelante, a 0xB2D0: cuantas vueltas lleva apretado el disparo
pinta_a_los_hombres_2:
	ld a,(ix+008h)		;b2c8   ; su figura
	call pinta_una_figura		;b2cb   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	jr pinta_a_los_hombres_6		;b2ce   ; adelante, a 0xB2EF: la ficha del jugador 2
pinta_a_los_hombres_3:
	ld a,(0a831h)		;b2d0   ; cuantas vueltas lleva apretado el disparo
	and a			;b2d3   ; es cero? (cuantas vueltas lleva apretado el disparo)
	jr z,pinta_a_los_hombres_2		;b2d4   ; si: atras, a 0xB2C8: su figura
	cp 003h		;b2d6   ; 3?
	jr c,pinta_a_los_hombres_2		;b2d8   ; si: atras, a 0xB2C8: su figura
	ld a,(ix+004h)		;b2da   ; hacia que lado
	ld e,023h		;b2dd   ; tumbado, con el rifle hacia un lado
	cp 003h		;b2df   ; hacia que lado: 3?
	jr c,pinta_a_los_hombres_4		;b2e1   ; si: adelante, a 0xB2E9: tumbado, hacia el otro lado
	cp 007h		;b2e3   ; hacia que lado: 7?
	jr z,pinta_a_los_hombres_4		;b2e5   ; si: adelante, a 0xB2E9: tumbado, hacia el otro lado
	jr pinta_a_los_hombres_5		;b2e7   ; adelante, a 0xB2EB: la A en la columna C
pinta_a_los_hombres_4:
	ld e,024h		;b2e9   ; tumbado, hacia el otro lado
pinta_a_los_hombres_5:
	ld a,e			;b2eb   ; tumbado, hacia el otro lado, a A
	call pinta_una_figura		;b2ec   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
pinta_a_los_hombres_6:
	ld ix,0a846h		;b2ef   ; la ficha del jugador 2
	ld a,(ix+000h)		;b2f3   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b2f6   ; es cero? (su oficio)
	jr z,pinta_al_que_cae		;b2f7   ; si: O al que sale del coche
	ld a,(ix+005h)		;b2f9   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 0ffh		;b2fc   ; es 0xFF? (lo que hace)
	jr z,pinta_a_los_hombres_7		;b2fe   ; si: adelante, a 0xB304: el jugador 2, lo mismo
	cp 009h		;b300   ; lo que hace: 9?
	jr nc,pinta_al_que_cae		;b302   ; no: O al que sale del coche
pinta_a_los_hombres_7:
	ld a,(ix+000h)		;b304   ; el jugador 2, lo mismo
	cp 006h		;b307   ; el jugador 2, lo mismo: 6?
	ld b,(ix+002h)		;b309   ; su linea
	ld c,(ix+001h)		;b30c   ; su columna
	jr z,pinta_a_los_hombres_9		;b30f   ; si: adelante, a 0xB319: las vueltas que lleva apretado el disparo
pinta_a_los_hombres_8:
	ld a,(ix+008h)		;b311   ; su figura
	call pinta_una_figura		;b314   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	jr pinta_al_que_cae		;b317   ; O al que sale del coche
pinta_a_los_hombres_9:
	ld a,(0a831h)		;b319   ; las vueltas que lleva apretado el disparo
	and a			;b31c   ; es cero? (las vueltas que lleva apretado el disparo)
	jr z,pinta_a_los_hombres_8		;b31d   ; si: atras, a 0xB311: su figura
	cp 003h		;b31f   ; 3?
	jr c,pinta_a_los_hombres_8		;b321   ; si: atras, a 0xB311: su figura
	ld a,(ix+004h)		;b323   ; hacia donde apunta
	ld e,023h		;b326   ; tumbado, con el rifle hacia un lado
	cp 003h		;b328   ; hacia donde apunta: 3?
	jr c,pinta_a_los_hombres_10		;b32a   ; si: adelante, a 0xB332: tumbado, hacia el otro lado
	cp 007h		;b32c   ; hacia donde apunta: 7?
	jr z,pinta_a_los_hombres_10		;b32e   ; si: adelante, a 0xB332: tumbado, hacia el otro lado
	jr pinta_a_los_hombres_11		;b330   ; adelante, a 0xB334: la A en la columna C
pinta_a_los_hombres_10:
	ld e,024h		;b332   ; tumbado, hacia el otro lado
pinta_a_los_hombres_11:
	ld a,e			;b334   ; tumbado, hacia el otro lado, a A
	call pinta_una_figura		;b335   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
pinta_al_que_cae:		; O al que sale del coche
	ld ix,0a8a6h		;b338   ; el hombre que cae, o el que sale del coche
	ld a,(ix+000h)		;b33c   ; la figura del que cae
	and a			;b33f   ; es cero? (la figura del que cae)
	ret z			;b340   ; sale de pinta_al_que_cae si es cero: la figura del que cae
	ld c,(ix+001h)		;b341   ; la columna del que cae
	ld b,(ix+002h)		;b344   ; la linea del que cae
	jp pinta_una_figura		;b347   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
sube_al_techo:		; El pistolero, encima del coche; un bote lo tira si no va tumbado
	ld a,(iy+005h)		;b34a   ; que hace?
	cp 0ffh		;b34d   ; es 0xFF? (que hace)
	jr nz,sube_al_techo_1		;b34f   ; si esta girando, va de pie
	ld a,(0a831h)		;b351   ; las vueltas que lleva apretado el disparo
	and a			;b354   ; es cero? (las vueltas que lleva apretado el disparo)
	jr z,sube_al_techo_1		;b355   ; si: adelante, a 0xB35B: cuatro pasos a la derecha del coche
	cp 003h		;b357   ; 3?
	jr nc,tumbado_en_el_techo		;b359   ; tres vueltas con el disparo apretado: tumbado
sube_al_techo_1:
	ld a,(ix+001h)		;b35b   ; cuatro pasos a la derecha del coche
	add a,004h		;b35e   ; cuatro pasos a la derecha del coche + 4
	ld (iy+001h),a		;b360   ; guarda su columna
	ld a,(ix+002h)		;b363   ; 24 lineas mas arriba: de pie en el techo
	sub 018h		;b366   ; 24 lineas mas arriba: de pie en el techo - 0x18
	ld (iy+002h),a		;b368   ; guarda su linea
	ld a,(0a832h)		;b36b   ; sin bote no pasa nada
	and a			;b36e   ; es cero? (sin bote no pasa nada)
	ret z			;b36f   ; sale de sube_al_techo si es cero: sin bote no pasa nada
	ld hl,(0a833h)		;b370   ; en que momento del bote va
	ld a,(hl)			;b373   ; lee por donde va el bote
	cp 004h		;b374   ; en el paso mas brusco del bote, cuatro lineas de golpe, sale despedido
	ret nz			;b376   ; sale de sube_al_techo si no es igual (en el paso mas brusco del bote)
	ld a,(0a8a6h)		;b377   ; si ya se esta cayendo alguien, se libra
	and a			;b37a   ; es cero? (si ya se esta cayendo alguien, se libra)
	ret nz			;b37b   ; sale de sube_al_techo si no es cero: si ya se esta cayendo alguien, se libra
	jp matan_a_uno		;b37c   ; una vida menos
sube_al_pescante:		; El cochero, delante
	ld a,(ix+001h)		;b37f   ; su columna
	add a,00eh		;b382   ; catorce pasos a la derecha del coche
	ld (iy+001h),a		;b384   ; guarda su columna
	ld a,(ix+002h)		;b387   ; su linea
	sub 008h		;b38a   ; ocho lineas mas arriba
	ld (iy+002h),a		;b38c   ; guarda su linea
	ret			;b38f   ; fin de sube_al_pescante
tumbado_en_el_techo:		; Pegado al techo, aunque haya bote
	call altura_con_bote		;b390   ; la linea del coche, o la que diga el bote
	ld a,c			;b393
	add a,004h		;b394   ; cuatro pasos a la derecha
	ld (iy+001h),a		;b396   ; guarda su columna
	ld a,b			;b399
	sub 008h		;b39a   ; ocho lineas mas arriba: tumbado se le ve menos
	ld (iy+002h),a		;b39c   ; guarda su linea
	ret			;b39f   ; fin de tumbado_en_el_techo
altura_con_bote:		; La linea del coche, o la que diga el bote
	ld a,(0a832h)		;b3a0   ; si el coche va dando un bote
	and a			;b3a3   ; es cero? (si el coche va dando un bote)
	jr nz,altura_con_bote_2		;b3a4   ; no: adelante, a 0xB3AD: por donde va el bote
	ld b,(ix+002h)		;b3a6   ; su linea
altura_con_bote_1:
	ld c,(ix+001h)		;b3a9   ; su columna
	ret			;b3ac   ; fin de altura_con_bote
altura_con_bote_2:
	ld hl,(0a833h)		;b3ad   ; por donde va el bote
	ld a,(hl)			;b3b0   ; lee por donde va el bote
	cp 080h		;b3b1   ; 0x80: el bote se ha acabado
	jr z,altura_con_bote_3		;b3b3   ; si: adelante, a 0xB3BF: y sigue como si no hubiera pasado nada
L_B3B5:
	nop			;b3b5   ; aqui se escribe un neg para las ruedas
	nop			;b3b6
	ld b,a			;b3b7   ; por donde va el bote, a B
	ld a,(ix+002h)		;b3b8   ; su linea
	add a,b			;b3bb   ; su linea + por donde va el bote
	ld b,a			;b3bc   ; su linea + por donde va el bote, a B
	jr altura_con_bote_1		;b3bd   ; atras, a 0xB3A9: su columna
altura_con_bote_3:
	xor a			;b3bf   ; y sigue como si no hubiera pasado nada
	ld (0a832h),a		;b3c0   ; guarda si el coche va dando un bote
	jr altura_con_bote		;b3c3   ; la linea del coche, o la que diga el bote

; ----------------------------------------------------------------------
; DATOS guion_del_bote: Lo que sube y baja el coche en cada vuelta
;   0xb3c5..0xb3d4  (15 bytes)
DATA_guion_del_bote:
	defb 000h,002h,004h,002h,000h,0feh,0fdh,0feh,000h,0ffh,0feh,0ffh,000h,0ffh,080h	; b3c5  ...............

; ----------------------------------------------------------------------
; DATOS pasos_de_los_caballos: Las figuras del galope
;   0xb3d4..0xb3d7  (3 bytes)
DATA_pasos_de_los_caballos:
	defb 013h,014h,015h	; b3d4

; ----------------------------------------------------------------------
; DATOS pasos_de_las_ruedas: Las figuras de la rueda
;   0xb3d7..0xb3da  (3 bytes)
DATA_pasos_de_las_ruedas:
	defb 012h,011h,010h	; b3d7

; ======================================================================
; CODIGO 0xb3da..0xb43c  (98 bytes)
; ======================================================================


matan_a_uno:		; Una vida menos y empieza su caida; IY, quien
	push iy		;b3da   ; cual de los dos?
	pop hl			;b3dc   ; y ya esta en HL
	ld de,0a83dh		;b3dd   ; el jugador 1
	ld a,d			;b3e0   ; la ficha del jugador 1, byte alto, a A
	cp h			;b3e1   ; la ficha del jugador 1, byte alto, contra H
	jr nz,matan_a_uno_1		;b3e2   ; no: adelante, a 0xB3FC: las vidas del jugador 2
	ld a,e			;b3e4   ; la ficha del jugador 1, byte bajo, a A
	cp l			;b3e5   ; la ficha del jugador 1, byte bajo, contra L
	jr nz,matan_a_uno_1		;b3e6   ; no: adelante, a 0xB3FC: las vidas del jugador 2
	ld a,(0a805h)		;b3e8   ; las vidas del jugador 1
	and a			;b3eb   ; todavia le quedan?
	jr z,matan_a_uno_2		;b3ec   ; si: adelante, a 0xB40E: el que cae, desde donde estaba
	dec a			;b3ee   ; el truco lo deja en nop
	ld (0a805h),a		;b3ef   ; guarda las vidas del jugador 1
	ld a,(0a806h)		;b3f2   ; las vidas del jugador 1, en BCD
	dec a			;b3f5   ; el truco lo deja en nop
	daa			;b3f6   ; las vidas que se pintan van en BCD
	ld (0a806h),a		;b3f7   ; guarda las vidas del jugador 1, en BCD
	jr matan_a_uno_2		;b3fa   ; adelante, a 0xB40E: el que cae, desde donde estaba
matan_a_uno_1:
	ld a,(0a807h)		;b3fc   ; las vidas del jugador 2
	and a			;b3ff   ; es cero? (las vidas del jugador 2)
	jr z,matan_a_uno_2		;b400   ; si: adelante, a 0xB40E: el que cae, desde donde estaba
	dec a			;b402   ; el truco lo deja en nop
	ld (0a807h),a		;b403   ; guarda las vidas del jugador 2
	ld a,(0a808h)		;b406   ; las vidas del jugador 2, en BCD
	dec a			;b409   ; el truco lo deja en nop
	daa			;b40a
	ld (0a808h),a		;b40b   ; guarda las vidas del jugador 2, en BCD
matan_a_uno_2:
	ld ix,0a8a6h		;b40e   ; el que cae, desde donde estaba
	ld a,009h		;b412   ; nueve: cayendo
	ld (ix+000h),a		;b414   ; guarda la figura del que cae
	ld (iy+005h),a		;b417   ; guarda lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	ld a,(iy+001h)		;b41a   ; su columna
	ld (ix+001h),a		;b41d   ; guarda la columna del que cae
	ld a,(iy+002h)		;b420   ; su linea
	ld (ix+002h),a		;b423   ; guarda la linea del que cae
	ld a,(iy+000h)		;b426   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	cp 005h		;b429   ; el cochero?
	jr z,matan_a_uno_3		;b42b   ; si: adelante, a 0xB432: la caida del cochero
	ld hl,0b43ah		;b42d   ; la caida del pistolero
	jr matan_a_uno_4		;b430   ; adelante, a 0xB435: por donde va el guion
matan_a_uno_3:
	ld hl,0b45bh		;b432   ; la caida del cochero
matan_a_uno_4:
	ld (ix+003h),l		;b435   ; guarda por donde va el guion
	ld (ix+004h),h		;b438   ; guarda el guion, byte alto
	ret			;b43b   ; fin de matan_a_uno

; ----------------------------------------------------------------------
; DATOS caida_del_pistolero: Columna y linea, hasta 0x80: hacia atras. El
;   puntero empieza dos bytes antes, porque primero avanza
;   0xb43c..0xb45d  (33 bytes)
DATA_caida_del_pistolero:
	defb 0ffh,008h,0ffh,008h,0ffh,008h,0ffh,008h,000h,008h,000h,008h,000h,008h,000h,008h	; b43c  ................
	defb 000h,008h,0ffh,0fch,0ffh,0fch,000h,004h,000h,004h,0ffh,000h,0ffh,0fch,0ffh,004h	; b44c  ................
	defb 080h	; b45c

; ----------------------------------------------------------------------
; DATOS caida_del_cochero: Columna y linea, hasta 0x80: hacia atras
;   0xb45d..0xb47a  (29 bytes)
DATA_caida_del_cochero:
	defb 0ffh,008h,0ffh,008h,0ffh,008h,0ffh,008h,000h,008h,000h,008h,000h,008h,0ffh,0fch	; b45d  ................
	defb 0ffh,0fch,000h,004h,000h,004h,0ffh,000h,0ffh,0fch,0ffh,004h,080h	; b46d  .............

; ======================================================================
; CODIGO 0xb47a..0xb57b  (257 bytes)
; ======================================================================


cae_el_muerto:		; Mientras dura su caida
	ld ix,0a84fh		;b47a   ; el coche
	ld iy,0a83dh		;b47e   ; el jugador 1
	ld a,(iy+000h)		;b482   ; si sigue en juego
	and a			;b485   ; es cero? (si sigue en juego)
	jr z,cae_el_muerto_1		;b486   ; si: adelante, a 0xB492: la ficha del jugador 2
	ld a,(iy+005h)		;b488   ; nueve: cayendo
	cp 009h		;b48b   ; nueve: cayendo: 9?
	jr nz,cae_el_muerto_1		;b48d   ; no: adelante, a 0xB492: la ficha del jugador 2
	call paso_de_la_caida		;b48f   ; un sitio del guion por vuelta
cae_el_muerto_1:
	ld iy,0a846h		;b492   ; la ficha del jugador 2
	ld a,(iy+000h)		;b496   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b499   ; es cero? (su oficio)
	ret z			;b49a   ; sale de cae_el_muerto si es cero: su oficio
	ld a,(iy+005h)		;b49b   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 009h		;b49e   ; el jugador 2 tampoco es el que cae
	ret nz			;b4a0   ; sale de cae_el_muerto si no es igual (el jugador 2 tampoco es el que cae)
paso_de_la_caida:		; Un sitio del guion por vuelta
	ld ix,0a8a6h		;b4a1   ; el que cae
	ld l,(ix+003h)		;b4a5   ; por donde va su guion
	ld h,(ix+004h)		;b4a8   ; el guion, byte alto
	inc hl			;b4ab   ; HL al byte siguiente, para la proxima
	inc hl			;b4ac   ; la linea del paso anterior
	ld a,(hl)			;b4ad   ; columna y linea
	cp 080h		;b4ae   ; 0x80: ha llegado al suelo
	jr z,acaba_la_caida		;b4b0   ; si: si le quedan vidas, sale otro del coche
	ld (ix+003h),l		;b4b2   ; guarda por donde va el guion
	ld (ix+004h),h		;b4b5   ; guarda el guion, byte alto
	ld c,(ix+001h)		;b4b8   ; la columna del que cae
	add a,c			;b4bb   ; A + la columna del que cae
	ld (ix+001h),a		;b4bc   ; guarda la columna del que cae
	inc hl			;b4bf   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b4c0   ; lee el byte que toca: la linea del que cae
	ld b,(ix+002h)		;b4c1   ; la linea del que cae
	add a,b			;b4c4   ; A + la linea del que cae
	ld (ix+002h),a		;b4c5   ; guarda la linea del que cae
	ld a,025h		;b4c8   ; la figura de espaldas, en el aire
	ld (ix+000h),a		;b4ca   ; guarda la figura del que cae
	ret			;b4cd   ; fin de paso_de_la_caida
acaba_la_caida:		; Si le quedan vidas, sale otro del coche
	ld ix,0a83dh		;b4ce   ; la ficha del jugador 1
	ld a,(ix+000h)		;b4d2   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b4d5   ; es cero? (su oficio)
	jr z,acaba_la_caida_1		;b4d6   ; si: adelante, a 0xB4EA: la ficha del jugador 2
	ld a,(ix+005h)		;b4d8   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 009h		;b4db   ; el jugador 1 es el que caia?
	jr nz,acaba_la_caida_1		;b4dd   ; no: adelante, a 0xB4EA: la ficha del jugador 2
	ld a,(0a805h)		;b4df   ; las vidas del jugador 1
	and a			;b4e2   ; es cero? (las vidas del jugador 1)
	jp z,ya_no_quedan		;b4e3   ; sin vidas, no sale nadie
	ld (ix+005h),00ah		;b4e6   ; diez: el relevo sale del coche
acaba_la_caida_1:
	ld ix,0a846h		;b4ea   ; la ficha del jugador 2
	ld a,(ix+000h)		;b4ee   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b4f1   ; es cero? (su oficio)
	jr z,sale_el_relevo		;b4f2   ; si: por la portezuela
	ld a,(ix+005h)		;b4f4   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 009h		;b4f7   ; el jugador 2 es el que caia?
	jr nz,sale_el_relevo		;b4f9   ; no: por la portezuela
	ld a,(0a807h)		;b4fb   ; las vidas del jugador 2
	and a			;b4fe   ; es cero? (las vidas del jugador 2)
	jr z,ya_no_quedan		;b4ff   ; sin vidas, no sale nadie
	ld (ix+005h),00ah		;b501   ; diez: el relevo sale del coche
sale_el_relevo:		; Por la portezuela; el que queda vivo coge el rifle si llevaba las riendas
	ld iy,0a8a6h		;b505   ; el relevo
	ld ix,0a84fh		;b509   ; la ficha del coche
	ld (iy+000h),00ah		;b50d   ; diez: saliendo
	ld a,(ix+001h)		;b511   ; su columna
	add a,00ah		;b514   ; a la altura de la portezuela: diez pasos a la derecha
	ld (iy+001h),a		;b516   ; guarda la columna del que cae
	ld a,(ix+002h)		;b519   ; ocho lineas mas abajo
	add a,008h		;b51c   ; ocho lineas mas abajo + 8
	ld (iy+002h),a		;b51e   ; guarda la linea del que cae
	ld hl,0b57bh		;b521   ; su guion
	ld (iy+003h),l		;b524   ; guarda por donde va el guion
	ld (iy+004h),h		;b527   ; guarda el guion, byte alto
	ld ix,0a83dh		;b52a   ; si el que queda es el jugador 1
	ld a,(ix+000h)		;b52e   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b531   ; es cero? (su oficio)
	jr z,sale_el_relevo_1		;b532   ; si: adelante, a 0xB54B: si el que queda es el jugador 2
	ld a,(ix+005h)		;b534   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 00ah		;b537   ; lo que hace: 0x0A?
	jr z,sale_el_relevo_1		;b539   ; si: adelante, a 0xB54B: si el que queda es el jugador 2
	ld a,(ix+000h)		;b53b   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	cp 005h		;b53e   ; y llevaba las riendas
	jr nz,sale_el_relevo_1		;b540   ; no: adelante, a 0xB54B: si el que queda es el jugador 2
	ld (ix+005h),008h		;b542   ; las suelta para coger el rifle
	call empieza_el_cambio		;b546   ; de cochero a pistolero o al reves
	jr sale_el_relevo_2		;b549   ; adelante, a 0xB56C: mientras sube al pescante
sale_el_relevo_1:
	ld ix,0a846h		;b54b   ; si el que queda es el jugador 2
	ld a,(ix+000h)		;b54f   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b552   ; es cero? (su oficio)
	jr z,sale_el_relevo_2		;b553   ; si: adelante, a 0xB56C: mientras sube al pescante
	ld a,(ix+005h)		;b555   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 00ah		;b558   ; lo que hace: 0x0A?
	jr z,sale_el_relevo_2		;b55a   ; si: adelante, a 0xB56C: mientras sube al pescante
	ld a,(ix+000h)		;b55c   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	cp 005h		;b55f   ; y llevaba las riendas
	jr nz,sale_el_relevo_2		;b561   ; no: adelante, a 0xB56C: mientras sube al pescante
	ld (ix+005h),008h		;b563   ; las suelta para coger el rifle
	call empieza_el_cambio		;b567   ; de cochero a pistolero o al reves
	jr sale_el_relevo_2		;b56a   ; adelante, a 0xB56C: mientras sube al pescante
sale_el_relevo_2:
	jr $+34		;b56c   ; mientras sube al pescante
ya_no_quedan:		; Ese hombre no vuelve, y su puesto se queda vacio
	ld (ix+000h),000h		;b56e   ; ese puesto queda vacio: si es el del cochero, el coche ya no se puede mover
	ld ix,0a8a6h		;b572   ; el hombre que cae, o el que sale del coche
	ld (ix+000h),000h		;b576   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta, a cero
	ret			;b57a   ; fin de ya_no_quedan

; ----------------------------------------------------------------------
; DATOS guion_del_relevo: Figura, columna y linea, hasta 0x80
;   0xb57b..0xb58e  (19 bytes)
DATA_guion_del_relevo:
	defb 02eh,000h,000h,02eh,000h,000h,02dh,000h,0f8h,02dh,000h,000h,02eh,002h,0f8h,02eh	; b57b  ......-..-......
	defb 000h,000h,080h	; b58b

; ======================================================================
; CODIGO 0xb58e..0xb6b2  (292 bytes)
; ======================================================================


trepa_el_relevo:		; Mientras sube al pescante
	ld ix,0a84fh		;b58e   ; la ficha del coche
	ld iy,0a83dh		;b592   ; la ficha del jugador 1
	ld a,001h		;b596   ; pinta la portezuela
	ld (0a83bh),a		;b598   ; guarda la portezuela, abierta
	ld a,(iy+000h)		;b59b   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b59e   ; es cero? (su oficio)
	jr z,trepa_el_relevo_1		;b59f   ; si: adelante, a 0xB5AD: la ficha del coche
	ld a,(iy+005h)		;b5a1   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 00ah		;b5a4   ; lo que hace: 0x0A?
	jr nz,trepa_el_relevo_1		;b5a6   ; no: adelante, a 0xB5AD: la ficha del coche
	call paso_del_relevo		;b5a8   ; un sitio del guion por vuelta
	jr trepa_el_relevo_1		;b5ab   ; adelante, a 0xB5AD: la ficha del coche
trepa_el_relevo_1:
	ld ix,0a84fh		;b5ad   ; la ficha del coche
	ld iy,0a846h		;b5b1   ; la ficha del jugador 2
	ld a,(iy+000h)		;b5b5   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b5b8   ; es cero? (su oficio)
	ret z			;b5b9   ; sale de trepa_el_relevo si es cero: su oficio
	ld a,(iy+005h)		;b5ba   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 00ah		;b5bd   ; lo que hace: 0x0A?
	ret nz			;b5bf   ; sale de trepa_el_relevo si no es igual (lo que hace)
paso_del_relevo:		; Un sitio del guion por vuelta; al acabar es el cochero
	ld ix,0a8a6h		;b5c0   ; el que sale
	ld l,(ix+003h)		;b5c4   ; por donde va el guion
	ld h,(ix+004h)		;b5c7   ; el guion, byte alto
	ld a,(hl)			;b5ca   ; lee el byte que toca: 0x80: ya esta arriba
	cp 080h		;b5cb   ; 0x80: ya esta arriba
	jr z,paso_del_relevo_1		;b5cd   ; si: adelante, a 0xB5F3: el relevo es siempre el cochero
	inc hl			;b5cf   ; HL al byte siguiente, que es el que toca
	ld c,a			;b5d0
	ld a,(hl)			;b5d1   ; lee el byte que toca
	inc hl			;b5d2   ; HL al byte siguiente, que es el que toca
	ld b,a			;b5d3
	ld a,(hl)			;b5d4   ; lee el byte que toca
	inc hl			;b5d5   ; HL al byte siguiente, para la proxima
	ld (ix+003h),l		;b5d6   ; guarda por donde va el guion
	ld (ix+004h),h		;b5d9   ; guarda el guion, byte alto
	ex af,af'			;b5dc   ; guarda A en el otro juego: la columna del que cae
	ld a,(ix+001h)		;b5dd   ; la columna del que cae
	add a,b			;b5e0   ; la columna del que cae + B
	ld (ix+001h),a		;b5e1   ; guarda la columna del que cae
	ld a,(ix+002h)		;b5e4   ; la linea del que cae
	ld b,a			;b5e7   ; la linea del que cae, a B
	ex af,af'			;b5e8   ; recupera el A guardado: la linea del que cae
	add a,b			;b5e9   ; A + la linea del que cae
	ld b,a			;b5ea
	ld (ix+002h),a		;b5eb   ; guarda la linea del que cae
	ld a,c			;b5ee
	ld (ix+000h),a		;b5ef   ; guarda la figura del que cae
	ret			;b5f2   ; fin de paso_del_relevo
paso_del_relevo_1:
	ld (iy+000h),005h		;b5f3   ; el relevo es siempre el cochero
	ld (iy+005h),0ffh		;b5f7   ; y ya hace caso al mando
	ld (ix+000h),000h		;b5fb   ; la figura del que cae, a cero
	ld ix,0a84fh		;b5ff   ; la ficha del coche
	ret			;b603   ; fin de paso_del_relevo
primer_decorado:		; Donde empieza la primera pantalla de la fase
	ld hl,(0a7ffh)		;b604   ; la primera
	ld a,(hl)			;b607   ; lee por que pantalla del decorado va
	ld l,a			;b608   ; por que pantalla del decorado va, a L
	ld h,000h		;b609   ; H a cero, para multiplicar solo L
	add hl,hl			;b60b   ; x 2: la primera
	ld e,l			;b60c   ; por que pantalla del decorado va, a E
	ld d,h			;b60d   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;b60e   ; HL x 2, y ya esta
	add hl,de			;b60f   ; HL + DE
	add hl,hl			;b610   ; HL x 2, y ya esta
	add hl,de			;b611   ; por 14
	ld de,0cff7h		;b612   ; donde empiezan las pantallas
	add hl,de			;b615   ; HL + 36
	ld (0a801h),hl		;b616   ; guarda por que trozo de la pantalla va
	ret			;b619   ; fin de primer_decorado
primera_tira:		; Donde empieza la primera tira del suelo
	ld hl,(0a7fbh)		;b61a   ; la primera
	ld a,(hl)			;b61d   ; lee por que tira del suelo va
	ld l,a			;b61e   ; por que tira del suelo va, a L
	ld h,000h		;b61f   ; H a cero, para multiplicar solo L
	add hl,hl			;b621   ; x 2: la primera
	ld e,l			;b622   ; por que tira del suelo va, a E
	ld d,h			;b623   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;b624   ; HL x 2, y ya esta
	add hl,de			;b625   ; HL + DE
	add hl,hl			;b626   ; HL x 2, y ya esta
	add hl,de			;b627   ; HL + DE
	add hl,hl			;b628   ; por 28
	ld de,0d1efh		;b629   ; donde empiezan las tiras
	add hl,de			;b62c   ; HL + cinco de 28 baldosas
	ld (0a7fdh),hl		;b62d   ; guarda por que baldosa de la tira va
	ret			;b630   ; fin de primera_tira
empieza_a_girar:		; Busca el guion que va de donde apunta a donde quiere apuntar
	ld a,(ix+004h)		;b631   ; hacia donde apunta ahora
	ld hl,0b6b2h		;b634   ; la tabla de las ocho rutinas
	add a,a			;b637   ; x 2: hacia donde apunta ahora
	ld e,a			;b638   ; hacia donde apunta ahora + hacia donde apunta, a E
	ld d,000h		;b639   ; D a cero: solo cuenta E
	add hl,de			;b63b   ; las ocho de los guiones de giro + DE
	ld e,(hl)			;b63c   ; E, byte bajo de las ocho de los guiones de giro
	inc hl			;b63d   ; HL al byte siguiente de las ocho de los guiones de giro
	ld d,(hl)			;b63e   ; D, byte alto de las ocho de los guiones de giro
	ex de,hl			;b63f   ; HL pasa a DE: las ocho de los guiones de giro
	jp (hl)			;b640   ; salta a donde diga HL
guiones_desde_la_izquierda:		; El pistolero apunta ahora a ese lado
	ld hl,0b6c2h		;b641   ; ocho por ocho
	jr guiones_desde_abajo_izquierda_1		;b644   ; adelante, a 0xB667: hacia donde quiere apuntar
guiones_desde_arriba_izquierda:		; El pistolero apunta ahora a ese lado
	ld hl,0b6d2h		;b646
	jr guiones_desde_abajo_izquierda_1		;b649   ; adelante, a 0xB667: hacia donde quiere apuntar
guiones_desde_arriba:		; El pistolero apunta ahora a ese lado
	ld hl,0b6e2h		;b64b
	jr guiones_desde_abajo_izquierda_1		;b64e   ; adelante, a 0xB667: hacia donde quiere apuntar
guiones_desde_arriba_derecha:		; El pistolero apunta ahora a ese lado
	ld hl,0b6f2h		;b650
	jr guiones_desde_abajo_izquierda_1		;b653   ; adelante, a 0xB667: hacia donde quiere apuntar
guiones_desde_la_derecha:		; El pistolero apunta ahora a ese lado
	ld hl,0b702h		;b655
	jr guiones_desde_abajo_izquierda_1		;b658   ; adelante, a 0xB667: hacia donde quiere apuntar
guiones_desde_abajo_derecha:		; El pistolero apunta ahora a ese lado
	ld hl,0b712h		;b65a
	jr guiones_desde_abajo_izquierda_1		;b65d   ; adelante, a 0xB667: hacia donde quiere apuntar
guiones_desde_abajo:		; El pistolero apunta ahora a ese lado
	ld hl,0b722h		;b65f
	jr guiones_desde_abajo_izquierda_1		;b662   ; adelante, a 0xB667: hacia donde quiere apuntar
guiones_desde_abajo_izquierda:		; El pistolero apunta ahora a ese lado
	ld hl,0b732h		;b664   ; 0xB732: a lo que se suma
guiones_desde_abajo_izquierda_1:
	ld a,(ix+005h)		;b667   ; hacia donde quiere apuntar
	add a,a			;b66a   ; x 2: hacia donde quiere apuntar
	ld e,a			;b66b   ; hacia donde quiere apuntar + hacia donde quiere, a E
	ld d,000h		;b66c   ; D a cero: solo cuenta E
	add hl,de			;b66e   ; 0xB732: a lo que se suma + DE
	ld e,(hl)			;b66f   ; E, byte bajo: por donde va su guion
	inc hl			;b670   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;b671   ; D, byte alto: por donde va su guion
	ex de,hl			;b672   ; HL pasa a DE, y al reves
guion_elegido:		; Lo guarda en su ficha, y ya mira hacia alli
	ld (ix+006h),l		;b673   ; guarda por donde va su guion
	ld (ix+007h),h		;b676   ; guarda su guion, byte alto
	ld a,(ix+005h)		;b679   ; desde ya apunta hacia alli
	ld (ix+004h),a		;b67c   ; guarda hacia donde apunta
hace_lo_que_estaba_haciendo:		; Girar, cambiar de puesto, caer o salir del coche
	ld a,(ix+005h)		;b67f   ; que esta haciendo?
	cp 008h		;b682   ; 8, cambiar de puesto
	jp z,paso_del_cambio		;b684   ; si: anda por encima del coche hasta el otro puesto
	cp 009h		;b687   ; 9, caer
	jp z,cae_el_muerto		;b689   ; si: mientras dura su caida
	cp 00ah		;b68c   ; 10, salir del coche
	jp nc,trepa_el_relevo		;b68e   ; no: mientras sube al pescante
	xor a			;b691   ; girando se le olvida lo de tumbarse
	ld (0a831h),a		;b692   ; guarda las vueltas que lleva apretado el disparo
	ld l,(ix+006h)		;b695   ; por donde va su guion
	ld h,(ix+007h)		;b698   ; su guion, byte alto
	ld a,(hl)			;b69b   ; la figura de este paso
	res 7,a		;b69c   ; quita el bit 7 de A
	ld (ix+008h),a		;b69e   ; guarda su figura
	bit 7,(hl)		;b6a1   ; el bit 7: es la ultima
	jr nz,hace_lo_que_estaba_haciendo_1		;b6a3   ; no: adelante, a 0xB6AD
	inc hl			;b6a5   ; HL al byte siguiente, para la proxima
	ld (ix+006h),l		;b6a6   ; guarda por donde va su guion
	ld (ix+007h),h		;b6a9   ; guarda su guion, byte alto
	ret			;b6ac   ; fin de hace_lo_que_estaba_haciendo
hace_lo_que_estaba_haciendo_1:
	ld (ix+005h),0ffh		;b6ad   ; ya esta: libre
	ret			;b6b1   ; fin de hace_lo_que_estaba_haciendo

; ----------------------------------------------------------------------
; DATOS rutina_segun_a_donde_apunta: Las ocho de los guiones de giro
;   0xb6b2..0xb6c2  (16 bytes)
DATA_rutina_segun_a_donde_apunta:
	defb 041h,0b6h,046h,0b6h,04bh,0b6h,050h,0b6h,055h,0b6h,05ah,0b6h,05fh,0b6h,064h,0b6h	; b6b2  A.F.K.P.U.Z._.d.

; ----------------------------------------------------------------------
; DATOS donde_esta_cada_giro: Ocho por ocho: de que lado a que lado
;   0xb6c2..0xb742  (128 bytes)
DATA_donde_esta_cada_giro:
	defb 000h,000h,042h,0b7h,043h,0b7h,045h,0b7h,048h,0b7h,04ch,0b7h,04fh,0b7h,051h,0b7h	; b6c2  ..B.C.E.H.L.O.Q.
	defb 052h,0b7h,000h,000h,053h,0b7h,054h,0b7h,056h,0b7h,059h,0b7h,05dh,0b7h,060h,0b7h	; b6d2  R...S.T.V.Y.].`.
	defb 062h,0b7h,064h,0b7h,000h,000h,065h,0b7h,066h,0b7h,068h,0b7h,06bh,0b7h,06fh,0b7h	; b6e2  b.d...e.f.h.k.o.
	defb 072h,0b7h,075h,0b7h,077h,0b7h,000h,000h,078h,0b7h,079h,0b7h,07bh,0b7h,07eh,0b7h	; b6f2  r.u.w...x.y.{.~.
	defb 082h,0b7h,086h,0b7h,089h,0b7h,08bh,0b7h,000h,000h,08ch,0b7h,08dh,0b7h,08fh,0b7h	; b702  ................
	defb 092h,0b7h,095h,0b7h,099h,0b7h,09ch,0b7h,09eh,0b7h,000h,000h,09fh,0b7h,0a0h,0b7h	; b712  ................
	defb 0a2h,0b7h,0a4h,0b7h,0a7h,0b7h,0abh,0b7h,0aeh,0b7h,0b0h,0b7h,000h,000h,0b1h,0b7h	; b722  ................
	defb 0b2h,0b7h,0b3h,0b7h,0b5h,0b7h,0b8h,0b7h,0bch,0b7h,0bfh,0b7h,0c1h,0b7h,000h,000h	; b732  ................

; ----------------------------------------------------------------------
; DATOS guiones_de_giro: Las figuras intermedias; la ultima lleva el bit 7
;   0xb742..0xb7c2  (128 bytes)
DATA_guiones_de_giro:
	defb 099h,019h,09ah,019h,01ah,09bh,019h,01ah,01bh,09ch,01fh,01eh,09dh,01fh,09eh,09fh	; b742  ................
	defb 098h,09ah,01ah,09bh,01ah,01bh,09ch,01ah,01bh,01ch,09dh,018h,01fh,09eh,018h,09fh	; b752  ................
	defb 019h,098h,099h,09bh,01bh,09ch,01bh,01ch,09dh,01bh,01ch,01dh,09eh,019h,018h,09fh	; b762  ................
	defb 01ah,019h,098h,01ah,099h,09ah,09ch,01ch,09dh,01ch,01dh,09eh,01ch,01dh,01eh,09fh	; b772  ................
	defb 01dh,01eh,01fh,098h,01bh,01ah,099h,01bh,09ah,09bh,09dh,01dh,09eh,01dh,01eh,09fh	; b782  ................
	defb 01eh,01fh,098h,01eh,01fh,018h,099h,01ch,01bh,09ah,01ch,09bh,09ch,09eh,01eh,09fh	; b792  ................
	defb 01fh,098h,01fh,018h,099h,01fh,018h,019h,09ah,01dh,01ch,09bh,01dh,09ch,09dh,09fh	; b7a2  ................
	defb 098h,018h,099h,018h,019h,09ah,018h,019h,01ah,09bh,01eh,01dh,09ch,01eh,09dh,09eh	; b7b2  ................

; ======================================================================
; CODIGO 0xb7c2..0xb93f  (381 bytes)
; ======================================================================


cochero_1:		; Lee el mando del jugador 1 y lleva el coche
	call mando_del_1		;b7c2   ; el que se eligio en el menu
	ld ix,0a83dh		;b7c5   ; la ficha del jugador 1
	jr lleva_el_coche		;b7c9   ; derecha, izquierda, abajo y arriba, sin salirse del camino
cochero_2:		; Lee el mando del jugador 2 y lleva el coche
	call mando_del_2		;b7cb   ; el que se eligio en el menu
	ld ix,0a846h		;b7ce   ; la ficha del jugador 2
lleva_el_coche:		; Derecha, izquierda, abajo y arriba, sin salirse del camino
	ld iy,0a84fh		;b7d2   ; el coche se mueve entero con el cochero
	ld a,e			;b7d6
	and a			;b7d7   ; nada pulsado?
	jr nz,lleva_el_coche_1		;b7d8   ; no: adelante, a 0xB7E0: de frente
	ld a,020h		;b7da   ; la figura del cochero sin hacer nada
	ld (ix+008h),a		;b7dc   ; guarda su figura
	ret			;b7df   ; fin de lleva_el_coche
lleva_el_coche_1:
	ld d,020h		;b7e0   ; de frente
	bit 0,e		;b7e2   ; derecha
	jr z,lleva_el_coche_2		;b7e4   ; si: adelante, a 0xB7F2: izquierda
	ld a,(iy+001h)		;b7e6   ; su columna
	cp 01ch		;b7e9   ; el tope de la derecha, 28
	jr nc,lleva_el_coche_2		;b7eb   ; no: adelante, a 0xB7F2: izquierda
	inc (iy+001h)		;b7ed   ; un paso: cuatro puntos
	ld d,022h		;b7f0   ; arrea a los caballos
lleva_el_coche_2:
	bit 1,e		;b7f2   ; izquierda
	jr z,lleva_el_coche_3		;b7f4   ; si: adelante, a 0xB802: su figura
	ld a,(iy+001h)		;b7f6   ; su columna
	sub 001h		;b7f9   ; hasta la columna 0
	jr c,lleva_el_coche_3		;b7fb   ; si: adelante, a 0xB802: su figura
	ld (iy+001h),a		;b7fd   ; guarda su columna
	ld d,021h		;b800   ; frena
lleva_el_coche_3:
	ld (ix+008h),d		;b802   ; guarda su figura
	bit 2,e		;b805   ; abajo
	jr z,lleva_el_coche_4		;b807   ; si: adelante, a 0xB815: arriba
	ld a,(iy+002h)		;b809   ; su linea
	add a,004h		;b80c   ; cuatro lineas
	cp 050h		;b80e   ; la linea 80 es la ultima
	jr nc,lleva_el_coche_4		;b810   ; no: adelante, a 0xB815: arriba
	ld (iy+002h),a		;b812   ; guarda su linea
lleva_el_coche_4:
	bit 3,e		;b815   ; arriba
	ret z			;b817   ; sale de lleva_el_coche si es cero: arriba
	ld a,(iy+002h)		;b818   ; su linea
	sub 004h		;b81b   ; cuatro lineas
	cp 024h		;b81d   ; la linea 36 es la primera
	ret c			;b81f   ; sale de lleva_el_coche si es menor (la linea 36 es la primera)
	ld (iy+002h),a		;b820   ; guarda su linea
	ret			;b823   ; fin de lleva_el_coche
pistolero_1:		; Lee el mando del jugador 1 y apunta
	call mando_del_1		;b824   ; el que se eligio en el menu
	ld ix,0a83dh		;b827   ; la ficha del jugador 1
	jr apunta		;b82b   ; el arma va hacia donde se empuja el mando
pistolero_2:		; Lee el mando del jugador 2 y apunta
	call mando_del_2		;b82d   ; el que se eligio en el menu
	ld ix,0a846h		;b830   ; la ficha del jugador 2
apunta:		; El arma va hacia donde se empuja el mando
	ld a,e			;b834   ; los cuatro lados y el disparo
	and 01fh		;b835   ; A: solo los bits de 0x1F
	jr nz,apunta_o_dispara		;b837   ; hay algo pulsado
	xor a			;b839   ; ha soltado el disparo
	ld (0a831h),a		;b83a   ; guarda las vueltas que lleva apretado el disparo
apunta_1:
	ld a,(ix+004h)		;b83d   ; hacia donde apunta
	add a,018h		;b840   ; una figura por lado, desde la 24
	ld (ix+008h),a		;b842   ; guarda su figura
	ret			;b845   ; fin de apunta
apunta_o_dispara:		; El disparo primero y la direccion despues
	push af			;b846   ; guarda A y banderas mientras llama a dispara
	bit 4,a		;b847   ; el disparo
	push af			;b849   ; guarda A y banderas mientras llama a dispara
	call nz,dispara		;b84a   ; primero dispara
	pop af			;b84d   ; A y banderas otra vez: ha soltado el disparo
	jr nz,apunta_o_dispara_1		;b84e   ; no: adelante, a 0xB854: hacia donde apunta
	xor a			;b850   ; ha soltado el disparo
	ld (0a831h),a		;b851   ; guarda las vueltas que lleva apretado el disparo
apunta_o_dispara_1:
	ld a,(ix+004h)		;b854   ; hacia donde apunta
	ld c,a			;b857   ; hacia donde apunta, a C
	pop af			;b858   ; A y banderas otra vez: solo la direccion
	and 00fh		;b859   ; solo la direccion
	cp 001h		;b85b   ; derecha
	jr z,apunta_o_dispara_6		;b85d   ; si: adelante, a 0xB88C: 4: derecha
	cp 002h		;b85f   ; izquierda
	jr z,apunta_o_dispara_2		;b861   ; si: adelante, a 0xB87D: 0: izquierda
	cp 004h		;b863   ; abajo
	jr z,apunta_o_dispara_8		;b865   ; si: adelante, a 0xB894: 6: abajo
	cp 005h		;b867   ; abajo y derecha
	jr z,apunta_o_dispara_7		;b869   ; si: adelante, a 0xB890: 5: abajo y derecha
	cp 006h		;b86b   ; abajo e izquierda
	jr z,apunta_o_dispara_9		;b86d   ; si: adelante, a 0xB898: 7: abajo e izquierda
	cp 008h		;b86f   ; arriba
	jr z,apunta_o_dispara_4		;b871   ; si: adelante, a 0xB884: 2: arriba
	cp 009h		;b873   ; arriba y derecha
	jr z,apunta_o_dispara_5		;b875   ; si: adelante, a 0xB888: 3: arriba y derecha
	cp 00ah		;b877   ; arriba e izquierda
	jr z,apunta_o_dispara_3		;b879   ; si: adelante, a 0xB880: 1: arriba e izquierda
	jr apunta_1		;b87b   ; atras, a 0xB83D: hacia donde apunta
apunta_o_dispara_2:
	xor a			;b87d   ; 0: izquierda
	jr apunta_o_dispara_10		;b87e   ; adelante, a 0xB89A: ya apunta hacia alli
apunta_o_dispara_3:
	ld a,001h		;b880   ; 1: arriba e izquierda
	jr apunta_o_dispara_10		;b882   ; adelante, a 0xB89A: ya apunta hacia alli
apunta_o_dispara_4:
	ld a,002h		;b884   ; 2: arriba
	jr apunta_o_dispara_10		;b886   ; adelante, a 0xB89A: ya apunta hacia alli
apunta_o_dispara_5:
	ld a,003h		;b888   ; 3: arriba y derecha
	jr apunta_o_dispara_10		;b88a   ; adelante, a 0xB89A: ya apunta hacia alli
apunta_o_dispara_6:
	ld a,004h		;b88c   ; 4: derecha
	jr apunta_o_dispara_10		;b88e   ; adelante, a 0xB89A: ya apunta hacia alli
apunta_o_dispara_7:
	ld a,005h		;b890   ; 5: abajo y derecha
	jr apunta_o_dispara_10		;b892   ; adelante, a 0xB89A: ya apunta hacia alli
apunta_o_dispara_8:
	ld a,006h		;b894   ; 6: abajo
	jr apunta_o_dispara_10		;b896   ; adelante, a 0xB89A: ya apunta hacia alli
apunta_o_dispara_9:
	ld a,007h		;b898   ; 7: abajo e izquierda
apunta_o_dispara_10:
	cp c			;b89a   ; ya apunta hacia alli?
	jr z,apunta_1		;b89b   ; si: atras, a 0xB83D: hacia donde apunta
	ld (ix+005h),a		;b89d   ; guarda lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	jp empieza_a_girar		;b8a0   ; busca el guion que va de donde apunta a donde quiere apuntar
dispara:		; Una bala por pulsacion; con el disparo apretado, se tumba
	ld a,(0a831h)		;b8a3   ; cuantas vueltas lleva apretado
	inc a			;b8a6   ; las vueltas que lleva apretado el disparo + 1
	ld (0a831h),a		;b8a7   ; guarda las vueltas que lleva apretado el disparo
	cp 003h		;b8aa   ; las vueltas que lleva apretado el disparo: 3?
	ret nc			;b8ac   ; a la tercera no dispara: se tumba, y hay que soltar para volver a disparar
	ld a,(0a82ch)		;b8ad   ; lo que falta para poder disparar otra vez
	and a			;b8b0   ; todavia no ha pasado la espera
	ret nz			;b8b1   ; sale de dispara si no es cero: todavia no ha pasado la espera
	push ix		;b8b2   ; guarda IX mientras llama a prepara_la_voz
	ld iy,0a867h		;b8b4   ; las dos balas de los jugadores
	ld b,002h		;b8b8   ; dos balas a la vez como mucho
dispara_1:
	ld a,(iy+000h)		;b8ba   ; si hay bala
	and a			;b8bd   ; es cero? (si hay bala)
	jr nz,dispara_3		;b8be   ; no: adelante, a 0xB900
	xor a			;b8c0   ; la voz A
	ld de,0e863h		;b8c1   ; el efecto del disparo
	call prepara_la_voz		;b8c4   ; borra la ficha de la voz A y le apunta la partitura DE
	xor a			;b8c7   ; el galope se ha cortado: la vuelta que viene lo arranca otra vez
	ld (0a83ch),a		;b8c8   ; guarda si suena el galope
	ld a,(ix+004h)		;b8cb   ; hacia donde apunta
	ld (iy+004h),a		;b8ce   ; guarda hacia donde va la bala
	ld (iy+000h),007h		;b8d1   ; si hay bala
	ld ix,0a84fh		;b8d5   ; la ficha del coche
	ld a,(ix+001h)		;b8d9   ; su columna
	add a,006h		;b8dc   ; sale seis pasos a la derecha del coche
	ld (iy+001h),a		;b8de   ; guarda la columna de la bala
	ld a,(ix+002h)		;b8e1   ; su linea
	sub 010h		;b8e4   ; 16 lineas mas arriba
	ld (iy+002h),a		;b8e6   ; guarda la linea de la bala
	ld a,(iy+004h)		;b8e9   ; hacia donde va la bala
	cp 004h		;b8ec   ; hacia la derecha sale un poco mas alta
	jr nz,dispara_2		;b8ee   ; no: adelante, a 0xB8F8: cinco vueltas de espera
	ld a,(iy+002h)		;b8f0   ; la linea de la bala
	sub 004h		;b8f3   ; la linea de la bala - 4
	ld (iy+002h),a		;b8f5   ; guarda la linea de la bala
dispara_2:
	pop ix		;b8f8   ; IX otra vez: cinco vueltas de espera
	ld a,005h		;b8fa   ; cinco vueltas de espera
	ld (0a82ch),a		;b8fc   ; guarda lo que falta para poder disparar otra vez
	ret			;b8ff   ; fin de dispara
dispara_3:
	ld de,00005h		;b900   ; 5: para sumarlo
	add iy,de		;b903   ; IY, 5 mas: a lo que sigue
	djnz dispara_1		;b905   ; repite desde 0xB8BA, 2 vueltas: si hay bala
	pop ix		;b907   ; saca IX, que se guardo antes de llegar aqui
	ret			;b909   ; fin de dispara
cambio_de_puesto:		; Con la C, el que se ha quedado solo pasa de las riendas al rifle, o al reves
	push ix		;b90a   ; la ficha del que pregunta
	ld ix,0b93fh		;b90c   ; la tecla C
	ld e,000h		;b910
	ld b,001h		;b912
	call lee_esas_teclas		;b914   ; el teclado siempre, aunque se juegue con joystick
	pop ix		;b917   ; IX otra vez: con los dos vivos no hay cambio
	ld a,e			;b919
	and 001h		;b91a   ; A: solo los bits de 1
	ret z			;b91c   ; sale de cambio_de_puesto si es cero
	push ix		;b91d   ; con los dos vivos no hay cambio: la C es para el que se queda solo
	ld ix,0a83dh		;b91f   ; la ficha del jugador 1
	ld a,(ix+000h)		;b923   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b926   ; es cero? (su oficio)
	jr z,cambio_de_puesto_1		;b927   ; si: adelante, a 0xB936: ocho: cambiando de puesto
	ld ix,0a846h		;b929   ; la ficha del jugador 2
	ld a,(ix+000h)		;b92d   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;b930   ; es cero? (su oficio)
	jr z,cambio_de_puesto_1		;b931   ; si: adelante, a 0xB936: ocho: cambiando de puesto
	pop ix		;b933   ; IX otra vez, como en 0xB91D
	ret			;b935   ; fin de cambio_de_puesto
cambio_de_puesto_1:
	pop ix		;b936   ; saca IX, que se guardo antes de llegar aqui
	ld (ix+005h),008h		;b938   ; ocho: cambiando de puesto
	jp empieza_el_cambio		;b93c   ; de cochero a pistolero o al reves

; ----------------------------------------------------------------------
; DATOS tecla_c: Cambia de puesto al que se queda solo
;   0xb93f..0xb941  (2 bytes)
DATA_tecla_c:
	defb 0f3h,001h	; b93f

; ======================================================================
; CODIGO 0xb941..0xb977  (54 bytes)
; ======================================================================


mando_del_1:		; El que se eligio en el menu
	call lee_el_teclado		;b941   ; espacio, Q, A, O y P, en los bits 4 a 0 de E
	ret			;b944   ; fin de mando_del_1
mando_del_2:		; El que se eligio en el menu
	call lee_el_teclado		;b945   ; espacio, Q, A, O y P, en los bits 4 a 0 de E
	ret			;b948   ; fin de mando_del_2
empieza_el_cambio:		; De cochero a pistolero o al reves
	ld a,(ix+000h)		;b949   ; a que se dedica?
	cp 005h		;b94c   ; el cochero
	jr z,empieza_el_cambio_1		;b94e   ; si: adelante, a 0xB959: columna y figura
	cp 006h		;b950   ; el pistolero
	jr z,empieza_el_cambio_2		;b952   ; si: adelante, a 0xB968: columna y figura
	ld (ix+005h),0ffh		;b954   ; cualquier otra cosa: no hace nada
	ret			;b958   ; fin de empieza_el_cambio
empieza_el_cambio_1:
	ld hl,0b977h		;b959   ; columna y figura, hasta la que lleva el bit 7
	ld (ix+006h),l		;b95c   ; guarda por donde va su guion
	ld (ix+007h),h		;b95f   ; guarda su guion, byte alto
	ld (ix+000h),006h		;b962   ; desde ya es el pistolero
	jr $+57		;b966   ; anda por encima del coche hasta el otro puesto
empieza_el_cambio_2:
	ld hl,0b98bh		;b968   ; columna y figura, hasta la que lleva el bit 7
	ld (ix+006h),l		;b96b   ; guarda por donde va su guion
	ld (ix+007h),h		;b96e   ; guarda su guion, byte alto
	ld (ix+000h),005h		;b971   ; desde ya es el cochero
	jr $+42		;b975   ; anda por encima del coche hasta el otro puesto

; ----------------------------------------------------------------------
; DATOS de_cochero_a_pistolero: Columna y figura, hasta la que lleva el bit 7
;   0xb977..0xb98b  (20 bytes)
DATA_de_cochero_a_pistolero:
	defb 00eh,029h,00dh,02ah,00ch,02bh,00bh,02ah,00ah,029h,009h,02ah,008h,02bh,007h,02ah	; b977  .).*.+.*.).*.+.*
	defb 006h,029h,005h,0aah	; b987

; ----------------------------------------------------------------------
; DATOS de_pistolero_a_cochero: Columna y figura, hasta la que lleva el bit 7
;   0xb98b..0xb99f  (20 bytes)
DATA_de_pistolero_a_cochero:
	defb 005h,026h,006h,027h,007h,028h,008h,027h,009h,026h,00ah,027h,00bh,028h,00ch,027h	; b98b  .&.'.(.'.&.'.(.'
	defb 00dh,026h,00eh,0a7h	; b99b

; ======================================================================
; CODIGO 0xb99f..0xbada  (315 bytes)
; ======================================================================


paso_del_cambio:		; Anda por encima del coche hasta el otro puesto
	xor a			;b99f   ; al cambiar se levanta
	ld (0a831h),a		;b9a0   ; guarda las vueltas que lleva apretado el disparo
	ld iy,0a84fh		;b9a3   ; el coche
	ld b,(iy+001h)		;b9a7   ; su columna
	ld l,(ix+006h)		;b9aa   ; por donde va su guion
	ld h,(ix+007h)		;b9ad   ; su guion, byte alto
	ld a,(hl)			;b9b0   ; lee columna y figura, hasta la que lleva el bit 7
	add a,b			;b9b1   ; el guion cuenta desde el coche
	ld (ix+001h),a		;b9b2   ; guarda su columna
	inc hl			;b9b5   ; HL al byte siguiente de columna y figura
	ld a,(iy+002h)		;b9b6   ; su linea
	sub 018h		;b9b9   ; 24 lineas mas arriba: anda por el techo
	ld (ix+002h),a		;b9bb   ; guarda su linea
	ld a,(hl)			;b9be   ; lee columna y figura, hasta la que lleva el bit 7
	push af			;b9bf   ; guarda A y banderas: hace falta para otra cosa (su figura)
	inc hl			;b9c0   ; HL al byte siguiente de columna y figura
	res 7,a		;b9c1   ; quita el bit 7 de A
	ld (ix+008h),a		;b9c3   ; guarda su figura
	ld (ix+006h),l		;b9c6   ; guarda por donde va su guion
	ld (ix+007h),h		;b9c9   ; guarda su guion, byte alto
	pop af			;b9cc   ; A y banderas otra vez: el bit 7: el ultimo paso
	bit 7,a		;b9cd   ; el bit 7: el ultimo paso
	ret z			;b9cf   ; sale de paso_del_cambio si es cero: el bit 7: el ultimo paso
	ld a,(ix+000h)		;b9d0   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	cp 005h		;b9d3   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta: 5?
	jr z,paso_del_cambio_1		;b9d5   ; si: adelante, a 0xB9DF: la figura de su puesto nuevo
	ld (ix+004h),000h		;b9d7   ; el pistolero empieza mirando a la izquierda
	ld a,018h		;b9db
	jr paso_del_cambio_2		;b9dd   ; adelante, a 0xB9E1: la figura de su puesto nuevo
paso_del_cambio_1:
	ld a,020h		;b9df   ; 0x20, para la figura de su puesto nuevo
paso_del_cambio_2:
	ld (ix+008h),a		;b9e1   ; la figura de su puesto nuevo
	ld (ix+005h),0ffh		;b9e4   ; libre
	ld ix,0a84fh		;b9e8   ; la ficha del coche
	ret			;b9ec   ; fin de paso_del_cambio
mueve_las_balas:		; Las cinco, y las pinta
	ld ix,0a867h		;b9ed   ; las dos nuestras y las tres suyas, seguidas
	ld b,005h		;b9f1   ; cinco
mueve_las_balas_1:
	push bc			;b9f3   ; guarda BC mientras llama a sigue_en_la_ventana y pinta_una_figura
	ld a,(ix+000h)		;b9f4   ; si hay bala
	and a			;b9f7   ; es cero? (si hay bala)
	jr z,mueve_las_balas_10		;b9f8   ; si: adelante, a 0xBA55: cinco bytes por bala
	ld de,00000h		;b9fa   ; de momento, quieta
	ld a,(ix+004h)		;b9fd   ; hacia donde va la bala
	and a			;ba00   ; es cero? (hacia donde va la bala)
	jr z,mueve_las_balas_2		;ba01   ; 0, izquierda
	dec a			;ba03
	jr z,mueve_las_balas_3		;ba04   ; 1, arriba e izquierda
	dec a			;ba06
	jr z,mueve_las_balas_4		;ba07   ; 2, arriba
	dec a			;ba09
	jr z,mueve_las_balas_5		;ba0a   ; 3, arriba y derecha
	dec a			;ba0c
	jr z,mueve_las_balas_6		;ba0d   ; 4, derecha
	dec a			;ba0f
	jr z,mueve_las_balas_7		;ba10   ; 5, abajo y derecha
	dec a			;ba12
	jr z,mueve_las_balas_8		;ba13   ; 6, abajo
	ld e,0fdh		;ba15   ; 7: tres pasos a la izquierda
	ld d,008h		;ba17   ; y ocho lineas hacia abajo
	jr mueve_las_balas_9		;ba19   ; adelante, a 0xBA3B: la columna de la bala
mueve_las_balas_2:
	ld e,0fdh		;ba1b   ; tres pasos: doce puntos
	jr mueve_las_balas_9		;ba1d   ; adelante, a 0xBA3B: la columna de la bala
mueve_las_balas_3:
	ld e,0fdh		;ba1f
	ld d,0f8h		;ba21
	jr mueve_las_balas_9		;ba23   ; adelante, a 0xBA3B: la columna de la bala
mueve_las_balas_4:
	ld d,0f8h		;ba25
	jr mueve_las_balas_9		;ba27   ; adelante, a 0xBA3B: la columna de la bala
mueve_las_balas_5:
	ld e,004h		;ba29   ; cuatro pasos: dieciseis puntos; hacia la derecha van mas deprisa
	ld d,0f8h		;ba2b
	jr mueve_las_balas_9		;ba2d   ; adelante, a 0xBA3B: la columna de la bala
mueve_las_balas_6:
	ld e,004h		;ba2f
	jr mueve_las_balas_9		;ba31   ; adelante, a 0xBA3B: la columna de la bala
mueve_las_balas_7:
	ld e,004h		;ba33
	ld d,008h		;ba35
	jr mueve_las_balas_9		;ba37   ; adelante, a 0xBA3B: la columna de la bala
mueve_las_balas_8:
	ld d,008h		;ba39
mueve_las_balas_9:
	ld a,(ix+001h)		;ba3b   ; la columna de la bala
	add a,e			;ba3e   ; la columna de la bala + E
	ld (ix+001h),a		;ba3f   ; guarda la columna de la bala
	ld c,a			;ba42
	ld a,(ix+002h)		;ba43   ; la linea de la bala
	add a,d			;ba46   ; la linea de la bala + D
	ld (ix+002h),a		;ba47   ; guarda la linea de la bala
	ld b,a			;ba4a
	call sigue_en_la_ventana		;ba4b   ; con acarreo si se ve
	jr nc,mueve_las_balas_11		;ba4e   ; no: adelante, a 0xBA5E: se ha salido
	ld a,02fh		;ba50   ; la figura de la bala
	call pinta_una_figura		;ba52   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
mueve_las_balas_10:
	ld bc,00005h		;ba55   ; cinco bytes por bala
	add ix,bc		;ba58   ; IX, 5 mas: a lo que sigue
	pop bc			;ba5a   ; BC otra vez, como en 0xB9F3
	djnz mueve_las_balas_1		;ba5b   ; repite desde 0xB9F3, 5 vueltas: si hay bala
	ret			;ba5d   ; fin de mueve_las_balas
mueve_las_balas_11:
	ld (ix+000h),000h		;ba5e   ; se ha salido
	jr mueve_las_balas_10		;ba62   ; atras, a 0xBA55: cinco bytes por bala
sigue_en_la_ventana:		; Con acarreo si se ve
	ld a,(ix+001h)		;ba64   ; la columna de la bala
	cp 037h		;ba67   ; la columna 55
	ret nc			;ba69   ; sale de sigue_en_la_ventana si es mayor o igual (la columna 55)
	ld a,(ix+002h)		;ba6a   ; la linea de la bala
	cp 080h		;ba6d   ; la linea 128
	ret			;ba6f   ; sale con las banderas de esa comparacion de sigue_en_la_ventana
azar:		; Del registro R y de lo que haya en la memoria
	push hl			;ba70   ; la direccion se conserva
	ld a,r		;ba71   ; el registro R cambia con cada instruccion
	and 03fh		;ba73   ; un numero al azar: solo los bits de 0x3F
	add a,080h		;ba75   ; un numero al azar + 0x80
	ld h,a			;ba77   ; entre 0x80 y 0xBF
	ld a,r		;ba78   ; otra vez R, que ya es otro
	xor h			;ba7a   ; un numero al azar, comparado, bit a bit, con un numero al azar
	ld l,a			;ba7b   ; para apuntar a un sitio cualquiera entre 0x8000 y 0xBFFF
	ld a,r		;ba7c   ; y R otra vez
	xor (hl)			;ba7e   ; mezclado con lo que haya alli
	pop hl			;ba7f   ; HL otra vez, como en 0xBA70
	ret			;ba80   ; fin de azar
pon_un_bache:		; Una piedra o un hoyo por la derecha, de vez en cuando
	ld a,(0a82bh)		;ba81   ; el camino se ha acabado
	and a			;ba84   ; es cero? (el camino se ha acabado)
	ret nz			;ba85   ; en la posta no hay peligros
	ld a,(0a82dh)		;ba86   ; lo que falta para otro bache
	and a			;ba89   ; es cero? (lo que falta para otro bache)
	jr z,pon_un_bache_1		;ba8a   ; si: adelante, a 0xBA91: en cual de las cuatro columnas del trozo va
	dec a			;ba8c   ; hace poco que ha puesto uno
	ld (0a82dh),a		;ba8d   ; guarda lo que falta para otro bache
	ret			;ba90   ; fin de pon_un_bache
pon_un_bache_1:
	ld a,(0a7f8h)		;ba91   ; en cual de las cuatro columnas del trozo va el decorado
	and a			;ba94   ; es cero? (en cual de las cuatro columnas del trozo va)
	ret nz			;ba95   ; solo cuando el decorado estrena trozo
	call azar		;ba96   ; del registro R y de lo que haya en la memoria
	and 007h		;ba99   ; una de cada ocho veces
	ret nz			;ba9b   ; sale de pon_un_bache si no es cero: una de cada ocho veces
pon_un_bache_2:
	call azar		;ba9c   ; del registro R y de lo que haya en la memoria
	and 00fh		;ba9f   ; una linea de las quince
	jr z,pon_un_bache_2		;baa1   ; si: atras, a 0xBA9C: del registro R y de lo que haya
	ld c,a			;baa3
	call azar		;baa4   ; del registro R y de lo que haya en la memoria
	and 001h		;baa7   ; A: solo los bits de 1
	add a,009h		;baa9   ; de que clase: 9 o 10
	ld l,a			;baab
	ld ix,0a880h		;baac   ; los dos baches
	ld b,002h		;bab0   ; dos como mucho
pon_un_bache_3:
	ld a,(ix+000h)		;bab2   ; si hay bache, y de que clase
	and a			;bab5   ; es cero? (si hay bache, y de que clase)
	jr nz,pon_un_bache_4		;bab6   ; no: adelante, a 0xBAD2
	ld (ix+000h),l		;bab8   ; guarda si hay bache, y de que clase
	ld (ix+001h),038h		;babb   ; por la derecha
	ld a,c			;babf
	dec a			;bac0
	ld e,a			;bac1
	ld d,000h		;bac2   ; D a cero: solo cuenta E
	ld hl,0badah		;bac4   ; quince lineas donde puede salir
	add hl,de			;bac7   ; quince lineas donde puede salir + DE
	ld a,(hl)			;bac8   ; lee quince lineas donde puede salir
	ld (ix+002h),a		;bac9   ; guarda la linea del bache
	ld a,014h		;bacc   ; veinte vueltas sin otro
	ld (0a82dh),a		;bace   ; guarda lo que falta para otro bache
	ret			;bad1   ; fin de pon_un_bache
pon_un_bache_4:
	ld de,00003h		;bad2   ; 3: para sumarlo
	add ix,de		;bad5   ; IX, 3 mas: a lo que sigue
	djnz pon_un_bache_3		;bad7   ; repite desde 0xBAB2, 2 vueltas: si hay bache, y de que clase
	ret			;bad9   ; fin de pon_un_bache

; ----------------------------------------------------------------------
; DATOS lineas_de_los_baches: Quince lineas donde puede salir
;   0xbada..0xbae9  (15 bytes)
DATA_lineas_de_los_baches:
	defb 03ch,040h,044h,048h,04ch,050h,054h,058h,05ch,060h,064h,068h,06ch,070h,074h	; bada  <@DHLPTX\`dhlpt

; ======================================================================
; CODIGO 0xbae9..0xbcfc  (531 bytes)
; ======================================================================


baches_de_detras:		; Los mueve y pinta los que caen detras del coche
	ld ix,0a880h		;bae9   ; los dos baches
	ld b,002h		;baed   ; 2 vueltas
baches_de_detras_1:
	ld a,(ix+000h)		;baef   ; si hay bache, y de que clase
	and a			;baf2   ; es cero? (si hay bache, y de que clase)
	jr z,baches_de_detras_2		;baf3   ; si: adelante, a 0xBB05: los dos baches
	ld a,(ix+001h)		;baf5   ; la columna del bache
	sub 002h		;baf8   ; dos pasos a la izquierda: ocho puntos, lo mismo que el decorado
	ld (ix+001h),a		;bafa   ; guarda la columna del bache
	cp 038h		;bafd   ; se ha salido por la izquierda
	jr c,baches_de_detras_2		;baff   ; si: adelante, a 0xBB05: los dos baches
	ld (ix+000h),000h		;bb01   ; si hay bache, y de que clase, a cero
baches_de_detras_2:
	ld de,00003h		;bb05   ; 3: para sumarlo
	add ix,de		;bb08   ; IX, 3 mas: a lo que sigue
	djnz baches_de_detras_1		;bb0a   ; repite desde 0xBAEF, 2 vueltas: si hay bache, y de que clase
	ld ix,0a880h		;bb0c   ; los dos baches
	ld iy,0a84fh		;bb10   ; la ficha del coche
	ld a,(iy+002h)		;bb14   ; la linea del coche
	add a,03ch		;bb17   ; 60 lineas mas abajo: donde pisan las ruedas
	ld c,a			;bb19   ; la linea del coche, a C
	ld b,002h		;bb1a   ; 2 vueltas
baches_de_detras_3:
	push bc			;bb1c   ; guarda BC mientras llama a pinta_una_figura
	ld a,(ix+000h)		;bb1d   ; si hay bache, y de que clase
	and a			;bb20   ; es cero? (si hay bache, y de que clase)
	jr z,baches_de_detras_6		;bb21   ; si: adelante, a 0xBB3D
	ld a,(ix+002h)		;bb23   ; la linea del bache
	cp c			;bb26   ; la linea del bache, contra la linea del coche
	jr z,baches_de_detras_4		;bb27   ; si: adelante, a 0xBB2B: la columna del bache
	jr nc,baches_de_detras_6		;bb29   ; no: adelante, a 0xBB3D
baches_de_detras_4:
	ld b,a			;bb2b   ; la linea del bache, a B
	ld c,(ix+001h)		;bb2c   ; la columna del bache
	ld a,(ix+000h)		;bb2f   ; si hay bache, y de que clase
	cp 009h		;bb32   ; si hay bache, y de que clase: 9?
	ld a,017h		;bb34   ; 9: el hoyo pequenio
	jr z,baches_de_detras_5		;bb36   ; si: adelante, a 0xBB3A: la A en la columna C
	ld a,016h		;bb38   ; 10: el grande
baches_de_detras_5:
	call pinta_una_figura		;bb3a   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
baches_de_detras_6:
	ld bc,00003h		;bb3d   ; 3: para sumarlo
	add ix,bc		;bb40   ; IX, 3 mas: a lo que sigue
	pop bc			;bb42   ; BC otra vez, como en 0xBB1C
	djnz baches_de_detras_3		;bb43   ; repite desde 0xBB1C, 2 vueltas: si hay bache, y de que clase
	ret			;bb45   ; fin de baches_de_detras
baches_de_delante:		; Los que pasan por delante del coche
	ld ix,0a880h		;bb46   ; los dos baches
	ld iy,0a84fh		;bb4a   ; la ficha del coche
	ld a,(iy+002h)		;bb4e   ; su linea
	add a,03ch		;bb51   ; 60 lineas mas abajo: donde pisan las ruedas
	ld c,a			;bb53   ; su linea, a C
	ld b,002h		;bb54   ; 2 vueltas
baches_de_delante_1:
	push bc			;bb56   ; guarda BC mientras llama a pinta_una_figura
	ld a,(ix+000h)		;bb57   ; si hay bache, y de que clase
	and a			;bb5a   ; es cero? (si hay bache, y de que clase)
	jr z,baches_de_delante_3		;bb5b   ; si: adelante, a 0xBB75
	ld a,(ix+002h)		;bb5d   ; la linea del bache
	cp c			;bb60   ; la linea del bache, contra su linea
	jr c,baches_de_delante_3		;bb61   ; los de mas abajo, por delante
	ld b,a			;bb63   ; la linea del bache, a B
	ld c,(ix+001h)		;bb64   ; la columna del bache
	ld a,(ix+000h)		;bb67   ; si hay bache, y de que clase
	cp 009h		;bb6a   ; si hay bache, y de que clase: 9?
	ld a,017h		;bb6c
	jr z,baches_de_delante_2		;bb6e   ; si: adelante, a 0xBB72: la A en la columna C
	ld a,016h		;bb70
baches_de_delante_2:
	call pinta_una_figura		;bb72   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
baches_de_delante_3:
	ld bc,00003h		;bb75   ; 3: para sumarlo
	add ix,bc		;bb78   ; IX, 3 mas: a lo que sigue
	pop bc			;bb7a   ; BC otra vez, como en 0xBB56
	djnz baches_de_delante_1		;bb7b   ; repite desde 0xBB56, 2 vueltas: si hay bache, y de que clase
	ret			;bb7d   ; fin de baches_de_delante
pon_un_bandido:		; Por la derecha, si el trozo que entra deja sitio: arena o el costado de una casa
	ld a,(0a82eh)		;bb7e   ; lo que falta para otro bandido
	and a			;bb81   ; es cero? (lo que falta para otro bandido)
	jr z,pon_un_bandido_1		;bb82   ; si: adelante, a 0xBB89: en cual de las cuatro columnas del trozo va
	dec a			;bb84   ; hace poco que ha salido otro
	ld (0a82eh),a		;bb85   ; guarda lo que falta para otro bandido
	ret			;bb88   ; fin de pon_un_bandido
pon_un_bandido_1:
	ld a,(0a7f8h)		;bb89   ; en cual de las cuatro columnas del trozo va el decorado
	and a			;bb8c   ; es cero? (en cual de las cuatro columnas del trozo va)
	cp 001h		;bb8d   ; 1?
	ret nz			;bb8f   ; solo cuando el decorado estrena columna
	ld hl,(0a801h)		;bb90   ; por que trozo de la pantalla va
	ld b,00fh		;bb93   ; quince trozos mas alla: el que esta entrando por la derecha
pon_un_bandido_2:
	bit 7,(hl)		;bb95   ; bit 7 de por que trozo de la pantalla va?
	jr nz,pon_un_bandido_3		;bb97   ; si: adelante, a 0xBB9E: y si se acaba la pantalla
	inc hl			;bb99   ; HL al byte siguiente de por que trozo de la pantalla va
	djnz pon_un_bandido_2		;bb9a   ; repite desde 0xBB95, 15 vueltas
	jr pon_un_bandido_4		;bb9c   ; adelante, a 0xBBA3: 13: arena sin nada
pon_un_bandido_3:
	call pantalla_siguiente		;bb9e   ; y si se acaba la pantalla, sigue por la que viene
	djnz pon_un_bandido_2		;bba1   ; repite desde 0xBB95, 15 vueltas
pon_un_bandido_4:
	ld a,(hl)			;bba3   ; lee el byte que toca: 13: arena sin nada
	cp 00dh		;bba4   ; 13: arena sin nada
	jr z,pon_un_bandido_5		;bba6   ; si: adelante, a 0xBBB1: dos clases: 11 y 12
	cp 027h		;bba8   ; 39: la sombra del costado de una casa
	jr z,pon_un_bandido_5		;bbaa   ; si: adelante, a 0xBBB1: dos clases: 11 y 12
	cp 031h		;bbac   ; 49: la de una casa blanca
	jr z,pon_un_bandido_5		;bbae   ; si: adelante, a 0xBBB1: dos clases: 11 y 12
	ret			;bbb0   ; fin de pon_un_bandido
pon_un_bandido_5:
	call azar		;bbb1   ; dos clases: 11 y 12
	and 001h		;bbb4   ; A: solo los bits de 1
	ld l,00bh		;bbb6   ; 0x0B, para si hay bandido, y de que clase
	add a,l			;bbb8   ; A + 0x0B
	ld l,a			;bbb9
	ld ix,0a886h		;bbba   ; la ficha del bandido
	ld a,(ix+000h)		;bbbe   ; si hay bandido, y de que clase
	and a			;bbc1   ; es cero? (si hay bandido, y de que clase)
	ret nz			;bbc2   ; sale de pon_un_bandido si no es cero: si hay bandido, y de que clase
	ld (ix+000h),l		;bbc3   ; guarda si hay bandido, y de que clase
	ld (ix+001h),038h		;bbc6   ; por la derecha
	ld (ix+002h),028h		;bbca   ; a la altura de la acera
	call azar		;bbce   ; del registro R y de lo que haya en la memoria
	and 00fh		;bbd1   ; A: solo los bits de 0x0F
	ld (ix+003h),a		;bbd3   ; guarda lo que le falta para disparar
	ld a,014h		;bbd6   ; veinte vueltas sin otro
	ld (0a82eh),a		;bbd8   ; guarda lo que falta para otro bandido
	ret			;bbdb   ; fin de pon_un_bandido
bandido_de_a_pie:		; Se queda atras con el decorado y dispara
	ld a,(0a82bh)		;bbdc   ; el camino se ha acabado
	and a			;bbdf   ; es cero? (el camino se ha acabado)
	ret nz			;bbe0   ; sale de bandido_de_a_pie si no es cero: el camino se ha acabado
	ld ix,0a886h		;bbe1   ; la ficha del bandido
	ld a,(ix+000h)		;bbe5   ; si hay bandido, y de que clase
	and a			;bbe8   ; es cero? (si hay bandido, y de que clase)
	ret z			;bbe9   ; sale de bandido_de_a_pie si es cero: si hay bandido, y de que clase
	ld iy,0a84fh		;bbea   ; la ficha del coche
	ld a,(iy+001h)		;bbee   ; su columna
	add a,009h		;bbf1   ; nueve pasos a la derecha: el centro del coche
	ld c,a			;bbf3   ; su columna, a C
	ld a,(ix+001h)		;bbf4   ; la columna del bandido
	sub 002h		;bbf7   ; ocho puntos por vuelta: va clavado al decorado
	ld (ix+001h),a		;bbf9   ; guarda la columna del bandido
	cp 038h		;bbfc   ; la columna del bandido: 0x38?
	jr c,bandido_de_a_pie_1		;bbfe   ; si: adelante, a 0xBC05: las tres figuras de uno
	ld (ix+000h),000h		;bc00   ; si hay bandido, y de que clase, a cero
	ret			;bc04   ; fin de bandido_de_a_pie
bandido_de_a_pie_1:
	ld b,000h		;bc05   ; las tres figuras de uno
	ld a,(ix+000h)		;bc07   ; si hay bandido, y de que clase
	cp 00bh		;bc0a   ; si hay bandido, y de que clase: 0x0B?
	jr z,bandido_de_a_pie_2		;bc0c   ; si: adelante, a 0xBC10: la columna del bandido
	ld b,003h		;bc0e   ; y las tres del otro
bandido_de_a_pie_2:
	ld a,(ix+001h)		;bc10   ; la columna del bandido
	cp c			;bc13   ; la columna del bandido, contra su columna
	jr z,bandido_de_a_pie_3		;bc14   ; si: adelante, a 0xBC1F: lo tiene justo debajo: 6
	jr c,bandido_de_a_pie_4		;bc16   ; si: adelante, a 0xBC28: el coche queda a la derecha
	ld a,b			;bc18   ; el coche ha quedado a la izquierda
	ld (ix+004h),007h		;bc19   ; 7: abajo e izquierda
	jr bandido_de_a_pie_5		;bc1d   ; adelante, a 0xBC2F: la columna del bandido
bandido_de_a_pie_3:
	ld a,001h		;bc1f
	add a,b			;bc21   ; A + y las tres del otro
	ld (ix+004h),006h		;bc22   ; lo tiene justo debajo: 6
	jr bandido_de_a_pie_5		;bc26   ; adelante, a 0xBC2F: la columna del bandido
bandido_de_a_pie_4:
	ld a,002h		;bc28
	add a,b			;bc2a   ; A + y las tres del otro
	ld (ix+004h),005h		;bc2b   ; el coche queda a la derecha: 5, abajo y derecha
bandido_de_a_pie_5:
	ld c,(ix+001h)		;bc2f   ; la columna del bandido
	ld b,(ix+002h)		;bc32   ; la linea del bandido
	call pinta_una_figura		;bc35   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	ld a,(ix+003h)		;bc38   ; lo que le falta para disparar
	and a			;bc3b   ; es cero? (lo que le falta para disparar)
	jr z,bandido_de_a_pie_6		;bc3c   ; si: adelante, a 0xBC42: si hay sitio para otra bala
	dec (ix+003h)		;bc3e   ; lo que le falta para disparar, uno menos
	ret			;bc41   ; fin de bandido_de_a_pie
bandido_de_a_pie_6:
	call dispara_el_bandido		;bc42   ; si hay sitio para otra bala
	call azar		;bc45   ; del registro R y de lo que haya en la memoria
	and 00fh		;bc48   ; A: solo los bits de 0x0F
	add a,00fh		;bc4a   ; de 15 a 30 vueltas hasta el siguiente
	ld (ix+003h),a		;bc4c   ; guarda lo que le falta para disparar
	ret			;bc4f   ; fin de bandido_de_a_pie
dispara_el_bandido:		; Si hay sitio para otra bala
	ld iy,0a871h		;bc50   ; las tres balas de los enemigos
	ld b,003h		;bc54   ; tres balas suyas a la vez como mucho
dispara_el_bandido_1:
	ld a,(iy+000h)		;bc56   ; si hay bala
	and a			;bc59   ; es cero? (si hay bala)
	jr nz,dispara_el_bandido_2		;bc5a   ; no: adelante, a 0xBC82
	xor a			;bc5c   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,0e863h		;bc5d   ; el mismo efecto que nuestro disparo
	call prepara_la_voz		;bc60   ; borra la ficha de la voz A y le apunta la partitura DE
	xor a			;bc63   ; A a cero, para si suena el galope
	ld (0a83ch),a		;bc64   ; guarda si suena el galope
	ld a,(ix+004h)		;bc67   ; hacia donde dispara
	ld (iy+004h),a		;bc6a   ; guarda hacia donde va la bala
	ld (iy+000h),008h		;bc6d   ; si hay bala: 8
	ld a,(ix+001h)		;bc71   ; la columna del bandido
	add a,002h		;bc74   ; la columna del bandido + 2
	ld (iy+001h),a		;bc76   ; guarda la columna de la bala
	ld a,(ix+002h)		;bc79   ; la linea del bandido
	add a,008h		;bc7c   ; la linea del bandido + 8
	ld (iy+002h),a		;bc7e   ; guarda la linea de la bala
	ret			;bc81   ; fin de dispara_el_bandido
dispara_el_bandido_2:
	ld de,00005h		;bc82   ; 5: para sumarlo
	add iy,de		;bc85   ; IY, 5 mas: a lo que sigue
	djnz dispara_el_bandido_1		;bc87   ; repite desde 0xBC56, 3 vueltas: si hay bala
	ret			;bc89   ; fin de dispara_el_bandido
pon_un_jinete:		; El primero, por la izquierda
	ld a,(0a82bh)		;bc8a   ; el camino se ha acabado
	and a			;bc8d   ; es cero? (el camino se ha acabado)
	ret nz			;bc8e   ; sale de pon_un_jinete si no es cero: el camino se ha acabado
	ld a,(0a82fh)		;bc8f   ; lo que falta para otro jinete 1
	and a			;bc92   ; es cero? (lo que falta para otro jinete 1)
	jr z,pon_un_jinete_1		;bc93   ; si: adelante, a 0xBC9A: del registro R y de lo que haya
	dec a			;bc95   ; hace poco que ha salido otro
	ld (0a82fh),a		;bc96   ; guarda lo que falta para otro jinete 1
	ret			;bc99   ; fin de pon_un_jinete
pon_un_jinete_1:
	call azar		;bc9a   ; del registro R y de lo que haya en la memoria
	and 00fh		;bc9d   ; A: solo los bits de 0x0F
	ret nz			;bc9f   ; una de cada dieciseis vueltas
pon_un_jinete_2:
	call azar		;bca0   ; del registro R y de lo que haya en la memoria
	and 00fh		;bca3   ; A: solo los bits de 0x0F
	jr z,pon_un_jinete_2		;bca5   ; si: atras, a 0xBCA0: del registro R y de lo que haya
	dec a			;bca7
	ld c,a			;bca8
	ld ix,0a88bh		;bca9   ; la ficha del jinete 1
	ld b,001h		;bcad   ; solo uno
pon_un_jinete_3:
	ld a,(ix+000h)		;bcaf   ; si hay jinete
	and a			;bcb2   ; es cero? (si hay jinete)
	jr nz,pon_un_jinete_4		;bcb3   ; no: adelante, a 0xBCF4
	ld (ix+000h),00eh		;bcb5   ; si hay jinete: 0x0E
	ld (ix+001h),0f8h		;bcb9   ; por la izquierda: ocho pasos antes del canto
	ld e,c			;bcbd
	ld d,000h		;bcbe   ; D a cero: solo cuenta E
	ld hl,0bcfch		;bcc0   ; quince lineas donde puede salir
	add hl,de			;bcc3   ; quince lineas donde puede salir + DE
	ld a,(hl)			;bcc4   ; lee quince lineas donde puede salir
	ld (ix+002h),a		;bcc5   ; guarda la linea del jinete
	ld (ix+003h),000h		;bcc8   ; el paso del caballo, a cero
	call azar		;bccc   ; del registro R y de lo que haya en la memoria
	and 00fh		;bccf   ; A: solo los bits de 0x0F
	ld (ix+005h),a		;bcd1   ; lo que tarda en disparar
	ld (ix+007h),000h		;bcd4   ; si va muerto, a cero
	ld (ix+008h),009h		;bcd8   ; la figura del hombre: 9
	ld (ix+009h),000h		;bcdc   ; avanza
	ld (ix+00ah),000h		;bce0   ; sin uso, a cero
	call azar		;bce4   ; del registro R y de lo que haya en la memoria
	and 03fh		;bce7   ; A: solo los bits de 0x3F
	add a,040h		;bce9   ; A + 0x40
	ld (ix+00bh),a		;bceb   ; de 64 a 127 vueltas antes de retirarse
	ld a,014h		;bcee   ; 0x14, para lo que falta para otro jinete 1
	ld (0a82fh),a		;bcf0   ; guarda lo que falta para otro jinete 1
	ret			;bcf3   ; fin de pon_un_jinete
pon_un_jinete_4:
	ld de,0000ch		;bcf4   ; 12: para sumarlo
	add ix,de		;bcf7   ; IX, 12 mas: a lo que sigue
	djnz pon_un_jinete_3		;bcf9   ; repite desde 0xBCAF, 1 vueltas: si hay jinete
	ret			;bcfb   ; fin de pon_un_jinete

; ----------------------------------------------------------------------
; DATOS lineas_del_jinete_1: Quince lineas donde puede salir
;   0xbcfc..0xbd0b  (15 bytes)
DATA_lineas_del_jinete_1:
	defb 01ch,020h,024h,028h,02ch,030h,034h,038h,03ch,040h,044h,048h,04ch,050h,054h	; bcfc  . $(,048<@DHLPT

; ======================================================================
; CODIGO 0xbd0b..0xbeea  (479 bytes)
; ======================================================================


jinete_1:		; Avanza, se retira, dispara, y se pinta si va detras del coche
	ld iy,0a84fh		;bd0b   ; la ficha del coche
	ld ix,0a88bh		;bd0f   ; la ficha del jinete 1
	ld a,(ix+000h)		;bd13   ; si hay jinete
	and a			;bd16   ; es cero? (si hay jinete)
	ret z			;bd17   ; sale de jinete_1 si es cero: si hay jinete
	call aparta_al_jinete		;bd18   ; que no se meta en el coche
	ld a,(ix+007h)		;bd1b   ; si va muerto
	and a			;bd1e   ; es cero? (si va muerto)
	jp nz,jinete_1_17		;bd1f   ; no: adelante, a 0xBDD1: la ficha del jinete 1
	ld a,(ix+00bh)		;bd22   ; lo que aguanta antes de retirarse
	and a			;bd25   ; es cero? (lo que aguanta antes de retirarse)
	jr nz,jinete_1_1		;bd26   ; no: adelante, a 0xBD2E: lo que aguanta antes de retirarse, uno menos
	ld (ix+009h),001h		;bd28   ; se cansa: se retira
	jr jinete_1_2		;bd2c   ; adelante, a 0xBD31: si se retira
jinete_1_1:
	dec (ix+00bh)		;bd2e   ; lo que aguanta antes de retirarse, uno menos
jinete_1_2:
	ld a,(ix+009h)		;bd31   ; si se retira
	and a			;bd34   ; es cero? (si se retira)
	jr nz,jinete_1_3		;bd35   ; no: adelante, a 0xBD47: un paso hacia atras
	ld a,(ix+006h)		;bd37   ; se mueve una vuelta de cada dos
	xor 001h		;bd3a   ; se mueve una vuelta de cada dos, con los bits de 1 del reves
	ld (ix+006h),a		;bd3c   ; guarda una vuelta si y otra no
	jp z,jinete_1_15		;bd3f   ; si: adelante, a 0xBDC5: el paso del caballo
	inc (ix+001h)		;bd42   ; un paso hacia delante
	jr jinete_1_4		;bd45   ; adelante, a 0xBD4A: se ha salido por la izquierda
jinete_1_3:
	dec (ix+001h)		;bd47   ; un paso hacia atras
jinete_1_4:
	ld a,(ix+001h)		;bd4a   ; se ha salido por la izquierda?
	cp 037h		;bd4d   ; se ha salido por la izquierda: 0x37?
	jr c,jinete_1_5		;bd4f   ; si: adelante, a 0xBD57: la columna del jinete
	cp 0f8h		;bd51   ; se ha salido por la izquierda: 0xF8?
	jr nc,jinete_1_5		;bd53   ; no: adelante, a 0xBD57: la columna del jinete
	jr jinete_1_9		;bd55   ; adelante, a 0xBD83: si hay jinete, a cero
jinete_1_5:
	ld a,(ix+001h)		;bd57   ; la columna del jinete
	cp 01eh		;bd5a   ; no adelanta la columna 30
	jr c,jinete_1_7		;bd5c   ; si: adelante, a 0xBD69: su columna
	cp 0f8h		;bd5e   ; la columna del jinete: 0xF8?
	jr nc,jinete_1_6		;bd60   ; no: adelante, a 0xBD68: su columna
	ld (ix+001h),01dh		;bd62   ; la columna del jinete: 0x1D
	jr jinete_1_7		;bd66   ; adelante, a 0xBD69: su columna
jinete_1_6:
	xor a			;bd68   ; A a cero, y sin acarreo
jinete_1_7:
	ld b,a			;bd69
	ld a,(iy+001h)		;bd6a   ; su columna
	add a,002h		;bd6d   ; dos pasos por delante del coche
	cp b			;bd6f   ; su columna, contra B
	jr nc,jinete_1_8		;bd70   ; no: adelante, a 0xBD78: la columna del jinete
	dec (ix+001h)		;bd72   ; los ha pasado: afloja el doble
	dec (ix+001h)		;bd75   ; la columna del jinete, uno menos
jinete_1_8:
	ld a,(ix+001h)		;bd78   ; la columna del jinete
	cp 037h		;bd7b   ; la columna del jinete: 0x37?
	jr c,jinete_1_10		;bd7d   ; si: adelante, a 0xBD88: lo que le falta para disparar
	cp 0f8h		;bd7f   ; la columna del jinete: 0xF8?
	jr nc,jinete_1_10		;bd81   ; no: adelante, a 0xBD88: lo que le falta para disparar
jinete_1_9:
	ld (ix+000h),000h		;bd83   ; si hay jinete, a cero
	ret			;bd87   ; fin de jinete_1
jinete_1_10:
	ld a,(ix+005h)		;bd88   ; lo que le falta para disparar
	and a			;bd8b   ; es cero? (lo que le falta para disparar)
	jr z,jinete_1_11		;bd8c   ; si: adelante, a 0xBD97: del registro R y de lo que haya
	dec (ix+005h)		;bd8e   ; lo que le falta para disparar, uno menos
	ld (ix+008h),00ah		;bd91   ; mientras espera, la figura con el arma levantada
	jr jinete_1_15		;bd95   ; adelante, a 0xBDC5: el paso del caballo
jinete_1_11:
	call azar		;bd97   ; del registro R y de lo que haya en la memoria
	and 00fh		;bd9a   ; A: solo los bits de 0x0F
	add a,00fh		;bd9c   ; de 15 a 30 vueltas hasta el siguiente
	ld (ix+005h),a		;bd9e   ; guarda lo que le falta para disparar
	ld a,(iy+002h)		;bda1   ; su linea
	ld b,(ix+002h)		;bda4   ; la linea del jinete
	cp b			;bda7   ; a que altura va el coche
	jr z,jinete_1_13		;bda8   ; si: adelante, a 0xBDB8: 4: derecha
	jr c,jinete_1_12		;bdaa   ; si: adelante, a 0xBDB2: 3: arriba y derecha
	ld b,005h		;bdac   ; 5: abajo y derecha
	ld a,00ch		;bdae   ; la figura que dispara hacia abajo
	jr jinete_1_14		;bdb0   ; adelante, a 0xBDBC: hacia donde dispara
jinete_1_12:
	ld b,003h		;bdb2   ; 3: arriba y derecha
	ld a,00dh		;bdb4   ; la figura que dispara hacia arriba
	jr jinete_1_14		;bdb6   ; adelante, a 0xBDBC: hacia donde dispara
jinete_1_13:
	ld b,004h		;bdb8   ; 4: derecha
	ld a,00ah		;bdba   ; la figura que dispara de frente
jinete_1_14:
	ld (ix+004h),b		;bdbc   ; guarda hacia donde dispara
	ld (ix+008h),a		;bdbf   ; guarda la figura del hombre
	call dispara_el_jinete		;bdc2   ; si hay sitio para otra bala
jinete_1_15:
	ld a,(ix+003h)		;bdc5   ; el paso del caballo
	inc a			;bdc8   ; el paso del caballo + 1
	cp 003h		;bdc9   ; tres pasos de galope
	jr c,jinete_1_16		;bdcb   ; si: adelante, a 0xBDCE: el paso del caballo
	xor a			;bdcd   ; A a cero, para el paso del caballo
jinete_1_16:
	ld (ix+003h),a		;bdce   ; guarda el paso del caballo
jinete_1_17:
	ld ix,0a88bh		;bdd1   ; la ficha del jinete 1
	ld a,(iy+002h)		;bdd5   ; su linea
	add a,018h		;bdd8   ; 24 lineas mas abajo que el coche
	ld c,a			;bdda   ; su linea, a C
	ld b,001h		;bddb   ; 1 vueltas
jinete_1_18:
	push bc			;bddd   ; guarda BC: hace falta para otra cosa (si hay jinete)
	ld a,(ix+000h)		;bdde   ; si hay jinete
	and a			;bde1   ; es cero? (si hay jinete)
	jr z,jinete_1_20		;bde2   ; si: adelante, a 0xBE14
	ld a,(ix+002h)		;bde4   ; la linea del jinete
	cp c			;bde7   ; la linea del jinete, contra su linea
	jr nc,jinete_1_20		;bde8   ; va por delante: se pinta luego
	ld b,a			;bdea   ; la linea del jinete, a B
	ld a,(ix+007h)		;bdeb   ; si va muerto
	and a			;bdee   ; es cero? (si va muerto)
	jr z,jinete_1_19		;bdef   ; muerto: el caballo sigue solo
	pop bc			;bdf1   ; BC otra vez, como en 0xBDDD
	jp jinete_muerto		;bdf2   ; el hombre cae y el caballo se escapa hacia delante
jinete_1_19:
	ld c,(ix+001h)		;bdf5   ; la columna del jinete
	ld a,(ix+003h)		;bdf8   ; el paso del caballo
	ld hl,0bfefh		;bdfb   ; las figuras del galope del jinete
	ld e,a			;bdfe   ; el paso del caballo, a E
	ld d,000h		;bdff   ; D a cero: solo cuenta E
	add hl,de			;be01   ; las figuras del galope del jinete + DE
	ld a,(hl)			;be02   ; lee las figuras del galope del jinete
	push bc			;be03   ; guarda BC mientras llama a pinta_una_figura
	call pinta_una_figura		;be04   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	pop bc			;be07   ; primero el caballo
	inc c			;be08   ; y el hombre, dos pasos a la derecha
	inc c			;be09
	ld a,b			;be0a
	sub 008h		;be0b   ; ocho lineas mas arriba
	ld b,a			;be0d
	ld a,(ix+008h)		;be0e   ; la figura del hombre
	call pinta_una_figura		;be11   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
jinete_1_20:
	ld bc,0000ch		;be14   ; 12: para sumarlo
	add ix,bc		;be17   ; IX, 12 mas: a lo que sigue
	pop bc			;be19   ; saca BC, que se guardo antes de llegar aqui
	djnz jinete_1_18		;be1a   ; repite desde 0xBDDD, 1 vueltas: si hay jinete
	ret			;be1c   ; fin de jinete_1
jinete_1_delante:		; Se pinta si va mas abajo que el coche
	ld iy,0a84fh		;be1d   ; la ficha del coche
	ld ix,0a88bh		;be21   ; la ficha del jinete 1
	ld a,(iy+002h)		;be25   ; su linea
	add a,018h		;be28   ; 24 lineas mas abajo que el coche
	ld c,a			;be2a   ; su linea, a C
	ld b,001h		;be2b   ; 1 vueltas
jinete_1_delante_1:
	push bc			;be2d   ; guarda BC: hace falta para otra cosa (si hay jinete)
	ld a,(ix+000h)		;be2e   ; si hay jinete
	and a			;be31   ; es cero? (si hay jinete)
	jr z,jinete_1_delante_3		;be32   ; si: adelante, a 0xBE6A
	ld a,(ix+002h)		;be34   ; la linea del jinete
	cp c			;be37   ; la linea del jinete, contra su linea
	jr c,jinete_1_delante_3		;be38   ; va por detras: ya esta pintado
	ld b,a			;be3a   ; la linea del jinete, a B
	ld a,(ix+007h)		;be3b   ; si va muerto
	and a			;be3e   ; es cero? (si va muerto)
	jr z,jinete_1_delante_2		;be3f   ; si: adelante, a 0xBE45: la columna del jinete
	pop bc			;be41   ; BC otra vez, como en 0xBE2D
	jp jinete_muerto		;be42   ; el hombre cae y el caballo se escapa hacia delante
jinete_1_delante_2:
	ld c,(ix+001h)		;be45   ; la columna del jinete
	ld a,(ix+003h)		;be48   ; el paso del caballo
	ld hl,0bfefh		;be4b   ; las figuras del galope del jinete
	ld e,a			;be4e   ; el paso del caballo, a E
	ld d,000h		;be4f   ; D a cero: solo cuenta E
	add hl,de			;be51   ; las figuras del galope del jinete + DE
	ld a,(hl)			;be52   ; lee las figuras del galope del jinete
	push bc			;be53   ; guarda BC mientras llama a pinta_una_figura
	call pinta_una_figura		;be54   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	pop bc			;be57   ; BC otra vez: si va muerto
	ld a,(ix+007h)		;be58   ; si va muerto
	and a			;be5b   ; es cero? (si va muerto)
	jr nz,jinete_1_delante_3		;be5c   ; no: adelante, a 0xBE6A
	inc c			;be5e
	inc c			;be5f
	ld a,b			;be60
	sub 008h		;be61   ; A - 8
	ld b,a			;be63
	ld a,(ix+008h)		;be64   ; la figura del hombre
	call pinta_una_figura		;be67   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
jinete_1_delante_3:
	ld bc,0000ch		;be6a   ; 12: para sumarlo
	add ix,bc		;be6d   ; IX, 12 mas: a lo que sigue
	pop bc			;be6f   ; saca BC, que se guardo antes de llegar aqui
	djnz jinete_1_delante_1		;be70   ; repite desde 0xBE2D, 1 vueltas: si hay jinete
	ret			;be72   ; fin de jinete_1_delante
pon_otro_jinete:		; El segundo, que cruza de lado a lado
	ld a,(0a82bh)		;be73   ; el camino se ha acabado
	and a			;be76   ; es cero? (el camino se ha acabado)
	ret nz			;be77   ; sale de pon_otro_jinete si no es cero: el camino se ha acabado
	ld a,(0a830h)		;be78   ; lo que falta para otro jinete 2
	and a			;be7b   ; es cero? (lo que falta para otro jinete 2)
	jr z,pon_otro_jinete_1		;be7c   ; si: adelante, a 0xBE83: del registro R y de lo que haya
	dec a			;be7e
	ld (0a830h),a		;be7f   ; guarda lo que falta para otro jinete 2
	ret			;be82   ; fin de pon_otro_jinete
pon_otro_jinete_1:
	call azar		;be83   ; del registro R y de lo que haya en la memoria
	and 01fh		;be86   ; una de cada 32 vueltas
	ret nz			;be88   ; sale de pon_otro_jinete si no es cero: una de cada 32 vueltas
pon_otro_jinete_2:
	call azar		;be89   ; del registro R y de lo que haya en la memoria
	and 00fh		;be8c   ; A: solo los bits de 0x0F
	jr z,pon_otro_jinete_2		;be8e   ; si: atras, a 0xBE89: del registro R y de lo que haya
	dec a			;be90
	ld c,a			;be91
	ld ix,0a897h		;be92   ; la ficha del jinete 2
	ld a,(ix+000h)		;be96   ; si hay jinete
	and a			;be99   ; es cero? (si hay jinete)
	ret nz			;be9a   ; solo uno
	ld (ix+000h),00eh		;be9b   ; si hay jinete: 0x0E
	ld (ix+001h),0f8h		;be9f   ; por la izquierda
	ld e,c			;bea3
	ld d,000h		;bea4   ; D a cero: solo cuenta E
	ld hl,0beeah		;bea6   ; quince lineas, las mismas
	add hl,de			;bea9   ; quince lineas, las mismas + DE
	ld a,(hl)			;beaa   ; lee quince lineas, las mismas
	ld (ix+002h),a		;beab   ; guarda la linea del jinete
	ld (ix+003h),000h		;beae   ; el paso del caballo, a cero
	ld iy,0a88bh		;beb2   ; la ficha del jinete 1
	ld a,(iy+000h)		;beb6   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;beb9   ; es cero? (su oficio)
	jr z,pon_otro_jinete_3		;beba   ; si: adelante, a 0xBEC2: del registro R y de lo que haya
	ld c,(iy+002h)		;bebc   ; su linea
	cp c			;bebf   ; no en la misma linea que el jinete 1
	jr z,pon_otro_jinete_2		;bec0   ; si: atras, a 0xBE89: del registro R y de lo que haya
pon_otro_jinete_3:
	call azar		;bec2   ; del registro R y de lo que haya en la memoria
	and 00fh		;bec5   ; A: solo los bits de 0x0F
	ld (ix+005h),a		;bec7   ; guarda lo que le falta para disparar
	ld (ix+007h),000h		;beca   ; si va muerto, a cero
	ld (ix+008h),009h		;bece   ; la figura del hombre: 9
	ld (ix+009h),000h		;bed2   ; si se retira, a cero
	ld (ix+00ah),000h		;bed6   ; sin uso, a cero
	call azar		;beda   ; del registro R y de lo que haya en la memoria
	and 01fh		;bedd   ; A: solo los bits de 0x1F
	add a,040h		;bedf   ; A + 0x40
	ld (ix+00bh),a		;bee1   ; guarda lo que aguanta antes de retirarse
	ld a,03ch		;bee4   ; sesenta vueltas sin otro
	ld (0a830h),a		;bee6   ; guarda lo que falta para otro jinete 2
	ret			;bee9   ; fin de pon_otro_jinete

; ----------------------------------------------------------------------
; DATOS lineas_del_jinete_2: Quince lineas, las mismas; con este azar solo
;   sale la duodecima
;   0xbeea..0xbef9  (15 bytes)
DATA_lineas_del_jinete_2:
	defb 01ch,020h,024h,028h,02ch,030h,034h,038h,03ch,040h,044h,048h,04ch,050h,054h	; beea  . $(,048<@DHLPT

; ======================================================================
; CODIGO 0xbef9..0xbfef  (246 bytes)
; ======================================================================


jinete_2:		; Cruza la ventana disparando, y se pinta si va detras del coche
	ld iy,0a84fh		;bef9   ; la ficha del coche
	ld ix,0a897h		;befd   ; la ficha del jinete 2
	ld a,(ix+000h)		;bf01   ; si hay jinete
	and a			;bf04   ; es cero? (si hay jinete)
	ret z			;bf05   ; sale de jinete_2 si es cero: si hay jinete
	call aparta_al_jinete		;bf06   ; que no se meta en el coche
	ld a,(ix+007h)		;bf09   ; si va muerto
	and a			;bf0c   ; es cero? (si va muerto)
	jp nz,jinete_2_8		;bf0d   ; no: adelante, a 0xBF75: la ficha del jinete 2
	ld a,(ix+006h)		;bf10   ; una vuelta si y otra no
	xor 001h		;bf13   ; se mueve una vuelta de cada dos
	ld (ix+006h),a		;bf15   ; guarda una vuelta si y otra no
	jp z,jinete_2_6		;bf18   ; si: adelante, a 0xBF69: el paso del caballo
	inc (ix+001h)		;bf1b   ; un paso hacia delante, y nunca se retira
	ld a,(ix+001h)		;bf1e   ; la columna del jinete
	cp 037h		;bf21   ; ha cruzado la ventana entera?
	jr c,jinete_2_1		;bf23   ; si: adelante, a 0xBF2E: lo que le falta para disparar
	cp 0f8h		;bf25   ; la columna del jinete: 0xF8?
	jr nc,jinete_2_1		;bf27   ; no: adelante, a 0xBF2E: lo que le falta para disparar
	ld (ix+000h),000h		;bf29   ; fuera
	ret			;bf2d   ; fin de jinete_2
jinete_2_1:
	ld a,(ix+005h)		;bf2e   ; lo que le falta para disparar
	and a			;bf31   ; es cero? (lo que le falta para disparar)
	jr z,jinete_2_2		;bf32   ; si: adelante, a 0xBF3D: del registro R y de lo que haya
	dec (ix+005h)		;bf34   ; lo que le falta para disparar, uno menos
	ld (ix+008h),00ah		;bf37   ; la figura del hombre: 0x0A
	jr jinete_2_6		;bf3b   ; adelante, a 0xBF69: el paso del caballo
jinete_2_2:
	call azar		;bf3d   ; del registro R y de lo que haya en la memoria
	and 00fh		;bf40   ; A: solo los bits de 0x0F
	ld (ix+005h),a		;bf42   ; de 0 a 15 vueltas hasta el siguiente: dispara mas que el otro
	ld a,(iy+002h)		;bf45   ; su linea
	ld b,(ix+002h)		;bf48   ; la linea del jinete
	cp b			;bf4b   ; su linea, contra la linea del jinete
	jr z,jinete_2_4		;bf4c   ; si: adelante, a 0xBF5C: hacia donde dispara
	jr c,jinete_2_3		;bf4e   ; si: adelante, a 0xBF56
	ld b,005h		;bf50
	ld a,00ch		;bf52
	jr jinete_2_5		;bf54   ; adelante, a 0xBF60: hacia donde dispara
jinete_2_3:
	ld b,003h		;bf56
	ld a,00dh		;bf58
	jr jinete_2_5		;bf5a   ; adelante, a 0xBF60: hacia donde dispara
jinete_2_4:
	ld b,004h		;bf5c   ; 4, para hacia donde dispara
	ld a,00ah		;bf5e   ; 0x0A, para la figura del hombre
jinete_2_5:
	ld (ix+004h),b		;bf60   ; guarda hacia donde dispara
	ld (ix+008h),a		;bf63   ; guarda la figura del hombre
	call dispara_el_jinete		;bf66   ; si hay sitio para otra bala
jinete_2_6:
	ld a,(ix+003h)		;bf69   ; el paso del caballo
	inc a			;bf6c   ; el paso del caballo + 1
	cp 003h		;bf6d   ; el paso del caballo: 3?
	jr c,jinete_2_7		;bf6f   ; si: adelante, a 0xBF72: el paso del caballo
	xor a			;bf71   ; A a cero, para el paso del caballo
jinete_2_7:
	ld (ix+003h),a		;bf72   ; guarda el paso del caballo
jinete_2_8:
	ld ix,0a897h		;bf75   ; la ficha del jinete 2
	ld a,(iy+002h)		;bf79   ; su linea
	add a,018h		;bf7c   ; su linea + 0x18
	ld c,a			;bf7e   ; su linea, a C
	ld a,(ix+000h)		;bf7f   ; si hay jinete
	and a			;bf82   ; es cero? (si hay jinete)
	ret z			;bf83   ; sale de jinete_2 si es cero: si hay jinete
	ld a,(ix+002h)		;bf84   ; la linea del jinete
	cp c			;bf87   ; la linea del jinete, contra su linea
	ret nc			;bf88   ; sale de jinete_2 si es mayor o igual (la linea del jinete)
	ld b,a			;bf89   ; la linea del jinete, a B
	ld a,(ix+007h)		;bf8a   ; si va muerto
	and a			;bf8d   ; es cero? (si va muerto)
	jp nz,jinete_muerto		;bf8e   ; no: el hombre cae y el caballo se escapa hacia delante
	ld c,(ix+001h)		;bf91   ; la columna del jinete
	ld a,(ix+003h)		;bf94   ; el paso del caballo
	ld hl,0bfefh		;bf97   ; las figuras del galope del jinete
	ld e,a			;bf9a   ; el paso del caballo, a E
	ld d,000h		;bf9b   ; D a cero: solo cuenta E
	add hl,de			;bf9d   ; las figuras del galope del jinete + DE
	ld a,(hl)			;bf9e   ; lee las figuras del galope del jinete
	push bc			;bf9f   ; guarda BC mientras llama a pinta_una_figura
	call pinta_una_figura		;bfa0   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	pop bc			;bfa3   ; BC otra vez, como en 0xBF9F
	inc c			;bfa4
	inc c			;bfa5
	ld a,b			;bfa6
	sub 008h		;bfa7   ; A - 8
	ld b,a			;bfa9
	ld a,(ix+008h)		;bfaa   ; la figura del hombre
	jp pinta_una_figura		;bfad   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
jinete_2_delante:		; Se pinta si va mas abajo que el coche
	ld iy,0a84fh		;bfb0   ; la ficha del coche
	ld ix,0a897h		;bfb4   ; la ficha del jinete 2
	ld a,(iy+002h)		;bfb8   ; su linea
	add a,018h		;bfbb   ; su linea + 0x18
	ld c,a			;bfbd   ; su linea, a C
	ld a,(ix+000h)		;bfbe   ; si hay jinete
	and a			;bfc1   ; es cero? (si hay jinete)
	ret z			;bfc2   ; sale de jinete_2_delante si es cero: si hay jinete
	ld a,(ix+002h)		;bfc3   ; la linea del jinete
	cp c			;bfc6   ; la linea del jinete, contra su linea
	ret c			;bfc7   ; sale de jinete_2_delante si es menor (la linea del jinete)
	ld b,a			;bfc8   ; la linea del jinete, a B
	ld a,(ix+007h)		;bfc9   ; si va muerto
	and a			;bfcc   ; es cero? (si va muerto)
	jp nz,jinete_muerto		;bfcd   ; no: el hombre cae y el caballo se escapa hacia delante
	ld c,(ix+001h)		;bfd0   ; la columna del jinete
	ld a,(ix+003h)		;bfd3   ; el paso del caballo
	ld hl,0bfefh		;bfd6   ; las figuras del galope del jinete
	ld e,a			;bfd9   ; el paso del caballo, a E
	ld d,000h		;bfda   ; D a cero: solo cuenta E
	add hl,de			;bfdc   ; las figuras del galope del jinete + DE
	ld a,(hl)			;bfdd   ; lee las figuras del galope del jinete
	push bc			;bfde   ; guarda BC mientras llama a pinta_una_figura
	call pinta_una_figura		;bfdf   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	pop bc			;bfe2   ; BC otra vez, como en 0xBFDE
	inc c			;bfe3
	inc c			;bfe4
	ld a,b			;bfe5
	sub 008h		;bfe6   ; A - 8
	ld b,a			;bfe8
	ld a,(ix+008h)		;bfe9   ; la figura del hombre
	jp pinta_una_figura		;bfec   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B

; ----------------------------------------------------------------------
; DATOS pasos_del_caballo: Las figuras del galope del jinete
;   0xbfef..0xbff2  (3 bytes)
DATA_pasos_del_caballo:
	defb 006h,007h,008h	; bfef

; ======================================================================
; CODIGO 0xbff2..0xc417  (1061 bytes)
; ======================================================================


dispara_el_jinete:		; Si hay sitio para otra bala
	ld iy,0a871h		;bff2   ; las tres balas de los enemigos
	ld b,003h		;bff6   ; 3 vueltas
dispara_el_jinete_1:
	ld a,(iy+000h)		;bff8   ; si hay bala
	and a			;bffb   ; es cero? (si hay bala)
	jr nz,dispara_el_jinete_2		;bffc   ; no: adelante, a 0xC022
	xor a			;bffe   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,0e863h		;bfff   ; un golpe de ruido que se apaga
	call prepara_la_voz		;c002   ; borra la ficha de la voz A y le apunta la partitura DE
	xor a			;c005   ; A a cero, para si suena el galope
	ld (0a83ch),a		;c006   ; guarda si suena el galope
	ld a,(ix+004h)		;c009   ; hacia donde dispara
	ld (iy+004h),a		;c00c   ; guarda hacia donde va la bala
	ld (iy+000h),008h		;c00f   ; si hay bala: 8
	ld a,(ix+001h)		;c013   ; la columna del jinete
	add a,003h		;c016   ; la columna del jinete + 3
	ld (iy+001h),a		;c018   ; guarda la columna de la bala
	ld a,(ix+002h)		;c01b   ; la linea del jinete
	ld (iy+002h),a		;c01e   ; guarda la linea de la bala
	ret			;c021   ; fin de dispara_el_jinete
dispara_el_jinete_2:
	ld de,00005h		;c022   ; 5: para sumarlo
	add iy,de		;c025   ; IY, 5 mas: a lo que sigue
	djnz dispara_el_jinete_1		;c027   ; repite desde 0xBFF8, 3 vueltas: si hay bala
	ret			;c029   ; fin de dispara_el_jinete
coche_contra_baches:		; El bote y dos rayas menos del coche
	ld ix,0a880h		;c02a   ; los dos baches
	ld iy,0a84fh		;c02e   ; la ficha del coche
	ld b,002h		;c032   ; 2 vueltas
coche_contra_baches_1:
	push bc			;c034   ; los dos baches
	ld a,(ix+000h)		;c035   ; si hay bache, y de que clase
	and a			;c038   ; es cero? (si hay bache, y de que clase)
	jr z,coche_contra_baches_2		;c039   ; si: adelante, a 0xC081
	ld a,(iy+001h)		;c03b   ; su columna
	add a,00ch		;c03e   ; su columna + 0x0C
	ld c,a			;c040   ; las ruedas: de 12 a 20 pasos a la derecha del coche
	add a,008h		;c041   ; su columna + 8
	ld b,a			;c043   ; su columna, a B
	ld a,(iy+002h)		;c044   ; su linea
	add a,020h		;c047   ; su linea + 0x20
	ld e,a			;c049   ; de 32 a 56 lineas mas abajo
	add a,018h		;c04a   ; su linea + 0x18
	ld d,a			;c04c   ; su linea, a D
	ld a,(ix+001h)		;c04d   ; la columna del bache
	cp b			;c050   ; la columna del bache, contra su columna
	jr nc,coche_contra_baches_2		;c051   ; no: adelante, a 0xC081
	cp c			;c053   ; la columna del bache, contra su columna
	jr c,coche_contra_baches_2		;c054   ; si: adelante, a 0xC081
	ld a,(ix+002h)		;c056   ; la linea del bache
	cp e			;c059   ; la linea del bache, contra su linea
	jr c,coche_contra_baches_2		;c05a   ; si: adelante, a 0xC081
	cp d			;c05c   ; la linea del bache, contra su linea
	jr nc,coche_contra_baches_2		;c05d   ; no: adelante, a 0xC081
	ld a,(0a832h)		;c05f   ; si ya va botando, no cuenta
	and a			;c062   ; es cero? (si ya va botando, no cuenta)
	jr nz,coche_contra_baches_2		;c063   ; no: adelante, a 0xC081
	ld a,001h		;c065   ; empieza un bote
	ld (0a832h),a		;c067   ; guarda si el coche va dando un bote
	ld hl,0b3c5h		;c06a   ; lo que sube y baja el coche en cada vuelta
	ld (0a833h),hl		;c06d   ; guarda por donde va el bote
	call una_raya_menos		;c070   ; una raya menos en el coche del marcador
	call una_raya_menos		;c073   ; y otra
	ld a,(0a837h)		;c076   ; las rayas que le faltan al coche
	cp 013h		;c079   ; con 19 borradas ya no queda coche: diez baches
	jr c,coche_contra_baches_2		;c07b   ; si: adelante, a 0xC081
	pop bc			;c07d   ; quita de la pila la cuenta: de aqui no se vuelve
	jp el_coche_se_rompe		;c07e   ; las ruedas se van solas y los caballos siguen sin el
coche_contra_baches_2:
	ld bc,00003h		;c081   ; 3: para sumarlo
	add ix,bc		;c084   ; IX, 3 mas: a lo que sigue
	pop bc			;c086   ; saca BC, que se guardo antes de llegar aqui
	djnz coche_contra_baches_1		;c087   ; repite desde 0xC034, 2 vueltas: los dos baches
	ret			;c089   ; fin de coche_contra_baches
aparta_al_jinete:		; Que no se meta por en medio del coche
	ld a,(iy+002h)		;c08a   ; la linea del coche
	add a,008h		;c08d   ; 8 lineas mas abajo
	ld b,a			;c08f   ; la linea del coche, a B
	add a,014h		;c090   ; y 20 mas
	ld c,a			;c092   ; la linea del coche, a C
	ld a,(ix+002h)		;c093   ; la linea del jinete
	cp b			;c096   ; por encima del coche
	ret c			;c097   ; sale de aparta_al_jinete si es menor (por encima del coche)
	cp c			;c098   ; por debajo
	ret nc			;c099   ; sale de aparta_al_jinete si es mayor o igual (por debajo)
	sub b			;c09a   ; en que mitad ha caido
	cp 00eh		;c09b   ; la linea del jinete - la linea del coche: 0x0E?
	ld a,(ix+002h)		;c09d   ; la linea del jinete
	jr nc,aparta_al_jinete_2		;c0a0   ; no: adelante, a 0xC0A8
	sub 004h		;c0a2   ; hacia el lado mas cercano
aparta_al_jinete_1:
	ld (ix+002h),a		;c0a4   ; guarda la linea del jinete
	ret			;c0a7   ; fin de aparta_al_jinete
aparta_al_jinete_2:
	add a,004h		;c0a8   ; la linea del jinete + 4
	jr aparta_al_jinete_1		;c0aa   ; atras, a 0xC0A4: la linea del jinete
balas_contra_todos:		; Las dos nuestras contra bandidos; las tres suyas contra los hombres
	ld ix,0a867h		;c0ac   ; las dos nuestras
	ld b,002h		;c0b0
balas_contra_todos_1:
	push bc			;c0b2   ; guarda BC: hace falta para otra cosa (el bandido de a pie)
	ld iy,0a886h		;c0b3   ; el bandido de a pie
	ld a,(ix+000h)		;c0b7   ; si hay bala
	and a			;c0ba   ; es cero? (si hay bala)
	jp z,balas_contra_todos_4		;c0bb   ; si: adelante, a 0xC1BB
	ld a,(iy+000h)		;c0be   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;c0c1   ; es cero? (su oficio)
	jr z,balas_contra_todos_2		;c0c2   ; si: adelante, a 0xC0F9: el jinete 1
	ld e,(iy+001h)		;c0c4   ; su columna
	ld a,(iy+002h)		;c0c7   ; su linea
	inc e			;c0ca   ; su columna + 1
	add a,004h		;c0cb   ; su linea + 4
	ld d,a			;c0cd   ; su linea, a D
	ld a,(ix+001h)		;c0ce   ; la columna de la bala
	cp e			;c0d1   ; la columna de la bala, contra su columna
	jr c,balas_contra_todos_2		;c0d2   ; lo que ocupa: cuatro pasos
	inc e			;c0d4   ; su columna + 1
	inc e			;c0d5   ; su columna + 1
	inc e			;c0d6   ; su columna + 1
	inc e			;c0d7   ; su columna + 1
	cp e			;c0d8   ; la columna de la bala, contra su columna
	jr nc,balas_contra_todos_2		;c0d9   ; no: adelante, a 0xC0F9: el jinete 1
	ld a,(ix+002h)		;c0db   ; la linea de la bala
	cp d			;c0de   ; la linea de la bala, contra su linea
	jr c,balas_contra_todos_2		;c0df   ; si: adelante, a 0xC0F9: el jinete 1
	ex af,af'			;c0e1   ; guarda A en el otro juego: y doce lineas
	ld a,d			;c0e2   ; su linea, a A
	add a,00ch		;c0e3   ; y doce lineas
	ld d,a			;c0e5   ; su linea, a D
	ex af,af'			;c0e6   ; recupera el A guardado
	cp d			;c0e7   ; la linea de la bala, contra su linea
	jr nc,balas_contra_todos_2		;c0e8   ; no: adelante, a 0xC0F9: el jinete 1
	xor a			;c0ea   ; A a cero, para la bala se gasta
	ld (ix+000h),a		;c0eb   ; la bala se gasta
	ld (iy+000h),a		;c0ee   ; y el bandido desaparece
	ld a,050h		;c0f1   ; 50 puntos
	ld (0a839h),a		;c0f3   ; guarda los puntos que hay que sumar
	jp balas_contra_todos_4		;c0f6   ; adelante, a 0xC1BB
balas_contra_todos_2:
	ld iy,0a88bh		;c0f9   ; el jinete 1
	ld a,(iy+000h)		;c0fd   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;c100   ; es cero? (su oficio)
	jr z,balas_contra_todos_3		;c101   ; si: adelante, a 0xC15B: el jinete 2, lo mismo
	ld a,(iy+007h)		;c103   ; su guion, byte alto
	cp 001h		;c106   ; a un muerto no se le vuelve a dar
	jr z,balas_contra_todos_3		;c108   ; si: adelante, a 0xC15B: el jinete 2, lo mismo
	ld e,(iy+001h)		;c10a   ; su columna
	ld a,(iy+002h)		;c10d   ; su linea
	inc e			;c110   ; su columna + 1
	sub 004h		;c111   ; su linea - 4
	ld d,a			;c113   ; su linea, a D
	ld a,(ix+001h)		;c114   ; la columna de la bala
	cp e			;c117   ; la columna de la bala, contra su columna
	jr c,balas_contra_todos_3		;c118   ; si: adelante, a 0xC15B: el jinete 2, lo mismo
	inc e			;c11a   ; su columna + 1
	inc e			;c11b   ; su columna + 1
	inc e			;c11c   ; su columna + 1
	inc e			;c11d   ; su columna + 1
	cp e			;c11e   ; la columna de la bala, contra su columna
	jr nc,balas_contra_todos_3		;c11f   ; no: adelante, a 0xC15B: el jinete 2, lo mismo
	ld a,(ix+002h)		;c121   ; la linea de la bala
	cp d			;c124   ; 20 lineas
	jr c,balas_contra_todos_3		;c125   ; si: adelante, a 0xC15B: el jinete 2, lo mismo
	ex af,af'			;c127   ; guarda A en el otro juego
	ld a,d			;c128   ; su linea, a A
	add a,014h		;c129   ; su linea + 0x14
	ld d,a			;c12b   ; su linea, a D
	ex af,af'			;c12c   ; recupera el A guardado: la bala se gasta
	cp d			;c12d   ; la linea de la bala, contra su linea
	jr nc,balas_contra_todos_3		;c12e   ; no: adelante, a 0xC15B: el jinete 2, lo mismo
	ld (ix+000h),000h		;c130   ; la bala se gasta
	ld (iy+007h),001h		;c134   ; el caballo sigue, sin el
	ld a,050h		;c138   ; 50 puntos
	ld (0a839h),a		;c13a   ; guarda los puntos que hay que sumar
	push ix		;c13d   ; guarda IX: hace falta para otra cosa (el jinete que cae del caballo)
	ld ix,0a8a3h		;c13f   ; el jinete que cae del caballo
	ld (ix+000h),00dh		;c143   ; el hombre, cayendo
	ld a,(iy+001h)		;c147   ; su columna
	sub 004h		;c14a   ; su columna - 4
	ld (ix+001h),a		;c14c   ; guarda la columna de la bala
	ld a,(iy+002h)		;c14f   ; su linea
	sub 008h		;c152   ; su linea - 8
	ld (ix+002h),a		;c154   ; guarda la linea de la bala
	pop ix		;c157   ; IX otra vez, como en 0xC13D
	jr balas_contra_todos_4		;c159   ; adelante, a 0xC1BB
balas_contra_todos_3:
	ld iy,0a897h		;c15b   ; el jinete 2, lo mismo
	ld a,(iy+000h)		;c15f   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;c162   ; es cero? (su oficio)
	jr z,balas_contra_todos_4		;c163   ; si: adelante, a 0xC1BB
	ld a,(iy+007h)		;c165   ; su guion, byte alto
	cp 001h		;c168   ; su guion, byte alto: 1?
	jr z,balas_contra_todos_4		;c16a   ; si: adelante, a 0xC1BB
	ld e,(iy+001h)		;c16c   ; su columna
	ld a,(iy+002h)		;c16f   ; su linea
	inc e			;c172   ; su columna + 1
	sub 004h		;c173   ; su linea - 4
	ld d,a			;c175   ; su linea, a D
	ld a,(ix+001h)		;c176   ; la columna de la bala
	cp e			;c179   ; la columna de la bala, contra su columna
	jr c,balas_contra_todos_4		;c17a   ; si: adelante, a 0xC1BB
	inc e			;c17c   ; su columna + 1
	inc e			;c17d   ; su columna + 1
	inc e			;c17e   ; su columna + 1
	inc e			;c17f   ; su columna + 1
	cp e			;c180   ; la columna de la bala, contra su columna
	jr nc,balas_contra_todos_4		;c181   ; no: adelante, a 0xC1BB
	ld a,(ix+002h)		;c183   ; la linea de la bala
	cp d			;c186   ; la linea de la bala, contra su linea
	jr c,balas_contra_todos_4		;c187   ; si: adelante, a 0xC1BB
	ex af,af'			;c189   ; guarda A en el otro juego
	ld a,d			;c18a   ; su linea, a A
	add a,014h		;c18b   ; su linea + 0x14
	ld d,a			;c18d   ; su linea, a D
	ex af,af'			;c18e   ; recupera el A guardado: si hay bala, a cero
	cp d			;c18f   ; la linea de la bala, contra su linea
	jr nc,balas_contra_todos_4		;c190   ; no: adelante, a 0xC1BB
	ld (ix+000h),000h		;c192   ; si hay bala, a cero
	ld (iy+007h),001h		;c196   ; el caballo sigue, sin el
	ld a,050h		;c19a   ; 50 puntos
	ld (0a839h),a		;c19c   ; guarda los puntos que hay que sumar
	push ix		;c19f   ; guarda IX: hace falta para otra cosa (el jinete que cae del caballo)
	ld ix,0a8a3h		;c1a1   ; el jinete que cae del caballo
	ld (ix+000h),00dh		;c1a5   ; si hay bala: 0x0D
	ld a,(iy+001h)		;c1a9   ; su columna
	sub 004h		;c1ac   ; su columna - 4
	ld (ix+001h),a		;c1ae   ; guarda la columna de la bala
	ld a,(iy+002h)		;c1b1   ; su linea
	sub 008h		;c1b4   ; su linea - 8
	ld (ix+002h),a		;c1b6   ; guarda la linea de la bala
	pop ix		;c1b9   ; IX otra vez, como en 0xC19F
balas_contra_todos_4:
	ld bc,00005h		;c1bb   ; 5: para sumarlo
	add ix,bc		;c1be   ; IX, 5 mas: a lo que sigue
	pop bc			;c1c0   ; BC otra vez: las tres suyas
	dec b			;c1c1
	jp nz,balas_contra_todos_1		;c1c2   ; no: atras, a 0xC0B2: el bandido de a pie
	ld h,003h		;c1c5   ; las tres suyas
balas_contra_todos_5:
	ld iy,0a83dh		;c1c7   ; la ficha del jugador 1
	ld a,(ix+000h)		;c1cb   ; si hay bala
	and a			;c1ce   ; es cero? (si hay bala)
	jr z,balas_contra_todos_6		;c1cf   ; si: adelante, a 0xC1E1
	ld a,(0a8a6h)		;c1d1   ; mientras cae uno, al otro no le dan
	and a			;c1d4   ; es cero? (mientras cae uno, al otro no le dan)
	jr nz,balas_contra_todos_6		;c1d5   ; no: adelante, a 0xC1E1
	call bala_contra_hombre		;c1d7   ; si le da y no esta tumbado, lo matan
	ld iy,0a846h		;c1da   ; y el jugador 2
	call bala_contra_hombre		;c1de   ; si le da y no esta tumbado, lo matan
balas_contra_todos_6:
	ld bc,00005h		;c1e1   ; 5: para sumarlo
	add ix,bc		;c1e4   ; IX, 5 mas: a lo que sigue
	dec h			;c1e6
	jr nz,balas_contra_todos_5		;c1e7   ; no: atras, a 0xC1C7: la ficha del jugador 1
	ret			;c1e9   ; fin de balas_contra_todos
bala_contra_hombre:		; Si le da y no esta tumbado, lo matan
	ld a,(iy+000h)		;c1ea   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	and a			;c1ed   ; es cero? (su oficio)
	ret z			;c1ee   ; sale de bala_contra_hombre si es cero: su oficio
	ld a,(iy+005h)		;c1ef   ; lo que hace: 0 a 7, girarse; 8, cambiar de puesto; 9, caer; 10, salir del coche; 0xFF, nada
	cp 0ffh		;c1f2   ; si esta libre
	jr z,bala_contra_hombre_1		;c1f4   ; si: adelante, a 0xC1F9: lo que ocupa: cuatro pasos
	cp 008h		;c1f6   ; o girando el rifle; cambiando de puesto, cayendo o saliendo del coche, no
	ret nc			;c1f8   ; sale de bala_contra_hombre si es mayor o igual (o girando el rifle)
bala_contra_hombre_1:
	ld e,(iy+001h)		;c1f9   ; lo que ocupa: cuatro pasos
	ld a,(iy+002h)		;c1fc   ; su linea
	inc e			;c1ff   ; lo que ocupa: cuatro pasos + 1
	add a,004h		;c200   ; su linea + 4
	ld d,a			;c202   ; su linea, a D
	ld a,(ix+001h)		;c203   ; la columna de la bala
	cp e			;c206   ; la columna de la bala, contra lo que ocupa: cuatro pasos
	ret c			;c207   ; sale de bala_contra_hombre si es menor (la columna de la bala)
	inc e			;c208   ; lo que ocupa: cuatro pasos + 1
	inc e			;c209   ; lo que ocupa: cuatro pasos + 1
	inc e			;c20a   ; lo que ocupa: cuatro pasos + 1
	inc e			;c20b   ; lo que ocupa: cuatro pasos + 1
	cp e			;c20c   ; la columna de la bala, contra lo que ocupa: cuatro pasos
	ret nc			;c20d   ; sale de bala_contra_hombre si es mayor o igual
	ld a,(ix+002h)		;c20e   ; la linea de la bala
	cp d			;c211   ; la linea de la bala, contra su linea
	ret c			;c212   ; sale de bala_contra_hombre si es menor (la linea de la bala)
	ex af,af'			;c213   ; guarda A en el otro juego: y veinte lineas
	ld a,d			;c214   ; su linea, a A
	add a,014h		;c215   ; y veinte lineas
	ld d,a			;c217   ; su linea, a D
	ex af,af'			;c218   ; recupera el A guardado: su oficio
	cp d			;c219   ; la linea de la bala, contra su linea
	ret nc			;c21a   ; sale de bala_contra_hombre si es mayor o igual
	ld a,(iy+000h)		;c21b   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	cp 005h		;c21e   ; al cochero siempre
	jr z,bala_contra_hombre_2		;c220   ; si: adelante, a 0xC228: si hay bala, a cero
	ld a,(0a831h)		;c222   ; las vueltas que lleva apretado el disparo
	cp 003h		;c225   ; tres vueltas con el disparo apretado: tumbado, las balas no le dan
	ret nc			;c227   ; sale de bala_contra_hombre si es mayor o igual (tres vueltas con el disparo apretado)
bala_contra_hombre_2:
	ld (ix+000h),000h		;c228   ; si hay bala, a cero
	pop af			;c22c   ; quita de la pila la vuelta: a esta bala no se le mira nada mas
	jp matan_a_uno		;c22d   ; una vida menos y empieza su caida
jinete_muerto:		; El hombre cae y el caballo se escapa hacia delante
	ld iy,0a8a3h		;c230   ; el jinete que cae del caballo
	ld a,(iy+000h)		;c234   ; la figura del que cae
	and a			;c237   ; es cero? (la figura del que cae)
	jr z,jinete_muerto_2		;c238   ; si: adelante, a 0xC25D: si hay jinete
	ld a,(iy+002h)		;c23a   ; la linea del que cae
	add a,004h		;c23d   ; cuatro lineas por vuelta
	ld (iy+002h),a		;c23f   ; guarda la linea del que cae
	ld a,(ix+002h)		;c242   ; la linea del jinete
	add a,018h		;c245   ; hasta 24 mas abajo que el caballo
	cp (iy+002h)		;c247   ; la linea del que cae
	jr c,jinete_muerto_1		;c24a   ; si: adelante, a 0xC259: la figura del que cae, a cero
	ld c,(iy+001h)		;c24c   ; la columna del que cae
	ld b,(iy+002h)		;c24f   ; la linea del que cae
	ld a,00eh		;c252   ; la figura del que cae
	call pinta_una_figura		;c254   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	jr jinete_muerto_2		;c257   ; adelante, a 0xC25D: si hay jinete
jinete_muerto_1:
	ld (iy+000h),000h		;c259   ; la figura del que cae, a cero
jinete_muerto_2:
	ld a,(ix+000h)		;c25d   ; si hay jinete
	and a			;c260   ; es cero? (si hay jinete)
	ret z			;c261   ; sale de jinete_muerto si es cero: si hay jinete
	inc (ix+001h)		;c262   ; el caballo, un paso por vuelta: el doble que con jinete
	ld a,(ix+001h)		;c265   ; la columna del jinete
	cp 036h		;c268   ; la columna del jinete: 0x36?
	jr nc,jinete_muerto_4		;c26a   ; no: adelante, a 0xC28B: fuera: ya puede salir otro
	ld a,(ix+003h)		;c26c   ; el paso del caballo
	inc a			;c26f   ; el paso del caballo + 1
	cp 003h		;c270   ; el paso del caballo: 3?
	jr nz,jinete_muerto_3		;c272   ; no: adelante, a 0xC275: el paso del caballo
	xor a			;c274   ; A a cero, para el paso del caballo
jinete_muerto_3:
	ld (ix+003h),a		;c275   ; guarda el paso del caballo
	ld c,(ix+001h)		;c278   ; la columna del jinete
	ld b,(ix+002h)		;c27b   ; la linea del jinete
	ld e,(ix+003h)		;c27e   ; el paso del caballo
	ld d,000h		;c281   ; D a cero: solo cuenta E
	ld hl,0bfefh		;c283   ; las figuras del galope del jinete
	add hl,de			;c286   ; las figuras del galope del jinete + DE
	ld a,(hl)			;c287   ; lee las figuras del galope del jinete
	jp pinta_una_figura		;c288   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
jinete_muerto_4:
	ld (ix+000h),000h		;c28b   ; fuera: ya puede salir otro
	ret			;c28f   ; fin de jinete_muerto
una_raya_menos:		; Borra una linea del dibujo del coche del marcador
	di			;c290   ; sin interrupciones mientras: las rayas que le faltan al coche
	ld a,(0a837h)		;c291   ; las rayas que le faltan al coche
	ld hl,00382h		;c294   ; el principio del coche del marcador
	and a			;c297   ; es cero? (las rayas que le faltan al coche)
	jr z,una_raya_menos_2		;c298   ; si: adelante, a 0xC2A2: cuatro columnas
una_raya_menos_1:
	push af			;c29a   ; baja hasta la primera linea que quede
	call linea_de_abajo		;c29b   ; cada 64 lineas salta al tercio siguiente
	pop af			;c29e   ; A y banderas otra vez: cuatro columnas
	dec a			;c29f
	jr nz,una_raya_menos_1		;c2a0   ; no: atras, a 0xC29A: baja hasta la primera linea que quede
una_raya_menos_2:
	ld b,004h		;c2a2   ; cuatro columnas
una_raya_menos_3:
	call apunta_a_la_vram		;c2a4   ; para escribir en HL
	out (098h),a		;c2a7   ; a cero: borrada
	ld de,00040h		;c2a9   ; 64: para sumarlo
	add hl,de			;c2ac   ; HL + 64: para sumarlo
	djnz una_raya_menos_3		;c2ad   ; repite desde 0xC2A4, 4 vueltas: para escribir en HL
	ld a,(0a837h)		;c2af   ; las rayas que le faltan al coche
	inc a			;c2b2   ; las rayas que le faltan al coche + 1
	ld (0a837h),a		;c2b3   ; guarda las rayas que le faltan al coche
	ei			;c2b6   ; vuelven las interrupciones, y con ellas la musica
	ret			;c2b7   ; fin de una_raya_menos
partida_nueva:		; Vidas, puntos y el coche del marcador
	ld a,007h		;c2b8   ; siete vidas a cada uno
	ld (0a805h),a		;c2ba   ; guarda las vidas del jugador 1
	ld (0a806h),a		;c2bd   ; en BCD, que es lo que se pinta
	ld (0a807h),a		;c2c0   ; guarda las vidas del jugador 2
	ld (0a808h),a		;c2c3   ; guarda las vidas del jugador 2, en BCD
	xor a			;c2c6   ; A a cero, para los puntos, las dos ultimas cifras
	ld hl,00000h		;c2c7   ; los puntos
	ld (0a809h),hl		;c2ca   ; guarda los puntos, en BCD
	ld (0a80bh),a		;c2cd   ; guarda los puntos, las dos ultimas cifras
	ld (0a837h),a		;c2d0   ; el coche, entero
	ld (0a839h),a		;c2d3   ; guarda los puntos que hay que sumar
	ld a,001h		;c2d6   ; la fase 1
	ld (0a83ah),a		;c2d8   ; guarda la fase
	ld a,01ch		;c2db   ; 28 vueltas: una pantalla
	ld (0a838h),a		;c2dd   ; guarda lo que falta para los siete puntos
	ld b,018h		;c2e0
	ld c,004h		;c2e2
	ld de,0d840h		;c2e4   ; el coche del marcador, como nuevo
	ld hl,00380h		;c2e7
	jp pinta_un_dibujo		;c2ea   ; B lineas por C columnas, desde DE
marcador:		; Siete puntos por pantalla de camino, las vidas y los puntos
	ld a,(0a839h)		;c2ed   ; los puntos que hay que sumar
	and a			;c2f0   ; es cero? (los puntos que hay que sumar)
	jr nz,marcador_1		;c2f1   ; no: adelante, a 0xC30C: 0x47, blanco: los puntos
	ld a,(0a838h)		;c2f3   ; lo que falta para los siete puntos
	dec a			;c2f6   ; una vuelta menos
	ld (0a838h),a		;c2f7   ; guarda lo que falta para los siete puntos
	jr nz,marcador_1		;c2fa   ; no: adelante, a 0xC30C: 0x47, blanco: los puntos
	ld a,01ch		;c2fc   ; 28 vueltas: una pantalla de camino
	ld (0a838h),a		;c2fe   ; guarda lo que falta para los siete puntos
	ld a,(0a82bh)		;c301   ; el camino se ha acabado
	and a			;c304   ; es cero? (el camino se ha acabado)
	jr nz,marcador_1		;c305   ; en la posta no se puntua
	ld a,007h		;c307   ; siete puntos por pantalla
	ld (0a839h),a		;c309   ; guarda los puntos que hay que sumar
marcador_1:
	ld a,047h		;c30c   ; 0x47, blanco: los puntos
	call color_al_msx		;c30e   ; del color del Spectrum al del MSX
	ex af,af'			;c311   ; guarda A en el otro juego: Y el record, si lo pasa
	call suma_los_puntos		;c312   ; Y el record, si lo pasa
	ld a,045h		;c315   ; 0x45, azul claro: las vidas
	call color_al_msx		;c317   ; del color del Spectrum al del MSX
	ex af,af'			;c31a   ; recupera el A guardado: las del jugador 1
	ld hl,00148h		;c31b   ; las del jugador 1
	ld de,0a806h		;c31e   ; las vidas del jugador 1, en BCD
	call pinta_dos_cifras		;c321   ; en BCD
	ld hl,00708h		;c324   ; las del jugador 2
	ld de,0a808h		;c327   ; las vidas del jugador 2, en BCD
	jr pinta_dos_cifras		;c32a   ; en BCD
pinta_dos_cifras:		; En BCD
	ld a,030h		;c32c   ; 0x30: con la cifra detras, el codigo de la letra
	ex de,hl			;c32e   ; HL pasa a DE: las del jugador 2
	rld		;c32f
	ex de,hl			;c331   ; HL pasa a DE, y al reves
	push de			;c332   ; guarda DE mientras llama a pinta_una_letra
	push af			;c333   ; guarda A y banderas mientras llama a pinta_una_letra
	push hl			;c334   ; guarda HL mientras llama a pinta_una_letra
	call pinta_una_letra		;c335   ; la A en HL, con el color de la otra A
	pop hl			;c338   ; HL otra vez, como en 0xC334
	pop af			;c339   ; A y banderas otra vez, como en 0xC333
	ld de,00040h		;c33a   ; 64: para sumarlo
	add hl,de			;c33d   ; HL + 64: para sumarlo
	pop de			;c33e   ; DE otra vez, como en 0xC332
	ex de,hl			;c33f   ; HL pasa a DE, y al reves
	rld		;c340
	ex de,hl			;c342   ; HL pasa a DE, y al reves
segunda_cifra:		; Y deja el byte como estaba
	push de			;c343   ; guarda DE mientras llama a pinta_una_letra
	push af			;c344   ; guarda A y banderas mientras llama a pinta_una_letra
	push hl			;c345   ; guarda HL mientras llama a pinta_una_letra
	call pinta_una_letra		;c346   ; la A en HL, con el color de la otra A
	pop hl			;c349   ; HL otra vez, como en 0xC345
	pop af			;c34a   ; A y banderas otra vez, como en 0xC344
	ld de,00040h		;c34b   ; 64: para sumarlo
	add hl,de			;c34e   ; HL + 64: para sumarlo
	pop de			;c34f   ; DE otra vez, como en 0xC343
	ex de,hl			;c350   ; HL pasa a DE, y al reves
	rld		;c351
	ex de,hl			;c353   ; HL pasa a DE, y al reves
	inc de			;c354   ; DE al byte siguiente, para la proxima
	ret			;c355   ; fin de segunda_cifra
suma_los_puntos:		; Y el record, si lo pasa
	ld a,(0a839h)		;c356   ; lo ganado en esta vuelta
	ld hl,0a80bh		;c359   ; los puntos, las dos ultimas cifras
	add a,(hl)			;c35c   ; los puntos que hay que sumar + los puntos, las dos ultimas cifras
	daa			;c35d   ; la suma, en BCD
	ld (hl),a			;c35e   ; lo guarda en los puntos, las dos ultimas cifras
	ld a,000h		;c35f   ; 0, para no se cuenta dos veces
	ld (0a839h),a		;c361   ; no se cuenta dos veces
	dec hl			;c364   ; HL, al byte de antes de los puntos, las dos ultimas cifras
	adc a,(hl)			;c365   ; 0, para no se cuenta dos veces + los puntos, las dos ultimas cifras
	daa			;c366
	ld (hl),a			;c367   ; lo guarda en los puntos, las dos ultimas cifras
	ld a,000h		;c368   ; 0, para guardarloa en los puntos, las dos ultimas cifras
	dec hl			;c36a   ; HL, al byte de antes de los puntos, las dos ultimas cifras
	adc a,(hl)			;c36b   ; 0 + los puntos, las dos ultimas cifras
	daa			;c36c
	ld (hl),a			;c36d   ; lo guarda en los puntos, las dos ultimas cifras
	ld hl,0a80ch		;c36e   ; contra el record
	sub (hl)			;c371   ; 0 + los puntos - el record, en BCD
	jp m,pinta_los_puntos		;c372   ; salta: los de la partida y los del record
	jr nz,suma_los_puntos_1		;c375   ; no: adelante, a 0xC389: el record, en BCD
	ld a,(0a80ah)		;c377   ; los puntos, las dos cifras de en medio
	inc hl			;c37a   ; HL al byte siguiente de el record, en BCD
	sub (hl)			;c37b   ; los puntos, las dos cifras de en medio - el record, en BCD
	jp m,pinta_los_puntos		;c37c   ; salta: los de la partida y los del record
	jr nz,suma_los_puntos_1		;c37f   ; no: adelante, a 0xC389: el record, en BCD
	ld a,(0a80bh)		;c381   ; los puntos, las dos ultimas cifras
	inc hl			;c384   ; HL al byte siguiente de el record, en BCD
	sub (hl)			;c385   ; los puntos, las dos ultimas cifras - el record, en BCD
	jp m,pinta_los_puntos		;c386   ; salta: los de la partida y los del record
suma_los_puntos_1:
	ld de,0a80ch		;c389   ; el record, en BCD
	ld hl,0a809h		;c38c   ; los puntos, en BCD
	ld bc,00003h		;c38f   ; el record es la partida de ahora
	ldir		;c392   ; copia los puntos, en BCD en: el record, en BCD
pinta_los_puntos:		; Los de la partida y los del record
	ld de,0a80ch		;c394   ; el record, en BCD
	ld hl,004c8h		;c397
	call cinco_cifras		;c39a   ; el record
	ld de,0a809h		;c39d   ; los puntos, en BCD
	ld hl,00208h		;c3a0   ; los puntos
	jr cinco_cifras		;c3a3   ; la primera no se pinta
cinco_cifras:		; La primera no se pinta
	ld a,030h		;c3a5
	ex de,hl			;c3a7   ; HL pasa a DE: los puntos
	rld		;c3a8
	rld		;c3aa
	ex de,hl			;c3ac   ; HL pasa a DE, y al reves
	call segunda_cifra		;c3ad   ; Y deja el byte como estaba
	ld b,002h		;c3b0   ; 2 vueltas
cinco_cifras_1:
	push bc			;c3b2   ; guarda BC mientras llama a pinta_dos_cifras
	call pinta_dos_cifras		;c3b3   ; en BCD
	pop bc			;c3b6   ; BC otra vez, como en 0xC3B2
	djnz cinco_cifras_1		;c3b7   ; repite desde 0xC3B2, 2 vueltas: en BCD
	ret			;c3b9   ; fin de cinco_cifras
galope_y_final:		; Vuelve a poner el galope si un disparo lo ha cortado, y mira si quedan vidas
	ld a,(0a83ch)		;c3ba   ; si suena el galope
	and a			;c3bd   ; es cero? (si suena el galope)
	jr nz,galope_y_final_1		;c3be   ; ya suena
	ld a,002h		;c3c0   ; la voz C
	ld de,0e847h		;c3c2   ; el efecto del galope, que no para solo
	call prepara_la_voz		;c3c5   ; borra la ficha de la voz A y le apunta la partitura DE
	ld a,001h		;c3c8   ; 1, para si suena el galope
	ld (0a83ch),a		;c3ca   ; guarda si suena el galope
galope_y_final_1:
	ld a,(0a805h)		;c3cd   ; mientras a uno le quede una, se sigue
	and a			;c3d0   ; es cero? (mientras a uno le quede una, se sigue)
	ret nz			;c3d1   ; sale de galope_y_final si no es cero: mientras a uno le quede una, se sigue
	ld a,(0a807h)		;c3d2   ; las vidas del jugador 2
	and a			;c3d5   ; es cero? (las vidas del jugador 2)
	ret nz			;c3d6   ; sale de galope_y_final si no es cero: las vidas del jugador 2
	ld a,(0a8a6h)		;c3d7   ; y mientras haya alguien cayendo
	and a			;c3da   ; es cero? (y mientras haya alguien cayendo)
	ret nz			;c3db   ; sale de galope_y_final si no es cero: y mientras haya alguien cayendo
	jr os_han_eliminado		;c3dc   ; TE HAN ELIMINADO y al menu
os_han_eliminado:		; TE HAN ELIMINADO y al menu
	call calla_la_musica		;c3de   ; las tres voces
	di			;c3e1   ; sin interrupciones mientras: siete puntos por pantalla de camino
	call marcador		;c3e2   ; siete puntos por pantalla de camino, las vidas y los puntos
	ld a,032h		;c3e5   ; cincuenta copias: unos dos segundos con la ventana quieta
os_han_eliminado_1:
	ld bc,01b00h		;c3e7   ; 6912 bytes
	ld hl,00001h		;c3ea
	ld de,00001h		;c3ed
	ldir		;c3f0   ; copia BC bytes de HL a DE
	dec a			;c3f2   ; cincuenta copias - 1
	jr nz,os_han_eliminado_1		;c3f3   ; no: atras, a 0xC3E7
	di			;c3f5   ; sin interrupciones mientras: los colores, a 1
	call pantalla_en_negro		;c3f6   ; los colores, a 1
	ld de,0c417h		;c3f9   ; TE HAN ELIMINADO
	ld hl,00a08h		;c3fc
	call escribe		;c3ff   ; el texto de DE en HL
	ld de,0c428h		;c402
	ld hl,009e8h		;c405
	call escribe		;c408   ; el texto de DE en HL
	call espera_que_suelten		;c40b   ; hasta que no haya ninguna
	call espera_una_tecla		;c40e   ; hasta que haya alguna
	ld sp,0fffah		;c411
	jp arranque		;c414   ; la pantalla, el menu, el marco y la primera fase

; ----------------------------------------------------------------------
; DATOS textos_de_la_derrota: TE HAN ELIMINADO
;   0xc417..0xc43b  (36 bytes)
DATA_textos_de_la_derrota:
	defb 042h,054h,045h,020h,048h,041h,04eh,020h,045h,04ch,049h,04dh,049h,04eh,041h,044h	; c417  BTE HAN ELIMINAD
	defb 0cfh,047h,049h,04eh,054h,045h,04eh,054h,041h,04ch,04fh,020h,044h,045h,020h,04eh	; c427  .GINTENTALO DE N
	defb 055h,045h,056h,0cfh	; c437

; ======================================================================
; CODIGO 0xc43b..0xc587  (332 bytes)
; ======================================================================


el_coche_se_rompe:		; Las ruedas se van solas y los caballos siguen sin el; PRUEBA OTRA VEZ
	call calla_la_musica		;c43b   ; silencio
	di			;c43e   ; sin interrupciones mientras: el bote no sigue
	xor a			;c43f   ; A a cero, para el bote no sigue
	ld (0a832h),a		;c440   ; el bote no sigue
	ld ix,0a84fh		;c443   ; el coche
	ld iy,0a85fh		;c447   ; los caballos, desde donde estan
	ld a,(ix+001h)		;c44b   ; su columna
	add a,012h		;c44e   ; su columna + 0x12
	ld (iy+001h),a		;c450   ; guarda su columna
	ld a,(ix+002h)		;c453   ; su linea
	add a,00ch		;c456   ; su linea + 0x0C
	ld (iy+002h),a		;c458   ; guarda su linea
	ld iy,0a857h		;c45b   ; la ficha de las ruedas
	ld a,(ix+001h)		;c45f   ; su columna
	add a,002h		;c462   ; su columna + 2
	ld (iy+001h),a		;c464   ; guarda su columna
	ld a,(ix+002h)		;c467   ; su linea
	add a,020h		;c46a   ; su linea + 0x20
	ld (iy+002h),a		;c46c   ; guarda su linea
	ld ix,0a8a6h		;c46f   ; el hombre que cae, o el que sale del coche
	ld (ix+000h),003h		;c473   ; su clase: 3
	ld (ix+002h),a		;c477   ; guarda su linea
	ld a,(iy+001h)		;c47a   ; su columna
	add a,00ah		;c47d   ; su columna + 0x0A
	ld (ix+001h),a		;c47f   ; guarda su columna
	ld iy,0c59bh		;c482   ; lo que se mueven el coche y cada rueda
	ld b,01eh		;c486   ; treinta pasos
paso_del_coche_roto:		; Uno de los treinta: cada pieza por su lado
	push bc			;c488   ; guarda BC mientras llama a pinta_el_fondo y prepara_la_voz
	push iy		;c489   ; guarda IY mientras llama a pinta_el_fondo
	call pinta_el_fondo		;c48b   ; la sierra, el decorado, el camino vacio y el suelo
	pop iy		;c48e   ; IY otra vez: otra vez el golpe del galope
	ld a,002h		;c490
	ld de,0e847h		;c492   ; otra vez el golpe del galope
	call prepara_la_voz		;c495   ; borra la ficha de la voz A y le apunta la partitura DE
	ld ix,0a84fh		;c498   ; la ficha del coche
	ld c,(ix+001h)		;c49c   ; su columna
	ld a,(iy+000h)		;c49f   ; lo que se mueve el coche a lo ancho
	add a,c			;c4a2   ; lo que se mueve el coche a lo ancho + su columna
	ld c,a			;c4a3   ; lo que se mueve el coche a lo + su columna, a C
	ld (ix+001h),a		;c4a4   ; guarda su columna
	ld b,(ix+002h)		;c4a7   ; su linea
	ld a,(iy+001h)		;c4aa   ; lo que se mueve el coche a lo alto
	add a,b			;c4ad   ; lo que se mueve el coche a lo alto + su linea
	ld (ix+002h),a		;c4ae   ; guarda su linea
	ld b,a			;c4b1   ; lo que se mueve el coche a lo + su linea, a B
	ld a,00fh		;c4b2
	call pinta_una_figura		;c4b4   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	ld ix,0a85fh		;c4b7   ; la ficha de los caballos
	inc (ix+001h)		;c4bb   ; los caballos se van hacia delante
	ld a,(ix+001h)		;c4be   ; su columna
	cp 036h		;c4c1   ; hasta el canto
	call nc,ya_no_se_pinta		;c4c3   ; se ha salido de la ventana
	ld a,(ix+000h)		;c4c6   ; su clase
	and a			;c4c9   ; es cero? (su clase)
	jr z,paso_del_coche_roto_2		;c4ca   ; si: adelante, a 0xC4E9: una rueda
	ld c,(ix+001h)		;c4cc   ; su columna
	ld b,(ix+002h)		;c4cf   ; su linea
	ld a,(ix+003h)		;c4d2   ; su paso
	inc a			;c4d5   ; su paso + 1
	cp 003h		;c4d6   ; su paso: 3?
	jr nz,paso_del_coche_roto_1		;c4d8   ; no: adelante, a 0xC4DB: su paso
	xor a			;c4da   ; A a cero, para su paso
paso_del_coche_roto_1:
	ld (ix+003h),a		;c4db   ; guarda su paso
	ld e,a			;c4de
	ld d,000h		;c4df   ; D a cero: solo cuenta E
	ld hl,0b3d4h		;c4e1   ; las figuras del galope
	add hl,de			;c4e4   ; las figuras del galope + DE
	ld a,(hl)			;c4e5   ; lee las figuras del galope
	call pinta_una_figura		;c4e6   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
paso_del_coche_roto_2:
	ld ix,0a857h		;c4e9   ; una rueda
	ld c,(ix+001h)		;c4ed   ; su columna
	ld a,(iy+002h)		;c4f0   ; lo que se mueve una rueda a lo ancho
	add a,c			;c4f3   ; lo que se mueve una rueda a lo ancho + su columna
	ld c,a			;c4f4   ; lo que se mueve una rueda a + su columna, a C
	ld (ix+001h),a		;c4f5   ; guarda su columna
	ld b,(ix+002h)		;c4f8   ; su linea
	ld a,(iy+003h)		;c4fb   ; lo que se mueve una rueda a lo alto
	add a,b			;c4fe   ; lo que se mueve una rueda a lo alto + su linea
	ld b,a			;c4ff   ; lo que se mueve una rueda a + su linea, a B
	ld (ix+002h),a		;c500   ; guarda su linea
	ld a,c			;c503   ; lo que se mueve una rueda a + su columna, a A
	cp 038h		;c504   ; lo que se mueve una rueda a + su columna: 0x38?
	call nc,ya_no_se_pinta		;c506   ; se ha salido de la ventana
	ld a,(ix+000h)		;c509   ; su clase
	and a			;c50c   ; es cero? (su clase)
	jr z,paso_del_coche_roto_4		;c50d   ; si: adelante, a 0xC545: la ficha del coche
	ld a,(ix+003h)		;c50f   ; su paso
	inc a			;c512   ; su paso + 1
	cp 003h		;c513   ; su paso: 3?
	jr nz,paso_del_coche_roto_3		;c515   ; no: adelante, a 0xC518: su paso
	xor a			;c517   ; A a cero, para su paso
paso_del_coche_roto_3:
	ld (ix+003h),a		;c518   ; guarda su paso
	ld hl,0b3d7h		;c51b   ; las figuras de la rueda
	ld e,a			;c51e
	ld d,000h		;c51f   ; D a cero: solo cuenta E
	add hl,de			;c521   ; las figuras de la rueda + DE
	ld a,(hl)			;c522   ; lee las figuras de la rueda
	push af			;c523   ; guarda A y banderas mientras llama a pinta_una_figura
	call pinta_una_figura		;c524   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	ld ix,0a8a6h		;c527   ; la otra
	ld c,(ix+001h)		;c52b   ; su columna
	ld a,(iy+004h)		;c52e   ; lo que se mueve la otra rueda a lo ancho
	add a,c			;c531   ; lo que se mueve la otra rueda a lo ancho + su columna
	ld c,a			;c532   ; lo que se mueve la otra rueda + su columna, a C
	ld (ix+001h),a		;c533   ; guarda su columna
	ld b,(ix+002h)		;c536   ; su linea
	ld a,(iy+005h)		;c539   ; lo que se mueve la otra rueda a lo alto
	add a,b			;c53c   ; lo que se mueve la otra rueda a lo alto + su linea
	ld b,a			;c53d   ; lo que se mueve la otra rueda + su linea, a B
	ld (ix+002h),a		;c53e   ; guarda su linea
	pop af			;c541   ; A y banderas otra vez: la A en la columna C
	call pinta_una_figura		;c542   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
paso_del_coche_roto_4:
	push iy		;c545   ; guarda IY mientras llama a a_la_pantalla
	ld ix,0a84fh		;c547   ; la ficha del coche
	call a_la_pantalla		;c54b   ; la ventana entera
	pop iy		;c54e   ; IY otra vez: seis bytes por paso
	ld de,00006h		;c550   ; seis bytes por paso
	add iy,de		;c553   ; IY, 6 mas: a lo que sigue
	pop bc			;c555   ; BC otra vez, como en 0xC488
	dec b			;c556
	jp nz,paso_del_coche_roto		;c557   ; no: uno de los treinta
	di			;c55a   ; sin interrupciones: va a usar la pila o el VDP
	ld a,005h		;c55b
espera_larga:		; Cinco cuentas de 65536
	ex af,af'			;c55d   ; guarda A en el otro juego
	ld bc,00000h		;c55e
espera_larga_1:
	dec bc			;c561   ; BC, una vuelta menos
	ld a,b			;c562   ; queda algo en BC?
	or c			;c563   ; cero si los dos bytes de BC lo son
	jr nz,espera_larga_1		;c564   ; no: atras, a 0xC561
	ex af,af'			;c566   ; recupera el A guardado: los colores, a 1
	dec a			;c567
	jr nz,espera_larga		;c568   ; no: cinco cuentas de 65536
	call pantalla_en_negro		;c56a   ; los colores, a 1
	ld de,0c587h		;c56d   ; PRUEBA OTRA VEZ
	ld hl,009e0h		;c570
	call escribe		;c573   ; el texto de DE en HL
	call espera_que_suelten		;c576   ; hasta que no haya ninguna
	call espera_una_tecla		;c579   ; hasta que haya alguna
	ld sp,0fffah		;c57c
	jp arranque		;c57f   ; y a empezar desde el menu: no hay mas partida
ya_no_se_pinta:		; Se ha salido de la ventana
	ld (ix+000h),000h		;c582   ; su oficio: 5, cochero; 6, pistolero; 0, ya no esta, a cero
	ret			;c586   ; fin de ya_no_se_pinta

; ----------------------------------------------------------------------
; DATOS texto_del_coche_roto: PRUEBA OTRA VEZ
;   0xc587..0xc59b  (20 bytes)
DATA_texto_del_coche_roto:
	defb 045h,050h,052h,055h,045h,042h,041h,020h,04fh,054h,052h,041h,020h,056h,045h,05ah	; c587  EPRUEBA OTRA VEZ
	defb 020h,02eh,02eh,0aeh	; c597

; ----------------------------------------------------------------------
; DATOS guion_del_coche_roto: Lo que se mueven el coche y cada rueda; hay 33
;   pasos y se usan 30
;   0xc59b..0xc661  (198 bytes)
DATA_guion_del_coche_roto:
	defb 0ffh,004h,000h,0f8h,000h,0f8h,0ffh,004h,001h,0f8h,001h,0f8h,0ffh,004h,001h,0f8h	; c59b  ................
	defb 001h,0f8h,0ffh,004h,001h,0f8h,002h,0f8h,000h,0fch,002h,0f8h,002h,008h,000h,0fch	; c5ab  ................
	defb 002h,0f8h,001h,008h,000h,0fch,001h,0f8h,001h,008h,0ffh,004h,001h,008h,000h,008h	; c5bb  ................
	defb 0ffh,004h,002h,008h,000h,0f8h,000h,004h,002h,008h,002h,0f8h,000h,0fch,001h,008h	; c5cb  ................
	defb 002h,008h,000h,0fch,001h,008h,000h,008h,0ffh,004h,001h,008h,001h,0fch,000h,004h	; c5db  ................
	defb 000h,008h,002h,0fch,000h,000h,000h,0f8h,002h,004h,000h,000h,001h,0f8h,001h,004h	; c5eb  ................
	defb 000h,000h,002h,0f8h,001h,000h,000h,000h,002h,008h,001h,000h,000h,000h,001h,008h	; c5fb  ................
	defb 001h,000h,000h,000h,000h,008h,001h,000h,000h,000h,001h,0f8h,001h,000h,000h,000h	; c60b  ................
	defb 002h,0f8h,001h,000h,000h,000h,002h,008h,001h,000h,000h,000h,001h,008h,001h,000h	; c61b  ................
	defb 000h,000h,001h,000h,001h,000h,000h,000h,001h,000h,001h,000h,000h,000h,001h,000h	; c62b  ................
	defb 001h,000h,000h,000h,001h,000h,001h,000h,000h,000h,001h,000h,001h,000h,000h,000h	; c63b  ................
	defb 001h,000h,001h,000h,000h,000h,001h,000h,001h,000h,000h,000h,001h,000h,001h,000h	; c64b  ................
	defb 000h,000h,001h,000h,001h,000h	; c65b

; ======================================================================
; CODIGO 0xc661..0xc6c4  (99 bytes)
; ======================================================================


pinta_el_fondo:		; La sierra, el decorado, el camino vacio y el suelo
	call mueve_la_sierra		;c661   ; el horizonte
	call pinta_el_decorado		;c664   ; las casas, los arboles y las rocas
	call borra_el_camino		;c667   ; el camino, limpio
	jp mueve_el_suelo		;c66a   ; y la tira de abajo
has_ganado:		; Ofrece cargar el final o empezar de nuevo
	call calla_la_musica		;c66d   ; silencio
	call pantalla_en_negro		;c670   ; los colores, a 1
	ld de,0c6c8h		;c673   ; FELICIDADES HAS GANADO
	ld hl,00178h		;c676
	call escribe		;c679   ; el texto de DE en HL
	ld de,0c6dfh		;c67c   ; PULSA ENTER PARA CARGAR EL FINAL
	ld hl,01008h		;c67f
	call escribe		;c682   ; el texto de DE en HL
	ld de,0c700h		;c685   ; O
	ld hl,01418h		;c688
	call escribe		;c68b   ; el texto de DE en HL
	ld de,0c702h		;c68e   ; ESPACIO PARA EMPEZAR DE NUEVO
	ld hl,01068h		;c691
	call escribe		;c694   ; el texto de DE en HL
has_ganado_1:
	ld ix,0c6c4h		;c697   ; espacio y RETURN
	ld e,000h		;c69b
	ld b,002h		;c69d
	call lee_esas_teclas		;c69f   ; B teclas de la tabla IX
	bit 0,e		;c6a2   ; bit 0 de E?
	jp nz,carga_el_final		;c6a4   ; RETURN: a por la cinta
	bit 1,e		;c6a7   ; espacio
	jr z,has_ganado_1		;c6a9   ; si: atras, a 0xC697: espacio y RETURN
	xor a			;c6ab   ; deshace todo lo que toco la escena de la posta
	ld (0a82bh),a		;c6ac   ; guarda el camino se ha acabado
	ld a,03ah		;c6af   ; el codigo de ld a,(nn): el decorado vuelve a andar
	ld (0ad80h),a		;c6b1   ; guarda el avance del decorado: ld o ret
	ld a,023h		;c6b4   ; el codigo de inc hl: el suelo vuelve a andar
	ld (0af1ah),a		;c6b6   ; guarda el avance del suelo: inc hl o nop
	ld a,0fbh		;c6b9   ; el codigo de ei
	ld (0aec4h),a		;c6bb   ; guarda las interrupciones de detras de borrar: ei o nop
	ld sp,0fffah		;c6be
	jp arranque		;c6c1   ; y desde el principio

; ----------------------------------------------------------------------
; DATOS teclas_del_final: Espacio y RETURN
;   0xc6c4..0xc6c8  (4 bytes)
DATA_teclas_del_final:
	defb 0f8h,001h,0f7h,080h	; c6c4

; ----------------------------------------------------------------------
; DATOS textos_de_la_victoria: FELICIDADES HAS GANADO
;   0xc6c8..0xc720  (88 bytes)
DATA_textos_de_la_victoria:
	defb 046h,046h,045h,04ch,049h,043h,049h,044h,041h,044h,045h,053h,020h,048h,041h,053h	; c6c8  FFELICIDADES HAS
	defb 020h,047h,041h,04eh,041h,044h,0cfh,044h,050h,055h,04ch,053h,041h,020h,045h,04eh	; c6d8   GANAD.DPULSA EN
	defb 054h,045h,052h,020h,050h,041h,052h,041h,020h,043h,041h,052h,047h,041h,052h,020h	; c6e8  TER PARA CARGAR 
	defb 045h,04ch,020h,046h,049h,04eh,041h,0cch,044h,0cfh,044h,045h,053h,050h,041h,043h	; c6f8  EL FINA.D.DESPAC
	defb 049h,04fh,020h,050h,041h,052h,041h,020h,045h,04dh,050h,045h,05ah,041h,052h,020h	; c708  IO PARA EMPEZAR 
	defb 044h,045h,020h,04eh,055h,045h,056h,0cfh	; c718  DE NUEV.

; ======================================================================
; CODIGO 0xc720..0xc924  (516 bytes)
; ======================================================================


carga_el_final:		; 16.384 bytes de la cinta, y a ejecutarlos
	ld ix,08000h		;c720   ; encima de las figuras y de medio programa, pero no de este trozo
	ld de,04000h		;c724   ; 16.384 bytes
	scf			;c727   ; leer, no comprobar
	ld a,0ffh		;c728   ; la marca de los bloques de datos
	call lee_un_bloque		;c72a   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp 08000h		;c72d   ; si la suma no cuadra, tampoco se entera
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,fin_de_lectura		;c730   ; al acabar ira a esta rutina: apaga el motor
	push hl			;c733   ; guarda HL: se saca mas adelante, en otra parte
	push af			;c734   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,008h		;c735
	out (0abh),a		;c737
	ld a,00eh		;c739
	out (0a0h),a		;c73b   ; elige el registro del PSG
	pop af			;c73d   ; A y banderas otra vez, como en 0xC734
	inc d			;c73e
	ex af,af'			;c73f   ; guarda A en el otro juego
	dec d			;c740
	di			;c741   ; sin interrupciones mientras: mide medio pulso y cambia el borde
	ld a,005h		;c742
	ld c,a			;c744
	cp a			;c745
espera_el_tono:		; Hasta oirlo
	call un_flanco		;c746   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;c749   ; no: hasta oirlo
	ld hl,00415h		;c74b
espera_el_tono_1:
	djnz espera_el_tono_1		;c74e   ; repite desde 0xC74E, B vueltas
	dec hl			;c750   ; HL, al byte de antes
	ld a,h			;c751   ; queda algo en HL?
	or l			;c752   ; cero si los dos bytes de HL lo son
	jr nz,espera_el_tono_1		;c753   ; no: atras, a 0xC74E
	call dos_flancos		;c755   ; mide un pulso entero
	jr nc,espera_el_tono		;c758   ; no: hasta oirlo
espera_el_tono_2:
	ld b,09ch		;c75a
	call dos_flancos		;c75c   ; mide un pulso entero
	jr nc,espera_el_tono		;c75f   ; no: hasta oirlo
	ld a,0c6h		;c761
	cp b			;c763
	jr nc,espera_el_tono		;c764   ; no: hasta oirlo
	inc h			;c766
	jr nz,espera_el_tono_2		;c767   ; no: atras, a 0xC75A: mide un pulso entero
busca_el_sincronismo:		; El pulso corto
	ld b,0c9h		;c769
	call un_flanco		;c76b   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;c76e   ; no: hasta oirlo
	ld a,b			;c770
	cp 0d4h		;c771   ; 0xD4?
	jr nc,busca_el_sincronismo		;c773   ; no: el pulso corto
	call un_flanco		;c775   ; mide medio pulso y cambia el borde
	ret nc			;c778   ; sale de busca_el_sincronismo si un_flanco vuelve con NC
	ld h,000h		;c779
	ld b,0b0h		;c77b
	jr busca_el_sincronismo_5		;c77d   ; adelante, a 0xC797: mide un pulso entero
busca_el_sincronismo_1:
	ex af,af'			;c77f   ; guarda A en el otro juego: su oficio
	jr nz,busca_el_sincronismo_2		;c780   ; no: adelante, a 0xC787
	ld (ix+000h),l		;c782   ; guarda su oficio: 5, cochero; 6, pistolero; 0, ya no esta
	jr busca_el_sincronismo_3		;c785   ; adelante, a 0xC791
busca_el_sincronismo_2:
	rr c		;c787   ; C: a la derecha, con el acarreo
	xor l			;c789
	ret nz			;c78a   ; sale de busca_el_sincronismo si no es cero
	ld a,c			;c78b
	rla			;c78c   ; A: a la izquierda, con el acarreo
	ld c,a			;c78d
	inc de			;c78e   ; DE al byte siguiente, para la proxima
	jr busca_el_sincronismo_4		;c78f   ; adelante, a 0xC793: mide un pulso entero
busca_el_sincronismo_3:
	inc ix		;c791   ; IX al byte siguiente
busca_el_sincronismo_4:
	dec de			;c793   ; DE, al byte de antes
	ex af,af'			;c794   ; recupera el A guardado: mide un pulso entero
	ld b,0b2h		;c795
busca_el_sincronismo_5:
	ld l,001h		;c797
busca_el_sincronismo_6:
	call dos_flancos		;c799   ; mide un pulso entero
	ret nc			;c79c   ; sale de busca_el_sincronismo si dos_flancos vuelve con NC
	ld a,0cbh		;c79d
	cp b			;c79f
	rl l		;c7a0   ; L: a la izquierda, con el acarreo
	ld b,0b0h		;c7a2
	jp nc,busca_el_sincronismo_6		;c7a4   ; no: atras, a 0xC799: mide un pulso entero
	ld a,h			;c7a7
	xor l			;c7a8
	ld h,a			;c7a9
	ld a,d			;c7aa   ; DE es cero?
	or e			;c7ab   ; cero si los dos bytes de DE lo son
	jr nz,busca_el_sincronismo_1		;c7ac   ; no: atras, a 0xC77F: su oficio
	ld a,h			;c7ae
	cp 001h		;c7af   ; 1?
	ret			;c7b1   ; sale con las banderas de esa comparacion de busca_el_sincronismo
dos_flancos:		; Mide un pulso entero
	call un_flanco		;c7b2   ; mide medio pulso y cambia el borde
	ret nc			;c7b5   ; sale de dos_flancos si un_flanco vuelve con NC
un_flanco:		; Mide medio pulso y cambia el borde
	ld a,016h		;c7b6
un_flanco_1:
	dec a			;c7b8
	jr nz,un_flanco_1		;c7b9   ; no: atras, a 0xC7B8
	and a			;c7bb   ; mira si A es cero
un_flanco_2:
	inc b			;c7bc
	nop			;c7bd
	ret z			;c7be   ; sale de un_flanco si es cero
	ld a,000h		;c7bf
	in a,(0a2h)		;c7c1
	cpl			;c7c3
	xor c			;c7c4
	and 080h		;c7c5   ; A: solo los bits de 0x80
	jp z,un_flanco_2		;c7c7   ; si: atras, a 0xC7BC
	ld a,c			;c7ca
	cpl			;c7cb
	ld c,a			;c7cc
	ld a,r		;c7cd   ; un numero al azar: el registro R
	and 00fh		;c7cf   ; un numero al azar: solo los bits de 0x0F
	out (099h),a		;c7d1   ; al VDP
	ld a,087h		;c7d3
	out (099h),a		;c7d5   ; al VDP
	scf			;c7d7   ; acarreo: un_flanco dice que no
	ret			;c7d8   ; sale con acarreo de un_flanco
fin_de_lectura:		; Apaga el motor y repone el borde
	ld e,013h		;c7d9
	ld a,009h		;c7db
	out (0abh),a		;c7dd
	ld a,001h		;c7df
	out (099h),a		;c7e1   ; al VDP
	ld a,087h		;c7e3
	out (099h),a		;c7e5   ; al VDP
	ret			;c7e7   ; fin de fin_de_lectura
llega_a_la_posta:		; Lleva el coche al medio, y empieza la escena
	ld ix,0a84fh		;c7e8   ; el coche
	ld a,(ix+001h)		;c7ec   ; su columna
	cp 008h		;c7ef   ; esta en la columna 8?
	jr z,llega_a_la_posta_3		;c7f1   ; si: adelante, a 0xC808: su linea
	jr nc,llega_a_la_posta_1		;c7f3   ; no: adelante, a 0xC7FA: y si se ha adelantado, espera
	inc (ix+001h)		;c7f5   ; si se ha quedado atras, adelanta
	jr llega_a_la_posta_2		;c7f8   ; adelante, a 0xC7FD: mientras, todo se sigue pintando
llega_a_la_posta_1:
	dec (ix+001h)		;c7fa   ; y si se ha adelantado, espera
llega_a_la_posta_2:
	call pinta_el_fondo		;c7fd   ; mientras, todo se sigue pintando
	call pinta_el_coche		;c800   ; el coche, los caballos y las dos ruedas, con el bote si lo hay
	call a_la_pantalla		;c803   ; la ventana entera
	jr llega_a_la_posta		;c806   ; lleva el coche al medio, y empieza la escena
llega_a_la_posta_3:
	ld a,(ix+002h)		;c808   ; su linea
	cp 040h		;c80b   ; linea 64
	jr z,llega_a_la_posta_5		;c80d   ; si: adelante, a 0xC81F: todos los guiones por el principio
	jr nc,llega_a_la_posta_4		;c80f   ; no: adelante, a 0xC818: y si va muy abajo, sube
	add a,004h		;c811   ; si va muy arriba, baja
	ld (ix+002h),a		;c813   ; guarda su linea
	jr llega_a_la_posta_2		;c816   ; atras, a 0xC7FD: mientras, todo se sigue pintando
llega_a_la_posta_4:
	sub 004h		;c818   ; y si va muy abajo, sube
	ld (ix+002h),a		;c81a   ; guarda su linea
	jr llega_a_la_posta_2		;c81d   ; atras, a 0xC7FD: mientras, todo se sigue pintando
llega_a_la_posta_5:
	call prepara_la_escena		;c81f   ; todos los guiones por el principio
	xor a			;c822   ; A a cero, para el paso cero
	ld (0cff6h),a		;c823   ; el paso cero
	ld (0aec4h),a		;c826   ; un nop: durante la escena no hay interrupciones
escena_de_la_posta:		; 254 pasos: bajan, cambian los caballos y suben otros
	call pinta_el_fondo		;c829   ; la sierra, el decorado, el camino vacio y el suelo
	di			;c82c   ; sin interrupciones mientras: el paso de la escena
	ld a,(0cff6h)		;c82d   ; el paso de la escena
	inc a			;c830   ; el paso de la escena + 1
	ld (0cff6h),a		;c831   ; guarda el paso de la escena
	cp 044h		;c834   ; desde el paso 68
	push af			;c836   ; guarda A y banderas mientras llama a mozo_que_se_los_lleva
	call nc,mozo_que_se_los_lleva		;c837   ; desde el paso 68
	pop af			;c83a   ; A y banderas otra vez: desde el paso 134
	cp 086h		;c83b   ; desde el paso 134
	push af			;c83d   ; guarda A y banderas mientras llama a caballos_de_refresco
	call nc,caballos_de_refresco		;c83e   ; desde el paso 134
	pop af			;c841   ; A y banderas otra vez: desde el paso 144
	cp 090h		;c842   ; desde el paso 144
	call nc,mozo_que_los_trae		;c844   ; desde el paso 144
	call coche_parado		;c847   ; con las ruedas quietas
	call portezuela_abierta		;c84a   ; siempre en el mismo sitio
	call los_caballos_en_la_escena		;c84d   ; parados y, desde el paso 68, camino de la cuadra
	call se_baja_el_cochero		;c850   ; el que lleve las riendas
	call se_baja_el_pistolero		;c853   ; el que lleve el rifle
	ld a,(0cff6h)		;c856   ; el paso de la escena
	cp 034h		;c859   ; desde el paso 52
	push af			;c85b   ; guarda A y banderas mientras llama a baja_el_viajero
	call nc,baja_el_viajero		;c85c   ; desde el paso 52
	pop af			;c85f   ; A y banderas otra vez: el paso 132
	cp 084h		;c860   ; el paso 132
	jr nz,escena_de_la_posta_1		;c862   ; no: adelante, a 0xC86F: el paso de la escena
	ld a,(0a83ah)		;c864   ; en que fase va
	cp 004h		;c867   ; la fase: 4?
	jp z,has_ganado		;c869   ; la cuarta era la ultima
	call fase_siguiente		;c86c   ; dos vidas mas a cada uno, el coche como nuevo y el letrero del nivel
escena_de_la_posta_1:
	ld a,(0cff6h)		;c86f   ; el paso de la escena
	cp 0aah		;c872   ; desde el paso 170
	push af			;c874   ; guarda A y banderas mientras llama a sube_el_viajero_1
	call nc,sube_el_viajero_1		;c875   ; desde el paso 170
	pop af			;c878   ; A y banderas otra vez: desde el paso 200
	cp 0c8h		;c879   ; desde el paso 200
	push af			;c87b   ; guarda A y banderas mientras llama a sube_el_viajero_2
	call nc,sube_el_viajero_2		;c87c   ; desde el paso 200
	pop af			;c87f   ; A y banderas otra vez: desde el paso 212
	cp 0d4h		;c880   ; desde el paso 212
	push af			;c882   ; guarda A y banderas mientras llama a sube_el_viajero_3 y a_la_pantalla
	call nc,sube_el_viajero_3		;c883   ; desde el paso 212
	call a_la_pantalla		;c886   ; la ventana entera
	pop af			;c889   ; A y banderas otra vez: 254 pasos
	cp 0feh		;c88a   ; 254 pasos
	jp c,escena_de_la_posta		;c88c   ; si: 254 pasos
	xor a			;c88f   ; se acabo: otra vez en camino
	ld (0a82bh),a		;c890   ; guarda el camino se ha acabado
	ld a,03ah		;c893   ; el codigo de ld a,(nn): el decorado vuelve a andar
	ld (0ad80h),a		;c895   ; guarda el avance del decorado: ld o ret
	ld a,023h		;c898   ; el codigo de inc hl: el suelo vuelve a andar
	ld (0af1ah),a		;c89a   ; guarda el avance del suelo: inc hl o nop
	ld a,(0a83ah)		;c89d   ; la fase
	cp 002h		;c8a0   ; la fase 2
	ld hl,0d4e5h		;c8a2   ; 61 pantallas, y 0xFF
	ld de,0d664h		;c8a5   ; una tira por pantalla
	jr z,escena_de_la_posta_2		;c8a8   ; si: adelante, a 0xC8BA: por que pantalla del decorado va
	cp 003h		;c8aa   ; la fase 3
	ld hl,0d523h		;c8ac   ; 81 pantallas, y 0xFF
	ld de,0d6a0h		;c8af   ; una tira por pantalla
	jr z,escena_de_la_posta_2		;c8b2   ; si: adelante, a 0xC8BA: por que pantalla del decorado va
	ld hl,0d575h		;c8b4   ; y la 4
	ld de,0d5d9h		;c8b7   ; una tira por pantalla
escena_de_la_posta_2:
	ld (0a7ffh),hl		;c8ba   ; guarda por que pantalla del decorado va
	ex de,hl			;c8bd   ; HL pasa a DE: 99 pantallas,
	ld (0a7fbh),hl		;c8be   ; guarda por que tira del suelo va
	call primer_decorado		;c8c1   ; lo que toque
	call primera_tira		;c8c4   ; donde empieza la primera tira del suelo
	call fichas_del_principio		;c8c7   ; el coche, los caballos, las ruedas y los dos hombres en su sitio
	ld sp,0fffah		;c8ca
	jp vuelta_principal		;c8cd   ; a jugar, sin tocar las vidas ni los puntos
fase_siguiente:		; Dos vidas mas a cada uno, el coche como nuevo y el letrero del nivel
	xor a			;c8d0   ; el coche, como nuevo
	ld (0a837h),a		;c8d1   ; guarda las rayas que le faltan al coche
	ld a,(0a805h)		;c8d4   ; las vidas del jugador 1
	add a,002h		;c8d7   ; dos vidas mas
	ld (0a805h),a		;c8d9   ; guarda las vidas del jugador 1
	ld a,(0a806h)		;c8dc   ; las vidas del jugador 1, en BCD
	add a,002h		;c8df   ; las que se pintan
	daa			;c8e1
	ld (0a806h),a		;c8e2   ; guarda las vidas del jugador 1, en BCD
	ld a,(0a807h)		;c8e5   ; las vidas del jugador 2
	add a,002h		;c8e8   ; dos vidas mas
	ld (0a807h),a		;c8ea   ; guarda las vidas del jugador 2
	ld a,(0a808h)		;c8ed   ; las vidas del jugador 2, en BCD
	add a,002h		;c8f0   ; las que se pintan
	daa			;c8f2
	ld (0a808h),a		;c8f3   ; guarda las vidas del jugador 2, en BCD
	ld a,(0a83ah)		;c8f6   ; la fase siguiente
	inc a			;c8f9   ; la fase + 1
	ld (0a83ah),a		;c8fa   ; guarda la fase
	add a,030h		;c8fd   ; el codigo de la cifra
	ld (0c92bh),a		;c8ff   ; dentro del texto
	call pantalla_en_negro		;c902   ; los colores, a 1
	ld de,0c924h		;c905   ; NIVEL, y el numero
	ld hl,00b18h		;c908
	call escribe		;c90b   ; el texto de DE en HL
	ld a,032h		;c90e   ; cincuenta copias: unos dos segundos
fase_siguiente_1:
	ld hl,00001h		;c910
	ld de,00001h		;c913
	ld bc,01b00h		;c916   ; 6912 bytes
	ldir		;c919   ; copia BC bytes de HL a DE
	dec a			;c91b   ; cincuenta copias: unos dos segundos - 1
	jr nz,fase_siguiente_1		;c91c   ; no: atras, a 0xC910
	call pinta_el_marco		;c91e   ; el marcador otra vez
	jp marcador		;c921   ; siete puntos por pantalla de camino, las vidas y los puntos

; ----------------------------------------------------------------------
; DATOS texto_del_nivel: La cifra se escribe encima
;   0xc924..0xc92d  (9 bytes)
DATA_texto_del_nivel:
	defb 046h,04eh,049h,056h,045h,04ch,020h,058h,0a0h	; c924  FNIVEL X.

; ======================================================================
; CODIGO 0xc92d..0xca74  (327 bytes)
; ======================================================================


prepara_la_escena:		; Donde empieza el guion de cada personaje
	ld hl,0cbd2h		;c92d   ; Y luego, a la cuadra
	ld (0cfdeh),hl		;c930   ; guarda el guion de los caballos parados
	ld hl,0ca8fh		;c933   ; adelante, a 0xCA8F
	ld (0cfe2h),hl		;c936   ; guarda el guion del cochero
	ld hl,0ca74h		;c939   ; figura, columna y linea, hasta 0x80
	ld (0cfe4h),hl		;c93c   ; guarda el guion del pistolero
	ld hl,0caa4h		;c93f   ; los tres hombres acaban andando igual
	ld (0cfe6h),hl		;c942   ; guarda el guion de un segundo viajero que baja; su rutina no se usa
	ld (0cfe8h),hl		;c945   ; guarda el guion de un tercer viajero que baja; su rutina no se usa
	ld (0cfeah),hl		;c948   ; guarda el guion del viajero que baja
	ld hl,0cb29h		;c94b   ; anda hasta los caballos y se van juntos
	ld (0cff2h),hl		;c94e   ; guarda el guion del mozo que se lleva los caballos
	ld hl,0cd38h		;c951   ; llegan por la izquierda
	ld (0cfe0h),hl		;c954   ; guarda el guion de los caballos de refresco
	ld hl,0ceceh		;c957   ; con ellos
	ld (0cff4h),hl		;c95a   ; guarda el guion del mozo que trae los de refresco
	ld hl,0cf59h		;c95d   ; los tres viajeros usan el mismo
	ld (0cfech),hl		;c960   ; guarda el guion del primer viajero que sube
	ld (0cfeeh),hl		;c963   ; guarda el guion del segundo viajero que sube
	ld (0cff0h),hl		;c966   ; guarda el guion del tercer viajero que sube
	ret			;c969   ; fin de prepara_la_escena
paso_del_guion:		; Figura, columna y linea; si se acaba, vuelve a quien llamo al personaje
	ld a,(hl)			;c96a   ; lee el byte que toca: 0x80: el personaje ya ha acabado
	cp 080h		;c96b   ; 0x80: el personaje ya ha acabado
	jr z,paso_del_guion_1		;c96d   ; si: adelante, a 0xC975: quita de la pila la vuelta
	inc hl			;c96f   ; figura, columna y linea
	ld c,(hl)			;c970   ; C, byte bajo de la direccion leida
	inc hl			;c971   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;c972   ; B, byte alto de la direccion leida
	inc hl			;c973   ; HL al byte siguiente, para la proxima
	ret			;c974   ; fin de paso_del_guion
paso_del_guion_1:
	pop af			;c975   ; quita de la pila la vuelta: ese personaje no se pinta
	ret			;c976   ; fin de paso_del_guion
baja_otro_viajero:		; Nadie la llama: en la escena solo se baja uno
	ld hl,(0cfe6h)		;c977   ; el guion de un segundo viajero que baja; su rutina no se usa
	call paso_del_guion		;c97a   ; figura, columna y linea
	ld (0cfe6h),hl		;c97d   ; guarda el guion de un segundo viajero que baja; su rutina no se usa
	jp pinta_una_figura		;c980   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
baja_un_tercer_viajero:		; Nadie la llama: en la escena solo se baja uno
	ld hl,(0cfe8h)		;c983   ; el guion de un tercer viajero que baja; su rutina no se usa
	call paso_del_guion		;c986   ; figura, columna y linea
	ld (0cfe8h),hl		;c989   ; guarda el guion de un tercer viajero que baja; su rutina no se usa
	jp pinta_una_figura		;c98c   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
baja_el_viajero:		; Desde el paso 52
	ld hl,(0cfeah)		;c98f   ; el guion del viajero que baja
	call paso_del_guion		;c992   ; figura, columna y linea
	ld (0cfeah),hl		;c995   ; guarda el guion del viajero que baja
	jp pinta_una_figura		;c998   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
sube_el_viajero_1:		; Desde el paso 170
	ld hl,(0cfech)		;c99b   ; el guion del primer viajero que sube
	call paso_del_guion		;c99e   ; figura, columna y linea
	ld (0cfech),hl		;c9a1   ; guarda el guion del primer viajero que sube
	jp pinta_una_figura		;c9a4   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
sube_el_viajero_2:		; Desde el paso 200
	ld hl,(0cfeeh)		;c9a7   ; el guion del segundo viajero que sube
	call paso_del_guion		;c9aa   ; figura, columna y linea
	ld (0cfeeh),hl		;c9ad   ; guarda el guion del segundo viajero que sube
	jp pinta_una_figura		;c9b0   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
sube_el_viajero_3:		; Desde el paso 212
	ld hl,(0cff0h)		;c9b3   ; el guion del tercer viajero que sube
	call paso_del_guion		;c9b6   ; figura, columna y linea
	ld (0cff0h),hl		;c9b9   ; guarda el guion del tercer viajero que sube
	jp pinta_una_figura		;c9bc   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
los_caballos_en_la_escena:		; Parados y, desde el paso 68, camino de la cuadra
	ld hl,(0cfdeh)		;c9bf   ; el guion de los caballos parados
	call paso_del_guion		;c9c2   ; figura, columna y linea
	ld (0cfdeh),hl		;c9c5   ; guarda el guion de los caballos parados
	jp pinta_una_figura		;c9c8   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
caballos_de_refresco:		; Desde el paso 134
	ld hl,(0cfe0h)		;c9cb   ; el guion de los caballos de refresco
	call paso_del_guion		;c9ce   ; figura, columna y linea
	ld (0cfe0h),hl		;c9d1   ; guarda el guion de los caballos de refresco
	jp pinta_una_figura		;c9d4   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
mozo_que_se_los_lleva:		; Desde el paso 68
	ld hl,(0cff2h)		;c9d7   ; el guion del mozo que se lleva los caballos
	call paso_del_guion		;c9da   ; figura, columna y linea
	ld (0cff2h),hl		;c9dd   ; guarda el guion del mozo que se lleva los caballos
	ld b,040h		;c9e0   ; siempre en la linea 64
	jp pinta_una_figura		;c9e2   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
mozo_que_los_trae:		; Desde el paso 144
	ld hl,(0cff4h)		;c9e5   ; el guion del mozo que trae los de refresco
	call paso_del_guion		;c9e8   ; figura, columna y linea
	ld (0cff4h),hl		;c9eb   ; guarda el guion del mozo que trae los de refresco
	jp pinta_una_figura		;c9ee   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
portezuela_abierta:		; Siempre en el mismo sitio
	ld a,02ch		;c9f1   ; la figura de la portezuela
	ld c,00eh		;c9f3
	ld b,048h		;c9f5
	jp pinta_una_figura		;c9f7   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
se_baja_el_cochero:		; El que lleve las riendas
	ld ix,0a83dh		;c9fa   ; la ficha del jugador 1
	ld a,(ix+000h)		;c9fe   ; el jugador 1 lleva las riendas?
	cp 005h		;ca01   ; el jugador 1 lleva las riendas: 5?
	jr z,se_baja_el_cochero_1		;ca03   ; si: adelante, a 0xCA0F: el guion del cochero
	ld ix,0a846h		;ca05   ; la ficha del jugador 2
	ld a,(ix+000h)		;ca09   ; y el 2?
	cp 005h		;ca0c   ; y el 2: 5?
	ret nz			;ca0e   ; sale de se_baja_el_cochero si no es igual (y el 2)
se_baja_el_cochero_1:
	ld hl,(0cfe2h)		;ca0f   ; el guion del cochero
	call paso_del_guion		;ca12   ; figura, columna y linea
	ld (0cfe2h),hl		;ca15   ; guarda el guion del cochero
	jp pinta_una_figura		;ca18   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
se_baja_el_pistolero:		; El que lleve el rifle
	ld ix,0a83dh		;ca1b   ; la ficha del jugador 1
	ld a,(ix+000h)		;ca1f   ; el jugador 1 lleva el rifle?
	cp 006h		;ca22   ; el jugador 1 lleva el rifle: 6?
	jr z,se_baja_el_pistolero_1		;ca24   ; si: adelante, a 0xCA30: el guion del pistolero
	ld ix,0a846h		;ca26   ; la ficha del jugador 2
	ld a,(ix+000h)		;ca2a   ; y el 2?
	cp 006h		;ca2d   ; y el 2: 6?
	ret nz			;ca2f   ; sale de se_baja_el_pistolero si no es igual (y el 2)
se_baja_el_pistolero_1:
	ld hl,(0cfe4h)		;ca30   ; el guion del pistolero
	call paso_del_guion		;ca33   ; figura, columna y linea
	ld (0cfe4h),hl		;ca36   ; guarda el guion del pistolero
	jp pinta_una_figura		;ca39   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
coche_parado:		; Con las ruedas quietas
	ld ix,0a84fh		;ca3c   ; la ficha del coche
	ld c,(ix+001h)		;ca40   ; su columna
	ld b,(ix+002h)		;ca43   ; su linea
	ld a,00fh		;ca46   ; la figura del coche
	push bc			;ca48   ; guarda BC mientras llama a pinta_una_figura
	call pinta_una_figura		;ca49   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	pop bc			;ca4c   ; BC otra vez: las ruedas
	ld iy,0a857h		;ca4d   ; las ruedas
	ld a,002h		;ca51
	add a,c			;ca53
	ld c,a			;ca54
	ld a,020h		;ca55
	add a,b			;ca57
	ld b,a			;ca58
	push bc			;ca59   ; guarda BC mientras llama a pinta_una_figura
	ld a,(iy+003h)		;ca5a
	ld e,a			;ca5d
	ld d,000h		;ca5e   ; D a cero: solo cuenta E
	ld hl,0b3d7h		;ca60   ; la figura que tenian al pararse
	add hl,de			;ca63   ; las figuras de la rueda + DE
	ld a,(hl)			;ca64   ; lee las figuras de la rueda
	push af			;ca65   ; guarda A y banderas mientras llama a pinta_una_figura
	call pinta_una_figura		;ca66   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B
	pop af			;ca69   ; A y banderas otra vez: y la de delante
	pop bc			;ca6a   ; BC otra vez: y la de delante
	push af			;ca6b   ; guarda A y banderas: hace falta para otra cosa (y la de delante)
	ld a,00ah		;ca6c   ; y la de delante
	add a,c			;ca6e   ; y la de delante + C
	ld c,a			;ca6f
	pop af			;ca70   ; A y banderas otra vez, como en 0xCA6B
	jp pinta_una_figura		;ca71   ; la A en la columna C, de cuatro en cuatro puntos, y la linea B

; ----------------------------------------------------------------------
; DATOS guion_pistolero_baja: Figura, columna y linea, hasta 0x80
;   0xca74..0xca8f  (27 bytes)
DATA_guion_pistolero_baja:
	defb 026h,00eh,02ch,027h,00fh,02ch,028h,010h,02ch,027h,011h,02ch,026h,012h,02ch,027h	; ca74  &.,'.,(.,'.,&.,'
	defb 013h,02ch,028h,014h,02ch,027h,015h,02ch,020h,016h,038h	; ca84  .,(.,'., .8

; ----------------------------------------------------------------------
; DATOS guion_cochero_baja: Sigue en el de detras
;   0xca8f..0xcaa4  (21 bytes)
DATA_guion_cochero_baja:
	defb 02eh,014h,038h,02eh,014h,038h,02dh,012h,040h,02dh,012h,040h,02eh,012h,048h,02eh	; ca8f  ..8..8-.@-.@..H.
	defb 012h,048h,02dh,010h,048h	; ca9f

; ----------------------------------------------------------------------
; DATOS guion_viajero_baja: Los tres hombres acaban andando igual
;   0xcaa4..0xcb29  (133 bytes)
DATA_guion_viajero_baja:
	defb 02eh,010h,058h,02eh,010h,058h,02dh,010h,05ch,02dh,010h,05ch,026h,010h,060h,027h	; caa4  ..X..X-.\-.\&.`'
	defb 011h,060h,028h,012h,060h,027h,013h,060h,026h,014h,060h,027h,015h,060h,028h,016h	; cab4  .`(.`'.`&.`'.`(.
	defb 060h,027h,017h,060h,026h,018h,060h,027h,019h,060h,028h,01ah,060h,027h,01bh,060h	; cac4  `'.`&.`'.`(.`'.`
	defb 026h,01ch,060h,027h,01dh,060h,028h,01eh,060h,027h,01fh,060h,026h,020h,060h,027h	; cad4  &.`'.`(.`'.`& `'
	defb 021h,060h,028h,022h,060h,027h,023h,060h,026h,024h,060h,027h,025h,060h,028h,026h	; cae4  !`("`'#`&$`'%`(&
	defb 060h,027h,027h,060h,026h,028h,060h,027h,029h,060h,028h,02ah,060h,027h,02bh,060h	; caf4  `''`&(`')`(*`'+`
	defb 026h,02ch,060h,027h,02dh,060h,028h,02eh,060h,027h,02fh,060h,026h,030h,060h,027h	; cb04  &,`'-`(.`'/`&0`'
	defb 031h,060h,028h,032h,060h,027h,033h,060h,026h,033h,060h,027h,034h,060h,028h,035h	; cb14  1`(2`'3`&3`'4`(5
	defb 060h,027h,036h,060h,080h	; cb24

; ----------------------------------------------------------------------
; DATOS guion_mozo_se_los_lleva: Anda hasta los caballos y se van juntos
;   0xcb29..0xcbd2  (169 bytes)
DATA_guion_mozo_se_los_lleva:
	defb 026h,000h,050h,027h,001h,050h,028h,002h,050h,027h,003h,050h,026h,004h,050h,027h	; cb29  &.P'.P(.P'.P&.P'
	defb 005h,050h,028h,006h,050h,027h,007h,050h,026h,008h,050h,027h,009h,050h,028h,00ah	; cb39  .P(.P'.P&.P'.P(.
	defb 050h,027h,00bh,050h,026h,00ch,050h,027h,00dh,050h,028h,00eh,050h,027h,00fh,050h	; cb49  P'.P&.P'.P(.P'.P
	defb 026h,010h,050h,027h,011h,050h,028h,012h,050h,027h,013h,050h,026h,014h,050h,027h	; cb59  &.P'.P(.P'.P&.P'
	defb 015h,050h,028h,016h,050h,027h,017h,050h,026h,018h,050h,027h,019h,050h,028h,01ah	; cb69  .P(.P'.P&.P'.P(.
	defb 050h,027h,01bh,050h,026h,01ch,050h,027h,01dh,050h,028h,01eh,050h,027h,01fh,050h	; cb79  P'.P&.P'.P(.P'.P
	defb 026h,020h,050h,027h,021h,050h,028h,022h,050h,027h,023h,050h,026h,024h,050h,027h	; cb89  & P'!P("P'#P&$P'
	defb 025h,050h,028h,026h,050h,027h,027h,050h,026h,028h,050h,027h,029h,050h,028h,02ah	; cb99  %P(&P''P&(P')P(*
	defb 050h,027h,02bh,050h,026h,02ch,050h,027h,02dh,050h,028h,02eh,050h,027h,02fh,050h	; cba9  P'+P&,P'-P(.P'/P
	defb 026h,030h,050h,027h,031h,050h,028h,032h,050h,027h,033h,050h,026h,034h,050h,027h	; cbb9  &0P'1P(2P'3P&4P'
	defb 035h,050h,028h,036h,050h,027h,037h,050h,080h	; cbc9  5P(6P'7P.

; ----------------------------------------------------------------------
; DATOS guion_caballos_parados: Y luego, a la cuadra
;   0xcbd2..0xcd38  (358 bytes)
DATA_guion_caballos_parados:
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; cbd2  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; cbe2  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; cbf2  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; cc02  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; cc12  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; cc22  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; cc32  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; cc42  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; cc52  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; cc62  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; cc72  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; cc82  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; cc92  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; cca2  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; ccb2  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; ccc2  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; ccd2  .L..L..L..L..L..
	defb 04ch,015h,01bh,04ch,013h,01ch,04ch,014h,01dh,04ch,015h,01eh,04ch,013h,01fh,04ch	; cce2  L..L..L..L..L..L
	defb 014h,020h,04ch,015h,021h,04ch,013h,022h,04ch,014h,023h,04ch,015h,024h,04ch,013h	; ccf2  . L.!L."L.#L.$L.
	defb 025h,04ch,014h,026h,04ch,015h,027h,04ch,013h,028h,04ch,014h,029h,04ch,015h,02ah	; cd02  %L.&L.'L.(L.)L.*
	defb 04ch,013h,02bh,04ch,014h,02ch,04ch,015h,02dh,04ch,013h,02eh,04ch,014h,02fh,04ch	; cd12  L.+L.,L.-L..L./L
	defb 015h,030h,04ch,013h,031h,04ch,014h,032h,04ch,015h,033h,04ch,013h,034h,04ch,014h	; cd22  .0L.1L.2L.3L.4L.
	defb 035h,04ch,015h,036h,04ch,080h	; cd32

; ----------------------------------------------------------------------
; DATOS guion_caballos_de_refresco: Llegan por la izquierda
;   0xcd38..0xcece  (406 bytes)
DATA_guion_caballos_de_refresco:
	defb 014h,038h,03bh,015h,039h,03bh,013h,03ah,03bh,014h,03bh,03bh,015h,03ch,03bh,013h	; cd38  .8;.9;.:;.;;.<;.
	defb 03dh,03bh,014h,03eh,03bh,015h,03fh,03bh,013h,000h,03ch,014h,001h,03ch,015h,002h	; cd48  =;.>;.?;..<..<..
	defb 03ch,013h,003h,03ch,014h,004h,03ch,015h,005h,03ch,013h,006h,03ch,014h,007h,03ch	; cd58  <..<..<..<..<..<
	defb 013h,008h,03ch,014h,009h,03ch,014h,00ah,03ch,015h,00bh,03ch,013h,00ch,03ch,014h	; cd68  ..<..<..<..<..<.
	defb 00dh,03ch,015h,00eh,03ch,013h,00fh,03ch,014h,010h,03ch,015h,011h,03ch,013h,012h	; cd78  .<..<..<..<..<..
	defb 03ch,014h,013h,03ch,015h,014h,040h,013h,015h,040h,014h,016h,044h,015h,017h,044h	; cd88  <..<..@..@..D..D
	defb 013h,018h,044h,014h,019h,048h,013h,01ah,048h,014h,01ah,04ch,014h,01ah,04ch,014h	; cd98  ..D..H..H..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; cda8  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; cdb8  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; cdc8  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; cdd8  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; cde8  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; cdf8  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; ce08  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; ce18  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; ce28  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; ce38  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; ce48  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; ce58  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; ce68  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; ce78  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; ce88  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah	; ce98  .L..L..L..L..L..
	defb 04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch	; cea8  L..L..L..L..L..L
	defb 014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h,01ah,04ch,014h	; ceb8  ..L..L..L..L..L.
	defb 01ah,04ch,014h,01ah,04ch,080h	; cec8

; ----------------------------------------------------------------------
; DATOS guion_mozo_los_trae: Con ellos
;   0xcece..0xcf59  (139 bytes)
DATA_guion_mozo_los_trae:
	defb 026h,000h,034h,027h,001h,034h,028h,002h,034h,027h,003h,034h,026h,004h,034h,027h	; cece  &.4'.4(.4'.4&.4'
	defb 005h,034h,028h,006h,034h,027h,007h,034h,026h,008h,034h,027h,009h,034h,028h,00ah	; cede  .4(.4'.4&.4'.4(.
	defb 034h,027h,00bh,034h,026h,00ch,038h,027h,00dh,038h,028h,00eh,038h,027h,00fh,038h	; ceee  4'.4&.8'.8(.8'.8
	defb 026h,010h,03ch,027h,011h,03ch,028h,012h,03ch,027h,013h,03ch,026h,014h,040h,027h	; cefe  &.<'.<(.<'.<&.@'
	defb 015h,040h,028h,016h,040h,029h,016h,040h,02ah,015h,040h,02bh,014h,040h,02ah,013h	; cf0e  .@(.@).@*.@+.@*.
	defb 040h,029h,012h,03ch,02ah,011h,03ch,02bh,010h,03ch,02ah,00fh,03ch,029h,00eh,03ch	; cf1e  @).<*.<+.<*.<).<
	defb 02ah,00dh,03ch,02bh,00ch,03ch,029h,00bh,03ch,02ah,00ah,03ch,02bh,009h,03ch,02ah	; cf2e  *.<+.<).<*.<+.<*
	defb 008h,03ch,029h,007h,03ch,02ah,006h,03ch,02bh,005h,03ch,02ah,004h,03ch,029h,003h	; cf3e  .<).<*.<+.<*.<).
	defb 03ch,02ah,002h,03ch,02bh,001h,03ch,02ah,000h,03ch,080h	; cf4e  <*.<+.<*.<.

; ----------------------------------------------------------------------
; DATOS guion_viajero_sube: Los tres viajeros usan el mismo
;   0xcf59..0xcfde  (133 bytes)
DATA_guion_viajero_sube:
	defb 029h,037h,060h,02ah,036h,060h,02bh,035h,060h,02ah,034h,060h,029h,033h,060h,02ah	; cf59  )7`*6`+5`*4`)3`*
	defb 032h,060h,02bh,031h,060h,02ah,030h,060h,029h,02fh,060h,02ah,02eh,060h,02bh,02dh	; cf69  2`+1`*0`)/`*.`+-
	defb 060h,02ah,02ch,060h,029h,02bh,060h,02ah,02ah,060h,02bh,029h,060h,02ah,028h,060h	; cf79  `*,`)+`**`+)`*(`
	defb 029h,027h,060h,02ah,026h,060h,02bh,025h,060h,02ah,024h,060h,029h,023h,060h,02ah	; cf89  )'`*&`+%`*$`)#`*
	defb 022h,060h,02bh,021h,060h,02ah,020h,060h,029h,01fh,060h,02ah,01eh,060h,02bh,01dh	; cf99  "`+!`* `).`*.`+.
	defb 060h,02ah,01ch,060h,029h,01bh,060h,02ah,01ah,060h,02bh,019h,060h,02ah,018h,060h	; cfa9  `*.`).`*.`+.`*.`
	defb 029h,017h,060h,02ah,016h,060h,02bh,015h,060h,02ah,014h,060h,029h,013h,060h,02ah	; cfb9  ).`*.`+.`*.`).`*
	defb 012h,060h,02bh,011h,060h,02ah,010h,060h,02dh,010h,05ch,02dh,010h,05ch,02eh,010h	; cfc9  .`+.`*.`-.\-.\..
	defb 058h,02eh,010h,058h,080h	; cfd9

; ----------------------------------------------------------------------
; DATOS por_donde_van_los_guiones: Doce, y el paso de la escena
;   0xcfde..0xcff7  (25 bytes)
DATA_por_donde_van_los_guiones:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfde  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfee  .........

; ----------------------------------------------------------------------
; DATOS pantallas_del_decorado: 36: siete parejas de trozos, el de arriba y el
;   de abajo; el bit 7, en el ultimo
;   0xcff7..0xd1ef  (504 bytes)
DATA_pantallas_del_decorado:
	defb 024h,025h,018h,019h,01ch,01dh,022h,01bh,01ch,023h,018h,019h,026h,0a7h,024h,025h	; cff7  $%...."..#..&.$%
	defb 018h,019h,01ch,01dh,030h,031h,01ch,01dh,01ch,023h,006h,087h,000h,003h,004h,005h	; d007  ....01...#......
	defb 006h,005h,000h,001h,006h,003h,000h,007h,002h,083h,004h,005h,008h,009h,00ah,00bh	; d017  ................
	defb 006h,007h,004h,005h,008h,009h,00ch,08dh,00ah,00bh,006h,003h,004h,007h,008h,009h	; d027  ................
	defb 00ch,00dh,00ch,013h,00ch,08dh,00ch,00fh,00ch,00eh,00ch,00fh,010h,011h,012h,013h	; d037  ................
	defb 00ch,00eh,00ch,08dh,016h,017h,00ch,015h,00ch,00dh,014h,015h,016h,017h,00ch,00dh	; d047  ................
	defb 014h,095h,00ch,00dh,016h,017h,00ch,013h,014h,015h,016h,017h,00ch,00fh,00ch,08eh	; d057  ................
	defb 00ch,00dh,00ch,00fh,010h,011h,012h,013h,010h,011h,012h,011h,00ch,08eh,00ch,00dh	; d067  ................
	defb 00ch,00fh,00ch,00eh,00ah,00bh,006h,005h,004h,007h,008h,089h,00ch,00dh,00ah,00bh	; d077  ................
	defb 006h,003h,002h,007h,000h,001h,004h,005h,006h,085h,000h,003h,002h,007h,002h,001h	; d087  ................
	defb 000h,001h,002h,001h,000h,001h,002h,081h,018h,019h,01ch,01dh,018h,019h,002h,005h	; d097  ................
	defb 000h,001h,004h,007h,008h,089h,00ah,00bh,006h,007h,018h,019h,01ah,01bh,018h,019h	; d0a7  ................
	defb 01ch,01dh,018h,099h,00ch,009h,024h,025h,018h,019h,01ch,01dh,018h,019h,01ch,023h	; d0b7  ......$%.......#
	defb 026h,0a7h,00ch,00dh,024h,025h,018h,019h,01eh,01bh,018h,019h,018h,019h,026h,0a7h	; d0c7  &...$%........&.
	defb 024h,025h,028h,029h,02ch,02dh,02fh,01bh,02ch,02dh,028h,029h,030h,0b1h,018h,029h	; d0d7  $%(),-/.,-()0..)
	defb 018h,029h,01ah,01bh,018h,029h,018h,029h,026h,027h,00ch,08dh,024h,025h,028h,029h	; d0e7  .)...).)&'..$%()
	defb 02ch,02dh,028h,029h,030h,031h,018h,019h,01ch,09dh,01ch,023h,018h,019h,01fh,01bh	; d0f7  ,-()01.....#....
	defb 018h,019h,020h,021h,00ch,00dh,00ch,08dh,024h,025h,028h,029h,02ch,02dh,028h,029h	; d107  .. !....$%(),-()
	defb 02eh,01bh,028h,029h,030h,0b1h,028h,029h,02ch,02dh,028h,029h,02ah,02bh,028h,029h	; d117  ..()0.(),-()*+()
	defb 02ch,02dh,028h,0a9h,026h,027h,024h,025h,018h,019h,01ch,01dh,01ah,01bh,018h,019h	; d127  ,-(.&'$%........
	defb 026h,0a7h,00ah,00bh,006h,005h,018h,019h,01ch,023h,018h,019h,004h,007h,008h,089h	; d137  &........#......
	defb 00ah,00bh,006h,005h,002h,003h,004h,007h,008h,009h,00ch,00dh,00ch,08dh,00ch,00dh	; d147  ................
	defb 00ch,00fh,00ch,00eh,00ch,00fh,010h,011h,00ch,00eh,00ch,093h,00ch,00fh,012h,011h	; d157  ................
	defb 010h,013h,00ch,00eh,00ch,00fh,012h,011h,00ch,08eh,00ch,00fh,00ch,00eh,00ch,00dh	; d167  ................
	defb 00ch,015h,016h,017h,00ch,00dh,014h,095h,016h,017h,018h,019h,01ch,023h,018h,019h	; d177  .............#..
	defb 026h,027h,016h,017h,00ch,095h,00ch,00dh,00ch,013h,00ch,00eh,016h,017h,00ch,00fh	; d187  &'..............
	defb 00ch,011h,00ch,08eh,00ch,00fh,012h,011h,00ch,013h,010h,011h,00ch,00eh,00ch,00fh	; d197  ................
	defb 00ch,08eh,00ch,00fh,00ch,011h,012h,013h,00ch,015h,016h,017h,014h,015h,00ch,093h	; d1a7  ................
	defb 00ch,00dh,00ch,00fh,010h,011h,006h,013h,000h,001h,004h,003h,008h,093h,00ch,00fh	; d1b7  ................
	defb 00ch,00eh,00ah,00bh,006h,007h,004h,013h,006h,011h,004h,093h,008h,00eh,00ch,00dh	; d1c7  ................
	defb 00ah,00bh,006h,013h,004h,011h,008h,00eh,00ch,08dh,00ch,00dh,00ch,00dh,00ch,00dh	; d1d7  ................
	defb 00ch,00dh,00ch,00fh,00ch,00eh,00ch,08dh	; d1e7  ........

; ----------------------------------------------------------------------
; DATOS tiras_del_suelo: Cinco de 28 baldosas; el bit 7, en la ultima
;   0xd1ef..0xd27b  (140 bytes)
DATA_tiras_del_suelo:
	defb 00ah,00ah,00ah,000h,001h,00ah,002h,003h,000h,001h,00ah,004h,002h,003h,00ah,005h	; d1ef  ................
	defb 00ah,000h,001h,005h,004h,002h,003h,00ah,000h,001h,00ah,084h,00ah,00ah,006h,007h	; d1ff  ................
	defb 00fh,00dh,00eh,007h,006h,011h,00dh,010h,00eh,006h,00dh,00eh,00fh,006h,00ah,007h	; d20f  ................
	defb 011h,00fh,007h,00dh,00eh,00fh,00dh,08eh,00ah,00ah,006h,007h,009h,007h,00fh,006h	; d21f  ................
	defb 008h,009h,00ah,006h,011h,00fh,009h,007h,008h,006h,008h,00ah,009h,007h,00fh,006h	; d22f  ................
	defb 00ah,008h,007h,089h,00bh,00ch,00bh,016h,016h,01bh,012h,013h,013h,014h,015h,016h	; d23f  ................
	defb 017h,018h,019h,01ah,01bh,01dh,016h,01eh,015h,01ch,01dh,016h,01fh,01eh,01ch,095h	; d24f  ................
	defb 01dh,017h,019h,01eh,015h,012h,018h,018h,019h,01ah,01bh,01ch,01fh,01ch,01dh,017h	; d25f  ................
	defb 019h,01eh,01ch,01fh,01ch,015h,017h,018h,019h,01bh,01ch,095h	; d26f  ............

; ----------------------------------------------------------------------
; DATOS bufer_del_suelo: 16 lineas de 32 bytes y dos filas de colores
;   0xd27b..0xd4bb  (576 bytes)
DATA_bufer_del_suelo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d27b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d28b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d29b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d30b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d31b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d32b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d33b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d34b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d35b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d36b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d37b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d38b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d39b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d40b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d41b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d42b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d43b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d44b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d45b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d46b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d47b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d48b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d49b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4ab  ................

; ----------------------------------------------------------------------
; DATOS decorado_fase_1: 41 pantallas, y 0xFF
;   0xd4bb..0xd4e5  (42 bytes)
DATA_decorado_fase_1:
	defb 000h,001h,003h,023h,023h,01dh,01bh,023h,019h,01dh,007h,006h,01fh,01bh,005h,008h	; d4bb  ...##..#........
	defb 01ah,01eh,019h,01dh,023h,01bh,01ch,01dh,008h,01fh,006h,007h,01dh,01bh,007h,01dh	; d4cb  ....#...........
	defb 023h,023h,005h,023h,01eh,01ah,005h,01ch,000h,0ffh	; d4db  ##.#......

; ----------------------------------------------------------------------
; DATOS decorado_fase_2: 61 pantallas, y 0xFF
;   0xd4e5..0xd523  (62 bytes)
DATA_decorado_fase_2:
	defb 000h,001h,002h,003h,00ah,00bh,00ch,021h,022h,018h,004h,00ah,003h,00dh,00eh,009h	; d4e5  .......!".......
	defb 020h,00ah,002h,003h,017h,018h,00ah,00ch,00ah,00bh,002h,00bh,00bh,002h,003h,001h	; d4f5   ...............
	defb 00eh,018h,004h,009h,021h,022h,018h,004h,00ah,003h,00ah,002h,002h,00bh,003h,00ah	; d505  ....!"..........
	defb 003h,018h,020h,004h,021h,022h,00ah,003h,004h,005h,019h,020h,000h,0ffh	; d515  .. .!"..... ..

; ----------------------------------------------------------------------
; DATOS decorado_fase_3: 81 pantallas, y 0xFF
;   0xd523..0xd575  (82 bytes)
DATA_decorado_fase_3:
	defb 000h,012h,013h,010h,011h,014h,015h,016h,00fh,017h,00dh,00ch,001h,003h,01dh,01bh	; d523  ................
	defb 01fh,007h,006h,01bh,006h,007h,01fh,01ch,01dh,00dh,00eh,012h,00ch,010h,012h,013h	; d533  ................
	defb 014h,011h,001h,015h,016h,00fh,012h,00eh,001h,00ch,018h,004h,009h,00ah,00bh,002h	; d543  ................
	defb 003h,00ah,002h,00bh,00bh,003h,004h,018h,009h,020h,00ah,00bh,00ch,012h,013h,00dh	; d553  ......... ......
	defb 00eh,00fh,010h,015h,016h,012h,00ch,009h,008h,005h,019h,01ah,01dh,01eh,023h,005h	; d563  ..............#.
	defb 000h,0ffh	; d573

; ----------------------------------------------------------------------
; DATOS decorado_fase_4: 99 pantallas, y 0xFF
;   0xd575..0xd5d9  (100 bytes)
DATA_decorado_fase_4:
	defb 000h,001h,00ch,00dh,015h,00ch,012h,013h,014h,011h,001h,011h,017h,00dh,00eh,00fh	; d575  ................
	defb 012h,015h,016h,001h,00ch,017h,014h,011h,00dh,00eh,010h,015h,015h,013h,023h,01bh	; d585  ..............#.
	defb 01fh,01dh,01ch,007h,006h,01bh,01fh,006h,005h,008h,01ah,01eh,019h,023h,009h,020h	; d595  .............#. 
	defb 021h,022h,00ah,00bh,002h,003h,018h,004h,00ah,003h,017h,018h,004h,020h,021h,022h	; d5a5  !"........... !"
	defb 009h,004h,023h,01eh,00ah,00ch,017h,001h,013h,012h,011h,010h,015h,016h,00fh,014h	; d5b5  ..#.............
	defb 00ch,001h,011h,012h,016h,00dh,00eh,010h,011h,014h,015h,011h,00dh,015h,011h,010h	; d5c5  ................
	defb 015h,016h,000h,0ffh	; d5d5

; ----------------------------------------------------------------------
; DATOS suelo_fase_4: Una tira por pantalla; sin marca de final
;   0xd5d9..0xd63c  (99 bytes)
DATA_suelo_fase_4:
	defb 003h,004h,003h,004h,004h,003h,004h,003h,004h,003h,004h,003h,004h,004h,003h,004h	; d5d9  ................
	defb 004h,004h,003h,004h,003h,004h,004h,003h,004h,003h,003h,004h,004h,003h,001h,002h	; d5e9  ................
	defb 001h,001h,002h,002h,002h,002h,001h,002h,001h,001h,001h,001h,001h,001h,000h,000h	; d5f9  ................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,001h,000h	; d609  ................
	defb 000h,000h,001h,001h,000h,003h,004h,004h,003h,004h,003h,003h,004h,003h,004h,004h	; d619  ................
	defb 003h,004h,003h,004h,003h,004h,003h,003h,003h,004h,004h,003h,004h,004h,003h,003h	; d629  ................
	defb 004h,003h,003h	; d639

; ----------------------------------------------------------------------
; DATOS suelo_fase_1: Una tira por pantalla; sigue en el de detras
;   0xd63c..0xd664  (40 bytes)
DATA_suelo_fase_1:
	defb 003h,004h,000h,001h,001h,001h,002h,001h,001h,001h,002h,002h,001h,002h,001h,001h	; d63c  ................
	defb 001h,001h,001h,001h,001h,001h,002h,002h,001h,001h,001h,002h,002h,001h,002h,002h	; d64c  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; d65c  ........

; ----------------------------------------------------------------------
; DATOS suelo_fase_2: Una tira por pantalla; sigue en el de detras
;   0xd664..0xd6a0  (60 bytes)
DATA_suelo_fase_2:
	defb 003h,004h,000h,000h,000h,000h,003h,001h,000h,000h,000h,000h,000h,004h,003h,000h	; d664  ................
	defb 000h,000h,000h,000h,004h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,004h	; d674  ................
	defb 003h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d684  ................
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,001h,000h	; d694  ............

; ----------------------------------------------------------------------
; DATOS suelo_fase_3: Una tira por pantalla
;   0xd6a0..0xd6f0  (80 bytes)
DATA_suelo_fase_3:
	defb 003h,004h,003h,003h,003h,004h,004h,003h,004h,004h,004h,003h,004h,000h,001h,002h	; d6a0  ................
	defb 001h,002h,002h,002h,002h,002h,001h,002h,001h,004h,003h,004h,003h,003h,004h,003h	; d6b0  ................
	defb 004h,003h,004h,004h,003h,004h,004h,003h,004h,003h,000h,000h,000h,000h,000h,000h	; d6c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,004h,003h,004h	; d6d0  ................
	defb 003h,004h,003h,004h,003h,004h,003h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; d6e0  ................

; ----------------------------------------------------------------------
; DATOS marcador_izquierda: 24 lineas por 14 columnas
;   0xd6f0..0xd840  (336 bytes)
DATA_marcador_izquierda:
	defb 080h,017h,000h,000h,000h,000h,000h,0f4h,000h,07fh,0ffh,0fch,000h,075h,080h,02fh	; d6f0  .............u./
	defb 0ffh,0fdh,07fh,0fch,0f6h,0f8h,0f1h,066h,06ch,0c4h,0bfh,077h,080h,017h,00bh,0bfh	; d700  .......fl..w....
	defb 0f0h,0b7h,0deh,0f4h,07eh,04dh,055h,04ch,0fah,076h,0ffh,0ffh,0ffh,0e2h,0dfh,06fh	; d710  ....~MUL.v.....o
	defb 00ah,000h,0cbh,075h,0d4h,0dch,04fh,005h,0c0h,02eh,0e5h,0ffh,0fdh,0ffh,0bfh,069h	; d720  ...u..O........i
	defb 0f7h,046h,06dh,044h,0fdh,0b6h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,07fh	; d730  .FmD............
	defb 0ffh,0fch,000h,007h,0e0h,01fh,000h,000h,000h,000h,000h,030h,000h,000h,000h,000h	; d740  ...........0....
	defb 000h,016h,0c3h,02fh,000h,0a0h,000h,000h,000h,068h,000h,000h,000h,000h,000h,033h	; d750  .../.....h.....3
	defb 0c3h,00fh,011h,0b1h,000h,028h,06ch,078h,028h,028h,028h,028h,028h,036h,087h,017h	; d760  .....(lx(((((6..
	defb 00bh,0d3h,000h,06ch,06ch,0f4h,06ch,06ch,06ch,06ch,06ch,073h,082h,017h,01bh,08bh	; d770  ...ll.llllls....
	defb 098h,04ch,048h,0f4h,04ch,04ch,04ch,04ch,04ch,076h,081h,017h,02dh,08fh,098h,054h	; d780  .LH.LLLLLv..-..T
	defb 018h,0f4h,054h,054h,054h,054h,054h,077h,083h,017h,014h,0d7h,080h,054h,004h,0f4h	; d790  ..TTTTTw.....T..
	defb 054h,054h,054h,054h,054h,076h,0c3h,00fh,00ch,007h,000h,064h,044h,078h,064h,064h	; d7a0  TTTTTv.....dDxdd
	defb 064h,064h,064h,035h,0c7h,0afh,017h,01fh,018h,06ch,06ch,068h,06ch,06ch,06ch,06ch	; d7b0  ddd5.....llhllll
	defb 06ch,034h,0e0h,01fh,00fh,0feh,018h,028h,028h,030h,028h,028h,028h,028h,028h,015h	; d7c0  l4.....((0(((((.
	defb 0ffh,0ffh,001h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,0c0h,02fh	; d7d0  .............../
	defb 000h,000h,000h,000h,000h,068h,000h,000h,000h,000h,000h,035h,0ffh,0ffh,000h,000h	; d7e0  .....h.....5....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,080h,017h,0f7h,0fbh,0f9h,0ffh	; d7f0  ................
	defb 07ah,0f4h,0bch,0feh,07dh,07eh,0fdh,073h,080h,02fh,03fh,03fh,02eh,01bh,0e6h,0f8h	; d800  z...}~.s./??....
	defb 0ebh,0cbh,0dfh,0d3h,0b6h,076h,080h,017h,0fdh,0cfh,0dfh,0ffh,0beh,0f4h,0ffh,07fh	; d810  .....v..........
	defb 0bbh,0efh,0efh,077h,0ffh,0ffh,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h	; d820  ...w............
	defb 000h,077h,08ah,015h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d830  .w..............

; ----------------------------------------------------------------------
; DATOS coche_del_marcador: 24 lineas por 4 columnas: lo que le queda al coche
;   0xd840..0xd8a0  (96 bytes)
DATA_coche_del_marcador:
	defb 0efh,0ffh,0feh,0f7h,07fh,0d7h,0f7h,0feh,000h,000h,000h,000h,001h,000h,002h,000h	; d840  ................
	defb 001h,0ffh,0ffh,0c0h,000h,080h,001h,080h,000h,084h,021h,080h,001h,0c4h,023h,080h	; d850  ..........!...#.
	defb 005h,0e4h,026h,0f0h,00dh,07dh,0fch,060h,01ah,0ach,0aah,0a0h,01bh,075h,0f5h,070h	; d860  ..&..}.`.....u.p
	defb 017h,08dh,0b8h,0b0h,016h,071h,0e7h,010h,00eh,088h,028h,0beh,01dh,075h,0d7h,05ah	; d870  .....q....(..u.Z
	defb 001h,054h,015h,040h,001h,004h,010h,040h,000h,088h,008h,080h,000h,070h,007h,000h	; d880  .T.@...@.....p..
	defb 000h,000h,000h,000h,06bh,0ffh,0bfh,0f6h,0ffh,07fh,0ffh,0dfh,000h,000h,000h,000h	; d890  ....k...........

; ----------------------------------------------------------------------
; DATOS marcador_derecha: 24 lineas por 14 columnas
;   0xd8a0..0xd9f0  (336 bytes)
DATA_marcador_derecha:
	defb 0cah,000h,07fh,0ffh,0fch,000h,07ah,000h,000h,000h,000h,000h,0e0h,005h,0ech,07fh	; d8a0  ......z.........
	defb 041h,0c7h,00ch,0fdh,07ch,01fh,0b5h,0e7h,0ffh,0d7h,020h,00bh,0cah,00bh,055h,093h	; d8b0  A...|..... ...U.
	defb 0a4h,02fh,07ah,065h,0ffh,0feh,0c7h,0feh,060h,005h,0e0h,07eh,077h,093h,08ch,0fah	; d8c0  ./ze....`..~w...
	defb 000h,07fh,079h,043h,07ch,09bh,03fh,0ffh,0cch,0f7h,063h,0c7h,03ch,0bfh,0b4h,05fh	; d8d0  ..yC|.?...c.<.._
	defb 0e7h,0efh,0f3h,0f6h,090h,00bh,060h,000h,07fh,0ffh,0fch,000h,000h,000h,000h,000h	; d8e0  ......`.........
	defb 000h,000h,0ffh,0ffh,0c8h,000h,000h,000h,000h,000h,018h,000h,000h,000h,000h,000h	; d8f0  ................
	defb 0f8h,007h,0ech,000h,000h,000h,000h,000h,034h,000h,050h,000h,000h,000h,0f1h,04bh	; d900  ........4.P....K
	defb 08ch,028h,028h,028h,028h,028h,03ch,008h,0d8h,080h,028h,004h,0f3h,063h,0aeh,06ch	; d910  .(((((<...(..c.l
	defb 06ch,06ch,06ch,06ch,07ah,005h,0e9h,080h,06ch,008h,0e2h,065h,0ceh,04ch,04ch,04ch	; d920  llllz...l..e.LLL
	defb 04ch,04ch,07ah,00dh,0c5h,0cch,04ch,000h,0e0h,065h,06ch,054h,054h,054h,054h,054h	; d930  LLz...L..elTTTTT
	defb 07ah,016h,0c7h,0cch,054h,024h,0e0h,0c5h,0ceh,054h,054h,054h,054h,054h,07ah,00ah	; d940  z...T$...TTTTTz.
	defb 06bh,0c0h,054h,06ch,0e1h,005h,0ech,064h,064h,064h,064h,064h,03ch,006h,003h,080h	; d950  k.Tl...ddddd<...
	defb 064h,07eh,0f3h,063h,0cch,06ch,06ch,06ch,06ch,06ch,034h,00bh,08fh,08ch,06ch,00ch	; d960  d~.c.lllll4...l.
	defb 0f3h,0ebh,0a8h,028h,028h,028h,028h,028h,018h,007h,0ffh,00ch,028h,01eh,0f8h,007h	; d970  ...(((((....(...
	defb 080h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,0ffh,0ffh,0ach,000h	; d980  ................
	defb 000h,000h,000h,000h,034h,000h,000h,000h,000h,000h,0f0h,00bh,0c0h,000h,000h,000h	; d990  ....4...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0eah,07ch,0ffh,0dfh,0bdh,0fbh	; d9a0  ...........|....
	defb 07ah,06fh,0dfh,0dfh,0efh,0feh,020h,005h,0cch,02fh,08bh,0b5h,0ffh,0f4h,07ch,033h	; d9b0  zo.... ../....|3
	defb 0ffh,0a3h,0deh,0dfh,060h,00bh,0eah,07bh,0fdh,0ffh,04fh,05fh,07ah,07fh,07ah,0ffh	; d9c0  ....`..{..O_z.z.
	defb 079h,0f9h,020h,005h,0cch,000h,000h,000h,000h,000h,07ch,000h,000h,000h,000h,000h	; d9d0  y. .......|.....
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,08ah,015h	; d9e0  ................

; ----------------------------------------------------------------------
; DATOS columna_del_marco: 168 lineas por 2 columnas; vale para los dos lados
;   0xd9f0..0xdb40  (336 bytes)
DATA_columna_del_marco:
	defb 080h,00bh,083h,055h,0c0h,00bh,080h,0bdh,088h,04bh,085h,015h,098h,00bh,0ffh,0ffh	; d9f0  ...U.....K......
	defb 0c0h,08bh,0c0h,017h,0c8h,00bh,0ffh,0ffh,0e0h,017h,0ffh,0ffh,0f4h,0ffh,0f8h,05fh	; da00  ..............._
	defb 0f4h,02fh,0f8h,05fh,0f4h,02fh,0fah,05fh,0f6h,02fh,0fah,05fh,0f4h,02fh,0f8h,05fh	; da10  ./._./._./._./._
	defb 0f4h,02fh,0f8h,01fh,0f4h,02fh,0f8h,01fh,0f2h,02fh,0eah,017h,0f2h,02fh,0e8h,017h	; da20  ./.../.../.../..
	defb 0f2h,02fh,0e8h,017h,0f0h,02fh,0e8h,057h,0d4h,06bh,0e0h,057h,0d0h,0ebh,0e0h,057h	; da30  ./.../.W.k.W...W
	defb 0d4h,02bh,0e0h,037h,0d4h,02bh,0ech,037h,0d4h,00bh,0a4h,015h,0c0h,00bh,0a0h,015h	; da40  .+.7.+.7........
	defb 0c0h,08bh,0a0h,095h,0c0h,08bh,090h,005h,0c0h,00bh,080h,085h,0c0h,00bh,088h,005h	; da50  ................
	defb 0c4h,00bh,0a0h,015h,0c0h,00bh,0e3h,017h,0d1h,02bh,0e8h,057h,0fah,0bfh,0ffh,0ffh	; da60  .........+.W....
	defb 080h,085h,080h,00bh,0aeh,005h,090h,00bh,080h,045h,082h,02bh,0ffh,0ffh,0c8h,00bh	; da70  .........E.+....
	defb 0c0h,017h,0c1h,00bh,0ffh,0ffh,0e0h,017h,0ffh,0ffh,0f9h,07fh,0e0h,02fh,0d0h,017h	; da80  ............./..
	defb 0e2h,00bh,0c4h,017h,0a0h,00bh,0c0h,005h,0a0h,00bh,0c0h,015h,0a1h,01bh,0c0h,017h	; da90  ................
	defb 0d2h,02bh,0e0h,017h,0f0h,0bfh,0ffh,0ffh,0e0h,017h,0ffh,0ffh,0c8h,00bh,0c2h,017h	; daa0  .+..............
	defb 0c0h,00bh,0ffh,0ffh,082h,005h,088h,03bh,087h,015h,0c0h,00bh,080h,0c5h,089h,00bh	; dab0  .......;........
	defb 0ffh,0ffh,0fah,0ffh,0e8h,05fh,0d0h,02bh,0e4h,017h,0c0h,08bh,0a8h,015h,0d0h,00bh	; dac0  ....._.+........
	defb 090h,005h,0c0h,02bh,080h,025h,0c0h,00bh,080h,045h,0c0h,00bh,0a4h,015h,0c2h,00bh	; dad0  ...+.%...E......
	defb 0a0h,015h,0c0h,02bh,0a0h,035h,0d0h,02bh,0e4h,037h,0d0h,00bh,0e0h,017h,0d0h,00bh	; dae0  ...+.5.+.7......
	defb 0e0h,017h,0d0h,02bh,0e0h,017h,0d0h,02bh,0e8h,097h,0f0h,0afh,0e8h,017h,0f0h,02fh	; daf0  ...+...+......./
	defb 0e8h,097h,0f0h,02fh,0e9h,017h,0f4h,02fh,0f8h,01fh,0f5h,02fh,0f9h,01fh,0f4h,02fh	; db00  .../.../.../.../
	defb 0f8h,05fh,0f4h,02fh,0f8h,05fh,0f4h,02fh,0f8h,05fh,0f4h,02fh,0feh,05fh,0f4h,02fh	; db10  ._./._./._./._./
	defb 0f8h,05fh,0f4h,02fh,0ffh,0ffh,0e0h,017h,0ffh,0ffh,0c4h,00bh,0e0h,017h,0c1h,00bh	; db20  ._./............
	defb 0ffh,0ffh,098h,00bh,085h,015h,088h,04bh,080h,0bdh,0c0h,00bh,083h,055h,080h,00bh	; db30  .......K.....U..

; ----------------------------------------------------------------------
; DATOS colores_del_marcador: Tres filas de 32
;   0xdb40..0xdba0  (96 bytes)
DATA_colores_del_marcador:
	defb 070h,030h,006h,046h,046h,046h,046h,046h,006h,047h,047h,047h,006h,046h,046h,046h	; db40  p0.FFFFF.GGG.FFF
	defb 006h,006h,006h,006h,047h,047h,047h,006h,046h,006h,046h,046h,046h,046h,070h,030h	; db50  ....GGG.F.FFFFp0
	defb 070h,030h,006h,046h,047h,045h,045h,046h,047h,047h,047h,047h,047h,046h,006h,006h	; db60  p0.FGEEFGGGGGF..
	defb 006h,006h,006h,047h,047h,047h,047h,047h,046h,006h,046h,047h,045h,045h,070h,030h	; db70  ...GGGGGF.FGEEp0
	defb 070h,030h,006h,046h,046h,046h,046h,046h,006h,046h,046h,046h,046h,046h,006h,006h	; db80  p0.FFFFF.FFFFF..
	defb 006h,006h,006h,006h,046h,046h,046h,046h,046h,006h,046h,046h,046h,046h,070h,030h	; db90  ....FFFFF.FFFFp0

; ======================================================================
; CODIGO 0xdba0..0xdbc4  (36 bytes)
; ======================================================================


prepara_la_pantalla:		; SCREEN 2 en columnas
	call registros_del_vdp		;dba0   ; los ocho
	call borra_los_puntos		;dba3   ; los 6
	call nombres_en_columnas		;dba6   ; cada tercio de la pantalla se numera de arriba abajo, no de lado
	ld b,0f1h		;dba9
	call borra_los_colores		;dbab   ; todo del color B
	jp enciende_la_pantalla		;dbae   ; vuelven las interrupciones, y con ellas la musica
registros_del_vdp:		; Los ocho
	ld c,099h		;dbb1   ; el puerto de los registros
	ld hl,0dbc4h		;dbb3   ; los valores, del ultimo registro al primero
	ld b,008h		;dbb6
registros_del_vdp_1:
	outi		;dbb8
	ld a,b			;dbba   ; B ya cuenta uno menos: del 7 al 0
	or 080h		;dbbb   ; A, con los bits de 0x80 puestos
	out (c),a		;dbbd
	and 07fh		;dbbf   ; A: solo los bits de 0x7F
	jr nz,registros_del_vdp_1		;dbc1   ; no: atras, a 0xDBB8: B ya cuenta uno menos: del 7 al 0
	ret			;dbc3   ; fin de registros_del_vdp

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: SCREEN 2, con la pantalla apagada
;   0xdbc4..0xdbcc  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; dbc4  ..6.....

; ======================================================================
; CODIGO 0xdbcc..0xdd17  (331 bytes)
; ======================================================================


borra_los_puntos:		; Los 6.144 bytes y lo que sigue
	ld hl,00000h		;dbcc
	ld de,04000h		;dbcf   ; los 16 K
	ld b,000h		;dbd2   ; 0 vueltas
	jr borra_los_colores_1		;dbd4   ; adelante, a 0xDBDE: para escribir en HL
borra_los_colores:		; Todo del color B
	ld hl,02000h		;dbd6
	ld de,01800h		;dbd9   ; los colores
	ld b,011h		;dbdc   ; 17 vueltas
borra_los_colores_1:
	call apunta_a_la_vram		;dbde   ; para escribir en HL
	ld c,098h		;dbe1
borra_los_colores_2:
	out (c),b		;dbe3
	dec de			;dbe5   ; DE, una vuelta menos
	ld a,d			;dbe6   ; queda algo en DE?
	or e			;dbe7   ; cero si los dos bytes de DE lo son
	jr nz,borra_los_colores_2		;dbe8   ; no: atras, a 0xDBE3
	ret			;dbea   ; fin de borra_los_colores
nombres_en_columnas:		; Cada tercio de la pantalla se numera de arriba abajo, no de lado
	ld hl,01800h		;dbeb
	call apunta_a_la_vram		;dbee   ; la tabla de nombres
	ld a,098h		;dbf1
	ld b,003h		;dbf3   ; tres tercios
nombres_en_columnas_1:
	xor a			;dbf5   ; A a cero, y sin acarreo
nombres_en_columnas_2:
	out (c),a		;dbf6
	add a,008h		;dbf8   ; la casilla de la derecha es ocho mas: por eso una columna son 64 bytes seguidos
	jr nc,nombres_en_columnas_2		;dbfa   ; no: atras, a 0xDBF6: la casilla de la derecha es ocho mas
	inc a			;dbfc   ; la fila siguiente
	cp 008h		;dbfd   ; ocho filas
	jr nz,nombres_en_columnas_2		;dbff   ; no: atras, a 0xDBF6: la casilla de la derecha es ocho mas
	djnz nombres_en_columnas_1		;dc01   ; repite desde 0xDBF5, 3 vueltas: la casilla de la derecha es ocho mas
	ret			;dc03   ; fin de nombres_en_columnas
enciende_la_pantalla:		; Con interrupciones
	ld c,099h		;dc04
	ld b,0e2h		;dc06   ; pantalla encendida, interrupciones y 16 K
	out (c),b		;dc08   ; en el registro 1
	ld b,081h		;dc0a
	out (c),b		;dc0c
	ret			;dc0e   ; fin de enciende_la_pantalla
a_la_pantalla:		; La ventana entera: 28 columnas por 136 lineas, con sus colores
	di			;dc0f   ; ni una interrupcion hasta acabar
	ld hl,0ea00h		;dc10   ; los puntos
	ld a,(0a7f8h)		;dc13   ; lo que lleva corrido el decorado
	ld e,a			;dc16   ; en cual de las cuatro columnas del trozo va el, a E
	ld d,000h		;dc17   ; D a cero: solo cuenta E
	add hl,de			;dc19   ; el bufer de los puntos + DE
	push hl			;dc1a   ; se guarda para los otros dos tercios
	ld de,000a8h		;dc1b   ; la linea 40, tercera columna
	exx			;dc1e   ; los colores, en el otro juego
	ld a,(0a7f8h)		;dc1f   ; en cual de las cuatro columnas del trozo va el decorado
	ld e,a			;dc22   ; en cual de las cuatro columnas del trozo va el, a E
	ld d,000h		;dc23   ; D a cero: solo cuenta E
	ld hl,0e900h		;dc25   ; el bufer de los colores del decorado
	add hl,de			;dc28   ; el bufer de los colores del decorado + DE
	ld de,020a8h		;dc29   ; la VRAM de sus colores
	exx			;dc2c   ; otra vez los puntos
	ld b,018h		;dc2d   ; 24 lineas en el primer tercio
	call saca_puntos		;dc2f   ; 28 columnas, B lineas de alto
	exx			;dc32   ; cambia al otro juego de registros: tres filas de colores
	ld b,003h		;dc33   ; tres filas de colores
	call saca_colores		;dc35   ; 28 columnas, B casillas de alto
	exx			;dc38   ; vuelve a los de antes: 24 lineas mas abajo
	pop hl			;dc39   ; HL otra vez: 24 lineas mas abajo
	push hl			;dc3a   ; guarda HL mientras llama a saca_puntos y saca_colores
	ld de,00300h		;dc3b   ; 24 lineas mas abajo
	add hl,de			;dc3e   ; HL + 24 lineas mas abajo
	ld de,00880h		;dc3f   ; el segundo tercio
	ld b,040h		;dc42   ; 64 lineas
	call saca_puntos		;dc44   ; 28 columnas, B lineas de alto
	exx			;dc47   ; cambia al otro juego de registros: tres filas mas abajo
	ld hl,0e960h		;dc48   ; tres filas mas abajo
	ld a,(0a7f8h)		;dc4b   ; en cual de las cuatro columnas del trozo va el decorado
	ld e,a			;dc4e   ; en cual de las cuatro columnas del trozo va el, a E
	ld d,000h		;dc4f   ; D a cero: solo cuenta E
	add hl,de			;dc51   ; los colores del camino + DE
	ld de,02880h		;dc52   ; los colores del segundo tercio
	ld b,005h		;dc55   ; cinco filas: las tres de abajo son siempre camino
	call saca_colores		;dc57   ; 28 columnas, B casillas de alto
	exx			;dc5a   ; vuelve a los de antes: 88 lineas mas abajo
	pop hl			;dc5b   ; HL otra vez: 88 lineas mas abajo
	ld de,00b00h		;dc5c   ; 88 lineas mas abajo
	add hl,de			;dc5f   ; HL + 88 lineas mas abajo
	ld de,01080h		;dc60   ; el ultimo tercio
	ld b,030h		;dc63   ; 48 lineas
	call saca_puntos		;dc65   ; 28 columnas, B lineas de alto
	ei			;dc68   ; vuelven las interrupciones, y con ellas la musica
	ret			;dc69   ; fin de a_la_pantalla
saca_puntos:		; 28 columnas, B lineas de alto
	ex de,hl			;dc6a   ; HL pasa a DE, y al reves
	ld c,01ch		;dc6b
saca_puntos_1:
	push bc			;dc6d   ; 28 columnas
	push de			;dc6e   ; guarda DE mientras llama a apunta_a_la_vram
	push hl			;dc6f   ; guarda HL mientras llama a apunta_a_la_vram
	call apunta_a_la_vram		;dc70   ; para escribir en HL
	ex de,hl			;dc73   ; HL pasa a DE: para escribir en HL
	ld c,098h		;dc74
saca_puntos_2:
	ld a,(hl)			;dc76   ; una columna entera, de arriba abajo: el VDP avanza solo
	out (c),a		;dc77
	ld de,00020h		;dc79   ; 32 bytes: la linea de abajo del bufer
	add hl,de			;dc7c   ; HL + 32 bytes: la linea de abajo del bufer
	djnz saca_puntos_2		;dc7d   ; repite desde 0xDC76, B vueltas: una columna entera
	pop hl			;dc7f   ; HL otra vez: 64 bytes: la columna siguiente de la VRAM
	ld de,00040h		;dc80   ; 64 bytes: la columna siguiente de la VRAM
	add hl,de			;dc83   ; HL + 64 bytes
	pop de			;dc84   ; DE otra vez, como en 0xDC6E
	inc de			;dc85   ; DE al byte siguiente, para la proxima
	pop bc			;dc86   ; BC otra vez, como en 0xDC6D
	dec c			;dc87
	jr nz,saca_puntos_1		;dc88   ; no: atras, a 0xDC6D: 28 columnas
	ret			;dc8a   ; fin de saca_puntos
saca_colores:		; 28 columnas, B casillas de alto
	ex de,hl			;dc8b   ; HL pasa a DE, y al reves
	ld c,01ch		;dc8c   ; 28 columnas
saca_colores_1:
	push bc			;dc8e   ; guarda BC mientras llama a apunta_a_la_vram y color_al_msx
	push de			;dc8f   ; guarda DE mientras llama a apunta_a_la_vram y color_al_msx
	push hl			;dc90   ; guarda HL mientras llama a apunta_a_la_vram y color_al_msx
	call apunta_a_la_vram		;dc91   ; para escribir en HL
	ex de,hl			;dc94   ; HL pasa a DE: para escribir en HL
saca_colores_2:
	push bc			;dc95   ; guarda BC mientras llama a color_al_msx
	ld a,(hl)			;dc96   ; el color del Spectrum
	call color_al_msx		;dc97   ; en colores del MSX
	ld b,008h		;dc9a   ; el mismo en las ocho lineas
saca_colores_3:
	out (098h),a		;dc9c   ; a la VRAM
	ex (sp),hl			;dc9e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;dc9f   ; tiempo muerto: el VDP no va mas deprisa
	djnz saca_colores_3		;dca0   ; le dan tiempo al VDP
	ld de,00020h		;dca2   ; la fila de abajo
	add hl,de			;dca5   ; HL + la fila de abajo
	pop bc			;dca6   ; BC otra vez: la columna siguiente
	djnz saca_colores_2		;dca7   ; repite desde 0xDC95, B vueltas: el color del Spectrum
	pop hl			;dca9   ; HL otra vez: la columna siguiente
	ld de,00040h		;dcaa   ; la columna siguiente
	add hl,de			;dcad   ; HL + la columna siguiente
	pop de			;dcae   ; DE otra vez, como en 0xDC8F
	inc de			;dcaf   ; DE al byte siguiente, para la proxima
	pop bc			;dcb0   ; BC otra vez, como en 0xDC8E
	dec c			;dcb1
	jr nz,saca_colores_1		;dcb2   ; no: atras, a 0xDC8E: para escribir en HL
	ret			;dcb4   ; fin de saca_colores
pinta_un_dibujo:		; B lineas por C columnas, desde DE
	di			;dcb5   ; sin interrupciones mientras: para escribir en HL
	ld a,c			;dcb6
pinta_un_dibujo_1:
	push bc			;dcb7   ; guarda BC mientras llama a apunta_a_la_vram y linea_de_abajo
	push de			;dcb8   ; guarda DE mientras llama a apunta_a_la_vram y linea_de_abajo
	push hl			;dcb9   ; guarda HL mientras llama a apunta_a_la_vram y linea_de_abajo
pinta_un_dibujo_2:
	push bc			;dcba   ; guarda BC mientras llama a apunta_a_la_vram y linea_de_abajo
	call apunta_a_la_vram		;dcbb   ; para escribir en HL
	ex de,hl			;dcbe   ; HL pasa a DE: para escribir en HL
	ld b,(hl)			;dcbf
	ld c,098h		;dcc0
	out (c),b		;dcc2
	ld c,a			;dcc4
	ld b,000h		;dcc5   ; 0 vueltas
	add hl,bc			;dcc7   ; HL + BC
	ex de,hl			;dcc8   ; HL pasa a DE: 0 vueltas
	call linea_de_abajo		;dcc9   ; cada 64 lineas salta al tercio siguiente
	pop bc			;dccc   ; BC otra vez, como en 0xDCBA
	djnz pinta_un_dibujo_2		;dccd   ; repite desde 0xDCBA, B vueltas: para escribir en HL
	pop hl			;dccf   ; HL otra vez, como en 0xDCB9
	ld de,00040h		;dcd0   ; 64: para sumarlo
	add hl,de			;dcd3   ; HL + 64: para sumarlo
	pop de			;dcd4   ; DE otra vez, como en 0xDCB8
	inc de			;dcd5   ; DE al byte siguiente, para la proxima
	pop bc			;dcd6   ; BC otra vez, como en 0xDCB7
	dec c			;dcd7
	jr nz,pinta_un_dibujo_1		;dcd8   ; no: atras, a 0xDCB7: para escribir en HL
	ei			;dcda   ; vuelven las interrupciones, y con ellas la musica
	ret			;dcdb   ; fin de pinta_un_dibujo
linea_de_abajo:		; Cada 64 lineas salta al tercio siguiente
	push af			;dcdc   ; guarda A y banderas: hace falta para otra cosa (un byte mas abajo)
	inc l			;dcdd   ; un byte mas abajo
	ld a,l			;dcde
	and 03fh		;dcdf   ; A: solo los bits de 0x3F
	jr nz,linea_de_abajo_1		;dce1   ; ha acabado las 64 lineas del tercio?
	ld a,l			;dce3
	sub 040h		;dce4   ; arriba de la columna
	ld l,a			;dce6
	ld a,008h		;dce7   ; del tercio siguiente
	add a,h			;dce9   ; del tercio siguiente + H
	ld h,a			;dcea
linea_de_abajo_1:
	pop af			;dceb   ; A y banderas otra vez, como en 0xDCDC
	ret			;dcec   ; fin de linea_de_abajo
lee_el_teclado:		; Espacio, Q, A, O y P, en los bits 4 a 0 de E
	di			;dced   ; sin interrupciones mientras: las cinco del juego
	ld ix,0dd17h		;dcee   ; las cinco del juego
	ld e,000h		;dcf2
	ld b,005h		;dcf4   ; cinco
lee_esas_teclas:		; B teclas de la tabla IX; un bit de E por cada una
	di			;dcf6   ; sin interrupciones mientras: con Z si esta pulsada
	call una_tecla		;dcf7   ; con Z si esta pulsada
	jr nz,lee_esas_teclas_1		;dcfa   ; no: adelante, a 0xDD01: suelta: un 0
	scf			;dcfc   ; pulsada: un 1
	rl e		;dcfd   ; E: a la izquierda, con el acarreo
	jr lee_esas_teclas_2		;dcff   ; adelante, a 0xDD04
lee_esas_teclas_1:
	and a			;dd01   ; suelta: un 0
	rl e		;dd02   ; E: a la izquierda, con el acarreo
lee_esas_teclas_2:
	inc ix		;dd04   ; IX al byte siguiente
	inc ix		;dd06   ; IX al byte siguiente
	djnz lee_esas_teclas		;dd08   ; repite desde 0xDCF6, 5 vueltas: con Z si esta pulsada
	ei			;dd0a   ; vuelven las interrupciones, y con ellas la musica
	ret			;dd0b   ; fin de lee_esas_teclas
una_tecla:		; Con Z si esta pulsada
	ld a,(ix+000h)		;dd0c   ; elige esa fila en el teclado
	out (0aah),a		;dd0f
	in a,(0a9h)		;dd11   ; un 0 es una tecla pulsada
	and (ix+001h)		;dd13   ; su bit
	ret			;dd16   ; fin de una_tecla

; ----------------------------------------------------------------------
; DATOS teclas_del_juego: Espacio, Q, A, O y P: fila y bit
;   0xdd17..0xdd21  (10 bytes)
DATA_teclas_del_juego:
	defb 0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h	; dd17  ...@.@... 

; ----------------------------------------------------------------------
; DATOS tecla_h_y_su_bit: La H
;   0xdd21..0xdd23  (2 bytes)
DATA_tecla_h_y_su_bit:
	defb 0f3h,020h	; dd21

; ======================================================================
; CODIGO 0xdd23..0xdda5  (130 bytes)
; ======================================================================


lee_el_joystick:		; En los mismos bits que el teclado; el conector es el que dejo elegido la BIOS
	ld a,007h		;dd23   ; el registro 7, el de la mezcla
	out (0a0h),a		;dd25   ; elige el registro del PSG
	in a,(0a2h)		;dd27
	or 0c0h		;dd29   ; los dos puertos del PSG, de salida
	push af			;dd2b   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;dd2c
	out (0a0h),a		;dd2e   ; elige el registro del PSG
	pop af			;dd30   ; A y banderas otra vez: su valor
	out (0a1h),a		;dd31   ; su valor
	ld a,00eh		;dd33   ; el registro 14: el conector
	out (0a0h),a		;dd35   ; elige el registro del PSG
	in a,(0a2h)		;dd37
	ld e,000h		;dd39
	rra			;dd3b   ; arriba
	jr c,lee_el_joystick_1		;dd3c   ; si: adelante, a 0xDD40: abajo
	set 3,e		;dd3e   ; pone el bit 3 de E
lee_el_joystick_1:
	rra			;dd40   ; abajo
	jr c,lee_el_joystick_2		;dd41   ; si: adelante, a 0xDD45: izquierda
	set 2,e		;dd43   ; pone el bit 2 de E
lee_el_joystick_2:
	rra			;dd45   ; izquierda
	jr c,lee_el_joystick_3		;dd46   ; si: adelante, a 0xDD4A: derecha
	set 1,e		;dd48   ; pone el bit 1 de E
lee_el_joystick_3:
	rra			;dd4a   ; derecha
	jr c,lee_el_joystick_4		;dd4b   ; si: adelante, a 0xDD4F: y el disparo
	set 0,e		;dd4d   ; pone el bit 0 de E
lee_el_joystick_4:
	rra			;dd4f   ; y el disparo
	ret c			;dd50   ; sale de lee_el_joystick si hay acarreo: y el disparo
	set 4,e		;dd51   ; pone el bit 4 de E
	ret			;dd53   ; fin de lee_el_joystick
rellena_vram:		; BC bytes de A, desde HL
	di			;dd54   ; sin interrupciones mientras: para escribir en HL
	push af			;dd55   ; guarda A y banderas mientras llama a apunta_a_la_vram
	call apunta_a_la_vram		;dd56   ; para escribir en HL
	pop af			;dd59   ; A y banderas otra vez: a la VRAM
	inc b			;dd5a
rellena_vram_1:
	out (098h),a		;dd5b   ; a la VRAM
	dec c			;dd5d
	jr nz,rellena_vram_1		;dd5e   ; no: atras, a 0xDD5B: a la VRAM
	djnz rellena_vram_1		;dd60   ; repite desde 0xDD5B, B vueltas: a la VRAM
	ei			;dd62   ; vuelven las interrupciones, y con ellas la musica
	ret			;dd63   ; fin de rellena_vram
copia_a_vram:		; BC bytes de HL, a DE
	di			;dd64   ; sin interrupciones mientras: para escribir en HL
	ex de,hl			;dd65   ; HL pasa a DE, y al reves
	call apunta_a_la_vram		;dd66   ; para escribir en HL
	ex de,hl			;dd69   ; HL pasa a DE: para escribir en HL
copia_a_vram_1:
	ld a,(hl)			;dd6a   ; lee el byte que toca: a la VRAM
	out (098h),a		;dd6b   ; a la VRAM
	inc hl			;dd6d   ; HL al byte siguiente, para la proxima
	dec bc			;dd6e   ; BC, una vuelta menos
	ld a,b			;dd6f   ; queda algo en BC?
	or c			;dd70   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_1		;dd71   ; no: atras, a 0xDD6A: a la VRAM
	ei			;dd74   ; vuelven las interrupciones, y con ellas la musica
	ret			;dd75   ; fin de copia_a_vram
color_al_msx:		; Del color del Spectrum al del MSX
	push hl			;dd76   ; guarda HL: hace falta para otra cosa
	push bc			;dd77   ; guarda BC: hace falta para otra cosa
	ld b,a			;dd78
	and 007h		;dd79   ; A: solo los bits de 7
	ld c,a			;dd7b
	ld a,b			;dd7c
	and 078h		;dd7d   ; A: solo los bits de 0x78
	rrca			;dd7f   ; A: gira a la derecha
	rrca			;dd80   ; A: gira a la derecha
	rrca			;dd81   ; A: gira a la derecha
	ld l,a			;dd82
	and 008h		;dd83   ; A: solo los bits de 8
	or c			;dd85
	ld c,a			;dd86
	ld a,l			;dd87
	ld hl,0dda5h		;dd88   ; el color del MSX para cada uno, sin brillo y con brillo
	add a,l			;dd8b   ; A + el color del MSX para cada uno
	ld l,a			;dd8c
	ld a,h			;dd8d
	adc a,000h		;dd8e   ; A + 0, con el acarreo
	ld h,a			;dd90
	ld b,(hl)			;dd91
	ld hl,0dda5h		;dd92   ; el color del MSX para cada uno, sin brillo y con brillo
	ld a,c			;dd95
	add a,l			;dd96   ; A + el color del MSX para cada uno
	ld l,a			;dd97
	ld a,h			;dd98
	adc a,000h		;dd99   ; A + 0, con el acarreo
	ld h,a			;dd9b
	ld a,(hl)			;dd9c   ; lee el byte que toca
	rlca			;dd9d   ; A: gira a la izquierda
	rlca			;dd9e   ; A: gira a la izquierda
	rlca			;dd9f   ; A: gira a la izquierda
	rlca			;dda0   ; A: gira a la izquierda
	or b			;dda1
	pop bc			;dda2   ; BC otra vez, como en 0xDD77
	pop hl			;dda3   ; HL otra vez, como en 0xDD76
	ret			;dda4   ; fin de color_al_msx

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El color del MSX para cada uno, sin brillo y con
;   brillo
;   0xdda5..0xddb5  (16 bytes)
DATA_colores_del_spectrum:
	defb 001h,004h,006h,00dh,00ch,005h,00ah,00eh,001h,004h,006h,008h,002h,007h,00bh,00fh	; dda5  ................

; ======================================================================
; CODIGO 0xddb5..0xdde3  (46 bytes)
; ======================================================================


apunta_a_la_vram:		; Para escribir en HL
	push af			;ddb5   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;ddb6
	out (099h),a		;ddb7   ; al VDP
	ld a,h			;ddb9
	and 03fh		;ddba   ; solo 14 bits de direccion
	or 040h		;ddbc   ; bit 6: es para escribir
	out (099h),a		;ddbe   ; al VDP
	ex (sp),hl			;ddc0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;ddc1   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;ddc2   ; A y banderas otra vez, como en 0xDDB5
	ret			;ddc3   ; fin de apunta_a_la_vram
mira_el_truco:		; Con W, E, S y T a la vez, las vidas dejan de gastarse
	ld ix,0dde3h		;ddc4   ; W, E, S y T
	ld e,000h		;ddc8
	ld b,004h		;ddca   ; cuatro teclas
	call lee_esas_teclas		;ddcc   ; B teclas de la tabla IX
	ld a,e			;ddcf
	and 00fh		;ddd0   ; A: solo los bits de 0x0F
	cp 00fh		;ddd2   ; las cuatro a la vez?
	ret nz			;ddd4   ; no: sale de mira_el_truco
	xor a			;ddd5   ; un nop
	ld (0b3eeh),a		;ddd6   ; en lugar de cada resta de vidas
	ld (0b3f5h),a		;ddd9   ; guarda la segunda resta de vidas del jugador 1
	ld (0b402h),a		;dddc   ; guarda la primera resta de vidas del jugador 2
	ld (0b409h),a		;dddf   ; guarda la segunda resta de vidas del jugador 2
	ret			;dde2   ; fin de mira_el_truco

; ----------------------------------------------------------------------
; DATOS teclas_del_truco: W, E, S y T
;   0xdde3..0xddeb  (8 bytes)
DATA_teclas_del_truco:
	defb 0f5h,010h,0f3h,004h,0f5h,001h,0f5h,002h	; dde3  ........

; ======================================================================
; CODIGO 0xddeb..0xe2f2  (1287 bytes)
; ======================================================================


pantalla_en_negro:		; Los colores, a 1
	di			;ddeb   ; sin interrupciones mientras: los colores
	ld hl,02000h		;ddec   ; los colores
	ld a,001h		;ddef   ; negro sobre negro
	ld bc,01800h		;ddf1
	jp rellena_vram		;ddf4   ; BC bytes de A, desde HL
pinta_una_letra:		; La A en HL, con el color de la otra A
	di			;ddf7   ; sin interrupciones: va a usar la pila o el VDP
	push bc			;ddf8   ; guarda BC mientras llama a copia_a_vram y rellena_vram
	push hl			;ddf9   ; guarda HL, que saldra en DE
	ld l,a			;ddfa
	ld h,000h		;ddfb   ; H a cero, para multiplicar solo L
	add hl,hl			;ddfd   ; x 8: sin interrupciones: va a usar la pila o el VDP
	add hl,hl			;ddfe   ; x 8: sin interrupciones: va a usar la pila o el VDP
	add hl,hl			;ddff   ; HL x 2, y ya esta
	ld de,05f00h		;de00   ; ocho bytes por letra, contando desde el codigo 0
	add hl,de			;de03   ; HL + ocho bytes por letra
	pop de			;de04   ; DE, con lo que habia en HL
	ld bc,00008h		;de05
	call copia_a_vram		;de08   ; BC bytes de HL, a DE
	ex de,hl			;de0b   ; HL pasa a DE: BC bytes de HL, a DE
	set 5,h		;de0c   ; los colores estan 0x2000 mas alla
	ex af,af'			;de0e   ; guarda A en el otro juego: BC bytes de A, desde HL
	push af			;de0f   ; guarda A y banderas mientras llama a rellena_vram
	ld bc,00008h		;de10
	call rellena_vram		;de13   ; BC bytes de A, desde HL
	pop af			;de16   ; A y banderas otra vez, como en 0xDE0F
	ex af,af'			;de17   ; recupera el A guardado
	pop bc			;de18   ; BC otra vez, como en 0xDDF8
	ei			;de19   ; vuelven las interrupciones, y con ellas la musica
	ret			;de1a   ; fin de pinta_una_letra
escribe:		; El texto de DE en HL: su color y las letras; la ultima lleva el bit 7
	ld a,(de)			;de1b   ; lee el byte que toca: en colores del MSX
	call color_al_msx		;de1c   ; en colores del MSX
	ex af,af'			;de1f   ; guarda A en el otro juego: sin la marca del final
	inc de			;de20   ; DE al byte siguiente, que es el que toca
escribe_1:
	ld a,(de)			;de21   ; lee el byte que toca: sin la marca del final
	res 7,a		;de22   ; sin la marca del final
	push de			;de24   ; guarda DE mientras llama a pinta_una_letra
	push hl			;de25   ; guarda HL mientras llama a pinta_una_letra
	call pinta_una_letra		;de26   ; la A en HL, con el color de la otra A
	pop hl			;de29   ; HL otra vez: 64 bytes: la columna siguiente
	ld de,00040h		;de2a   ; 64 bytes: la columna siguiente
	add hl,de			;de2d   ; HL + 64 bytes: la columna siguiente
	pop de			;de2e   ; DE otra vez: era la ultima
	ld a,(de)			;de2f   ; era la ultima?
	bit 7,a		;de30   ; bit 7 de A?
	ret nz			;de32   ; sale de escribe si no es cero: era la ultima
	inc de			;de33   ; DE al byte siguiente, para la proxima
	jr escribe_1		;de34   ; atras, a 0xDE21: sin la marca del final
espera_una_tecla:		; Hasta que haya alguna
	call hay_alguna_tecla		;de36   ; con NZ si la hay
	jr z,espera_una_tecla		;de39   ; si: hasta que haya alguna
	ret			;de3b   ; fin de espera_una_tecla
espera_que_suelten:		; Hasta que no haya ninguna
	call hay_alguna_tecla		;de3c   ; con NZ si la hay
	jr nz,espera_que_suelten		;de3f   ; no: hasta que no haya ninguna
	ret			;de41   ; fin de espera_que_suelten
hay_alguna_tecla:		; Con NZ si la hay; mira las nueve primeras filas
	ld c,000h		;de42   ; desde la fila 0
hay_alguna_tecla_1:
	in a,(0aah)		;de44
	and 0f0h		;de46   ; los demas bits, como estaban
	add a,c			;de48   ; A + desde la fila 0
	out (0aah),a		;de49
	in a,(0a9h)		;de4b
	cp 0ffh		;de4d   ; 0xFF: ninguna de esa fila
	ret nz			;de4f   ; sale de hay_alguna_tecla si no es igual (0xFF: ninguna de esa fila)
	inc c			;de50   ; nueve filas
	ld a,009h		;de51   ; 9, a comparar con desde la fila 0
	cp c			;de53   ; 9, a comparar con desde la fila 0, contra desde la fila 0
	ret z			;de54   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;de55   ; atras, a 0xDE44: los demas bits, como estaban
tecla_h:		; Con la H el juego se cuelga: salta a 0x0040, donde no hay nada
	ld ix,0dd21h		;de57   ; la H
	ld e,000h		;de5b
	ld b,001h		;de5d
	call lee_esas_teclas		;de5f   ; B teclas de la tabla IX
	ld a,e			;de62
	and 001h		;de63   ; A: solo los bits de 1
	ret z			;de65   ; sale de tecla_h si es cero
	jp 00040h		;de66   ; aqui no hay BIOS sino RAM a cero: resbala hasta 0x4A38, el cargador, que sigue ahi, y ese llama a donde ya no esta su rutina
resto_de_la_pausa:		; Detras de un jp: aqui no se llega
	call espera_que_suelten		;de69   ; hasta que no haya ninguna
	jr espera_una_tecla		;de6c   ; hasta que haya alguna
pon_la_interrupcion:		; Un jp en 0x0038, y la musica
	di			;de6e   ; sin interrupciones mientras: el codigo de jp
	ld a,0c3h		;de6f   ; 0xC3, para el codigo de jp
	ld (00038h),a		;de71   ; el codigo de jp
	ld hl,interrupcion		;de74   ; en 0x0038, donde salta la interrupcion
	ld (00039h),hl		;de77   ; a la del juego
	call arranca_la_musica		;de7a   ; las tres voces
	ei			;de7d   ; vuelven las interrupciones, y con ellas la musica
	halt			;de7e
	ret			;de7f   ; fin de pon_la_interrupcion
arranca_la_musica:		; Las tres voces
	di			;de80   ; sin interrupciones mientras: la musica, voz A
	xor a			;de81   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,0e702h		;de82   ; la musica, voz A
	call prepara_la_voz		;de85   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;de88
	ld de,0e789h		;de89   ; voz B
	call prepara_la_voz		;de8c   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;de8f
	ld de,0e7c0h		;de90   ; voz C
	call prepara_la_voz		;de93   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;de96   ; fin de arranca_la_musica
calla_la_musica:		; Las tres voces
	di			;de97   ; sin interrupciones mientras: cero: no hay partitura
	xor a			;de98   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;de99   ; cero: no hay partitura
	push de			;de9c   ; guarda DE mientras llama a prepara_la_voz
	call prepara_la_voz		;de9d   ; borra la ficha de la voz A y le apunta la partitura DE
	pop de			;dea0   ; DE otra vez: borra la ficha de la voz A y le apunta
	inc a			;dea1
	push de			;dea2   ; guarda DE mientras llama a prepara_la_voz
	call prepara_la_voz		;dea3   ; borra la ficha de la voz A y le apunta la partitura DE
	pop de			;dea6   ; DE otra vez: borra la ficha de la voz A y le apunta
	inc a			;dea7
	call prepara_la_voz		;dea8   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;deab   ; vuelven las interrupciones, y con ellas la musica
	halt			;deac
	ret			;dead   ; fin de calla_la_musica
interrupcion:		; La musica y los efectos, 50 veces por segundo
	di			;deae   ; sin interrupciones mientras: al VDP
	push af			;deaf   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;deb0   ; al VDP
	and a			;deb2   ; el estado del VDP: asi acepta la interrupcion
	jp p,interrupcion_1		;deb3   ; no es la del cuadro: se va
	push bc			;deb6   ; guarda BC mientras llama a toca_la_musica
	push de			;deb7   ; guarda DE mientras llama a toca_la_musica
	push hl			;deb8   ; guarda HL mientras llama a toca_la_musica
	exx			;deb9   ; cambia al otro juego de registros
	ex af,af'			;deba   ; guarda A en el otro juego
	push af			;debb   ; guarda A y banderas mientras llama a toca_la_musica
	push bc			;debc   ; guarda BC mientras llama a toca_la_musica
	push de			;debd   ; guarda DE mientras llama a toca_la_musica
	push hl			;debe   ; guarda HL mientras llama a toca_la_musica
	push ix		;debf   ; guarda IX mientras llama a toca_la_musica
	push iy		;dec1   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;dec3   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;dec6   ; IY otra vez, como en 0xDEC1
	pop ix		;dec8   ; IX otra vez, como en 0xDEBF
	pop hl			;deca   ; HL otra vez, como en 0xDEBE
	pop de			;decb   ; DE otra vez, como en 0xDEBD
	pop bc			;decc   ; BC otra vez, como en 0xDEBC
	pop af			;decd   ; A y banderas otra vez, como en 0xDEBB
	exx			;dece   ; vuelve a los de antes
	ex af,af'			;decf   ; recupera el A guardado
	pop hl			;ded0   ; HL otra vez: al VDP
	pop de			;ded1   ; DE otra vez: al VDP
	pop bc			;ded2   ; BC otra vez: al VDP
interrupcion_1:
	in a,(099h)		;ded3   ; al VDP
	ld a,0e2h		;ded5   ; el registro 1, otra vez: pantalla encendida con interrupciones
	out (099h),a		;ded7   ; al VDP
	ld a,081h		;ded9
	out (099h),a		;dedb   ; al VDP
	pop af			;dedd   ; A y banderas otra vez, como en 0xDEAF
	ei			;dede   ; vuelven las interrupciones, y con ellas la musica
	ret			;dedf   ; fin de interrupcion
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;dee0   ; guarda A y banderas mientras llama a multiplica
	push de			;dee1   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;dee2   ; 46 bytes por ficha
	call multiplica		;dee5   ; HL = A por DE
	ld de,0e3ddh		;dee8   ; las fichas de las voces
	add hl,de			;deeb   ; HL + las fichas de las voces
	push hl			;deec   ; guarda HL: el bucle lo gasta
	xor a			;deed   ; A a cero, y sin acarreo
	ld b,02eh		;deee   ; 46 vueltas
prepara_la_voz_1:
	ld (hl),a			;def0   ; lo guarda donde apunta HL
	inc hl			;def1   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_1		;def2   ; repite desde 0xDEF0, 46 vueltas
	pop hl			;def4   ; HL otra vez, como en 0xDEEC
	pop de			;def5   ; DE otra vez, como en 0xDEE1
	ld (hl),e			;def6
	inc hl			;def7   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;def8
	inc hl			;def9   ; HL al byte siguiente: el principio y por donde va, iguales
	ld (hl),e			;defa   ; el principio y por donde va, iguales
	inc hl			;defb   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;defc
	pop af			;defd   ; A y banderas otra vez, como en 0xDEE0
	ret			;defe   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;deff   ; la primera ficha
	ld b,003h		;df00
	xor a			;df02   ; A a cero, y sin acarreo
	ld ix,0e3ddh		;df03   ; las fichas de las voces
	ld de,0e3d2h		;df07   ; la copia de los registros del PSG
	ld hl,0e3dah		;df0a   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;df0d   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;df0e   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;df0f   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;df10   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (0e3d0h),a		;df11   ; guarda que voz es
	ld a,(ix+004h)		;df14   ; lo que queda de la nota
	or (ix+005h)		;df17   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;df1a   ; no: un cuadro menos de esta nota
	xor a			;df1d   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;df1e   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;df21   ; por donde va la partitura
	ld b,(ix+003h)		;df24   ; por donde va, byte alto
	ld a,b			;df27   ; BC es cero? (por donde va, byte alto)
	or c			;df28   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;df29   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;df2c
	cp 080h		;df2d   ; 0x80?
	jp c,es_una_nota		;df2f   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;df32   ; A - 0x80
	ld hl,0e3b2h		;df34   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;df37   ; HL, la palabra A de la tabla HL
	jp (hl)			;df3a   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;df3b   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;df3c   ; HL, donde se guarda
	pop af			;df3f   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;df40
	ld hl,0e2f2h		;df41   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;df44   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;df47   ; guarda el periodo
	ld (ix+00bh),h		;df4a   ; guarda el periodo, byte alto
	inc bc			;df4d   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;df4e   ; si hay tono o ruido
	call mezcla_del_canal		;df51   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;df54   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;df57   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;df5b   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;df5e   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;df62   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;df66   ; guarda por donde va la partitura
	ld (ix+003h),b		;df69   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;df6c   ; la duracion de las notas
	ld h,(ix+007h)		;df6f   ; la duracion, byte alto
	ld (ix+004h),l		;df72   ; guarda lo que queda de la nota
	ld (ix+005h),h		;df75   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;df78   ; lo que queda de la nota
	ld h,(ix+005h)		;df7b   ; lo que queda, byte alto
	dec hl			;df7e   ; HL, al byte de antes
	ld (ix+004h),l		;df7f   ; guarda lo que queda de la nota
	ld (ix+005h),h		;df82   ; guarda lo que queda, byte alto
	push ix		;df85   ; IX pasa a IY
	pop iy		;df87   ; y ya esta en IY
	ld d,002h		;df89
	ld c,000h		;df8b
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;df8d   ; espera del volumen
	or a			;df90   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;df91   ; si: adelante, a 0xDF9A: escalones de volumen que quedan
	dec a			;df93   ; espera del volumen - 1
	ld (iy+00ch),a		;df94   ; guarda espera del volumen
	inc c			;df97
	jr paso_de_volumen_3		;df98   ; adelante, a 0xDFBB: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;df9a   ; escalones de volumen que quedan
	or a			;df9d   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;df9e   ; si: adelante, a 0xDFB6
	dec a			;dfa0   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;dfa1   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;dfa4   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;dfa7   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;dfaa   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;dfad   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;dfb0   ; guarda espera del volumen
	inc c			;dfb3
	jr paso_de_volumen_3		;dfb4   ; adelante, a 0xDFBB: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;dfb6   ; IY al byte siguiente
	dec d			;dfb8
	jr nz,paso_de_volumen		;dfb9   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;dfbb
	or a			;dfbc   ; A es cero?
	jr nz,paso_de_volumen_4		;dfbd   ; no: adelante, a 0xDFC6: espera del tono
	bit 0,(ix+02dh)		;dfbf   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;dfc3   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;dfc6   ; IX pasa a IY
	pop iy		;dfc8   ; y ya esta en IY
	ld d,003h		;dfca
	ld c,000h		;dfcc
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;dfce   ; espera del tono
	or a			;dfd1   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;dfd2   ; si: adelante, a 0xDFDB: escalones de tono que quedan
	dec a			;dfd4   ; espera del tono - 1
	ld (iy+010h),a		;dfd5   ; guarda espera del tono
	inc c			;dfd8
	jr paso_de_tono_5		;dfd9   ; adelante, a 0xE026: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;dfdb   ; escalones de tono que quedan
	or a			;dfde   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;dfdf   ; si: adelante, a 0xE021
	dec a			;dfe1   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;dfe2   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;dfe5   ; lo que suma cada escalon de tono
	or a			;dfe8   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;dfe9   ; si el escalon es positivo, lo suma tal cual
	ld a,(iy+01dh)		;dfec   ; lo que suma cada escalon de tono
	cpl			;dfef
	inc a			;dff0   ; lo que suma cada escalon de tono + 1
	ld e,a			;dff1   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;dff2   ; lo que suma la envolvente al periodo
	sub e			;dff5   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;dff6   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;dff9   ; lo que suma al periodo, byte alto
	sbc a,000h		;dffc   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;dffe   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;e000   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;e003   ; adelante, a 0xE018: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;e005   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;e008   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;e00b   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;e00e   ; lo que suma al periodo, byte alto
	adc a,000h		;e011   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;e013   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;e015   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;e018   ; cuadros por escalon de tono
	ld (iy+010h),a		;e01b   ; guarda espera del tono
	inc c			;e01e
	jr paso_de_tono_5		;e01f   ; adelante, a 0xE026: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;e021   ; IY al byte siguiente
	dec d			;e023
	jr nz,paso_de_tono		;e024   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;e026
	or a			;e027   ; A es cero?
	jr nz,saca_la_voz		;e028   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;e02a   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;e02e   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;e031   ; BC otra vez: el volumen
	pop de			;e032   ; DE otra vez: el volumen
	pop hl			;e033   ; HL otra vez: el volumen
	ld a,(ix+009h)		;e034   ; el volumen
	add a,(ix+02ah)		;e037   ; lo que suma la envolvente al volumen
	and 00fh		;e03a   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;e03c   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;e03d   ; el periodo
	add a,(ix+02bh)		;e040   ; lo que suma la envolvente al periodo
	ld (de),a			;e043   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;e044   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;e045   ; el periodo, byte alto
	adc a,(ix+02ch)		;e048   ; lo que suma al periodo, byte alto
	ld (de),a			;e04b   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;e04c   ; DE al byte siguiente, para la proxima
	push de			;e04d   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;e04e   ; 46: para sumarlo
	add ix,de		;e051   ; IX, 46 mas: a lo que sigue
	pop de			;e053   ; DE otra vez, como en 0xE04D
	pop af			;e054   ; A y banderas otra vez, como en 0xDF0D
	inc a			;e055
	inc hl			;e056   ; HL al byte siguiente, para la proxima
	dec b			;e057
	jp nz,una_voz		;e058   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,0e467h		;e05b   ; las cuentas del ruido
	ld d,002h		;e05f
	ld c,000h		;e061
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;e063   ; espera del ruido
	or a			;e066   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;e067   ; si: adelante, a 0xE070: escalones del ruido que quedan
	dec a			;e069   ; espera del ruido - 1
	ld (iy+000h),a		;e06a   ; guarda espera del ruido
	inc c			;e06d
	jr envolvente_del_ruido_3		;e06e   ; adelante, a 0xE091: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;e070   ; escalones del ruido que quedan
	or a			;e073   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;e074   ; si: adelante, a 0xE08C
	dec a			;e076   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;e077   ; guarda escalones del ruido que quedan
	ld a,(0e473h)		;e07a   ; lo que suma su envolvente
	add a,(iy+006h)		;e07d   ; lo que suma cada escalon de ruido
	ld (0e473h),a		;e080   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;e083   ; cuadros por escalon de ruido
	ld (iy+000h),a		;e086   ; guarda espera del ruido
	inc c			;e089
	jr envolvente_del_ruido_3		;e08a   ; adelante, a 0xE091: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;e08c   ; IY al byte siguiente
	dec d			;e08e
	jr nz,envolvente_del_ruido		;e08f   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;e091
	or a			;e092   ; A es cero?
	jr nz,envolvente_del_ruido_4		;e093   ; no: adelante, a 0xE09D: el ruido de base
	ld a,(0e471h)		;e095   ; que envolventes se repiten
	bit 2,a		;e098   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;e09a   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(0e472h)		;e09d   ; el ruido de base
	ld e,a			;e0a0   ; el ruido de base, a E
	ld a,(0e473h)		;e0a1   ; lo que suma su envolvente
	add a,e			;e0a4   ; lo que suma su envolvente + el ruido de base
	ld (0e3d8h),a		;e0a5   ; guarda el periodo del ruido
	call manda_al_psg		;e0a8   ; los once primeros registros, de la copia al PSG
	pop af			;e0ab   ; A y banderas otra vez, como en 0xDEFF
	ret			;e0ac   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;e0ad   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;e0af
arranca_el_volumen_1:
	ld a,(ix+020h)		;e0b1   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;e0b4   ; guarda espera del volumen
	ld a,(ix+016h)		;e0b7   ; cuantos escalones de volumen
	ld (ix+00eh),a		;e0ba   ; guarda escalones de volumen que quedan
	inc ix		;e0bd   ; IX al byte siguiente
	dec d			;e0bf
	jr nz,arranca_el_volumen_1		;e0c0   ; no: atras, a 0xE0B1: cuadros por escalon de volumen
	pop ix		;e0c2   ; IX otra vez, como en 0xE0AD
	ret			;e0c4   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;e0c5
	push ix		;e0c7   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;e0c9   ; cuadros por escalon de tono
	ld (ix+010h),a		;e0cc   ; guarda espera del tono
	ld a,(ix+018h)		;e0cf   ; cuantos escalones de tono
	ld (ix+013h),a		;e0d2   ; guarda escalones de tono que quedan
	inc ix		;e0d5   ; IX al byte siguiente
	dec d			;e0d7
	jr nz,arranca_el_tono_1		;e0d8   ; no: atras, a 0xE0C9: cuadros por escalon de tono
	pop ix		;e0da   ; IX otra vez, como en 0xE0C7
	ret			;e0dc   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;e0dd
	push iy		;e0df   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,0e467h		;e0e1   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;e0e5   ; cuadros por escalon de ruido
	ld (iy+000h),a		;e0e8   ; guarda espera del ruido
	ld a,(iy+004h)		;e0eb   ; cuantos escalones de ruido
	ld (iy+002h),a		;e0ee   ; guarda escalones del ruido que quedan
	inc iy		;e0f1   ; IY al byte siguiente
	dec d			;e0f3
	jr nz,arranca_el_ruido_1		;e0f4   ; no: atras, a 0xE0E5: cuadros por escalon de ruido
	pop iy		;e0f6   ; IY otra vez, como en 0xE0DF
	ret			;e0f8   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;e0f9   ; BC, uno mas
	ld a,(bc)			;e0fa
	ld (ix+009h),a		;e0fb   ; guarda el volumen
	inc bc			;e0fe   ; BC, uno mas
	jp lee_la_partitura		;e0ff   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;e102   ; BC, uno mas
	ld a,(bc)			;e103
	ld de,(0e3d1h)		;e104   ; el tempo
	ld d,000h		;e108
	call multiplica		;e10a   ; HL = A por DE
	ld (ix+006h),l		;e10d   ; guarda la duracion de las notas
	ld (ix+007h),h		;e110   ; guarda la duracion, byte alto
	inc bc			;e113   ; BC, uno mas
	jp lee_la_partitura		;e114   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;e117   ; BC, uno mas
	ld a,(bc)			;e118
	and 009h		;e119   ; A: solo los bits de 9
	ld (ix+008h),a		;e11b   ; guarda si hay tono o ruido
	inc bc			;e11e   ; BC, uno mas
	jp lee_la_partitura		;e11f   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;e122   ; IX pasa a HL
	pop hl			;e124   ; y ya esta en HL
	xor a			;e125   ; A a cero, y sin acarreo
	ld b,02eh		;e126   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;e128   ; lo guarda donde apunta HL
	inc hl			;e129   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;e12a   ; repite desde 0xE128, 46 vueltas: que voz es
	ld a,(0e3d0h)		;e12c   ; que voz es
	ld hl,0e474h		;e12f   ; que voz lleva el ruido
	xor (hl)			;e132   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;e133   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,0e467h		;e136   ; las cuentas del ruido
	ld de,0e468h		;e139
	ld bc,0000ah		;e13c   ; 10 bytes
	ld (hl),a			;e13f   ; lo guarda en las cuentas del ruido
	ldir		;e140   ; copia las cuentas del ruido
	inc de			;e142   ; DE al byte siguiente, que es el que toca
	ld (de),a			;e143   ; lo guarda donde apunta DE
	jp saca_la_voz		;e144   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;e147   ; BC, uno mas
	ld a,(bc)			;e148
	push bc			;e149   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;e14a
	call multiplica		;e14d   ; HL = A por DE
	ld bc,00bb8h		;e150
	push hl			;e153   ; HL pasa a DE
	pop de			;e154   ; y ya esta en DE
	call divide		;e155   ; BC entre DE
	ld a,c			;e158
	ld (0e3d1h),a		;e159   ; guarda el tempo
	pop bc			;e15c   ; BC otra vez, como en 0xE149
	inc bc			;e15d   ; BC, uno mas
	jp lee_la_partitura		;e15e   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;e161   ; BC, uno mas
	ld a,(bc)			;e162
	push af			;e163   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;e164   ; A: solo los bits de 0x1F
	ld (0e472h),a		;e166   ; guarda el ruido de base
	call arranca_el_ruido		;e169   ; carga las dos partes de la envolvente del ruido
	pop af			;e16c   ; A y banderas otra vez: salta
	inc bc			;e16d   ; BC, uno mas
	or a			;e16e   ; sin acarreo
	jp m,lee_la_partitura		;e16f   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;e172   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;e175   ; BC, uno mas
	jp deja_la_partitura		;e176   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;e179   ; el principio de la partitura
	ld b,(ix+001h)		;e17c   ; el principio, byte alto
	ld (ix+002h),c		;e17f   ; guarda por donde va la partitura
	ld (ix+003h),b		;e182   ; guarda por donde va, byte alto
	jp lee_la_partitura		;e185   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;e188   ; BC, uno mas
	ld a,(bc)			;e189
	inc bc			;e18a   ; BC, uno mas
	ld de,00000h		;e18b
orden_ligadura_1:
	push af			;e18e   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;e18f
	push de			;e190   ; guarda DE mientras llama a multiplica
	ld de,(0e3d1h)		;e191   ; el tempo
	ld d,000h		;e195
	call multiplica		;e197   ; HL = A por DE
	pop de			;e19a   ; DE otra vez, como en 0xE190
	add hl,de			;e19b   ; HL + DE
	ex de,hl			;e19c   ; HL pasa a DE, y al reves
	inc bc			;e19d   ; BC, uno mas
	pop af			;e19e   ; A y banderas otra vez: la duracion de las notas
	dec a			;e19f
	jr nz,orden_ligadura_1		;e1a0   ; no: atras, a 0xE18E: el tempo
	ld (ix+006h),l		;e1a2   ; guarda la duracion de las notas
	ld (ix+007h),h		;e1a5   ; guarda la duracion, byte alto
	jp lee_la_partitura		;e1a8   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;e1ab   ; BC, uno mas
	ld a,(bc)			;e1ac
	ld e,a			;e1ad
	or (ix+02dh)		;e1ae   ; que envolventes dan vueltas
	ld (ix+02dh),a		;e1b1   ; guarda que envolventes dan vueltas
	ld a,(0e471h)		;e1b4   ; que envolventes se repiten
	or e			;e1b7   ; que envolventes se repiten, junto con E
	ld (0e471h),a		;e1b8   ; guarda que envolventes se repiten
	inc bc			;e1bb   ; BC, uno mas
	jp lee_la_partitura		;e1bc   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;e1bf   ; BC, uno mas
	res 0,(ix+02dh)		;e1c0   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;e1c4   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;e1c8
	ld de,0000fh		;e1c9
	call multiplica		;e1cc   ; HL = A por DE
	ld de,0e47eh		;e1cf   ; diez de quince bytes y el del disparo, que acaba dentro de la tabla de detras
	add hl,de			;e1d2   ; HL + diez de quince bytes y el del disparo
	push ix		;e1d3   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;e1d5
orden_instrumento_1:
	ld a,(hl)			;e1d7   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;e1d8   ; guarda cuantos escalones de volumen
	inc hl			;e1db   ; HL al byte siguiente, para la proxima
	inc ix		;e1dc   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;e1de
	jp nz,orden_instrumento_1		;e1df   ; no: atras, a 0xE1D7: cuantos escalones de volumen
	pop ix		;e1e2   ; IX otra vez: espera del volumen, a cero
	inc bc			;e1e4   ; BC, uno mas
	ld (ix+00ch),000h		;e1e5   ; espera del volumen, a cero
	ld (ix+00dh),000h		;e1e9   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;e1ed   ; espera del tono, a cero
	ld (ix+011h),000h		;e1f1   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;e1f5   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;e1f9   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;e1fd   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;e201   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;e205   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;e208   ; BC, uno mas
	ld a,(0e471h)		;e209   ; que envolventes se repiten
	res 2,a		;e20c   ; quita el bit 2 de que envolventes se repiten
	ld (0e471h),a		;e20e   ; guarda que envolventes se repiten
	ld a,(bc)			;e211
	ld de,00006h		;e212
	call multiplica		;e215   ; HL = A por DE
	ld de,0e51eh		;e218   ; dos, de seis bytes
	add hl,de			;e21b   ; HL + dos, de seis bytes
	ld iy,0e467h		;e21c   ; las cuentas del ruido
	ld (iy+000h),000h		;e220   ; espera del ruido, a cero
	ld (iy+001h),000h		;e224   ; espera del ruido, parte 2, a cero
	ld d,006h		;e228
orden_instrumento_de_ruido_1:
	ld a,(hl)			;e22a   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;e22b   ; guarda cuantos escalones de ruido
	inc hl			;e22e   ; HL al byte siguiente, para la proxima
	inc iy		;e22f   ; IY al byte siguiente
	dec d			;e231
	jr nz,orden_instrumento_de_ruido_1		;e232   ; no: atras, a 0xE22A: cuantos escalones de ruido
	xor a			;e234   ; A a cero, para lo que suma su envolvente
	ld (0e473h),a		;e235   ; guarda lo que suma su envolvente
	inc bc			;e238   ; BC, uno mas
	ld a,(0e3d0h)		;e239   ; que voz es
	ld (0e474h),a		;e23c   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;e23f   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;e242   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;e243
	ld e,a			;e244
	ld d,009h		;e245
	ld a,(0e3d0h)		;e247   ; que voz es
mezcla_del_canal_1:
	dec a			;e24a   ; que voz es - 1
	jp m,mezcla_del_canal_2		;e24b   ; ya esta en el bit de esta voz
	scf			;e24e   ; acarreo: mezcla_del_canal dice que no
	rl e		;e24f   ; E: a la izquierda, con el acarreo
	sla d		;e251   ; D: x 2
	jr mezcla_del_canal_1		;e253   ; atras, a 0xE24A: ya esta en el bit de esta voz
mezcla_del_canal_2:
	ld a,(0e3d9h)		;e255   ; la mezcla de los canales
	or d			;e258   ; la mezcla de los canales, junto con D
	and e			;e259   ; la mezcla de los canales, solo lo comun con E
	ld (0e3d9h),a		;e25a   ; guarda la mezcla de los canales
	pop de			;e25d   ; DE otra vez, como en 0xE242
	ret			;e25e   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(0e3d0h)		;e25f   ; que voz es
	inc bc			;e262   ; BC, uno mas
	add a,a			;e263   ; dos bytes por voz
	ld l,a			;e264   ; que voz es + que voz es, a L
	ld h,000h		;e265
	ld a,(bc)			;e267
	inc bc			;e268   ; BC, uno mas
	ld de,0e475h		;e269   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;e26c   ; HL + por donde seguir tras cada frase
	ld (hl),c			;e26d   ; guarda C en por donde seguir tras cada frase
	inc hl			;e26e   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;e26f   ; guarda B en por donde seguir tras cada frase
	ld hl,0e52ah		;e270   ; donde empieza cada una
	call elemento_de_la_tabla		;e273   ; HL, la palabra A de la tabla HL
	ld b,h			;e276
	ld c,l			;e277
	jp lee_la_partitura		;e278   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(0e3d0h)		;e27b   ; que voz es
	add a,a			;e27e   ; x 2: que voz es
	ld l,a			;e27f   ; que voz es + que voz es, a L
	ld h,000h		;e280
	ld de,0e475h		;e282   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;e285   ; HL + por donde seguir tras cada frase
	ld c,(hl)			;e286   ; C, byte bajo de la direccion leida
	inc hl			;e287   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;e288   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;e289   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;e28c   ; BC, uno mas
	call transporte_de_la_voz		;e28d   ; HL, donde se guarda
	ld a,(bc)			;e290
	inc bc			;e291   ; BC, uno mas
	ld (hl),a			;e292   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;e293   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(0e3d0h)		;e296   ; que voz es
	ld l,a			;e299   ; que voz es, a L
	ld h,000h		;e29a
	ld de,0e47bh		;e29c   ; 7045 menos, al sumarlo
	add hl,de			;e29f   ; HL + 7045 menos, al sumarlo
	ret			;e2a0   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;e2a1
	and a			;e2a4   ; mira si A es cero
	ret z			;e2a5   ; sale de multiplica si es cero
	push bc			;e2a6   ; guarda BC: el bucle lo gasta
	ld b,008h		;e2a7   ; 8 vueltas
multiplica_1:
	srl a		;e2a9   ; A: entre 2
	jr nc,multiplica_2		;e2ab   ; no: adelante, a 0xE2AE
	add hl,de			;e2ad   ; HL + DE
multiplica_2:
	sla e		;e2ae   ; E: x 2
	rl d		;e2b0   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;e2b2   ; repite desde 0xE2A9, 8 vueltas
	pop bc			;e2b4   ; BC otra vez, como en 0xE2A6
	ret			;e2b5   ; fin de multiplica
divide:		; BC entre DE
	push af			;e2b6   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;e2b7
	ld a,b			;e2ba
	ld b,010h		;e2bb   ; dieciseis vueltas
divide_1:
	rl c		;e2bd   ; C: a la izquierda, con el acarreo
	rla			;e2bf   ; A: a la izquierda, con el acarreo
	adc hl,hl		;e2c0   ; HL + HL
	sbc hl,de		;e2c2   ; HL - DE
	jr nc,divide_2		;e2c4   ; no: adelante, a 0xE2C7
	add hl,de			;e2c6   ; HL + DE
divide_2:
	ccf			;e2c7   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;e2c8   ; repite desde 0xE2BD, 16 vueltas
	rl c		;e2ca   ; C: a la izquierda, con el acarreo
	rla			;e2cc   ; A: a la izquierda, con el acarreo
	ld b,a			;e2cd
	pop af			;e2ce   ; A y banderas otra vez, como en 0xE2B6
	ret			;e2cf   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;e2d0   ; guarda A y banderas: hace falta para otra cosa (dos bytes por elemento)
	add a,a			;e2d1   ; dos bytes por elemento
	add a,l			;e2d2
	ld l,a			;e2d3
	jr nc,elemento_de_la_tabla_1		;e2d4   ; no: adelante, a 0xE2D7
	inc h			;e2d6
elemento_de_la_tabla_1:
	ld a,(hl)			;e2d7   ; lee el byte que toca
	inc hl			;e2d8   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;e2d9
	ld l,a			;e2da
	pop af			;e2db   ; A y banderas otra vez, como en 0xE2D0
	ret			;e2dc   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,0e3d2h		;e2dd   ; la copia de los registros del PSG
	ld a,000h		;e2e0
	ld d,00bh		;e2e2   ; once registros
manda_al_psg_1:
	push af			;e2e4   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;e2e5   ; C, de la copia de los registros del PSG
	out (0a0h),a		;e2e6   ; elige el registro del PSG
	ld a,c			;e2e8   ; la copia de los registros del PSG, a A
	out (0a1h),a		;e2e9   ; su valor
	pop af			;e2eb   ; A y banderas otra vez, como en 0xE2E4
	inc a			;e2ec
	inc hl			;e2ed   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;e2ee   ; once registros - 1
	jr nz,manda_al_psg_1		;e2ef   ; no: atras, a 0xE2E4: elige el registro del PSG
	ret			;e2f1   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0xe2f2..0xe3b2  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; e2f2  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; e302  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; e312  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; e322  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; e332  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; e342  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; e352  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; e362  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; e372  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; e382  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; e392  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; e3a2  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0xe3b2..0xe3d0  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 0f9h,0e0h,017h,0e1h,079h,0e1h,002h,0e1h,075h,0e1h,047h,0e1h,088h,0e1h,0bfh,0e1h	; e3b2  ....y...u.G.....
	defb 061h,0e1h,008h,0e2h,0abh,0e1h,022h,0e1h,05fh,0e2h,07bh,0e2h,08ch,0e2h	; e3c2  a....."._.{...

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG, las tres fichas de 46 bytes y las cuentas del ruido
;   0xe3d0..0xe475  (165 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e3d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e3e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e3f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e400  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e410  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e420  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e460  ................
	defb 000h,000h,000h,000h,000h	; e470

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0xe475..0xe47e  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; e475  .........

; ----------------------------------------------------------------------
; DATOS instrumentos: Diez de quince bytes y el del disparo, que acaba dentro
;   de la tabla de detras
;   0xe47e..0xe51e  (160 bytes)
DATA_instrumentos:
	defb 00ah,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,002h,000h,000h,000h,000h,00ah	; e47e  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,001h,000h,000h,000h,000h,006h,000h	; e48e  ................
	defb 01eh,000h,000h,0feh,000h,0e2h,000h,000h,001h,000h,001h,000h,000h,004h,000h,000h	; e49e  ................
	defb 000h,000h,0ffh,000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,001h,001h,001h	; e4ae  ................
	defb 000h,004h,0fch,002h,0feh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; e4be  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,007h,000h,001h,001h,000h,0feh	; e4ce  ................
	defb 000h,001h,0ffh,000h,001h,000h,000h,000h,000h,001h,001h,001h,001h,000h,002h,0fch	; e4de  ................
	defb 002h,0feh,000h,001h,001h,001h,001h,000h,008h,008h,001h,001h,000h,001h,0ffh,0fch	; e4ee  ................
	defb 004h,000h,002h,002h,001h,001h,000h,001h,001h,000h,000h,000h,0feh,002h,000h,000h	; e4fe  ................
	defb 000h,001h,001h,000h,000h,000h,00ah,000h,001h,006h,000h,0ffh,000h,001h,001h,000h	; e50e  ................

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos, de seis bytes
;   0xe51e..0xe52a  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,003h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; e51e  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Donde empieza cada una; de la 5 a la 20, la misma
;   que la 0
;   0xe52a..0xe554  (42 bytes)
DATA_frases_de_la_musica:
	defb 054h,0e5h,07ch,0e5h,0a7h,0e5h,0d2h,0e5h,089h,0e6h,054h,0e5h,054h,0e5h,054h,0e5h	; e52a  T.|.......T.T.T.
	defb 054h,0e5h,054h,0e5h,054h,0e5h,054h,0e5h,054h,0e5h,054h,0e5h,054h,0e5h,054h,0e5h	; e53a  T.T.T.T.T.T.T.T.
	defb 054h,0e5h,054h,0e5h,054h,0e5h,054h,0e5h,054h,0e5h	; e54a  T.T.T.T.T.

; ----------------------------------------------------------------------
; DATOS notas_de_las_frases: Cinco frases
;   0xe554..0xe702  (430 bytes)
DATA_notas_de_las_frases:
	defb 087h,000h,08ah,000h,081h,001h,089h,000h,083h,00ch,018h,083h,003h,018h,084h,015h	; e554  ................
	defb 084h,083h,00ch,013h,083h,003h,013h,084h,015h,084h,083h,00ch,018h,083h,003h,018h	; e564  ................
	defb 084h,015h,084h,083h,00ch,013h,015h,08dh,087h,000h,08ah,000h,081h,001h,089h,000h	; e574  ................
	defb 083h,006h,01ch,01fh,081h,009h,024h,081h,001h,01ch,01fh,024h,081h,009h,01ch,081h	; e584  ......$....$....
	defb 001h,01fh,024h,01ch,081h,009h,01fh,081h,001h,024h,027h,028h,081h,009h,024h,01fh	; e594  ..$......$'(..$.
	defb 081h,001h,08dh,087h,000h,08ah,000h,081h,001h,089h,000h,083h,006h,01bh,01fh,081h	; e5a4  ................
	defb 009h,024h,081h,001h,01bh,01fh,024h,081h,009h,01bh,081h,001h,01fh,024h,01bh,081h	; e5b4  .$....$......$..
	defb 009h,01fh,081h,001h,024h,026h,027h,081h,009h,024h,02bh,081h,001h,08dh,087h,003h	; e5c4  ....$&'..$+.....
	defb 08ah,000h,081h,001h,083h,002h,01bh,083h,00ah,01ch,083h,00ch,01fh,021h,083h,006h	; e5d4  .............!..
	defb 01fh,083h,00ch,01ch,083h,006h,01ah,083h,002h,01bh,083h,00ah,01ch,083h,00ch,01ah	; e5e4  ................
	defb 018h,083h,002h,01bh,083h,004h,01ch,083h,006h,01ah,083h,002h,01bh,083h,004h,01ch	; e5f4  ................
	defb 083h,00ch,01ah,083h,002h,016h,083h,004h,017h,083h,00ch,015h,013h,01fh,01fh,01eh	; e604  ................
	defb 01dh,01dh,083h,00ch,01dh,083h,006h,01fh,083h,002h,01bh,083h,010h,01ch,083h,00ch	; e614  ................
	defb 01ah,018h,083h,006h,01ah,083h,002h,01bh,083h,064h,01ch,083h,00ch,01dh,01dh,01dh	; e624  .........d......
	defb 083h,006h,01fh,083h,002h,01bh,083h,010h,01ch,083h,00ch,01ah,018h,083h,006h,01ah	; e634  ................
	defb 083h,002h,01bh,083h,010h,01ch,083h,00ch,015h,021h,083h,006h,01fh,083h,012h,021h	; e644  .........!.....!
	defb 083h,002h,01bh,083h,00ah,01ch,083h,00ch,01ah,018h,01ah,01ah,01ah,083h,006h,01ch	; e654  ................
	defb 083h,012h,01fh,083h,00ch,013h,083h,002h,01bh,083h,00ah,01ch,083h,002h,01bh,083h	; e664  ................
	defb 00ah,01ch,083h,006h,018h,018h,018h,083h,00ch,018h,083h,006h,013h,083h,00ch,015h	; e674  ................
	defb 018h,024h,018h,00ch,08dh,083h,018h,024h,083h,006h,024h,083h,012h,026h,083h,018h	; e684  .$.....$..$..&..
	defb 024h,021h,083h,002h,020h,083h,00ah,021h,083h,054h,01fh,083h,00ch,023h,023h,083h	; e694  $!.. ..!.T...##.
	defb 006h,026h,083h,012h,028h,083h,00ch,029h,01fh,01dh,01fh,083h,002h,01ch,083h,004h	; e6a4  .&..(..)........
	defb 01dh,083h,05ah,01ch,083h,018h,01dh,083h,006h,01dh,083h,012h,01fh,083h,018h,021h	; e6b4  ..Z............!
	defb 024h,083h,002h,027h,083h,00ah,028h,083h,030h,028h,083h,00ch,028h,026h,024h,083h	; e6c4  $..'..(.0(..(&$.
	defb 00ch,026h,024h,021h,083h,006h,01eh,083h,002h,025h,083h,010h,026h,083h,00ch,028h	; e6d4  .&$!.....%..&..(
	defb 083h,006h,02bh,083h,002h,027h,083h,010h,028h,083h,030h,026h,083h,001h,026h,027h	; e6e4  ..+..'..(.0&..&'
	defb 028h,029h,02ah,02bh,083h,012h,084h,083h,006h,01fh,01fh,01fh,01fh,08dh	; e6f4  ()*+..........

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0xe702..0xe789  (135 bytes)
DATA_musica_voz_1:
	defb 085h,064h,08eh,000h,080h,00dh,08eh,005h,08ch,000h,08eh,00ch,08ch,000h,08eh,00ah	; e702  .d..............
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,002h,08ch,000h,08eh,00ch	; e712  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,005h,08ch,000h,08eh,00ch,08ch,000h,08eh,00ah	; e722  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,002h,08ch,000h,08eh,00ch	; e732  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,005h,08ch,000h,08eh,00ch	; e742  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,002h,08ch,000h,08eh,007h	; e752  ................
	defb 08ch,000h,08eh,00ch,08ch,000h,08eh,00ah,08ch,000h,08eh,005h,08ch,000h,08eh,00ch	; e762  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,002h,08ch,000h,08eh,007h	; e772  ................
	defb 08ch,000h,08eh,00ch,08ch,000h,082h	; e782

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0xe789..0xe7c0  (55 bytes)
DATA_musica_voz_2:
	defb 085h,064h,08eh,000h,080h,00eh,08eh,01dh,08ch,003h,080h,00ch,08eh,029h,08ch,003h	; e789  .d...........)..
	defb 080h,00dh,08eh,01dh,08ch,004h,08eh,029h,080h,00ch,08ch,004h,083h,080h,084h,084h	; e799  .......)........
	defb 084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,080h,00dh,08eh,01dh,08ch,004h	; e7a9  ................
	defb 08eh,029h,080h,00ch,08ch,004h,082h	; e7b9

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La partitura, tercera voz
;   0xe7c0..0xe847  (135 bytes)
DATA_musica_voz_3:
	defb 085h,064h,08eh,000h,080h,00bh,08eh,011h,08ch,001h,08eh,018h,08ch,001h,08eh,016h	; e7c0  .d..............
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,00eh,08ch,002h,08eh,018h	; e7d0  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,011h,08ch,001h,08eh,018h,08ch,001h,08eh,016h	; e7e0  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,00eh,08ch,002h,08eh,018h	; e7f0  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,011h,08ch,001h,08eh,018h	; e800  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,00eh,08ch,002h,08eh,013h	; e810  ................
	defb 08ch,001h,08eh,018h,08ch,001h,08eh,016h,08ch,001h,08eh,011h,08ch,001h,08eh,018h	; e820  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,00eh,08ch,002h,08eh,013h	; e830  ................
	defb 08ch,001h,08eh,018h,08ch,001h,082h	; e840

; ----------------------------------------------------------------------
; DATOS efecto_del_galope: Se repite sin parar
;   0xe847..0xe863  (28 bytes)
DATA_efecto_del_galope:
	defb 085h,064h,081h,008h,080h,007h,083h,001h,088h,028h,083h,005h,084h,083h,001h,088h	; e847  .d.......(......
	defb 023h,083h,005h,084h,083h,001h,088h,014h,083h,00ah,084h,082h	; e857  #...........

; ----------------------------------------------------------------------
; DATOS efecto_del_disparo: Un golpe de ruido que se apaga
;   0xe863..0xe876  (19 bytes)
DATA_efecto_del_disparo:
	defb 085h,064h,081h,009h,080h,00eh,087h,00ah,083h,002h,03ch,080h,00ah,081h,001h,083h	; e863  .d........<.....
	defb 00ah,03ch,08bh	; e873

; ----------------------------------------------------------------------
; DATOS relleno_E876: Ceros hasta el final del fichero
;   0xe876..0xe8d1  (91 bytes)
DATA_relleno_E876:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e876  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e886  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e896  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e8a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e8b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e1h	; e8c6  ...........
