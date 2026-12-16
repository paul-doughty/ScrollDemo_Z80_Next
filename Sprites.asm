SpriteX		db 96
SpriteY		db 49

SinPositionX	db 0
SinPositionY	db 0
;-----------------------------------
DrawSprites
	; this could use a table to select sprite and position relative to the main coordinates
	; but for this little demo, this will suffice :)
	ld hl,(SpriteDelay):ld a,h:or l:jp z,.draw				; if SpriteDelay is 0 then goto .draw
	dec hl:ld (SpriteDelay),hl						; otherwise decrease it by one
	ret									; and return as we don't need to draw sprites yet.
.draw
	xor a:SelectSprite_A

	ld a,(ballon1):or a:jr z,.sk1						; if ball1 is above the rusty pixel logo don't draw ball1 here
	ld de,(ballxy1):ld l,36:ld a,(ballp1):or a:call z,DrawBigBall		; otherwise draw the ball1 before the rusty pixel logo
.sk1	ld a,(ballon2):or a:jr z,.sk2						; if ball2 is above the rusty pixel logo don't draw ball2 here
	ld de,(ballxy2):ld l,36:ld a,(ballp2):or a:call z,DrawBigBall		; otherwise draw the ball2 before the rusty pixel logo
.sk2

	ld hl,SinX								; point to sine table X
	ld a,(SinPositionX):ADD_HL_A: ld a,(hl):ld b,a				; get SinPositionX and get value from sine table SinX
	ld a,(SpriteX):add a,b:add a,32:ld e,a					; add SpriteX to base position for sprite, add 32 as screen start position is 32 for sprites store in E for Xpos

	ld hl,SinY								; point to sine table Y
	ld a,(SinPositionY):ADD_HL_A:ld a,(hl):add a,4:ld b,a			; get SinPositionY and get value from sine table SinY add offset of 4 and store in B ( ypos )

	ld a,(SpriteY):add a,b:ld d,a						; get SpriteY add our ypos and store in D for Ypos
	ld l,e									; temp store Xpos in L for later reuse
	xor a:SetSprite256							; Set sprite with sprite image 0
	ld a,e:add a,16:ld e,a:ld a,1:SetSprite256				; add 16 to Xpos and add next sprite with image 1
	ld a,e:add a,16:ld e,a:ld a,2:SetSprite256				; add 16 to Xpos and add next sprite with image 2
	ld a,e:add a,16:ld e,a:ld a,3:SetSprite256				; add 16 to Xpos and add next sprite with image 3
	ld e,l:ld a,d:add a,16:ld d,a:ld a,4:SetSprite256			; restore left coordinate Xpos from temp L reg and add 16 to Ypos and add next sprite with image 4
	ld a,e:add a,16:ld e,a:ld a,5:SetSprite256				; add 16 to Xpos and add next sprite with image 5
	ld a,e:add a,16:ld e,a:ld a,6:SetSprite256				; add 16 to Xpos and add next sprite with image 6
	ld a,e:add a,16:ld e,a:ld a,7:SetSprite256				; add 16 to Xpos and add next sprite with image 7
	ld e,l:ld a,d:add a,16:ld d,a:ld a,8:SetSprite256			; restore left coordinate Xpos from temp L reg and add 16 to Ypos and add next sprite with image 8
	ld a,e:add a,16:ld e,a:ld a,9:SetSprite256				; add 16 to Xpos and add next sprite with image 9
	ld a,e:add a,16:ld e,a:ld a,10:SetSprite256				; add 16 to Xpos and add next sprite with image 10
	ld a,e:add a,16:ld e,a:ld a,11:SetSprite256				; add 16 to Xpos and add next sprite with image 11
	ld e,l:ld a,d:add a,16:ld d,a:ld a,12:SetSprite256			; restore left coordinate Xpos from temp L reg and add 16 to Ypos and add next sprite with image 12
	ld a,e:add a,16:ld e,a:ld a,13:SetSprite256				; add 16 to Xpos and add next sprite with image 13
	ld a,e:add a,16:ld e,a:ld a,14:SetSprite256				; add 16 to Xpos and add next sprite with image 14
	ld a,e:add a,16:ld e,a:ld a,15:SetSprite256				; add 16 to Xpos and add next sprite with image 15
	ld e,l:ld a,d:add a,16:ld d,a:ld a,16:SetSprite256			; restore left coordinate Xpos from temp L reg and add 16 to Ypos and add next sprite with image 16
	ld a,e:add a,16:ld e,a:ld a,17:SetSprite256				; add 16 to Xpos and add next sprite with image 17
	ld a,e:add a,16:ld e,a:ld a,18:SetSprite256				; add 16 to Xpos and add next sprite with image 18
	ld a,e:add a,16:ld e,a:ld a,19:SetSprite256				; add 16 to Xpos and add next sprite with image 19
	ld a,l:sub 16:ld e,a:ld a,d:add a,16:ld d,a:ld a,20:SetSprite256	; restore left coordinate Xpos and an extra 16 from temp L reg and add 16 to Ypos and add next sprite with image 20
	ld a,e:add a,16:ld e,a:ld a,21:SetSprite256				; add 16 to Xpos and add next sprite with image 21
	ld a,e:add a,16:ld e,a:ld a,22:SetSprite256				; add 16 to Xpos and add next sprite with image 22
	ld a,e:add a,16:ld e,a:ld a,23:SetSprite256				; add 16 to Xpos and add next sprite with image 23
	ld a,e:add a,16:ld e,a:ld a,24:SetSprite256				; add 16 to Xpos and add next sprite with image 24
	ld a,e:add a,16:ld e,a:ld a,25:SetSprite256				; add 16 to Xpos and add next sprite with image 25
	ld a,l:sub 16:ld e,a:ld a,d:add a,16:ld d,a:ld a,26:SetSprite256	; restore left coordinate Xpos and an extra 16 from temp L reg and add 16 to Ypos and add next sprite with image 26
	ld a,e:add a,16:ld e,a:ld a,27:SetSprite256				; add 16 to Xpos and add next sprite with image 27
	ld a,e:add a,16:ld e,a:ld a,28:SetSprite256				; add 16 to Xpos and add next sprite with image 28
	ld a,e:add a,16:ld e,a:ld a,29:SetSprite256				; add 16 to Xpos and add next sprite with image 29
	ld a,e:add a,16:ld e,a:ld a,30:SetSprite256				; add 16 to Xpos and add next sprite with image 30
	ld a,e:add a,16:ld e,a:ld a,31:SetSprite256				; add 16 to Xpos and add next sprite with image 31

	; update the 2 Amiga balls
	ld a,(ballon1):or a:jr z,.sk3						; if ball1 is below the rusty pixels logo then goto .skp3
	ld de,(ballxy1):ld l,36:ld a,(ballp1):or a:call nz,DrawBigBall		; otherwise draw the ball over the logo.
	ld hl,(ballxy1):ld de,(balls1):ld bc,(ballp1):call MoveBigBall:ld (balls1),de:ld (ballxy1),hl:ld a,c:ld (ballp1),a	; get ball1 vars and move/bounce ball
