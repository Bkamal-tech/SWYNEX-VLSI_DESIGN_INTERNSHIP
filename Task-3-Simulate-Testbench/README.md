# Task 3 – Simulate Testbench

## 1. Project Overview
This task focuses on simulating and verifying a sequential digital controller using Verilog and Icarus Verilog.

The existing controller design from Task 2 was reused without changing its functionality.

## 2. Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## 3. Folder Structure
- `INPUT_FILES/` – Supplied practice data and validation CSV files.
- `RTL/` – Controller Verilog design.
- `TESTBENCH/` – Simulation testbench.
- `SIMULATION/` – Compiled simulation, waveform and simulation log.
- `SPECIFICATION/` – Simulation specification.
- `VALIDATION/` – Validation report.
- `EVIDENCE/` – Screenshots of simulation results and waveform.

## 4. Verification Scenarios

| Test | Description | Result |
|---|---|---|
| T01 | Normal input verification (16 cases) | PASS |
| T02 | Missing input detection | PASS |
| T03 | Invalid binary input detection | PASS |

**Total:** 18 tests passed, 0 failed.

## 5. Simulation Assumptions
- Clock frequency: 100 MHz.
- Clock period: 10 ns.
- Active-high synchronous reset.
- Output updates on the rising clock edge.

## 6. Execution Instructions

Compile the design:

```powershell
iverilog -Wall -s controller_tb -o SIMULATION/controller.vvp RTL/controller.v TESTBENCH/controller_tb.v
```

Run the simulation:

```powershell
vvp SIMULATION/controller.vvp
```

Open the waveform:

```powershell
gtkwave SIMULATION/controller_wave.vcd
```

## 7. Limitations
- Verification was performed through simulation only.
- Physical hardware testing was not performed.
- Testing was limited to the supplied data and defined validation scenarios.

## 8. Final Result
All 18 test cases passed successfully. The controller simulation and validation scenarios completed without failures.