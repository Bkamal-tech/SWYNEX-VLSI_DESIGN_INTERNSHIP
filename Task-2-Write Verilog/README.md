# Task 2 – Write Verilog
## SWYNEX VLSI Design Internship

### 1. Project Overview
This task implements a sequential digital controller using Verilog HDL. The design is based on the Boolean logic identified in Task 1 and extends it with clocked behaviour.

### 2. Tools Used
- Visual Studio Code
- Icarus Verilog 12.0
- GTKWave
- Verilog HDL

### 3. Input Dataset
The supplied synthetic practice dataset contains 16 records with the following fields:

- case_id
- reset
- enable
- input_a
- input_b
- expected_output

The original input files are preserved in the `INPUT_FILES` directory.

### 4. Design Implementation
The controller updates its output on the rising edge of the clock.

Logic:
- If reset = 1, output y = 0.
- Otherwise, y = enable AND input_a AND input_b.

The design uses a synchronous active-high reset.

### 5. Assumptions
- Clock frequency: 100 MHz (10 ns period).
- Reset is synchronous and active-high.
- Output updates only on the rising edge of the clock.
- All functional inputs are binary (0 or 1).
- Clock and reset timing are additional design assumptions because the supplied dataset does not specify sequential behaviour.

### 6. Verification Method
A Verilog testbench (`controller_tb.v`) was developed to:

1. Generate a clock signal.
2. Read the supplied practice dataset.
3. Apply input combinations to the controller.
4. Compare expected and observed outputs.
5. Perform additional unknown-value and synthetic input-validation checks.
6. Generate a VCD waveform for GTKWave.

### 7. Verification Results

| Test | Description | Result |
|---|---|---|
| T01–T16 | CSV-based functional verification | 16/16 PASS |
| V01 | Unknown input propagation | PASS |
| V02 | Synthetic missing-value validation | PASS |
| V03 | Synthetic invalid-value validation | PASS |

**Total tests:** 19  
**Passed:** 19  
**Failed:** 0

### 8. Evidence and Outputs
- `SPECIFICATION/sequential_controller_diagram.png` – Sequential controller logic diagram and illustrative timing representation.
- `EVIDENCE/controller_waveform.png` – GTKWave simulation waveform.
- `EVIDENCE/simulation_results.png` – Terminal verification output.
- `EVIDENCE/csv_validation_results.png` – External CSV validation evidence.
- `SIMULATION/controller_wave.vcd` – Generated simulation waveform data.

### 9. Limitations
- This is a simulation-only project; no physical hardware implementation was performed.
- The supplied dataset does not specify clock timing or sequential behaviour.
- The unknown input test is an HDL simulation check.
- Missing-value and invalid-value checks are testbench-level synthetic validation checks, not hardware input rejection mechanisms or full CSV parser validation.

### 10. Conclusion
The sequential digital controller was implemented and verified successfully using Icarus Verilog. All 16 supplied dataset cases and three additional testbench checks passed, with zero reported failures.