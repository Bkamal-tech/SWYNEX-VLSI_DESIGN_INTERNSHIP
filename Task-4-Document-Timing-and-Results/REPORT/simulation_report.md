# Task 4 – Simulation Report

## 1. Project Overview

**Project:** Digital Controller Simulation  
**Internship:** SWYNEX Technologies – VLSI Design Internship  
**Task:** Task 4 – Document Timing and Results

The purpose of this task is to simulate a digital controller, observe its timing behaviour, verify its output against supplied practice data, and document the simulation results.

## 2. Tools and Environment

| Tool | Purpose |
|---|---|
| Visual Studio Code | RTL and testbench editing |
| Icarus Verilog | Verilog compilation and simulation |
| GTKWave | Waveform analysis |
| PowerShell | Running commands and checking files |

## 3. Design Description

The controller is a sequential digital circuit implemented using Verilog HDL.

It uses the following inputs:

- `clk` – Clock signal
- `reset` – Synchronous active-high reset
- `enable` – Enable control
- `input_a` – First logic input
- `input_b` – Second logic input

The output is:

- `y` – Controller output

The output is updated at the positive edge of the clock.

When reset is HIGH, the output becomes LOW. Otherwise, the output follows the AND operation of enable, input_a and input_b.

## 4. Input Data

The supplied `practice-data.csv` file was used as the normal simulation input.

The file contains 16 test records with the following fields:

`case_id, reset, enable, input_a, input_b, expected_output`

The original practice data was retained for simulation.

Additional validation inputs were used to check missing and invalid input conditions.

## 5. Simulation Procedure

The following procedure was performed:

1. Prepared the Verilog controller RTL.
2. Prepared the testbench for CSV-based input verification.
3. Compiled the RTL and testbench using Icarus Verilog.
4. Executed the compiled simulation.
5. Compared observed outputs with expected outputs.
6. Generated the VCD waveform file.
7. Opened the waveform in GTKWave.
8. Observed the clock, reset, input signals and output.
9. Documented timing assumptions and simulation results.

## 6. Clock and Timing Configuration

| Parameter | Value |
|---|---|
| Clock period | 10 ns |
| Clock frequency | 100 MHz |
| HIGH duration | 5 ns |
| LOW duration | 5 ns |
| Duty cycle | 50% |
| Triggering edge | Positive edge |

The timing configuration was used to observe the sequential behaviour of the controller.

## 7. Verification Results

The simulation included normal input tests and additional validation tests.

| Test ID | Test Description | Expected Result | Observed Result |
|---|---|---|---|
| T01 | 16 normal input cases | Match supplied expected outputs | 16 passed |
| T02 | Missing input | Detect and reject missing input | PASS |
| T03 | Invalid input value | Detect and reject invalid value | PASS |

### Overall Verification Summary

| Parameter | Result |
|---|---:|
| Total tests | 18 |
| Passed tests | 18 |
| Failed tests | 0 |
| Overall result | ALL TESTS PASSED |

## 8. Evidence

The following evidence was generated during the simulation:

1. `EVIDENCE/Task4_Timing_Waveform.png` – GTKWave timing waveform.
2. `EVIDENCE/Task4_Simulation_Results.png` – Simulation console results.

The waveform demonstrates the clock-driven output behaviour, while the console screenshot documents the verification results.

## 9. Assumptions and Limitations

### Assumptions

- The clock period is fixed at 10 ns.
- The controller operates on the positive edge of the clock.
- Reset is synchronous and active HIGH.
- Inputs are assumed to be stable around the sampling edge.

### Limitations

- The simulation is based on RTL-level behaviour.
- Physical gate delays were not modelled.
- Setup time and hold time were not measured.
- No static timing analysis was performed.
- No FPGA or ASIC hardware implementation was performed.
- The results do not represent physical timing closure or hardware signoff.

## 10. Conclusion

The digital controller was successfully simulated and verified using Icarus Verilog.

All 18 verification tests passed, with no failed tests. The generated waveform was inspected using GTKWave to understand the clock-driven sequential behaviour.

The timing assumptions, simulation procedure, verification results and limitations were documented to provide a reproducible record of the design simulation.

This task strengthened the understanding of sequential timing behaviour, RTL simulation, waveform analysis and technical documentation.