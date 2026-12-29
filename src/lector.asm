; ==========================================================================
; WELLS & FARGO - MSX (Topo Soft) - el que lee la portada y el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04a38


; ======================================================================
; CODIGO 0x4a38..0x4b2d  (245 bytes)
; ======================================================================


carga_los_cuatro_bloques:		; La portada, que se ejecuta, los tres del juego y a jugar
	ld ix,084d0h		;4a38   ; la portada: el codigo que la pinta y sus datos
	ld de,01bbdh		;4a3c   ; 7.101 bytes
	ld sp,04650h		;4a3f   ; la pila, por debajo de este lector
	ld a,0ffh		;4a42   ; la marca de los bloques de datos
	scf			;4a44   ; leer, no comprobar
	call 0cb77h		;4a45   ; la rutina de leer, donde la dejo el BASIC: la copia de aqui solo se usa a medias
	call 084d0h		;4a48   ; pinta la portada
	ld ix,06000h		;4a4b   ; el primer bloque del juego: letras y trozos del decorado
	ld de,02000h		;4a4f   ; 8.192 bytes
	ld a,0ffh		;4a52   ; la marca de datos
	scf			;4a54   ; leer, no comprobar
	call 0cb77h		;4a55   ; a su sitio
	ld ix,08000h		;4a58   ; el segundo: baldosas, figuras y casi todo el programa
	ld de,04351h		;4a5c   ; 17.233 bytes
	ld a,0ffh		;4a5f   ; la marca de datos
	scf			;4a61   ; leer, no comprobar
	call 0cb77h		;4a62   ; a su sitio
	ld ix,0c351h		;4a65   ; el tercero: el resto. Pisa la rutina de leer de 0xCB77 mientras se usa
	ld de,02580h		;4a69   ; 9.600 bytes
	ld a,0ffh		;4a6c   ; la marca de datos
	scf			;4a6e   ; leer, no comprobar
	call 0cb77h		;4a6f   ; no falla porque con el primer bit ya ha saltado a la copia de aqui
	jp 0a784h		;4a72   ; entra en el juego
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX. Se entra por el original, en 0xCB77, y se sigue aqui
	ld hl,fin_de_lectura		;4a75   ; la rutina: apaga el motor y repone el borde
	push hl			;4a78   ; guarda HL: se saca mas adelante, en otra parte
	push af			;4a79   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,008h		;4a7a
	out (0abh),a		;4a7c
	ld a,00eh		;4a7e
	out (0a0h),a		;4a80   ; elige el registro del PSG
	pop af			;4a82   ; A y banderas otra vez, como en 0x4A79
	inc d			;4a83
	ex af,af'			;4a84   ; guarda A en el otro juego
	dec d			;4a85
	di			;4a86   ; sin interrupciones mientras: mide medio pulso y cambia el borde
	ld a,005h		;4a87
	ld c,a			;4a89
	cp a			;4a8a
espera_el_tono:		; Hasta oirlo
	call un_flanco		;4a8b   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;4a8e   ; no: hasta oirlo
	ld hl,00415h		;4a90
espera_el_tono_1:
	djnz espera_el_tono_1		;4a93   ; repite desde 0x4A93, B vueltas
	dec hl			;4a95
	ld a,h			;4a96   ; queda algo en HL?
	or l			;4a97   ; cero si los dos bytes de HL lo son
	jr nz,espera_el_tono_1		;4a98   ; no: atras, a 0x4A93
	call dos_flancos		;4a9a   ; mide un pulso entero
	jr nc,espera_el_tono		;4a9d   ; no: hasta oirlo
espera_el_tono_2:
	ld b,09ch		;4a9f
	call dos_flancos		;4aa1   ; mide un pulso entero
	jr nc,espera_el_tono		;4aa4   ; no: hasta oirlo
	ld a,0c6h		;4aa6
	cp b			;4aa8
	jr nc,espera_el_tono		;4aa9   ; no: hasta oirlo
	inc h			;4aab
	jr nz,espera_el_tono_2		;4aac   ; no: atras, a 0x4A9F: mide un pulso entero
