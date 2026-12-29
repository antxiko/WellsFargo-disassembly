; ==========================================================================
; WELLS & FARGO - MSX (Topo Soft) - la escena del final
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l80c6h:	equ 0x080c6

; ======================================================================
; CODIGO 0x8000..0x80a0  (160 bytes)
; ======================================================================


escena_del_final:		; La taberna, 256 pasos, el texto y a borrar toda la memoria
	di			;8000   ; mientras se prepara
	call pon_la_interrupcion_final		;8001   ; la musica y su interrupcion
	ld hl,00000h		;8004   ; el paso cero
	ld (080a0h),hl		;8007   ; guarda el paso de la escena
	ei			;800a   ; ya puede sonar
paso_de_la_escena:		; Rehace la imagen en la memoria, pega lo que se mueve y la manda entera
	call rehace_la_imagen		;800b   ; la imagen, sin nadie
	call el_pianista		;800e   ; el del piano
	call las_bailarinas		;8011   ; las del escenario
	call la_jarra		;8014   ; la que corre por la barra
	call el_camarero		;8017   ; el que esta detras de la barra
	call a_la_pantalla_del_final		;801a   ; y a la pantalla
	ld hl,(080a0h)		;801d   ; un paso mas
	inc hl			;8020   ; HL al byte siguiente de el paso de la escena
	ld (080a0h),hl		;8021   ; guarda el paso de la escena
	ld a,h			;8024   ; hasta 256
	cp 001h		;8025   ; el paso de la escena, byte alto: 1?
	jr c,paso_de_la_escena		;8027   ; si: rehace la imagen en la memoria, pega lo que se mueve y la manda entera
	ld a,014h		;8029   ; veinte copias de 6.912 bytes: un segundo escaso
espera_del_final:		; Veinte copias de la memoria sobre si misma
	ld hl,00001h		;802b
	ld de,00001h		;802e
	ld bc,01b00h		;8031   ; 6912 bytes
	ldir		;8034   ; copia BC bytes de HL a DE
	dec a			;8036
	jr nz,espera_del_final		;8037   ; no: veinte copias de la memoria sobre si misma
	call calla_la_musica_final		;8039   ; silencio
	di			;803c   ; sin interrupciones mientras: los colores, a 1
	call pantalla_en_negro_final		;803d   ; los colores, a 1
	ld de,082e0h		;8040   ; el texto, en una pantalla negra
	ld hl,00000h		;8043
	call escribe_final		;8046   ; el texto de DE en HL
	ld de,08301h		;8049
	ld hl,00010h		;804c
	call escribe_final		;804f   ; el texto de DE en HL
	ld de,08322h		;8052   ; el color, las letras y, en la ultima, el bit 7
	ld hl,00020h		;8055
	call escribe_final		;8058   ; el texto de DE en HL
	ld de,08343h		;805b
	ld hl,00030h		;805e
	call escribe_final		;8061   ; el texto de DE en HL
	ld de,08364h		;8064
	ld hl,00808h		;8067
	call escribe_final		;806a   ; el texto de DE en HL
	ld de,08385h		;806d
	ld hl,00818h		;8070
	call escribe_final		;8073   ; el texto de DE en HL
	ld de,082d8h		;8076   ; THE END y el aviso de que todo es inventado
	ld hl,01320h		;8079
	call escribe_final		;807c   ; el texto de DE en HL
	ld a,0c8h		;807f   ; doscientas copias
espera_y_borra:		; Unos veinte segundos con el texto, y a borrar la memoria
	ld bc,04000h		;8081   ; de 16 K cada una
	ld hl,00001h		;8084
	ld de,00001h		;8087
	ldir		;808a   ; copia BC bytes de HL a DE
	dec a			;808c
	jr nz,espera_y_borra		;808d   ; no: unos veinte segundos con el texto, y a borrar la memoria
	call pantalla_en_negro_final		;808f   ; la pantalla se apaga
	ld hl,00000h		;8092   ; desde la direccion 0
	ld de,00001h		;8095   ; al byte siguiente
	ld (hl),000h		;8098   ; un cero
	ld bc,00000h		;809a   ; pide los 65.536 bytes, este programa incluido
	ldir		;809d   ; no llega: las interrupciones siguen y 0x0038 ya esta borrado. Se cuelga con la pantalla en negro
	ret			;809f   ; fin de espera_y_borra

; ----------------------------------------------------------------------
; DATOS cuentas_del_final: El paso y por donde va cada lista
;   0x80a0..0x80aa  (10 bytes)
DATA_cuentas_del_final:
	defb 000h,000h,01fh,082h,016h,082h,077h,082h,032h,082h	; 80a0  ......w.2.

; ======================================================================
; CODIGO 0x80aa..0x81eb  (321 bytes)
; ======================================================================


a_la_pantalla_del_final:		; Los tres tercios; los colores, solo la primera vez
	ei			;80aa   ; vuelven las interrupciones, y con ellas la musica
	halt			;80ab   ; espera al cuadro
	ld hl,00000h		;80ac   ; los puntos del primer tercio
	ld de,0c000h		;80af
	call saca_un_tercio		;80b2   ; 32 columnas de 64 lineas, desde el orden de la pantalla del Spectrum
	halt			;80b5
	ld hl,00800h		;80b6
	ld de,0c800h		;80b9
	call saca_un_tercio		;80bc   ; 32 columnas de 64 lineas, desde el orden de la pantalla del Spectrum
	halt			;80bf
	ld hl,01000h		;80c0
	ld de,0d000h		;80c3   ; el color, las letras y, en la ultima, el bit 7
L_80C6:
	call saca_un_tercio		;80c6   ; 32 columnas de 64 lineas, desde el orden de la pantalla del Spectrum
	ld hl,02000h		;80c9
	ld de,0d800h		;80cc
	call saca_los_colores		;80cf   ; ocho filas de 32
	ld hl,02800h		;80d2
	ld de,0d900h		;80d5
	call saca_los_colores		;80d8   ; ocho filas de 32
	ld hl,03000h		;80db
	ld de,0da00h		;80de   ; los colores de las ocho primeras filas
	call saca_los_colores		;80e1   ; ocho filas de 32
	ld a,0c3h		;80e4   ; 0xC3, para el primer paso de la rutina de sacar los puntos
	ld (l80c6h),a		;80e6   ; guarda el primer paso de la rutina de sacar los puntos: un call que pasa a ser un jp
	ret			;80e9   ; fin de a_la_pantalla_del_final
saca_un_tercio:		; 32 columnas de 64 lineas, desde el orden de la pantalla del Spectrum
	di			;80ea   ; sin interrupciones mientras: 32 vueltas
	ld b,020h		;80eb   ; 32 vueltas
saca_un_tercio_1:
	push bc			;80ed   ; guarda BC mientras llama a apunta_a_la_vram_final y linea_de_abajo_spectrum
	push de			;80ee   ; guarda DE mientras llama a apunta_a_la_vram_final y linea_de_abajo_spectrum
	push hl			;80ef   ; guarda HL mientras llama a apunta_a_la_vram_final y linea_de_abajo_spectrum
	call apunta_a_la_vram_final		;80f0   ; para escribir en HL
	ex de,hl			;80f3   ; HL pasa a DE: para escribir en HL
	ld c,040h		;80f4
saca_un_tercio_2:
	push bc			;80f6   ; guarda BC mientras llama a linea_de_abajo_spectrum
	ld a,(hl)			;80f7   ; lee el byte que toca: a la VRAM
	out (098h),a		;80f8   ; a la VRAM
	call linea_de_abajo_spectrum		;80fa   ; las lineas van en el orden de la pantalla del Spectrum
	pop bc			;80fd   ; BC otra vez, como en 0x80F6
	dec c			;80fe
	jr nz,saca_un_tercio_2		;80ff   ; no: atras, a 0x80F6: a la VRAM
	pop hl			;8101   ; HL otra vez, como en 0x80EF
	ld de,00040h		;8102   ; 64: para sumarlo
	add hl,de			;8105   ; HL + 64: para sumarlo
	pop de			;8106   ; DE otra vez, como en 0x80EE
	inc de			;8107   ; DE al byte siguiente, para la proxima
	pop bc			;8108   ; BC otra vez, como en 0x80ED
	djnz saca_un_tercio_1		;8109   ; repite desde 0x80ED, 32 vueltas: para escribir en HL
	ei			;810b   ; vuelven las interrupciones, y con ellas la musica
	ret			;810c   ; fin de saca_un_tercio
saca_los_colores:		; Ocho filas de 32
	di			;810d   ; sin interrupciones mientras: 32 vueltas
	ld b,020h		;810e   ; 32 vueltas
saca_los_colores_1:
	push bc			;8110   ; guarda BC mientras llama a apunta_a_la_vram_final y color_al_msx_final
	push de			;8111   ; guarda DE mientras llama a apunta_a_la_vram_final y color_al_msx_final
	push hl			;8112   ; guarda HL mientras llama a apunta_a_la_vram_final y color_al_msx_final
	call apunta_a_la_vram_final		;8113   ; para escribir en HL
	ex de,hl			;8116   ; HL pasa a DE: para escribir en HL
	ld c,008h		;8117
saca_los_colores_2:
	push bc			;8119   ; guarda BC mientras llama a color_al_msx_final
	ld a,(hl)			;811a   ; lee el byte que toca: del color del Spectrum al del MSX
	call color_al_msx_final		;811b   ; del color del Spectrum al del MSX
	ld b,008h		;811e   ; 8 vueltas
saca_los_colores_3:
	out (098h),a		;8120   ; a la VRAM
	ex (sp),hl			;8122   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8123   ; tiempo muerto: el VDP no va mas deprisa
	djnz saca_los_colores_3		;8124   ; repite desde 0x8120, 8 vueltas: a la VRAM
	ld bc,00020h		;8126   ; 32: para sumarlo
	add hl,bc			;8129   ; HL + 32: para sumarlo
	pop bc			;812a   ; BC otra vez, como en 0x8119
	dec c			;812b
	jr nz,saca_los_colores_2		;812c   ; no: atras, a 0x8119: del color del Spectrum al del MSX
	pop hl			;812e   ; HL otra vez, como en 0x8112
	ld de,00040h		;812f   ; 64: para sumarlo
	add hl,de			;8132   ; HL + 64: para sumarlo
	pop de			;8133   ; DE otra vez, como en 0x8111
	inc de			;8134   ; DE al byte siguiente, para la proxima
	pop bc			;8135   ; BC otra vez, como en 0x8110
	djnz saca_los_colores_1		;8136   ; repite desde 0x8110, 32 vueltas: para escribir en HL
	ei			;8138   ; vuelven las interrupciones, y con ellas la musica
	ret			;8139   ; fin de saca_los_colores
rehace_la_imagen:		; 6.912 bytes: una pantalla del Spectrum entera
	ld hl,08e2fh		;813a   ; una pantalla del Spectrum
	ld de,0c000h		;813d
	ld bc,01b00h		;8140   ; 6912 bytes
	ldir		;8143   ; copia una pantalla del Spectrum
	ret			;8145   ; fin de rehace_la_imagen
el_pianista:		; El dibujo que diga su lista
	ld hl,(080a2h)		;8146   ; por donde va la lista
	ld a,(hl)			;8149   ; lee por donde va la lista del pianista
	cp 080h		;814a   ; 0x80: vuelta a empezar
	jr z,el_pianista_1		;814c   ; si: adelante, a 0x8159: la lista, desde el principio
	inc hl			;814e   ; HL al byte siguiente de por donde va la lista del pianista
	ld (080a2h),hl		;814f   ; guarda por donde va la lista del pianista
	ld b,078h		;8152   ; la linea 120
	ld c,01ch		;8154   ; la columna 28
	jp pega_un_dibujo		;8156   ; el dibujo A en la columna C y la linea B de la imagen
el_pianista_1:
	ld hl,0821fh		;8159   ; la lista, desde el principio
	ld (080a2h),hl		;815c   ; guarda por donde va la lista del pianista
	jr el_pianista		;815f   ; el dibujo que diga su lista
las_bailarinas:		; El dibujo que diga su lista
	ld hl,(080a4h)		;8161   ; por donde va la lista de las bailarinas
	ld a,(hl)			;8164   ; lee por donde va la lista de las bailarinas
	cp 080h		;8165   ; por donde va la lista de las bailarinas: 0x80?
	jr z,las_bailarinas_1		;8167   ; si: adelante, a 0x8174: la lista, desde el principio
	inc hl			;8169   ; HL al byte siguiente de por donde va la lista de las bailarinas
	ld (080a4h),hl		;816a   ; guarda por donde va la lista de las bailarinas
	ld b,018h		;816d   ; la linea 24
	ld c,012h		;816f   ; la columna 18
	jp pega_un_dibujo		;8171   ; el dibujo A en la columna C y la linea B de la imagen
las_bailarinas_1:
	ld hl,08216h		;8174   ; la lista, desde el principio
	ld (080a4h),hl		;8177   ; guarda por donde va la lista de las bailarinas
	jr las_bailarinas		;817a   ; el dibujo que diga su lista
el_camarero:		; El dibujo que diga su lista
	ld hl,(080a8h)		;817c   ; por donde va la lista del camarero
	ld a,(hl)			;817f   ; lee por donde va la lista del camarero
	cp 080h		;8180   ; por donde va la lista del camarero: 0x80?
	jr z,el_camarero_1		;8182   ; si: adelante, a 0x818F: la lista, desde el principio
	inc hl			;8184   ; HL al byte siguiente de por donde va la lista del camarero
	ld (080a8h),hl		;8185   ; guarda por donde va la lista del camarero
	ld b,038h		;8188   ; la linea 56
	ld c,00eh		;818a   ; la columna 14
	jp pega_un_dibujo		;818c   ; el dibujo A en la columna C y la linea B de la imagen
el_camarero_1:
	ld hl,08232h		;818f   ; la lista, desde el principio
	ld (080a8h),hl		;8192   ; guarda por donde va la lista del camarero
	jr el_camarero		;8195   ; el dibujo que diga su lista
la_jarra:		; Va de lado a lado de la barra
	ld hl,(080a6h)		;8197   ; por donde va la lista de la jarra
	ld a,(hl)			;819a   ; lee por donde va la lista de la jarra
	cp 080h		;819b   ; por donde va la lista de la jarra: 0x80?
	jr z,la_jarra_1		;819d   ; si: adelante, a 0x81AE: la lista, desde el principio
	cp 0ffh		;819f   ; 0xFF: en este paso no sale
	jr z,la_jarra_no_sale		;81a1   ; si: en ese paso no se ve
	inc hl			;81a3   ; HL al byte siguiente de por donde va la lista de la jarra
	ld c,(hl)			;81a4   ; C, de por donde va la lista de la jarra
	inc hl			;81a5   ; HL al byte siguiente de por donde va la lista de la jarra
	ld (080a6h),hl		;81a6   ; guarda por donde va la lista de la jarra
	ld b,049h		;81a9   ; la linea 73, encima de la barra
	jp pega_un_dibujo		;81ab   ; el dibujo A en la columna C y la linea B de la imagen
la_jarra_1:
	ld hl,08277h		;81ae   ; la lista, desde el principio
	ld (080a6h),hl		;81b1   ; guarda por donde va la lista de la jarra
	jr la_jarra		;81b4   ; va de lado a lado de la barra
la_jarra_no_sale:		; En ese paso no se ve
	inc hl			;81b6   ; HL al byte siguiente de dibujo y columna
	ld (080a6h),hl		;81b7   ; guarda por donde va la lista de la jarra
	ret			;81ba   ; fin de la_jarra_no_sale
pega_un_dibujo:		; El dibujo A en la columna C y la linea B de la imagen
	add a,a			;81bb   ; dos bytes por dibujo
	ld l,a			;81bc   ; por donde va la lista del + por donde va la lista, a L
	ld h,000h		;81bd
	ld de,081fch		;81bf   ; trece
	add hl,de			;81c2   ; HL + trece
	ld a,(hl)			;81c3   ; lee el byte que toca
	inc hl			;81c4   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;81c5   ; H, de trece
	ld l,a			;81c6   ; trece, a L
	ld a,(hl)			;81c7   ; el alto
	ld (081ebh),a		;81c8   ; guarda el alto del dibujo
	inc hl			;81cb   ; HL al byte siguiente: el ancho
	ld a,(hl)			;81cc   ; el ancho
	ld (081ech),a		;81cd   ; guarda el ancho del dibujo
	inc hl			;81d0   ; HL al byte siguiente, para la proxima
	push hl			;81d1   ; guarda HL, que saldra en DE
	ld hl,0c000h		;81d2
	ld a,b			;81d5   ; la linea 120, a A
	and a			;81d6   ; mira si A es cero
	jr z,pega_un_dibujo_2		;81d7   ; si: adelante, a 0x81DE: el ancho del dibujo
pega_un_dibujo_1:
	call linea_de_abajo_spectrum		;81d9   ; las lineas van en el orden de la pantalla del Spectrum
	djnz pega_un_dibujo_1		;81dc   ; repite desde 0x81D9, B vueltas: las lineas van en el orden
pega_un_dibujo_2:
	add hl,bc			;81de   ; HL + BC
	pop de			;81df   ; DE, con lo que habia en HL
	ld a,(081ech)		;81e0   ; el ancho del dibujo
	ld c,a			;81e3   ; el ancho del dibujo, a C
	ld a,(081ebh)		;81e4   ; el alto del dibujo
	ld b,a			;81e7   ; el alto del dibujo, a B
	jp copia_el_dibujo		;81e8   ; B lineas de C bytes

; ----------------------------------------------------------------------
; DATOS medidas_del_dibujo: Alto y ancho
;   0x81eb..0x81ed  (2 bytes)
DATA_medidas_del_dibujo:
	defb 000h,000h	; 81eb

; ======================================================================
; CODIGO 0x81ed..0x81fc  (15 bytes)
; ======================================================================


linea_de_abajo_spectrum:		; Las lineas van en el orden de la pantalla del Spectrum
	inc h			;81ed
	ld a,h			;81ee   ; ha acabado las ocho lineas de la fila?
	and 007h		;81ef   ; A: solo los bits de 7
	ret nz			;81f1   ; sale de linea_de_abajo_spectrum si no es cero: ha acabado las ocho lineas de la fila
	ld a,l			;81f2   ; la fila siguiente
	add a,020h		;81f3   ; A + 0x20
	ld l,a			;81f5
	ret c			;81f6   ; sale de linea_de_abajo_spectrum si hay acarreo
	ld a,h			;81f7   ; y el tercio siguiente
	sub 008h		;81f8   ; A - 8
	ld h,a			;81fa
	ret			;81fb   ; fin de linea_de_abajo_spectrum

; ----------------------------------------------------------------------
; DATOS donde_esta_cada_dibujo: Trece
;   0x81fc..0x8216  (26 bytes)
DATA_donde_esta_cada_dibujo:
	defb 02fh,0a9h,0d1h,0abh,073h,0aeh,015h,0b1h,0b7h,0b3h,059h,0b6h,0d3h,0b6h,04dh,0b7h	; 81fc  /...s.....Y...M.
	defb 0c7h,0b7h,059h,0b8h,0ebh,0b8h,07dh,0b9h,086h,0b9h	; 820c  ..Y...}...

; ----------------------------------------------------------------------
; DATOS lista_de_las_bailarinas: Que dibujo toca en cada paso, hasta 0x80
;   0x8216..0x821f  (9 bytes)
DATA_lista_de_las_bailarinas:
	defb 000h,001h,002h,001h,000h,003h,004h,003h,080h	; 8216  .........

; ----------------------------------------------------------------------
; DATOS lista_del_pianista: Que dibujo toca en cada paso, hasta 0x80
;   0x821f..0x8232  (19 bytes)
DATA_lista_del_pianista:
	defb 005h,006h,005h,006h,005h,006h,005h,007h,005h,006h,005h,006h,007h,005h,006h,007h	; 821f  ................
	defb 005h,006h,080h	; 822f

; ----------------------------------------------------------------------
; DATOS lista_del_camarero: Que dibujo toca en cada paso, hasta 0x80
;   0x8232..0x8277  (69 bytes)
DATA_lista_del_camarero:
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; 8232  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; 8242  ................
	defb 008h,008h,008h,008h,008h,008h,008h,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8252  ................
	defb 00ah,00ah,00ah,00ah,00ah,009h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; 8262  ................
	defb 008h,008h,008h,008h,080h	; 8272

; ----------------------------------------------------------------------
; DATOS lista_de_la_jarra: Dibujo y columna; con 0xFF no sale
;   0x8277..0x82d8  (97 bytes)
DATA_lista_de_la_jarra:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8277  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00bh,000h,00bh,001h,00bh,002h,00bh	; 8287  ................
	defb 003h,00bh,004h,00bh,005h,00bh,006h,00bh,007h,00bh,008h,00bh,009h,00bh,00ah,00bh	; 8297  ................
	defb 00bh,00bh,00ch,00bh,00dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 82a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,00ch,00dh,00ch,00ch,00ch,00bh,00ch,00ah,00ch,009h,00ch,008h	; 82b7  ................
	defb 00ch,007h,00ch,006h,00ch,005h,00ch,004h,00ch,003h,00ch,002h,00ch,001h,00ch,000h	; 82c7  ................
	defb 080h	; 82d7

; ----------------------------------------------------------------------
; DATOS textos_del_final: THE END y el aviso de que todo es inventado
;   0x82d8..0x83a6  (206 bytes)
DATA_textos_del_final:
	defb 046h,054h,048h,045h,020h,045h,04eh,0c4h,045h,020h,020h,04ch,04fh,053h,020h,020h	; 82d8  FTHE EN.E  LOS  
	defb 048h,045h,043h,048h,04fh,053h,020h,059h,020h,050h,045h,052h,053h,04fh,04eh,041h	; 82e8  HECHOS Y PERSONA
	defb 04ah,045h,053h,020h,051h,055h,045h,020h,0a0h,045h,020h,020h,041h,050h,041h,052h	; 82f8  JES QUE .E  APAR
	defb 045h,043h,045h,04eh,020h,045h,04eh,020h,045h,053h,054h,045h,020h,056h,049h,044h	; 8308  ECEN EN ESTE VID
	defb 045h,04fh,04ah,055h,045h,047h,04fh,020h,020h,0a0h,045h,020h,020h,053h,04fh,04eh	; 8318  EOJUEGO  .E  SON
	defb 020h,050h,052h,04fh,044h,055h,043h,054h,04fh,020h,044h,045h,020h,04ch,041h,020h	; 8328   PRODUCTO DE LA 
	defb 049h,04dh,041h,047h,049h,04eh,041h,043h,049h,04fh,0ceh,045h,020h,020h,044h,045h	; 8338  IMAGINACIO.E  DE
	defb 04ch,020h,041h,055h,054h,04fh,052h,020h,02eh,020h,02eh,020h,02eh,020h,02eh,020h	; 8348  L AUTOR . . . . 
	defb 02eh,020h,02eh,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,045h,020h,020h,043h	; 8358  . .        .E  C
	defb 055h,041h,04ch,051h,055h,049h,045h,052h,020h,050h,041h,052h,045h,043h,049h,044h	; 8368  UALQUIER PARECID
	defb 04fh,020h,043h,04fh,04eh,020h,04ch,041h,020h,020h,020h,020h,0a0h,045h,020h,020h	; 8378  O CON LA    .E  
	defb 052h,045h,041h,04ch,049h,044h,041h,044h,020h,045h,053h,020h,050h,055h,052h,041h	; 8388  REALIDAD ES PURA
	defb 020h,043h,04fh,049h,04eh,043h,049h,044h,045h,04eh,043h,049h,041h,0aeh	; 8398   COINCIDENCIA.

; ======================================================================
; CODIGO 0x83a6..0x844b  (165 bytes)
; ======================================================================


copia_el_dibujo:		; B lineas de C bytes
	push bc			;83a6   ; guarda BC mientras llama a linea_de_abajo_spectrum
	push hl			;83a7   ; guarda HL: hace falta para otra cosa
