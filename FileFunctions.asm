M_GETSETDRV  equ $89
F_OPEN       equ $9a
F_CLOSE      equ $9b
F_READ       equ $9d
F_WRITE      equ $9e
F_SEEK       equ $9f
F_GET_DIR    equ $a8
F_SET_DIR    equ $a9
FA_READ      equ $01
FA_APPEND    equ $06
FA_OVERWRITE equ $0E

;--------------------
fileError
	ld a,YELLOW:SetBorder
	jp fileError
;--------------------
loadFile
	push hl
	push bc
	call fopen
	jp c, fileError
	pop bc
	pop ix
	ld a,(handle)
	or a
	ret z
	call fread
	jp fclose
;--------------------
; e= number of sprite to place to
; ix = filename
;--------------------
loadspr
	push de
	ld a,BANK_SPRITES:SetBankC000
	call fopen
	jp c,fileError
	pop de
	ld a,(handle)
	or a
	ret z
	ld bc,SPRITE_STATUS_SLOT_SELECT
	out (c),e
.lp
	push de
	ld ix,$C000
	ld bc,$100
	call fread
	pop de
	ld a,b
	or c
	jp z,fclose
	ld hl,$C000
	ld bc,SPRITE_INFO_PORT
.lp2
	ld a,(hl)
	inc l
	out (c),a
	jr nz,.lp2
	inc e
	ld a,e
	cp 64
	jp nc,fclose
	jr .lp
;-------------
setdrv
	xor a
	rst $08
	db M_GETSETDRV
	ld (drive),a
	ret
;-------------
fopen
	ld b,FA_READ
	db $21
fcreate
	ld b,FA_OVERWRITE
	db 62
drive	db 0
	push ix
	pop hl
	rst $08
	db F_OPEN
	ld (handle),a
	jp c, fileError
	ret
;--------------
fread
	push ix
	pop hl
	db 62
handle	db 1
	rst $08
	db F_READ
	ret
;-------------
fclose
	ld a,(handle)
	rst $08
	db F_CLOSE
	ret
