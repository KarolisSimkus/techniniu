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

;testas
;literalism 00000010 (2) - W (00000101, 5) = 11111101 (-3 in 8-bit)
;turret PORTB: 11111101
;
;Arba pridėjimui:
;   movlw b'00001100'
;   addlw b'11100001'
;Turret buti: 11101101

        ORG     0x000

        bcf     STATUS, RP0
        clrf    PORTA
        clrf    PORTB

        bsf     STATUS, RP0
        movlw   b'00000000'
        movwf   TRISB
        movlw   b'00011'
        movwf   TRISA           ;RA0 RA1 IN; RA2-RA4 OUT
        bcf     STATUS, RP0

Start
        movlw   b'00000101'     ;W = 5
        sublw   b'00000010'     ;W = literal 2 - W (5) = 0xFD
        movwf   PORTB           ;nagi veikia LED
        goto    Start

        END
