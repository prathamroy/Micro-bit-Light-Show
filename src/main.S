.syntax unified
.global main

.type main, %function
main:
    bl init_leds

    ldr r3, =ADR_SYST_CSR   @ Loading the address of SYST_CSR into r3
    ldr r1, [r3]            @ Loading the current value of the SYST_CSR into r1
    orr r1, r1, #0x07       @ Set the enable bit (bit 0) and clock source bit (bit 2)
    str r1, [r3]            @ Storing the modified value back to SYST_CSR 
    ldr r2, =ADR_SYST_CVR   @ Loading the address of SYST_CVR into r2
    ldr r4, [r2]            @ Loading the current value of the SYST_CVR into r4
  ldr r5, =image        


loop:                       @ Infinite loop to display the animation
  ldr r0, =0b00001          @ The specified column to be displayed
  bl write_column_pins
  ldr r0, [r5, #0]          @ Loading the data from memory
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

  b loop

delay1:  @ Longer delay
  ldr r2, =1000000
  delayloop1:
  subs r2, 1
  beq enddelay1
  b delayloop1
enddelay1:
  bx lr

delay2:  @ Shorter delay
  ldr r2, =100000
  delayloop2:
  subs r2, 1
  beq enddelay2
  b delayloop2
enddelay2:
  bx lr

.data
@ Data structure
image:
  .word 0b00110 @ Column 1
  .word 0b01111 @ Column 2
  .word 0b11110 @ Column 3
  .word 0b01111 @ Column 4
  .word 0b00110 @ Column 5

