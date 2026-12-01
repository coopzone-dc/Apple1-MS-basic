ISCNTC:
        LDA KBDCR       ; Check keyboard control register
        BPL NOT_CNTC    ; Loop until bit 7 (key ready) is 1
        LDA KBD         ; Load ASCII character into A (also clears bit 7 of KBDCR)
	CMP #$83	; was the key a ctrl-c 
	BNE NOT_CNTC	; was a key but not ctrl-c
	JMP IS_CNTC	; carry on with stopping 
NOT_CNTC:
        RTS             ; Return with character in Accumulator
IS_CNTC:
	; fall through
