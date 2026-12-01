.segment "BIOS"

KBD     = $D010         ; Keyboard data register
KBDCR   = $D011         ; Keyboard control register
DSP     = $D012         ; PIA.B display output register
DSPCR   = $D013         ; PIA.B display control register

MONRDKEY:
GETKEY:
        LDA KBDCR       ; Check keyboard control register
        BPL GETKEY      ; Loop until bit 7 (key ready) is 1
        LDA KBD         ; Load ASCII character into A (also clears bit 7 of KBDCR)
	AND #$7F	; clear bit 7
	CMP	#32	; is it less that 32
	BCC GETKEY1	;no local echo
	JSR PUTCHAR 	; local echo
GETKEY1:
        RTS             ; Return with character in Accumulator
MONCOUT:
PUTCHAR:
	CMP	#10	;is if a linefeed
	BEQ	PUTCHDN
	BIT	DSPCR
	BMI	MONCOUT
;	ORA	#$80
	STA	DSP
PUTCHDN:
	RTS
SAVE:
LOAD:
	RTS
