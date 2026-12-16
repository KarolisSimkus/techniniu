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

Var1    EQU     0Ch
Var2    EQU     0Dh
Var3    EQU     0Eh
Var4    EQU     0Fh

        ORG     0x000
        clrf    PORTA
        clrf    PORTB
        clrf    Var3             ;delays

        bsf     STATUS, RP0
        movlw   b'00000000'
        movwf   TRISB
        movlw   b'00000'
        movwf   TRISA          
        bcf     STATUS, RP0

Start
        movlw   b'00000'
        movwf   PORTA
        movlw   b'11111111'
        movwf   PORTB            ;Aukstas 0.4

        movlw   d'40'
        movwf   Var1
Cycle1
        call    tenms
        decfsz  Var1, 1
        goto    Cycle1

        movlw   b'00000000'
        movwf   PORTB
        movlw   b'11111'
        movwf   PORTA   

        movlw   d'160'
        movwf   Var2
Cycle2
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
