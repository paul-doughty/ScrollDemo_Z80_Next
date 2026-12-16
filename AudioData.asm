    device zxspectrum48
    org $8000

Start

PT3Player  INCLUDE "./AUDIO/VT1-mfx.asm"

PT3Init     = PT3Player+3 	; hl = tune
PT3Play     = PT3Player+5
PT3Mute     = PT3Player+8
PT3Set      = PT3Player+10  	; store 8 bit value here. bit 0 = 1 no loop.

        EXPORT PT3Init		; export so that we can use these within the code (the make file names the exported symbol file)
        EXPORT PT3Play
        EXPORT PT3Mute
        EXPORT PT3Set

Music	    incbin "./AUDIO/Music1.pt3"	; audio data for first AY
Music3	    incbin "./AUDIO/Music3.pt3"
        EXPORT Music
        EXPORT Music3
End
	SAVEBIN "Music01.bin",Start,End-Start
