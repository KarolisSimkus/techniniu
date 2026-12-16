;Low frequency pulse generator based on the rrf instruction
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
        movlw   b'10000000'     ;W = 10000000
        movwf   PORTB           ;"1" on RB7
        bcf     STATUS, C       ;clear carry so no extra "1" enters RB7
        call    Delay

        rrf     PORTB, 1        ;01000000 - RB6
        call    Delay
        rrf     PORTB, 1        ;00100000 - RB5
        call    Delay
        rrf     PORTB, 1        ;00010000 - RB4
        call    Delay
        rrf     PORTB, 1        ;00001000 - RB3
        call    Delay
        rrf     PORTB, 1        ;00000100 - RB2
        call    Delay
        rrf     PORTB, 1        ;00000010 - RB1
        call    Delay
        rrf     PORTB, 1        ;00000001 - RB0
        call    Delay

        goto    Start           ;start again from RB7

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
