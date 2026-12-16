AY_MUSIC1		= 1			; Which AY chip is used by each part of the music (1-3)
AY_MUSIC2		= 2
;-----------------------------------------------
        MACRO SetAY
        	ld bc,TURBO_SOUND_CONTROL
		or %11111100
		out (c), a
	ENDM
;-----------------------------------------------
InitMusic
	ld a,MUSIC_BANK_01:SetBank8000
	ld a,AY_MUSIC1:SetAY
m1	ld hl,Music
	call PT3Init			; Initialise music for AY 1
	ld a,MUSIC_BANK_02:SetBank8000
	ld a,AY_MUSIC2:SetAY
m2	ld hl,Music2
	call PT3Init			; Initialise music for AY 2
	Reset8000
	ret
;-----------------------------------------------
UpdateMusic
	ld a,MUSIC_BANK_01:SetBank8000
	ld a,AY_MUSIC1:SetAY
	call PT3Play
	ld a,MUSIC_BANK_02:SetBank8000
	ld a,AY_MUSIC2:SetAY
	call PT3Play
	Reset8000
	ret
