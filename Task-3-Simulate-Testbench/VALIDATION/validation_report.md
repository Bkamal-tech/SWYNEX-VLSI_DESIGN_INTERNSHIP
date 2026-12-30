# Task 3 – Validation Report

## 1. Objective
To validate the digital controller through simulation
using normal input data and separate validation inputs.

## 2. Test Results

| Test ID | Scenario | Test Cases | Passed | Failed |
|---------|----------|------------|--------|--------|
| T01 | Normal Input | 16 | 16 | 0 |
| T02 | Missing Input | 1 | 1 | 0 |
| T03 | Constraint Violation | 1 | 1 | 0 |
| Total | All Tests | 18 | 18 | 0 |

## 3. Validation Outcome
All 18 test cases passed successfully.

Missing input and non-binary input values were
detected and rejected by the testbench.

## 4. Evidence
- Simulation log: ../SIMULATION/simulation_log.txt
- Waveform data: ../SIMULATION/controller_wave.vcd
- Waveform screenshot: ../EVIDENCE/Task3_Controller_Waveform.png

## 5. Assumptions and Decisions
- Reused the Task 2 controller RTL.
- Clock frequency: 100 MHz.
- Clock period: 10 ns.
- Reset is active-high and synchronous.
- Invalid input records are rejected before being
  applied to the controller.

## 6. Limitations
- Verification was performed through simulation only.
- Physical hardware behaviour was not tested.
- Testing was limited to the supplied data and
  defined validation scenarios.