# COMP 2300 DESIGN REPORT
## PRATHAM ROY, U7442650


**Design**

The given implementation provides a micro light show on the microbit. This is implemented uing an ARMv7 assembly program that uses the LED array on the microbit to create a changing light experience. The displayed animation is that of a heart moving from left to right of the display screen. 

**Implementation**

The implementation of the light show in the microbit follows the approach used in the lab exercises. To ensure that the display never stops, an infinite loop is used. This loop continuously calls itself, allowing the program to keep running indefinitely. To make the program independent of a connected computer, the code is uploaded to the microbit. This means that even when the microbit is powered solely through the USB cable and not connected to a computer, the program will still run.
The moving heart animation is achieved by utilizing multiple instances of the library functions **write_column_pins** and **write_row_pins**. These functions are called with appropriate arguments depending on the state of the heart shape that needs to be displayed. By loading the necessary arguments into a register, the program controls which LEDs should be lit to form the desired shape. In order to create the effect of a continuous display moving towards the right, a shorter delay is introduced between two consecutive columns of the heart shape. This shorter delay ensures that the animation appears to be smoothly shifting to the right, giving the impression of a moving heart.
By combining these techniques, the microbit is capable of displaying a continuously moving heart animation that meets the specifications outlined in the project requirements.

To enable and configure the SysTick timer on the microbit, the memory-mapped address of the SysTick Control and Status Register is loaded into a register. Then, the enable and the clock source bits in the register are set by performing a logical OR operation with the desired values. The modified value is then stored back to the memory-mapped address, which enables the SysTick timer. In order to ensure that the timer remains active, an infinite loop is implemented, allowing the program to keep running while the SysTick timer is active. The countdown of the timer is then monitored by reading the current value of the timer register using the SysTick Current Value Register.

**Analysis**

A data structure is used to store the corresponding values for the heart pattern into memory. By accessing the appropriate values from this data structure, the program can determine which LEDs should be lit for each column of the heart animation.
The moving heart animation is achieved by using different delay functions, which have diferrent delay values that are carefully chosen to accurately represent the desired animation speed. The specific delay values are determined based on the desired timing and the visual effect being aimed for. The delay function calls two helper functions, which help in both exiting the loop and also moving towards the end/terminationg case of the loop.
By leveraging the knowledge from the lecture slides and the referenced sections of the schematics, the implementation of the scanned display for the moving heart animation becomes feasible and effective. These resources contribute significantly towards the understanding of the underlying principles and the practical considerations for achieving the desired animation on the microbit

The assembly code is largely influenced by the tasks present in the lab file for week ten and eleven. The adherence to assembly programming standards enhances the readability and maintainability of the code, making it easier for future modifications or optimizations. The implementation of the light show  demonstrates effective use of memory to encode the display patterns. It allowes for the flexibility to change what is being displayed. By modifying the values in this data structure, different patterns or animations can be easily achieved without requiring extensive changes to the code. This design choice ensures that the code is highly adaptable and allows for quick customization of the displayed content. By utilizing multiple instances of library functions, appropriate delay functions, and helper functions, the program goes beyond the basic scanning display to create a visually appealing and continuously moving animation. 

**References**

1. micro:bit developer community, Schematics, micro:bit Circuit Schematics, assembly and test point map <br>
https://tech.microbit.org/hardware/schematic/#v2-pinmap 

2. Arm®v7-M Architecture Reference Manual <br>
https://github.com/bschuetze/comp2300-2023-content/raw/main/resources/ARMv7-M-architecture-reference-manual.pdf
