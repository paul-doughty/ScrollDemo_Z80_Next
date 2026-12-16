;----------------
; update any of the scrollers
; in - ix = pointer to section of scroll data
;----------------
UpdateScroller
	ld h,(ix + 7):ld l,(ix + 8):ld a,h:or l:jr z,.canScroll	; test to see if this scroller can start yet ( delay counter ) if so goto .canScroll
	dec hl:ld (ix + 7),h:ld (ix + 8),l:ret			; otherwise decrease counter and return
.canScroll
;	ld a,(ix + 0):SetLayer2XOffset				; set scroll (if not using copper and using raster splits, uncomment)
								; if using copper, take IX + 0 and use that to set the X offset
	ld b,(ix + 1)						; pixel offset in char
	ld d, ixh : ld e, ixl: ADD_DE_nnnn 9			; de = pointer to text to display
	ld h,(ix+3):ld l,(ix+2)					; current char offset in text
	add hl,de						; hl = mem of current char
	ld a,(hl):or a:jr nz,.ok				; a = char to display
	ld (ix + 2),0:ld (ix + 3),0:ld a,(de)			; if looping, return to first char
.ok	sub $20							; char tiles start at 0 with SPACE (ascii $20)
	ld l,a
	SWAPNIB:and %00001111:add a,(ix + 6):SetBankC000	; set tile bank based on char number
	ld a,l:rlca:rlca:or %11000000				; get the section of the character to draw from
	ld h,a:ld l,b
	ex de,hl						; de = offset in mem, bank already set
	ld a,b:add a, (ix + 5):cp 32:jr c,.n1			; add speed to pixel offset, if still under 32, skip
	ld h,(ix + 3):ld l,(ix + 2):inc hl
	ld (ix + 3),h:ld (ix + 2),l				; increment character position
	and %00011111						; keep 0-31
.n1
	ld (ix + 1),a						; store new pixel offset on char (ready for next call)
	ld a,(ix + 4):ld l,a					; get y coord of scroller
	and %11000000:or %00000011
	ld bc,LAYER2_ACCESS_PORT:out (c),a       		; select bank for l2
	ld a,l:and %00111111:ld h,a				; set memory location
	ld a,(ix + 0):sub (ix + 5): ld l,a			; adjust for speed
	ld b,32							; y counter
.l1	push hl							; store HL
	ld c, (ix + 5)						; x counter
.dl	ld a,(de):ld (hl),a					; copy byte
	inc l:inc de:dec c					; increase pointers and decrease C
	jr nz,.dl						; if not zero then goto .dl
	pop hl:inc h						; restore HL and increase H ( down a pixel )
	ld c, (ix + 5) : ld a,32 : sub c:ADD_DE_A		; get x counter and subtract it from 32, and add it to DE eg next pixel down on font
	djnz .l1						; loop y counter times
	ld a,(ix + 0):add a, (ix + 5):ld (ix + 0),a		; move scroll x offset ready for next call
	ret							; all done return
;----------------------------------------
;	For scroller, point ix to position for scroll data
;	byte 0 		= scroll x offset (init to 0)
;	byte 1 		= char horizontal offset (init to 0)
;	bytes 2-3	= current characted index in scroll text (init to 0)
;	byte 4		= y positon for scroll to draw to (multiple of 32)
;	byte 5		= speed of scroll (always ^2)
;	byte 6 		= base bank for char images (uses subsequent 3 banks in order)
;	byte 7-8	= delay to start
;	byte 9		= scroll text, any length, delimitered with 0
;----------------------------------------
ScrollerData1
	db 0,0,0,0,0,1,CHARS1_BANK_01,12,96 ; 12
	db "\"FLASH\" HERE WELCOMING YOU ALL TO OUR LATEST CODING DEMO 'SCROLLNUTTER'. "
	db "THIS DEMO USES A HOST OF THE FEATURES OF THE WONDERFUL \"NEXT\", INCLUDING SCROLLING, MEMORY BANKING, COPPER, DMA, AUDIO, LORES,"
	db "SPRITES, PRIORITIES, AND SOME OF OTHER THINGS. HOPEFULLY THE CODE SHARED WITH THIS DEMO IS EASY TO FOLLOW AND WILL HELP "
	db "SOME OF YOU TO GET STARTED CODING THE GLORIOUS \"NEXT\". ANY ISSUES? FEEL FREE TO YELL ON THE FORUM OR ON THE FB PAGE....       ",0
ScrollerData2
	db 0,0,0,0,32,2,CHARS2_BANK_01,15,114	; THE JIM BIT :)
	db "HI ALL BAGGERS # HERE :) HOPE YOU ALL ENJOY LOOKING THROUGH THIS DEMO CODE WHICH WILL HELP YOU GET TO GRIPS WITH SCROLLING "
	db "AND USING THE COPPER, AND CHANGING COLOURS. LOOK FOR OUR UPCOMING GAMES WARHAWK AND A SLEW OF BAGGERS GAMES AND DEMOS FOR "
	db "YOU TO ENJOY! AS 'FLASH' SAID, IF YOU NEED HELP JUST GIVE A POST ON THE FACEBOOK PAGE......       ",0
