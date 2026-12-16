;----------------
; Plot tile to layer 2
; in - bc = y/x tile coordinate (y = 0- 5 x = 0-7)
; in - a = number of tile to display (0-63)
; in - h = base bank
; 1024 bytes per char (first 16 are in h, next 16 in h=1, (bank is 16k at c000))
;----------------
PlotTile32
	ld l,a
	ld a,c:SWAPNIB:rlca:ld e,a					; convert coords
	ld a,b:SWAPNIB:rlca:ld d,a
	and 192:or 3:ld bc,LAYER2_ACCESS_PORT:out (c),a			; select bank for l2
	ld a,l:SWAPNIB:and 15:add a,h:SetBankC000			; set tile bank based on char number
	ld a,l:rlca:rlca:or 192						; mul 1024 (store to hi)
	ld h,a:ld l,0
	ld a,d:and 63:ld d,a
	ld b,36								; 36 to account for the 4 decs of BC caused by ldi (32 + 4)
.plotTilesLoop
	push de
	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	pop de:inc d
 	djnz .plotTilesLoop
	ret
;----------------
; Plot tile to layer
; in - bc = y/x tile coordinate (0-11, 0-15)
; in - a = number of tile to display
; in - h = base bank (first 64 are in h, next 64 in h=1, (bank is 16k at c000))
;----------------
PlotTile16
	ld l,a
	ld a,c:SWAPNIB:ld e,a
	ld a,b:SWAPNIB:ld d,a
	and 192:or 3:ld bc,LAYER2_ACCESS_PORT:out (c),a       ; select bank
	ld a,l:rlca:rlca:and 3:add a,h:SetBankC000
        ld a,l:or 192	; tiles start from $C000
        ld h,a:ld l,0	; put tile number * 256 into hl.
 	ld a,d:and 63:ld d,a
	ld b,17		; to account for the dec of bc with ldi
.plotTilesLoop
	push de
	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	pop de:inc d
	djnz .plotTilesLoop
	ret
;----------------
; Plot tile to layer 2
; in - hl = y/x tile coordinate (0-17, 0-31)
; in - a = number of tile to display
; set bank at $c000 to the bank with the tiles prior to calling
;----------------
PlotTile8
	ld d,64:ld e,a:MUL_DE		; mul tile by 64
	ld a,192 : or d
	ex de,hl
	ld h,a
	ld a,e:rlca:rlca:rlca:ld e,a
	ld a,d:rlca:rlca:rlca:ld d,a
	and 192:or 3:ld bc,LAYER2_ACCESS_PORT:out (c),a
 	ld a,d:and 63:ld d,a
	ld b,9
.plotTilesLoop
	push de
	ldi:ldi:ldi:ldi:ldi:ldi:ldi:ldi
	pop de:inc d
 	djnz .plotTilesLoop
	ret
;----------------
; bc = y/x
; hl = string pointer
; d = number of chars
;----------------
DrawString16
.l1
	; this is by no means efficient, and not meant for time critical string drawing
        ld a,(hl):sub $20			; get char
        push bc
        exx
        pop bc
        ld h,CHARS4_BANK_01			; using chars 4, so send base bank
        call PlotTile16
        exx
        inc c:inc hl
        dec d
        jp nz,.l1
        ret
