;--------------------------------
InitialiseInterrupts
       di                   ; disable interrupts
       ld hl, IM2Table
       ld de, IM2Table+1
       ld bc, 256
       ld a, h:ld i, a
       ld (hl), $78         ; in main.asm, our interrupt is at $7878
       ldi
       call TransferDMA     ; fill from hl to de with $78
       im 2                 ; set the interrupt
       ei                   ; and enable it
       ret

Temp   db 0
;--------------------------------
Interrupt
       push af:push hl:push bc:push de:push ix:push iy  ; store everything, overzealous i admit :)
       exx

       call UpdateMusic
       call UpdateColourBars

       exx
       pop iy:pop ix:pop de:pop bc:pop hl:pop af

	ei
	reti
;--------------------------------

