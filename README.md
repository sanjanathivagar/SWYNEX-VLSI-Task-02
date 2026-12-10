# SWYNEX Internship – Task 2
## Digital Controller Design Using Verilog HDL

### Project Overview
This project implements a digital controller using Verilog Hardware Description Language (HDL).

### Boolean Expression
`Y = (~reset) & enable & input_a & input_b`

### Tools Used
- EDA Playground
- Verilog HDL
- Digital Logic Simulation

### Project Files
- `design.sv` – Digital controller design.
- `testbench.sv` – Testbench for functional verification.
- `simulation_validation.png` – Design code screenshot.
- `additional_validation.png` – Testbench code screenshot.
- `task2_simulation.png` – Simulation results.

### Testing
The design was verified using:
- 16 binary input combinations.
- Normal input condition.
- Unknown input condition.
- Unknown reset condition.

### Results
All 19 test conditions passed successfully in simulation.

### Conclusion
The digital controller was successfully designed and verified using Verilog HDL. All tested conditions produced the expected outputs.