.sk3	ld a,(ballon2):or a:jr z,.sk4						; if ball2 is below the rusty pixels logo then goto .skp4
	ld de,(ballxy2):ld l,36:ld a,(ballp2):or a:call nz,DrawBigBall		; otherwise draw the ball over the logo
	ld hl,(ballxy2):ld de,(balls2):ld bc,(ballp2):call MoveBigBall:ld (balls2),de:ld (ballxy2),hl:ld a,c:ld (ballp2),a	; get ball2 vars and move/mounce ball
.sk4

	ld hl,(DelayTillBall1):dec hl:ld a,h:or l:jr nz,.sk5:inc l:inc a:ld (ballon1),a	; decrease DelayTillBall1 until it's zero then increase by 1 and set ballon1 to 1
.sk5	ld (DelayTillBall1),hl							; set new DelayTillBall1
	ld hl,(DelayTillBall2):dec hl:ld a,h:or l:jr nz,.sk6:inc l:inc a:ld (ballon2),a	; do same again for DelayTillBall2
.sk6	ld (DelayTillBall2),hl

	; update sin
	ld a,(SinPositionX):inc a:ld (SinPositionX),a				; increase SinPositionX counter
	ld a,(SinPositionY):inc a:cp 220:jp nz,.l1				; increase SinPositionY counter resetting to 0 at 220
	xor a
