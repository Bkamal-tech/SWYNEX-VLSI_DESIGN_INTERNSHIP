`timescale 1ns/1ps
module controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  y
);

    // Sequential logic with synchronous active-high reset
    always @(posedge clk) begin
        if (reset)
            y <= 1'b0;
        else
            y <= enable & input_a & input_b;
    end

endmodule
