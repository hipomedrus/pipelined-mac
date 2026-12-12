module kogge_stone_32 (
    input [31:0] a,
    input [31:0] b,
    input cin,
    output [31:0] sum,
    output cout
);

    // Individual propagate and generate
    wire [31:0] p;
    wire [31:0] g;

    // Prefix signals for each stage
    wire [31:0] g0, p0;
    wire [31:0] g1, p1;
    wire [31:0] g2, p2;
    wire [31:0] g3, p3;
    wire [31:0] g4, p4;
    wire [31:0] g5;

    // Carry signals
    wire [32:0] carry;
    wire temp0;


    // PART 1: Initial propagate and generate

    xor (p[0], a[0], b[0]);
    xor (p[1], a[1], b[1]);
    xor (p[2], a[2], b[2]);
    xor (p[3], a[3], b[3]);
    xor (p[4], a[4], b[4]);
    xor (p[5], a[5], b[5]);
    xor (p[6], a[6], b[6]);
    xor (p[7], a[7], b[7]);
    xor (p[8], a[8], b[8]);
    xor (p[9], a[9], b[9]);
    xor (p[10], a[10], b[10]);
    xor (p[11], a[11], b[11]);
    xor (p[12], a[12], b[12]);
    xor (p[13], a[13], b[13]);
    xor (p[14], a[14], b[14]);
    xor (p[15], a[15], b[15]);
    xor (p[16], a[16], b[16]);
    xor (p[17], a[17], b[17]);
    xor (p[18], a[18], b[18]);
    xor (p[19], a[19], b[19]);
    xor (p[20], a[20], b[20]);
    xor (p[21], a[21], b[21]);
    xor (p[22], a[22], b[22]);
    xor (p[23], a[23], b[23]);
    xor (p[24], a[24], b[24]);
    xor (p[25], a[25], b[25]);
    xor (p[26], a[26], b[26]);
    xor (p[27], a[27], b[27]);
    xor (p[28], a[28], b[28]);
    xor (p[29], a[29], b[29]);
    xor (p[30], a[30], b[30]);
    xor (p[31], a[31], b[31]);

    and (g[0], a[0], b[0]);
    and (g[1], a[1], b[1]);
    and (g[2], a[2], b[2]);
    and (g[3], a[3], b[3]);
    and (g[4], a[4], b[4]);
    and (g[5], a[5], b[5]);
    and (g[6], a[6], b[6]);
    and (g[7], a[7], b[7]);
    and (g[8], a[8], b[8]);
    and (g[9], a[9], b[9]);
    and (g[10], a[10], b[10]);
    and (g[11], a[11], b[11]);
    and (g[12], a[12], b[12]);
    and (g[13], a[13], b[13]);
    and (g[14], a[14], b[14]);
    and (g[15], a[15], b[15]);
    and (g[16], a[16], b[16]);
    and (g[17], a[17], b[17]);
    and (g[18], a[18], b[18]);
    and (g[19], a[19], b[19]);
    and (g[20], a[20], b[20]);
    and (g[21], a[21], b[21]);
    and (g[22], a[22], b[22]);
    and (g[23], a[23], b[23]);
    and (g[24], a[24], b[24]);
    and (g[25], a[25], b[25]);
    and (g[26], a[26], b[26]);
    and (g[27], a[27], b[27]);
    and (g[28], a[28], b[28]);
    and (g[29], a[29], b[29]);
    and (g[30], a[30], b[30]);
    and (g[31], a[31], b[31]);

    // Include carry-in in bit 0
    and (temp0, p[0], cin);
    or  (g0[0], g[0], temp0);

    assign g0[31:1] = g[31:1];
    assign p0 = p;


    // PART 2: Stage 1 (Distance = 1)

    assign g1[0] = g0[0];
    assign p1[0] = p0[0];

    prefix_black s1_1  (g0[1], p0[1], g0[0], p0[0], g1[1], p1[1]);
    prefix_black s1_2  (g0[2], p0[2], g0[1], p0[1], g1[2], p1[2]);
    prefix_black s1_3  (g0[3], p0[3], g0[2], p0[2], g1[3], p1[3]);
    prefix_black s1_4  (g0[4], p0[4], g0[3], p0[3], g1[4], p1[4]);
    prefix_black s1_5  (g0[5], p0[5], g0[4], p0[4], g1[5], p1[5]);
    prefix_black s1_6  (g0[6], p0[6], g0[5], p0[5], g1[6], p1[6]);
    prefix_black s1_7  (g0[7], p0[7], g0[6], p0[6], g1[7], p1[7]);
    prefix_black s1_8  (g0[8], p0[8], g0[7], p0[7], g1[8], p1[8]);
    prefix_black s1_9  (g0[9], p0[9], g0[8], p0[8], g1[9], p1[9]);
    prefix_black s1_10 (g0[10], p0[10], g0[9], p0[9], g1[10], p1[10]);
    prefix_black s1_11 (g0[11], p0[11], g0[10], p0[10], g1[11], p1[11]);
    prefix_black s1_12 (g0[12], p0[12], g0[11], p0[11], g1[12], p1[12]);
    prefix_black s1_13 (g0[13], p0[13], g0[12], p0[12], g1[13], p1[13]);
    prefix_black s1_14 (g0[14], p0[14], g0[13], p0[13], g1[14], p1[14]);
    prefix_black s1_15 (g0[15], p0[15], g0[14], p0[14], g1[15], p1[15]);
    prefix_black s1_16 (g0[16], p0[16], g0[15], p0[15], g1[16], p1[16]);
    prefix_black s1_17 (g0[17], p0[17], g0[16], p0[16], g1[17], p1[17]);
    prefix_black s1_18 (g0[18], p0[18], g0[17], p0[17], g1[18], p1[18]);
    prefix_black s1_19 (g0[19], p0[19], g0[18], p0[18], g1[19], p1[19]);
    prefix_black s1_20 (g0[20], p0[20], g0[19], p0[19], g1[20], p1[20]);
    prefix_black s1_21 (g0[21], p0[21], g0[20], p0[20], g1[21], p1[21]);
    prefix_black s1_22 (g0[22], p0[22], g0[21], p0[21], g1[22], p1[22]);
    prefix_black s1_23 (g0[23], p0[23], g0[22], p0[22], g1[23], p1[23]);
    prefix_black s1_24 (g0[24], p0[24], g0[23], p0[23], g1[24], p1[24]);
    prefix_black s1_25 (g0[25], p0[25], g0[24], p0[24], g1[25], p1[25]);
    prefix_black s1_26 (g0[26], p0[26], g0[25], p0[25], g1[26], p1[26]);
    prefix_black s1_27 (g0[27], p0[27], g0[26], p0[26], g1[27], p1[27]);
    prefix_black s1_28 (g0[28], p0[28], g0[27], p0[27], g1[28], p1[28]);
    prefix_black s1_29 (g0[29], p0[29], g0[28], p0[28], g1[29], p1[29]);
    prefix_black s1_30 (g0[30], p0[30], g0[29], p0[29], g1[30], p1[30]);
    prefix_black s1_31 (g0[31], p0[31], g0[30], p0[30], g1[31], p1[31]);


    // PART 3: Stage 2 (Distance = 2)

    assign g2[1:0] = g1[1:0];
    assign p2[1:0] = p1[1:0];

    prefix_black s2_2  (g1[2], p1[2], g1[0], p1[0], g2[2], p2[2]);
    prefix_black s2_3  (g1[3], p1[3], g1[1], p1[1], g2[3], p2[3]);
    prefix_black s2_4  (g1[4], p1[4], g1[2], p1[2], g2[4], p2[4]);
    prefix_black s2_5  (g1[5], p1[5], g1[3], p1[3], g2[5], p2[5]);
    prefix_black s2_6  (g1[6], p1[6], g1[4], p1[4], g2[6], p2[6]);
    prefix_black s2_7  (g1[7], p1[7], g1[5], p1[5], g2[7], p2[7]);
    prefix_black s2_8  (g1[8], p1[8], g1[6], p1[6], g2[8], p2[8]);
    prefix_black s2_9  (g1[9], p1[9], g1[7], p1[7], g2[9], p2[9]);
    prefix_black s2_10 (g1[10], p1[10], g1[8], p1[8], g2[10], p2[10]);
    prefix_black s2_11 (g1[11], p1[11], g1[9], p1[9], g2[11], p2[11]);
    prefix_black s2_12 (g1[12], p1[12], g1[10], p1[10], g2[12], p2[12]);
    prefix_black s2_13 (g1[13], p1[13], g1[11], p1[11], g2[13], p2[13]);
    prefix_black s2_14 (g1[14], p1[14], g1[12], p1[12], g2[14], p2[14]);
    prefix_black s2_15 (g1[15], p1[15], g1[13], p1[13], g2[15], p2[15]);
    prefix_black s2_16 (g1[16], p1[16], g1[14], p1[14], g2[16], p2[16]);
    prefix_black s2_17 (g1[17], p1[17], g1[15], p1[15], g2[17], p2[17]);
    prefix_black s2_18 (g1[18], p1[18], g1[16], p1[16], g2[18], p2[18]);
    prefix_black s2_19 (g1[19], p1[19], g1[17], p1[17], g2[19], p2[19]);
    prefix_black s2_20 (g1[20], p1[20], g1[18], p1[18], g2[20], p2[20]);
    prefix_black s2_21 (g1[21], p1[21], g1[19], p1[19], g2[21], p2[21]);
    prefix_black s2_22 (g1[22], p1[22], g1[20], p1[20], g2[22], p2[22]);
    prefix_black s2_23 (g1[23], p1[23], g1[21], p1[21], g2[23], p2[23]);
    prefix_black s2_24 (g1[24], p1[24], g1[22], p1[22], g2[24], p2[24]);
    prefix_black s2_25 (g1[25], p1[25], g1[23], p1[23], g2[25], p2[25]);
    prefix_black s2_26 (g1[26], p1[26], g1[24], p1[24], g2[26], p2[26]);
    prefix_black s2_27 (g1[27], p1[27], g1[25], p1[25], g2[27], p2[27]);
    prefix_black s2_28 (g1[28], p1[28], g1[26], p1[26], g2[28], p2[28]);
    prefix_black s2_29 (g1[29], p1[29], g1[27], p1[27], g2[29], p2[29]);
    prefix_black s2_30 (g1[30], p1[30], g1[28], p1[28], g2[30], p2[30]);
    prefix_black s2_31 (g1[31], p1[31], g1[29], p1[29], g2[31], p2[31]);


    // PART 4: Stage 3 (Distance = 4)

    assign g3[3:0] = g2[3:0];
    assign p3[3:0] = p2[3:0];

    prefix_black s3_4  (g2[4], p2[4], g2[0], p2[0], g3[4], p3[4]);
    prefix_black s3_5  (g2[5], p2[5], g2[1], p2[1], g3[5], p3[5]);
    prefix_black s3_6  (g2[6], p2[6], g2[2], p2[2], g3[6], p3[6]);
    prefix_black s3_7  (g2[7], p2[7], g2[3], p2[3], g3[7], p3[7]);
    prefix_black s3_8  (g2[8], p2[8], g2[4], p2[4], g3[8], p3[8]);
    prefix_black s3_9  (g2[9], p2[9], g2[5], p2[5], g3[9], p3[9]);
    prefix_black s3_10 (g2[10], p2[10], g2[6], p2[6], g3[10], p3[10]);
    prefix_black s3_11 (g2[11], p2[11], g2[7], p2[7], g3[11], p3[11]);
    prefix_black s3_12 (g2[12], p2[12], g2[8], p2[8], g3[12], p3[12]);
    prefix_black s3_13 (g2[13], p2[13], g2[9], p2[9], g3[13], p3[13]);
    prefix_black s3_14 (g2[14], p2[14], g2[10], p2[10], g3[14], p3[14]);
    prefix_black s3_15 (g2[15], p2[15], g2[11], p2[11], g3[15], p3[15]);
    prefix_black s3_16 (g2[16], p2[16], g2[12], p2[12], g3[16], p3[16]);
    prefix_black s3_17 (g2[17], p2[17], g2[13], p2[13], g3[17], p3[17]);
    prefix_black s3_18 (g2[18], p2[18], g2[14], p2[14], g3[18], p3[18]);
    prefix_black s3_19 (g2[19], p2[19], g2[15], p2[15], g3[19], p3[19]);
    prefix_black s3_20 (g2[20], p2[20], g2[16], p2[16], g3[20], p3[20]);
    prefix_black s3_21 (g2[21], p2[21], g2[17], p2[17], g3[21], p3[21]);
    prefix_black s3_22 (g2[22], p2[22], g2[18], p2[18], g3[22], p3[22]);
    prefix_black s3_23 (g2[23], p2[23], g2[19], p2[19], g3[23], p3[23]);
    prefix_black s3_24 (g2[24], p2[24], g2[20], p2[20], g3[24], p3[24]);
    prefix_black s3_25 (g2[25], p2[25], g2[21], p2[21], g3[25], p3[25]);
    prefix_black s3_26 (g2[26], p2[26], g2[22], p2[22], g3[26], p3[26]);
    prefix_black s3_27 (g2[27], p2[27], g2[23], p2[23], g3[27], p3[27]);
    prefix_black s3_28 (g2[28], p2[28], g2[24], p2[24], g3[28], p3[28]);
    prefix_black s3_29 (g2[29], p2[29], g2[25], p2[25], g3[29], p3[29]);
    prefix_black s3_30 (g2[30], p2[30], g2[26], p2[26], g3[30], p3[30]);
    prefix_black s3_31 (g2[31], p2[31], g2[27], p2[27], g3[31], p3[31]);


    // PART 5: Stage 4 (Distance = 8)

    assign g4[7:0] = g3[7:0];
    assign p4[7:0] = p3[7:0];

    prefix_black s4_8  (g3[8], p3[8], g3[0], p3[0], g4[8], p4[8]);
    prefix_black s4_9  (g3[9], p3[9], g3[1], p3[1], g4[9], p4[9]);
    prefix_black s4_10 (g3[10], p3[10], g3[2], p3[2], g4[10], p4[10]);
    prefix_black s4_11 (g3[11], p3[11], g3[3], p3[3], g4[11], p4[11]);
    prefix_black s4_12 (g3[12], p3[12], g3[4], p3[4], g4[12], p4[12]);
    prefix_black s4_13 (g3[13], p3[13], g3[5], p3[5], g4[13], p4[13]);
    prefix_black s4_14 (g3[14], p3[14], g3[6], p3[6], g4[14], p4[14]);
    prefix_black s4_15 (g3[15], p3[15], g3[7], p3[7], g4[15], p4[15]);
    prefix_black s4_16 (g3[16], p3[16], g3[8], p3[8], g4[16], p4[16]);
    prefix_black s4_17 (g3[17], p3[17], g3[9], p3[9], g4[17], p4[17]);
    prefix_black s4_18 (g3[18], p3[18], g3[10], p3[10], g4[18], p4[18]);
    prefix_black s4_19 (g3[19], p3[19], g3[11], p3[11], g4[19], p4[19]);
    prefix_black s4_20 (g3[20], p3[20], g3[12], p3[12], g4[20], p4[20]);
    prefix_black s4_21 (g3[21], p3[21], g3[13], p3[13], g4[21], p4[21]);
    prefix_black s4_22 (g3[22], p3[22], g3[14], p3[14], g4[22], p4[22]);
    prefix_black s4_23 (g3[23], p3[23], g3[15], p3[15], g4[23], p4[23]);
    prefix_black s4_24 (g3[24], p3[24], g3[16], p3[16], g4[24], p4[24]);
    prefix_black s4_25 (g3[25], p3[25], g3[17], p3[17], g4[25], p4[25]);
    prefix_black s4_26 (g3[26], p3[26], g3[18], p3[18], g4[26], p4[26]);
    prefix_black s4_27 (g3[27], p3[27], g3[19], p3[19], g4[27], p4[27]);
    prefix_black s4_28 (g3[28], p3[28], g3[20], p3[20], g4[28], p4[28]);
    prefix_black s4_29 (g3[29], p3[29], g3[21], p3[21], g4[29], p4[29]);
    prefix_black s4_30 (g3[30], p3[30], g3[22], p3[22], g4[30], p4[30]);
    prefix_black s4_31 (g3[31], p3[31], g3[23], p3[23], g4[31], p4[31]);


    // PART 6: Stage 5 (Distance = 16)

    assign g5[15:0] = g4[15:0];

    prefix_gray s5_16 (g4[16], p4[16], g4[0], g5[16]);
    prefix_gray s5_17 (g4[17], p4[17], g4[1], g5[17]);
    prefix_gray s5_18 (g4[18], p4[18], g4[2], g5[18]);
    prefix_gray s5_19 (g4[19], p4[19], g4[3], g5[19]);
    prefix_gray s5_20 (g4[20], p4[20], g4[4], g5[20]);
    prefix_gray s5_21 (g4[21], p4[21], g4[5], g5[21]);
    prefix_gray s5_22 (g4[22], p4[22], g4[6], g5[22]);
    prefix_gray s5_23 (g4[23], p4[23], g4[7], g5[23]);
    prefix_gray s5_24 (g4[24], p4[24], g4[8], g5[24]);
    prefix_gray s5_25 (g4[25], p4[25], g4[9], g5[25]);
    prefix_gray s5_26 (g4[26], p4[26], g4[10], g5[26]);
    prefix_gray s5_27 (g4[27], p4[27], g4[11], g5[27]);
    prefix_gray s5_28 (g4[28], p4[28], g4[12], g5[28]);
    prefix_gray s5_29 (g4[29], p4[29], g4[13], g5[29]);
    prefix_gray s5_30 (g4[30], p4[30], g4[14], g5[30]);
    prefix_gray s5_31 (g4[31], p4[31], g4[15], g5[31]);


    // PART 7: Connect carry signals

    assign carry[0] = cin;
    assign carry[32:1] = g5;


    // PART 8: Calculate sum bits

    xor (sum[0], p[0], carry[0]);
    xor (sum[1], p[1], carry[1]);
    xor (sum[2], p[2], carry[2]);
    xor (sum[3], p[3], carry[3]);
    xor (sum[4], p[4], carry[4]);
    xor (sum[5], p[5], carry[5]);
    xor (sum[6], p[6], carry[6]);
    xor (sum[7], p[7], carry[7]);
    xor (sum[8], p[8], carry[8]);
    xor (sum[9], p[9], carry[9]);
    xor (sum[10], p[10], carry[10]);
    xor (sum[11], p[11], carry[11]);
    xor (sum[12], p[12], carry[12]);
    xor (sum[13], p[13], carry[13]);
    xor (sum[14], p[14], carry[14]);
    xor (sum[15], p[15], carry[15]);
    xor (sum[16], p[16], carry[16]);
    xor (sum[17], p[17], carry[17]);
    xor (sum[18], p[18], carry[18]);
    xor (sum[19], p[19], carry[19]);
    xor (sum[20], p[20], carry[20]);
    xor (sum[21], p[21], carry[21]);
    xor (sum[22], p[22], carry[22]);
    xor (sum[23], p[23], carry[23]);
    xor (sum[24], p[24], carry[24]);
    xor (sum[25], p[25], carry[25]);
    xor (sum[26], p[26], carry[26]);
    xor (sum[27], p[27], carry[27]);
    xor (sum[28], p[28], carry[28]);
    xor (sum[29], p[29], carry[29]);
    xor (sum[30], p[30], carry[30]);
    xor (sum[31], p[31], carry[31]);

    assign cout = carry[32];

endmodule
