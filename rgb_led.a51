;==========================================================
; AT89S52 - Common Anode RGB LED on P1.0 (R), P1.1 (G), P1.2 (B)
; Crystal: 11.0592 MHz
; Assembler: Keil A51
; Common-Anode logic: 0 = LED ON, 1 = LED OFF
;==========================================================

$MOD51

            ORG     0000H
            SJMP    START

; Bit aliases for clarity
RED         BIT     P1.0
GREEN       BIT     P1.1
BLUE        BIT     P1.2

;---------------------------
; Utility: turn all LEDs OFF
;---------------------------
ALL_OFF:    SETB    RED
            SETB    GREEN
            SETB    BLUE
            RET

;---------------------------
; Solid color helpers
;---------------------------
SHOW_RED:   CLR     RED
            SETB    GREEN
            SETB    BLUE
            RET

SHOW_GREEN: SETB    RED
            CLR     GREEN
            SETB    BLUE
            RET

SHOW_BLUE:  SETB    RED
            SETB    GREEN
            CLR     BLUE
            RET

SHOW_YELLOW:        ; R + G
            CLR     RED
            CLR     GREEN
            SETB    BLUE
            RET

SHOW_CYAN:          ; G + B
            SETB    RED
            CLR     GREEN
            CLR     BLUE
            RET

SHOW_MAGENTA:       ; R + B
            CLR     RED
            SETB    GREEN
            CLR     BLUE
            RET

SHOW_WHITE:         ; R + G + B (watch total current)
            CLR     RED
            CLR     GREEN
            CLR     BLUE
            RET

;----------------------------------------------------------
; Rough delay ~300-400 ms (depends on toolchain/clk)
; Nested DJNZ loops for simplicity (not precise timing)
;----------------------------------------------------------
;-----------------------------------------
; Delay ˜ 10 seconds (for 11.0592 MHz crystal)
;-----------------------------------------
DELAY_LONG:
    MOV     R4, #10        ; repeat outer delay 10 times (each ˜ 1s)
DL0: MOV     R7, #200
DL1: MOV     R6, #255
DL2: DJNZ    R6, DL2
     DJNZ    R7, DL1
     DJNZ    R4, DL0
     RET

;----------------------------------------------------------
; MAIN
;----------------------------------------------------------
START:
            MOV     P1, #0FFH      ; All high (LEDs OFF)
MAIN_LOOP:
            ACALL   SHOW_RED
            ACALL   DELAY_LONG

            ACALL   SHOW_GREEN
            ACALL   DELAY_LONG

            ACALL   SHOW_BLUE
            ACALL   DELAY_LONG

            ACALL   SHOW_YELLOW
            ACALL   DELAY_LONG

            ACALL   SHOW_CYAN
            ACALL   DELAY_LONG

            ACALL   SHOW_MAGENTA
            ACALL   DELAY_LONG

            ACALL   SHOW_WHITE     ; watch current!
            ACALL   DELAY_LONG

            ACALL   ALL_OFF
            ACALL   DELAY_LONG

            SJMP    MAIN_LOOP

            END
