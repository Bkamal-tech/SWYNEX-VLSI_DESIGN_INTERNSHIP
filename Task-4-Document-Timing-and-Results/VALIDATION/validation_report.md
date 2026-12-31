# Task 4 – Validation Report

## 1. Objective

The objective of this validation report is to document the verification of the digital controller using normal input data and additional validation scenarios.

The validation process checks whether the simulation produces the expected output and correctly identifies missing or invalid input data.

## 2. Validation Environment

| Item | Description |
|---|---|
| Design | Sequential Digital Controller |
| Language | Verilog HDL |
| Simulator | Icarus Verilog |
| Waveform Viewer | GTKWave |
| Normal Input | practice-data.csv |
| Clock Period | 10 ns |
| Clock Frequency | 100 MHz |

## 3. Validation Test Cases

### T01 – Normal Input Validation

**Objective:** Verify the controller using the 16 records from the supplied practice-data.csv file.

**Expected Result:** Each observed controller output should match its corresponding expected_output value.

**Observed Result:** All 16 test cases passed. Test case T08 correctly produced output 1, while the remaining cases produced output 0.

**Status:** PASS

### T02 – Missing Input Validation

**Objective:** Check whether the testbench identifies and rejects a record containing a missing input value.

**Expected Result:** The missing input should be detected and rejected.

**Observed Result:** The testbench detected the missing input condition.

**Status:** PASS

### T03 – Invalid Input Validation

**Objective:** Check whether the testbench identifies and rejects an input value outside the permitted binary range.

**Expected Result:** The invalid input value should be detected and rejected.

**Observed Result:** The testbench detected and rejected the invalid value.

**Status:** PASS

## 4. Validation Summary

| Test Case | Description | Expected Result | Observed Result | Status |
|---|---|---|---|---|
| T01 | Normal input tests | 16 matching outputs | 16 passed | PASS |
| T02 | Missing input | Detect and reject | Detected and rejected | PASS |
| T03 | Invalid input | Detect and reject | Detected and rejected | PASS |

### Overall Results

| Parameter | Result |
|---|---:|
| Total tests | 18 |
| Passed tests | 18 |
| Failed tests | 0 |
| Overall status | ALL TESTS PASSED |

## 5. Validation Evidence

The following evidence supports the validation results:

- `EVIDENCE/Task4_Simulation_Results.png` – Console output showing the 18 passing tests.
- `EVIDENCE/Task4_Timing_Waveform.png` – GTKWave waveform showing the controller's sequential timing behaviour.

## 6. Conclusion

The digital controller successfully passed all 18 verification tests.

Normal input functionality was verified using the supplied practice data. Additional validation scenarios confirmed that missing and invalid input conditions were detected and rejected.

The validation results were documented to provide clear evidence of the simulation process and its outcomes.