busca_el_sincronismo:		; El pulso corto
	ld b,0c9h		;4aae
	call un_flanco		;4ab0   ; mide medio pulso y cambia el borde
	jr nc,espera_el_tono		;4ab3   ; no: hasta oirlo
	ld a,b			;4ab5
	cp 0d4h		;4ab6
	jr nc,busca_el_sincronismo		;4ab8   ; no: el pulso corto
	call un_flanco		;4aba   ; mide medio pulso y cambia el borde
	ret nc			;4abd   ; sale de busca_el_sincronismo si un_flanco vuelve con NC
	ld h,000h		;4abe
	ld b,0b0h		;4ac0
	jr busca_el_sincronismo_5		;4ac2   ; adelante, a 0x4ADC: mide un pulso entero
busca_el_sincronismo_1:
	ex af,af'			;4ac4   ; guarda A en el otro juego
	jr nz,busca_el_sincronismo_2		;4ac5   ; no: adelante, a 0x4ACC
	ld (ix+000h),l		;4ac7
	jr busca_el_sincronismo_3		;4aca   ; adelante, a 0x4AD6
busca_el_sincronismo_2:
	rr c		;4acc
	xor l			;4ace
	ret nz			;4acf   ; sale de busca_el_sincronismo si no es cero
	ld a,c			;4ad0
	rla			;4ad1
	ld c,a			;4ad2
	inc de			;4ad3   ; DE al byte siguiente, para la proxima
	jr busca_el_sincronismo_4		;4ad4   ; adelante, a 0x4AD8: mide un pulso entero
busca_el_sincronismo_3:
	inc ix		;4ad6   ; IX al byte siguiente
busca_el_sincronismo_4:
	dec de			;4ad8
	ex af,af'			;4ad9   ; recupera el A guardado: mide un pulso entero
	ld b,0b2h		;4ada
busca_el_sincronismo_5:
	ld l,001h		;4adc
busca_el_sincronismo_6:
	call dos_flancos		;4ade   ; mide un pulso entero
	ret nc			;4ae1   ; sale de busca_el_sincronismo si dos_flancos vuelve con NC
	ld a,0cbh		;4ae2
	cp b			;4ae4
	rl l		;4ae5
	ld b,0b0h		;4ae7
	jp nc,busca_el_sincronismo_6		;4ae9   ; con el primer bit, la copia de 0xCB77 salta a esta: es una direccion fija
	ld a,h			;4aec
	xor l			;4aed
	ld h,a			;4aee
	ld a,d			;4aef   ; DE es cero?
	or e			;4af0   ; cero si los dos bytes de DE lo son
	jr nz,busca_el_sincronismo_1		;4af1   ; no: atras, a 0x4AC4
	ld a,h			;4af3
	cp 001h		;4af4
	ret			;4af6   ; sale con las banderas de esa comparacion de busca_el_sincronismo
dos_flancos:		; Mide un pulso entero
	call un_flanco		;4af7   ; mide medio pulso y cambia el borde
	ret nc			;4afa   ; sale de dos_flancos si un_flanco vuelve con NC
un_flanco:		; Mide medio pulso y cambia el borde
	ld a,016h		;4afb
un_flanco_1:
	dec a			;4afd
	jr nz,un_flanco_1		;4afe   ; no: atras, a 0x4AFD
	and a			;4b00   ; mira si A es cero
un_flanco_2:
	inc b			;4b01
	nop			;4b02
	ret z			;4b03   ; sale de un_flanco si es cero
	ld a,000h		;4b04
	in a,(0a2h)		;4b06
	cpl			;4b08
	xor c			;4b09
	and 080h		;4b0a
	jp z,un_flanco_2		;4b0c   ; si: atras, a 0x4B01
	ld a,c			;4b0f
	cpl			;4b10
	ld c,a			;4b11
	ld a,r		;4b12
	and 00fh		;4b14
	out (099h),a		;4b16   ; al VDP
	ld a,087h		;4b18
	out (099h),a		;4b1a   ; al VDP
	scf			;4b1c   ; acarreo: un_flanco dice que no
	ret			;4b1d   ; sale con acarreo de un_flanco
fin_de_lectura:		; Apaga el motor y repone el borde
	ld e,013h		;4b1e
	ld a,009h		;4b20
	out (0abh),a		;4b22
	ld a,001h		;4b24
	out (099h),a		;4b26   ; al VDP
	ld a,087h		;4b28
	out (099h),a		;4b2a   ; al VDP
	ret			;4b2c   ; fin de fin_de_lectura
