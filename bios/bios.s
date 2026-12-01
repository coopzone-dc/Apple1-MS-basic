.segment "BIOS"

KBD     = $D010         ; Keyboard data register
KBDCR   = $D011         ; Keyboard control register
DSP     = $D012         ; PIA.B display output register
DSPCR   = $D013         ; PIA.B display control register

loop:	JSR	GETKEY
	JSR	MONCOUT
	jmp	loop

MONRDKEY:
GETKEY:
        LDA KBDCR       ; Check keyboard control register
        BPL GETKEY      ; Loop until bit 7 (key ready) is 1
        LDA KBD         ; Load ASCII character into A (also clears bit 7 of KBDCR)
	AND #$7F	; clear bit 7
        RTS             ; Return with character in Accumulator
MONCOUT:
	BIT	DSPCR
	BMI	MONCOUT
;	ORA	#$80
	STA	DSP
	RTS
ISCNTC:
	RTS
SAVE:
LOAD:
	RTS