.l1	ld (SinPositionY),a

	; update clipping
	ld a,(SpriteYClip):cp 255:ret z						; check to see if SpriteYClip is 255 if so return
	inc a:ld (SpriteYClip),a						; otherwise increase it
	ld hl,0:ld d,255:ld e,a:SetSpriteClip					; set top left of screen in HL and DE with bottom right and SetSpriteClip

	ret									; return
;-----------------------------------
ballxy1	dw	$0050
balls1	dw	$0001
ballp1	db	0
ballon1 db	0

ballxy2	dw	$00a0
balls2	dw	$00ff
ballp2	db	255
ballon2	db	0
;-----------------------------------
MoveBigBall
	ld a,l:add a,e:ld l,a:cp 48:jr z,.swpx:cp 255-32:jr nz,.nswpx		; add X velocity to ball x and cp 48 if so goto .swpx if it's not 255-32 then goto .nswpx
.swpx	ld a,e:neg:ld e,a							; negate the x velocity
.nswpx
	ld a,d:sra a:sra a:add a,h:ld h,a:inc d:cp 192-16:jr c,.nswpy		; add Y velocity shifted right twice arithmetically ( to scale it down ) and add gravity and if it's less than 192-16 then goto .nswpy
.swpy	ld h,192-16:ld d,-32:ld a,c:cpl:ld c,a					; set the Y position to floor height of ball bounce, and invert the Y velocity.
.nswpy
	bit 7,d:ret nz:ld a,d:cp 100:ret c:dec d				; test Y velocity direction if it's negative then return otherwise if it's greater less than 100 then return otherwise decrease the velocity stop it going too fast.
	ret									; return
;-----------------------------------
UpdateBallAnimation
      	ld a,(.ballFrame):inc a:cp 11*2:jr c,.frameOk:xor a			; get .ballFrame and increase it, but reset to zero if it's over 11*2
.frameOk
	ld (.ballFrame),a							; store it back in .ballFrame
	ld c,a:sub 7*2:ld b,BALLS_BANK_01:jr c,.sk1:ld c,a:inc b		; store in C and set B to BALLS_BANK_01 for first 16K bank of images for ball sprites, if .ballFrame is less than 7*2 then goto .sk1 otherwise set C to new value ie -7*2 then set B to BALLS_BANK_02
.sk1	ld a,b:SetBankC000							; Set BANKC000 to the bank in B
.sk2	ld a,c:srl a:ld d,a:add a,a:add a,a:add a,a:add a,d:or $c0:ld h,a:ld l,0 ; get image and srl a ( divide by 2 ) then temp store in D and 3 * add a,a does a *8 for low numbers, and add D for * 9, as 9 sprites at 256 bytes per sprite are in a ball sprite. or $C0 to point to ram address of image
	ld a,c:and 1:jr nz,.part2						; if low bit of .ballframe is set goto .part2 
.part1
      	ld a,(bigBallSprNum):xor %00001001:SelectSprite_A			; Set Sprite Index to bigBallSprNum where we want to put the ball images xor 9 as we want to draw the sprite not being DMA'd to as we're double buffering
	ld bc,4*256:call TransferDMASprite					; then DMA the first 4 sprite images to sprites
	ret									; all done this frame so return.
