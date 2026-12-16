BANK_SPRITES		= 12		; used as a temporary store when loading sprites to bram
CHARS1_BANK_01		= 13		; these are values of 16k banks
CHARS1_BANK_02		= 14
CHARS1_BANK_03		= 15
CHARS1_BANK_04		= 16
CHARS2_BANK_01		= 17
CHARS2_BANK_02		= 18
CHARS2_BANK_03		= 19
CHARS2_BANK_04		= 20
CHARS3_BANK_01		= 21
CHARS3_BANK_02		= 22
CHARS3_BANK_03		= 23
CHARS3_BANK_04		= 24
CHARS4_BANK_01		= 25
LORES_BANK_01		= 27
MUSIC_BANK_01		= 28
MUSIC_BANK_02		= 29
BALLS_BANK_01		= 30
BALLS_BANK_02		= 31
TILE_BANK_01		= 32		; not used (Define retained for use with plotTile code)

FontFile1		db	"Font.bin",0		; names of all files to load into banks
FontFile2		db	"Font2.bin",0
FontFile3		db	"Font3.bin",0
FontFile4		db	"Font4.bin",0
LogoFile		db 	"Image.bin",0
SpriteFile		db	"Sprites.spr",0
LowResFile		db	"Bg.bin",0
MusicFile1		db	"Music01.bin",0
MusicFile2		db	"Music02.bin",0
BallsFile1		db	"Balls01.spr",0
BallsFile2		db	"Balls02.spr",0

CurrentBankC000		db 0
;-----------------------------------------------------------
	MACRO SetBankC000
		add a,a:NEXTREG_A MMU_REGISTER_6		; double it as MMU is in banks of 8K
		inc a:NEXTREG_A MMU_REGISTER_7			; add 1 and do adjacent 8K bank.
	ENDM
;-----------------------------------------------------------
	MACRO SetBank8000
		add a,a:NEXTREG_A MMU_REGISTER_4		; same as above but for MMU4 and 5 8000-9FFF and A000-BFFF
		inc a:NEXTREG_A MMU_REGISTER_5
	ENDM
;-----------------------------------------------------------
	MACRO Reset8000
		ld a,2*2:NEXTREG_A MMU_REGISTER_4		; set 8000 ram back to 16K chunk 2 as per 128K layout ROM,5,2,0
		inc a:NEXTREG_A MMU_REGISTER_5
	ENDM
;-----------------------------------------------------------
; Load all banked Data into memory at start
;-----------------------------------------------------------
LoadBankedData
	call Layer2Disable			; Disable writes to Layer 2

	ld ix, FontFile1:call fopen		; open FontFile1
	ld a,CHARS1_BANK_01:SetBankC000		; set CHARS1_BANK_01 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file
	ld a,CHARS1_BANK_02:SetBankC000		; set CHARS1_BANK_02 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file
	ld a,CHARS1_BANK_03:SetBankC000		; set CHARS1_BANK_03 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file
	ld a,CHARS1_BANK_04:SetBankC000		; set CHARS1_BANK_04 in at C000
	ld ix,$c000:ld bc,$4000:call fread:call fclose	; load 16K from file and close file

	ld ix, FontFile2:call fopen		; open FontFile2
	ld a,CHARS2_BANK_01:SetBankC000		; set CHARS2_BANK_01 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file
	ld a,CHARS2_BANK_02:SetBankC000		; set CHARS2_BANK_02 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file
	ld a,CHARS2_BANK_03:SetBankC000		; set CHARS2_BANK_03 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file
	ld a,CHARS2_BANK_04:SetBankC000		; set CHARS2_BANK_04 in at C000
	ld ix,$c000:ld bc,$4000:call fread:call fclose	; load 16K from file and close file

	ld ix, FontFile3:call fopen		; open FontFile3
	ld a,CHARS3_BANK_01:SetBankC000		; set CHARS3_BANK_01 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file
	ld a,CHARS3_BANK_02:SetBankC000		; set CHARS3_BANK_02 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file	
	ld a,CHARS3_BANK_03:SetBankC000		; set CHARS3_BANK_03 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file
	ld a,CHARS3_BANK_04:SetBankC000		; set CHARS3_BANK_04 in at C000
	ld ix,$c000:ld bc,$4000:call fread:call fclose	; load 16K from file and close file

	ld ix, FontFile4:call fopen		; open FontFile4
	ld a,CHARS4_BANK_01:SetBankC000		; set CHARS4_BANK_01 in at C000
	ld ix,$c000:ld bc,$4000:call fread:call fclose	; load 16K from file and close file

	ld ix, LowResFile:call fopen		; open LowResFile
	ld a,LORES_BANK_01:SetBankC000		; set LORES_BANK_01 in at C000
	ld ix,$c000:ld bc,$4000:call fread	; load 16K from file

	ld hl,$c000:ld de,LORES_MEM_1:ld bc,$1800	; transfer the BG to LoRes memory space
	call TransferDMA			; using DMA
        ld hl,$d800:ld de,LORES_MEM_2:ld bc,$1800	; this is 2 memory areas as the LORES screen takes from $4000-$5800 for the top half then $6000-$7800 for the bottom.
	call TransferDMA			; using DMA for second half too

	ld ix, BallsFile1:call fopen		; open BallsFile1
	ld a,BALLS_BANK_01:SetBankC000		; set BALLS_BANK_01 in at C000
	ld ix,$c000:ld bc,$4000:call fread:call fclose	; load 16K from file and close file
	ld ix, BallsFile2:call fopen		; open BallsFile2
	ld a,BALLS_BANK_02:SetBankC000		; set BALLS_BANK_02 in at C000
	ld ix,$c000:ld bc,$4000:call fread:call fclose	; load 16K from file and close file

	ld a,MUSIC_BANK_01:SetBank8000		; set MUSIC_BANK_01 in at 8000
	ld ix,MusicFile1:ld hl,$8000:ld bc,$4000:call loadFile	; Load MusicFile1 into 8000
	ld a,MUSIC_BANK_02:SetBank8000		; set MUSIC_BANK_02 in at 8000
	ld ix,MusicFile2:ld hl,$8000:ld bc,$4000:call loadFile	; Load MusicFile2 into 8000

	Reset8000				; Reset Ram bank at 8000 to bank 2 ( default )

	ld ix, SpriteFile:ld e,0:call loadspr	; load the sprites to index 0

	call Layer2Enable			; re enable layer 2 (Write)
	ret					; all done return
