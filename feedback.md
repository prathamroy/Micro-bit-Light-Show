---
mark: 60

section_marks:
  analysis: 15
  code: 30
  design: 15
---

## Code
Strong start on your code! There are a few things you can do to improve it. Firstly, you should not be running main tasks, like your rendering loop, in the interrupt handler. A way around this would be to have this code running in a main function, and have the interrupt handler modify some state in memory (e.g. have a memory location be 0 or 1 for left or right). Then, the loop in your main function can read from this value to determine its own behaviour. This way, you only spend a small period in the interrupt handler. Also, in this rendering loop, it seems like you could have made better use of for loops to drastically reduce the length of this code. Since you have re-written the same code block multiple times with different offset values and different column masks, you could instead compile this into one for loop that uses shifts and adds to accumulate those values.

## Design
Unfortunately, due to limitations in your code section, you were unable to discuss as much as we had hoped in your report.

## Analysis
You could have earned a better mark in your analysis section by discussing the design decisions you made. What were the other options you had, and why did you choose to go the direction you did? E.g. why not use for loops within the rendering, why put the render loop in the interrupt handler as opposed to a main function, etc.



