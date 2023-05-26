.syntax unified
.global main

.type main, %function
main:
    bl init_leds
    ldr r3, =ADR_SYST_CSR   
    ldr r1, [r3]        
    orr r1, r1, #0x07    
    str r1, [r3]         
    ldr r2, =ADR_SYST_CVR   
    ldr r4, [r2]         
loop:
    ldr r5, =image1
    bl loop1
    ldr r5, =image2
    bl loop1
    ldr r5, =image3
    bl loop1
    ldr r5, =image4
    bl loop1
    ldr r5, =image
    bl loop1
    ldr r5, =image5
    bl loop1
    ldr r5, =image6
    bl loop1
    ldr r5, =image7
    bl loop1
    ldr r5, =image8
    bl loop1
  bl inf_loop

  loop1 :
    ldr r0, =0b00001
    bl write_column_pins
    ldr r0, [r5,#0]
    bl write_row_pins
    
    ldr r0, =0b00001
    bl write_column_pins
    ldr r0, =0b00000
    bl write_row_pins
    
    ldr r0, =0b00010
    bl write_column_pins
    ldr r0, [r5,#4]
    bl write_row_pins
    
    ldr r0, =0b00010
    bl write_column_pins
    ldr r0, =0b00000
    bl write_row_pins
    
    ldr r0, =0b00100
    bl write_column_pins
    ldr r0, [r5,#8]
    bl write_row_pins
    
    ldr r0, =0b00100
    bl write_column_pins
    ldr r0, =0b00000
    bl write_row_pins
    
    ldr r0, =0b01000
    bl write_column_pins
    ldr r0, [r5,#12]
    bl write_row_pins
    
    ldr r0, =0b01000
    bl write_column_pins
    ldr r0, =0b00000
    bl write_row_pins
    
    ldr r0, =0b10000
    bl write_column_pins
    ldr r0, [r5,#16]
    bl write_row_pins
    
    ldr r0, =0b10000
    bl write_column_pins
    ldr r0, =0b00000
    bl write_row_pins
    b loop
  
inf_loop:
  nop
  b inf_loop


.data
image:
  .word 0b00110 @ Column 1
  .word 0b01111 @ Column 2
  .word 0b11110 @ Column 3
  .word 0b01111 @ Column 4
  .word 0b00110 @ Column 5

image1:
  .word 0b00000 @ Column 1
  .word 0b00000 @ Column 2
  .word 0b00000 @ Column 3
  .word 0b00000 @ Column 4
  .word 0b00110 @ Column 5

  image2:
  .word 0b00000 @ Column 1
  .word 0b00000 @ Column 2
  .word 0b00000 @ Column 3
  .word 0b00110 @ Column 4
  .word 0b01111 @ Column 5

  image3:
  .word 0b00000 @ Column 1
  .word 0b00000 @ Column 2
  .word 0b00110 @ Column 3
  .word 0b01111 @ Column 4
  .word 0b11110 @ Column 5

  image4:
  .word 0b00000 @ Column 1
  .word 0b00110 @ Column 2
  .word 0b01111 @ Column 3
  .word 0b11110 @ Column 4
  .word 0b01111 @ Column 5

  image5:
  .word 0b01111 @ Column 1
  .word 0b11110 @ Column 2
  .word 0b01111 @ Column 3
  .word 0b00110 @ Column 4
  .word 0b00000 @ Column 5

  image6:
  .word 0b11110 @ Column 1
  .word 0b01111 @ Column 2
  .word 0b00110 @ Column 3
  .word 0b00000 @ Column 4
  .word 0b00000 @ Column 5
  
  image7:
  .word 0b01111 @ Column 1
  .word 0b00110 @ Column 2
  .word 0b00000 @ Column 3
  .word 0b00000 @ Column 4
  .word 0b00000 @ Column 5

  image8:
  .word 0b00110 @ Column 1
  .word 0b00000 @ Column 2
  .word 0b00000 @ Column 3
  .word 0b00000 @ Column 4
  .word 0b00000 @ Column 5