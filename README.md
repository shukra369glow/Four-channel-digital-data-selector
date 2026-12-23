# Four-Channel Digital Data Selector (4:1 Multiplexer) on Vicharak Shrike-Lite FPGA

## Introduction
This project implements a 4:1 multiplexer (four-channel digital data selector) using Verilog HDL on a Vicharak Shrike-Lite FPGA board paired with a breadboard hardware setup. Designed around the core idea of choosing one signal from several possibilities, it uses two select lines (`S1`, `S0`) to route one of four data inputs (`I0`–`I3`) to a single output (`Y`).

## Explanation
In the Verilog design (`mux_4x1_ifelse`), behavioral `if / else if` logic inside an `always @(*)` block treats `S1` and `S0` as a two-bit address (`00` → `I0`, `01` → `I1`, `10` → `I2`, `11` → `I3`). On the breadboard, six push buttons provide the data and select signals with 10kΩ pull-down resistors so unpressed buttons stay at logic `0` and pressed buttons send 3.3V (`1`). The FPGA drives a red LED through a 330Ω current-limiting resistor to indicate output `Y`, while power and programming are supplied over USB-C.

## Conclusion
By combining Verilog HDL modeling, simulation planning, and physical breadboard verification with the Vicharak Shrike-Lite FPGA, the project demonstrates how digital selection works in practice. Reference materials in the repository—including `4x1_MUX_Review1.pptx`, the connection diagram, and the test photographs—document the setup and test cases used to check input selection.

## Real-Life Uses of a 4:1 Multiplexer

* **Processors and ALUs:** Route operands, registers, or instruction results into shared execution units.


* **Communication systems:** Support time-division multiplexing so multiple signals can share a single transmission channel.


* **Memory and register banks:** Select which data line or address bus feeds the next stage.


* **IoT and sensor hubs:** Pick one active sensor reading at a time for sampling or logging.


* **Everyday consumer gear:** Mirror the same "many inputs, one output" switching idea used when choosing among HDMI, streaming, or cable sources on a TV.

From a single blinking LED on a breadboard to the engines inside modern electronics, you have turned a textbook rule into something you can actually wire up and see work—kept building, kept experimenting, and enjoyed every bit of our project showcase!
