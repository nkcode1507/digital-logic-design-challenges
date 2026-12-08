`timescale 1ns/1ps

module tb_bcd_to_7seg;
    reg  [3:0] D;
    wire a, b, c, d, e, f, g;
    wire [6:0] seg;

    integer i;
    integer errors;
    reg [6:0] expected [0:9];

    assign seg = {a, b, c, d, e, f, g};

    bcd_to_7seg uut (
        .D(D),
        .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_bcd_to_7seg);

        // Expected {a, b, c, d, e, f, g} for BCD 0..9 (Active-HIGH)
        expected[0] = 7'b1111110;
        expected[1] = 7'b0110000;
        expected[2] = 7'b1101101;
        expected[3] = 7'b1111001;
        expected[4] = 7'b0110011;
        expected[5] = 7'b1011011;
        expected[6] = 7'b1011111;
        expected[7] = 7'b1110000;
        expected[8] = 7'b1111111;
        expected[9] = 7'b1111011;

        errors = 0;
        $display("Dec | D[3:0] | a b c d e f g | Status");
        $display("----+--------+---------------+-------");

        for (i = 0; i < 16; i = i + 1) begin
            D = i[3:0];
            #10;
            if (i < 10) begin
                if (seg === expected[i]) begin
                    $display(" %2d |  %b  | %b %b %b %b %b %b %b | PASS",
                             i, D, a, b, c, d, e, f, g);
                end else begin
                    $display(" %2d |  %b  | %b %b %b %b %b %b %b | FAIL (exp %b)",
                             i, D, a, b, c, d, e, f, g, expected[i]);
                    errors = errors + 1;
                end
            end else begin
                $display(" %2d |  %b  | %b %b %b %b %b %b %b | DON'T-CARE",
                         i, D, a, b, c, d, e, f, g);
            end
        end

        if (errors == 0)
            $display("\nALL 10 BCD DIGITS (0-9) PASSED WITH 0 ERRORS.");
        else
            $display("\nVERIFICATION FAILED: %0d error(s).", errors);

        $finish;
    end
endmodule