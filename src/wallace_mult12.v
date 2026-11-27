// Generado por gen_wallace.py -- NO editar a mano.
// Multiplicador 12x12 sin signo (arbol Wallace/Dadda): 99 FA, 11 HA, 5 etapas.
`default_nettype none

module full_adder (input wire a, b, cin, output wire s, cout);
    assign s    = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

module half_adder (input wire a, b, output wire s, cout);
    assign s    = a ^ b;
    assign cout = a & b;
endmodule

module wallace_mult12 (
    input  wire [11:0] a,
    input  wire [11:0] b,
    output wire [23:0] p
);

    wire pp_0_0,
         pp_0_1,
         pp_0_2,
         pp_0_3,
         pp_0_4,
         pp_0_5,
         pp_0_6,
         pp_0_7,
         pp_0_8,
         pp_0_9,
         pp_0_10,
         pp_0_11,
         pp_1_0,
         pp_1_1,
         pp_1_2,
         pp_1_3,
         pp_1_4,
         pp_1_5,
         pp_1_6,
         pp_1_7,
         pp_1_8,
         pp_1_9,
         pp_1_10,
         pp_1_11,
         pp_2_0,
         pp_2_1,
         pp_2_2,
         pp_2_3,
         pp_2_4,
         pp_2_5,
         pp_2_6,
         pp_2_7,
         pp_2_8,
         pp_2_9,
         pp_2_10,
         pp_2_11,
         pp_3_0,
         pp_3_1,
         pp_3_2,
         pp_3_3,
         pp_3_4,
         pp_3_5,
         pp_3_6,
         pp_3_7,
         pp_3_8,
         pp_3_9,
         pp_3_10,
         pp_3_11,
         pp_4_0,
         pp_4_1,
         pp_4_2,
         pp_4_3,
         pp_4_4,
         pp_4_5,
         pp_4_6,
         pp_4_7,
         pp_4_8,
         pp_4_9,
         pp_4_10,
         pp_4_11,
         pp_5_0,
         pp_5_1,
         pp_5_2,
         pp_5_3,
         pp_5_4,
         pp_5_5,
         pp_5_6,
         pp_5_7,
         pp_5_8,
         pp_5_9,
         pp_5_10,
         pp_5_11,
         pp_6_0,
         pp_6_1,
         pp_6_2,
         pp_6_3,
         pp_6_4,
         pp_6_5,
         pp_6_6,
         pp_6_7,
         pp_6_8,
         pp_6_9,
         pp_6_10,
         pp_6_11,
         pp_7_0,
         pp_7_1,
         pp_7_2,
         pp_7_3,
         pp_7_4,
         pp_7_5,
         pp_7_6,
         pp_7_7,
         pp_7_8,
         pp_7_9,
         pp_7_10,
         pp_7_11,
         pp_8_0,
         pp_8_1,
         pp_8_2,
         pp_8_3,
         pp_8_4,
         pp_8_5,
         pp_8_6,
         pp_8_7,
         pp_8_8,
         pp_8_9,
         pp_8_10,
         pp_8_11,
         pp_9_0,
         pp_9_1,
         pp_9_2,
         pp_9_3,
         pp_9_4,
         pp_9_5,
         pp_9_6,
         pp_9_7,
         pp_9_8,
         pp_9_9,
         pp_9_10,
         pp_9_11,
         pp_10_0,
         pp_10_1,
         pp_10_2,
         pp_10_3,
         pp_10_4,
         pp_10_5,
         pp_10_6,
         pp_10_7,
         pp_10_8,
         pp_10_9,
         pp_10_10,
         pp_10_11,
         pp_11_0,
         pp_11_1,
         pp_11_2,
         pp_11_3,
         pp_11_4,
         pp_11_5,
         pp_11_6,
         pp_11_7,
         pp_11_8,
         pp_11_9,
         pp_11_10,
         pp_11_11,
         s1_9_0,
         c1_9_0,
         s1_10_0,
         c1_10_0,
         s1_10_3,
         c1_10_3,
         s1_11_0,
         c1_11_0,
         s1_11_3,
         c1_11_3,
         s1_11_6,
         c1_11_6,
         s1_12_0,
         c1_12_0,
         s1_12_3,
         c1_12_3,
         s1_12_6,
         c1_12_6,
         s1_13_0,
         c1_13_0,
         s1_13_3,
         c1_13_3,
         s1_14_0,
         c1_14_0,
         s2_6_0,
         c2_6_0,
         s2_7_0,
         c2_7_0,
         s2_7_3,
         c2_7_3,
         s2_8_0,
         c2_8_0,
         s2_8_3,
         c2_8_3,
         s2_8_6,
         c2_8_6,
         s2_9_0,
         c2_9_0,
         s2_9_3,
         c2_9_3,
         s2_9_6,
         c2_9_6,
         s2_10_0,
         c2_10_0,
         s2_10_3,
         c2_10_3,
         s2_10_6,
         c2_10_6,
         s2_11_0,
         c2_11_0,
         s2_11_3,
         c2_11_3,
         s2_11_6,
         c2_11_6,
         s2_12_0,
         c2_12_0,
         s2_12_3,
         c2_12_3,
         s2_12_6,
         c2_12_6,
         s2_13_0,
         c2_13_0,
         s2_13_3,
         c2_13_3,
         s2_13_6,
         c2_13_6,
         s2_14_0,
         c2_14_0,
         s2_14_3,
         c2_14_3,
         s2_14_6,
         c2_14_6,
         s2_15_0,
         c2_15_0,
         s2_15_3,
         c2_15_3,
         s2_15_6,
         c2_15_6,
         s2_16_0,
         c2_16_0,
         s2_16_3,
         c2_16_3,
         s2_17_0,
         c2_17_0,
         s3_4_0,
         c3_4_0,
         s3_5_0,
         c3_5_0,
         s3_5_3,
         c3_5_3,
         s3_6_0,
         c3_6_0,
         s3_6_3,
         c3_6_3,
         s3_7_0,
         c3_7_0,
         s3_7_3,
         c3_7_3,
         s3_8_0,
         c3_8_0,
         s3_8_3,
         c3_8_3,
         s3_9_0,
         c3_9_0,
         s3_9_3,
         c3_9_3,
         s3_10_0,
         c3_10_0,
         s3_10_3,
         c3_10_3,
         s3_11_0,
         c3_11_0,
         s3_11_3,
         c3_11_3,
         s3_12_0,
         c3_12_0,
         s3_12_3,
         c3_12_3,
         s3_13_0,
         c3_13_0,
         s3_13_3,
         c3_13_3,
         s3_14_0,
         c3_14_0,
         s3_14_3,
         c3_14_3,
         s3_15_0,
         c3_15_0,
         s3_15_3,
         c3_15_3,
         s3_16_0,
         c3_16_0,
         s3_16_3,
         c3_16_3,
         s3_17_0,
         c3_17_0,
         s3_17_3,
         c3_17_3,
         s3_18_0,
         c3_18_0,
         s3_18_3,
         c3_18_3,
         s3_19_0,
         c3_19_0,
         s4_3_0,
         c4_3_0,
         s4_4_0,
         c4_4_0,
         s4_5_0,
         c4_5_0,
         s4_6_0,
         c4_6_0,
         s4_7_0,
         c4_7_0,
         s4_8_0,
         c4_8_0,
         s4_9_0,
         c4_9_0,
         s4_10_0,
         c4_10_0,
         s4_11_0,
         c4_11_0,
         s4_12_0,
         c4_12_0,
         s4_13_0,
         c4_13_0,
         s4_14_0,
         c4_14_0,
         s4_15_0,
         c4_15_0,
         s4_16_0,
         c4_16_0,
         s4_17_0,
         c4_17_0,
         s4_18_0,
         c4_18_0,
         s4_19_0,
         c4_19_0,
         s4_20_0,
         c4_20_0,
         s5_2_0,
         c5_2_0,
         s5_3_0,
         c5_3_0,
         s5_4_0,
         c5_4_0,
         s5_5_0,
         c5_5_0,
         s5_6_0,
         c5_6_0,
         s5_7_0,
         c5_7_0,
         s5_8_0,
         c5_8_0,
         s5_9_0,
         c5_9_0,
         s5_10_0,
         c5_10_0,
         s5_11_0,
         c5_11_0,
         s5_12_0,
         c5_12_0,
         s5_13_0,
         c5_13_0,
         s5_14_0,
         c5_14_0,
         s5_15_0,
         c5_15_0,
         s5_16_0,
         c5_16_0,
         s5_17_0,
         c5_17_0,
         s5_18_0,
         c5_18_0,
         s5_19_0,
         c5_19_0,
         s5_20_0,
         c5_20_0,
         s5_21_0,
         c5_21_0;

    // Productos parciales
    assign pp_0_0 = a[0] & b[0];
    assign pp_0_1 = a[1] & b[0];
    assign pp_0_2 = a[2] & b[0];
    assign pp_0_3 = a[3] & b[0];
    assign pp_0_4 = a[4] & b[0];
    assign pp_0_5 = a[5] & b[0];
    assign pp_0_6 = a[6] & b[0];
    assign pp_0_7 = a[7] & b[0];
    assign pp_0_8 = a[8] & b[0];
    assign pp_0_9 = a[9] & b[0];
    assign pp_0_10 = a[10] & b[0];
    assign pp_0_11 = a[11] & b[0];
    assign pp_1_0 = a[0] & b[1];
    assign pp_1_1 = a[1] & b[1];
    assign pp_1_2 = a[2] & b[1];
    assign pp_1_3 = a[3] & b[1];
    assign pp_1_4 = a[4] & b[1];
    assign pp_1_5 = a[5] & b[1];
    assign pp_1_6 = a[6] & b[1];
    assign pp_1_7 = a[7] & b[1];
    assign pp_1_8 = a[8] & b[1];
    assign pp_1_9 = a[9] & b[1];
    assign pp_1_10 = a[10] & b[1];
    assign pp_1_11 = a[11] & b[1];
    assign pp_2_0 = a[0] & b[2];
    assign pp_2_1 = a[1] & b[2];
    assign pp_2_2 = a[2] & b[2];
    assign pp_2_3 = a[3] & b[2];
    assign pp_2_4 = a[4] & b[2];
    assign pp_2_5 = a[5] & b[2];
    assign pp_2_6 = a[6] & b[2];
    assign pp_2_7 = a[7] & b[2];
    assign pp_2_8 = a[8] & b[2];
    assign pp_2_9 = a[9] & b[2];
    assign pp_2_10 = a[10] & b[2];
    assign pp_2_11 = a[11] & b[2];
    assign pp_3_0 = a[0] & b[3];
    assign pp_3_1 = a[1] & b[3];
    assign pp_3_2 = a[2] & b[3];
    assign pp_3_3 = a[3] & b[3];
    assign pp_3_4 = a[4] & b[3];
    assign pp_3_5 = a[5] & b[3];
    assign pp_3_6 = a[6] & b[3];
    assign pp_3_7 = a[7] & b[3];
    assign pp_3_8 = a[8] & b[3];
    assign pp_3_9 = a[9] & b[3];
    assign pp_3_10 = a[10] & b[3];
    assign pp_3_11 = a[11] & b[3];
    assign pp_4_0 = a[0] & b[4];
    assign pp_4_1 = a[1] & b[4];
    assign pp_4_2 = a[2] & b[4];
    assign pp_4_3 = a[3] & b[4];
    assign pp_4_4 = a[4] & b[4];
    assign pp_4_5 = a[5] & b[4];
    assign pp_4_6 = a[6] & b[4];
    assign pp_4_7 = a[7] & b[4];
    assign pp_4_8 = a[8] & b[4];
    assign pp_4_9 = a[9] & b[4];
    assign pp_4_10 = a[10] & b[4];
    assign pp_4_11 = a[11] & b[4];
    assign pp_5_0 = a[0] & b[5];
    assign pp_5_1 = a[1] & b[5];
    assign pp_5_2 = a[2] & b[5];
    assign pp_5_3 = a[3] & b[5];
    assign pp_5_4 = a[4] & b[5];
    assign pp_5_5 = a[5] & b[5];
    assign pp_5_6 = a[6] & b[5];
    assign pp_5_7 = a[7] & b[5];
    assign pp_5_8 = a[8] & b[5];
    assign pp_5_9 = a[9] & b[5];
    assign pp_5_10 = a[10] & b[5];
    assign pp_5_11 = a[11] & b[5];
    assign pp_6_0 = a[0] & b[6];
    assign pp_6_1 = a[1] & b[6];
    assign pp_6_2 = a[2] & b[6];
    assign pp_6_3 = a[3] & b[6];
    assign pp_6_4 = a[4] & b[6];
    assign pp_6_5 = a[5] & b[6];
    assign pp_6_6 = a[6] & b[6];
    assign pp_6_7 = a[7] & b[6];
    assign pp_6_8 = a[8] & b[6];
    assign pp_6_9 = a[9] & b[6];
    assign pp_6_10 = a[10] & b[6];
    assign pp_6_11 = a[11] & b[6];
    assign pp_7_0 = a[0] & b[7];
    assign pp_7_1 = a[1] & b[7];
    assign pp_7_2 = a[2] & b[7];
    assign pp_7_3 = a[3] & b[7];
    assign pp_7_4 = a[4] & b[7];
    assign pp_7_5 = a[5] & b[7];
    assign pp_7_6 = a[6] & b[7];
    assign pp_7_7 = a[7] & b[7];
    assign pp_7_8 = a[8] & b[7];
    assign pp_7_9 = a[9] & b[7];
    assign pp_7_10 = a[10] & b[7];
    assign pp_7_11 = a[11] & b[7];
    assign pp_8_0 = a[0] & b[8];
    assign pp_8_1 = a[1] & b[8];
    assign pp_8_2 = a[2] & b[8];
    assign pp_8_3 = a[3] & b[8];
    assign pp_8_4 = a[4] & b[8];
    assign pp_8_5 = a[5] & b[8];
    assign pp_8_6 = a[6] & b[8];
    assign pp_8_7 = a[7] & b[8];
    assign pp_8_8 = a[8] & b[8];
    assign pp_8_9 = a[9] & b[8];
    assign pp_8_10 = a[10] & b[8];
    assign pp_8_11 = a[11] & b[8];
    assign pp_9_0 = a[0] & b[9];
    assign pp_9_1 = a[1] & b[9];
    assign pp_9_2 = a[2] & b[9];
    assign pp_9_3 = a[3] & b[9];
    assign pp_9_4 = a[4] & b[9];
    assign pp_9_5 = a[5] & b[9];
    assign pp_9_6 = a[6] & b[9];
    assign pp_9_7 = a[7] & b[9];
    assign pp_9_8 = a[8] & b[9];
    assign pp_9_9 = a[9] & b[9];
    assign pp_9_10 = a[10] & b[9];
    assign pp_9_11 = a[11] & b[9];
    assign pp_10_0 = a[0] & b[10];
    assign pp_10_1 = a[1] & b[10];
    assign pp_10_2 = a[2] & b[10];
    assign pp_10_3 = a[3] & b[10];
    assign pp_10_4 = a[4] & b[10];
    assign pp_10_5 = a[5] & b[10];
    assign pp_10_6 = a[6] & b[10];
    assign pp_10_7 = a[7] & b[10];
    assign pp_10_8 = a[8] & b[10];
    assign pp_10_9 = a[9] & b[10];
    assign pp_10_10 = a[10] & b[10];
    assign pp_10_11 = a[11] & b[10];
    assign pp_11_0 = a[0] & b[11];
    assign pp_11_1 = a[1] & b[11];
    assign pp_11_2 = a[2] & b[11];
    assign pp_11_3 = a[3] & b[11];
    assign pp_11_4 = a[4] & b[11];
    assign pp_11_5 = a[5] & b[11];
    assign pp_11_6 = a[6] & b[11];
    assign pp_11_7 = a[7] & b[11];
    assign pp_11_8 = a[8] & b[11];
    assign pp_11_9 = a[9] & b[11];
    assign pp_11_10 = a[10] & b[11];
    assign pp_11_11 = a[11] & b[11];

    // Arbol de reduccion
    half_adder u0 (.a(pp_0_9), .b(pp_1_8), .s(s1_9_0), .cout(c1_9_0));
    full_adder u1 (.a(pp_0_10), .b(pp_1_9), .cin(pp_2_8), .s(s1_10_0), .cout(c1_10_0));
    half_adder u2 (.a(pp_3_7), .b(pp_4_6), .s(s1_10_3), .cout(c1_10_3));
    full_adder u3 (.a(pp_0_11), .b(pp_1_10), .cin(pp_2_9), .s(s1_11_0), .cout(c1_11_0));
    full_adder u4 (.a(pp_3_8), .b(pp_4_7), .cin(pp_5_6), .s(s1_11_3), .cout(c1_11_3));
    half_adder u5 (.a(pp_6_5), .b(pp_7_4), .s(s1_11_6), .cout(c1_11_6));
    full_adder u6 (.a(pp_1_11), .b(pp_2_10), .cin(pp_3_9), .s(s1_12_0), .cout(c1_12_0));
    full_adder u7 (.a(pp_4_8), .b(pp_5_7), .cin(pp_6_6), .s(s1_12_3), .cout(c1_12_3));
    half_adder u8 (.a(pp_7_5), .b(pp_8_4), .s(s1_12_6), .cout(c1_12_6));
    full_adder u9 (.a(pp_2_11), .b(pp_3_10), .cin(pp_4_9), .s(s1_13_0), .cout(c1_13_0));
    full_adder u10 (.a(pp_5_8), .b(pp_6_7), .cin(pp_7_6), .s(s1_13_3), .cout(c1_13_3));
    full_adder u11 (.a(pp_3_11), .b(pp_4_10), .cin(pp_5_9), .s(s1_14_0), .cout(c1_14_0));
    half_adder u12 (.a(pp_0_6), .b(pp_1_5), .s(s2_6_0), .cout(c2_6_0));
    full_adder u13 (.a(pp_0_7), .b(pp_1_6), .cin(pp_2_5), .s(s2_7_0), .cout(c2_7_0));
    half_adder u14 (.a(pp_3_4), .b(pp_4_3), .s(s2_7_3), .cout(c2_7_3));
    full_adder u15 (.a(pp_0_8), .b(pp_1_7), .cin(pp_2_6), .s(s2_8_0), .cout(c2_8_0));
    full_adder u16 (.a(pp_3_5), .b(pp_4_4), .cin(pp_5_3), .s(s2_8_3), .cout(c2_8_3));
    half_adder u17 (.a(pp_6_2), .b(pp_7_1), .s(s2_8_6), .cout(c2_8_6));
    full_adder u18 (.a(s1_9_0), .b(pp_2_7), .cin(pp_3_6), .s(s2_9_0), .cout(c2_9_0));
    full_adder u19 (.a(pp_4_5), .b(pp_5_4), .cin(pp_6_3), .s(s2_9_3), .cout(c2_9_3));
    full_adder u20 (.a(pp_7_2), .b(pp_8_1), .cin(pp_9_0), .s(s2_9_6), .cout(c2_9_6));
    full_adder u21 (.a(c1_9_0), .b(s1_10_0), .cin(s1_10_3), .s(s2_10_0), .cout(c2_10_0));
    full_adder u22 (.a(pp_5_5), .b(pp_6_4), .cin(pp_7_3), .s(s2_10_3), .cout(c2_10_3));
    full_adder u23 (.a(pp_8_2), .b(pp_9_1), .cin(pp_10_0), .s(s2_10_6), .cout(c2_10_6));
    full_adder u24 (.a(c1_10_0), .b(c1_10_3), .cin(s1_11_0), .s(s2_11_0), .cout(c2_11_0));
    full_adder u25 (.a(s1_11_3), .b(s1_11_6), .cin(pp_8_3), .s(s2_11_3), .cout(c2_11_3));
    full_adder u26 (.a(pp_9_2), .b(pp_10_1), .cin(pp_11_0), .s(s2_11_6), .cout(c2_11_6));
    full_adder u27 (.a(c1_11_0), .b(c1_11_3), .cin(c1_11_6), .s(s2_12_0), .cout(c2_12_0));
    full_adder u28 (.a(s1_12_0), .b(s1_12_3), .cin(s1_12_6), .s(s2_12_3), .cout(c2_12_3));
    full_adder u29 (.a(pp_9_3), .b(pp_10_2), .cin(pp_11_1), .s(s2_12_6), .cout(c2_12_6));
    full_adder u30 (.a(c1_12_0), .b(c1_12_3), .cin(c1_12_6), .s(s2_13_0), .cout(c2_13_0));
    full_adder u31 (.a(s1_13_0), .b(s1_13_3), .cin(pp_8_5), .s(s2_13_3), .cout(c2_13_3));
    full_adder u32 (.a(pp_9_4), .b(pp_10_3), .cin(pp_11_2), .s(s2_13_6), .cout(c2_13_6));
    full_adder u33 (.a(c1_13_0), .b(c1_13_3), .cin(s1_14_0), .s(s2_14_0), .cout(c2_14_0));
    full_adder u34 (.a(pp_6_8), .b(pp_7_7), .cin(pp_8_6), .s(s2_14_3), .cout(c2_14_3));
    full_adder u35 (.a(pp_9_5), .b(pp_10_4), .cin(pp_11_3), .s(s2_14_6), .cout(c2_14_6));
    full_adder u36 (.a(c1_14_0), .b(pp_4_11), .cin(pp_5_10), .s(s2_15_0), .cout(c2_15_0));
    full_adder u37 (.a(pp_6_9), .b(pp_7_8), .cin(pp_8_7), .s(s2_15_3), .cout(c2_15_3));
    full_adder u38 (.a(pp_9_6), .b(pp_10_5), .cin(pp_11_4), .s(s2_15_6), .cout(c2_15_6));
    full_adder u39 (.a(pp_5_11), .b(pp_6_10), .cin(pp_7_9), .s(s2_16_0), .cout(c2_16_0));
    full_adder u40 (.a(pp_8_8), .b(pp_9_7), .cin(pp_10_6), .s(s2_16_3), .cout(c2_16_3));
    full_adder u41 (.a(pp_6_11), .b(pp_7_10), .cin(pp_8_9), .s(s2_17_0), .cout(c2_17_0));
    half_adder u42 (.a(pp_0_4), .b(pp_1_3), .s(s3_4_0), .cout(c3_4_0));
    full_adder u43 (.a(pp_0_5), .b(pp_1_4), .cin(pp_2_3), .s(s3_5_0), .cout(c3_5_0));
    half_adder u44 (.a(pp_3_2), .b(pp_4_1), .s(s3_5_3), .cout(c3_5_3));
    full_adder u45 (.a(s2_6_0), .b(pp_2_4), .cin(pp_3_3), .s(s3_6_0), .cout(c3_6_0));
    full_adder u46 (.a(pp_4_2), .b(pp_5_1), .cin(pp_6_0), .s(s3_6_3), .cout(c3_6_3));
    full_adder u47 (.a(c2_6_0), .b(s2_7_0), .cin(s2_7_3), .s(s3_7_0), .cout(c3_7_0));
    full_adder u48 (.a(pp_5_2), .b(pp_6_1), .cin(pp_7_0), .s(s3_7_3), .cout(c3_7_3));
    full_adder u49 (.a(c2_7_0), .b(c2_7_3), .cin(s2_8_0), .s(s3_8_0), .cout(c3_8_0));
    full_adder u50 (.a(s2_8_3), .b(s2_8_6), .cin(pp_8_0), .s(s3_8_3), .cout(c3_8_3));
    full_adder u51 (.a(c2_8_0), .b(c2_8_3), .cin(c2_8_6), .s(s3_9_0), .cout(c3_9_0));
    full_adder u52 (.a(s2_9_0), .b(s2_9_3), .cin(s2_9_6), .s(s3_9_3), .cout(c3_9_3));
    full_adder u53 (.a(c2_9_0), .b(c2_9_3), .cin(c2_9_6), .s(s3_10_0), .cout(c3_10_0));
    full_adder u54 (.a(s2_10_0), .b(s2_10_3), .cin(s2_10_6), .s(s3_10_3), .cout(c3_10_3));
    full_adder u55 (.a(c2_10_0), .b(c2_10_3), .cin(c2_10_6), .s(s3_11_0), .cout(c3_11_0));
    full_adder u56 (.a(s2_11_0), .b(s2_11_3), .cin(s2_11_6), .s(s3_11_3), .cout(c3_11_3));
    full_adder u57 (.a(c2_11_0), .b(c2_11_3), .cin(c2_11_6), .s(s3_12_0), .cout(c3_12_0));
    full_adder u58 (.a(s2_12_0), .b(s2_12_3), .cin(s2_12_6), .s(s3_12_3), .cout(c3_12_3));
    full_adder u59 (.a(c2_12_0), .b(c2_12_3), .cin(c2_12_6), .s(s3_13_0), .cout(c3_13_0));
    full_adder u60 (.a(s2_13_0), .b(s2_13_3), .cin(s2_13_6), .s(s3_13_3), .cout(c3_13_3));
    full_adder u61 (.a(c2_13_0), .b(c2_13_3), .cin(c2_13_6), .s(s3_14_0), .cout(c3_14_0));
    full_adder u62 (.a(s2_14_0), .b(s2_14_3), .cin(s2_14_6), .s(s3_14_3), .cout(c3_14_3));
    full_adder u63 (.a(c2_14_0), .b(c2_14_3), .cin(c2_14_6), .s(s3_15_0), .cout(c3_15_0));
    full_adder u64 (.a(s2_15_0), .b(s2_15_3), .cin(s2_15_6), .s(s3_15_3), .cout(c3_15_3));
    full_adder u65 (.a(c2_15_0), .b(c2_15_3), .cin(c2_15_6), .s(s3_16_0), .cout(c3_16_0));
    full_adder u66 (.a(s2_16_0), .b(s2_16_3), .cin(pp_11_5), .s(s3_16_3), .cout(c3_16_3));
    full_adder u67 (.a(c2_16_0), .b(c2_16_3), .cin(s2_17_0), .s(s3_17_0), .cout(c3_17_0));
    full_adder u68 (.a(pp_9_8), .b(pp_10_7), .cin(pp_11_6), .s(s3_17_3), .cout(c3_17_3));
    full_adder u69 (.a(c2_17_0), .b(pp_7_11), .cin(pp_8_10), .s(s3_18_0), .cout(c3_18_0));
    full_adder u70 (.a(pp_9_9), .b(pp_10_8), .cin(pp_11_7), .s(s3_18_3), .cout(c3_18_3));
    full_adder u71 (.a(pp_8_11), .b(pp_9_10), .cin(pp_10_9), .s(s3_19_0), .cout(c3_19_0));
    half_adder u72 (.a(pp_0_3), .b(pp_1_2), .s(s4_3_0), .cout(c4_3_0));
    full_adder u73 (.a(s3_4_0), .b(pp_2_2), .cin(pp_3_1), .s(s4_4_0), .cout(c4_4_0));
    full_adder u74 (.a(c3_4_0), .b(s3_5_0), .cin(s3_5_3), .s(s4_5_0), .cout(c4_5_0));
    full_adder u75 (.a(c3_5_0), .b(c3_5_3), .cin(s3_6_0), .s(s4_6_0), .cout(c4_6_0));
    full_adder u76 (.a(c3_6_0), .b(c3_6_3), .cin(s3_7_0), .s(s4_7_0), .cout(c4_7_0));
    full_adder u77 (.a(c3_7_0), .b(c3_7_3), .cin(s3_8_0), .s(s4_8_0), .cout(c4_8_0));
    full_adder u78 (.a(c3_8_0), .b(c3_8_3), .cin(s3_9_0), .s(s4_9_0), .cout(c4_9_0));
    full_adder u79 (.a(c3_9_0), .b(c3_9_3), .cin(s3_10_0), .s(s4_10_0), .cout(c4_10_0));
    full_adder u80 (.a(c3_10_0), .b(c3_10_3), .cin(s3_11_0), .s(s4_11_0), .cout(c4_11_0));
    full_adder u81 (.a(c3_11_0), .b(c3_11_3), .cin(s3_12_0), .s(s4_12_0), .cout(c4_12_0));
    full_adder u82 (.a(c3_12_0), .b(c3_12_3), .cin(s3_13_0), .s(s4_13_0), .cout(c4_13_0));
    full_adder u83 (.a(c3_13_0), .b(c3_13_3), .cin(s3_14_0), .s(s4_14_0), .cout(c4_14_0));
    full_adder u84 (.a(c3_14_0), .b(c3_14_3), .cin(s3_15_0), .s(s4_15_0), .cout(c4_15_0));
    full_adder u85 (.a(c3_15_0), .b(c3_15_3), .cin(s3_16_0), .s(s4_16_0), .cout(c4_16_0));
    full_adder u86 (.a(c3_16_0), .b(c3_16_3), .cin(s3_17_0), .s(s4_17_0), .cout(c4_17_0));
    full_adder u87 (.a(c3_17_0), .b(c3_17_3), .cin(s3_18_0), .s(s4_18_0), .cout(c4_18_0));
    full_adder u88 (.a(c3_18_0), .b(c3_18_3), .cin(s3_19_0), .s(s4_19_0), .cout(c4_19_0));
    full_adder u89 (.a(c3_19_0), .b(pp_9_11), .cin(pp_10_10), .s(s4_20_0), .cout(c4_20_0));
    half_adder u90 (.a(pp_0_2), .b(pp_1_1), .s(s5_2_0), .cout(c5_2_0));
    full_adder u91 (.a(s4_3_0), .b(pp_2_1), .cin(pp_3_0), .s(s5_3_0), .cout(c5_3_0));
    full_adder u92 (.a(c4_3_0), .b(s4_4_0), .cin(pp_4_0), .s(s5_4_0), .cout(c5_4_0));
    full_adder u93 (.a(c4_4_0), .b(s4_5_0), .cin(pp_5_0), .s(s5_5_0), .cout(c5_5_0));
    full_adder u94 (.a(c4_5_0), .b(s4_6_0), .cin(s3_6_3), .s(s5_6_0), .cout(c5_6_0));
    full_adder u95 (.a(c4_6_0), .b(s4_7_0), .cin(s3_7_3), .s(s5_7_0), .cout(c5_7_0));
    full_adder u96 (.a(c4_7_0), .b(s4_8_0), .cin(s3_8_3), .s(s5_8_0), .cout(c5_8_0));
    full_adder u97 (.a(c4_8_0), .b(s4_9_0), .cin(s3_9_3), .s(s5_9_0), .cout(c5_9_0));
    full_adder u98 (.a(c4_9_0), .b(s4_10_0), .cin(s3_10_3), .s(s5_10_0), .cout(c5_10_0));
    full_adder u99 (.a(c4_10_0), .b(s4_11_0), .cin(s3_11_3), .s(s5_11_0), .cout(c5_11_0));
    full_adder u100 (.a(c4_11_0), .b(s4_12_0), .cin(s3_12_3), .s(s5_12_0), .cout(c5_12_0));
    full_adder u101 (.a(c4_12_0), .b(s4_13_0), .cin(s3_13_3), .s(s5_13_0), .cout(c5_13_0));
    full_adder u102 (.a(c4_13_0), .b(s4_14_0), .cin(s3_14_3), .s(s5_14_0), .cout(c5_14_0));
    full_adder u103 (.a(c4_14_0), .b(s4_15_0), .cin(s3_15_3), .s(s5_15_0), .cout(c5_15_0));
    full_adder u104 (.a(c4_15_0), .b(s4_16_0), .cin(s3_16_3), .s(s5_16_0), .cout(c5_16_0));
    full_adder u105 (.a(c4_16_0), .b(s4_17_0), .cin(s3_17_3), .s(s5_17_0), .cout(c5_17_0));
    full_adder u106 (.a(c4_17_0), .b(s4_18_0), .cin(s3_18_3), .s(s5_18_0), .cout(c5_18_0));
    full_adder u107 (.a(c4_18_0), .b(s4_19_0), .cin(pp_11_8), .s(s5_19_0), .cout(c5_19_0));
    full_adder u108 (.a(c4_19_0), .b(s4_20_0), .cin(pp_11_9), .s(s5_20_0), .cout(c5_20_0));
    full_adder u109 (.a(c4_20_0), .b(pp_10_11), .cin(pp_11_10), .s(s5_21_0), .cout(c5_21_0));

    // Sumador final (dos filas)
    wire [23:0] rowA = {1'b0, c5_21_0, c5_20_0, c5_19_0, c5_18_0, c5_17_0, c5_16_0, c5_15_0, c5_14_0, c5_13_0, c5_12_0, c5_11_0, c5_10_0, c5_9_0, c5_8_0, c5_7_0, c5_6_0, c5_5_0, c5_4_0, c5_3_0, c5_2_0, s5_2_0, pp_0_1, pp_0_0};
    wire [23:0] rowB = {1'b0, pp_11_11, s5_21_0, s5_20_0, s5_19_0, s5_18_0, s5_17_0, s5_16_0, s5_15_0, s5_14_0, s5_13_0, s5_12_0, s5_11_0, s5_10_0, s5_9_0, s5_8_0, s5_7_0, s5_6_0, s5_5_0, s5_4_0, s5_3_0, pp_2_0, pp_1_0, 1'b0};
    assign p = rowA + rowB;
endmodule
`default_nettype wire