copia_el_dibujo_1:
	ld a,(de)			;83a8   ; lee el byte que toca
	ld (hl),a			;83a9   ; lo guarda donde apunta HL
	inc hl			;83aa   ; HL al byte siguiente, para la proxima
	inc de			;83ab   ; DE al byte siguiente, para la proxima
	dec c			;83ac   ; el ancho del dibujo - 1
	jr nz,copia_el_dibujo_1		;83ad   ; no: atras, a 0x83A8
	pop hl			;83af   ; HL otra vez: las lineas van en el orden de la pantalla
	call linea_de_abajo_spectrum		;83b0   ; las lineas van en el orden de la pantalla del Spectrum
	pop bc			;83b3   ; BC otra vez, como en 0x83A6
	djnz copia_el_dibujo		;83b4   ; repite desde 0x83A6, B vueltas
	ret			;83b6   ; fin de copia_el_dibujo
pantalla_en_negro_final:		; Los colores, a 1
	di			;83b7   ; sin interrupciones mientras: los colores
	ld hl,02000h		;83b8   ; los colores
	ld a,001h		;83bb   ; negro sobre negro
	ld bc,01800h		;83bd
	jp rellena_vram_final		;83c0   ; BC bytes de A, desde HL
pinta_una_letra_final:		; Las letras del juego siguen en 0x5F00
	di			;83c3   ; sin interrupciones: va a usar la pila o el VDP
	push bc			;83c4   ; guarda BC mientras llama a copia_a_vram_final y rellena_vram_final
	push hl			;83c5   ; guarda HL, que saldra en DE
	ld l,a			;83c6
	ld h,000h		;83c7   ; H a cero, para multiplicar solo L
	add hl,hl			;83c9   ; x 8: sin interrupciones: va a usar la pila o el VDP
	add hl,hl			;83ca   ; x 8: sin interrupciones: va a usar la pila o el VDP
	add hl,hl			;83cb   ; HL x 2, y ya esta
	ld de,05f00h		;83cc   ; ocho bytes por letra, contando desde el codigo 0
	add hl,de			;83cf   ; HL + ocho bytes por letra
	pop de			;83d0   ; DE, con lo que habia en HL
	ld bc,00008h		;83d1
	call copia_a_vram_final		;83d4   ; BC bytes de HL, a DE
	ex de,hl			;83d7   ; HL pasa a DE: BC bytes de HL, a DE
	set 5,h		;83d8   ; los colores estan 0x2000 mas alla
	ex af,af'			;83da   ; guarda A en el otro juego: BC bytes de A, desde HL
	push af			;83db   ; guarda A y banderas mientras llama a rellena_vram_final
	ld bc,00008h		;83dc
	call rellena_vram_final		;83df   ; BC bytes de A, desde HL
	pop af			;83e2   ; A y banderas otra vez, como en 0x83DB
	ex af,af'			;83e3   ; recupera el A guardado
	pop bc			;83e4   ; BC otra vez, como en 0x83C4
	ei			;83e5   ; vuelven las interrupciones, y con ellas la musica
	ret			;83e6   ; fin de pinta_una_letra_final
escribe_final:		; El texto de DE en HL: su color y las letras; la ultima lleva el bit 7
	ld a,(de)			;83e7   ; lee el byte que toca: del color del Spectrum al del MSX
	call color_al_msx_final		;83e8   ; del color del Spectrum al del MSX
	ex af,af'			;83eb   ; guarda A en el otro juego: sin la marca del final
	inc de			;83ec   ; DE al byte siguiente, que es el que toca
escribe_final_1:
	ld a,(de)			;83ed   ; lee el byte que toca: sin la marca del final
	res 7,a		;83ee   ; sin la marca del final
	push de			;83f0   ; guarda DE mientras llama a pinta_una_letra_final
	push hl			;83f1   ; guarda HL mientras llama a pinta_una_letra_final
	call pinta_una_letra_final		;83f2   ; las letras del juego siguen en 0x5F00
	pop hl			;83f5   ; HL otra vez: 64 bytes: la columna siguiente
	ld de,00040h		;83f6   ; 64 bytes: la columna siguiente
	add hl,de			;83f9   ; HL + 64 bytes: la columna siguiente
	pop de			;83fa   ; DE otra vez: era la ultima
	ld a,(de)			;83fb   ; era la ultima?
	bit 7,a		;83fc   ; bit 7 de A?
	ret nz			;83fe   ; sale de escribe_final si no es cero: era la ultima
	inc de			;83ff   ; DE al byte siguiente, para la proxima
	jr escribe_final_1		;8400   ; atras, a 0x83ED: sin la marca del final
rellena_vram_final:		; BC bytes de A, desde HL
	di			;8402   ; sin interrupciones mientras: para escribir en HL
	push af			;8403   ; guarda A y banderas mientras llama a apunta_a_la_vram_final
	call apunta_a_la_vram_final		;8404   ; para escribir en HL
	pop af			;8407   ; A y banderas otra vez: a la VRAM
	inc b			;8408
rellena_vram_final_1:
	out (098h),a		;8409   ; a la VRAM
	dec c			;840b
	jr nz,rellena_vram_final_1		;840c   ; no: atras, a 0x8409: a la VRAM
	djnz rellena_vram_final_1		;840e   ; repite desde 0x8409, B vueltas: a la VRAM
	ei			;8410   ; vuelven las interrupciones, y con ellas la musica
	ret			;8411   ; fin de rellena_vram_final
copia_a_vram_final:		; BC bytes de HL, a DE
	di			;8412   ; sin interrupciones mientras: para escribir en HL
	ex de,hl			;8413   ; HL pasa a DE, y al reves
	call apunta_a_la_vram_final		;8414   ; para escribir en HL
	ex de,hl			;8417   ; HL pasa a DE: para escribir en HL
copia_a_vram_final_1:
	ld a,(hl)			;8418   ; lee el byte que toca: a la VRAM
	out (098h),a		;8419   ; a la VRAM
	inc hl			;841b   ; HL al byte siguiente, para la proxima
	dec bc			;841c   ; BC, una vuelta menos
	ld a,b			;841d   ; queda algo en BC?
	or c			;841e   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_final_1		;841f   ; no: atras, a 0x8418: a la VRAM
	ei			;8422   ; vuelven las interrupciones, y con ellas la musica
	ret			;8423   ; fin de copia_a_vram_final
color_al_msx_final:		; Del color del Spectrum al del MSX
	push hl			;8424   ; guarda HL: hace falta para otra cosa
	push bc			;8425   ; guarda BC: hace falta para otra cosa
	ld b,a			;8426
	and 007h		;8427   ; A: solo los bits de 7
	ld c,a			;8429
	ld a,b			;842a
	and 078h		;842b   ; A: solo los bits de 0x78
	rrca			;842d   ; A: gira a la derecha
	rrca			;842e   ; A: gira a la derecha
	rrca			;842f   ; A: gira a la derecha
	ld l,a			;8430
	and 008h		;8431   ; A: solo los bits de 8
	or c			;8433
	ld c,a			;8434
	ld a,l			;8435
	ld hl,0844bh		;8436   ; el color del MSX para cada uno, sin brillo y con brillo
	add a,l			;8439   ; A + el color del MSX para cada uno
	ld l,a			;843a
	ld b,(hl)			;843b
	ld hl,0844bh		;843c   ; el color del MSX para cada uno, sin brillo y con brillo
	ld a,c			;843f
	add a,l			;8440   ; A + el color del MSX para cada uno
	ld l,a			;8441
	ld a,(hl)			;8442   ; lee el byte que toca
	rlca			;8443   ; A: gira a la izquierda
	rlca			;8444   ; A: gira a la izquierda
	rlca			;8445   ; A: gira a la izquierda
	rlca			;8446   ; A: gira a la izquierda
	or b			;8447
	pop bc			;8448   ; BC otra vez, como en 0x8425
	pop hl			;8449   ; HL otra vez, como en 0x8424
	ret			;844a   ; fin de color_al_msx_final

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum_final: El color del MSX para cada uno, sin brillo
;   y con brillo
;   0x844b..0x845b  (16 bytes)
DATA_colores_del_spectrum_final:
	defb 001h,004h,006h,00dh,00ch,005h,00ah,00eh,001h,004h,006h,00dh,002h,007h,00bh,00fh	; 844b  ................

; ======================================================================
; CODIGO 0x845b..0x88e4  (1161 bytes)
; ======================================================================


apunta_a_la_vram_final:		; Para escribir en HL
	push af			;845b   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;845c
	out (099h),a		;845d   ; al VDP
	ld a,h			;845f
	and 03fh		;8460   ; solo 14 bits de direccion
	or 040h		;8462   ; bit 6: es para escribir
	out (099h),a		;8464   ; al VDP
	ex (sp),hl			;8466   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8467   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;8468   ; A y banderas otra vez, como en 0x845B
	ret			;8469   ; fin de apunta_a_la_vram_final
pon_la_interrupcion_final:		; Un jp en 0x0038, y la musica
	di			;846a   ; sin interrupciones mientras: el codigo de jp
	ld a,0c3h		;846b   ; 0xC3, para el codigo de jp
	ld (00038h),a		;846d   ; el codigo de jp
	ld hl,interrupcion_final		;8470   ; la rutina: solo la musica
	ld (00039h),hl		;8473   ; a la del juego
	call arranca_la_musica_final		;8476   ; dos voces
	ei			;8479   ; vuelven las interrupciones, y con ellas la musica
	halt			;847a
	ret			;847b   ; fin de pon_la_interrupcion_final
arranca_la_musica_final:		; Dos voces; la tercera esta en el fichero y no se toca
	di			;847c   ; sin interrupciones mientras: la partitura, primera voz
	xor a			;847d   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,08ceah		;847e   ; la partitura, primera voz
	call prepara_la_voz		;8481   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;8484
	ld de,08d71h		;8485   ; la partitura, segunda voz
	call prepara_la_voz		;8488   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;848b
	ld de,00000h		;848c   ; voz C
	call prepara_la_voz		;848f   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;8492   ; fin de arranca_la_musica_final
calla_la_musica_final:		; Las tres voces
	di			;8493   ; sin interrupciones mientras: cero: no hay partitura
	xor a			;8494   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,00000h		;8495   ; cero: no hay partitura
	push de			;8498   ; guarda DE mientras llama a prepara_la_voz
	call prepara_la_voz		;8499   ; borra la ficha de la voz A y le apunta la partitura DE
	pop de			;849c   ; DE otra vez: borra la ficha de la voz A y le apunta
	inc a			;849d
	push de			;849e   ; guarda DE mientras llama a prepara_la_voz
	call prepara_la_voz		;849f   ; borra la ficha de la voz A y le apunta la partitura DE
	pop de			;84a2   ; DE otra vez: borra la ficha de la voz A y le apunta
	inc a			;84a3
	call prepara_la_voz		;84a4   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;84a7   ; vuelven las interrupciones, y con ellas la musica
	halt			;84a8
	ret			;84a9   ; fin de calla_la_musica_final
interrupcion_final:		; Solo la musica
	di			;84aa   ; sin interrupciones mientras: al VDP
	push af			;84ab   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;84ac   ; al VDP
	and a			;84ae   ; el estado del VDP: asi acepta la interrupcion
	jp p,interrupcion_final_1		;84af   ; no es la del cuadro: se va
	push bc			;84b2   ; guarda BC mientras llama a toca_la_musica
	push de			;84b3   ; guarda DE mientras llama a toca_la_musica
	push hl			;84b4   ; guarda HL mientras llama a toca_la_musica
	exx			;84b5   ; cambia al otro juego de registros
	ex af,af'			;84b6   ; guarda A en el otro juego
	push af			;84b7   ; guarda A y banderas mientras llama a toca_la_musica
	push bc			;84b8   ; guarda BC mientras llama a toca_la_musica
	push de			;84b9   ; guarda DE mientras llama a toca_la_musica
	push hl			;84ba   ; guarda HL mientras llama a toca_la_musica
	push ix		;84bb   ; guarda IX mientras llama a toca_la_musica
	push iy		;84bd   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;84bf   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;84c2   ; IY otra vez, como en 0x84BD
	pop ix		;84c4   ; IX otra vez, como en 0x84BB
	pop hl			;84c6   ; HL otra vez, como en 0x84BA
	pop de			;84c7   ; DE otra vez, como en 0x84B9
	pop bc			;84c8   ; BC otra vez, como en 0x84B8
	pop af			;84c9   ; A y banderas otra vez, como en 0x84B7
	exx			;84ca   ; vuelve a los de antes
	ex af,af'			;84cb   ; recupera el A guardado
	pop hl			;84cc   ; HL otra vez, como en 0x84B4
	pop de			;84cd   ; DE otra vez, como en 0x84B3
	pop bc			;84ce   ; BC otra vez, como en 0x84B2
interrupcion_final_1:
	pop af			;84cf   ; A y banderas otra vez, como en 0x84AB
	ei			;84d0   ; vuelven las interrupciones, y con ellas la musica
	ret			;84d1   ; fin de interrupcion_final
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;84d2   ; guarda A y banderas mientras llama a multiplica
	push de			;84d3   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;84d4   ; 46 bytes por ficha
	call multiplica		;84d7   ; HL = A por DE
	ld de,089cfh		;84da   ; las fichas de las voces
	add hl,de			;84dd   ; HL + las fichas de las voces
	push hl			;84de   ; guarda HL: el bucle lo gasta
	xor a			;84df   ; A a cero, y sin acarreo
	ld b,02eh		;84e0   ; 46 vueltas
prepara_la_voz_1:
	ld (hl),a			;84e2   ; lo guarda donde apunta HL
	inc hl			;84e3   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_1		;84e4   ; repite desde 0x84E2, 46 vueltas
	pop hl			;84e6   ; HL otra vez, como en 0x84DE
	pop de			;84e7   ; DE otra vez, como en 0x84D3
	ld (hl),e			;84e8
	inc hl			;84e9   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;84ea
	inc hl			;84eb   ; HL al byte siguiente: el principio y por donde va, iguales
	ld (hl),e			;84ec   ; el principio y por donde va, iguales
	inc hl			;84ed   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;84ee
	pop af			;84ef   ; A y banderas otra vez, como en 0x84D2
	ret			;84f0   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;84f1   ; la primera ficha
	ld b,003h		;84f2
	xor a			;84f4   ; A a cero, y sin acarreo
	ld ix,089cfh		;84f5   ; las fichas de las voces
	ld de,089c4h		;84f9   ; la copia de los registros del PSG
	ld hl,089cch		;84fc   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;84ff   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;8500   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;8501   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;8502   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (089c2h),a		;8503   ; guarda que voz es
	ld a,(ix+004h)		;8506   ; lo que queda de la nota
	or (ix+005h)		;8509   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;850c   ; no: un cuadro menos de esta nota
	xor a			;850f   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;8510   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;8513   ; por donde va la partitura
	ld b,(ix+003h)		;8516   ; por donde va, byte alto
	ld a,b			;8519   ; BC es cero? (por donde va, byte alto)
	or c			;851a   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;851b   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;851e
	cp 080h		;851f   ; 0x80?
	jp c,es_una_nota		;8521   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;8524   ; A - 0x80
	ld hl,089a4h		;8526   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;8529   ; HL, la palabra A de la tabla HL
	jp (hl)			;852c   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;852d   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;852e   ; HL, donde se guarda
	pop af			;8531   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;8532
	ld hl,088e4h		;8533   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;8536   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;8539   ; guarda el periodo
	ld (ix+00bh),h		;853c   ; guarda el periodo, byte alto
	inc bc			;853f   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;8540   ; si hay tono o ruido
	call mezcla_del_canal		;8543   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;8546   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;8549   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;854d   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;8550   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;8554   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;8558   ; guarda por donde va la partitura
	ld (ix+003h),b		;855b   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;855e   ; la duracion de las notas
	ld h,(ix+007h)		;8561   ; la duracion, byte alto
	ld (ix+004h),l		;8564   ; guarda lo que queda de la nota
	ld (ix+005h),h		;8567   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;856a   ; lo que queda de la nota
	ld h,(ix+005h)		;856d   ; lo que queda, byte alto
	dec hl			;8570   ; HL, al byte de antes
	ld (ix+004h),l		;8571   ; guarda lo que queda de la nota
	ld (ix+005h),h		;8574   ; guarda lo que queda, byte alto
	push ix		;8577   ; IX pasa a IY
	pop iy		;8579   ; y ya esta en IY
	ld d,002h		;857b
	ld c,000h		;857d
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;857f   ; espera del volumen
	or a			;8582   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;8583   ; si: adelante, a 0x858C: escalones de volumen que quedan
	dec a			;8585   ; espera del volumen - 1
	ld (iy+00ch),a		;8586   ; guarda espera del volumen
	inc c			;8589
	jr paso_de_volumen_3		;858a   ; adelante, a 0x85AD: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;858c   ; escalones de volumen que quedan
	or a			;858f   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;8590   ; si: adelante, a 0x85A8
	dec a			;8592   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;8593   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;8596   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;8599   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;859c   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;859f   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;85a2   ; guarda espera del volumen
	inc c			;85a5
	jr paso_de_volumen_3		;85a6   ; adelante, a 0x85AD: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;85a8   ; IY al byte siguiente
	dec d			;85aa
	jr nz,paso_de_volumen		;85ab   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;85ad
	or a			;85ae   ; A es cero?
	jr nz,paso_de_volumen_4		;85af   ; no: adelante, a 0x85B8: espera del tono
	bit 0,(ix+02dh)		;85b1   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;85b5   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;85b8   ; IX pasa a IY
	pop iy		;85ba   ; y ya esta en IY
	ld d,003h		;85bc
	ld c,000h		;85be
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;85c0   ; espera del tono
	or a			;85c3   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;85c4   ; si: adelante, a 0x85CD: escalones de tono que quedan
	dec a			;85c6   ; espera del tono - 1
	ld (iy+010h),a		;85c7   ; guarda espera del tono
	inc c			;85ca
	jr paso_de_tono_5		;85cb   ; adelante, a 0x8618: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;85cd   ; escalones de tono que quedan
	or a			;85d0   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;85d1   ; si: adelante, a 0x8613
	dec a			;85d3   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;85d4   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;85d7   ; lo que suma cada escalon de tono
	or a			;85da   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;85db   ; si el escalon es positivo, lo suma tal cual
	ld a,(iy+01dh)		;85de   ; lo que suma cada escalon de tono
	cpl			;85e1
	inc a			;85e2   ; lo que suma cada escalon de tono + 1
	ld e,a			;85e3   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;85e4   ; lo que suma la envolvente al periodo
	sub e			;85e7   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;85e8   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;85eb   ; lo que suma al periodo, byte alto
	sbc a,000h		;85ee   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;85f0   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;85f2   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;85f5   ; adelante, a 0x860A: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;85f7   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;85fa   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;85fd   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;8600   ; lo que suma al periodo, byte alto
	adc a,000h		;8603   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;8605   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;8607   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;860a   ; cuadros por escalon de tono
	ld (iy+010h),a		;860d   ; guarda espera del tono
	inc c			;8610
	jr paso_de_tono_5		;8611   ; adelante, a 0x8618: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;8613   ; IY al byte siguiente
	dec d			;8615
	jr nz,paso_de_tono		;8616   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;8618
	or a			;8619   ; A es cero?
	jr nz,saca_la_voz		;861a   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;861c   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;8620   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;8623   ; BC otra vez: el volumen
	pop de			;8624   ; DE otra vez: el volumen
	pop hl			;8625   ; HL otra vez: el volumen
	ld a,(ix+009h)		;8626   ; el volumen
	add a,(ix+02ah)		;8629   ; lo que suma la envolvente al volumen
	and 00fh		;862c   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;862e   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;862f   ; el periodo
	add a,(ix+02bh)		;8632   ; lo que suma la envolvente al periodo
	ld (de),a			;8635   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;8636   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;8637   ; el periodo, byte alto
	adc a,(ix+02ch)		;863a   ; lo que suma al periodo, byte alto
	ld (de),a			;863d   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;863e   ; DE al byte siguiente, para la proxima
	push de			;863f   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;8640   ; 46: para sumarlo
	add ix,de		;8643   ; IX, 46 mas: a lo que sigue
	pop de			;8645   ; DE otra vez, como en 0x863F
	pop af			;8646   ; A y banderas otra vez, como en 0x84FF
	inc a			;8647
	inc hl			;8648   ; HL al byte siguiente, para la proxima
	dec b			;8649
	jp nz,una_voz		;864a   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,08a59h		;864d   ; las cuentas del ruido
	ld d,002h		;8651
	ld c,000h		;8653
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;8655   ; espera del ruido
	or a			;8658   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;8659   ; si: adelante, a 0x8662: escalones del ruido que quedan
	dec a			;865b   ; espera del ruido - 1
	ld (iy+000h),a		;865c   ; guarda espera del ruido
	inc c			;865f
	jr envolvente_del_ruido_3		;8660   ; adelante, a 0x8683: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;8662   ; escalones del ruido que quedan
	or a			;8665   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;8666   ; si: adelante, a 0x867E
	dec a			;8668   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;8669   ; guarda escalones del ruido que quedan
	ld a,(08a65h)		;866c   ; lo que suma su envolvente
	add a,(iy+006h)		;866f   ; lo que suma cada escalon de ruido
	ld (08a65h),a		;8672   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;8675   ; cuadros por escalon de ruido
	ld (iy+000h),a		;8678   ; guarda espera del ruido
	inc c			;867b
	jr envolvente_del_ruido_3		;867c   ; adelante, a 0x8683: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;867e   ; IY al byte siguiente
	dec d			;8680
	jr nz,envolvente_del_ruido		;8681   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;8683
	or a			;8684   ; A es cero?
	jr nz,envolvente_del_ruido_4		;8685   ; no: adelante, a 0x868F: el ruido de base
	ld a,(08a63h)		;8687   ; que envolventes se repiten
	bit 2,a		;868a   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;868c   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(08a64h)		;868f   ; el ruido de base
	ld e,a			;8692   ; el ruido de base, a E
	ld a,(08a65h)		;8693   ; lo que suma su envolvente
	add a,e			;8696   ; lo que suma su envolvente + el ruido de base
	ld (089cah),a		;8697   ; guarda el periodo del ruido
	call manda_al_psg		;869a   ; los once primeros registros, de la copia al PSG
	pop af			;869d   ; A y banderas otra vez, como en 0x84F1
	ret			;869e   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;869f   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;86a1
