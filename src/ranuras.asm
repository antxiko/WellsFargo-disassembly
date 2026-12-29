; ==========================================================================
; WELLS & FARGO - MSX (Topo Soft) - el que busca la RAM
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c350


; ======================================================================
; CODIGO 0xc350..0xc3d2  (130 bytes)
; ======================================================================


busca_la_ram:		; En las cuatro paginas
	di			;c350   ; sin interrupciones mientras: las que hay
	ld a,(08000h)		;c351
	push af			;c354   ; guarda A y banderas mientras llama a guarda_las_ranuras y busca_en_una_pagina
	call guarda_las_ranuras		;c355   ; las que hay
	ld hl,00024h		;c358
	ld (0c3b3h),hl		;c35b   ; lo escribe dentro de la instruccion de 0xC3B2
	ld hl,04000h		;c35e
	call busca_en_una_pagina		;c361   ; prueba las dieciseis ranuras
	ld hl,08000h		;c364
	call busca_en_una_pagina		;c367   ; prueba las dieciseis ranuras
	ld hl,0c3d2h		;c36a   ; lo que se copia a 0xAFC8
	ld de,0afc8h		;c36d
	ld bc,0007ah		;c370
	ldir		;c373   ; copia lo que se copia
	ld hl,0afc8h		;c375
	ld (0c3b3h),hl		;c378   ; lo escribe dentro de la instruccion de 0xC3B2
	ld hl,00000h		;c37b
	call busca_en_una_pagina		;c37e   ; prueba las dieciseis ranuras
	call guarda_las_nuevas		;c381   ; las de la RAM
	ld a,(0e290h)		;c384
	out (0a8h),a		;c387   ; las ranuras de las cuatro paginas
	ld a,(0e291h)		;c389
	ld (0ffffh),a		;c38c
	pop af			;c38f   ; A y banderas otra vez, como en 0xC354
	ld (08000h),a		;c390
	ei			;c393   ; vuelven las interrupciones, y con ellas la musica
	ret			;c394   ; fin de busca_la_ram
guarda_las_ranuras:		; Las que hay
	ld hl,0e290h		;c395
	jr guarda_las_nuevas_1		;c398   ; adelante, a 0xC39D: las ranuras de las cuatro paginas
guarda_las_nuevas:		; Las de la RAM
	ld hl,0e292h		;c39a
guarda_las_nuevas_1:
	in a,(0a8h)		;c39d   ; las ranuras de las cuatro paginas
	ld (hl),a			;c39f   ; lo guarda donde apunta HL: las ranuras de las cuatro paginas
	inc hl			;c3a0   ; HL al byte siguiente, que es el que toca
	ld a,(0ffffh)		;c3a1
	cpl			;c3a4
	ld (hl),a			;c3a5   ; lo guarda donde apunta HL
	ret			;c3a6   ; fin de guarda_las_nuevas
busca_en_una_pagina:		; Prueba las dieciseis ranuras
	ld a,080h		;c3a7
	ld c,004h		;c3a9
busca_en_una_pagina_1:
	and 083h		;c3ab
	ld b,004h		;c3ad   ; 4 vueltas
busca_en_una_pagina_2:
	push af			;c3af   ; guarda A y banderas mientras llama a la BIOS
	push bc			;c3b0   ; guarda BC mientras llama a la BIOS
	push hl			;c3b1   ; guarda HL mientras llama a la BIOS
	call 00024h		;c3b2   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop hl			;c3b5   ; HL otra vez, como en 0xC3B1
	ld (hl),020h		;c3b6
	ld a,(hl)			;c3b8   ; lee el byte que toca
	cp 020h		;c3b9
	jr nz,busca_en_una_pagina_3		;c3bb   ; no: adelante, a 0xC3C4
	ld (hl),0fah		;c3bd
	ld a,(hl)			;c3bf   ; lee el byte que toca
	cp 0fah		;c3c0
	jr z,busca_en_una_pagina_4		;c3c2   ; si: adelante, a 0xC3CF
busca_en_una_pagina_3:
	pop bc			;c3c4   ; BC otra vez, como en 0xC3B0
	pop af			;c3c5   ; A y banderas otra vez, como en 0xC3AF
	add a,004h		;c3c6
	djnz busca_en_una_pagina_2		;c3c8   ; repite desde 0xC3AF, 4 vueltas
	inc a			;c3ca
	dec c			;c3cb
	jr nz,busca_en_una_pagina_1		;c3cc   ; no: atras, a 0xC3AB: 4 vueltas
	ret			;c3ce   ; fin de busca_en_una_pagina
busca_en_una_pagina_4:
	pop bc			;c3cf   ; saca BC, que se guardo antes de llegar aqui
	pop af			;c3d0   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;c3d1   ; fin de busca_en_una_pagina

; ----------------------------------------------------------------------
; DATOS buscador_mudado: Lo que se copia a 0xAFC8: la ENASLT de la BIOS, para
;   poder cambiar la pagina 0
;   0xc3d2..0xc44d  (123 bytes)
DATA_buscador_mudado:
	defb 0cdh,0e8h,0afh,0fah,0d5h,0afh,0dbh,0a8h,0a1h,0b0h,0d3h,0a8h,0c9h,0e5h,0cdh,00ch	; c3d2  ................
	defb 0b0h,04fh,006h,000h,07dh,0a4h,0b2h,021h,0c5h,0fch,009h,077h,0e1h,079h,018h,0e0h	; c3e2  .O..}..!...w.y..
	defb 0f5h,07ch,007h,007h,0e6h,003h,05fh,03eh,0c0h,007h,007h,01dh,0f2h,0f1h,0afh,05fh	; c3f2  .|...._>......._
	defb 02fh,04fh,0f1h,0f5h,0e6h,003h,03ch,047h,03eh,0abh,0c6h,055h,010h,0fch,057h,0a3h	; c402  /O....<G>..U..W.
	defb 047h,0f1h,0a7h,0c9h,0f5h,07ah,0e6h,0c0h,04fh,0f1h,0f5h,057h,0dbh,0a8h,047h,0e6h	; c412  G....z..O..W..G.
	defb 03fh,0b1h,0d3h,0a8h,07ah,00fh,00fh,0e6h,003h,057h,03eh,0abh,0c6h,055h,015h,0f2h	; c422  ?...z....W>..U..
	defb 024h,0b0h,0a3h,057h,07bh,02fh,067h,03ah,0ffh,0ffh,02fh,06fh,0a4h,0b2h,032h,0ffh	; c432  $..W{/g:../o..2.
	defb 0ffh,078h,0d3h,0a8h,0f1h,0e6h,003h,0c9h,0ffh,0ffh,0e1h	; c442  .x.........
