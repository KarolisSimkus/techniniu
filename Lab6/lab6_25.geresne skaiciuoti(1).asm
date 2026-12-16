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

; ADDWF pakeiciamas su SUBWF in Subrout2, as required for the subtraction experiments.
;   Num1 = 10101010 (0xAA = 170)
;   Num2 = 01010101 (0x55 = 85)
;   Num1 - Num2 = 01010101 (0x55 = 85)
;
;Mygtukai:
;   M1 (RA0=1 and RA1=1): parodyt Num1
;   M2 (RA1=1, RA0=0): parodyt Num2
;   Jei nieko nespaud(RA0=0 and RA1=0): rezultatas
;
; SUBWF Num1,0 in Subrout2 to ADDWF Num1,0 and set Num1/Num2 to the desired values.

Num1    EQU     0Ch
Num2    EQU     0Dh
Var1    EQU     0Eh

        ORG     0x000

        bcf     STATUS, RP0
        clrf    PORTA
        clrf    PORTB
        clrf    Var1

        bsf     STATUS, RP0
        movlw   b'00000000'
        movwf   TRISB
        movlw   b'00011'
        movwf   TRISA          ;RA0 RA1 IN; RA2-RA4 OUT
        bcf     STATUS, RP0

Start
        movlw   b'01010101'    ; Num2 = 0x55 = 85
        movwf   Num2
        movlw   b'10101010'    ; Num1 = 0xAA = 170
        movwf   Num1

        movf    Num1,0
        movwf   PORTB          ;rodyt NM1

        btfss   PORTA,0        ;Jei RA0=1, skip display Num2
        call    Subrout1
        btfss   PORTA,1        ;Jei RA1=1, skip art result
        call    Subrout2

        call    Delay
        goto    Start

;Rodyt Num2 PORTB
Subrout1
        movf    Num2,0
        movwf   PORTB
        return

;Skaiciuojama Num1 - Num2
Subrout2
        movf    Num2,0         ;W = Num2
        subwf   Num1,0         ;W = Num1 - W
        movwf   PORTB
        return

Delay
Cycle
        decfsz  Var1,1		;nulinama
        goto    Cycle
        return

        END
