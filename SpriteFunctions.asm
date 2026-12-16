GRAPHIC_PRIORITIES_SLU	= %00000000	; sprites over l2 over ula
GRAPHIC_PRIORITIES_LSU	= %00000100
GRAPHIC_PRIORITIES_SUL	= %00001000
GRAPHIC_PRIORITIES_LUS	= %00001100
GRAPHIC_PRIORITIES_USL	= %00010000
GRAPHIC_PRIORITIES_ULS	= %00010100
GRAPHIC_OVER_BORDER	= %00000010
GRAPHIC_SPRITES_VISIBLE	= %00000001
LORES_ENABLE		= %10000000

	MACRO SetSpriteControlRegister
		NEXTREG_A SPRITE_CONTROL_REGISTER
	ENDM
; turn all sprites off
AllSpritesOff
	xor a			; set sprite index to 0
	SelectSprite_A
	ld b,64 + 1
.offloop
	push bc
	ld bc,$0057
	out (c),a:out (c),a:out (c),a:out (c),a
	pop bc
	djnz .offloop
	ret

; de = y/x a=image This does not allow drawing to a positon > 255, use SetSprite_C for that
; Though, this is quicker
SetSprite256_A
	ld bc,$0057
	out (c),e	; x
	out (c),d	; y
	out (c),b	; rot
	set 7,a
	out (c),a
	ret
	MACRO SetSprite256			; macro version, macros are inserted into code, saving the time of a CALL and RET
		ld bc,$0057			; useful in time critical areas, though at the cost of memory
		out (c),e	; x
		out (c),d	; y
		out (c),b	; rot
		set 7,a
		out (c),a
	ENDM

; de = sprite x, l = sprite y, c = image, b = flip/rot
SetSprite_C
	push bc
	ld   bc,$0057
	out  (c),e	; Xpos
	out  (c),l	; Ypos
	pop  hl
	ld   a,d
	or   h
	out  (c),a
	ld a,l:or $80
	out  (c),a	; image
	ret
