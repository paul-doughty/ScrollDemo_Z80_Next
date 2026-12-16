    device zxspectrum48
    org $8000

Start

PT3Player   INCLUDE "./AUDIO/VT1-mfx.asm"
Music2	    incbin "./AUDIO/Music2.pt3"		; audio data for second AY
Music4	    incbin "./AUDIO/Music4.pt3"
	EXPORT Music2
	EXPORT Music4
End
	SAVEBIN "Music02.bin",Start,End-Start