arranca_el_volumen_1:
	ld a,(ix+020h)		;86a3   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;86a6   ; guarda espera del volumen
	ld a,(ix+016h)		;86a9   ; cuantos escalones de volumen
	ld (ix+00eh),a		;86ac   ; guarda escalones de volumen que quedan
	inc ix		;86af   ; IX al byte siguiente
	dec d			;86b1
	jr nz,arranca_el_volumen_1		;86b2   ; no: atras, a 0x86A3: cuadros por escalon de volumen
	pop ix		;86b4   ; IX otra vez, como en 0x869F
	ret			;86b6   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;86b7
	push ix		;86b9   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;86bb   ; cuadros por escalon de tono
	ld (ix+010h),a		;86be   ; guarda espera del tono
	ld a,(ix+018h)		;86c1   ; cuantos escalones de tono
	ld (ix+013h),a		;86c4   ; guarda escalones de tono que quedan
	inc ix		;86c7   ; IX al byte siguiente
	dec d			;86c9
	jr nz,arranca_el_tono_1		;86ca   ; no: atras, a 0x86BB: cuadros por escalon de tono
	pop ix		;86cc   ; IX otra vez, como en 0x86B9
	ret			;86ce   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;86cf
	push iy		;86d1   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,08a59h		;86d3   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;86d7   ; cuadros por escalon de ruido
	ld (iy+000h),a		;86da   ; guarda espera del ruido
	ld a,(iy+004h)		;86dd   ; cuantos escalones de ruido
	ld (iy+002h),a		;86e0   ; guarda escalones del ruido que quedan
	inc iy		;86e3   ; IY al byte siguiente
	dec d			;86e5
	jr nz,arranca_el_ruido_1		;86e6   ; no: atras, a 0x86D7: cuadros por escalon de ruido
	pop iy		;86e8   ; IY otra vez, como en 0x86D1
	ret			;86ea   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;86eb   ; BC, uno mas
	ld a,(bc)			;86ec
	ld (ix+009h),a		;86ed   ; guarda el volumen
	inc bc			;86f0   ; BC, uno mas
	jp lee_la_partitura		;86f1   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;86f4   ; BC, uno mas
	ld a,(bc)			;86f5
	ld de,(089c3h)		;86f6   ; el tempo
	ld d,000h		;86fa
	call multiplica		;86fc   ; HL = A por DE
	ld (ix+006h),l		;86ff   ; guarda la duracion de las notas
	ld (ix+007h),h		;8702   ; guarda la duracion, byte alto
	inc bc			;8705   ; BC, uno mas
	jp lee_la_partitura		;8706   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;8709   ; BC, uno mas
	ld a,(bc)			;870a
	and 009h		;870b   ; A: solo los bits de 9
	ld (ix+008h),a		;870d   ; guarda si hay tono o ruido
	inc bc			;8710   ; BC, uno mas
	jp lee_la_partitura		;8711   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;8714   ; IX pasa a HL
	pop hl			;8716   ; y ya esta en HL
	xor a			;8717   ; A a cero, y sin acarreo
	ld b,02eh		;8718   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;871a   ; lo guarda donde apunta HL
	inc hl			;871b   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;871c   ; repite desde 0x871A, 46 vueltas: que voz es
	ld a,(089c2h)		;871e   ; que voz es
	ld hl,08a66h		;8721   ; que voz lleva el ruido
	xor (hl)			;8724   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;8725   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,08a59h		;8728   ; las cuentas del ruido
	ld de,08a5ah		;872b
	ld bc,0000ah		;872e   ; 10 bytes
	ld (hl),a			;8731   ; lo guarda en las cuentas del ruido
	ldir		;8732   ; copia las cuentas del ruido
	inc de			;8734   ; DE al byte siguiente, que es el que toca
	ld (de),a			;8735   ; lo guarda donde apunta DE
	jp saca_la_voz		;8736   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;8739   ; BC, uno mas
	ld a,(bc)			;873a
	push bc			;873b   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;873c
	call multiplica		;873f   ; HL = A por DE
	ld bc,00bb8h		;8742
	push hl			;8745   ; HL pasa a DE
	pop de			;8746   ; y ya esta en DE
	call divide		;8747   ; BC entre DE
	ld a,c			;874a
	ld (089c3h),a		;874b   ; guarda el tempo
	pop bc			;874e   ; BC otra vez, como en 0x873B
	inc bc			;874f   ; BC, uno mas
	jp lee_la_partitura		;8750   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;8753   ; BC, uno mas
	ld a,(bc)			;8754
	push af			;8755   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;8756   ; A: solo los bits de 0x1F
	ld (08a64h),a		;8758   ; guarda el ruido de base
	call arranca_el_ruido		;875b   ; carga las dos partes de la envolvente del ruido
	pop af			;875e   ; A y banderas otra vez: salta
	inc bc			;875f   ; BC, uno mas
	or a			;8760   ; sin acarreo
	jp m,lee_la_partitura		;8761   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;8764   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;8767   ; BC, uno mas
	jp deja_la_partitura		;8768   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;876b   ; el principio de la partitura
	ld b,(ix+001h)		;876e   ; el principio, byte alto
	ld (ix+002h),c		;8771   ; guarda por donde va la partitura
	ld (ix+003h),b		;8774   ; guarda por donde va, byte alto
	jp lee_la_partitura		;8777   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;877a   ; BC, uno mas
	ld a,(bc)			;877b
	inc bc			;877c   ; BC, uno mas
	ld de,00000h		;877d
orden_ligadura_1:
	push af			;8780   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;8781
	push de			;8782   ; guarda DE mientras llama a multiplica
	ld de,(089c3h)		;8783   ; el tempo
	ld d,000h		;8787
	call multiplica		;8789   ; HL = A por DE
	pop de			;878c   ; DE otra vez, como en 0x8782
	add hl,de			;878d   ; HL + DE
	ex de,hl			;878e   ; HL pasa a DE, y al reves
	inc bc			;878f   ; BC, uno mas
	pop af			;8790   ; A y banderas otra vez: la duracion de las notas
	dec a			;8791
	jr nz,orden_ligadura_1		;8792   ; no: atras, a 0x8780: el tempo
	ld (ix+006h),l		;8794   ; guarda la duracion de las notas
	ld (ix+007h),h		;8797   ; guarda la duracion, byte alto
	jp lee_la_partitura		;879a   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;879d   ; BC, uno mas
	ld a,(bc)			;879e
	ld e,a			;879f
	or (ix+02dh)		;87a0   ; que envolventes dan vueltas
	ld (ix+02dh),a		;87a3   ; guarda que envolventes dan vueltas
	ld a,(08a63h)		;87a6   ; que envolventes se repiten
	or e			;87a9   ; que envolventes se repiten, junto con E
	ld (08a63h),a		;87aa   ; guarda que envolventes se repiten
	inc bc			;87ad   ; BC, uno mas
	jp lee_la_partitura		;87ae   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;87b1   ; BC, uno mas
	res 0,(ix+02dh)		;87b2   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;87b6   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;87ba
	ld de,0000fh		;87bb
	call multiplica		;87be   ; HL = A por DE
	ld de,08a70h		;87c1   ; los diez de la musica
	add hl,de			;87c4   ; HL + los diez de la musica
	push ix		;87c5   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;87c7
orden_instrumento_1:
	ld a,(hl)			;87c9   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;87ca   ; guarda cuantos escalones de volumen
	inc hl			;87cd   ; HL al byte siguiente, para la proxima
	inc ix		;87ce   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;87d0
	jp nz,orden_instrumento_1		;87d1   ; no: atras, a 0x87C9: cuantos escalones de volumen
	pop ix		;87d4   ; IX otra vez: espera del volumen, a cero
	inc bc			;87d6   ; BC, uno mas
	ld (ix+00ch),000h		;87d7   ; espera del volumen, a cero
	ld (ix+00dh),000h		;87db   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;87df   ; espera del tono, a cero
	ld (ix+011h),000h		;87e3   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;87e7   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;87eb   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;87ef   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;87f3   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;87f7   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;87fa   ; BC, uno mas
	ld a,(08a63h)		;87fb   ; que envolventes se repiten
	res 2,a		;87fe   ; quita el bit 2 de que envolventes se repiten
	ld (08a63h),a		;8800   ; guarda que envolventes se repiten
	ld a,(bc)			;8803
	ld de,00006h		;8804
	call multiplica		;8807   ; HL = A por DE
	ld de,08b06h		;880a   ; dos, de seis bytes
	add hl,de			;880d   ; HL + dos, de seis bytes
	ld iy,08a59h		;880e   ; las cuentas del ruido
	ld (iy+000h),000h		;8812   ; espera del ruido, a cero
	ld (iy+001h),000h		;8816   ; espera del ruido, parte 2, a cero
	ld d,006h		;881a
orden_instrumento_de_ruido_1:
	ld a,(hl)			;881c   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;881d   ; guarda cuantos escalones de ruido
	inc hl			;8820   ; HL al byte siguiente, para la proxima
	inc iy		;8821   ; IY al byte siguiente
	dec d			;8823
	jr nz,orden_instrumento_de_ruido_1		;8824   ; no: atras, a 0x881C: cuantos escalones de ruido
	xor a			;8826   ; A a cero, para lo que suma su envolvente
	ld (08a65h),a		;8827   ; guarda lo que suma su envolvente
	inc bc			;882a   ; BC, uno mas
	ld a,(089c2h)		;882b   ; que voz es
	ld (08a66h),a		;882e   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;8831   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;8834   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;8835
	ld e,a			;8836
	ld d,009h		;8837
	ld a,(089c2h)		;8839   ; que voz es
mezcla_del_canal_1:
	dec a			;883c   ; que voz es - 1
	jp m,mezcla_del_canal_2		;883d   ; ya esta en el bit de esta voz
	scf			;8840   ; acarreo: mezcla_del_canal dice que no
	rl e		;8841   ; E: a la izquierda, con el acarreo
	sla d		;8843   ; D: x 2
	jr mezcla_del_canal_1		;8845   ; atras, a 0x883C: ya esta en el bit de esta voz
mezcla_del_canal_2:
	ld a,(089cbh)		;8847   ; la mezcla de los canales
	or d			;884a   ; la mezcla de los canales, junto con D
	and e			;884b   ; la mezcla de los canales, solo lo comun con E
	ld (089cbh),a		;884c   ; guarda la mezcla de los canales
	pop de			;884f   ; DE otra vez, como en 0x8834
	ret			;8850   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(089c2h)		;8851   ; que voz es
	inc bc			;8854   ; BC, uno mas
	add a,a			;8855   ; dos bytes por voz
	ld l,a			;8856   ; que voz es + que voz es, a L
	ld h,000h		;8857
	ld a,(bc)			;8859
	inc bc			;885a   ; BC, uno mas
	ld de,08a67h		;885b   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;885e   ; HL + por donde seguir tras cada frase
	ld (hl),c			;885f   ; guarda C en por donde seguir tras cada frase
	inc hl			;8860   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;8861   ; guarda B en por donde seguir tras cada frase
	ld hl,08b12h		;8862   ; donde empieza cada una
	call elemento_de_la_tabla		;8865   ; HL, la palabra A de la tabla HL
	ld b,h			;8868
	ld c,l			;8869
	jp lee_la_partitura		;886a   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(089c2h)		;886d   ; que voz es
	add a,a			;8870   ; x 2: que voz es
	ld l,a			;8871   ; que voz es + que voz es, a L
	ld h,000h		;8872
	ld de,08a67h		;8874   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;8877   ; HL + por donde seguir tras cada frase
	ld c,(hl)			;8878   ; C, byte bajo de la direccion leida
	inc hl			;8879   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;887a   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;887b   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;887e   ; BC, uno mas
	call transporte_de_la_voz		;887f   ; HL, donde se guarda
	ld a,(bc)			;8882
	inc bc			;8883   ; BC, uno mas
	ld (hl),a			;8884   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;8885   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(089c2h)		;8888   ; que voz es
	ld l,a			;888b   ; que voz es, a L
	ld h,000h		;888c
	ld de,08a6dh		;888e   ; 30099 menos, al sumarlo
	add hl,de			;8891   ; HL + 30099 menos, al sumarlo
	ret			;8892   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;8893
	and a			;8896   ; mira si A es cero
	ret z			;8897   ; sale de multiplica si es cero
	push bc			;8898   ; guarda BC: el bucle lo gasta
	ld b,008h		;8899   ; 8 vueltas
multiplica_1:
	srl a		;889b   ; A: entre 2
	jr nc,multiplica_2		;889d   ; no: adelante, a 0x88A0
	add hl,de			;889f   ; HL + DE
multiplica_2:
	sla e		;88a0   ; E: x 2
	rl d		;88a2   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;88a4   ; repite desde 0x889B, 8 vueltas
	pop bc			;88a6   ; BC otra vez, como en 0x8898
	ret			;88a7   ; fin de multiplica
divide:		; BC entre DE
	push af			;88a8   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;88a9
	ld a,b			;88ac
	ld b,010h		;88ad   ; 16 vueltas
divide_1:
	rl c		;88af   ; C: a la izquierda, con el acarreo
	rla			;88b1   ; A: a la izquierda, con el acarreo
	adc hl,hl		;88b2   ; HL + HL
	sbc hl,de		;88b4   ; HL - DE
	jr nc,divide_2		;88b6   ; no: adelante, a 0x88B9
	add hl,de			;88b8   ; HL + DE
divide_2:
	ccf			;88b9   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;88ba   ; repite desde 0x88AF, 16 vueltas
	rl c		;88bc   ; C: a la izquierda, con el acarreo
	rla			;88be   ; A: a la izquierda, con el acarreo
	ld b,a			;88bf
	pop af			;88c0   ; A y banderas otra vez, como en 0x88A8
	ret			;88c1   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;88c2   ; guarda A y banderas: hace falta para otra cosa (dos bytes por elemento)
	add a,a			;88c3   ; dos bytes por elemento
	add a,l			;88c4
	ld l,a			;88c5
	jr nc,elemento_de_la_tabla_1		;88c6   ; no: adelante, a 0x88C9
	inc h			;88c8
elemento_de_la_tabla_1:
	ld a,(hl)			;88c9   ; lee el byte que toca
	inc hl			;88ca   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;88cb
	ld l,a			;88cc
	pop af			;88cd   ; A y banderas otra vez, como en 0x88C2
	ret			;88ce   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,089c4h		;88cf   ; la copia de los registros del PSG
	ld a,000h		;88d2
	ld d,00bh		;88d4   ; once registros
manda_al_psg_1:
	push af			;88d6   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;88d7   ; C, de la copia de los registros del PSG
	out (0a0h),a		;88d8   ; elige el registro del PSG
	ld a,c			;88da   ; la copia de los registros del PSG, a A
	out (0a1h),a		;88db   ; su valor
	pop af			;88dd   ; A y banderas otra vez, como en 0x88D6
	inc a			;88de
	inc hl			;88df   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;88e0   ; once registros - 1
	jr nz,manda_al_psg_1		;88e1   ; no: atras, a 0x88D6: elige el registro del PSG
	ret			;88e3   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x88e4..0x89a4  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; 88e4  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; 88f4  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; 8904  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; 8914  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; 8924  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; 8934  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; 8944  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; 8954  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; 8964  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; 8974  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; 8984  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; 8994  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x89a4..0x89c2  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 0ebh,086h,009h,087h,06bh,087h,0f4h,086h,067h,087h,039h,087h,07ah,087h,0b1h,087h	; 89a4  ....k...g.9.z...
	defb 053h,087h,0fah,087h,09dh,087h,014h,087h,051h,088h,06dh,088h,07eh,088h	; 89b4  S.......Q.m.~.

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: Lo mismo que en el juego; viene con restos de
;   codigo
;   0x89c2..0x8a67  (165 bytes)
DATA_estado_de_la_musica:
	defb 0cah,0cdh,0ebh,0c9h,0cdh,0b9h,0c9h,0cdh,0f4h,0c9h,0cdh,015h,0cah,03ah,0f0h,0cfh	; 89c2  .............:..
	defb 0feh,034h,0f5h,0d4h,089h,0c9h,0f1h,0feh,084h,020h,00bh,03ah,03ah,0a8h,0feh,004h	; 89d2  .4....... .::...
	defb 0cah,06dh,0c6h,0cdh,0cah,0c8h,03ah,0f0h,0cfh,0feh,0aah,0f5h,0d4h,095h,0c9h,0f1h	; 89e2  .m....:.........
	defb 0feh,0c8h,0f5h,0d4h,0a1h,0c9h,0f1h,0feh,0d4h,0f5h,0d4h,0adh,0c9h,0cdh,009h,0dch	; 89f2  ................
	defb 0f1h,0feh,0feh,0dah,023h,0c8h,0afh,032h,02bh,0a8h,03eh,03ah,032h,080h,0adh,03eh	; 8a02  ....#..2+.>:2..>
	defb 023h,032h,01ah,0afh,03ah,03ah,0a8h,0feh,002h,021h,0dfh,0d4h,011h,05eh,0d6h,028h	; 8a12  #2..::...!...^.(
	defb 010h,0feh,003h,021h,01dh,0d5h,011h,09ah,0d6h,028h,006h,021h,06fh,0d5h,011h,0d3h	; 8a22  ...!.....(.!o...
	defb 0d5h,022h,0ffh,0a7h,0ebh,022h,0fbh,0a7h,0cdh,004h,0b6h,0cdh,01ah,0b6h,0cdh,0dch	; 8a32  ."..."..........
	defb 0a8h,031h,0fah,0ffh,0c3h,0a3h,0a7h,0afh,032h,037h,0a8h,03ah,005h,0a8h,0c6h,002h	; 8a42  .1......27.:....
	defb 032h,005h,0a8h,03ah,006h,0a8h,0c6h,002h,027h,032h,006h,0a8h,03ah,007h,0a8h,0c6h	; 8a52  2..:....'2..:...
	defb 002h,032h,007h,0a8h,03ah	; 8a62

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0x8a67..0x8a70  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 008h,0a8h,0c6h,002h,027h,032h,008h,0a8h,03ah	; 8a67  ....'2..:

; ----------------------------------------------------------------------
; DATOS instrumentos: Los diez de la musica; falta el del disparo
;   0x8a70..0x8b06  (150 bytes)
DATA_instrumentos:
	defb 00ah,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,002h,000h,000h,000h,000h,00ah	; 8a70  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,001h,000h,000h,000h,000h,006h,000h	; 8a80  ................
	defb 01eh,000h,000h,0feh,000h,0e2h,000h,000h,001h,000h,001h,000h,000h,004h,000h,000h	; 8a90  ................
	defb 000h,000h,0ffh,000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,001h,001h,001h	; 8aa0  ................
	defb 000h,004h,0fch,002h,0feh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 8ab0  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,007h,000h,001h,001h,000h,0feh	; 8ac0  ................
	defb 000h,001h,0ffh,000h,001h,000h,000h,000h,000h,001h,001h,001h,001h,000h,002h,0fch	; 8ad0  ................
	defb 002h,0feh,000h,001h,001h,001h,001h,000h,008h,008h,001h,001h,000h,001h,0ffh,0fch	; 8ae0  ................
	defb 004h,000h,002h,002h,001h,001h,000h,001h,001h,000h,000h,000h,0feh,002h,000h,000h	; 8af0  ................
	defb 000h,001h,001h,000h,000h,000h	; 8b00

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Dos, de seis bytes
;   0x8b06..0x8b12  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,003h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 8b06  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Donde empieza cada una; de la 5 a la 20, la misma
;   que la 0
;   0x8b12..0x8b3c  (42 bytes)
DATA_frases_de_la_musica:
	defb 03ch,08bh,064h,08bh,08fh,08bh,0bah,08bh,071h,08ch,03ch,08bh,03ch,08bh,03ch,08bh	; 8b12  <.d.....q.<.<.<.
	defb 03ch,08bh,03ch,08bh,03ch,08bh,03ch,08bh,03ch,08bh,03ch,08bh,03ch,08bh,03ch,08bh	; 8b22  <.<.<.<.<.<.<.<.
	defb 03ch,08bh,03ch,08bh,03ch,08bh,03ch,08bh,03ch,08bh	; 8b32  <.<.<.<.<.

; ----------------------------------------------------------------------
; DATOS notas_de_las_frases: Cinco frases, las del juego
;   0x8b3c..0x8cea  (430 bytes)
DATA_notas_de_las_frases:
	defb 087h,000h,08ah,000h,081h,001h,089h,000h,083h,00ch,018h,083h,003h,018h,084h,015h	; 8b3c  ................
	defb 084h,083h,00ch,013h,083h,003h,013h,084h,015h,084h,083h,00ch,018h,083h,003h,018h	; 8b4c  ................
	defb 084h,015h,084h,083h,00ch,013h,015h,08dh,087h,000h,08ah,000h,081h,001h,089h,000h	; 8b5c  ................
	defb 083h,006h,01ch,01fh,081h,009h,024h,081h,001h,01ch,01fh,024h,081h,009h,01ch,081h	; 8b6c  ......$....$....
	defb 001h,01fh,024h,01ch,081h,009h,01fh,081h,001h,024h,027h,028h,081h,009h,024h,01fh	; 8b7c  ..$......$'(..$.
	defb 081h,001h,08dh,087h,000h,08ah,000h,081h,001h,089h,000h,083h,006h,01bh,01fh,081h	; 8b8c  ................
	defb 009h,024h,081h,001h,01bh,01fh,024h,081h,009h,01bh,081h,001h,01fh,024h,01bh,081h	; 8b9c  .$....$......$..
	defb 009h,01fh,081h,001h,024h,026h,027h,081h,009h,024h,02bh,081h,001h,08dh,087h,003h	; 8bac  ....$&'..$+.....
	defb 08ah,000h,081h,001h,083h,002h,01bh,083h,00ah,01ch,083h,00ch,01fh,021h,083h,006h	; 8bbc  .............!..
	defb 01fh,083h,00ch,01ch,083h,006h,01ah,083h,002h,01bh,083h,00ah,01ch,083h,00ch,01ah	; 8bcc  ................
	defb 018h,083h,002h,01bh,083h,004h,01ch,083h,006h,01ah,083h,002h,01bh,083h,004h,01ch	; 8bdc  ................
	defb 083h,00ch,01ah,083h,002h,016h,083h,004h,017h,083h,00ch,015h,013h,01fh,01fh,01eh	; 8bec  ................
	defb 01dh,01dh,083h,00ch,01dh,083h,006h,01fh,083h,002h,01bh,083h,010h,01ch,083h,00ch	; 8bfc  ................
	defb 01ah,018h,083h,006h,01ah,083h,002h,01bh,083h,064h,01ch,083h,00ch,01dh,01dh,01dh	; 8c0c  .........d......
	defb 083h,006h,01fh,083h,002h,01bh,083h,010h,01ch,083h,00ch,01ah,018h,083h,006h,01ah	; 8c1c  ................
	defb 083h,002h,01bh,083h,010h,01ch,083h,00ch,015h,021h,083h,006h,01fh,083h,012h,021h	; 8c2c  .........!.....!
	defb 083h,002h,01bh,083h,00ah,01ch,083h,00ch,01ah,018h,01ah,01ah,01ah,083h,006h,01ch	; 8c3c  ................
	defb 083h,012h,01fh,083h,00ch,013h,083h,002h,01bh,083h,00ah,01ch,083h,002h,01bh,083h	; 8c4c  ................
	defb 00ah,01ch,083h,006h,018h,018h,018h,083h,00ch,018h,083h,006h,013h,083h,00ch,015h	; 8c5c  ................
	defb 018h,024h,018h,00ch,08dh,083h,018h,024h,083h,006h,024h,083h,012h,026h,083h,018h	; 8c6c  .$.....$..$..&..
	defb 024h,021h,083h,002h,020h,083h,00ah,021h,083h,054h,01fh,083h,00ch,023h,023h,083h	; 8c7c  $!.. ..!.T...##.
	defb 006h,026h,083h,012h,028h,083h,00ch,029h,01fh,01dh,01fh,083h,002h,01ch,083h,004h	; 8c8c  .&..(..)........
	defb 01dh,083h,05ah,01ch,083h,018h,01dh,083h,006h,01dh,083h,012h,01fh,083h,018h,021h	; 8c9c  ..Z............!
	defb 024h,083h,002h,027h,083h,00ah,028h,083h,030h,028h,083h,00ch,028h,026h,024h,083h	; 8cac  $..'..(.0(..(&$.
	defb 00ch,026h,024h,021h,083h,006h,01eh,083h,002h,025h,083h,010h,026h,083h,00ch,028h	; 8cbc  .&$!.....%..&..(
	defb 083h,006h,02bh,083h,002h,027h,083h,010h,028h,083h,030h,026h,083h,001h,026h,027h	; 8ccc  ..+..'..(.0&..&'
	defb 028h,029h,02ah,02bh,083h,012h,084h,083h,006h,01fh,01fh,01fh,01fh,08dh	; 8cdc  ()*+..........

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0x8cea..0x8d71  (135 bytes)
DATA_musica_voz_1:
	defb 085h,064h,08eh,000h,080h,00dh,08eh,005h,08ch,000h,08eh,00ch,08ch,000h,08eh,00ah	; 8cea  .d..............
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,002h,08ch,000h,08eh,00ch	; 8cfa  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,005h,08ch,000h,08eh,00ch,08ch,000h,08eh,00ah	; 8d0a  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,002h,08ch,000h,08eh,00ch	; 8d1a  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,005h,08ch,000h,08eh,00ch	; 8d2a  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,002h,08ch,000h,08eh,007h	; 8d3a  ................
	defb 08ch,000h,08eh,00ch,08ch,000h,08eh,00ah,08ch,000h,08eh,005h,08ch,000h,08eh,00ch	; 8d4a  ................
	defb 08ch,000h,08eh,005h,08ch,000h,08eh,00ah,08ch,000h,08eh,002h,08ch,000h,08eh,007h	; 8d5a  ................
	defb 08ch,000h,08eh,00ch,08ch,000h,082h	; 8d6a

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0x8d71..0x8da8  (55 bytes)
DATA_musica_voz_2:
	defb 085h,064h,08eh,000h,080h,00eh,08eh,01dh,08ch,003h,080h,00ch,08eh,029h,08ch,003h	; 8d71  .d...........)..
	defb 080h,00dh,08eh,01dh,08ch,004h,08eh,029h,080h,00ch,08ch,004h,083h,080h,084h,084h	; 8d81  .......)........
	defb 084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,080h,00dh,08eh,01dh,08ch,004h	; 8d91  ................
	defb 08eh,029h,080h,00ch,08ch,004h,082h	; 8da1

