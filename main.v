// module full_adder(a,b,cin,s,c);
// input a,b,cin;
// output s,c;

// assign s=a^b^cin;
// assign c = (a & b) | (b & cin) | (a & cin);

// endmodule

// module rca_2bit(
//     input [1:0] a, b,
//     input cin,
//     output [1:0] sum,
//     output cout
// );

// wire c1;

// full_adder F0(a[0], b[0], cin, sum[0], c1);
// full_adder F1(a[1], b[1], c1,  sum[1], cout);

// endmodule

// module rca_3bit(
//     input [2:0] a, b,
//     input cin,
//     output [2:0] sum,
//     output cout
// );

// wire c1, c2, c3;

// full_adder F0(a[0], b[0], cin, sum[0], c1);
// full_adder F1(a[1], b[1], c1,  sum[1], c2);
// full_adder F2(a[2], b[2], c2,  sum[2], cout);

// endmodule

// module rca_4bit(
//     input [3:0] a, b,
//     input cin,
//     output [3:0] sum,
//     output cout
// );

// wire c1, c2,c3;

// full_adder F0(a[0], b[0], cin, sum[0], c1);
// full_adder F1(a[1], b[1], c1,  sum[1], c2);
// full_adder F2(a[2], b[2], c2,  sum[2], c3);
// full_adder F3(a[3], b[3], c3,  sum[3], cout);

// endmodule

// module rca_5bit(
//     input [4:0] a, b,
//     input cin,
//     output [4:0] sum,
//     output cout
// );

// wire c1,c2,c3,c4;

// full_adder F0(a[0], b[0], cin, sum[0], c1);
// full_adder F1(a[1], b[1], c1,  sum[1], c2);
// full_adder F2(a[2], b[2], c2,  sum[2], c3);
// full_adder F3(a[3], b[3], c3,  sum[3], c4);
// full_adder F4(a[4], b[4], c4,  sum[4], cout);
// endmodule

// //////////////////////////

// module bec_3bit(
//     input [2:0] a,
//     output [2:0]sum,
//     output cout
//  );
 
// wire c1,c2;
// full_adder F0(a[0], 1'b1, 1'b0, sum[0], c1);
// full_adder F1(a[1], 1'b0, c1,  sum[1], c2);
// full_adder F2(a[2], 1'b0, c2,  sum[2], cout);

// endmodule

// module bec_4bit(
//     input [3:0] a,
//     output [3:0]sum,
//     output cout
//  );
//  wire c1, c2,c3;
// full_adder F0(a[0], 1'b1, 1'b0, sum[0], c1);
// full_adder F1(a[1], 1'b0, c1,  sum[1], c2);
// full_adder F2(a[2], 1'b0, c2,  sum[2], c3);
// full_adder F3(a[3], 1'b0, c3,  sum[3], cout);

// endmodule

// module bec_5bit(
//     input [4:0] a,
    
//     output [4:0]sum,
//     output cout
//  );
// wire c1,c2,c3,c4;

// full_adder F0(a[0],1'b1, 1'b0, sum[0], c1);
// full_adder F1(a[1],1'b0, c1,  sum[1], c2);
// full_adder F2(a[2],1'b0, c2,  sum[2], c3);
// full_adder F3(a[3],1'b0, c3,  sum[3], c4);
// full_adder F4(a[4],1'b0, c4,  sum[4], cout);


// endmodule

// module bec_6bit(
//     input [5:0] a,
    
//     output [5:0]sum,
//     output cout
//  );

// wire c1,c2,c3,c4,c5;

// full_adder F0(a[0],1'b1, 1'b0, sum[0], c1);
// full_adder F1(a[1],1'b0, c1,  sum[1], c2);
// full_adder F2(a[2],1'b0, c2,  sum[2], c3);
// full_adder F3(a[3],1'b0, c3,  sum[3], c4);
// full_adder F4(a[4],1'b0, c4,  sum[4], c5);
// full_adder F5(a[5],1'b0, c5,  sum[5], cout);

