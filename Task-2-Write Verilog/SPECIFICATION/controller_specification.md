# Task 2 – Sequential Controller Specification

## 1. Objective
To implement a sequential digital controller using Verilog HDL, extending the combinational logic identified in Task 1.

## 2. Input and Output Signals

| Signal | Direction | Description |
|---|---|---|
| clk | Input | Clock signal |
| reset | Input | Active-high synchronous reset |
| enable | Input | Enables the AND logic condition |
| input_a | Input | First binary input |
| input_b | Input | Second binary input |
| y | Output | Registered controller output |

## 3. Functional Behaviour

The controller updates its output at every rising edge of the clock.

- When reset = 1, output y becomes 0.
- When reset = 0, output y stores the result of enable AND input_a AND input_b.

## 4. Boolean Expression

The next-state output is defined as:

𝑦
next
=
{
0
,
if reset
=
1
𝑒
𝑛
𝑎
𝑏
𝑙
𝑒
⋅
𝑖
𝑛
𝑝
𝑢
𝑡
𝑎
⋅
𝑖
𝑛
𝑝
𝑢
𝑡
𝑏
,
if reset
=
0
y 
next
​
 ={ 
0,
enable⋅input 
a
​
 ⋅input 
b
​
 ,
​
  
if reset=1
if reset=0
​

## 5. Timing Assumptions
- Clock frequency: 100 MHz.
- Clock period: 10 ns.
- Reset is synchronous and active-high.
- Output changes after the rising clock edge.
- The initial output is unknown until the first active clock edge.

## 6. Design Decisions
- A sequential design using an edge-triggered always block was selected.
- Nonblocking assignment (`<=`) is used for the registered output.
- Reset has priority over the normal logic operation.
- The enable signal is part of the AND expression; it does not hold the previous output when low.

## 7. Limitations
- Clock and sequential behaviour were additional assumptions, not specified by the original practice dataset.
- The design was verified through simulation only.
- No physical hardware implementation was performed.

## 8. Conclusion
The controller implements the specified clocked logic and was verified against all 16 supplied practice-data records.