.part2
      	ld a,(bigBallSprNum):xor %00001001:add a,4:SelectSprite_A		; Set Sprite Index to bigBallSprNum where we want to put the ball images xor 9 as we want to draw the sprite not being DMA'd to as we're double buffering and + 4 because we've already DMA'd 4 sprite images last frame
	ld bc,4*256:add hl,bc:inc b:call TransferDMASprite			; dma the last 5 sprite images to complete the ball by adding 4*256 to HL as we did 4 last frame and increasing B from 4 to 5.
	ld a,(bigBallSprNum):xor %00001001:ld (bigBallSprNum),a			; and swap the bigBallSprNum with the double buffer.
	ret									; all done this frame so return.
.ballFrame db 0
;-----------------------------------
DrawBigBall
	ld a,(bigBallSprNum):ld l,a						; get the bigBallSprNum for which sprite images the ball is at that we want to draw.
	inc l:call SetSprite256_A						; add first sprite of ball
	ld a,e:add a,16:ld e,a:ld a,l:inc l:SetSprite256		  	; add 16 to X and add second sprite
	ld a,e:add a,16:ld e,a:ld a,l:inc l:SetSprite256			; add 16 to X and add third sprite
	ld a,d:add a,16:ld d,a:ld a,e:sub 32:ld e,a:ld a,l:inc l:SetSprite256	; add 16 to Y and subtract 32 from X and add fourth sprite
	ld a,e:add a,16:ld e,a:ld a,l:inc l:SetSprite256			; add 16 to X and add fifth sprite
	ld a,e:add a,16:ld e,a:ld a,l:inc l:SetSprite256			; add 16 to X and add sixth sprite
	ld a,d:add a,16:ld d,a:ld a,e:sub 32:ld e,a:ld a,l:inc l:SetSprite256	; add 16 to Y and subtract 32 from X and add seventh sprite
	ld a,e:add a,16:ld e,a:ld a,l:inc l:SetSprite256			; add 16 to X and add eighth sprite
	ld a,e:add a,16:ld e,a:ld a,l:SetSprite256				; add 16 to X and add last sprite
	ret
bigBallSprNum db 36
;-----------------------------------
DrawCornerSprites
	ld a,60:SelectSprite_A							; use sprites 60-63 so they are above others
	ld de,32:ld l,208:ld c,32:ld b,0:call SetSprite_C			; draw bottom left corner
	ld de,272:ld l,208:ld c,33:ld b,0:call SetSprite_C			; draw bottom right corner
	ld de,32:ld l,32:ld c,34:ld b,0:call SetSprite_C			; draw top left corner
	ld de,272:ld l,32:ld c,35:ld b,0:jp SetSprite_C				; draw top right corner
;-----------------------------------
SinX
	db  1 , 1 , 2 , 2 , 3 , 4 , 4 , 5
	db  5 , 6 , 6 , 7 , 8 , 8 , 9 , 9
	db  10 , 10 , 11 , 11 , 12 , 12 , 13 , 13
	db  14 , 14 , 15 , 15 , 16 , 16 , 17 , 17
	db  17 , 18 , 18 , 19 , 19 , 19 , 20 , 20
	db  20 , 21 , 21 , 21 , 21 , 22 , 22 , 22
	db  22 , 23 , 23 , 23 , 23 , 23 , 23 , 24
	db  24 , 24 , 24 , 24 , 24 , 24 , 24 , 24
	db  24 , 24 , 24 , 24 , 24 , 24 , 24 , 24
	db  23 , 23 , 23 , 23 , 23 , 23 , 22 , 22
	db  22 , 22 , 21 , 21 , 21 , 21 , 20 , 20
	db  20 , 19 , 19 , 19 , 18 , 18 , 17 , 17
	db  17 , 16 , 16 , 15 , 15 , 14 , 14 , 13
	db  13 , 12 , 12 , 11 , 11 , 10 , 10 , 9
	db  9 , 8 , 8 , 7 , 6 , 6 , 5 , 5
	db  4 , 4 , 3 , 2 , 2 , 1 , 1 , 0
	db -1 ,-1 ,-2 ,-2 ,-3 ,-4 ,-4 ,-5
	db -5 ,-6 ,-6 ,-7 ,-8 ,-8 ,-9 ,-9
	db -10 ,-10 ,-11 ,-11 ,-12 ,-12 ,-13 ,-13
	db -14 ,-14 ,-15 ,-15 ,-16 ,-16 ,-17 ,-17
	db -17 ,-18 ,-18 ,-19 ,-19 ,-19 ,-20 ,-20
	db -20 ,-21 ,-21 ,-21 ,-21 ,-22 ,-22 ,-22
	db -22 ,-23 ,-23 ,-23 ,-23 ,-23 ,-23 ,-24
	db -24 ,-24 ,-24 ,-24 ,-24 ,-24 ,-24 ,-24
	db -24 ,-24 ,-24 ,-24 ,-24 ,-24 ,-24 ,-24
	db -23 ,-23 ,-23 ,-23 ,-23 ,-23 ,-22 ,-22
	db -22 ,-22 ,-21 ,-21 ,-21 ,-21 ,-20 ,-20
	db -20 ,-19 ,-19 ,-19 ,-18 ,-18 ,-17 ,-17
	db -17 ,-16 ,-16 ,-15 ,-15 ,-14 ,-14 ,-13
	db -13 ,-12 ,-12 ,-11 ,-11 ,-10 ,-10 ,-9
	db -9 ,-8 ,-8 ,-7 ,-6 ,-6 ,-5 ,-5
	db -4 ,-4 ,-3 ,-2 ,-2 ,-1 ,-1 , 0
