;***Low Frequency Pulse Signal generator*
;*******A.Baškys***
; Microcontroller PIC16F84A
; Crystal resonator frequency 4MHz
						
list p=16F84A	;assembler directive indicating the MC type
#include <p16F84a.inc> ;calling the file
						;with the definitions of
						;special purpose registers
						
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC ;MC configuration

;Variables
; PORTB HIGH duty cycle ~= 0.2, frequency ~= 0.5 Hz

        ;__CONFIG _XT_OSC & _WDT_OFF & _PWRTE_OFF & _CP_OFF via gal reikia

; RA0 / M3 paleidziama (0): pas 1 Hz
; RA0 / M3 paspaudziama  (1): pas 0.5 Hz
; RA1 / M2 paleidziama (0): vist PORTB yra toje paciaje fazuje
; RA1 / M2 paspaudziama  (1): RB0, RB2, RB4, RB6 preisais RB1, RB3, RB5, RB7


Var1    EQU     0Ch
Var2    EQU     0Dh
Var3    EQU     0Eh
Var4    EQU     0Fh

        ORG     0x000
        clrf    PORTA
        clrf    PORTB
        clrf    Var3             

        bsf     STATUS, RP0      
        movlw   b'00000000'
        movwf   TRISB            
        movlw   b'11111'
        movwf   TRISA            
        bcf     STATUS, RP0   

Start
;
        btfss   PORTA, 1         ;jei RA1=1, praleisti instrukcijas
        goto    SamePhaseHigh    ;VISI auks
        movlw   b'01010101'
        movwf   PORTB
        goto    HighDelaySetup
SamePhaseHigh
        movlw   b'11111111'
        movwf   PORTB

HighDelaySetup
        movlw   d'50'
        movwf   Var1
Cycle1

        btfsc   PORTA, 0         ;jei ra = 0 tai praleisti call
        call    tenms            ;dar 10 ms kai spaudi m3
        call    tenms
        decfsz  Var1, 1
        goto    Cycle1


        btfss   PORTA, 1 
        goto    SamePhaseLow     ;visi zemi
        movlw   b'10101010'      ; RA1=1: odd-numbered pins HIGH
        movwf   PORTB
        goto    LowDelaySetup
SamePhaseLow
        movlw   b'00000000'
        movwf   PORTB

LowDelaySetup
        movlw   d'50'
        movwf   Var2
Cycle2
        btfsc   PORTA, 0
        call    tenms
        call    tenms
        decfsz  Var2, 1
        goto    Cycle2

        goto    Start

tenms
        movlw   d'13'
        movwf   Var4
Cycle
        decfsz  Var3, 1
        goto    Cycle
        decfsz  Var4, 1
        goto    Cycle
        return

        END
