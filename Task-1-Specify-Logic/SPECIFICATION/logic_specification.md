
# SWYNEX VLSI Internship – Task 1
## Digital Logic Specification

### 1. Objective
Specify a four-input digital logic function using
the supplied practice dataset.

### 2. Input and Output Signals

| Signal | Direction | Description |
|---|---|---|
| reset | Input | Reset control |
| enable | Input | Enable control |
| input_a | Input | Data input A |
| input_b | Input | Data input B |
| y | Output | Logic output |

### 3. Boolean Expression

Y = (~reset) AND enable AND input_a AND input_b

### 4. Functional Description

The output Y becomes HIGH only when:
- reset = 0
- enable = 1
- input_a = 1
- input_b = 1

For every other valid binary input combination,
the output remains LOW.

### 5. Design Assumptions

- All four inputs are binary signals (0 or 1).
- Reset is interpreted as active-HIGH.
- The function is treated as combinational logic.
- No clock signal or sequential state is specified
  in the supplied dataset.
- The Boolean expression is inferred from the
  supplied 16-record practice dataset.

### 6. Clock and Reset Assumptions

No clock input is provided in the dataset.
Therefore, no clock edge or timing behaviour
is defined.

When reset = 1, the output is LOW regardless
of the other input values.

The reset timing and synchronous/asynchronous
reset behaviour are not specified.

### 7. Limitations

- The original dataset covers only binary inputs.
- Unknown (X) and high-impedance (Z) behaviour
  are not defined by the dataset.
- Missing and non-binary input rejection will be
  treated as additional validation policies.
- No physical hardware behaviour is established.
