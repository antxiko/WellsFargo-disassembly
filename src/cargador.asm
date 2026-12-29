; ==========================================================================
; WELLS & FARGO - MSX (Topo Soft) - el arranque del cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0cb20


; ======================================================================
; CODIGO 0xcb20..0xcb3a  (26 bytes)
; ======================================================================


arranque:		; Busca la RAM, la pone en las cuatro paginas, copia el lector a su sitio y salta a el
	call 0c350h		;cb20   ; la RAM de cada pagina, a 0xE291
	call 0cc3eh		;cb23   ; la pone en la pagina 0
	call 0cc43h		;cb26   ; en la 1
	call 0cc48h		;cb29   ; y en la 2
	ld hl,0cb3ah		;cb2c   ; el lector, tal como viene en la cinta
	ld de,04a38h		;cb2f   ; adonde se ejecuta, por debajo de todo lo que va a cargar
	ld bc,000f5h		;cb32   ; 245 bytes
	ldir		;cb35   ; el lector, a su sitio
	jp 04a38h		;cb37   ; y a leer el juego
