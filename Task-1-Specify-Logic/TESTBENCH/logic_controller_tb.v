
`timescale 1ns/1ps

module logic_controller_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire y;

    integer i;
    integer pass_count;
    integer fail_count;
    reg expected;

    // Instantiate the design under test
    logic_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    initial begin
$dumpfile("Task-1-Specify-Logic/SIMULATION/logic_controller.vcd");
$dumpvars(0, logic_controller_tb);
        pass_count = 0;
        fail_count = 0;

        $display("Starting Logic Controller Testbench");
        $display("------------------------------------");
        $display("R E A B | Expected | Observed | Result");

        // Test all 16 input combinations
        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b} = i;

            expected = (~reset) & enable & input_a & input_b;

            #10;

            if (y === expected) begin
                pass_count = pass_count + 1;
                $display("%b %b %b %b |    %b     |    %b     | PASS",
                    reset, enable, input_a, input_b, expected, y);
            end
            else begin
                fail_count = fail_count + 1;
                $display("%b %b %b %b |    %b     |    %b     | FAIL",
                    reset, enable, input_a, input_b, expected, y);
            end

        end

// Additional validation: Unknown and high-impedance inputs

$display("\nAdditional X/Z Validation");

// Test unknown input
reset = 0;
enable = 1;
input_a = 1'bx;
input_b = 1;
#10;

$display("X input test: Expected=0/unknown-aware, Observed=%b", y);

// Test high-impedance input
reset = 0;
enable = 1;
input_a = 1'bz;
input_b = 1;
#10;

$display("Z input test: Expected=0/unknown-aware, Observed=%b", y);


        $display("------------------------------------");
        $display("Total Passed: %0d", pass_count);
        $display("Total Failed: %0d", fail_count);

        $finish;
    end

endmodule
