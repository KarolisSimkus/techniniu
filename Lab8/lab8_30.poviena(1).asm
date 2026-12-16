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

;LCD E  -> RA2
;LCD RS -> RA3
;LCD D0-D7 -> PORTB

LCD_E   EQU     2
LCD_RS  EQU     3

Var0    EQU     0Ch     ;delay 100 bleizgys
Var1    EQU     0Dh     ;vidinius loop counter
Var2    EQU     0Eh     ;delay 5ms outer counter
Var3    EQU     0Fh     ;delay 200ms outer counter
Var4    EQU     10h     ;delay1 counter (reserved/manual routine)
Var5    EQU     11h     ;delay2 middle counter
Var6    EQU     12h     ;delay2 outer counter

        ORG     0x000

Main
        bcf     STATUS, RP0
        clrf    PORTA
        clrf    PORTB
        clrf    Var0
        clrf    Var1
        clrf    Var2
        clrf    Var3
        clrf    Var4
        clrf    Var5
        clrf    Var6

        bsf     STATUS, RP0
        movlw   b'00000000'
        movwf   TRISB          
        movlw   b'00000'
        movwf   TRISA           ;RA2=E ir RA3=RS OUT
        bcf     OPTION_REG, 7
        bcf     STATUS, RP0

        call    InitLCD

WordLoop
        call    ShowHello
        call    Delay2

        call    ShowWorld
        call    Delay2

        call    ShowPic16f
        call    Delay2

        goto    WordLoop

InitLCD
        call    Delay200ms

        movlw   b'00110000'
        call    Instruction
        call    Delay5ms

        movlw   b'00110000'
        call    Instruction
        call    Delay5ms

        movlw   b'00110000'
        call    Instruction
        call    Delay5ms

        movlw   b'00111000'     
        call    Instruction
        call    Delay5ms

        movlw   b'00001000'     
        call    Instruction
        call    Delay5ms

        movlw   b'00000001'     
        call    Instruction
        call    Delay5ms

        movlw   b'00000110'     
        call    Instruction
        call    Delay5ms

        movlw   b'00001100'     
        call    Instruction
        call    Delay5ms
        return

ClearHome
        movlw   b'00000001'
        call    Instruction
        call    Delay5ms
        movlw   b'10000000'     ;DDRAM adresas 00
        call    Instruction
        call    Delay100us
        return

ShowHello
        call    ClearHome
        movlw   0x48            ;H
        call    Data
        call    Delay100us
        movlw   0x45            ;E
        call    Data
        call    Delay100us
        movlw   0x4C            ;L
        call    Data
        call    Delay100us
        movlw   0x4C            ;L
        call    Data
        call    Delay100us
        movlw   0x4F            ;O
        call    Data
        call    Delay100us
        movlw   0x21            ;!
        call    Data
        call    Delay100us
        return

ShowWorld
        call    ClearHome
        movlw   0x57            ;W
        call    Data
        call    Delay100us
        movlw   0x4F            ;O
        call    Data
        call    Delay100us
        movlw   0x52            ;R
        call    Data
        call    Delay100us
        movlw   0x4C            ;L
        call    Data
        call    Delay100us
        movlw   0x44            ;D
        call    Data
        call    Delay100us
        movlw   0x21            ;!
        call    Data
        call    Delay100us
        return

ShowPic16f
        call    ClearHome
        movlw   0x50            ;P
        call    Data
        call    Delay100us
        movlw   0x49            ;I
        call    Data
        call    Delay100us
        movlw   0x43            ;C
        call    Data
        call    Delay100us
        movlw   0x31            ;1
        call    Data
        call    Delay100us
        movlw   0x36            ;6
        call    Data
        call    Delay100us
        movlw   0x46            ;F
        call    Data
        call    Delay100us
        return

Instruction
        bcf     PORTA, LCD_RS   ;RS=0 irasyti W
        movwf   PORTB
        nop
        nop
        bsf     PORTA, LCD_E
        nop
        nop
        nop
        bcf     PORTA, LCD_E
        nop
        nop
        return

Data
        bsf     PORTA, LCD_RS   ;RS=1 simb duom
        movwf   PORTB
        nop
        nop
        bsf     PORTA, LCD_E
        nop
        nop
        nop
        bcf     PORTA, LCD_E
        nop
        nop
        return

Delay100us
        movlw   d'33'
        movwf   Var0
Delay100usLoop
        decfsz  Var0, 1
        goto    Delay100usLoop
        return

Delay5ms
        movlw   d'7'
        movwf   Var2
Delay5msLoop
        decfsz  Var1, 1
        goto    Delay5msLoop
        decfsz  Var2, 1
        goto    Delay5msLoop
        return

Delay200ms
Delay200msLoop
        decfsz  Var1, 1
        goto    Delay200msLoop
        decfsz  Var3, 1
        goto    Delay200msLoop
        return

Delay2
        movlw   d'5'
        movwf   Var6
Delay2Loop
        decfsz  Var1, 1
        goto    Delay2Loop	;cia dar valdyti var6 kaip 5 nuo 0.2-50 sek
        decfsz  Var5, 1
        goto    Delay2Loop
        decfsz  Var6, 1
        goto    Delay2Loop
        return

        END
