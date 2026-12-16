;Low frequency pulse signal generator based on the xorlw instruction
;******************K. Simkus**********************
;Microcontroller PIC16F84A
;Crystal resonator frequency 4 MHz
;**************************************************

list p=16F84A                   ;assembler directive indicating the MC type
#include <p16F84a.inc>          ;file with the definitions of
                                ;special purpose registers

__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC   ;MC configuration

;*****************Variables***********************
Var1    EQU     0Dh             ;give name Var1 to 0Dh
Var2    EQU     0Eh             ;give name Var2 to 0Eh
;*************************************************

        ORG     0x000           ;beginning address of the program

        clrf    PORTA           ;clear PORTA register
        clrf    PORTB           ;clear PORTB register

        bsf     STATUS, 5       ;move to Bank 1
        movlw   b'00000000'     ;all port B pins - outputs
        movwf   TRISB
        bcf     STATUS, 5       ;move to Bank 0

Start
        movlw   b'11100000'     ;W = 11100000
        movwf   PORTB           ;PORTB = 11100000
        call    Delay           ;~0.2 s delay

        xorlw   b'00001111'     ;W = 11100000 XOR 00001111 = 11101111
        movwf   PORTB           ;PORTB = 11101111
        call    Delay           ;~0.2 s delay

        goto    Start           ;repeat

;***************Subroutine*******************
Delay
Cycle
        decfsz  Var1, 1         ;Var1 - 1, skip next when 0
        goto    Cycle
        decfsz  Var2, 1         ;Var2 - 1, skip next when 0
        goto    Cycle
        return                  ;return to the main program
;********************************************

        END                     ;the end of the program
