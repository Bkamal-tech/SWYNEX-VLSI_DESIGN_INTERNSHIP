# SWYNEX VLSI Internship – Task 1
## Specify Logic

### 1. Project Overview

This task specifies a digital logic function using the synthetic practice dataset provided by SWYNEX.

The objective is to understand the input-output relationship, derive the Boolean expression, implement the logic in Verilog HDL and validate its behaviour through simulation.

### 2. Tools Used

- Visual Studio Code
- Icarus Verilog 12.0
- GTKWave
- Verilog HDL
- Windows PowerShell (CSV input validation)

### 3. Folder Structure

- `INPUT_FILES/` – Original SWYNEX CSV files
- `SPECIFICATION/` – Logic specification and derived truth table
- `RTL/` – Verilog implementation
- `TESTBENCH/` – Simulation testbench
- `SIMULATION/` – Compiled simulation files and VCD waveform
- `VALIDATION/` – Validation report, working validation CSV and synthetic test inputs
- `EVIDENCE/` – Screenshots and visual evidence
- `README.md` – Project documentation

### 4. Derived Logic

Boolean expression:

```verilog
Y = ~reset & enable & input_a & input_b;
```

Output is HIGH only when reset is LOW and all remaining inputs are HIGH.

### 5. Workflow

1. Inspected the supplied practice dataset and data dictionary.
2. Identified all 16 binary input combinations.
3. Derived the Boolean expression.
4. Documented clock and reset assumptions.
5. Implemented the logic using Verilog.
6. Compiled the RTL using Icarus Verilog.
7. Created a testbench to verify all 16 combinations.
8. Ran simulation and inspected the waveform using GTKWave.
9. Created synthetic missing-input and invalid-input test cases.
10. Used PowerShell to detect missing and non-binary CSV values.
11. Recorded validation results and supporting evidence.

### 6. Validation and Simulation Summary

### 6. Validation and Simulation Summary

#### 6.1 RTL Simulation

- Simulator: Icarus Verilog 12.0
- Total binary input combinations tested: 16
- Passed: 16
- Failed: 0

All 16 binary input combinations were tested using a self-checking Verilog testbench. The observed output matched the expected output for every combination.

#### 6.2 CSV Input Validation

Additional synthetic CSV files were created to test missing and invalid input values.

| Test | Description | Expected Behaviour | Observed Result |
|---|---|---|---|
| T01 | Normal binary inputs | Output should match the truth table | All 16 combinations matched – PASS |
| T02 | Missing input | Empty input should be detected | Empty `input_a` detected – PASS |
| T03 | Constraint violation | Non-binary input should be detected | Invalid value `2` detected in `input_a` – PASS |

CSV input validation was performed separately using Windows PowerShell, not through the Verilog RTL simulation.

#### 6.3 Waveform Verification

The simulation waveform was inspected using GTKWave.

- The output `y` was HIGH only for the valid combination where reset = 0, enable = 1, input_a = 1 and input_b = 1.
- The output remained LOW for all other binary combinations.
- The extended verification waveform also displays the expected output, pass counter and fail counter.

#### 6.4 Evidence Files

- `EVIDENCE/truth_table.png`
- `EVIDENCE/waveform.png`
- `EVIDENCE/full_verification_waveform.png`
- `EVIDENCE/simulation_results.png`
- `EVIDENCE/csv_validation_results.png`

### 7. Assumptions and Limitations

- Reset is interpreted as active-HIGH based on the supplied dataset.
- The function is treated as combinational logic.
- No clock signal is specified in the dataset.
- Synchronous and asynchronous reset timing are not defined.
- Missing and non-binary inputs were checked using separate synthetic CSV files.
- No physical hardware implementation was performed.
- The derived Boolean expression is based on the supplied practice dataset.

### 8. Reproducibility

Run the following commands from the SWYNEX project root directory.

**Compile:**

```bash
iverilog -g2012 -s logic_controller_tb -o Task-1-Specify-Logic/SIMULATION/logic_controller_tb.vvp Task-1-Specify-Logic/RTL/logic_controller.v Task-1-Specify-Logic/TESTBENCH/logic_controller_tb.v
```

**Simulate:**

```bash
vvp Task-1-Specify-Logic/SIMULATION/logic_controller_tb.vvp
```

**Open waveform:**

```bash
gtkwave Task-1-Specify-Logic/SIMULATION/logic_controller.vcd
```

### 9. Conclusion

The implemented RTL matched the expected outputs for all 16 binary input combinations.

Additional CSV validation successfully detected missing and non-binary input values.

This task established the logic specification, documented its assumptions and demonstrated functional verification through simulation and input validation.