ScrollerData3
	db 0,0,0,0,64,4,CHARS3_BANK_01,19,40
	db "JUST TO FILL THE SCROLLERS UP, HERE IS THE WHIZZY BIT IN THE MIDDLE. THIS SCROLLER IS PRETTY SHY AND NOT TOO TALKATIVE. DON'T "
	db "SIT TOO CLOSE TO THE SCREEN AS THIS SCROLLER IS ALSO RATHER NERVOUS AND MAY RUN AND HIDE AT THE SLIGHTEST NOISE OR A RATHER "
	db "INTENT STARE. SO, IT'S PERHAPS BEST TO JUST WRAP THIS SCROLLER BACK TO THE BEGINNING BEFORE IT GOES PEAR-SHAPED......  "
	db "ACTUALLY, THE FAST SCROLLER HAS JUST SAID THAT IT WOULD RATHER SCROLL A LITTLE LONGER. SEE, THATS THE THING WITH SCROLLERS"
	db ", EVEN THE SHY ONES JUST WANT TO KEEP GOING... WELL US AT TEAM RUSTY PIXELS WILL NOT ALLOW SUCH DISSENTION IN THE RANKS"
	DB " AND HAVE DECIDED THAT THIS SCROLLER MUST WRAP, IT IS NOT HAPPY, BUT IT IS HAPPENING... IT REALLY IS..... SEE.....         ",0
ScrollerData4
	db 0,0,0,0,96,2,CHARS2_BANK_01,32,160
	db "\"FLASH\" HERE AGAIN, LUMBERED WITH THE 'CREDITS' SCROLLER..... ALL CODE BY TEAM RUSTY PIXELS AND THE USUAL JAZZ, "
	db "6 CHANNEL MUSIC IS 'GODDY' BY KARBOFOS, MAIN LOGO GRAPHICS BY MY DEAR DEVLISH PIXEL MASTER LOBO, WHO HAS BEEN WORKING "
	db "HARD ON OUR GLORIOUS 'WARHAWK NEXT' SHOOTER. "
	db "THE FONT IMAGES ARE FROM VARIOUS SOURCES AND I AM AFRAID I DO NOT KNOW WHO THE ORIGINAL CREATORS ARE, SO APPOLOGIES.... "
	db "IT GOES WITHOUT SAYING THAT I WOULD LIKE TO SAY A MASSIVE THANKS TO MY DEAR FRIEND \"JIM BAGLEY #\" FOR HIS SUPPORT"
	db " AND FOR PUTTING UP WITH ME ALL THIS TIME, AND WITHOUT WHOME THIS DEMO WOULD NOT BE POSSIBLE. "
	db "I WOULD EQUALLY LIKE TO THANK A DEAR FRIEND 'HEADKAZE' FOR PULLING ME BACK INTO CODING IN 2009 FROM A LONG HIATUS AND GETTING"
	db "ME BACK ON TRACK, AND ALSO FOR THE JOY IN CREATING THE NINTENDO DS GAMES WE RELEASED. "
	db "I MUST ALSO MENTION ANOTHER DEAR FRIEND \"SOKURAH\" WHO HAS RELEASED SEVERAL GAMES ON THE VANILLA SPECTRUM AND (I AM SURE) IS "
	db "GOING TO GIVE US A TREAT OR TWO ON OUR BELOVED NEXT. "
	db "I WOULD ALSO LIKE TO THANK MY WIFE FOR SOMETHING, THOUGH I AM STRUGGLING TO THINK WHAT? ER.... "
	db "WELL, SHE DOES COOK A MEAN SANDWICH!.. SOD IT, LET'S WRAP......        ",0
ScrollerData5
	db 0,0,0,0,128,1,CHARS1_BANK_01,28,122
	db "WELCOME TO THE FINAL SCROLLER, YES! I AM PRETTY SURE YOU ALL ARE RATHER TIRED OF READING THESE SCROLLERS... BUT BY ALL MEANS "
	db "TAKE A GANDER AT THE SOURCE CODE AND SEE HOW EASY IT SHOULD BE TO REUSE THE CODE TO ADD SCROLLERS TO YOUR OWN PROJECTS. "
	db "THE CODE ALSO INCLUDES TILE PLOT ROUTINES FOR 8, 16, AND 32 PIXEL TILES, SO THEY CAN BE USED FOR LEVEL TILING, TEXT DISPLAY, "
	db "AND A WHOLE CACOPHONY OF OTHER USES, WELL, A COUPLE MORE AT LEAST...  THOUGH IT HAS BEEN FUN, IT IS TIME TO WRAP THIS LITTLE"
	db " SCROLLER UP... WRAP BEING THE OPERATIVE WORD, WELL... SEEING AS IT IS GOING TO WRAP, SO A WRAPPING WE SHALL GO........     ",0
