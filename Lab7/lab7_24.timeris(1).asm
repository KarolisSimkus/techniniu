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

;cia pradedama ant 15 dec (00001111) PORTB.
;Sumazinama per 1 sek

Var1    EQU     0Ch
Var2    EQU     0Dh
Var3    EQU     0Eh
Var4    EQU     0Fh
Var5    EQU     10h

        ORG     0x000

        bcf     STATUS, RP0		;RAM
        clrf    PORTA
        clrf    PORTB
        clrf    Var1
        clrf    Var2
        clrf    Var3
        clrf    Var4
        clrf    Var5

        bsf     STATUS, RP0		;RA0 IN ir OUT Portv
        movlw   b'00000000'
        movwf   TRISB
        movlw   b'00001'
        movwf   TRISA
        bcf     STATUS, RP0

        movlw   d'15'			;nustatoma 15 dec
        movwf   PORTB

Start
        call    Timeunit
        decfsz  PORTB,1			;sumazinti
        goto    Start
        call    Stop

Timeunit
        movlw   d'5'
        movwf   Var3

Cycle1
        decfsz  Var1,1
        goto    Cycle1
        btfsc   PORTA,0
        call    Stop
        decfsz  Var2,1
        goto    Cycle1
        decfsz  Var3,1
        goto    Cycle1
        return

Stop
Start1
        movlw   b'01110'
        movwf   PORTA

Cycle2
        decfsz  Var4,1
        goto    Cycle2
        decfsz  Var5,1
        goto    Cycle2

        movlw   b'00000'
        movwf   PORTA

Cycle3
        decfsz  Var4,1
        goto    Cycle3
        decfsz  Var5,1
        goto    Cycle3
        goto    Start1

        END
