# Task 2 – Validation Report

## 1. Objective
To verify the functionality of the sequential digital controller using the supplied synthetic practice dataset and additional testbench checks.

## 2. Test Environment
- Simulator: Icarus Verilog 12.0
- Waveform Viewer: GTKWave
- Design: `RTL/controller.v`
- Testbench: `TESTBENCH/controller_tb.v`
- Input: `INPUT_FILES/practice-data.csv`

## 3. Validation Results

| Test ID | Test Description | Expected Result | Observed Result | Status |
|---|---|---|---|---|
| T01–T16 | All supplied CSV combinations | Match expected outputs | 16/16 matched | PASS |
| V01 | Unknown input (`X`) | Unknown propagates to output | Output became X | PASS |
| V02 | Synthetic missing-value marker (-1) | Reject non-binary value | Rejected | PASS |
| V03 | Invalid value (2) | Reject non-binary value | Rejected | PASS |

## 4. Overall Summary

- Total checks: 19
- Passed: 19
- Failed: 0

**Overall Result: ALL TESTS PASSED**

## 5. Evidence
- `../EVIDENCE/controller_waveform.png`
- `../EVIDENCE/simulation_results.png`

## 6. Limitations and Observations
1. The controller was verified through simulation only.
2. The 100 MHz clock and synchronous active-high reset are additional assumptions.
3. The initial output is unknown until the first active clock edge.
4. The X test checks Verilog four-state simulation behaviour.
5. Missing-value and invalid-value checks exercise a testbench validation function; they do not validate malformed CSV parsing or hardware rejection.

## 7. Conclusion
The sequential controller matched all 16 supplied expected outputs. Three additional testbench checks also passed. The simulation completed with zero reported failures.