;Writing the data into the microcontroller ports 
;******************K. Simkus*****************
;Microcontroller PIC16F84A
;Crystal resonator frequency 4 MHz
;*********************************************
list p=16F84A
#include <p16F84a.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
;*****************;
ORG 0x000    
clrf PORTA ; praclearina registers
clrf PORTB
bsf STATUS,5 ; bank1
    
movlw b'00000000'
movwf TRISB
    
movlw b'00011'
movwf TRISA
    
bcf STATUS,5; bank0

movlw b'11111111'
movwf PORTB
    
movlw b'11100'
movwf PORTA
    
END
