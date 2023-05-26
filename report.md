# COMP 2300 DESIGN REPORT
## PRATHAM ROY, U7442650


**Design**

The given implementation provides a micro light show on the micro:bit. This is implemented uing an ARMv7 assembly program that uses the LED array on the microbit to create a changing light experience. The displayed animation is that of a heart moving from left to right of the display screen. 

**Implementation**

The implementation of the light show is largely followed up from the exercises done in the lab. In order for the display to meet the specification of never stopping, a loop is used which keeps on calling itself and makes an infite loop. The code is uploaded to achive the capability of working when the microbit is powered over the USB cable but not connected to a computer. A moving heart animation is displayed by using multiple instances of the library functions write_column_pins and write_row_pins, with appropriate arguments, which are loaded into a register depending the state of the heart shape that is to be displayed, and a shorter delay between two consecutive columns, to return the effect of a continuous display moving towards the right.

To enable and configure the SysTick timer on the microbit, the memory-mapped address of the SysTick Control and Status Register is loaded into a register. Then, the enable and the clock source bits in the register are set by performing a logical OR operation with the desired values. The modified value is then stored back to the memory-mapped address, which enables the SysTick timer. In order to ensure that the timer remains active, an infinite loop is implemented, allowing the program to keep running while the SysTick timer is active. The countdown of the timer is then monitored by reading the current value of the timer register using the SysTick Current Value Register.

**Analysis**

A data structure is used to store the corresponding values for the heart pattern into memory. This data is then loaded from memory into a register depending on the respective column.
The moving heart animation is achieved by using different delay functions, which have differnt delay values in order to accurately represent the animation. The delay function calls two helper functions, which help in both exiting the loop and also moving towards the end/terminationg case of the loop.
The lecture slides as well as the referenced sections of the schematics were a massive contributor to the implementation of the scanned display. 

**References**

1. micro:bit developer community, Schematics, micro:bit Circuit Schematics, assembly and test point map <br>
https://tech.microbit.org/hardware/schematic/#v2-pinmap 

2. Arm®v7-M Architecture Reference Manual <br>
https://github.com/bschuetze/comp2300-2023-content/raw/main/resources/ARMv7-M-architecture-reference-manual.pdf
