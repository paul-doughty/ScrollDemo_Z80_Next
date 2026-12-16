HORIZONTAL_OFFSET 	= 32<<1
COLOUR1			= 0
COLOUR2			= 32
COLOUR3			= 64
COLOUR4			= 96
;-----------------------------
UpdateCopper
	; we use two coppers as sending to port 21 resets clipping values.
	; so, whilst the scrollers are not active, just update the sin
	IFNDEF _INSTANT_BG
		ld a,(SpriteYClip):cp 255:jp nz,notVisible		; logo is not displayed yet
	ENDIF
	ld hl,csin
	call SetSinData

	ld hl,CopperList1
startSend
	NEXTREG_nn COPPER_CONTROL_HI_BYTE_REGISTER, 0			; stop
	NEXTREG_nn COPPER_CONTROL_LO_BYTE_REGISTER, 0

	ld bc, TBBLUE_REGISTER_SELECT:ld a, COPPER_DATA:out (c),a	; select copper data port
	ld bc, CopperEnd - CopperList1
	call TransferDMAPort

	NEXTREG_nn COPPER_CONTROL_HI_BYTE_REGISTER, %11000000 		; start
	NEXTREG_nn COPPER_CONTROL_LO_BYTE_REGISTER, %00000000
	ret
;---------------------------
CopperList1
	db COPPER_WAIT+HORIZONTAL_OFFSET, 0		; wait h = 0, v = 0			; scroller 1
off1	db LAYER2_XOFFSET_REGISTER, 0
	db SPRITE_CONTROL_REGISTER, LORES_ENABLE + GRAPHIC_PRIORITIES_SLU + GRAPHIC_SPRITES_VISIBLE
	db PALETTE_INDEX_REGISTER,0, PALETTE_VALUE_REGISTER,0, PALETTE_VALUE_REGISTER,32, PALETTE_VALUE_REGISTER,64, PALETTE_VALUE_REGISTER,96
;------------
	db COPPER_WAIT+HORIZONTAL_OFFSET, 32		; wait h = 0, v = 32			; scroller 2
off2	db LAYER2_XOFFSET_REGISTER, 0
	db SPRITE_CONTROL_REGISTER, LORES_ENABLE + GRAPHIC_PRIORITIES_LSU + GRAPHIC_SPRITES_VISIBLE
cb1	ds 384,0		; scroll bar space
;------------
	db COPPER_WAIT+HORIZONTAL_OFFSET, 64		; wait h = 0, v = 64			; scroller 3 - middle
off3	db LAYER2_XOFFSET_REGISTER, 0
	db SPRITE_CONTROL_REGISTER, LORES_ENABLE + GRAPHIC_PRIORITIES_LSU + GRAPHIC_SPRITES_VISIBLE	; these are not needed, just added to help indexing to palx values
cb2	ds 384,0		; scroll bar space
;------------
	db COPPER_WAIT+HORIZONTAL_OFFSET, 96		; wait h = 0, v = 96			; scroller 4
off4	db LAYER2_XOFFSET_REGISTER, 0
	db SPRITE_CONTROL_REGISTER, LORES_ENABLE + GRAPHIC_PRIORITIES_LSU + GRAPHIC_SPRITES_VISIBLE
cb3	ds 384,0		; scroll bar space
;------------
	db COPPER_WAIT+HORIZONTAL_OFFSET, 128		; wait h = 0, v = 128			; scroller 5
off5	db LAYER2_XOFFSET_REGISTER, 0
	db SPRITE_CONTROL_REGISTER, LORES_ENABLE + GRAPHIC_PRIORITIES_SLU + GRAPHIC_SPRITES_VISIBLE	; reg 21
	db PALETTE_INDEX_REGISTER,0, PALETTE_VALUE_REGISTER,0, PALETTE_VALUE_REGISTER,32, PALETTE_VALUE_REGISTER,64, PALETTE_VALUE_REGISTER,96
;------------
	db COPPER_WAIT+HORIZONTAL_OFFSET, 159		; wait h = 0, v = 159			; wibble section
	db SPRITE_CONTROL_REGISTER, LORES_ENABLE + GRAPHIC_PRIORITIES_SLU + GRAPHIC_SPRITES_VISIBLE

