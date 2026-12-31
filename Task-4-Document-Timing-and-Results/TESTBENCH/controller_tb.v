
`timescale 1ns/1ps

module controller_tb;

    // DUT signals
    reg clk;
    reg reset, enable, input_a, input_b;
    wire y;

    controller uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    // Clock: 10 ns period (100 MHz)
    initial clk = 0;
    always #5 clk = ~clk;

    // Test counters
    integer total_tests;
    integer passed_tests;
    integer failed_tests;

    // CSV variables
    integer csv_file;
    integer read_status;
    integer scan_status;

    integer test_id;
    integer r, e, a, b, expected;

    reg [8*256-1:0] line_buffer;

    // Check binary values
    function is_binary;
        input integer value;
        begin
            is_binary = (value == 0 || value == 1);
        end
    endfunction

    // Apply a valid test to the DUT
    task apply_test;
        input integer id;
        input integer tr, te, ta, tb, exp_value;
        begin
            @(negedge clk);

            reset   = tr;
            enable  = te;
            input_a = ta;
            input_b = tb;

            @(posedge clk);
            #1;

            total_tests = total_tests + 1;

            if (y === exp_value) begin
                $display(
                    "T01 - Case %02d : PASS | Expected=%0d Observed=%0d",
                    id, exp_value, y
                );
                passed_tests = passed_tests + 1;
            end
            else begin
                $display(
                    "T01 - Case %02d : FAIL | Expected=%0d Observed=%b",
                    id, exp_value, y
                );
                failed_tests = failed_tests + 1;
            end
        end
    endtask

    // Read and verify normal input CSV
    task run_normal_tests;
        integer f;
        integer s;
        integer line_number;
        begin
            $display("");
            $display("========== T01: NORMAL INPUT TESTS ==========");

            f = $fopen("INPUT_FILES/practice-data.csv", "r");

            if (f == 0) begin
                $display("ERROR: Cannot open practice-data.csv");
                failed_tests = failed_tests + 1;
                total_tests = total_tests + 1;
            end
            else begin
                // Skip header
                s = $fgets(line_buffer, f);
                line_number = 1;

                // Read each data row
                while (!$feof(f)) begin
                    s = $fgets(line_buffer, f);

                    if (s != 0) begin
                        line_number = line_number + 1;

                        scan_status = $sscanf(
                            line_buffer,
                            "T%2d,%d,%d,%d,%d,%d",
                            test_id, r, e, a, b, expected
                        );

                        if (scan_status == 6) begin
                            if (is_binary(r) &&
                                is_binary(e) &&
                                is_binary(a) &&
                                is_binary(b) &&
                                is_binary(expected)) begin

                                apply_test(
                                    test_id, r, e, a, b, expected
                                );
                            end
                            else begin
                                $display(
                                    "T01 - Line %0d : FAIL | Non-binary value",
                                    line_number
                                );
                                total_tests = total_tests + 1;
                                failed_tests = failed_tests + 1;
                            end
                        end
                        else begin
                            $display(
                                "T01 - Line %0d : FAIL | CSV parse error",
                                line_number
                            );
                            total_tests = total_tests + 1;
                            failed_tests = failed_tests + 1;
                        end
                    end
                end

                $fclose(f);
            end
        end
    endtask

    // Validate missing and invalid input CSV files
    task run_validation_test;
        input [8*128-1:0] filename;
        input integer test_type;

        integer f;
        integer s;
        integer parsed;
        integer id;
        integer vr, ve, va, vb, vex;

        reg [8*256-1:0] row;

        begin
            f = $fopen(filename, "r");

            if (f == 0) begin
                $display("ERROR: Cannot open validation file.");
                total_tests = total_tests + 1;
                failed_tests = failed_tests + 1;
            end
            else begin
                // Skip header
                s = $fgets(row, f);

                // Read test record
                s = $fgets(row, f);

                total_tests = total_tests + 1;

                if (s == 0) begin
                    $display("VALIDATION FAIL: Empty validation file");
                    failed_tests = failed_tests + 1;
                end
                else begin
                    if (test_type == 2) begin

                        parsed = $sscanf(
                            row,
                            "M%2d,%d,%d,%d,%d,%d",
                            id, vr, ve, va, vb, vex
                        );

                        if (parsed != 6) begin
                            $display(
                                "T02 : PASS | Missing input detected and rejected"
                            );
                            passed_tests = passed_tests + 1;
                        end
                        else begin
                            $display(
                                "T02 : FAIL | Missing input was not detected"
                            );
                            failed_tests = failed_tests + 1;
                        end
                    end

                    else if (test_type == 3) begin

                        parsed = $sscanf(
                            row,
                            "I%2d,%d,%d,%d,%d,%d",
                            id, vr, ve, va, vb, vex
                        );

                        if (parsed == 6) begin

                            if (!is_binary(vr) ||
                                !is_binary(ve) ||
                                !is_binary(va) ||
                                !is_binary(vb) ||
                                !is_binary(vex)) begin

                                $display(
                                    "T03 : PASS | Invalid value detected and rejected"
                                );
                                passed_tests = passed_tests + 1;
                            end
                            else begin
                                $display(
                                    "T03 : FAIL | Invalid value was not detected"
                                );
                                failed_tests = failed_tests + 1;
                            end
                        end
                        else begin
                            $display(
                                "T03 : FAIL | CSV parsing error"
                            );
                            failed_tests = failed_tests + 1;
                        end
                    end
                end

                $fclose(f);
            end
        end
    endtask

    // Main simulation
    initial begin

        total_tests  = 0;
        passed_tests = 0;
        failed_tests = 0;

        reset   = 0;
        enable  = 0;
        input_a = 0;
        input_b = 0;

        $dumpfile("SIMULATION/controller_wave.vcd");
        $dumpvars(0, controller_tb);

        $display("");
        $display("========================================");
        $display("     TASK 4 - TIMING AND RESULTS SIMULATION");
        $display("========================================");

        // T01
        run_normal_tests;

        // T02
        $display("");
        $display("========== T02: MISSING INPUT ==========");
        run_validation_test("INPUT_FILES/missing_input.csv", 2);

        // T03
        $display("");
        $display("========== T03: CONSTRAINT VIOLATION ==========");
        run_validation_test("INPUT_FILES/invalid_input.csv", 3);

        // Final summary
        $display("");
        $display("========================================");
        $display("      TASK 4 VERIFICATION SUMMARY ");
        $display("========================================");

        $display("Total Tests  : %0d", total_tests);
        $display("Passed Tests : %0d", passed_tests);
        $display("Failed Tests : %0d", failed_tests);

        if (failed_tests == 0)
            $display("RESULT: ALL TESTS PASSED");
        else
            $display("RESULT: SOME TESTS FAILED");

        $display("========================================");

        $finish;
    end

endmodule
