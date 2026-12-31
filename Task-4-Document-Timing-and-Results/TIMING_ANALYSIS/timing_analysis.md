# Task 4 – Timing Analysis

## 1. Objective

The objective of this timing analysis is to document the clock behaviour and sequential response of the digital controller using Verilog simulation.

The analysis focuses on clock period, frequency, rising-edge triggering, reset behaviour, and output response.

## 2. Clock Configuration

| Parameter | Value |
|---|---|
| Clock period | 10 ns |
| Clock frequency | 100 MHz |
| HIGH duration | 5 ns |
| LOW duration | 5 ns |
| Duty cycle | 50% |
| Triggering edge | Positive edge |

The clock is generated using:

```verilog
initial clk = 0;
always #5 clk = ~clk;
```

## 3. Sequential Timing Behaviour

The controller updates its output at every positive edge of the clock.

```verilog
always @(posedge clk) begin
    if (reset)
        y <= 1'b0;
    else
        y <= enable & input_a & input_b;
end
```

The following behaviour was considered:

- When reset is HIGH at the sampling edge, output y becomes 0.
- When reset is LOW, the controller evaluates enable, input_a and input_b.
- Output y becomes 1 only when all three inputs are HIGH.
- Otherwise, output y becomes 0.
- Input conditions are sampled at the positive clock edge.

## 4. Waveform Observations

The GTKWave waveform was analysed to observe the timing relationship between the clock, controller inputs and output.

Observations:

1. The clock alternates between HIGH and LOW.
2. One complete clock cycle takes 10 ns.
3. The output is updated following the positive clock edge.
4. The synchronous reset forces the output LOW when sampled HIGH.
5. The output becomes HIGH for the valid input combination represented by test case T08.

Evidence: `EVIDENCE/Task4_Timing_Waveform.png`

## 5. Timing Assumptions

- Clock frequency is fixed at 100 MHz.
- Clock period is 10 ns.
- The controller uses positive-edge-triggered sequential logic.
- Reset is synchronous and active HIGH.
- Inputs are assumed to be stable around the active clock edge for functional simulation.
- RTL simulation is performed without specifying physical gate delays.

## 6. Timing Limitations

This analysis is based on RTL simulation and waveform observation.

The following physical timing parameters were not measured:

- Setup time
- Hold time
- Clock-to-output delay
- Propagation delay through physical gates
- Clock skew
- Timing slack

No static timing analysis, synthesis-based timing analysis, or physical implementation was performed.

Therefore, this report documents functional timing behaviour and clock assumptions only. It does not represent physical timing closure or hardware signoff.

## 7. Conclusion

The digital controller was simulated using a 10 ns clock period, corresponding to a frequency of 100 MHz.

The waveform observations confirmed the expected clock-driven sequential behaviour, including synchronous reset operation and output response.

The timing assumptions and simulation limitations have been documented to support reproducibility and provide a clear understanding of the controller's simulated timing behaviour.