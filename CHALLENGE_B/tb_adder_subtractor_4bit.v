`timescale 1ns/1ps

module tb_adder_subtractor_4bit;
    reg  [3:0] A, B;
    reg        SUB;
    wire [3:0] RESULT;
    wire       COUT, BORROW;

    integer s, a_i, b_i;
    integer total_tests, errors;
    reg [4:0] exp_add;
    reg [3:0] exp_res;
    reg       exp_cout, exp_borrow;

    adder_subtractor_4bit uut (
        .A(A),
        .B(B),
        .SUB(SUB),
        .RESULT(RESULT),
        .COUT(COUT),
        .BORROW(BORROW)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_adder_subtractor_4bit);

        total_tests = 0;
        errors      = 0;

        $display("Mode | A (dec) | B (dec) | RESULT | COUT | BORROW | Status");
        $display("-----+---------+---------+--------+------+--------+-------");

        for (s = 0; s < 2; s = s + 1) begin
            for (a_i = 0; a_i < 16; a_i = a_i + 1) begin
                for (b_i = 0; b_i < 16; b_i = b_i + 1) begin
                    SUB = s[0];
                    A   = a_i[3:0];
                    B   = b_i[3:0];
                    #10;

                    total_tests = total_tests + 1;

                    if (SUB == 1'b0) begin
                        exp_add    = a_i + b_i;
                        exp_res    = exp_add[3:0];
                        exp_cout   = exp_add[4];
                        exp_borrow = 1'b0;
                    end else begin
                        exp_res    = (a_i - b_i) & 4'hF;
                        exp_cout   = 1'b0;
                        exp_borrow = (a_i < b_i) ? 1'b1 : 1'b0;
                    end

                    if (RESULT !== exp_res || COUT !== exp_cout || BORROW !== exp_borrow) begin
                        $display(" %s | %2d      | %2d      |  %b  |  %b   |   %b    | FAIL (exp R=%b C=%b B=%b)",
                                 (SUB ? "SUB" : "ADD"), a_i, b_i, RESULT, COUT, BORROW,
                                 exp_res, exp_cout, exp_borrow);
                        errors = errors + 1;
                    end else if ((a_i == 0 && b_i == 0)  || (a_i == 0 && b_i == 1)  ||
                                 (a_i == 7 && b_i == 5)  || (a_i == 5 && b_i == 7)  ||
                                 (a_i == 8 && b_i == 8)  || (a_i == 15 && b_i == 1) ||
                                 (a_i == 15 && b_i == 15)) begin
                        $display(" %s | %2d      | %2d      |  %b  |  %b   |   %b    | PASS",
                                 (SUB ? "SUB" : "ADD"), a_i, b_i, RESULT, COUT, BORROW);
                    end
                end
            end
        end

        $display("----------------------------------------------------------");
        if (errors == 0)
            $display("EXHAUSTIVE VERIFICATION PASSED: %0d / %0d combinations, 0 ERRORS.", total_tests, total_tests);
        else
            $display("VERIFICATION FAILED: %0d error(s) out of %0d combinations.", errors, total_tests);

        $finish;
    end
endmodule