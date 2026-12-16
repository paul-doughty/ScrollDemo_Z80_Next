;----------------------
WaitVertical192
    ld bc,TBBLUE_REGISTER_SELECT
    ld a,RASTER_LINE_MSB_REGISTER
    out (c),a
    inc b
.waitVlineLoop1
    in a,(c):and 1:jr nz,.waitVlineLoop1

    call UpdateBaseTextClip                         ; update the wipe to make the base text appear
    call UpdateLoResClip                            ; update the wipe to make the background appear
    call UpdateBallAnimation

    ld bc,TBBLUE_REGISTER_SELECT
    ld a,RASTER_LINE_LSB_REGISTER
    out (c),a
    inc b
.waitVlineLoop2
    in a,(c)
    cp 191
    jr nz,.waitVlineLoop2
    ret
;----------------------
Layer2State db 3
;------------------
Layer2Disable                   ; disable writing to Layer 2
    ld bc, LAYER2_ACCESS_PORT
    in a,(c):ld (Layer2State),a
    ld a,2:out (c),a
    ret
;------------------
Layer2Enable                    ; re enable write to layer 2
    ld bc, LAYER2_ACCESS_PORT
    ld a,(Layer2State):out (c),a
    ret
;------------------
SetLoResBorder
    NEXTREG_nn PALETTE_CONTROL_REGISTER, %01000011      ; select ula secondary palette
    NEXTREG_nn PALETTE_INDEX_REGISTER, 128
    NEXTREG_A PALETTE_VALUE_REGISTER
    ret
; ************************************************************************
;
;	Function:	Clear the 256 colour screen to a set colour
;	In:		A = colour to clear to ($E3 makes it transparent)
;
; ************************************************************************
Cls256:
    ld d,a              ; byte to clear to
    ld e,3		    	; number of blocks
    ld a,1		        ; first bank... (bank 0 with write enable bit set)

    ld bc, LAYER2_ACCESS_PORT
@LoadAll:
    out	(c),a			; bank in first bank
    ld hl,0
@ClearLoop:
    ld (hl),d
    inc	l
    jr nz,@ClearLoop
    inc	h
    bit 6,h
    jr z,@ClearLoop

    add	a,$40
    dec	e			    ; loops 3 times
    jr nz,@LoadAll

    ld bc, LAYER2_ACCESS_PORT		; switch off background (should probably do an IN to get the original value)
    ld a,2	                        ; changed to 2 not 0 in case clear colour is not E3
    out	(c),a
    ret
