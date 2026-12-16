	device zxspectrum48

;	DEFINE _INSTANT_BG			; show bg and bars at start

	org $5c50
start
	di
	ld sp, StackSpace

	jp Initialise

	INCLUDE "Macros.asm"
	INCLUDE "Defines.asm"
	INCLUDE "MusicPlayer.def"
	INCLUDE "MusicPlayer2.def"
	INCLUDE "BankManager.asm"
	INCLUDE "InterruptHandler.asm"
	INCLUDE "MusicManager.asm"
	INCLUDE "FileFunctions.asm"
;---------------
	org $7878
IntMini	jp Interrupt							; interrupt will jump here, the vector table must have matched values ($78)
              		align 256					; table must be aligned to a 256 byte boundry
IM2Table		ds 257						; 257 bytes for our table
StackSpaceEnd		ds 127						; safe place for stack
StackSpace		db 0
;Includes
	display $
;-------------------------------
	INCLUDE "SpriteFunctions.asm"
	INCLUDE "ScreenFunctions.asm"
	INCLUDE "Scroller.asm"
	INCLUDE "Sprites.asm"
	INCLUDE "DMA.asm"
	INCLUDE "Tiles.asm"
	INCLUDE "ColourBars.asm"
	INCLUDE "Copper.asm"
	INCLUDE "Defaults.asm"
;-------------------------------
Initialise
	call RestoreDefaults
	Force50hz

	ld a, LORES_ENABLE + GRAPHIC_PRIORITIES_LSU + GRAPHIC_SPRITES_VISIBLE:SetSpriteControlRegister		; set image priorities

	ld a,(MusicSelection):or a:jp nz,.tune2					; set the music selection to play
	ld hl,Music:ld (m1+1),hl
	ld hl,Music2:ld (m2+1),hl
	jp .musicDone
.tune2
	ld hl,Music3:ld (m1+1),hl
	ld hl,Music4:ld (m2+1),hl
.musicDone

	ld hl,0:ld de,0:SetLayer2Clip						; set all clip values to 0
	ld hl,0:ld de,0:SetSpriteClip
	ld hl,0:ld de,0:SetLoResClip

	call SetLoResPalette							; set the default palette for ULA/LoRes

	ld a,BLACK:SetBorder							; set border to black
	ld a,$e3:call Cls256							; clear layer 2, with default transparency

	call setdrv								; set esxdos for loading
	call AllSpritesOff							; turn all sprites off (just in case)
	call LoadBankedData							; pre load all data into banks

	call InitColourBars
	call DrawCornerSprites
	call InitMusic								; set up the music ready to play

	ld bc,$0a00:ld hl, TextLine1:ld d,16:	call DrawString16		; display base text
	ld bc,$0b00:ld hl, TextLine1+16:ld d,16:call DrawString16

	call InitialiseInterrupts

	call Layer2Enable							; turn on layer 2

	ei									; enable interupts
;-------------------------------
MainLoop
	Force50hz
	Set14mhz								; set to 14mhz

	call WaitVertical192							; do our updating during vblank, so wait until raster is off screen

	call UpdateCopper							; update the values in the copper
	ld ix,ScrollerData1:call UpdateScroller:ld a,(ix + 0):ld (off1+1),a 	; Set scroller offsets in the copper code
	ld ix,ScrollerData2:call UpdateScroller:ld a,(ix + 0):ld (off2+1),a
	ld ix,ScrollerData3:call UpdateScroller:ld a,(ix + 0):ld (off3+1),a
	ld ix,ScrollerData4:call UpdateScroller:ld a,(ix + 0):ld (off4+1),a
	ld ix,ScrollerData5:call UpdateScroller:ld a,(ix + 0):ld (off5+1),a

	call DrawSprites							; display and update the logo/balls

	ld hl, SinX:ld a,(LowResSinX):ADD_HL_A:inc a:ld (LowResSinX),a
	ld a,(hl):rlca:SetLowResXOffset						; set x offset of lores
	ld hl, SinX:ld a,(LowResSinY):ADD_HL_A:inc a:ld (LowResSinY),a
	ld a,(hl):rlca:and %10111111:  SetLowResYOffset				; set y offset of lores

	Set7mhz									; set back to 7mhz - though is automatic now
	jp MainLoop
;-------------------------------
UpdateBaseTextClip								; update the clipping on the base text
	ld a,(Layer2YClipDelay):or a:jp z,.can					; small delay, needing only 1 byte
	dec a:ld (Layer2YClipDelay),a:ret
.can	ld a,(Layer2YClip):cp 191:ret z						; y clip is 0-191 - so dont't allow greater
	inc a:ld (Layer2YClip),a
	ld hl,0:ld d,255:ld e,a:SetLayer2Clip					; set the clip using the handy macro
	ret
;-------------------------------
UpdateLoResClip
	ld a,(LoResClip):cp 191:ret z						; if finished, just return
	ld hl,(LoResClipDelay):ld a,h:or l:jp z,.can				; delay is longer than the base text clip
	dec hl:ld (LoResClipDelay),hl:ret					; so we need to use 2 bytes
.can
	ld a,(LoResClip):add a,3:cp 191:jp c,.ok				; adding 3, so need to check > 191
	ld a,191								; and set back to 191 if so
.ok	ld (LoResClip),a
	ld hl,0:ld d,255:ld e,a:SetLoResClip					; update loRes using the handy macro
	ret
;-------------------------------
SetLoResPalette
    NEXTREG_nn PALETTE_CONTROL_REGISTER, %01000011      			; select ula secondary palette
    NEXTREG_nn PALETTE_INDEX_REGISTER, 0                			; select first index (auto increments each write)
    NEXTREG_nn PALETTE_VALUE_REGISTER, 0					; these are the default palette entries used on the loRes image
    NEXTREG_nn PALETTE_VALUE_REGISTER, 32
    NEXTREG_nn PALETTE_VALUE_REGISTER, 64
    NEXTREG_nn PALETTE_VALUE_REGISTER, 96
    ret
;-------------------------------

MusicSelection		db 0							; Select tune to use (0-1, 0 = default)

TextLine1
			db "  SCROLLNUTTER  "					; text displayed at layer 2 base
			db "   NEXT  DEMO   "

Layer2YClip 		db 160							; y clip on layer2
Layer2YClipDelay	db 220							; delay for base text to appear

SpriteYClip		db 0							; y clip on sprite layer
LowResSinX		db 0							; initial positions in sine table for the background scroll
LowResSinY		db 48
	IFDEF _INSTANT_BG
SpriteDelay		dw 0							; delay for logo to appear
DelayTillBarsStart	dw 0							; alternate delays used for testing
DelayTillBall1		dw 5
DelayTillBall2		dw 10
LoResClipDelay		dw 1
LoResClip		db 188
	ELSE
SpriteDelay		dw 720							; delay for logo to appear
DelayTillBarsStart	dw 2406							; delay to trigger colour bars
DelayTillBall1		dw $1df6						; delay for ball 1
DelayTillBall2		dw $24f0						; delay for ball 2
LoResClipDelay		dw 1550							; delay for background to appear
LoResClip		db 0							; loRes clip value
	ENDIF
	display "STACK",$


;-------------------------------
	DISPLAY ">------------- Code Range           = ",/H,start,"-",$
	DISPLAY ">------------- Code Length (Bytes)  = ",/D,$-start
	DISPLAY ">------------- Code Space Remaining = ",/D,$c000-$

;---- Output snap file
	savesna "ScrollNutter/ScrollNutter.sna",start
