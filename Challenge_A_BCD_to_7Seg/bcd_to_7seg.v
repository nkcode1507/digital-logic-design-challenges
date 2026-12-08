module bcd_to_7seg (
    input  [3:0] D,
    output a,
    output b,
    output c,
    output d,
    output e,
    output f,
    output g
);
    wire nD3, nD2, nD1, nD0;
    wire w1, w2, W, s1, m23;
    wire ns1, m4, t_a, ne;

    // Input inversions (4 NAND2 gates)
    nand G01 (nD3, D[3], D[3]);
    nand G02 (nD2, D[2], D[2]);
    nand G03 (nD1, D[1], D[1]);
    nand G04 (nD0, D[0], D[0]);

    // Shared core W = {0,1,2,3,7} and outputs f, g (7 NAND2 gates)
    nand G05 (w1,  nD3,  nD2);
    nand G06 (w2,  D[1], D[0]);
    nand G07 (W,   w1,   w2);
    nand G08 (s1,  nD1,  nD0);
    nand G09 (f,   W,    s1);       // Segment f (depth 4)
    nand G10 (m23, nD2,  D[1]);
    nand G11 (g,   W,    m23);      // Segment g (depth 4)

    // Shared minterm-4 mask m4 and t_a = {1,2,3,4,7} -> outputs a, d, b (6 NAND2 gates)
    nand G12 (ns1, s1,   s1);
    nand G13 (m4,  D[2], ns1);
    nand G14 (t_a, f,    m4);
    nand G15 (a,   t_a,  nD1);      // Segment a (depth 6)
    nand G16 (d,   t_a,  m23);      // Segment d (depth 6)
    nand G17 (b,   D[2], d);        // Segment b (depth 7)

    // Outputs e and c (3 NAND2 gates)
    nand G18 (ne,  nD0,  m4);
    nand G19 (e,   ne,   ne);       // Segment e (depth 6)
    nand G20 (c,   e,    t_a);      // Segment c (depth 7)

endmodule