.syntax unified
.global main
@ GPIOTE Constants
.set GPIOTE_EVENTS_IN0, 0x40006100
.set GPIOTE_EVENTS_IN1, 0x40006104
.set GPIOTE_INTENSET, 0x40006304
.set GPIOTE_CONFIG0, 0x40006510
.set GPIOTE_CONFIG1, 0x40006514

@ NVIC Constants
.set NVIC_ISER0, 0xE000E100

.type main, %function
main:
  @ 0: init leds

  bl init_leds
  ldr r3, =ADR_SYST_CSR   @ Loading the address of SYST_CSR into r3
  ldr r1, [r3]            @ Loading the current value of the SYST_CSR into r1
  orr r1, r1, #0x07       @ Set the enable bit (bit 0) and clock source bit (bit 2)
  str r1, [r3]            @ Storing the modified value back to SYST_CSR 
  ldr r2, =ADR_SYST_CVR   @ Loading the address of SYST_CVR into r2
  ldr r4, [r2]            @ Loading the current value of the SYST_CVR into r4
  ldr r5, =image        

  @ 1: Configure GPIOTE_CONFIG[0]
  @   Need to setup: mode, pin, port, polarity in the configuration 
  @   register for GPIOTE[0] (Button A) and GPIOTE[1] (Button B)
  @   Section 6.9.4.8 in nRF52833 reference manual
  @   mode = 1 (event), pin = 14 and port = 0 (P0.14 = Button A),
  @   polarity = 1 (LoToHi)
  @   mode = 1 (event), pin = 23 and port = 0 (P0.23 = Button B),
  @   polarity = 1 (LoToHi)
  ldr r0, =GPIOTE_CONFIG0
  ldr r1, =(1 | 14 << 8 | 0 << 13 | 1 << 16) @ |
  str r1, [r0]

  ldr r0, =GPIOTE_CONFIG1
  ldr r1, =(1 | 23 << 8 | 0 << 13 | 1 << 16) @ |
  str r1, [r0]
  

@ 2: Enable Interrupts for GPIOTE[0] (Button A) and GPIOTE[1] (Button B)
  @ S6.9.4.6 in nRF52833 reference manual
  ldr r0, =GPIOTE_INTENSET
  ldr r1, =0b11
  str r1, [r0]

@ 3: enable GPIOTE (interrupt #6 = NVIC_GPIOTE_ID) in NVIC_ISER0
  @ NVIC_ISER0: B3.4.4 in ARMv7-M Reference Manual
  ldr r0, =NVIC_ISER0
  ldr r1, =(1 << 6) @ set the 6th bit since NVIC_GPIOTE_ID = 6
  str r1, [r0]
  
loop:                       @ Infinite loop to display the beating heart animation

  @ The box animation to give the effect of a beating heart
  ldr r0, =0b01110          
  bl write_column_pins
  ldr r0, =0b01110
  bl write_row_pins

  bl delay1

  ldr r0, =0b10001          @ The specified column to be displayed
  bl write_column_pins
  ldr r0, [r5, #16]         @ Loading the data from memory
  bl write_row_pins

  bl delay2

  ldr r0, =0b01010
  bl write_column_pins
  ldr r0, [r5, #12]
  bl write_row_pins

  bl delay2

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2

  b loop

delay1:  @ Longer delay
  ldr r2, =800000
  delayloop1:
  subs r2, 1
  beq enddelay1
  b delayloop1
enddelay1:
  bx lr

delay2:  @ Shorter delay
  ldr r2, =100500
  delayloop2:
  subs r2, 1
  beq enddelay2
  b delayloop2
enddelay2:
  bx lr
  
.size main, .-main

.global GPIOTE_IRQHandler
.type GPIOTE_IRQHandler, %function
GPIOTE_IRQHandler:
  @ setup a breakpoint here to check when the interrupt occurs.
  @ interrupt code goes here
  @ check if GPIOTE[0] triggered the interrupt
  ldr r0, =GPIOTE_EVENTS_IN0
  ldr r1, [r0]
  cmp r1, #1
  beq button_a_pressed

  @ check if GPIOTE[1] triggered the interrupt
  ldr r0, =GPIOTE_EVENTS_IN1
  ldr r1, [r0]
  cmp r1, #1
  beq button_b_pressed

  bx lr

@ Event function for when button A is pressed
button_a_pressed:
  @ clear event for Button A
  ldr r0, =GPIOTE_EVENTS_IN0
  ldr r1, =0
  str r1, [r0]
  @ toggle LED for Button A
  @ led_toggle_a
  loop1:
  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay1

  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay1

  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay1

  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #12]
  bl write_row_pins

  bl delay2

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b10001
  bl write_column_pins
  ldr r0, [r5, #16]
  bl write_row_pins

  bl delay2

  ldr r0, =0b01010
  bl write_column_pins
  ldr r0, [r5, #12]
  bl write_row_pins

  bl delay2

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2

  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #16]
  bl write_row_pins

  bl delay2

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #12]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00001
  bl write_column_pins
  ldr r0, [r5, #16]
  bl write_row_pins

  bl delay1 

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay2

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00001
  bl write_column_pins
  ldr r0, [r5, #12]
  bl write_row_pins

  bl delay1 

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay2

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00001
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay1 

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay2

  ldr r0, =0b00001
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay1 

  ldr r0, =0b00001
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay2

  @ Check to see whether button B pressed
  ldr r0, =GPIOTE_EVENTS_IN1
  ldr r1, [r0]
  cmp r1, #1
  beq button_b_pressed 

  b loop1

@ Event function for when button B is pressed
button_b_pressed:
  @ clear event for Button B
  ldr r0, =GPIOTE_EVENTS_IN1
  ldr r1, =0
  str r1, [r0]
  @ toggle LED for Button B
  @ led_toggle_b
loop2:                       
  ldr r0, =0b00001          
  bl write_column_pins
  ldr r0, [r5, #0]         
  bl write_row_pins
  
  bl delay1

  ldr r0, =0b00001
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay1

  ldr r0, =0b00001
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay1

  ldr r0, =0b00001
  bl write_column_pins
  ldr r0, [r5, #12]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay1

  ldr r0, =0b00001
  bl write_column_pins
  ldr r0, [r5, #16]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #12]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #16]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b10001
  bl write_column_pins
  ldr r0, [r5, #16]
  bl write_row_pins

  bl delay2

  ldr r0, =0b01010
  bl write_column_pins
  ldr r0, [r5, #12]
  bl write_row_pins

  bl delay2

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2

  ldr r0, =0b00010
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #12]
  bl write_row_pins

  bl delay1

  ldr r0, =0b00100
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #8]
  bl write_row_pins

  bl delay1

  ldr r0, =0b01000
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay2 

  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #4]
  bl write_row_pins

  bl delay1

  ldr r0, =0b10000
  bl write_column_pins
  ldr r0, [r5, #0]
  bl write_row_pins

  bl delay2
 
 @ Check to see whether button A pressed
  ldr r0, =GPIOTE_EVENTS_IN0
  ldr r1, [r0]
  cmp r1, #1
  beq button_a_pressed
 
  b loop2

.size GPIOTE_IRQHandler, .-GPIOTE_IRQHandler

.data
@ Data structure
image:
  .word 0b00110 @ Column 1
  .word 0b01111 @ Column 2
  .word 0b11110 @ Column 3
  .word 0b01111 @ Column 4
  .word 0b00110 @ Column 5