// endmodule

// /////////////// MUX  ///////////////////////////
// module mux_3(y,in0,in1,sel);
// input [2:0]in0,in1;
// input sel;
// output [2:0]y;
// assign y = ({3{~sel}} & in0) | ({3{sel}} & in1);
// endmodule

// module mux_4(y,in0,in1,sel);
// input [3:0]in0,in1;
// input sel;
// output [3:0]y;
// assign y=({4{~sel}} & in0) | ({4{sel}} & in1);
// endmodule

// module mux_5(y,in0,in1,sel);
// input [4:0]in0,in1;
// input sel;
// output [4:0]y;
// assign y=({5{~sel}} & in0) | ({5{sel}} & in1);
// endmodule

// module mux_6(y,in0,in1,sel);
// input [5:0]in0,in1;
// input sel;
// output [5:0]y;
// assign y=({6{~sel}} & in0) | ({6{sel}} & in1);
// endmodule

// //////////////////////////

// module sqrt(
//     input [15:0]A,
//     input [15:0]B,
//     output carry,
//     output[15:0]o
// );

// wire s5,s6,s7,s8;
// wire c0,c1,c2,c3,c4,c5,c6,c7,c8;
// wire [1:0]s0,s1;
// wire [2:0]a,s2,s11,y1;
// wire [3:0]b,s3,s22,y2;
// wire [4:0]c,s4,s33,y3;
// wire [5:0]d,s44,y4;

// ///rca addition
// rca_2bit f0(A[1:0],B[1:0],1'b0,s0,c0);
// rca_2bit f1(A[3:2],B[3:2],1'b0,s1,c1);
// rca_3bit f2(A[6:4],B[6:4],1'b0,s2,c2);
// rca_4bit f3(A[10:7],B[10:7],1'b0,s3,c3);
// rca_5bit f4(A[15:11],B[15:11],1'b0,s4,c4);

// assign a={c1,s1};
// assign b={c2,s2};
// assign c={c3,s3};
// assign d={c4,s4};

// ///// bec 

// bec_3bit m0(a,s11,c5);
// bec_4bit m1(b,s22,c6);
// bec_5bit m2(c,s33,c7);
// bec_6bit m3(d,s44,c8);

// ///////

// mux_3 n0(y1,a,s11,c0);
// mux_4 n1(y2,b,s22,y1[2]);
// mux_5 n2(y3,c,s33,y2[3]);
// mux_6 n3(y4,d,s44,y3[4]);

// assign o[1:0]=s0;
// assign o[3:2]=y1[1:0];
// assign o[6:4]=y2[2:0];
// assign o[10:7]=y3[3:0];
// assign o[15:11]=y4[4:0];
// assign carry=y4[5];







// endmodule

// ============================================================================
// 16-Bit Square-Root Carry Select Adder (SQRT CSLA) Using Modified BEC-1
// Reference: "Low-Power and Area-Efficient Carry Select Adder Using
//             Modified BEC-1 Converter" (IEEE ICCCNT 2013)
// ============================================================================

// 1. Full Adder (Used ONLY in the Ripple Carry Adder stages)
module full_adder(
    input  a, b, cin,
    output s, c
);
    assign s = a ^ b ^ cin;
    assign c = (a & b) | (b & cin) | (a & cin);
endmodule

// ============================================================================
// 2. Ripple Carry Adder (RCA) Stages (Groups 1 to 5: 2-bit, 2-bit, 3-bit, 4-bit, 5-bit)
// ============================================================================

module rca_2bit(
    input  [1:0] a, b,
    input        cin,
    output [1:0] sum,
    output       cout
);
    wire c1;
    full_adder F0(a[0], b[0], cin, sum[0], c1);
    full_adder F1(a[1], b[1], c1,  sum[1], cout);
endmodule