SinY
	db  1 , 1 , 2 , 3 , 3 , 4 , 5 , 5
	db  6 , 7 , 7 , 8 , 9 , 9 , 10 , 11
	db  11 , 12 , 12 , 13 , 14 , 14 , 15 , 15
	db  16 , 16 , 17 , 17 , 18 , 18 , 19 , 19
	db  19 , 20 , 20 , 21 , 21 , 21 , 22 , 22
	db  22 , 22 , 23 , 23 , 23 , 23 , 23 , 24
	db  24 , 24 , 24 , 24 , 24 , 24 , 24 , 24
	db  24 , 24 , 24 , 24 , 24 , 24 , 23 , 23
	db  23 , 23 , 23 , 22 , 22 , 22 , 22 , 21
	db  21 , 21 , 20 , 20 , 19 , 19 , 19 , 18
	db  18 , 17 , 17 , 16 , 16 , 15 , 15 , 14
	db  14 , 13 , 12 , 12 , 11 , 11 , 10 , 9
	db  9 , 8 , 7 , 7 , 6 , 5 , 5 , 4
	db  3 , 3 , 2 , 1 , 1 , 0 ,-1 ,-1
	db -2 ,-3 ,-3 ,-4 ,-5 ,-5 ,-6 ,-7
	db -7 ,-8 ,-9 ,-9 ,-10 ,-11 ,-11 ,-12
	db -12 ,-13 ,-14 ,-14 ,-15 ,-15 ,-16 ,-16
	db -17 ,-17 ,-18 ,-18 ,-19 ,-19 ,-19 ,-20
	db -20 ,-21 ,-21 ,-21 ,-22 ,-22 ,-22 ,-22
	db -23 ,-23 ,-23 ,-23 ,-23 ,-24 ,-24 ,-24
	db -24 ,-24 ,-24 ,-24 ,-24 ,-24 ,-24 ,-24
	db -24 ,-24 ,-24 ,-24 ,-23 ,-23 ,-23 ,-23
	db -23 ,-22 ,-22 ,-22 ,-22 ,-21 ,-21 ,-21
	db -20 ,-20 ,-19 ,-19 ,-19 ,-18 ,-18 ,-17
	db -17 ,-16 ,-16 ,-15 ,-15 ,-14 ,-14 ,-13
	db -12 ,-12 ,-11 ,-11 ,-10 ,-9 ,-9 ,-8
	db -7 ,-7 ,-6 ,-5 ,-5 ,-4 ,-3 ,-3
	db -2 ,-1 ,-1 , 0