; ----------------------------------------------------------------------
; DATOS musica_voz_3_sin_tocar: La tercera voz, igual que en el juego; aqui
;   nadie la arranca
;   0x8da8..0x8e2f  (135 bytes)
DATA_musica_voz_3_sin_tocar:
	defb 085h,064h,08eh,000h,080h,00bh,08eh,011h,08ch,001h,08eh,018h,08ch,001h,08eh,016h	; 8da8  .d..............
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,00eh,08ch,002h,08eh,018h	; 8db8  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,011h,08ch,001h,08eh,018h,08ch,001h,08eh,016h	; 8dc8  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,00eh,08ch,002h,08eh,018h	; 8dd8  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,011h,08ch,001h,08eh,018h	; 8de8  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,00eh,08ch,002h,08eh,013h	; 8df8  ................
	defb 08ch,001h,08eh,018h,08ch,001h,08eh,016h,08ch,001h,08eh,011h,08ch,001h,08eh,018h	; 8e08  ................
	defb 08ch,001h,08eh,011h,08ch,001h,08eh,016h,08ch,001h,08eh,00eh,08ch,002h,08eh,013h	; 8e18  ................
	defb 08ch,001h,08eh,018h,08ch,001h,082h	; 8e28

; ----------------------------------------------------------------------
; DATOS la_taberna: Una pantalla del Spectrum: 6.144 bytes de puntos y 768 de
;   colores
;   0x8e2f..0xa92f  (6912 bytes)
DATA_la_taberna:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f9h,009h,009h	; 8e2f  ................
	defb 0d5h,055h,0d5h,055h,0d5h,055h,0d5h,055h,0d5h,055h,0d5h,055h,0d5h,055h,0d5h,055h	; 8e3f  .U.U.U.U.U.U.U.U
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f9h,009h,009h	; 8e4f  ................
	defb 02bh,0cfh,07eh,0d5h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 8e5f  +.~.UUUUUUUUUUUU
	defb 0f3h,0f7h,0dah,0fah,0ffh,0ffh,0ffh,0ffh,0ffh,06bh,06eh,0e7h,09ah,0f9h,009h,009h	; 8e6f  .........kn.....
	defb 02bh,04ch,0e9h,080h,010h,000h,000h,000h,004h,000h,010h,000h,000h,000h,004h,000h	; 8e7f  +L..............
	defb 000h,000h,002h,0fch,085h,068h,001h,000h,071h,03bh,040h,000h,002h,0f9h,009h,009h	; 8e8f  .....h..q;@.....
	defb 02bh,00ch,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e9f  +...............
	defb 0ffh,03fh,0aah,0f8h,0f0h,088h,000h,04fh,0c1h,01bh,06fh,0ffh,0fah,0f9h,009h,009h	; 8eaf  .?.....O..o.....
	defb 02bh,090h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ebf  +...............
	defb 000h,000h,002h,0fch,0bfh,00eh,00bh,0ffh,0f8h,02bh,040h,000h,002h,0f9h,009h,009h	; 8ecf  .........+@.....
	defb 02bh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8edf  +...............
	defb 0ffh,0f2h,0fah,0fah,000h,000h,000h,000h,000h,06bh,06fh,08fh,0cah,0f9h,009h,009h	; 8eef  .........ko.....
	defb 02bh,084h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8eff  +...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0f9h,009h,009h	; 8f0f  ................
	defb 02bh,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f1f  +...............
	defb 082h,008h,020h,082h,008h,020h,082h,008h,020h,082h,008h,020h,082h,0f0h,090h,090h	; 8f2f  .. .. .. .. ....
	defb 0d5h,057h,0d5h,057h,0d5h,057h,0d5h,057h,0d5h,057h,0d5h,057h,0d5h,057h,0d5h,057h	; 8f3f  .W.W.W.W.W.W.W.W
	defb 055h,055h,056h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,077h,055h,056h,0f0h,090h,090h	; 8f4f  UUV.......wUV...
	defb 0abh,08eh,07ch,0d5h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 8f5f  ..|.UUUUUUUUUUUU
	defb 0f1h,0c7h,0d6h,0f6h,082h,00fh,000h,000h,021h,075h,07eh,0c3h,01eh,0f0h,090h,090h	; 8f6f  ........!u~.....
	defb 0abh,08ah,0d1h,080h,010h,000h,020h,000h,06ch,000h,010h,000h,020h,000h,06ch,000h	; 8f7f  ...... .l... .l.
	defb 0ffh,0ffh,0feh,0f6h,081h,068h,000h,000h,083h,075h,07fh,0ffh,0feh,0f0h,090h,090h	; 8f8f  .....h...u......
	defb 0abh,098h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f9f  ................
	defb 0eeh,0b3h,056h,0fah,0c0h,084h,000h,09fh,001h,05dh,077h,06fh,0f6h,0f0h,090h,090h	; 8faf  ..V......]wo....
	defb 0abh,012h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fbf  ................
	defb 0ffh,0ffh,0feh,0f4h,0feh,0feh,007h,0ffh,0e0h,035h,07fh,0ffh,0feh,0f0h,090h,090h	; 8fcf  .........5......
	defb 0abh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fdf  ................
	defb 0fch,0e6h,0f6h,0f4h,007h,0f1h,018h,08fh,0e0h,035h,07fh,0efh,0deh,0f0h,090h,090h	; 8fef  .........5......
	defb 0abh,0b4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fff  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f0h,090h,090h	; 900f  ................
	defb 0abh,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 901f  .$..............
	defb 0c7h,01ch,071h,0c7h,01ch,071h,0c7h,01ch,071h,0c7h,01ch,071h,0c6h,0e0h,060h,060h	; 902f  ..q..q..q..q..``
	defb 055h,057h,055h,057h,055h,057h,055h,057h,055h,057h,055h,057h,055h,057h,055h,057h	; 903f  UWUWUWUWUWUWUWUW
	defb 0aeh,0bah,0eah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06ah,0aah,0bah,0e0h,060h,060h	; 904f  ..........j...``
	defb 02bh,04dh,078h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 905f  +Mx.............
	defb 071h,0c7h,0deh,0fah,0c0h,00eh,000h,004h,041h,06bh,07eh,0e7h,09eh,0e0h,060h,060h	; 906f  q.......Ak~...``
	defb 02bh,04ch,0e1h,000h,0feh,000h,036h,000h,03ch,000h,0feh,000h,036h,000h,03ch,000h	; 907f  +L....6.<...6.<.
	defb 0aah,0aah,0aah,0fah,082h,096h,000h,001h,01fh,07bh,06ah,0aah,0eah,0e0h,060h,060h	; 908f  .........{j...``
	defb 02bh,014h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 909f  +...............
	defb 0c6h,0bbh,0feh,0fch,0c1h,004h,003h,038h,001h,03bh,07fh,063h,0feh,0e0h,060h,060h	; 90af  .......8.;.c..``
	defb 02bh,012h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90bf  +...............
	defb 0aah,0bah,0aah,0fch,0fch,0ffh,037h,0f9h,0c0h,03bh,06eh,0aah,0aah,0e0h,060h,060h	; 90cf  ......7..;n...``
	defb 02bh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90df  +...............
	defb 0e6h,0eah,0feh,0fch,0ffh,0feh,024h,07fh,0ffh,03bh,07fh,08fh,0ceh,0e0h,060h,060h	; 90ef  ......$..;....``
	defb 02bh,0bch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90ff  +...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0e0h,060h,060h	; 910f  ..............``
	defb 02bh,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 911f  +...............
	defb 06ch,0b2h,0cbh,02ch,0b2h,0cbh,02ch,0b2h,0cbh,02ch,0b2h,0cbh,02eh,0f0h,060h,060h	; 912f  l..,..,..,....``
	defb 075h,056h,075h,056h,075h,056h,075h,056h,075h,056h,075h,056h,075h,056h,075h,056h	; 913f  uVuVuVuVuVuVuVuV
	defb 057h,075h,0d6h,0f5h,055h,055h,055h,055h,055h,055h,077h,07dh,076h,0f0h,060h,060h	; 914f  Wu..UUUUUUw}v.``
	defb 06bh,08eh,074h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 915f  k.t.............
	defb 07dh,0c7h,0d2h,0f6h,0a1h,01ch,000h,008h,081h,075h,06eh,0c3h,09eh,0f0h,060h,060h	; 916f  }........un...``
	defb 06bh,08ah,0d1h,000h,07ch,000h,03ch,000h,03fh,000h,07ch,000h,03ch,000h,03fh,000h	; 917f  k...|.<.?.|.<.?.
	defb 055h,0ddh,056h,0f4h,081h,0e1h,0c0h,002h,01fh,035h,077h,055h,076h,0f0h,060h,060h	; 918f  U.V......5wUv.``
	defb 06bh,098h,0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 919f  k...............
	defb 0d6h,0f3h,0e2h,0f4h,083h,004h,004h,060h,007h,035h,067h,063h,0feh,0f0h,060h,060h	; 91af  .......`.5gc..``
	defb 06bh,012h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91bf  k...............
	defb 075h,05dh,0d6h,0f6h,0fah,0ffh,0e3h,0f8h,000h,075h,077h,075h,076h,0f0h,060h,060h	; 91cf  u].......uwuv.``
	defb 06bh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91df  k...............
	defb 0c4h,0e2h,0f2h,0f7h,0fdh,057h,0ffh,0fdh,05fh,0f5h,06fh,0cfh,0ceh,0f0h,060h,060h	; 91ef  .....W.._.o...``
	defb 06bh,0b8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91ff  k...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f0h,060h,060h	; 920f  ..............``
	defb 06bh,023h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 921f  k#..............
	defb 045h,014h,051h,045h,014h,051h,045h,014h,051h,045h,014h,051h,046h,0f0h,060h,060h	; 922f  E.QE.QE.QE.QF.``
	defb 07dh,05ch,07dh,05ch,07dh,05ch,07dh,05ch,07dh,05ch,07dh,05ch,07dh,05ch,07dh,05ch	; 923f  }\}\}\}\}\}\}\}\
	defb 0eeh,0bah,0eah,0fbh,0aah,0abh,0fbh,0aah,0aah,0ebh,06fh,0bah,0bah,0f0h,060h,060h	; 924f  ..........o...``
	defb 06bh,04dh,078h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 925f  kMx.............
	defb 079h,0c7h,0f2h,0fah,091h,0d8h,000h,054h,001h,06bh,06eh,0c3h,0fah,0f0h,060h,060h	; 926f  y......T.kn...``
	defb 06bh,00ch,0e1h,000h,038h,000h,0fch,000h,03ch,000h,038h,000h,0fch,000h,03ch,000h	; 927f  k...8...<.8...<.
	defb 0bbh,0eeh,0aah,0fch,082h,0a8h,018h,00ch,03fh,02bh,06bh,0aeh,0eah,0f0h,060h,060h	; 928f  ........?+k...``
	defb 06bh,010h,0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 929f  k...............
	defb 0c6h,0f3h,0f2h,0fch,08fh,003h,008h,0c7h,00fh,03bh,067h,063h,0fah,0f0h,060h,060h	; 92af  .........;gc..``
	defb 06bh,020h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92bf  k ..............
	defb 0bbh,0bah,0eah,0fah,0f6h,0ffh,00dh,0f0h,000h,07bh,06eh,0bah,0eah,0f0h,060h,060h	; 92cf  .........{n...``
	defb 06bh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92df  k...............
	defb 0c4h,0e3h,0f2h,0fbh,0aah,0aah,0ffh,0eah,0aah,0fbh,06fh,08fh,0feh,0f0h,060h,060h	; 92ef  ..........o...``
	defb 06bh,0bch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92ff  k...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f0h,060h,060h	; 930f  ..............``
	defb 06bh,023h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 931f  k#..............
	defb 02ch,0b2h,0cbh,02ch,0b2h,0cbh,02ch,0b2h,0cbh,02ch,0b2h,0cbh,02eh,0f8h,090h,090h	; 932f  ,..,..,..,......
	defb 0afh,0f0h,097h,0f0h,097h,0f0h,097h,0f0h,097h,0f0h,097h,0f0h,097h,0f0h,097h,0f0h	; 933f  ................
	defb 0dfh,07dh,0f6h,0f4h,0fdh,05eh,024h,075h,05fh,035h,077h,05dh,076h,0f8h,090h,090h	; 934f  .}...^$u_5w]v...
	defb 0abh,08ah,074h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 935f  ..t.............
	defb 071h,0cfh,0e2h,0f4h,092h,094h,000h,028h,001h,035h,047h,0c3h,0b2h,0f8h,090h,090h	; 936f  q......(.5G.....
	defb 0abh,088h,0c1h,000h,07ch,000h,03ch,000h,06ch,000h,07ch,000h,03ch,000h,06ch,000h	; 937f  ....|.<.l.|.<.l.
	defb 05dh,0dfh,056h,0f4h,0e3h,0d0h,000h,010h,079h,035h,077h,05dh,076h,0f8h,090h,090h	; 938f  ].V.....y5w]v...
	defb 0abh,099h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 939f  ................
	defb 0ffh,0f3h,082h,0f6h,0b9h,01eh,0d3h,08fh,0ffh,075h,047h,0f3h,062h,0f8h,090h,090h	; 93af  .........uG.b...
	defb 0abh,024h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93bf  .$..............
	defb 077h,05dh,0d6h,0f6h,0f6h,0ffh,07dh,0e0h,000h,075h,07fh,075h,076h,0f8h,090h,090h	; 93cf  w]....}..u.uv...
	defb 0abh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93df  ................
	defb 0fch,0e7h,0e2h,0f5h,055h,055h,055h,055h,055h,055h,047h,0ffh,0f2h,0f8h,090h,090h	; 93ef  ....UUUUUUG.....
	defb 0abh,0bch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93ff  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f8h,090h,090h	; 940f  ................
	defb 0abh,002h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 941f  ................
	defb 018h,061h,086h,018h,061h,086h,018h,061h,086h,018h,061h,086h,01ah,0f9h,009h,009h	; 942f  .a..a..a..a.....
	defb 02bh,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 943f  +...............
	defb 0efh,0fbh,0eah,0fch,007h,0f1h,018h,08fh,0e0h,03bh,06fh,0bah,0fah,0f9h,009h,009h	; 944f  .........;o.....
	defb 02bh,04ch,068h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 945f  +Lh.............
	defb 0ffh,0ffh,002h,0fch,0cah,0eah,001h,050h,003h,02bh,040h,0ffh,002h,0f9h,009h,009h	; 946f  .......P.+@.....
	defb 02bh,00ch,0a2h,000h,044h,000h,036h,000h,004h,000h,044h,000h,036h,000h,004h,000h	; 947f  +...D.6...D.6...
	defb 0bbh,06eh,0aah,0fah,094h,090h,000h,020h,0f1h,05bh,06bh,0aeh,0fah,0f9h,009h,009h	; 948f  .n..... .[k.....
	defb 02bh,011h,0e8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 949f  +...............
	defb 0ffh,0ffh,002h,0fah,0e3h,07ah,026h,01fh,0ffh,06bh,043h,0ffh,002h,0f9h,009h,009h	; 94af  .....z&..kC.....
	defb 02bh,004h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94bf  +...............
	defb 0bbh,0bfh,0eah,0fah,0eeh,0ffh,0ffh,080h,000h,06bh,06fh,0fah,0fah,0f9h,009h,009h	; 94cf  .........ko.....
	defb 02bh,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94df  +x..............
	defb 0ffh,0ffh,002h,0fah,0aah,0aah,0aah,0aah,0aah,0abh,040h,0ffh,002h,0f9h,009h,009h	; 94ef  ..........@.....
	defb 02bh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94ff  +...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f9h,009h,009h	; 950f  ................
	defb 02bh,013h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 951f  +...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0f6h,006h,006h	; 952f  ................
	defb 02bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 953f  +...............
	defb 0dfh,0fdh,0f6h,0f6h,000h,000h,000h,000h,000h,075h,07fh,0fdh,07eh,0f6h,006h,006h	; 954f  .........u..~...
	defb 02bh,08ah,070h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 955f  +.p.............
	defb 0ffh,0ffh,0feh,0f4h,0b4h,0a2h,000h,080h,00dh,035h,07fh,0ffh,0feh,0f6h,006h,006h	; 956f  .........5......
	defb 02bh,088h,082h,000h,000h,000h,020h,000h,000h,000h,000h,000h,020h,000h,000h,000h	; 957f  +..... ..... ...
	defb 07fh,07fh,056h,0f8h,0e8h,088h,000h,043h,0e1h,015h,077h,0dfh,0f6h,0f6h,006h,006h	; 958f  ..V....C..w.....
	defb 02bh,019h,0e8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 959f  +...............
	defb 0ffh,0ffh,0feh,0f4h,08fh,0e2h,01ch,0ffh,0ffh,035h,07fh,0ffh,0feh,0f6h,006h,006h	; 95af  .........5......
	defb 02bh,020h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95bf  + ..............
	defb 07fh,07dh,0f6h,0f6h,0ffh,0ffh,0ffh,000h,000h,075h,07fh,07dh,0f6h,0f6h,006h,006h	; 95cf  .}.......u.}....
	defb 02bh,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95df  +...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f6h,006h,006h	; 95ef  ................
	defb 02bh,0beh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95ff  +...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,006h	; 960f  ................
	defb 02bh,081h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 961f  +...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0c0h,003h,009h	; 962f  ................
	defb 02bh,011h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 963f  +...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,003h,089h	; 964f  ................
	defb 07fh,0ffh,0ffh,0dfh,0ffh,0dfh,0ffh,0dfh,0ffh,0d8h,0bah,0bfh,0ffh,0dfh,0ffh,0dfh	; 965f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0c9h	; 966f  ................
	defb 01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 967f  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0efh,0ffh,0f9h	; 968f  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 969f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0f0h	; 96af  ................
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h	; 96bf  ................
	defb 011h,011h,011h,011h,011h,011h,083h,011h,011h,011h,011h,011h,011h,011h,0f8h,061h	; 96cf  ...............a
	defb 001h,001h,000h,000h,000h,000h,000h,063h,024h,000h,0c2h,000h,000h,000h,000h,014h	; 96df  .......c$.......
	defb 000h,000h,010h,000h,000h,001h,04dh,0f0h,000h,000h,000h,000h,002h,000h,000h,030h	; 96ef  ......M........0
	defb 080h,000h,006h,091h,0c0h,079h,0a2h,000h,000h,000h,000h,000h,008h,061h,003h,05dh	; 96ff  .....y.......a.]
	defb 003h,008h,000h,008h,000h,000h,000h,00ch,028h,000h,001h,000h,000h,00ch,020h,040h	; 970f  ........(..... @
	defb 04ch,002h,001h,0f7h,0f0h,0f1h,0f0h,096h,0d0h,000h,008h,000h,020h,000h,003h,0ffh	; 971f  L........... ...
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,056h,080h,003h,090h	; 972f  UUUUUUUUUUUUV...
	defb 0abh,091h,0d1h,051h,051h,051h,015h,011h,011h,015h,011h,015h,011h,051h,051h,051h	; 973f  ...QQQ.......QQQ
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,090h	; 974f  ................
	defb 0c0h,000h,000h,047h,000h,047h,000h,047h,000h,046h,055h,0d7h,000h,047h,000h,047h	; 975f  ...G.G.G.FU..G.G
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0d0h	; 976f  ................
	defb 097h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 977f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0f0h	; 978f  ................
	defb 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h	; 979f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0e0h	; 97af  ................
	defb 000h,000h,000h,000h,000h,000h,080h,000h,000h,002h,000h,000h,000h,002h,000h,000h	; 97bf  ................
	defb 011h,011h,011h,011h,011h,011h,061h,011h,011h,011h,011h,011h,011h,011h,0f0h,008h	; 97cf  ......a.........
	defb 000h,082h,020h,00ch,020h,000h,000h,008h,002h,000h,010h,000h,001h,000h,000h,022h	; 97df  .. . .........."
	defb 000h,000h,008h,000h,000h,000h,09bh,0c0h,000h,000h,000h,000h,001h,000h,000h,004h	; 97ef  ................
	defb 000h,000h,008h,086h,0ech,04ch,0b0h,000h,000h,000h,000h,000h,000h,008h,002h,0e3h	; 97ff  .....L..........
	defb 000h,040h,000h,004h,000h,000h,000h,001h,004h,000h,002h,020h,001h,001h,000h,020h	; 980f  .@......... ... 
	defb 000h,000h,000h,0f9h,0c0h,0e0h,0e1h,095h,050h,000h,011h,000h,010h,000h,003h,0ffh	; 981f  ........P.......
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,080h,003h,060h	; 982f  ...............`
	defb 02bh,059h,0d1h,033h,011h,019h,031h,095h,019h,031h,0ffh,031h,059h,015h,013h,031h	; 983f  +Y.3..1..1.1Y..1
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0e0h	; 984f  ................
	defb 040h,000h,000h,0c7h,000h,0c7h,000h,0c7h,000h,081h,0dfh,02bh,080h,0c7h,000h,0c7h	; 985f  @..........+....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0abh,0e0h	; 986f  ............*...
	defb 063h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 987f  c...............
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0f0h	; 988f  ................
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 989f  ````````````````
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0c0h	; 98af  ................
	defb 000h,000h,030h,080h,000h,005h,000h,004h,020h,004h,040h,018h,040h,014h,002h,010h	; 98bf  ..0..... .@.@...
	defb 011h,011h,011h,011h,011h,011h,035h,011h,011h,011h,011h,011h,011h,011h,0e0h,000h	; 98cf  ......5.........
	defb 005h,000h,000h,001h,000h,000h,000h,000h,014h,000h,000h,000h,002h,020h,003h,0e2h	; 98df  ............. ..
	defb 000h,000h,050h,061h,000h,000h,083h,000h,000h,006h,010h,000h,00ah,000h,000h,000h	; 98ef  ..Pa............
	defb 000h,000h,004h,098h,0aeh,0f5h,01ch,080h,001h,084h,042h,000h,000h,000h,003h,07fh	; 98ff  ..........B.....
	defb 000h,000h,000h,028h,030h,080h,000h,000h,028h,000h,000h,000h,002h,020h,001h,040h	; 990f  ...(0...(.... .@
	defb 000h,000h,000h,0f8h,033h,0e0h,001h,0a4h,048h,000h,000h,000h,0a0h,000h,003h,0ffh	; 991f  ....3...H.......
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,056h,000h,003h,060h	; 992f  UUUUUUUUUUUUV..`
	defb 06bh,095h,0f9h,011h,013h,011h,091h,031h,093h,013h,055h,091h,091h,093h,059h,015h	; 993f  k......1..U...Y.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0e0h	; 994f  ................
	defb 080h,000h,000h,083h,080h,083h,080h,083h,080h,080h,07dh,057h,080h,083h,080h,083h	; 995f  ..........}W....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,057h,0e0h	; 996f  ..........UUUUW.
	defb 060h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 997f  `...............
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0f0h	; 998f  ................
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 999f  ````````````````
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,080h	; 99af  ................
	defb 000h,000h,004h,000h,000h,02ah,080h,000h,098h,000h,000h,002h,000h,0aah,000h,04ch	; 99bf  .....*.........L
	defb 011h,011h,011h,011h,011h,011h,083h,011h,011h,011h,011h,011h,011h,011h,0c0h,000h	; 99cf  ................
	defb 02ah,080h,000h,000h,000h,000h,000h,000h,0aah,000h,000h,000h,000h,000h,002h,0b2h	; 99df  *...............
	defb 000h,002h,0a8h,008h,000h,000h,07ch,000h,000h,000h,080h,000h,055h,000h,000h,000h	; 99ef  ......|.....U...
	defb 000h,000h,003h,0a5h,0b6h,085h,012h,000h,000h,020h,009h,080h,000h,000h,002h,0ffh	; 99ff  ......... ......
	defb 000h,000h,001h,054h,004h,000h,000h,001h,054h,000h,000h,004h,000h,000h,00ah,0a0h	; 9a0f  ...T....T.......
	defb 000h,000h,000h,0b8h,00fh,0c0h,002h,0a7h,0c8h,000h,000h,005h,050h,000h,003h,0ffh	; 9a1f  ............P...
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,000h,003h,060h	; 9a2f  ...............`
	defb 06bh,058h,0f1h,019h,091h,033h,013h,011h,035h,03eh,032h,0f1h,015h,019h,011h,091h	; 9a3f  kX...3..5>2.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0e0h	; 9a4f  ................
	defb 0aah,0aah,0aah,083h,0d5h,083h,0d5h,083h,0d5h,070h,012h,0bfh,0d5h,083h,0d5h,083h	; 9a5f  .........p......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h	; 9a6f  ................
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 9a7f  ````````````````
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0f0h	; 9a8f  ................
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 9a9f  ````````````````
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0cch	; 9aaf  ................
	defb 014h,0eah,055h,0d2h,0f3h,0adh,051h,0b6h,0c3h,00bh,002h,07ah,02eh,05ch,0dah,03fh	; 9abf  ..U...Q....z.\.?
	defb 011h,011h,011h,011h,011h,010h,08bh,091h,011h,011h,011h,011h,011h,011h,0eeh,07ah	; 9acf  ...............z
	defb 027h,0ceh,0b8h,094h,087h,07ch,07bh,059h,06dh,047h,0e3h,050h,06ah,0deh,05fh,032h	; 9adf  '....|{YmG.Pj._2
	defb 0c5h,0c5h,0a7h,03dh,01dh,074h,0afh,01dh,0f6h,072h,0f7h,04fh,0cfh,0b6h,069h,05dh	; 9aef  ...=.t...r.O..i]
	defb 0c7h,055h,03fh,0c5h,076h,049h,0f1h,0abh,0dbh,0b7h,07ch,0e9h,036h,0b2h,09fh,0ffh	; 9aff  .U?.vI....|.6...
	defb 085h,0f6h,03fh,0b3h,0fah,0ddh,0cfh,08dh,0a1h,0cdh,0aeh,03fh,09ah,0cdh,0dch,0abh	; 9b0f  ..?........?....
	defb 0b5h,0efh,0a7h,0d8h,01fh,080h,00dh,0e3h,08fh,0d3h,06bh,01dh,04dh,0d9h,0feh,0aah	; 9b1f  ..........k.M...
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,056h,000h,003h,090h	; 9b2f  UUUUUUUUUUUUV...
	defb 0abh,09ch,0f1h,011h,019h,091h,031h,093h,011h,099h,055h,075h,011h,093h,033h,013h	; 9b3f  ......1...Uu..3.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,090h	; 9b4f  ................
	defb 0d5h,055h,055h,083h,0aah,083h,0aah,083h,0aah,0afh,0ffh,0ffh,0eah,083h,0aah,083h	; 9b5f  .UU.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h	; 9b6f  ................
	defb 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h	; 9b7f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0f0h	; 9b8f  ................
	defb 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h	; 9b9f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,000h	; 9baf  ................
	defb 000h,080h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,014h	; 9bbf  ................
	defb 011h,011h,011h,011h,011h,011h,005h,091h,011h,011h,011h,011h,011h,011h,080h,000h	; 9bcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,022h,000h,000h,002h,0beh	; 9bdf  ..........."....
	defb 000h,000h,000h,004h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,020h	; 9bef  ............... 
	defb 000h,000h,003h,0cdh,0f4h,079h,071h,000h,000h,000h,000h,000h,010h,000h,002h,0ffh	; 9bff  .....yq.........
	defb 000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c0f  ................
	defb 05eh,000h,000h,030h,01fh,000h,032h,010h,010h,000h,000h,000h,000h,000h,001h,0ffh	; 9c1f  ^..0..2.........
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,000h,003h,009h	; 9c2f  ................
	defb 02bh,04ah,0f3h,039h,093h,039h,053h,039h,031h,013h,033h,033h,059h,039h,095h,039h	; 9c3f  +J.9.9S91.33Y9.9
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0c9h	; 9c4f  ................
	defb 0aah,0aah,0aah,0c7h,055h,0c7h,055h,0c7h,055h,055h,055h,055h,055h,0c7h,055h,0c7h	; 9c5f  ....U.U.UUUUU.U.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e9h	; 9c6f  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 9c7f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0f9h	; 9c8f  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 9c9f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0feh,000h	; 9caf  ................
	defb 000h,080h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,014h	; 9cbf  ................
	defb 011h,011h,011h,011h,011h,011h,005h,0d1h,011h,011h,011h,011h,011h,011h,000h,000h	; 9ccf  ................
	defb 000h,000h,000h,000h,000h,030h,0e0h,000h,000h,000h,000h,000h,000h,000h,003h,03eh	; 9cdf  .....0.........>
	defb 000h,000h,000h,004h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,020h	; 9cef  ............... 
	defb 000h,000h,001h,0ceh,0ech,071h,070h,083h,080h,000h,000h,000h,010h,000h,003h,0ffh	; 9cff  .....qp.........
	defb 000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,003h,040h,000h,000h,000h	; 9d0f  ............@...
	defb 007h,000h,000h,03ch,01eh,001h,0ceh,00fh,0e0h,0c0h,000h,000h,000h,000h,03fh,0ffh	; 9d1f  ...<..........?.
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,056h,000h,003h,086h	; 9d2f  UUUUUUUUUUUUV...
	defb 02bh,0ach,0f1h,045h,011h,045h,011h,045h,015h,071h,096h,05dh,015h,045h,011h,045h	; 9d3f  +..E.E.E.q.].E.E
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0c6h	; 9d4f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d5f  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0efh,0ffh,0e6h	; 9d6f  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 9d7f  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,0ffh,0ffh	; 9d8f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d9f  ................
	defb 011h,011h,011h,011h,011h,011h,07dh,011h,011h,011h,011h,011h,011h,011h,0fch,000h	; 9daf  ......}.........
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,014h	; 9dbf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; 9dcf  ................
	defb 000h,000h,001h,020h,03fh,0ceh,0a5h,020h,000h,000h,000h,000h,061h,000h,002h,0beh	; 9ddf  ... ?.. ....a...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h	; 9def  ................
	defb 010h,018h,041h,0e7h,018h,071h,070h,08eh,0e0h,000h,000h,000h,000h,000h,003h,0ffh	; 9dff  ..A..qp.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0a0h,000h,000h,000h	; 9e0f  ................
	defb 057h,000h,000h,043h,00fh,0feh,03ah,038h,051h,020h,000h,000h,008h,000h,0ffh,0ffh	; 9e1f  W..C..:8Q ......
	defb 000h,004h,000h,000h,000h,010h,000h,000h,001h,084h,000h,00fh,0e0h,000h,001h,000h	; 9e2f  ................
	defb 085h,000h,000h,0a8h,088h,001h,0cah,050h,049h,0e0h,000h,000h,011h,000h,081h,0ffh	; 9e3f  .......PI.......
	defb 002h,000h,0c2h,000h,000h,000h,000h,000h,000h,024h,001h,03fh,033h,0e0h,003h,0d4h	; 9e4f  .........$.?3...
	defb 0cch,058h,000h,026h,0a6h,014h,00ah,02ah,0a8h,040h,001h,000h,000h,000h,08fh,0ffh	; 9e5f  .X.&...*.@......
	defb 010h,000h,008h,012h,0a5h,0f7h,0ffh,0c6h,000h,000h,000h,05ch,014h,09dh,0dch,08ch	; 9e6f  ...........\....
	defb 0b3h,03ah,000h,028h,051h,094h,000h,014h,0d0h,000h,000h,003h,0ffh,080h,0ffh,0ffh	; 9e7f  .:.(Q...........
	defb 000h,000h,0a0h,000h,087h,03eh,010h,001h,0f0h,0b0h,040h,052h,0fbh,0ffh,0ffh,0efh	; 9e8f  .....>....@R....
	defb 0c3h,088h,000h,000h,000h,000h,000h,000h,000h,008h,084h,000h,028h,000h,03fh,0ffh	; 9e9f  ............(.?.
	defb 000h,000h,068h,002h,015h,0c0h,001h,0c1h,0fdh,060h,000h,062h,08bh,0f5h,056h,0e8h	; 9eaf  ..h......`.b..V.
	defb 0a1h,040h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,002h,07fh,0ffh	; 9ebf  .@..............
	defb 000h,008h,063h,0c4h,014h,000h,07ah,002h,0feh,0e0h,010h,000h,006h,00ah,029h,0f8h	; 9ecf  ..c...z.......).
	defb 000h,000h,008h,000h,000h,000h,004h,000h,000h,030h,080h,001h,032h,000h,000h,000h	; 9edf  .........0..2...
	defb 002h,000h,028h,00ah,000h,004h,00ah,003h,001h,040h,000h,000h,000h,000h,000h,000h	; 9eef  ..(......@......
	defb 001h,000h,000h,001h,030h,001h,000h,000h,008h,000h,000h,080h,030h,080h,000h,088h	; 9eff  ....0.......0...
	defb 000h,000h,000h,040h,020h,084h,000h,000h,004h,000h,004h,000h,000h,000h,001h,000h	; 9f0f  ...@ ...........
	defb 001h,084h,000h,000h,040h,000h,000h,000h,000h,000h,000h,010h,000h,000h,040h,000h	; 9f1f  ....@.........@.
	defb 000h,008h,080h,006h,010h,008h,000h,000h,000h,020h,000h,00eh,000h,010h,002h,020h	; 9f2f  ......... ..... 
	defb 065h,004h,020h,0aah,08fh,0feh,00ah,05fh,08ah,020h,000h,000h,000h,040h,08fh,0ffh	; 9f3f  e. ...._. ...@..
	defb 001h,000h,010h,004h,020h,000h,010h,000h,0c2h,046h,001h,03bh,093h,000h,000h,052h	; 9f4f  .... ....F.;...R
	defb 0c8h,0b4h,000h,016h,0bah,014h,00ah,02ah,0ach,0c0h,000h,080h,000h,000h,08fh,0ffh	; 9f5f  .......*........
	defb 022h,000h,004h,000h,048h,094h,063h,0bch,004h,000h,000h,05fh,0cch,09eh,03ch,0d9h	; 9f6f  "...H.c...._..<.
	defb 0ffh,033h,000h,028h,051h,094h,000h,015h,0d0h,000h,000h,005h,0ffh,0c0h,0ffh,0ffh	; 9f7f  .3.(Q...........
	defb 000h,000h,0a0h,000h,0c0h,03eh,010h,03fh,0f8h,0b0h,088h,052h,0bah,0dfh,0fdh,0aeh	; 9f8f  .....>.?...R....
	defb 0beh,080h,008h,000h,000h,006h,010h,000h,000h,004h,013h,000h,028h,000h,03fh,0ffh	; 9f9f  ............(.?.
	defb 018h,000h,068h,000h,014h,03fh,0feh,03fh,0ffh,040h,000h,002h,08bh,0b5h,057h,028h	; 9faf  ..h..?.?.@....W(
	defb 0a0h,0c0h,0c2h,004h,000h,000h,000h,000h,008h,020h,000h,000h,00ch,000h,03fh,0ffh	; 9fbf  ......... ....?.
	defb 000h,004h,07ch,03ch,014h,000h,07ah,002h,0c2h,0b0h,008h,004h,000h,00ah,029h,0e0h	; 9fcf  ..|<..z.......).
	defb 000h,000h,011h,000h,000h,000h,002h,000h,000h,004h,000h,000h,001h,000h,000h,000h	; 9fdf  ................
	defb 004h,040h,028h,00ah,000h,002h,00ah,000h,000h,0c0h,008h,008h,040h,000h,000h,000h	; 9fef  .@(.........@...
	defb 000h,080h,000h,000h,000h,002h,020h,000h,011h,000h,000h,040h,004h,000h,000h,000h	; 9fff  ...... ....@....
	defb 000h,006h,010h,020h,044h,013h,000h,000h,000h,000h,002h,000h,000h,000h,002h,020h	; a00f  ... D.......... 
	defb 000h,020h,018h,040h,020h,003h,008h,000h,000h,000h,000h,022h,000h,000h,020h,000h	; a01f  . .@ ......".. .
	defb 000h,000h,000h,000h,080h,050h,004h,000h,000h,000h,000h,00ch,0a0h,022h,000h,001h	; a02f  .....P......."..
	defb 0b3h,000h,098h,0aah,04fh,014h,00ah,050h,045h,020h,000h,000h,000h,088h,081h,0ffh	; a03f  ....O..PE ......
	defb 00ah,000h,000h,000h,098h,000h,022h,000h,010h,014h,001h,03dh,09ah,001h,0c0h,036h	; a04f  ......"....=...6
	defb 0f0h,0a4h,020h,012h,0a6h,014h,00ah,02ah,0afh,080h,005h,000h,000h,000h,081h,0ffh	; a05f  .. ....*........
	defb 000h,000h,028h,001h,019h,094h,092h,07ch,008h,080h,000h,04eh,0c7h,08fh,0f8h,071h	; a06f  ..(....|...N...q
	defb 0ffh,04fh,000h,028h,050h,014h,000h,02ch,0e8h,000h,040h,006h,07fh,0c0h,0ffh,0ffh	; a07f  .O.(P..,..@.....
	defb 006h,010h,0d0h,000h,0c0h,01ch,00fh,0c3h,0f8h,0b0h,000h,052h,0bah,018h,00ch,02ch	; a08f  ...........R...,
	defb 0a2h,080h,011h,000h,000h,000h,080h,000h,000h,028h,000h,000h,06ch,000h,03fh,0ffh	; a09f  .........(..l.?.
	defb 033h,000h,068h,000h,014h,00ch,00ah,07fh,0fdh,040h,000h,001h,08ah,015h,057h,0a8h	; a0af  3.h......@....W.
	defb 0a0h,000h,010h,028h,000h,000h,000h,000h,011h,044h,000h,000h,000h,000h,07fh,0ffh	; a0bf  ...(.....D......
	defb 000h,028h,077h,0f4h,014h,000h,06ah,002h,0c2h,0b0h,050h,008h,080h,016h,035h,0e1h	; a0cf  .(w...j...P...5.
	defb 000h,000h,000h,000h,001h,084h,014h,000h,000h,000h,000h,000h,00ah,000h,000h,000h	; a0df  ................
	defb 000h,000h,028h,00ch,000h,014h,006h,000h,000h,000h,011h,011h,088h,000h,000h,000h	; a0ef  ..(.............
	defb 005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,080h,000h,000h,000h,000h	; a0ff  ................
	defb 000h,000h,081h,040h,000h,000h,000h,004h,000h,000h,014h,000h,000h,000h,000h,000h	; a10f  ...@............
	defb 000h,000h,002h,001h,040h,000h,040h,000h,000h,000h,000h,000h,000h,001h,040h,000h	; a11f  ....@.@.......@.
	defb 000h,000h,000h,000h,002h,0a8h,008h,080h,000h,000h,000h,00ch,020h,000h,000h,002h	; a12f  ............ ...
	defb 092h,000h,000h,095h,04fh,014h,00ah,02ah,0c4h,0c0h,000h,000h,000h,000h,08fh,0ffh	; a13f  ....O..*........
	defb 055h,000h,000h,000h,000h,000h,000h,000h,000h,0aah,001h,01dh,024h,006h,050h,01bh	; a14f  U...........$.P.
	defb 0c1h,034h,044h,01ch,01eh,014h,00ah,022h,08fh,000h,02ah,080h,000h,000h,08fh,0ffh	; a15f  .4D...."..*.....
	defb 000h,001h,054h,002h,02ah,0a2h,0f1h,0f0h,000h,000h,000h,0efh,0a2h,001h,0c0h,022h	; a16f  ..T.*.........."
	defb 0feh,0c3h,000h,030h,050h,00ch,000h,028h,028h,000h,088h,003h,08fh,080h,07fh,0ffh	; a17f  ...0P..((.......
	defb 000h,080h,0d0h,000h,0a0h,000h,004h,083h,0f8h,0b0h,000h,0a2h,09bh,015h,054h,02ch	; a18f  ..............T,
	defb 0a2h,080h,000h,000h,000h,000h,000h,000h,001h,054h,000h,000h,086h,001h,0bfh,0ffh	; a19f  .........T......
	defb 000h,000h,02fh,0f0h,014h,00ch,00bh,0ffh,0ebh,060h,000h,000h,00ah,011h,047h,0a8h	; a1af  ../......`....G.
	defb 060h,000h,001h,054h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh	; a1bf  `..T............
	defb 001h,054h,0d4h,034h,014h,000h,00ah,005h,041h,072h,0a8h,000h,000h,014h,015h,0c2h	; a1cf  .T.4....Ar......
	defb 080h,000h,000h,000h,000h,020h,0aah,000h,000h,000h,000h,000h,055h,000h,000h,000h	; a1df  ..... ......U...
	defb 000h,000h,018h,000h,000h,0aah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1ef  ................
	defb 02ah,080h,000h,000h,000h,000h,000h,000h,000h,000h,015h,040h,000h,000h,001h,000h	; a1ff  *..........@....
	defb 000h,000h,00ah,0a0h,000h,000h,000h,008h,080h,000h,0aah,010h,080h,000h,000h,000h	; a20f  ................
	defb 000h,000h,000h,00ah,0a0h,000h,000h,000h,000h,000h,000h,000h,000h,04ah,0a0h,000h	; a21f  .............J..
	defb 0eeh,0d7h,0cfh,049h,007h,033h,0ech,06fh,02ah,07ch,0bbh,0b6h,0dbh,0dbh,09dh,0ach	; a22f  ...I.3.o*|......
	defb 0c7h,05ch,0e1h,0d5h,07fh,0f5h,09bh,0eah,0a1h,03dh,014h,076h,0cdh,097h,08fh,0ffh	; a23f  .\.......=.v....
	defb 0b6h,068h,091h,0f6h,07fh,0b9h,03dh,0aah,0b5h,0edh,05fh,01eh,0e5h,0c4h,0b0h,008h	; a24f  .h....=..._.....
	defb 003h,026h,0eah,037h,0ffh,0f7h,00bh,0e0h,00bh,0b8h,02eh,0c8h,0c7h,09bh,081h,0ffh	; a25f  .&.7............
	defb 0b9h,099h,045h,023h,04ah,0aeh,097h,0efh,079h,0bfh,047h,0b7h,098h,08eh,038h,08dh	; a26f  ..E#J...y.G...8.
	defb 0fch,04ch,0f1h,07fh,0deh,0bfh,0d7h,0efh,0efh,0ech,036h,0c7h,0ffh,0c5h,0ffh,0ffh	; a27f  .L........6.....
	defb 0dch,0b3h,0dfh,033h,0d8h,000h,003h,00dh,0f8h,0bdh,03bh,0beh,0fbh,0f5h,057h,0efh	; a28f  ...3......;...W.
	defb 0beh,0ffh,0bah,0ddh,024h,001h,0d9h,0dbh,0cch,0ech,09fh,047h,02bh,0fah,07fh,0ffh	; a29f  ....$......G+...
	defb 0efh,00bh,0eah,0afh,0f7h,08fh,0fbh,0ffh,055h,077h,017h,0cfh,0fbh,0f0h,007h,0efh	; a2af  ........Uw......
	defb 0fch,0abh,099h,0ddh,0a1h,033h,0bbh,035h,099h,0b3h,076h,057h,0ffh,04bh,0ffh,0ffh	; a2bf  .....3.5..vW.K..
	defb 0f4h,043h,0d7h,0f7h,0f7h,0abh,0fbh,0fdh,0ffh,07fh,0d1h,088h,067h,0f7h,0f7h,0f4h	; a2cf  .C..........g...
	defb 07fh,069h,084h,05ch,017h,046h,0b3h,043h,0d7h,036h,0f9h,02fh,0e8h,010h,09ch,021h	; a2df  .i.\.F.C.6./...!
	defb 06fh,076h,0fdh,05bh,09bh,094h,0fbh,07dh,0a5h,0dch,0dah,0e9h,0a9h,06eh,07eh,00dh	; a2ef  ov.[...}.....n~.
	defb 06ch,015h,05ch,04bh,0d1h,0b2h,0f3h,01bh,0e4h,0eeh,0e0h,0b7h,0f9h,07bh,0f2h,0bfh	; a2ff  l.\K.........{..
	defb 0cfh,0d7h,061h,0d3h,056h,036h,077h,0c7h,01dh,09fh,0a9h,073h,0f3h,056h,0dfh,067h	; a30f  ..a.V6w....s.V.g
	defb 04fh,054h,07ch,024h,0e7h,0d0h,0fah,06ch,0deh,01eh,077h,047h,013h,0f8h,0beh,08dh	; a31f  OT|$...l..wG....
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,043h,01ch,000h,000h,010h	; a32f  ...........C....
	defb 0a7h,080h,000h,055h,07fh,014h,00ah,05ah,0a1h,000h,000h,080h,000h,000h,081h,0ffh	; a33f  ...U...Z........
	defb 000h,000h,004h,000h,005h,000h,000h,000h,000h,000h,000h,08fh,0fah,045h,0f0h,005h	; a34f  .............E..
	defb 01fh,032h,000h,017h,0dbh,014h,006h,014h,051h,000h,000h,000h,000h,000h,0bfh,0ffh	; a35f  .2......Q.......
	defb 000h,000h,000h,000h,04ah,0b2h,09eh,07fh,080h,020h,000h,09fh,087h,077h,0f7h,07ah	; a36f  ....J.... ...w.z
	defb 0e0h,0ceh,000h,000h,050h,000h,000h,028h,028h,004h,000h,000h,038h,000h,03fh,0ffh	; a37f  ....P..((...8.?.
	defb 000h,000h,0d0h,000h,026h,000h,000h,032h,0e0h,0a0h,000h,0a2h,09bh,02dh,05ah,02ch	; a38f  ....&..2.....-Z,
	defb 0a1h,040h,000h,004h,000h,000h,000h,000h,000h,000h,000h,002h,077h,001h,0bfh,0ffh	; a39f  .@..........w...
	defb 000h,004h,06dh,056h,014h,00ch,08bh,0f4h,0ebh,0a0h,008h,000h,00ah,01ah,02fh,0e8h	; a3af  ..mV........../.
	defb 000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,001h,000h,002h,0aah	; a3bf  ................
	defb 000h,000h,0e8h,01ah,00ch,002h,00ah,005h,001h,050h,000h,000h,000h,014h,014h,0fch	; a3cf  .........P......
	defb 080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h	; a3df  ...........@....
	defb 000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h	; a3ef  ... ............
	defb 000h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h	; a3ff  .... ......... .
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a40f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a41f  ................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,09bh,0deh,000h,000h,025h	; a42f  ...............%
	defb 0ceh,060h,000h,04dh,03bh,014h,00ah,05ah,0b2h,000h,000h,080h,000h,000h,08fh,0ffh	; a43f  .`.M;..Z........
	defb 000h,000h,004h,000h,005h,000h,000h,0c0h,000h,000h,000h,097h,0c6h,045h,0f0h,032h	; a44f  .............E.2
	defb 0efh,01ah,000h,016h,05bh,014h,000h,01bh,090h,000h,000h,000h,000h,000h,0ffh,0ffh	; a45f  ....[...........
	defb 000h,000h,000h,000h,08bh,0b2h,061h,0e3h,0e0h,050h,000h,060h,081h,0ffh,0ffh,0d5h	; a46f  ......a..P.`....
	defb 0c3h,04ch,000h,000h,030h,000h,000h,028h,028h,004h,000h,000h,028h,000h,03fh,0ffh	; a47f  .L..0..((...(.?.
	defb 000h,000h,0d0h,000h,019h,0c0h,001h,0cch,0cdh,060h,000h,0a2h,09bh,0adh,05ah,06ch	; a48f  .........`....Zl
	defb 0a1h,040h,000h,004h,000h,0a0h,000h,000h,000h,000h,000h,002h,097h,002h,07fh,0ffh	; a49f  .@..............
	defb 000h,004h,06ah,0aeh,014h,00ch,0dbh,0c2h,03ch,060h,008h,000h,00ah,00dh,0cbh,0e8h	; a4af  ..j.....<`......
	defb 000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,001h,000h,000h,015h	; a4bf  ................
	defb 000h,000h,0e8h,01ah,000h,002h,00ah,005h,001h,040h,000h,000h,000h,014h,014h,0bdh	; a4cf  .........@......
	defb 000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h	; a4df  ...........@....
	defb 000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h	; a4ef  ... ............
	defb 000h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h	; a4ff  .... ......... .
	defb 000h,000h,000h,000h,002h,020h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h	; a50f  ..... ..........
	defb 000h,000h,000h,000h,042h,000h,000h,000h,008h,000h,000h,000h,000h,084h,000h,000h	; a51f  ....B...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,09ch,0deh,01fh,0fch,03eh	; a52f  ...............>
	defb 0cch,050h,000h,02ah,0b3h,014h,00ah,05ah,0bch,000h,000h,000h,000h,000h,081h,0ffh	; a53f  .P.*...Z........
	defb 000h,000h,000h,000h,005h,01ch,003h,0e2h,000h,000h,000h,09bh,08dh,045h,0f0h,048h	; a54f  .............E.H
	defb 08ch,032h,000h,028h,051h,014h,000h,014h,0d0h,000h,000h,000h,0feh,000h,0ffh,0ffh	; a55f  .2.(Q...........
	defb 000h,000h,040h,000h,088h,0b2h,00eh,003h,0f0h,050h,000h,05fh,09fh,0ffh,0ffh,0feh	; a56f  ..@......P._....
	defb 0bch,08ch,000h,000h,000h,000h,000h,018h,018h,000h,000h,000h,028h,000h,03fh,0ffh	; a57f  ............(.?.
	defb 000h,000h,050h,001h,096h,03fh,0feh,030h,01dh,060h,000h,0a2h,08bh,0adh,05ah,06ch	; a58f  ..P..?.0.`....Zl
	defb 0a1h,040h,000h,000h,001h,054h,000h,000h,000h,000h,000h,003h,00ah,001h,0bfh,0ffh	; a59f  .@...T..........
	defb 000h,000h,05dh,072h,014h,000h,0fbh,003h,0c3h,0e0h,000h,000h,00ah,00bh,0a9h,0e8h	; a5af  ..]r............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,040h,000h,000h,002h	; a5bf  ............@...
	defb 000h,000h,0a8h,00ah,000h,000h,00ah,005h,001h,040h,000h,000h,000h,00ch,00ch,002h	; a5cf  .........@......
	defb 000h,000h,000h,008h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h	; a5df  ....@..........@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,030h,080h,000h,000h,000h,000h,000h,000h	; a5ef  ........0.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,042h,000h,000h,008h,004h,000h,022h,000h,004h	; a60f  .......B....."..
	defb 000h,000h,000h,000h,009h,080h,000h,000h,011h,000h,000h,000h,000h,013h,000h,000h	; a61f  ................
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,018h,058h,058h	; a62f  PPPPPPPPPPPPP.XX
	defb 018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; a63f  ................
	defb 010h,010h,010h,030h,030h,030h,030h,030h,030h,030h,010h,010h,010h,018h,058h,058h	; a64f  ...0000000....XX
	defb 018h,010h,010h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; a65f  ...8888888888888
	defb 068h,070h,050h,030h,068h,068h,068h,068h,069h,070h,050h,060h,050h,018h,058h,058h	; a66f  hpP0hhhhipP`P.XX
	defb 018h,010h,010h,038h,03ah,038h,039h,038h,03ah,038h,039h,038h,03ah,038h,039h,038h	; a67f  ...8:898:898:898
	defb 010h,010h,010h,030h,068h,068h,069h,069h,069h,070h,010h,010h,010h,018h,058h,058h	; a68f  ...0hhiiip....XX
	defb 018h,010h,03ah,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; a69f  ..:8888888888888
	defb 060h,078h,050h,030h,029h,069h,069h,069h,069h,070h,050h,068h,050h,018h,058h,058h	; a6af  `xP0)iiiipPhP.XX
	defb 018h,010h,03ah,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; a6bf  ..:8888888888888
	defb 010h,010h,010h,030h,069h,069h,069h,041h,041h,070h,010h,010h,010h,018h,058h,058h	; a6cf  ...0iiiAAp....XX
	defb 018h,03ah,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; a6df  .:88888888888888
	defb 070h,060h,050h,030h,070h,070h,070h,070h,070h,070h,050h,078h,050h,018h,058h,058h	; a6ef  p`P0ppppppPxP.XX
	defb 018h,03ah,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; a6ff  .:88888888888888
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,018h,058h,058h	; a70f  ..............XX
	defb 018h,010h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; a71f  ..88888888888888
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,078h,078h,058h	; a72f  PPPPPPPPPPPPPxxX
	defb 018h,010h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; a73f  ..pppppppppppppp
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,058h	; a74f  xxxxxxxxxxxxxxxX
	defb 030h,030h,030h,078h,030h,078h,030h,078h,030h,070h,030h,030h,030h,078h,030h,078h	; a75f  000x0x0x0p000x0x
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,018h,018h	; a76f  XXXXXXXXXXXXXX..
	defb 058h,058h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; a77f  XX..............
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,018h,018h	; a78f  ................
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; a79f  XXXXXXXXXXXXXXXX
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,030h,030h	; a7af  PPPPPPPPPPPPPP00
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a7bf  0000000000000000
	defb 050h,050h,050h,050h,050h,050h,070h,010h,050h,050h,050h,050h,050h,050h,030h,030h	; a7cf  PPPPPPp.PPPPPP00
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a7df  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a7ef  0000000000000000
	defb 030h,030h,030h,070h,070h,070h,070h,030h,030h,030h,030h,030h,030h,030h,030h,070h	; a7ff  000pppp00000000p
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a80f  0000000000000000
	defb 030h,030h,030h,070h,070h,070h,070h,030h,030h,030h,030h,030h,030h,030h,030h,078h	; a81f  000pppp00000000x
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a82f  0000000000000000
	defb 038h,030h,030h,030h,070h,030h,030h,030h,030h,030h,030h,030h,030h,030h,078h,078h	; a83f  8000p000000000xx
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,060h,061h,061h,060h	; a84f  000000000000`aa`
	defb 038h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,078h,038h	; a85f  80000000000000x8
	defb 030h,030h,030h,030h,070h,070h,070h,070h,030h,030h,030h,030h,060h,060h,060h,060h	; a86f  0000pppp0000````
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,038h	; a87f  0000000000000008
	defb 030h,030h,030h,030h,070h,070h,070h,070h,030h,030h,030h,030h,030h,030h,030h,030h	; a88f  0000pppp00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,038h	; a89f  0000000000000008
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a8af  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a8bf  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a8cf  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a8df  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a8ef  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a8ff  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a90f  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; a91f  0000000000000000

; ----------------------------------------------------------------------
; DATOS dibujos_de_las_bailarinas: Cinco de 112 por 48 puntos
;   0xa92f..0xb659  (3370 bytes)
DATA_dibujos_de_las_bailarinas:
	defb 030h,00eh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a92f  0...............
	defb 0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h	; a93f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f4h,000h,000h,000h	; a94f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f4h,000h,000h,000h,000h,000h	; a95f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h	; a96f  ................
	defb 000h,030h,000h,000h,000h,000h,0e8h,000h,000h,000h,000h,000h,000h,000h,000h,04eh	; a97f  .0.............N
	defb 000h,00eh,000h,000h,0e8h,003h,040h,000h,01ch,000h,003h,0c0h,000h,081h,000h,01fh	; a98f  ......@.........
	defb 0c0h,000h,0d0h,007h,0e0h,000h,07eh,000h,007h,0e0h,000h,08eh,080h,01fh,0e0h,000h	; a99f  ......~.........
	defb 0d0h,007h,020h,000h,072h,000h,007h,060h,001h,032h,080h,01fh,020h,000h,0d0h,004h	; a9af  .. .r..`.2.. ...
	defb 010h,000h,0c1h,000h,00ch,010h,002h,041h,040h,014h,010h,000h,0e0h,00dh,050h,001h	; a9bf  .......A@.....P.
	defb 0d5h,080h,00dh,050h,002h,055h,040h,00dh,050h,000h,0e0h,00ch,010h,001h,0c1h,080h	; a9cf  ...P.U@.P.......
	defb 00ch,010h,002h,041h,040h,00ch,010h,000h,0c0h,009h,0d0h,001h,09dh,080h,009h,0d0h	; a9df  ...A@...........
	defb 001h,09dh,080h,019h,0d0h,000h,0c0h,0e8h,093h,08eh,089h,038h,0e8h,093h,08eh,089h	; a9ef  ...........8....
	defb 038h,0e8h,093h,08eh,081h,0fah,037h,0dfh,0a3h,07dh,0fah,037h,0dfh,0a3h,07dh,0fah	; a9ff  8.....7..}.7..}.
	defb 037h,0dfh,081h,0fdh,0dfh,0dfh,0ddh,0fdh,0fdh,0dfh,0dfh,0ddh,0fdh,0fdh,0dfh,0dfh	; aa0f  7...............
	defb 001h,0f4h,00fh,0dfh,040h,0fdh,0f4h,00fh,0dfh,040h,0fdh,0f4h,00fh,0dfh,000h,0fch	; aa1f  ....@....@......
	defb 00fh,08fh,0c0h,0f8h,0fch,00fh,08fh,0c0h,0f8h,0fch,00fh,08fh,001h,0e8h,08bh,0deh	; aa2f  ................
	defb 088h,0bdh,0e8h,08bh,0deh,088h,0bdh,0e8h,08bh,0deh,001h,02fh,07ah,042h,0f7h,0a4h	; aa3f  .........../zB..
	defb 02fh,07ah,042h,0f7h,0a4h,02fh,07ah,042h,002h,067h,0f3h,026h,07fh,032h,067h,0f3h	; aa4f  /zB../zB.g.&.2g.
	defb 026h,07fh,032h,067h,0f3h,026h,002h,033h,0e6h,023h,03eh,062h,033h,0e6h,023h,03eh	; aa5f  &.2g.&.3.#>b3.#>
	defb 062h,033h,0e6h,023h,001h,08fh,078h,0c8h,0f7h,08ch,08fh,078h,0c8h,0f7h,08ch,08fh	; aa6f  b3.#..x....x....
	defb 078h,0c8h,000h,063h,0e3h,006h,03eh,030h,063h,0e3h,006h,03eh,030h,063h,0e3h,006h	; aa7f  x..c..>0c..>0c..
	defb 000h,013h,064h,001h,036h,040h,013h,064h,001h,036h,040h,013h,064h,001h,000h,01fh	; aa8f  ..d.6@.d.6@.d...
	defb 0fch,001h,0ffh,0c0h,01fh,0fch,001h,0ffh,0c0h,01fh,0fch,001h,000h,01fh,0fch,001h	; aa9f  ................
	defb 0ffh,0c0h,01fh,0fch,001h,0ffh,0c0h,01fh,0fch,001h,000h,01fh,0fch,001h,0ffh,0c0h	; aaaf  ................
	defb 01fh,0fch,001h,0ffh,0c0h,01fh,0fch,001h,000h,00dh,0a8h,000h,0dah,080h,00dh,0a8h	; aabf  ................
	defb 000h,0dah,080h,00dh,0a8h,000h,000h,00ah,0d8h,000h,0adh,080h,00ah,0d8h,000h,0adh	; aacf  ................
	defb 080h,00ah,0d8h,000h,000h,00fh,0a8h,000h,0fah,080h,00fh,0a8h,000h,0fah,080h,00fh	; aadf  ................
	defb 0a8h,000h,000h,00eh,0d8h,000h,0edh,080h,00eh,0d8h,000h,0edh,080h,00eh,0d8h,000h	; aaef  ................
	defb 000h,00dh,0a8h,000h,0dah,080h,00dh,0a8h,000h,0dah,080h,00dh,0a8h,000h,000h,00ah	; aaff  ................
	defb 0d8h,000h,0adh,080h,00ah,0d8h,000h,0adh,080h,00ah,0d8h,000h,000h,005h,0b0h,000h	; ab0f  ................
	defb 05bh,000h,005h,0b0h,000h,05bh,000h,005h,0b0h,000h,080h,006h,0d0h,000h,06dh,000h	; ab1f  [....[........m.
	defb 006h,0d0h,000h,06dh,000h,006h,0d0h,000h,080h,005h,0b0h,000h,05bh,000h,005h,0b0h	; ab2f  ...m........[...
	defb 000h,05bh,000h,005h,0b0h,000h,080h,006h,0d0h,000h,06dh,000h,006h,0d0h,000h,06dh	; ab3f  .[........m....m
	defb 000h,006h,0d0h,000h,0c0h,005h,0b0h,000h,05bh,000h,005h,0b0h,000h,05bh,000h,005h	; ab4f  ........[....[..
	defb 0b0h,000h,0ffh,0f6h,0d7h,0ffh,06dh,07fh,0f6h,0d7h,0ffh,06dh,07fh,0f6h,0d7h,0ffh	; ab5f  ......m....m....
	defb 0d1h,053h,0a1h,051h,03ah,011h,013h,0a5h,011h,03ah,011h,053h,0a1h,051h,0d1h,032h	; ab6f  .S.Q:....:.S.Q.2
	defb 0e1h,019h,02eh,015h,012h,0e1h,0ffh,02eh,059h,012h,0e3h,031h,0f9h,013h,0a3h,011h	; ab7f  ........Y..1....
	defb 03ah,031h,093h,0a3h,055h,0bah,011h,093h,0a1h,015h,0f1h,012h,0e1h,033h,02eh,011h	; ab8f  :1..U........3..
	defb 032h,0eeh,032h,0eeh,015h,012h,0e1h,091h,0f1h,017h,0f1h,090h,07fh,013h,007h,0f9h	; ab9f  2.2.............
	defb 055h,07fh,011h,097h,0f3h,013h,0f3h,03eh,03bh,038h,0e3h,0b9h,02eh,033h,033h,033h	; abaf  U......>;8...333
	defb 099h,03eh,039h,039h,0f1h,045h,011h,044h,010h,045h,001h,071h,096h,05ch,015h,044h	; abbf  .>99.E.D.E.q.\.D
	defb 001h,045h,030h,00eh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abcf  .E0.............
	defb 000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abdf  ................
	defb 0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f4h,000h	; abef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f4h,000h,000h,000h	; abff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h	; ac0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0e8h,000h,000h,000h,000h,000h,000h,000h	; ac1f  ................
	defb 000h,030h,000h,000h,000h,000h,0e8h,000h,000h,000h,000h,000h,000h,000h,000h,04eh	; ac2f  .0.............N
	defb 000h,00eh,000h,000h,0d0h,003h,040h,000h,01ch,000h,003h,0c0h,000h,081h,000h,01fh	; ac3f  ......@.........
	defb 0c0h,000h,0d0h,007h,0e0h,000h,07eh,000h,007h,0e0h,000h,08eh,080h,01fh,0e0h,000h	; ac4f  ......~.........
	defb 0d0h,007h,020h,000h,072h,000h,007h,060h,001h,032h,080h,01fh,020h,000h,0e0h,004h	; ac5f  .. .r..`.2.. ...
	defb 010h,000h,0c1h,000h,00ch,010h,002h,041h,040h,014h,010h,000h,0e0h,00dh,050h,001h	; ac6f  .......A@.....P.
	defb 0d5h,080h,00dh,050h,002h,055h,040h,00dh,050h,000h,0c0h,00ch,010h,001h,0c1h,080h	; ac7f  ...P.U@.P.......
	defb 00ch,010h,002h,041h,040h,00ch,010h,000h,0c0h,009h,0d0h,001h,09dh,080h,009h,0d0h	; ac8f  ...A@...........
	defb 001h,09dh,080h,019h,0d0h,000h,080h,0e8h,093h,08eh,089h,038h,0e8h,093h,08eh,089h	; ac9f  ...........8....
	defb 038h,0e8h,093h,08eh,081h,0fah,037h,0dfh,0a3h,07dh,0fah,037h,0dfh,0a3h,07dh,0fah	; acaf  8.....7..}.7..}.
	defb 037h,0dfh,001h,0fdh,0dfh,0dfh,0ddh,0fdh,0fdh,0dfh,0dfh,0ddh,0fdh,0fdh,0dfh,0dfh	; acbf  7...............
	defb 001h,0f4h,00fh,0dfh,040h,0fdh,0f4h,00fh,0dfh,040h,0fdh,0f4h,00fh,0dfh,000h,0f8h	; accf  ....@....@......
	defb 08fh,08fh,088h,0f8h,0f8h,08fh,08fh,088h,0f8h,0f8h,08fh,08fh,001h,0efh,07bh,0deh	; acdf  ..............{.
	defb 0f7h,0bdh,0efh,07bh,0deh,0f7h,0bdh,0efh,07bh,0deh,001h,02fh,0fah,042h,0ffh,0a4h	; acef  ...{....{../.B..
	defb 02fh,0fah,042h,0ffh,0a4h,02fh,0fah,042h,002h,067h,0f3h,026h,07fh,032h,067h,0f3h	; acff  /.B../.B.g.&.2g.
	defb 026h,07fh,032h,067h,0f3h,026h,002h,033h,0e6h,023h,03eh,062h,033h,0e6h,023h,03eh	; ad0f  &.2g.&.3.#>b3.#>
	defb 062h,033h,0e6h,023h,001h,08fh,078h,0c8h,0f7h,08ch,08fh,078h,0c8h,0f7h,08ch,08fh	; ad1f  b3.#..x....x....
	defb 078h,0c8h,000h,063h,0e3h,006h,03eh,030h,063h,0e3h,006h,03eh,030h,063h,0e3h,006h	; ad2f  x..c..>0c..>0c..
	defb 000h,013h,074h,001h,037h,040h,013h,074h,001h,037h,040h,013h,074h,001h,000h,01fh	; ad3f  ..t.7@.t.7@.t...
	defb 0dch,001h,0fdh,0c0h,01fh,0dch,001h,0fdh,0c0h,01fh,0dch,001h,000h,01fh,0ach,001h	; ad4f  ................
	defb 0fah,0c0h,01fh,0ach,001h,0fah,0c0h,01fh,0ach,001h,000h,01fh,0d8h,001h,0fdh,080h	; ad5f  ................
	defb 01fh,0d8h,001h,0fdh,080h,01fh,0d8h,001h,000h,00dh,0a8h,000h,0dah,080h,00dh,0a8h	; ad6f  ................
	defb 000h,0dah,080h,00dh,0a8h,000h,000h,00ah,0d8h,000h,0adh,080h,00ah,0d8h,000h,0adh	; ad7f  ................
	defb 080h,00ah,0d8h,000h,000h,00fh,0a8h,000h,0fah,080h,00fh,0a8h,000h,0fah,080h,00fh	; ad8f  ................
	defb 0a8h,000h,000h,00eh,0d0h,000h,0edh,000h,00eh,0d0h,000h,0edh,000h,00eh,0d0h,000h	; ad9f  ................
	defb 000h,00dh,0b0h,000h,0dbh,000h,00dh,0b0h,000h,0dbh,000h,00dh,0b0h,000h,000h,00ah	; adaf  ................
	defb 0d0h,000h,0adh,000h,00ah,0d0h,000h,0adh,000h,00ah,0d0h,000h,080h,006h,0e0h,000h	; adbf  ................
	defb 06eh,000h,006h,0e0h,000h,06eh,000h,006h,0e0h,000h,080h,005h,0e0h,000h,05eh,000h	; adcf  n....n........^.
	defb 005h,0e0h,000h,05eh,000h,005h,0e0h,000h,080h,006h,0e0h,000h,06eh,000h,006h,0e0h	; addf  ...^........n...
	defb 000h,06eh,000h,006h,0e0h,000h,0c0h,005h,0c0h,000h,05ch,000h,005h,0c0h,000h,05ch	; adef  .n........\....\
	defb 000h,005h,0c0h,000h,0ffh,0f6h,0bfh,0ffh,06bh,0ffh,0f6h,0bfh,0ffh,06bh,0ffh,0f6h	; adff  ........k....k..
	defb 0bfh,0ffh,0d1h,053h,091h,051h,039h,011h,013h,095h,011h,039h,011h,053h,091h,051h	; ae0f  ...S.Q9....9.S.Q
	defb 0d1h,032h,099h,019h,029h,015h,012h,091h,0ffh,029h,059h,012h,093h,031h,0f9h,013h	; ae1f  .2..)....)Y..1..
	defb 093h,011h,03bh,031h,093h,0b3h,055h,0bbh,011h,093h,0b1h,015h,0f1h,012h,091h,033h	; ae2f  ..;1..U........3
	defb 029h,011h,032h,09eh,032h,0e9h,015h,012h,099h,091h,0f1h,017h,0b1h,090h,079h,013h	; ae3f  ).2.2.........y.
	defb 007h,0b9h,055h,07bh,011h,097h,093h,013h,0f3h,03eh,013h,038h,0e3h,039h,02eh,013h	; ae4f  ..U{.....>.8.9..
	defb 033h,031h,099h,03eh,031h,039h,0f1h,045h,011h,044h,011h,045h,001h,011h,096h,05dh	; ae5f  31.>19.E.D.E...]
	defb 015h,044h,011h,045h,030h,00eh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae6f  .D.E0...........
	defb 000h,000h,000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae7f  ................
	defb 000h,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae8f  ................
	defb 0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f4h,000h	; ae9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h	; aeaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e8h,000h,000h,000h,000h,000h	; aebf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0e8h,000h,000h,000h,000h,000h,000h,000h	; aecf  ................
	defb 000h,030h,000h,000h,000h,000h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,04eh	; aedf  .0.............N
	defb 000h,00eh,000h,000h,0d0h,003h,040h,000h,01ch,000h,003h,0c0h,000h,081h,000h,01fh	; aeef  ......@.........
	defb 0c0h,000h,0d0h,007h,0e0h,000h,07eh,000h,007h,0e0h,000h,08eh,080h,01fh,0e0h,000h	; aeff  ......~.........
	defb 0e0h,007h,020h,000h,072h,000h,007h,060h,001h,032h,080h,01fh,020h,000h,0e0h,004h	; af0f  .. .r..`.2.. ...
	defb 010h,000h,0c1h,000h,00ch,010h,002h,041h,040h,014h,010h,000h,0c0h,00dh,050h,001h	; af1f  .......A@.....P.
	defb 0d5h,080h,00dh,050h,002h,055h,040h,00dh,050h,000h,0c0h,00ch,010h,001h,0c1h,080h	; af2f  ...P.U@.P.......
	defb 00ch,010h,002h,041h,040h,00ch,010h,000h,080h,009h,0d0h,001h,09dh,080h,009h,0d0h	; af3f  ...A@...........
	defb 001h,09dh,080h,019h,0d0h,000h,080h,0e8h,092h,00eh,089h,020h,0e8h,092h,00eh,089h	; af4f  ........... ....
	defb 020h,0e8h,092h,00eh,001h,0feh,036h,09fh,0e3h,069h,0feh,036h,09fh,0e3h,069h,0feh	; af5f   .....6..i.6..i.
	defb 036h,09fh,001h,0fdh,0d6h,0dfh,0ddh,06dh,0fdh,0d6h,0dfh,0ddh,06dh,0fdh,0d6h,0dfh	; af6f  6......m....m...
	defb 001h,0f4h,00eh,0dfh,040h,0edh,0f4h,00eh,0dfh,040h,0edh,0f4h,00eh,0dfh,000h,0f8h	; af7f  ....@....@......
	defb 08eh,08fh,088h,0e8h,0f8h,08eh,08fh,088h,0e8h,0f8h,08eh,08fh,001h,0efh,07bh,0deh	; af8f  ..............{.
	defb 0f7h,0bdh,0efh,07bh,0deh,0f7h,0bdh,0efh,07bh,0deh,001h,027h,0f6h,042h,07fh,064h	; af9f  ...{....{..'.B.d
	defb 027h,0f6h,042h,07fh,064h,027h,0f6h,042h,002h,063h,0ebh,026h,03eh,0b2h,063h,0ebh	; afaf  '.B.d'.B.c.&>.c.
	defb 026h,03eh,0b2h,063h,0ebh,026h,002h,037h,0f6h,023h,07fh,062h,037h,0f6h,023h,07fh	; afbf  &>.c.&.7.#.b7.#.
	defb 062h,037h,0f6h,023h,001h,08fh,06ch,0c8h,0f6h,0cch,08fh,06ch,0c8h,0f6h,0cch,08fh	; afcf  b7.#..l....l....
	defb 06ch,0c8h,000h,063h,0d7h,006h,03dh,070h,063h,0d7h,006h,03dh,070h,063h,0d7h,006h	; afdf  l..c..=pc..=pc..
	defb 000h,013h,06ch,001h,036h,0c0h,013h,06ch,001h,036h,0c0h,013h,06ch,001h,000h,01fh	; afef  ..l.6..l.6..l...
	defb 0d4h,001h,0fdh,040h,01fh,0d4h,001h,0fdh,040h,01fh,0d4h,001h,000h,01fh,0a8h,001h	; afff  ...@....@.......
	defb 0fah,080h,01fh,0a8h,001h,0fah,080h,01fh,0a8h,001h,000h,01eh,0d8h,001h,0fdh,080h	; b00f  ................
	defb 01fh,0d8h,001h,0fdh,080h,01fh,0d8h,001h,000h,01dh,0e0h,000h,0deh,000h,00dh,0e0h	; b01f  ................
	defb 000h,0deh,000h,00dh,0e0h,000h,000h,00ah,080h,000h,0a8h,000h,00ah,080h,000h,0a8h	; b02f  ................
	defb 000h,00ah,080h,000h,000h,00fh,080h,000h,0f8h,000h,00fh,080h,000h,0f8h,000h,00fh	; b03f  ................
	defb 080h,000h,000h,00eh,080h,000h,0e8h,000h,00eh,080h,000h,0e8h,000h,00eh,080h,000h	; b04f  ................
	defb 000h,00dh,080h,000h,0d8h,000h,00dh,080h,000h,0d8h,000h,00dh,080h,000h,080h,00ah	; b05f  ................
	defb 080h,000h,0a8h,000h,00ah,080h,000h,0a8h,000h,00ah,080h,000h,080h,005h,080h,000h	; b06f  ................
	defb 058h,000h,005h,080h,000h,058h,000h,005h,080h,000h,080h,006h,080h,000h,068h,000h	; b07f  X....X........h.
	defb 006h,080h,000h,068h,000h,006h,080h,000h,0c0h,005h,080h,000h,058h,000h,005h,080h	; b08f  ...h........X...
	defb 000h,058h,000h,005h,080h,000h,0ffh,0f6h,0bfh,0ffh,06bh,0ffh,0f6h,0bfh,0ffh,06bh	; b09f  .X........k....k
	defb 0ffh,0f6h,0bfh,0ffh,0d1h,053h,091h,051h,039h,011h,013h,095h,011h,039h,011h,053h	; b0af  .....S.Q9....9.S
	defb 091h,051h,0d1h,032h,099h,019h,029h,015h,012h,091h,0ffh,029h,059h,012h,093h,031h	; b0bf  .Q.2..)....)Y..1
	defb 0f9h,013h,093h,011h,03bh,031h,093h,0b3h,055h,0bbh,011h,093h,0b1h,015h,0f1h,012h	; b0cf  ....;1..U.......
	defb 091h,033h,029h,011h,032h,09eh,032h,0e9h,015h,012h,099h,091h,0f1h,017h,0b1h,090h	; b0df  .3).2.2.........
	defb 079h,013h,007h,0b9h,055h,07bh,011h,097h,093h,013h,0f3h,03eh,013h,038h,0e3h,039h	; b0ef  y...U{.....>.8.9
	defb 02eh,013h,033h,031h,099h,03eh,031h,039h,0f1h,045h,011h,044h,011h,045h,001h,011h	; b0ff  ..31.>19.E.D.E..
	defb 096h,05dh,015h,044h,011h,045h,030h,00eh,0feh,000h,000h,000h,000h,000h,000h,000h	; b10f  .].D.E0.........
	defb 000h,000h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b11f  ................
	defb 000h,000h,000h,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b12f  ................
	defb 000h,000h,0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b13f  ................
	defb 0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h	; b14f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e8h,000h,000h,000h	; b15f  ................
	defb 000h,000h,000h,000h,000h,030h,000h,000h,000h,000h,0e8h,000h,000h,000h,000h,000h	; b16f  .....0..........
	defb 000h,000h,000h,04eh,000h,00eh,000h,000h,0d0h,003h,040h,000h,01ch,000h,003h,0c0h	; b17f  ...N......@.....
	defb 000h,081h,000h,01fh,0c0h,000h,0d0h,007h,0e0h,000h,07eh,000h,007h,0e0h,000h,08eh	; b18f  ..........~.....
	defb 080h,01fh,0e0h,000h,0d0h,007h,020h,000h,072h,000h,007h,060h,001h,032h,080h,01fh	; b19f  ...... .r..`.2..
	defb 020h,000h,0e0h,004h,010h,000h,0c1h,000h,00ch,010h,002h,041h,040h,014h,010h,000h	; b1af   ..........A@...
	defb 0e0h,00dh,050h,001h,0d5h,080h,00dh,050h,002h,055h,040h,00dh,050h,000h,0c0h,00ch	; b1bf  ..P....P.U@.P...
	defb 010h,001h,0c1h,080h,00ch,010h,002h,041h,040h,00ch,010h,000h,0c0h,009h,0d0h,001h	; b1cf  .......A@.......
	defb 09dh,080h,009h,0d0h,001h,09dh,080h,019h,0d0h,000h,080h,0e8h,093h,08eh,089h,038h	; b1df  ...............8
	defb 0e8h,093h,08eh,089h,038h,0e8h,093h,08eh,081h,0fah,037h,0dfh,0a3h,07dh,0fah,037h	; b1ef  ....8.....7..}.7
	defb 0dfh,0a3h,07dh,0fah,037h,0dfh,001h,0fdh,0dfh,0dfh,0ddh,0fdh,0fdh,0dfh,0dfh,0ddh	; b1ff  ..}.7...........
	defb 0fdh,0fdh,0dfh,0dfh,001h,0f4h,00fh,0dfh,040h,0fdh,0f4h,00fh,0dfh,040h,0fdh,0f4h	; b20f  ........@....@..
	defb 00fh,0dfh,000h,0f8h,08fh,08fh,088h,0f8h,0f8h,08fh,08fh,088h,0f8h,0f8h,08fh,08fh	; b21f  ................
	defb 001h,0efh,07bh,0deh,0f7h,0bdh,0efh,07bh,0deh,0f7h,0bdh,0efh,07bh,0deh,001h,02fh	; b22f  ..{....{....{../
	defb 0fah,042h,0ffh,0a4h,02fh,0fah,042h,0ffh,0a4h,02fh,0fah,042h,002h,067h,0f3h,026h	; b23f  .B../.B../.B.g.&
	defb 07fh,032h,067h,0f3h,026h,07fh,032h,067h,0f3h,026h,002h,033h,0e6h,023h,03eh,062h	; b24f  .2g.&.2g.&.3.#>b
	defb 033h,0e6h,023h,03eh,062h,033h,0e6h,023h,001h,08fh,078h,0c8h,0f7h,08ch,08fh,078h	; b25f  3.#>b3.#..x....x
	defb 0c8h,0f7h,08ch,08fh,078h,0c8h,000h,063h,0e3h,006h,03eh,030h,063h,0e3h,006h,03eh	; b26f  ....x..c..>0c..>
	defb 030h,063h,0e3h,006h,000h,017h,064h,001h,076h,040h,017h,064h,001h,076h,040h,017h	; b27f  0c....d.v@.d.v@.
	defb 064h,001h,000h,01dh,0fch,001h,0dfh,0c0h,01dh,0fch,001h,0dfh,0c0h,01dh,0fch,001h	; b28f  d...............
	defb 000h,01ah,0fch,001h,0afh,0c0h,01ah,0fch,001h,0afh,0c0h,01ah,0fch,001h,000h,00dh	; b29f  ................
	defb 0fch,000h,0dfh,0c0h,00dh,0fch,000h,0dfh,0c0h,00dh,0fch,001h,000h,00ah,0d8h,000h	; b2af  ................
	defb 0adh,080h,00ah,0d8h,000h,0adh,080h,00ah,0d8h,000h,000h,00dh,0a8h,000h,0dah,080h	; b2bf  ................
	defb 00dh,0a8h,000h,0dah,080h,00dh,0a8h,000h,000h,00ah,0d8h,000h,0adh,080h,00ah,0d8h	; b2cf  ................
	defb 000h,0adh,080h,00ah,0d8h,000h,000h,005h,0a8h,000h,05ah,080h,005h,0a8h,000h,05ah	; b2df  ..........Z....Z
	defb 080h,005h,0a8h,000h,000h,006h,0d8h,000h,06dh,080h,006h,0d8h,000h,06dh,080h,006h	; b2ef  ........m....m..
	defb 0d8h,000h,000h,005h,0a8h,000h,05ah,080h,005h,0a8h,000h,05ah,080h,005h,0a8h,000h	; b2ff  ......Z....Z....
	defb 080h,003h,0b0h,000h,03bh,000h,003h,0b0h,000h,03bh,000h,003h,0b0h,000h,080h,003h	; b30f  ....;....;......
	defb 0d0h,000h,03dh,000h,003h,0d0h,000h,03dh,000h,003h,0d0h,000h,080h,003h,0b0h,000h	; b31f  ..=....=........
	defb 03bh,000h,003h,0b0h,000h,03bh,000h,003h,0b0h,000h,0c0h,001h,0d0h,000h,01dh,000h	; b32f  ;....;..........
	defb 001h,0d0h,000h,01dh,000h,001h,0d0h,000h,0ffh,0feh,0bfh,0ffh,0ebh,0ffh,0feh,0bfh	; b33f  ................
	defb 0ffh,0ebh,0ffh,0feh,0bfh,0ffh,0d1h,054h,0e1h,051h,00eh,011h,010h,0e5h,011h,00eh	; b34f  .......T.Q......
	defb 011h,054h,0e1h,051h,0d1h,030h,0a9h,019h,08ah,015h,018h,0a1h,0ffh,02ah,059h,010h	; b35f  .T.Q.0.......*Y.
	defb 0a3h,031h,0f9h,010h,0e3h,011h,00eh,031h,090h,0e3h,055h,08eh,011h,098h,0e1h,015h	; b36f  .1.....1..U.....
	defb 0f1h,018h,0a1h,033h,08ah,011h,034h,0aeh,032h,0eah,015h,010h,0a9h,091h,0f1h,012h	; b37f  ...3..4.2.......
	defb 0f1h,091h,00fh,013h,018h,0f9h,055h,07fh,011h,090h,0f3h,013h,0f3h,039h,03bh,039h	; b38f  ......U......9;9
	defb 033h,0b9h,031h,033h,033h,033h,099h,03dh,039h,039h,0f1h,045h,001h,045h,010h,045h	; b39f  3.1333.=99.E.E.E
	defb 011h,011h,096h,05ch,015h,045h,001h,045h,030h,00eh,0feh,000h,000h,000h,000h,000h	; b3af  ...\.E.E0.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h	; b3bf  ................
	defb 000h,000h,000h,000h,000h,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3cf  ................
	defb 000h,000h,000h,000h,0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3df  ................
	defb 000h,000h,0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ef  ................
	defb 0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e8h,000h	; b3ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e8h,000h,000h,000h	; b40f  ................
	defb 000h,000h,000h,000h,000h,030h,000h,000h,000h,000h,0d0h,000h,000h,000h,000h,000h	; b41f  .....0..........
	defb 000h,000h,000h,04eh,000h,00eh,000h,000h,0d0h,003h,040h,000h,01ch,000h,003h,0c0h	; b42f  ...N......@.....
	defb 000h,081h,000h,01fh,0c0h,000h,0d0h,007h,0e0h,000h,07eh,000h,007h,0e0h,000h,08eh	; b43f  ..........~.....
	defb 080h,01fh,0e0h,000h,0e0h,007h,020h,000h,072h,000h,007h,060h,001h,032h,080h,01fh	; b44f  ...... .r..`.2..
	defb 020h,000h,0e0h,004h,010h,000h,0c1h,000h,00ch,010h,002h,041h,040h,014h,010h,000h	; b45f   ..........A@...
	defb 0c0h,00dh,050h,001h,0d5h,080h,00dh,050h,002h,055h,040h,00dh,050h,000h,0c0h,00ch	; b46f  ..P....P.U@.P...
	defb 010h,001h,0c1h,080h,00ch,010h,002h,041h,040h,00ch,010h,000h,080h,009h,0d0h,001h	; b47f  .......A@.......
	defb 09dh,080h,009h,0d0h,001h,09dh,080h,019h,0d0h,000h,080h,02ch,08bh,082h,0c8h,0b8h	; b48f  ...........,....
	defb 02ch,08bh,082h,0c8h,0b8h,02ch,08bh,08eh,000h,0b6h,02fh,0cbh,062h,0fch,0b6h,02fh	; b49f  ,....,..../.b../
	defb 0cbh,062h,0fch,0b6h,02fh,0dfh,001h,0b5h,0cfh,0dbh,05ch,0fdh,0b5h,0cfh,0dbh,05ch	; b4af  .b../.....\....\
	defb 0fdh,0b5h,0cfh,0dfh,001h,0b8h,007h,0dbh,080h,07dh,0b8h,007h,0dbh,080h,07dh,0b8h	; b4bf  .........}....}.
	defb 007h,0dfh,000h,0b8h,08fh,08bh,088h,0f8h,0b8h,08fh,08bh,088h,0f8h,0b8h,08fh,08fh	; b4cf  ................
	defb 001h,0efh,07bh,0deh,0f7h,0bdh,0efh,07bh,0deh,0f7h,0bdh,0efh,07bh,0deh,001h,037h	; b4df  ..{....{....{..7
	defb 0f2h,043h,07fh,024h,037h,0f2h,043h,07fh,024h,037h,0f2h,042h,002h,06bh,0e3h,026h	; b4ef  .C.$7.C.$7.B.k.&
	defb 0beh,032h,06bh,0e3h,026h,0beh,032h,06bh,0e3h,026h,002h,037h,0f6h,023h,07fh,062h	; b4ff  .2k.&.2k.&.7.#.b
	defb 037h,0f6h,023h,07fh,062h,037h,0f6h,023h,001h,09bh,078h,0c9h,0b7h,08ch,09bh,078h	; b50f  7.#.b7.#..x....x
	defb 0c9h,0b7h,08ch,09bh,078h,0c8h,000h,075h,0e3h,007h,05eh,030h,075h,0e3h,007h,05eh	; b51f  ....x..u..^0u..^
	defb 030h,075h,0e3h,006h,000h,01bh,064h,001h,0b6h,040h,01bh,064h,001h,0b6h,040h,01bh	; b52f  0u....d..@.d..@.
	defb 064h,001h,000h,015h,0fch,001h,05fh,0c0h,015h,0fch,001h,05fh,0c0h,015h,0fch,001h	; b53f  d....._...._....
	defb 000h,00ah,0fch,000h,0afh,0c0h,00ah,0fch,000h,0afh,0c0h,00ah,0fch,001h,000h,00dh	; b54f  ................
	defb 0fch,000h,0dfh,0c0h,00dh,0fch,000h,0dfh,0c0h,00dh,0bch,001h,000h,003h,0d8h,000h	; b55f  ................
	defb 03dh,080h,003h,0d8h,000h,03dh,080h,003h,0dch,000h,000h,000h,0a8h,000h,00ah,080h	; b56f  =....=..........
	defb 000h,0a8h,000h,00ah,080h,000h,0a8h,000h,000h,000h,0d8h,000h,00dh,080h,000h,0d8h	; b57f  ................
	defb 000h,00dh,080h,000h,0d8h,000h,000h,000h,0a8h,000h,00ah,080h,000h,0a8h,000h,00ah	; b58f  ................
	defb 080h,000h,0a8h,000h,000h,000h,0d8h,000h,00dh,080h,000h,0d8h,000h,00dh,080h,000h	; b59f  ................
	defb 0d8h,000h,080h,000h,0a8h,000h,00ah,080h,000h,0a8h,000h,00ah,080h,000h,0a8h,000h	; b5af  ................
	defb 080h,000h,0d0h,000h,00dh,000h,000h,0d0h,000h,00dh,000h,000h,0d0h,000h,080h,000h	; b5bf  ................
	defb 0b0h,000h,00bh,000h,000h,0b0h,000h,00bh,000h,000h,0b0h,000h,0c0h,000h,0d0h,000h	; b5cf  ................
	defb 00dh,000h,000h,0d0h,000h,00dh,000h,000h,0d0h,000h,0ffh,0feh,0bfh,0ffh,0ebh,0ffh	; b5df  ................
	defb 0feh,0bfh,0ffh,0ebh,0ffh,0feh,0bfh,0ffh,0d1h,054h,0e1h,051h,00eh,011h,010h,0e5h	; b5ef  .........T.Q....
	defb 011h,00eh,011h,054h,0e1h,051h,0d1h,030h,0a9h,019h,08ah,015h,018h,0a1h,0ffh,02ah	; b5ff  ...T.Q.0.......*
	defb 059h,010h,0a3h,031h,0f9h,010h,0e3h,011h,00eh,031h,090h,0e3h,055h,08eh,011h,098h	; b60f  Y..1.....1..U...
	defb 0e1h,015h,0f1h,018h,0a1h,033h,08ah,011h,034h,0aeh,032h,0eah,015h,010h,0a9h,091h	; b61f  .....3..4.2.....
	defb 0f1h,012h,0f1h,091h,00fh,013h,018h,0f9h,055h,07fh,011h,090h,0f3h,013h,0f3h,039h	; b62f  ........U......9
	defb 03bh,039h,033h,0b9h,031h,033h,033h,033h,099h,03dh,039h,039h,0f1h,045h,001h,045h	; b63f  ;93.1333.=99.E.E
	defb 010h,045h,011h,011h,096h,05ch,015h,045h,001h,045h	; b64f  .E...\.E.E

; ----------------------------------------------------------------------
; DATOS dibujos_del_pianista: Tres de 24 por 40 puntos
;   0xb659..0xb7c7  (366 bytes)
DATA_dibujos_del_pianista:
	defb 028h,003h,020h,000h,003h,010h,000h,003h,0a0h,000h,003h,051h,0c0h,003h,046h,021h	; b659  (. ........Q..F!
	defb 0feh,00fh,010h,001h,00fh,010h,03fh,00eh,030h,0ffh,006h,008h,081h,003h,010h,07fh	; b669  ......?.0.......
	defb 004h,010h,089h,008h,0e3h,097h,0d0h,03ch,0afh,013h,0c1h,0c1h,024h,0a2h,00fh,024h	; b679  .......<....$..$
	defb 06eh,0f1h,024h,079h,017h,022h,0c1h,02fh,021h,087h,0c1h,020h,078h,00fh,0a0h,043h	; b689  n.$y."./!.. x..C
	defb 081h,018h,0f0h,0bfh,01fh,0ceh,0ffh,0dfh,0f2h,0ffh,0dfh,0fch,0ffh,0e7h,0fch,0ffh	; b699  ................
	defb 078h,0feh,0ffh,08fh,03eh,07fh,0ffh,0beh,0bfh,038h,01eh,0bfh,028h,01eh,0bfh,028h	; b6a9  x...>....8..(..(
	defb 01fh,03fh,028h,01dh,03fh,028h,01dh,0bfh,06ch,01dh,0ffh,086h,01ch,03fh,02bh,0ceh	; b6b9  .?(.?(..l....?+.
	defb 07fh,077h,01fh,0bfh,097h,01fh,0ffh,00ah,001h,0bfh,028h,003h,020h,000h,003h,010h	; b6c9  .w........(. ...
	defb 000h,003h,0a0h,000h,003h,050h,000h,003h,043h,0c1h,0feh,006h,020h,001h,00fh,010h	; b6d9  .....P..C... ...
	defb 03fh,00fh,010h,0ffh,00eh,030h,081h,006h,008h,08fh,003h,010h,081h,004h,010h,077h	; b6e9  ?....0.........w
	defb 0c9h,077h,08fh,013h,0e8h,091h,014h,0a1h,0afh,024h,06eh,041h,024h,07bh,0f7h,022h	; b6f9  .w.......$nA${."
	defb 0cdh,01fh,021h,081h,021h,020h,063h,0cfh,0a0h,05ch,081h,018h,0f0h,0bfh,01fh,0ceh	; b709  ..!.! c..\......
	defb 0ffh,0dfh,0f2h,0ffh,0dfh,0fch,0ffh,0e7h,0fch,0ffh,078h,0feh,0ffh,08fh,03eh,07fh	; b719  ..........x...>.
	defb 0ffh,0beh,0bfh,038h,01eh,0bfh,028h,01eh,0bfh,028h,01fh,03fh,028h,01dh,03fh,028h	; b729  ...8..(..(.?(.?(
	defb 01dh,0bfh,06ch,01dh,0ffh,086h,01ch,03fh,02bh,0ceh,07fh,077h,01fh,0bfh,097h,01fh	; b739  ..l....?+..w....
	defb 0ffh,00ah,001h,0bfh,028h,003h,020h,000h,003h,010h,000h,003h,0a0h,000h,003h,050h	; b749  ....(. ........P
	defb 0e0h,003h,043h,011h,0feh,007h,0c8h,001h,007h,0e8h,03fh,007h,0a8h,0ffh,007h,088h	; b759  ..C.......?.....
	defb 0e1h,003h,013h,01fh,002h,09ch,091h,004h,070h,0efh,0c9h,023h,00fh,013h,0fch,081h	; b769  ........p..#....
	defb 014h,0a1h,0cfh,024h,06eh,021h,024h,072h,047h,022h,0c3h,08fh,021h,08ch,001h,020h	; b779  ...$n!$rG"..!.. 
	defb 070h,08fh,0a0h,043h,081h,018h,0f0h,0bfh,01fh,0ceh,0ffh,0dfh,0f2h,0ffh,0dfh,0fch	; b789  p..C............
	defb 0ffh,0e7h,0fch,0ffh,078h,0feh,0ffh,08fh,03eh,07fh,0ffh,0beh,0bfh,038h,03eh,0bfh	; b799  ....x...>....8>.
	defb 028h,01eh,0bfh,028h,01fh,03fh,028h,01dh,03fh,028h,01dh,0bfh,06ch,01eh,0ffh,086h	; b7a9  (..(.?(.?(..l...
	defb 01eh,03fh,02bh,0cfh,0ffh,077h,01fh,0bfh,097h,018h,0ffh,00ah,001h,0bfh	; b7b9  .?+..w........

; ----------------------------------------------------------------------
; DATOS dibujos_del_camarero: Tres de 24 por 48 puntos
;   0xb7c7..0xb97d  (438 bytes)
DATA_dibujos_del_camarero:
	defb 030h,003h,009h,009h,02bh,090h,090h,0abh,060h,060h,02bh,060h,003h,02bh,060h,037h	; b7c7  0...+...``+`.+`7
	defb 0abh,090h,09fh,0abh,009h,00fh,08bh,0feh,017h,0ebh,003h,011h,08bh,003h,089h,0abh	; b7d7  ................
	defb 003h,068h,08bh,003h,067h,04bh,003h,060h,04bh,003h,086h,06bh,003h,01fh,023h,013h	; b7e7  .h..gK.`K..k..#.
	defb 07fh,033h,06bh,0feh,033h,08fh,0fch,038h,0cfh,0f0h,038h,037h,008h,070h,000h,0c8h	; b7f7  .3k.3..8..87.p..
	defb 022h,003h,0c8h,045h,003h,0c8h,04ah,007h,0d7h,0efh,0fbh,0d5h,06fh,003h,0d0h,067h	; b807  "..E..J.....o..g
	defb 0abh,0c6h,0c3h,057h,0e5h,0c0h,0ffh,0edh,0c0h,0ffh,0e8h,0d0h,0ffh,0e8h,0c9h,0ffh	; b817  ...W............
	defb 0ech,086h,0ffh,0eeh,089h,0ffh,0efh,090h,0ffh,0efh,0a0h,0ffh,0e7h,0a0h,0ffh,0f7h	; b827  ................
	defb 0a0h,0ffh,0f7h,090h,0ffh,0f7h,089h,0ffh,0f1h,0bfh,0ffh,0f6h,000h,0ffh,0e7h,000h	; b837  ................
	defb 0ffh,0c7h,000h,0ffh,087h,040h,0ffh,0c6h,0e4h,0ffh,01fh,040h,0feh,03fh,000h,0fch	; b847  .....@.....@.?..
	defb 000h,000h,030h,003h,009h,009h,02bh,090h,090h,0abh,060h,060h,02bh,060h,003h,02bh	; b857  ..0...+...``+`.+
	defb 060h,037h,0abh,090h,09fh,0abh,009h,00fh,08bh,0feh,017h,0ebh,003h,011h,08bh,003h	; b867  `7..............
	defb 009h,0abh,002h,068h,08bh,000h,0d7h,04bh,001h,070h,04bh,001h,026h,06bh,001h,06fh	; b877  ...h...K.pK.&k.o
	defb 023h,001h,0cfh,033h,000h,0deh,033h,002h,0fch,038h,002h,0fch,038h,002h,078h,070h	; b887  #..3..3..8..8.xp
	defb 003h,068h,022h,003h,008h,045h,003h,0c8h,04ah,007h,0d7h,0efh,0fbh,0d5h,06fh,003h	; b897  .h"..E..J.....o.
	defb 0d0h,067h,0abh,0c6h,0c3h,057h,0e5h,0c0h,0ffh,0edh,0c0h,0ffh,0e8h,0d0h,0ffh,0e8h	; b8a7  .g...W..........
	defb 0c9h,0ffh,0ech,086h,0ffh,0eeh,089h,0ffh,0efh,090h,0ffh,0efh,0a0h,0ffh,0e7h,0a0h	; b8b7  ................
	defb 0ffh,0f7h,0a0h,0ffh,0f7h,090h,0ffh,0f7h,089h,0ffh,0f1h,0bfh,0ffh,0f6h,000h,0ffh	; b8c7  ................
	defb 0e7h,000h,0ffh,0c7h,000h,0ffh,087h,040h,0ffh,0c6h,0e4h,0ffh,01fh,040h,0feh,03fh	; b8d7  .......@.....@.?
	defb 000h,0fch,000h,000h,030h,003h,009h,009h,02bh,090h,090h,0abh,060h,060h,02bh,060h	; b8e7  ....0...+...``+`
	defb 060h,06bh,060h,060h,00bh,090h,090h,0abh,009h,000h,020h,0feh,007h,02eh,003h,009h	; b8f7  `k``...... .....
	defb 03eh,003h,08ah,0afh,003h,05fh,0c7h,003h,01dh,0ceh,003h,038h,04fh,003h,0bch,0bdh	; b907  >...._.....8O...
	defb 003h,03fh,08ch,003h,0bfh,0c9h,003h,08fh,0cbh,003h,08bh,098h,003h,090h,038h,003h	; b917  .?............8.
	defb 0a1h,030h,003h,090h,0f2h,003h,098h,075h,003h,09ch,082h,007h,0afh,0dfh,0fbh,0aah	; b927  .0.....u........
	defb 0dfh,003h,0a0h,0d7h,0abh,08dh,083h,057h,0cbh,0a0h,0ffh,0dbh,0a0h,0ffh,0d1h,090h	; b937  .......W........
	defb 0ffh,0d1h,089h,0ffh,0d9h,006h,0ffh,0ddh,009h,0ffh,0dfh,010h,0ffh,0cfh,020h,0ffh	; b947  .............. .
	defb 0efh,0a0h,0ffh,0efh,0a0h,0ffh,0e7h,090h,0ffh,0f7h,089h,0ffh,0f1h,0bfh,0ffh,0f6h	; b957  ................
	defb 000h,0ffh,0e7h,000h,0ffh,0c7h,000h,0ffh,087h,040h,0ffh,0c6h,0e4h,0ffh,01fh,040h	; b967  .........@.....@
	defb 0feh,03fh,000h,0fch,000h,000h	; b977

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_jarra: Dos de 8 por 7 puntos
;   0xb97d..0xb98f  (18 bytes)
DATA_dibujos_de_la_jarra:
	defb 007h,001h,018h,024h,03ch,024h,03ch,018h,000h,007h,001h,018h,024h,03ch,024h,024h	; b97d  ...$<$<.....$<$$
	defb 018h,000h	; b98d

; ----------------------------------------------------------------------
; DATOS restos_de_otra_version: Codigo del juego, de 0xB4BF a 0xBB2F, tal como
;   era en una version anterior; un byte de cada 128 esta estropeado
;   0xb98f..0xc000  (1649 bytes)
DATA_restos_de_otra_version:
	defb 023h,07eh,0ddh,046h,002h,080h,0ddh,077h,002h,03eh,025h,0ddh,077h,000h,0c9h,0ddh	; b98f  #~.F...w.>%.w...
	defb 021h,03dh,0a8h,0ddh,07eh,000h,0a7h,028h,012h,0ddh,07eh,0ffh,0feh,009h,020h,00bh	; b99f  !=..~..(..~... .
	defb 03ah,005h,0a8h,0a7h,0cah,06eh,0b5h,0ddh,036h,005h,00ah,0ddh,021h,046h,0a8h,0ddh	; b9af  :....n..6...!F..
	defb 07eh,000h,0a7h,028h,011h,0ddh,07eh,005h,0feh,009h,020h,00ah,03ah,007h,0a8h,0a7h	; b9bf  ~..(..~... .:...
	defb 028h,06dh,0ddh,036h,005h,00ah,0fdh,021h,0a6h,0a8h,0ddh,021h,04fh,0a8h,0fdh,036h	; b9cf  (m.6...!...!O..6
	defb 000h,00ah,0ddh,07eh,001h,0c6h,00ah,0fdh,077h,001h,0ddh,07eh,002h,0c6h,008h,0fdh	; b9df  ...~....w..~....
	defb 077h,002h,021h,07bh,0b5h,0fdh,075h,003h,0fdh,074h,004h,0ddh,021h,03dh,0a8h,0ddh	; b9ef  w.!{..u..t..!=..
	defb 07eh,000h,0a7h,028h,017h,0ddh,07eh,005h,0feh,00ah,028h,010h,0ddh,07eh,000h,0feh	; b9ff  ~..(..~...(..~..
	defb 005h,020h,009h,0ddh,036h,005h,008h,0cdh,049h,0b9h,018h,021h,0ddh,021h,046h,0a8h	; ba0f  . ..6...I..!.!F.
	defb 0ddh,07eh,000h,0a7h,028h,017h,0ddh,07eh,005h,0feh,00ah,0ffh,010h,0ddh,07eh,000h	; ba1f  .~..(..~......~.
	defb 0feh,005h,020h,009h,0ddh,036h,005h,008h,0cdh,049h,0b9h,018h,000h,018h,020h,0ddh	; ba2f  .. ..6...I.... .
	defb 036h,000h,000h,0ddh,021h,0a6h,0a8h,0ddh,036h,000h,000h,0c9h,02eh,000h,000h,02eh	; ba3f  6...!...6.......
	defb 000h,000h,02dh,000h,0f8h,02dh,000h,000h,02eh,002h,0f8h,02eh,000h,000h,080h,0ddh	; ba4f  ..-..-..........
	defb 021h,04fh,0a8h,0fdh,021h,03dh,0a8h,03eh,001h,032h,03bh,0a8h,0fdh,07eh,000h,0a7h	; ba5f  !O..!=.>.2;..~..
	defb 028h,00ch,0fdh,07eh,005h,0feh,00ah,020h,005h,0cdh,0c0h,0b5h,018h,000h,0ddh,021h	; ba6f  (..~... .......!
	defb 04fh,0a8h,0fdh,021h,046h,0a8h,0fdh,07eh,000h,0a7h,0c8h,0fdh,07eh,005h,0feh,00ah	; ba7f  O..!F..~....~...
	defb 0c0h,0ddh,021h,0a6h,0a8h,0ddh,06eh,003h,0ddh,066h,004h,07eh,0feh,080h,028h,024h	; ba8f  ..!...n..f.~..($
	defb 023h,04fh,07eh,023h,047h,07eh,023h,0ddh,075h,003h,0ddh,0ffh,004h,008h,0ddh,07eh	; ba9f  #O~#G~#.u......~
	defb 001h,080h,0ddh,077h,001h,0ddh,07eh,002h,047h,008h,080h,047h,0ddh,077h,002h,079h	; baaf  ...w..~.G..G.w.y
	defb 0ddh,077h,000h,0c9h,0fdh,036h,000h,005h,0fdh,036h,005h,0ffh,0ddh,036h,000h,000h	; babf  .w...6...6...6..
	defb 0ddh,021h,04fh,0a8h,0c9h,02ah,0ffh,0a7h,07eh,06fh,026h,000h,029h,05dh,054h,029h	; bacf  .!O..*..~o&.)]T)
	defb 019h,029h,019h,011h,0f1h,0cfh,019h,022h,001h,0a8h,0c9h,02ah,0fbh,0a7h,07eh,06fh	; badf  .)....."...*..~o
	defb 026h,000h,029h,05dh,054h,029h,019h,029h,019h,029h,011h,0e9h,0d1h,019h,022h,0fdh	; baef  &.)]T).).)....".
	defb 0a7h,0c9h,0ddh,07eh,004h,021h,0b2h,0b6h,087h,05fh,016h,000h,019h,05eh,023h,056h	; baff  ...~.!..._...^#V
	defb 0ebh,0e9h,021h,0c2h,0b6h,018h,021h,021h,0d2h,0b6h,018h,01ch,021h,0e2h,0b6h,018h	; bb0f  ..!...!!....!...
	defb 017h,021h,0f2h,0b6h,018h,012h,021h,002h,0b7h,018h,00dh,0ffh,012h,0b7h,018h,008h	; bb1f  .!....!.........
	defb 021h,022h,0b7h,018h,003h,021h,032h,0b7h,0ddh,07eh,005h,087h,05fh,016h,000h,019h	; bb2f  !"...!2..~.._...
	defb 05eh,023h,056h,0ebh,0ddh,075h,006h,0ddh,074h,007h,0ddh,07eh,005h,0ddh,077h,004h	; bb3f  ^#V..u..t..~..w.
	defb 0ddh,07eh,005h,0feh,008h,0cah,09fh,0b9h,0feh,009h,0cah,07ah,0b4h,0feh,00ah,0d2h	; bb4f  .~.........z....
	defb 08eh,0b5h,0afh,032h,031h,0a8h,0ddh,06eh,006h,0ddh,066h,007h,07eh,0cbh,0bfh,0ddh	; bb5f  ...21..n..f.~...
	defb 077h,008h,0cbh,07eh,020h,008h,023h,0ddh,075h,006h,0ddh,074h,007h,0c9h,0ddh,036h	; bb6f  w..~ .#.u..t...6
	defb 005h,0ffh,0c9h,041h,0b6h,046h,0b6h,04bh,0b6h,050h,0b6h,055h,0b6h,05ah,0b6h,05fh	; bb7f  ...A.F.K.P.U.Z._
	defb 0b6h,064h,0b6h,000h,000h,042h,0b7h,043h,0b7h,045h,0b7h,048h,0b7h,04ch,0b7h,04fh	; bb8f  .d...B.C.E.H.L.O
	defb 0b7h,051h,0b7h,052h,0b7h,000h,000h,053h,0b7h,054h,0b7h,0ffh,0b7h,059h,0b7h,05dh	; bb9f  .Q.R...S.T...Y.]
	defb 0b7h,060h,0b7h,062h,0b7h,064h,0b7h,000h,000h,065h,0b7h,066h,0b7h,068h,0b7h,06bh	; bbaf  .`.b.d...e.f.h.k
	defb 0b7h,06fh,0b7h,072h,0b7h,075h,0b7h,077h,0b7h,000h,000h,078h,0b7h,079h,0b7h,07bh	; bbbf  .o.r.u.w...x.y.{
	defb 0b7h,07eh,0b7h,082h,0b7h,086h,0b7h,089h,0b7h,08bh,0b7h,000h,000h,08ch,0b7h,08dh	; bbcf  .~..............
	defb 0b7h,08fh,0b7h,092h,0b7h,095h,0b7h,099h,0b7h,09ch,0b7h,09eh,0b7h,000h,000h,09fh	; bbdf  ................
	defb 0b7h,0a0h,0b7h,0a2h,0b7h,0a4h,0b7h,0a7h,0b7h,0abh,0b7h,0aeh,0b7h,0b0h,0b7h,000h	; bbef  ................
	defb 000h,0b1h,0b7h,0b2h,0b7h,0b3h,0b7h,0b5h,0b7h,0b8h,0b7h,0bch,0b7h,0bfh,0b7h,0c1h	; bbff  ................
	defb 0b7h,000h,000h,099h,019h,09ah,019h,01ah,09bh,019h,01ah,01bh,09ch,01fh,01eh,09dh	; bc0f  ................
	defb 01fh,09eh,09fh,098h,09ah,01ah,09bh,01ah,01bh,09ch,01ah,0ffh,01ch,09dh,018h,01fh	; bc1f  ................
	defb 09eh,018h,09fh,019h,098h,099h,09bh,01bh,09ch,01bh,01ch,09dh,01bh,01ch,01dh,09eh	; bc2f  ................
	defb 019h,018h,09fh,01ah,019h,098h,01ah,099h,09ah,09ch,01ch,09dh,01ch,01dh,09eh,01ch	; bc3f  ................
	defb 01dh,01eh,09fh,01dh,01eh,01fh,098h,01bh,01ah,099h,01bh,09ah,09bh,09dh,01dh,09eh	; bc4f  ................
	defb 01dh,01eh,09fh,01eh,01fh,098h,01eh,01fh,018h,099h,01ch,01bh,09ah,01ch,09bh,09ch	; bc5f  ................
	defb 09eh,01eh,09fh,01fh,098h,01fh,018h,099h,01fh,018h,019h,09ah,01dh,01ch,09bh,01dh	; bc6f  ................
	defb 09ch,09dh,09fh,098h,018h,099h,018h,019h,09ah,018h,019h,01ah,09bh,01eh,01dh,09ch	; bc7f  ................
	defb 01eh,09dh,09eh,0cdh,041h,0b9h,0ddh,021h,03dh,0a8h,018h,007h,0cdh,045h,0b9h,0ddh	; bc8f  ....A..!=....E..
	defb 021h,046h,0a8h,0fdh,021h,04fh,0a8h,07bh,0a7h,020h,006h,0ffh,020h,0ddh,077h,008h	; bc9f  !F..!O.{. .. .w.
	defb 0c9h,016h,020h,0cbh,043h,028h,00ch,0fdh,07eh,001h,0feh,01ch,030h,005h,0fdh,034h	; bcaf  .. .C(..~...0..4
	defb 001h,016h,022h,0cbh,04bh,028h,00ch,0fdh,07eh,001h,0d6h,001h,038h,005h,0fdh,077h	; bcbf  ..".K(..~...8..w
	defb 001h,016h,021h,0ddh,072h,008h,0cbh,053h,028h,00ch,0fdh,07eh,002h,0c6h,004h,0feh	; bccf  ..!.r..S(..~....
	defb 050h,030h,003h,0fdh,077h,002h,0cbh,05bh,0c8h,0fdh,07eh,002h,0d6h,004h,0feh,024h	; bcdf  P0..w..[..~....$
	defb 0d8h,0fdh,077h,002h,0c9h,0cdh,041h,0b9h,0ddh,021h,03dh,0a8h,018h,007h,0cdh,045h	; bcef  ..w...A..!=....E
	defb 0b9h,0ddh,021h,046h,0a8h,07bh,0e6h,01fh,020h,00dh,0afh,032h,031h,0a8h,0ddh,07eh	; bcff  ..!F.{.. ..21..~
	defb 004h,0c6h,018h,0ddh,077h,008h,0c9h,0f5h,0cbh,067h,0f5h,0c4h,0a3h,0b8h,0f1h,020h	; bd0f  ....w....g..... 
	defb 004h,0afh,032h,031h,0a8h,0ddh,07eh,004h,04fh,0f1h,0e6h,0ffh,0feh,001h,028h,02dh	; bd1f  ..21..~.O.....(-
	defb 0feh,002h,028h,01ah,0feh,004h,028h,02dh,0feh,005h,028h,025h,0feh,006h,028h,029h	; bd2f  ..(...(-..(%..()
	defb 0feh,008h,028h,011h,0feh,009h,028h,011h,0feh,00ah,028h,005h,018h,0c0h,0afh,018h	; bd3f  ..(...(...(.....
	defb 01ah,03eh,001h,018h,016h,03eh,002h,018h,012h,03eh,003h,018h,00eh,03eh,004h,018h	; bd4f  .>...>...>...>..
	defb 00ah,03eh,005h,018h,006h,03eh,006h,018h,002h,03eh,007h,0b9h,028h,0a0h,0ddh,077h	; bd5f  .>...>...>..(..w
	defb 005h,0c3h,031h,0b6h,03ah,031h,0a8h,03ch,032h,031h,0a8h,0feh,003h,0d0h,03ah,02ch	; bd6f  ..1.:1.<21....:,
	defb 0a8h,0a7h,0c0h,0ddh,0e5h,0fdh,021h,067h,0a8h,006h,002h,0fdh,07eh,000h,0a7h,020h	; bd7f  ......!g....~.. 
	defb 040h,0afh,011h,05dh,0e8h,0cdh,0dah,0deh,0afh,032h,03ch,0a8h,0ddh,07eh,004h,0fdh	; bd8f  @..].....2<..~..
	defb 077h,004h,0fdh,036h,000h,007h,0ddh,021h,04fh,0a8h,0ddh,0ffh,001h,0c6h,006h,0fdh	; bd9f  w..6...!O.......
	defb 077h,001h,0ddh,07eh,002h,0d6h,010h,0fdh,077h,002h,0fdh,07eh,004h,0feh,004h,020h	; bdaf  w..~....w..~... 
	defb 008h,0fdh,07eh,002h,0d6h,004h,0fdh,077h,002h,0ddh,0e1h,03eh,005h,032h,02ch,0a8h	; bdbf  ..~....w...>.2,.
	defb 0c9h,011h,005h,000h,0fdh,019h,010h,0b3h,0ddh,0e1h,0c9h,0ddh,0e5h,0ddh,021h,03fh	; bdcf  ..............!?
	defb 0b9h,01eh,000h,006h,001h,0cdh,0f0h,0dch,0ddh,0e1h,07bh,0e6h,001h,0c8h,0ddh,0e5h	; bddf  ..........{.....
	defb 0ddh,021h,03dh,0a8h,0ddh,07eh,000h,0a7h,028h,00dh,0ddh,021h,046h,0a8h,0ddh,07eh	; bdef  .!=..~..(..!F..~
	defb 000h,0a7h,028h,003h,0ddh,0e1h,0c9h,0ddh,0e1h,0ddh,036h,005h,008h,0c3h,049h,0b9h	; bdff  ..(.......6...I.
	defb 0f3h,001h,0cdh,0e7h,0dch,0c9h,0cdh,0e7h,0dch,0c9h,0ddh,07eh,000h,0feh,005h,028h	; be0f  ...........~...(
	defb 009h,0feh,006h,028h,014h,0ddh,036h,005h,0ffh,0c9h,021h,0ffh,0b9h,0ddh,075h,006h	; be1f  ...(..6...!...u.
	defb 0ddh,074h,007h,0ddh,036h,000h,006h,018h,037h,021h,08bh,0b9h,0ddh,075h,006h,0ddh	; be2f  .t..6...7!...u..
	defb 074h,007h,0ddh,036h,000h,005h,018h,028h,00eh,029h,00dh,02ah,00ch,02bh,00bh,02ah	; be3f  t..6...(.).*.+.*
	defb 00ah,029h,009h,02ah,008h,02bh,007h,02ah,006h,029h,005h,0aah,005h,026h,006h,027h	; be4f  .).*.+.*.)...&.'
	defb 007h,028h,008h,027h,009h,026h,00ah,027h,00bh,028h,00ch,027h,00dh,026h,00eh,0a7h	; be5f  .(.'.&.'.(.'.&..
	defb 0afh,032h,031h,0a8h,0fdh,021h,04fh,0a8h,0fdh,046h,001h,0ddh,06eh,006h,0ddh,066h	; be6f  .21..!O..F..n..f
	defb 007h,07eh,080h,0ddh,077h,001h,023h,0fdh,07eh,002h,0d6h,018h,0ddh,077h,002h,07eh	; be7f  .~..w.#.~....w.~
	defb 0f5h,023h,0cbh,0bfh,0ddh,077h,008h,0ddh,075h,006h,0ddh,074h,007h,0f1h,0cbh,07fh	; be8f  .#...w..u..t....
	defb 0c8h,0ddh,07eh,000h,0feh,005h,028h,008h,0ddh,036h,004h,0ffh,03eh,018h,018h,002h	; be9f  ..~...(..6..>...
	defb 03eh,020h,0ddh,077h,008h,0ddh,036h,005h,0ffh,0ddh,021h,04fh,0a8h,0c9h,0ddh,021h	; beaf  > .w..6...!O...!
	defb 067h,0a8h,006h,005h,0c5h,0ddh,07eh,000h,0a7h,028h,05bh,011h,000h,000h,0ddh,07eh	; bebf  g.....~..([....~
	defb 004h,0a7h,028h,018h,03dh,028h,019h,03dh,028h,01ch,03dh,028h,01dh,03dh,028h,020h	; becf  ..(.=(.=(.=(.=( 
	defb 03dh,028h,021h,03dh,028h,024h,01eh,0fdh,016h,008h,018h,020h,01eh,0fdh,018h,01ch	; bedf  =(!=($..... ....
	defb 01eh,0fdh,016h,0f8h,018h,016h,016h,0f8h,018h,012h,01eh,004h,016h,0f8h,018h,00ch	; beef  ................
	defb 01eh,004h,018h,008h,01eh,004h,016h,008h,018h,002h,016h,008h,0ddh,07eh,001h,083h	; beff  .............~..
	defb 0ddh,077h,001h,04fh,0ddh,07eh,002h,082h,0ddh,077h,002h,047h,0cdh,064h,0bah,030h	; bf0f  .w.O.~...w.G.d.0
	defb 00eh,03eh,02fh,0cdh,0e5h,0adh,001h,005h,000h,0ddh,009h,0ffh,010h,096h,0c9h,0ddh	; bf1f  .>/.............
	defb 036h,000h,000h,018h,0f1h,0ddh,07eh,001h,0feh,037h,0d0h,0ddh,07eh,002h,0feh,080h	; bf2f  6.....~..7..~...
	defb 0c9h,0e5h,0edh,05fh,0e6h,03fh,0c6h,080h,067h,0edh,05fh,0ach,06fh,0edh,05fh,0aeh	; bf3f  ..._.?..g._.o._.
	defb 0e1h,0c9h,03ah,02bh,0a8h,0a7h,0c0h,03ah,02dh,0a8h,0a7h,028h,005h,03dh,032h,02dh	; bf4f  ..:+...:-..(.=2-
	defb 0a8h,0c9h,03ah,0f8h,0a7h,0a7h,0c0h,0cdh,070h,0bah,0e6h,007h,0c0h,0cdh,070h,0bah	; bf5f  ..:.....p.....p.
	defb 0e6h,00fh,028h,0f9h,04fh,0cdh,070h,0bah,0e6h,001h,0c6h,009h,06fh,0ddh,021h,080h	; bf6f  ..(.O.p.....o.!.
	defb 0a8h,006h,002h,0ddh,07eh,000h,0a7h,020h,01ah,0ddh,075h,000h,0ddh,036h,001h,038h	; bf7f  ....~.. ..u..6.8
	defb 079h,03dh,05fh,016h,000h,021h,0dah,0bah,019h,07eh,0ddh,077h,002h,03eh,014h,032h	; bf8f  y=_..!...~.w.>.2
	defb 02dh,0a8h,0c9h,011h,003h,000h,0ddh,019h,010h,0d9h,0c9h,0ffh,040h,044h,048h,04ch	; bf9f  -...........@DHL
	defb 050h,054h,058h,05ch,060h,064h,068h,06ch,070h,074h,0ddh,021h,080h,0a8h,006h,002h	; bfaf  PTX\`dhlpt.!....
	defb 0ddh,07eh,000h,0a7h,028h,010h,0ddh,07eh,001h,0d6h,002h,0ddh,077h,001h,0feh,038h	; bfbf  .~..(..~....w..8
	defb 038h,004h,0ddh,036h,000h,000h,011h,003h,000h,0ddh,019h,010h,0e3h,0ddh,021h,080h	; bfcf  8..6..........!.
	defb 0a8h,0fdh,021h,04fh,0a8h,0fdh,07eh,002h,0c6h,03ch,04fh,006h,002h,0c5h,0ddh,07eh	; bfdf  ..!O..~..<O....~
	defb 000h,0a7h,028h,01ah,0ddh,07eh,002h,0b9h,028h,002h,030h,012h,047h,0ddh,04eh,001h	; bfef  ..(..~..(.0.G.N.
	defb 0ddh	; bfff