module rca_3bit(
    input  [2:0] a, b,
    input        cin,
    output [2:0] sum,
    output       cout
);
    wire c1, c2;
    full_adder F0(a[0], b[0], cin, sum[0], c1);
    full_adder F1(a[1], b[1], c1,  sum[1], c2);
    full_adder F2(a[2], b[2], c2,  sum[2], cout);
endmodule

module rca_4bit(
    input  [3:0] a, b,
    input        cin,
    output [3:0] sum,
    output       cout
);
    wire c1, c2, c3;
    full_adder F0(a[0], b[0], cin, sum[0], c1);
    full_adder F1(a[1], b[1], c1,  sum[1], c2);
    full_adder F2(a[2], b[2], c2,  sum[2], c3);
    full_adder F3(a[3], b[3], c3,  sum[3], cout);
endmodule

module rca_5bit(
    input  [4:0] a, b,
    input        cin,
    output [4:0] sum,
    output       cout
);
    wire c1, c2, c3, c4;
    full_adder F0(a[0], b[0], cin, sum[0], c1);
    full_adder F1(a[1], b[1], c1,  sum[1], c2);
    full_adder F2(a[2], b[2], c2,  sum[2], c3);
    full_adder F3(a[3], b[3], c3,  sum[3], c4);
    full_adder F4(a[4], b[4], c4,  sum[4], cout);
endmodule

// ============================================================================
// 3. Modified XOR & Modified BEC-1 Stages (Replaces Full Adders in BEC)
//    - Eliminates Full Adders completely from BEC blocks
//    - Uses only 1 NOT gate, (n-1) Modified XOR cells, and (n-2) AND gates
// ============================================================================

// Modified 6-Transistor XOR Cell (Synthesizable RTL + Switch-Level Equivalent)
module mod_xor(
    output y,
    input  a, b
);
    // Synthesizable pass-transistor / mux-based XOR structure (Fig. 4)
    wire b_bar;
    not u_inv(b_bar, b);
    assign y = a ? b_bar : b;

endmodule

module bec_3bit(
    input  [2:0] a,
    output [2:0] sum
);
    wire c1;
    not     u_not0(sum[0], a[0]);          // X0 = ~B0
    mod_xor u_xor1(sum[1], a[1], a[0]);    // X1 = B1 ^ B0
    and     u_and1(c1,     a[1], a[0]);    // c1 = B1 & B0
    mod_xor u_xor2(sum[2], a[2], c1);      // X2 = B2 ^ (B1 & B0)
endmodule

module bec_4bit(
    input  [3:0] a,
    output [3:0] sum
);
    wire c1, c2;
    not     u_not0(sum[0], a[0]);          // X0 = ~B0
    mod_xor u_xor1(sum[1], a[1], a[0]);    // X1 = B1 ^ B0
    and     u_and1(c1,     a[1], a[0]);    // c1 = B1 & B0
    mod_xor u_xor2(sum[2], a[2], c1);      // X2 = B2 ^ c1
    and     u_and2(c2,     a[2], c1);      // c2 = B2 & c1
    mod_xor u_xor3(sum[3], a[3], c2);      // X3 = B3 ^ c2
endmodule

module bec_5bit(
    input  [4:0] a,
    output [4:0] sum
);
    wire c1, c2, c3;
    not     u_not0(sum[0], a[0]);          // X0 = ~B0
    mod_xor u_xor1(sum[1], a[1], a[0]);    // X1 = B1 ^ B0
    and     u_and1(c1,     a[1], a[0]);    // c1 = B1 & B0
    mod_xor u_xor2(sum[2], a[2], c1);      // X2 = B2 ^ c1
    and     u_and2(c2,     a[2], c1);      // c2 = B2 & c1
    mod_xor u_xor3(sum[3], a[3], c2);      // X3 = B3 ^ c2
    and     u_and3(c3,     a[3], c2);      // c3 = B3 & c2
    mod_xor u_xor4(sum[4], a[4], c3);      // X4 = B4 ^ c3
endmodule

