# Task 3 – Simulation Specification

## 1. Objective
To simulate and verify the digital controller using the supplied practice dataset and additional validation inputs.

## 2. Reference Design
The sequential digital controller developed in Task 2 is reused without changing its functionality.

## 3. Simulation Test Scenarios

### T01 – Normal Input Verification
Verify all 16 supplied binary input combinations against their expected outputs.

### T02 – Missing Input Detection
Identify and reject CSV records containing missing or empty input fields.

### T03 – Constraint Violation
Identify and reject input values outside the permitted binary range (0 and 1).

## 4. Simulation Assumptions
- Clock frequency: 100 MHz.
- Clock period: 10 ns.
- Reset: Active-high synchronous reset.
- Output updates at the rising clock edge.
- Controller inputs must be binary.

## 5. Verification Criteria
A test passes when the observed output matches the expected output. Invalid CSV records must be detected before being applied to the controller.

## 6. Limitations
- Verification is performed through simulation.
- Physical hardware behaviour is not tested.
- Testing is limited to the supplied design and defined validation scenarios.