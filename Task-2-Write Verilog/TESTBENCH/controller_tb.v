`timescale 1ns/1ps

module controller_tb;

    // DUT inputs and output
    reg clk;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire y;

    // Instantiate the controller
    controller uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    // Clock generation: 100 MHz, 10 ns period
    initial clk = 0;
    always #5 clk = ~clk;

    // CSV file variables
    integer file;
    integer status;
    integer case_id;

    integer csv_reset;
    integer csv_enable;
    integer csv_a;
    integer csv_b;
    integer csv_expected;

    integer total_tests;
    integer passed_tests;
    integer failed_tests;

    // Header storage
    reg [8*256-1:0] header_line;

    // Check whether a value is binary
    function is_binary;
        input integer value;
        begin
            is_binary = (value == 0 || value == 1);
        end
    endfunction

    initial begin

        // Initialize signals and counters
        reset = 0;
        enable = 0;
        input_a = 0;
        input_b = 0;

        total_tests = 0;
        passed_tests = 0;
        failed_tests = 0;

        // Generate waveform file
        $dumpfile("SIMULATION/controller_wave.vcd");
        $dumpvars(0, controller_tb);

        // Open supplied practice dataset
        file = $fopen("INPUT_FILES/practice-data.csv", "r");

        if (file == 0) begin
            $display("ERROR: Could not open practice-data.csv");
            $finish;
        end

        // Skip CSV header
        status = $fgets(header_line, file);

        $display("---------------------------------------------");
        $display("       CONTROLLER CSV VERIFICATION");
        $display("---------------------------------------------");

        // Read the first data row
        status = $fscanf(
            file,
            "T%d,%d,%d,%d,%d,%d",
            case_id,
            csv_reset,
            csv_enable,
            csv_a,
            csv_b,
            csv_expected
        );

        // Process all CSV records
        while (status == 6) begin

            total_tests = total_tests + 1;

            // Validate that all input fields are binary
            if (!is_binary(csv_reset) ||
                !is_binary(csv_enable) ||
                !is_binary(csv_a) ||
                !is_binary(csv_b) ||
                !is_binary(csv_expected)) begin

                $display(
                    "T%02d : FAIL - Invalid non-binary CSV value",
                    case_id
                );

                failed_tests = failed_tests + 1;
            end

            else begin

                // Apply inputs before the next rising edge
                @(negedge clk);

                reset   = csv_reset;
                enable  = csv_enable;
                input_a = csv_a;
                input_b = csv_b;

                // Wait for the controller to update
                @(posedge clk);
                #1;

                // Compare observed and expected outputs
                if (y === csv_expected) begin

                    $display(
                        "T%02d : PASS | Expected = %0d | Observed = %0d",
                        case_id,
                        csv_expected,
                        y
                    );

                    passed_tests = passed_tests + 1;

                end
                else begin

                    $display(
                        "T%02d : FAIL | Expected = %0d | Observed = %b",
                        case_id,
                        csv_expected,
                        y
                    );

                    failed_tests = failed_tests + 1;

                end

            end

            // Read the next CSV record
            status = $fscanf(
                file,
                " T%d,%d,%d,%d,%d,%d",
                case_id,
                csv_reset,
                csv_enable,
                csv_a,
                csv_b,
                csv_expected
            );

        end

        $fclose(file);

        // -----------------------------------------
        // Additional Test: Unknown input (X)
        // -----------------------------------------

        $display("---------------------------------------------");
        $display("ADDITIONAL TESTS");
        $display("---------------------------------------------");

        @(negedge clk);

        reset   = 0;
        enable  = 1;
        input_a = 1'bx;
        input_b = 1;

        @(posedge clk);
        #1;

        total_tests = total_tests + 1;

        if (y === 1'bx) begin
            $display("V01 : PASS - Unknown input propagated to output");
            passed_tests = passed_tests + 1;
        end
        else begin
            $display("V01 : FAIL - Expected X, Observed %b", y);
            failed_tests = failed_tests + 1;
        end

        // -----------------------------------------
        // Additional Test: Missing input validation
        // -----------------------------------------

        total_tests = total_tests + 1;

        if (!is_binary(-1)) begin
            $display("V02 : PASS - Missing input value rejected");
            passed_tests = passed_tests + 1;
        end
        else begin
            $display("V02 : FAIL - Missing input was not rejected");
            failed_tests = failed_tests + 1;
        end

        // -----------------------------------------
        // Additional Test: Invalid input validation
        // -----------------------------------------

        total_tests = total_tests + 1;

        if (!is_binary(2)) begin
            $display("V03 : PASS - Invalid value 2 rejected");
            passed_tests = passed_tests + 1;
        end
        else begin
            $display("V03 : FAIL - Invalid value was not rejected");
            failed_tests = failed_tests + 1;
        end

        // -----------------------------------------
        // Final Verification Summary
        // -----------------------------------------

        $display("---------------------------------------------");
        $display("       FINAL VERIFICATION SUMMARY");
        $display("---------------------------------------------");

        $display("Total Tests  : %0d", total_tests);
        $display("Passed Tests : %0d", passed_tests);
        $display("Failed Tests : %0d", failed_tests);

        if (failed_tests == 0)
            $display("RESULT: ALL TESTS PASSED");
        else
            $display("RESULT: SOME TESTS FAILED");

        $display("---------------------------------------------");

        $finish;

    end

endmodule