module bec_6bit(
    input  [5:0] a,
    output [5:0] sum
);
    wire c1, c2, c3, c4;
    not     u_not0(sum[0], a[0]);          // X0 = ~B0
    mod_xor u_xor1(sum[1], a[1], a[0]);    // X1 = B1 ^ B0
    and     u_and1(c1,     a[1], a[0]);    // c1 = B1 & B0
    mod_xor u_xor2(sum[2], a[2], c1);      // X2 = B2 ^ c1
    and     u_and2(c2,     a[2], c1);      // c2 = B2 & c1
    mod_xor u_xor3(sum[3], a[3], c2);      // X3 = B3 ^ c2
    and     u_and3(c3,     a[3], c2);      // c3 = B3 & c2
    mod_xor u_xor4(sum[4], a[4], c3);      // X4 = B4 ^ c3
    and     u_and4(c4,     a[4], c3);      // c4 = B4 & c3
    mod_xor u_xor5(sum[5], a[5], c4);      // X5 = B5 ^ c4
endmodule

// ============================================================================
// 4. Multiplexer Stages (6:3, 8:4, 10:5, 12:6 Mux)
// ============================================================================

module mux_3(
    output [2:0] y,
    input  [2:0] in0, in1,
    input        sel
);
    assign y = ({3{~sel}} & in0) | ({3{sel}} & in1);
endmodule

module mux_4(
    output [3:0] y,
    input  [3:0] in0, in1,
    input        sel
);
    assign y = ({4{~sel}} & in0) | ({4{sel}} & in1);
endmodule

module mux_5(
    output [4:0] y,
    input  [4:0] in0, in1,
    input        sel
);
    assign y = ({5{~sel}} & in0) | ({5{sel}} & in1);
endmodule

module mux_6(
    output [5:0] y,
    input  [5:0] in0, in1,
    input        sel
);
    assign y = ({6{~sel}} & in0) | ({6{sel}} & in1);
endmodule

// ============================================================================
// 5. Top-Level 16-Bit Modified SQRT CSLA Module
// ============================================================================

module sqrt(
    input  [15:0] A,
    input  [15:0] B,
    input         cin,
    output        carry,
    output [15:0] o
);
    wire c0, c1, c2, c3, c4;
    wire [1:0] s0, s1;
    wire [2:0] a, s2, s11, y1;
    wire [3:0] b, s3, s22, y2;
    wire [4:0] c, s4, s33, y3;
    wire [5:0] d, s44, y4;

    // Step 1: Parallel RCA Addition (Cin = 0 for Groups 2-5)
    rca_2bit f0(A[1:0],   B[1:0],   cin,  s0, c0);
    rca_2bit f1(A[3:2],   B[3:2],   1'b0, s1, c1);
    rca_3bit f2(A[6:4],   B[6:4],   1'b0, s2, c2);
    rca_4bit f3(A[10:7],  B[10:7],  1'b0, s3, c3);
    rca_5bit f4(A[15:11], B[15:11], 1'b0, s4, c4);

    // Bundle {RCA_carry, RCA_sum} as inputs to BEC and Mux(0)
    assign a = {c1, s1};
    assign b = {c2, s2};
    assign c = {c3, s3};
    assign d = {c4, s4};

    // Step 2: Modified BEC-1 Conversion (Computes Cin = 1 path without Full Adders)
    bec_3bit m0(a, s11);
    bec_4bit m1(b, s22);
    bec_5bit m2(c, s33);
    bec_6bit m3(d, s44);

    // Step 3: Carry-Select Multiplexers
    mux_3 n0(y1, a, s11, c0);
    mux_4 n1(y2, b, s22, y1[2]);
    mux_5 n2(y3, c, s33, y2[3]);
    mux_6 n3(y4, d, s44, y3[4]);

    // Step 4: Final 16-Bit Sum and Carry-Out Assignment
    assign o[1:0]   = s0;
    assign o[3:2]   = y1[1:0];
    assign o[6:4]   = y2[2:0];
    assign o[10:7]  = y3[3:0];
    assign o[15:11] = y4[4:0];
    assign carry    = y4[5];

endmodule