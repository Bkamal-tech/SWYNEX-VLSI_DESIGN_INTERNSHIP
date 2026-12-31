# Task 4 – Document Timing and Results

## SWYNEX Technologies – VLSI Design Internship

### Project Overview

This task focuses on documenting the timing behaviour and simulation results of a sequential digital controller using Verilog HDL.

The controller was simulated using Icarus Verilog, and its waveform was analysed using GTKWave.

The objective was to verify the controller's functionality, document clock timing assumptions, and prepare a reproducible simulation report.

## Tools Used

- Visual Studio Code
- Icarus Verilog
- GTKWave
- PowerShell

## Project Structure

```text
Task-4-Document-Timing-and-Results/
│
├── EVIDENCE/
│   ├── Task4_Timing_Waveform.png
│   └── Task4_Simulation_Results.png
│
├── INPUT_FILES/
│   ├── practice-data.csv
│   ├── data-dictionary.csv
│   └── validation-template.csv
│
├── REPORT/
│   └── simulation_report.md
│
├── RTL/
│   └── controller.v
│
├── SIMULATION/
│   ├── controller.vvp
│   └── controller_wave.vcd
│
├── TESTBENCH/
│   └── controller_tb.v
│
├── TIMING_ANALYSIS/
│   └── timing_analysis.md
│
└── VALIDATION/
    └── validation_report.md
```

## Clock Configuration

| Parameter | Value |
|---|---|
| Clock period | 10 ns |
| Frequency | 100 MHz |
| HIGH duration | 5 ns |
| LOW duration | 5 ns |
| Duty cycle | 50% |
| Triggering edge | Positive edge |

## Simulation and Verification

The supplied practice data was used for normal input verification.

Additional validation scenarios checked missing and invalid input conditions.

### Verification Summary

| Parameter | Result |
|---|---:|
| Total tests | 18 |
| Passed | 18 |
| Failed | 0 |
| Status | ALL TESTS PASSED |

## How to Run

Open PowerShell in the Task 4 project directory.

### 1. Compile

```powershell
iverilog -Wall -s controller_tb -o SIMULATION/controller.vvp RTL/controller.v TESTBENCH/controller_tb.v
```

### 2. Run simulation

```powershell
vvp SIMULATION/controller.vvp
```

### 3. View waveform

```powershell
gtkwave SIMULATION/controller_wave.vcd
```

## Documentation

- `REPORT/simulation_report.md` – Simulation procedure, verification results and limitations.
- `TIMING_ANALYSIS/timing_analysis.md` – Clock configuration and timing observations.
- `EVIDENCE/` – Waveform and simulation screenshots.

## Assumptions and Limitations

This project documents RTL simulation behaviour only.

Physical gate delays, setup and hold times, clock skew and timing slack were not measured. No static timing analysis or physical hardware signoff was performed.

## Conclusion

The sequential digital controller was successfully simulated and verified with 18 passing tests and zero failures.

The timing behaviour, waveform observations and simulation results were documented to support reproducibility and technical understanding.

**Internship:** SWYNEX Technologies  
**Domain:** VLSI Design  
**Task:** Task 4 – Document Timing and Results