csin	ds 136						; wibble data dumped here
	dw $ffff					; end of copper
CopperEnd
;--------------------------- second copper, needed as not to affect clipping values
CopperList2
	db COPPER_WAIT+HORIZONTAL_OFFSET, 159		; wait h = 0, v = 159
csin2	ds 136						; wibble data dumped here
	dw $ffff					; end of copper
;-----------------------------
notVisible						; if the sprite logo is not visible, we use a second copper that does not modify SPRITE_CONTROL_REGISTER
	ld hl,csin2
	call SetSinData
	ld hl,CopperList2
	jp startSend
;-----------------------------
SinOffset	db 0					; offset in sine data for wibble
	; hl = destination
SetSinData
	ld b,32
	ld c,192-32
	ld de, Wibble					; sin data
	ld a,(SinOffset):ld e,a:inc a:ld (SinOffset),a
.l
	ld (hl),COPPER_WAIT:inc hl			; set to 'wait'
	ld (hl),c:inc hl
	ld (hl),LAYER2_XOFFSET_REGISTER:inc hl		; set to 'move'
	ld a,(de):ld (hl),a:inc hl			; set x value from sin
	inc e						; move through sin table
	inc c
	djnz .l
	ret
;--------------------------------------
	align 256
Wibble
	db  2 , 3 , 5 , 6 , 8 , 9 , 11 , 12
	db  14 , 15 , 16 , 18 , 19 , 20 , 21 , 23
	db  24 , 25 , 26 , 27 , 27 , 28 , 29 , 30
	db  30 , 31 , 31 , 31 , 32 , 32 , 32 , 32
	db  32 , 32 , 32 , 31 , 31 , 31 , 30 , 30
	db  29 , 28 , 27 , 27 , 26 , 25 , 24 , 23
	db  21 , 20 , 19 , 18 , 16 , 15 , 14 , 12
	db  11 , 9 , 8 , 6 , 5 , 3 , 2 , 0
	db -2 ,-3 ,-5 ,-6 ,-8 ,-9 ,-11 ,-12
	db -14 ,-15 ,-16 ,-18 ,-19 ,-20 ,-21 ,-23
	db -24 ,-25 ,-26 ,-27 ,-27 ,-28 ,-29 ,-30
	db -30 ,-31 ,-31 ,-31 ,-32 ,-32 ,-32 ,-32
	db -32 ,-32 ,-32 ,-31 ,-31 ,-31 ,-30 ,-30
	db -29 ,-28 ,-27 ,-27 ,-26 ,-25 ,-24 ,-23
	db -21 ,-20 ,-19 ,-18 ,-16 ,-15 ,-14 ,-12
	db -11 ,-9 ,-8 ,-6 ,-5 ,-3 ,-2 , 0
	db  2 , 4 , 6 , 8 , 10 , 11 , 13 , 14
	db  15 , 15 , 16 , 16 , 16 , 15 , 15 , 14
	db  13 , 11 , 10 , 8 , 6 , 4 , 2 , 0
	db -2 ,-4 ,-6 ,-8 ,-10 ,-11 ,-13 ,-14
	db -15 ,-15 ,-16 ,-16 ,-16 ,-15 ,-15 ,-14
	db -13 ,-11 ,-10 ,-8 ,-6 ,-4 ,-2 , 0
	db  2 , 3 , 4 , 6 , 7 , 7 , 8 , 8
	db  8 , 7 , 7 , 6 , 4 , 3 , 2 , 0
	db -2 ,-3 ,-4 ,-6 ,-7 ,-7 ,-8 ,-8
	db -8 ,-7 ,-7 ,-6 ,-4 ,-3 ,-2 , 0
	db  2 , 4 , 6 , 8 , 10 , 11 , 13 , 14
	db  15 , 15 , 16 , 16 , 16 , 15 , 15 , 14
	db  13 , 11 , 10 , 8 , 6 , 4 , 2 , 0
	db -2 ,-4 ,-6 ,-8 ,-10 ,-11 ,-13 ,-14
	db -15 ,-15 ,-16 ,-16 ,-16 ,-15 ,-15 ,-14
	db -13 ,-11 ,-10 ,-8 ,-6 ,-4 ,-2 , 0
