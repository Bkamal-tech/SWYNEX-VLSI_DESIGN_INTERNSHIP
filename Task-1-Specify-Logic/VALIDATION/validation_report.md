# Task 1 – Validation Report

## 1. Objective
Validate the digital logic controller using the supplied practice dataset and additional synthetic test inputs.

## 2. Validation Summary

| Test | Description | Expected | Observed | Result |
|---|---|---|---|---|
| T01 | Normal binary inputs | Match truth table | All 16 combinations matched | PASS |
| T02 | Missing input | Detect empty value | Empty input_a detected | PASS |
| T03 | Constraint violation | Detect non-binary value | Value 2 in input_a detected | PASS |

## 3. RTL Simulation

- Simulator: Icarus Verilog 12.0
- Total binary combinations tested: 16
- Passed: 16
- Failed: 0
- Waveform inspected using GTKWave.

## 4. CSV Input Validation

PowerShell was used to inspect two additional synthetic CSV test files.

- `missing_input.csv`: Detected an empty value in `input_a`.
- `invalid_input.csv`: Detected the invalid binary value `2` in `input_a`.

These checks validate the CSV input data separately from the Verilog simulation.

## 5. Evidence

- `EVIDENCE/simulation_results.png`
- `EVIDENCE/waveform.png`
- `EVIDENCE/csv_validation_results.png`
- `EVIDENCE/full_verification_waveform.png`

## 6. Limitations

- The original dataset contains only binary input values.
- Missing and invalid values were checked using PowerShell, not RTL simulation.
- Clock behavior and synchronous/asynchronous reset timing are not specified in the supplied dataset.
- The additional validation inputs are synthetic examples.

## 7. Conclusion

The logic controller matched all 16 supplied binary input combinations. Additional CSV validation successfully detected missing and non-binary values. The results and limitations are documented for reproducibility.