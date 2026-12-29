; ==========================================================================
; WELLS & FARGO - MSX (Topo Soft) - el que pone la RAM en cada pagina
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0cc2f


; ----------------------------------------------------------------------
; DATOS suelto_CC2F: Las otras tres entradas de lo que sigue, para las ranuras
;   de antes
;   0xcc2f..0xcc3e  (15 bytes)
DATA_suelto_CC2F:
	defb 021h,091h,0e2h,018h,019h,021h,091h,0e2h,018h,01ah,021h,091h,0e2h,018h,01bh	; cc2f  !....!....!....

; ======================================================================
; CODIGO 0xcc3e..0xcc75  (55 bytes)
; ======================================================================


ranura_de_la_pagina_0:		; La que encontro ranuras.asm
	ld hl,0e293h		;cc3e   ; la tabla que dejo ranuras.asm
	jr ranura_de_la_pagina_2_1		;cc41   ; los bits de la pagina 0
ranura_de_la_pagina_1:		; La que encontro ranuras.asm
	ld hl,0e293h		;cc43   ; la tabla que dejo ranuras.asm
	jr ranura_de_la_pagina_2_2		;cc46   ; los bits de la pagina 1
ranura_de_la_pagina_2:		; La que encontro ranuras.asm
	ld hl,0e293h		;cc48   ; la tabla que dejo ranuras.asm
	jr ranura_de_la_pagina_2_3		;cc4b   ; los bits de la pagina 2
ranura_de_la_pagina_2_1:
	ld d,003h		;cc4d   ; los dos bits de esa pagina
	ld e,0fch		;cc4f
	jr cambia_esa_ranura		;cc51   ; con su subranura
ranura_de_la_pagina_2_2:
	ld d,00ch		;cc53   ; los dos bits de esa pagina
	ld e,0f3h		;cc55
	jr cambia_esa_ranura		;cc57   ; con su subranura
ranura_de_la_pagina_2_3:
	ld d,030h		;cc59   ; los dos bits de esa pagina
	ld e,0cfh		;cc5b
cambia_esa_ranura:		; Con su subranura
	di			;cc5d   ; sin interrupciones: va a usar la pila o el VDP
	ld a,(hl)			;cc5e   ; lee la tabla que dejo ranuras.asm
	and d			;cc5f
	ld b,a			;cc60
	ld a,(0ffffh)		;cc61
	cpl			;cc64
	and e			;cc65
	or b			;cc66
	ld (0ffffh),a		;cc67
	dec hl			;cc6a
	ld a,(hl)			;cc6b   ; lee la tabla que dejo ranuras.asm
	and d			;cc6c
	ld b,a			;cc6d
	in a,(0a8h)		;cc6e   ; las ranuras de las cuatro paginas
	and e			;cc70
	or b			;cc71
	out (0a8h),a		;cc72   ; las ranuras de las cuatro paginas
	ret			;cc74   ; fin de cambia_esa_ranura
