`timescale 1ns/1ps

module adder_subtractor_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input        SUB,
    output [3:0] RESULT,
    output       COUT,
    output       BORROW
);
    wire x0_1, x0_2, x0_3, u0, C1;
    wire bx1_1, bx1_2, bx1_3, be1;
    wire f1_1, f1_2, f1_3, p1, f1_5, f1_6, f1_7, C2;
    wire bx2_1, bx2_2, bx2_3, be2;
    wire f2_1, f2_2, f2_3, p2, f2_5, f2_6, f2_7, C3;
    wire bx3_1, bx3_2, bx3_3, be3;
    wire f3_1, f3_2, f3_3, p3, f3_5, f3_6, f3_7, C4;
    wire s_t, ncout, nbor;
    nand G01 (x0_1,      A[0], B[0]);
    nand G02 (x0_2,      A[0], x0_1);
    nand G03 (x0_3,      B[0], x0_1);
    nand G04 (RESULT[0], x0_2, x0_3);
    nand G05 (u0,        x0_3, SUB);
    nand G06 (C1,        x0_1, u0);
    nand G07 (bx1_1,     B[1], SUB);
    nand G08 (bx1_2,     B[1], bx1_1);
    nand G09 (bx1_3,     SUB,  bx1_1);
    nand G10 (be1,       bx1_2, bx1_3);

    nand G11 (f1_1,      A[1], be1);
    nand G12 (f1_2,      A[1], f1_1);
    nand G13 (f1_3,      be1,  f1_1);
    nand G14 (p1,        f1_2, f1_3);
    nand G15 (f1_5,      p1,   C1);
    nand G16 (f1_6,      p1,   f1_5);
    nand G17 (f1_7,      C1,   f1_5);
    nand G18 (RESULT[1], f1_6, f1_7);
    nand G19 (C2,        f1_1, f1_5);

    nand G20 (bx2_1,     B[2], SUB);
    nand G21 (bx2_2,     B[2], bx2_1);
    nand G22 (bx2_3,     SUB,  bx2_1);
    nand G23 (be2,       bx2_2, bx2_3);

    nand G24 (f2_1,      A[2], be2);
    nand G25 (f2_2,      A[2], f2_1);
    nand G26 (f2_3,      be2,  f2_1);
    nand G27 (p2,        f2_2, f2_3);
    nand G28 (f2_5,      p2,   C2);
    nand G29 (f2_6,      p2,   f2_5);
    nand G30 (f2_7,      C2,   f2_5);
    nand G31 (RESULT[2], f2_6, f2_7);
    nand G32 (C3,        f2_1, f2_5);

    nand G33 (bx3_1,     B[3], SUB);
    nand G34 (bx3_2,     B[3], bx3_1);
    nand G35 (bx3_3,     SUB,  bx3_1);
    nand G36 (be3,       bx3_2, bx3_3);

    nand G37 (f3_1,      A[3], be3);
    nand G38 (f3_2,      A[3], f3_1);
    nand G39 (f3_3,      be3,  f3_1);
    nand G40 (p3,        f3_2, f3_3);
    nand G41 (f3_5,      p3,   C3);
    nand G42 (f3_6,      p3,   f3_5);
    nand G43 (f3_7,      C3,   f3_5);
    nand G44 (RESULT[3], f3_6, f3_7);
    nand G45 (C4,        f3_1, f3_5);

    nand G46 (s_t,    C4,    SUB);
    nand G47 (ncout,  C4,    s_t);
    nand G48 (nbor,   SUB,   s_t);
    nand G49 (COUT,   ncout, ncout);
    nand G50 (BORROW, nbor,  nbor);

endmodule