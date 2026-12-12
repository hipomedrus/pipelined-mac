
module reduction_tree_16x16 (
    input wire [255:0] pp,
    output wire [31:0] row0,
    output wire [31:0] row1
);


    /*----------------  STAGE 1 -------------------------*/


    // Stage 1 - Column 13
    wire s1_c13_sum;
    wire s1_c13_carry;

    half_adder ha_s1_c13 (
        .a(pp[13]),
        .b(pp[163]),
        .sum(s1_c13_sum),
        .carry(s1_c13_carry)
    );

    // Stage 1 - Column 14
    wire s1_c14_fa_sum;
    wire s1_c14_fa_carry;

    compressor_3_2 fa_s1_c14 (
        .a(pp[14]),
        .b(pp[29]),
        .cin(pp[44]),
        .sum(s1_c14_fa_sum),
        .carry(s1_c14_fa_carry)
    );

    wire s1_c14_ha_sum;
    wire s1_c14_ha_carry;

    half_adder ha_s1_c14 (
        .a(pp[59]),
        .b(pp[74]),
        .sum(s1_c14_ha_sum),
        .carry(s1_c14_ha_carry)
    );

    // Stage 1 - Column 15

    wire s1_c15_comp_sum;
    wire s1_c15_comp_carry;
    wire s1_c15_comp_cout;

    compressor_4_2_optimized comp_s1_c15(
        .x1(pp[15]),
        .x2(pp[30]),
        .x3(pp[45]),
        .x4(pp[60]),
        .cin(pp[75]),
        .sum(s1_c15_comp_sum),
        .carry(s1_c15_comp_carry),
        .cout(s1_c15_comp_cout)
    );


    wire s1_c15_ha_sum;
    wire s1_c15_ha_carry;

    half_adder ha_s1_c15 (
        .a(pp[90]),
        .b(pp[105]),
        .sum(s1_c15_ha_sum),
        .carry(s1_c15_ha_carry)
    );

    // Stage 1 - Column 16

    wire s1_c16_comp_sum;
    wire s1_c16_comp_carry;
    wire s1_c16_comp_cout;

    compressor_4_2_optimized comp_s1_c16 (
        .x1(pp[31]),
        .x2(pp[46]),
        .x3(pp[61]),
        .x4(pp[76]),
        .cin(pp[91]),
        .sum(s1_c16_comp_sum),
        .carry(s1_c16_comp_carry),
        .cout(s1_c16_comp_cout)
    );

    wire s1_c16_ha_sum;
    wire s1_c16_ha_carry;

    half_adder ha_s1_c16 (
        .a(pp[106]),
        .b(pp[121]),
        .sum(s1_c16_ha_sum),
        .carry(s1_c16_ha_carry)
    );

    // Stage 1 - Column 17

    wire s1_c17_comp_sum;
    wire s1_c17_comp_carry;
    wire s1_c17_comp_cout;

    compressor_4_2_optimized comp_s1_c17 (
        .x1(pp[47]),
        .x2(pp[62]),
        .x3(pp[77]),
        .x4(pp[92]),
        .cin(pp[107]),
        .sum(s1_c17_comp_sum),
        .carry(s1_c17_comp_carry),
        .cout(s1_c17_comp_cout)
    );


    // Stage 1 - Column 18

    wire s1_c18_fa_sum;
    wire s1_c18_fa_carry;

    compressor_3_2 fa_s1_c18 (
        .a(pp[63]),
        .b(pp[78]),
        .cin(pp[93]),
        .sum(s1_c18_fa_sum),
        .carry(s1_c18_fa_carry)
    );


    // Stage 1 Output Wiring


    wire s1_c0;
    assign s1_c0 = {
        pp[0]
    };

    wire [1:0] s1_c1;
    assign s1_c1 = {
        pp[1],
        pp[16]
    };

    wire [2:0] s1_c2;
    assign s1_c2 = {
        pp[2],
        pp[17],
        pp[32]
    };

    wire [3:0] s1_c3;
    assign s1_c3 = {
        pp[3],
        pp[18],
        pp[33],
        pp[48]
    };

    wire [4:0] s1_c4;
    assign s1_c4 = {
        pp[4],
        pp[19],
        pp[34],
        pp[49],
        pp[64]
    };

    wire [5:0] s1_c5;
    assign s1_c5 = {
        pp[5],
        pp[20],
        pp[35],
        pp[50],
        pp[65],
        pp[80]
    };

    wire [6:0] s1_c6;
    assign s1_c6 = {
        pp[6],
        pp[21],
        pp[36],
        pp[51],
        pp[66],
        pp[81],
        pp[96]
    };

    wire [7:0] s1_c7;
    assign s1_c7 = {
        pp[7],
        pp[22],
        pp[37],
        pp[52],
        pp[67],
        pp[82],
        pp[97],
        pp[112]
    };

    wire [8:0] s1_c8;
    assign s1_c8 = {
        pp[8],
        pp[23],
        pp[38],
        pp[53],
        pp[68],
        pp[83],
        pp[98],
        pp[113],
        pp[128]
    };

    wire [9:0] s1_c9;
    assign s1_c9 = {
        pp[9],
        pp[24],
        pp[39],
        pp[54],
        pp[69],
        pp[84],
        pp[99],
        pp[114],
        pp[129],
        pp[144]
    };

    wire [10:0] s1_c10;
    assign s1_c10 = {
        pp[10],
        pp[25],
        pp[40],
        pp[55],
        pp[70],
        pp[85],
        pp[100],
        pp[115],
        pp[130],
        pp[145],
        pp[160]
    };

    wire [11:0] s1_c11;
    assign s1_c11 = {
        pp[11],
        pp[26],
        pp[41],
        pp[56],
        pp[71],
        pp[86],
        pp[101],
        pp[116],
        pp[131],
        pp[146],
        pp[161],
        pp[176]
    };

    wire [12:0] s1_c12;
    assign s1_c12 = {
        pp[12],
        pp[27],
        pp[42],
        pp[57],
        pp[72],
        pp[87],
        pp[102],
        pp[117],
        pp[132],
        pp[147],
        pp[162],
        pp[177],
        pp[192]

    };

    wire [12:0] s1_c13;
    assign s1_c13 = {
        pp[28],
        pp[43],
        pp[58],
        pp[73],
        pp[88],
        pp[103],
        pp[118],
        pp[133],
        pp[148],
        pp[178],
        pp[193],
        pp[208],
        s1_c13_sum
    };


    wire [12:0] s1_c14;
    assign s1_c14 = {
        pp[89],
        pp[104],
        pp[119],
        pp[134],
        pp[149],
        pp[164],
        pp[179],
        pp[194],
        pp[209],
        pp[224],
        s1_c14_fa_sum,
        s1_c14_ha_sum,
        s1_c13_carry
    };

    wire [12:0] s1_c15;
    assign s1_c15 = {
        pp[120],
        pp[135],
        pp[150],
        pp[165],
        pp[180],
        pp[195],
        pp[210],
        pp[225],
        pp[240],
        s1_c15_comp_sum,
        s1_c14_fa_carry,
        s1_c15_ha_sum,
        s1_c14_ha_carry
    };


    wire [12:0] s1_c16;
    assign s1_c16 = {
        pp[136],
        pp[151],
        pp[166],
        pp[181],
        pp[196],
        pp[211],
        pp[226],
        pp[241],
        s1_c16_comp_sum,
        s1_c16_ha_sum,
        s1_c15_comp_carry,
        s1_c15_comp_cout,
        s1_c15_ha_carry
    };

    wire [12:0] s1_c17;
    assign s1_c17 = {
        pp[122],
        pp[137],
        pp[152],
        pp[167],
        pp[182],
        pp[197],
        pp[212],
        pp[227],
        pp[242],
        s1_c17_comp_sum,
        s1_c16_comp_carry,
        s1_c16_comp_cout,
        s1_c16_ha_carry
    };

    wire [12:0] s1_c18;
    assign s1_c18 = {
        pp[108],
        pp[123],
        pp[138],
        pp[153],
        pp[168],
        pp[183],
        pp[198],
        pp[213],
        pp[228],
        pp[243],
        s1_c18_fa_sum,
        s1_c17_comp_carry,
        s1_c17_comp_cout
    };

    wire [12:0] s1_c19;
    assign s1_c19 = {
        pp[79],
        pp[94],
        pp[109],
        pp[124],
        pp[139],
        pp[154],
        pp[169],
        pp[184],
        pp[199],
        pp[214],
        pp[229],
        pp[244],
        s1_c18_fa_carry
    };

    wire [10:0] s1_c20;
    assign s1_c20 = {
        pp[95],
        pp[110],
        pp[125],
        pp[140],
        pp[155],
        pp[170],
        pp[185],
        pp[200],
        pp[215],
        pp[230],
        pp[245]
    };

    wire [9:0] s1_c21;
    assign s1_c21 = {
        pp[111],
        pp[126],
        pp[141],
        pp[156],
        pp[171],
        pp[186],
        pp[201],
        pp[216],
        pp[231],
        pp[246]
    };

    wire [8:0] s1_c22;
    assign s1_c22 = {
        pp[127],
        pp[142],
        pp[157],
        pp[172],
        pp[187],
        pp[202],
        pp[217],
        pp[232],
        pp[247]
    };

    wire [7:0] s1_c23;
    assign s1_c23 = {
        pp[143],
        pp[158],
        pp[173],
        pp[188],
        pp[203],
        pp[218],
        pp[233],
        pp[248]
    };

    wire [6:0] s1_c24;
    assign s1_c24 = {
        pp[159],
        pp[174],
        pp[189],
        pp[204],
        pp[219],
        pp[234],
        pp[249]
    };

    wire [5:0] s1_c25;
    assign s1_c25 = {
        pp[175],
        pp[190],
        pp[205],
        pp[220],
        pp[235],
        pp[250]
    };

    wire [4:0] s1_c26;
    assign s1_c26 = {
        pp[191],
        pp[206],
        pp[221],
        pp[236],
        pp[251]
    };

    wire [3:0] s1_c27;
    assign s1_c27 = {
        pp[207],
        pp[222],
        pp[237],
        pp[252]
    };

    wire [2:0] s1_c28;
    assign s1_c28 = {
        pp[223],
        pp[238],
        pp[253]
    };
    wire [1:0] s1_c29;
    assign s1_c29 = {
        pp[239],
        pp[254]
    };

    wire   s1_c30;
    assign s1_c30 = pp[255];

    /*----------------- END OF STAGE 1 ------------------*/


    /*----------------  STAGE 2 -------------------------*/

    // Stage 2 - Column 9

    wire s2_c9_ha_sum;
    wire s2_c9_ha_carry;

    half_adder ha_s2_c9 (
        .a(s1_c9[0]),
        .b(s1_c9[1]),
        .sum(s2_c9_ha_sum),
        .carry(s2_c9_ha_carry)
    );


    // Stage 2 - Column 10

    wire s2_c10_ha_sum;
    wire s2_c10_ha_carry;

    half_adder ha_s2_c10 (
        .a(s1_c10[0]),
        .b(s1_c10[1]),
        .sum(s2_c10_ha_sum),
        .carry(s2_c10_ha_carry)
    );

    wire s2_c10_fa_sum;
    wire s2_c10_fa_carry;

    compressor_3_2 fa_s2_c10 (
        .a(s1_c10[2]),
        .b(s1_c10[3]),
        .cin(s1_c10[4]),
        .sum(s2_c10_fa_sum),
        .carry(s2_c10_fa_carry)
    );

    // Stage 2 - Column 11

    wire s2_c11_comp_sum;
    wire s2_c11_comp_carry;
    wire s2_c11_comp_cout;

    compressor_4_2_optimized comp_s2_c11 (
    .x1(s1_c11[0]),
    .x2(s1_c11[1]),
    .x3(s1_c11[2]),
    .x4(s1_c11[3]),
    .cin(s1_c11[4]),
    .sum(s2_c11_comp_sum),
    .carry(s2_c11_comp_carry),
    .cout(s2_c11_comp_cout)
    );

    wire s2_c11_ha_sum;
    wire s2_c11_ha_carry;
    half_adder ha_s2_c11 (
        .a(s1_c11[5]),
        .b(s1_c11[6]),
        .sum(s2_c11_ha_sum),
        .carry(s2_c11_ha_carry)
    );



    // Stage 2 - Column 12
    wire s2_c12_comp_sum;
    wire s2_c12_comp_carry;
    wire s2_c12_comp_cout;

    compressor_4_2_optimized comp_s2_c12 (
        .x1(s1_c12[0]),
        .x2(s1_c12[1]),
        .x3(s1_c12[2]),
        .x4(s1_c12[3]),
        .cin(s1_c12[4]),
        .sum(s2_c12_comp_sum),
        .carry(s2_c12_comp_carry),
        .cout(s2_c12_comp_cout)
    );

    wire s2_c12_fa_sum;
    wire s2_c12_fa_carry;

    compressor_3_2 fa_s2_c12 (
        .a(s1_c12[5]),
        .b(s1_c12[6]),
        .cin(s1_c12[7]),
        .sum(s2_c12_fa_sum),
        .carry(s2_c12_fa_carry)
    );

    wire s2_c12_ha_sum;
    wire s2_c12_ha_carry;

    half_adder ha_s2_c12 (
        .a(s1_c12[8]),
        .b(s1_c12[9]),
        .sum(s2_c12_ha_sum),
        .carry(s2_c12_ha_carry)
    );

    // Stage 2 - Column 13
    wire s2_c13_comp0_sum;
    wire s2_c13_comp0_carry;
    wire s2_c13_comp0_cout;
    wire s2_c13_comp1_sum;
    wire s2_c13_comp1_carry;
    wire s2_c13_comp1_cout;

    compressor_4_2_optimized comp0_s2_c13 (
        .x1(s1_c13[0]),
        .x2(s1_c13[1]),
        .x3(s1_c13[2]),
        .x4(s1_c13[3]),
        .cin(s1_c13[4]),
        .sum(s2_c13_comp0_sum),
        .carry(s2_c13_comp0_carry),
        .cout(s2_c13_comp0_cout)
    );

    compressor_4_2_optimized comp1_s2_c13 (
        .x1(s1_c13[5]),
        .x2(s1_c13[6]),
        .x3(s1_c13[7]),
        .x4(s1_c13[8]),
        .cin(s1_c13[9]),
        .sum(s2_c13_comp1_sum),
        .carry(s2_c13_comp1_carry),
        .cout(s2_c13_comp1_cout)
    );

    // Stage 2 - Column 14
    wire s2_c14_comp0_sum;
    wire s2_c14_comp0_carry;
    wire s2_c14_comp0_cout;
    wire s2_c14_comp1_sum;
    wire s2_c14_comp1_carry;
    wire s2_c14_comp1_cout;

    compressor_4_2_optimized comp0_s2_c14 (
        .x1(s1_c14[0]),
        .x2(s1_c14[1]),
        .x3(s1_c14[2]),
        .x4(s1_c14[3]),
        .cin(s1_c14[4]),
        .sum(s2_c14_comp0_sum),
        .carry(s2_c14_comp0_carry),
        .cout(s2_c14_comp0_cout)
    );

    compressor_4_2_optimized comp1_s2_c14 (
        .x1(s1_c14[5]),
        .x2(s1_c14[6]),
        .x3(s1_c14[7]),
        .x4(s1_c14[8]),
        .cin(s1_c14[9]),
        .sum(s2_c14_comp1_sum),
        .carry(s2_c14_comp1_carry),
        .cout(s2_c14_comp1_cout)
    );

    // Stage 2 - Column 15
    wire s2_c15_comp0_sum;
    wire s2_c15_comp0_carry;
    wire s2_c15_comp0_cout;
    wire s2_c15_comp1_sum;
    wire s2_c15_comp1_carry;
    wire s2_c15_comp1_cout;

    compressor_4_2_optimized comp0_s2_c15 (
        .x1(s1_c15[0]),
        .x2(s1_c15[1]),
        .x3(s1_c15[2]),
        .x4(s1_c15[3]),
        .cin(s1_c15[4]),
        .sum(s2_c15_comp0_sum),
        .carry(s2_c15_comp0_carry),
        .cout(s2_c15_comp0_cout)
    );

    compressor_4_2_optimized comp1_s2_c15 (
        .x1(s1_c15[5]),
        .x2(s1_c15[6]),
        .x3(s1_c15[7]),
        .x4(s1_c15[8]),
        .cin(s1_c15[9]),
        .sum(s2_c15_comp1_sum),
        .carry(s2_c15_comp1_carry),
        .cout(s2_c15_comp1_cout)
    );

    // Stage 2 - Column 16
    wire s2_c16_comp0_sum;
    wire s2_c16_comp0_carry;
    wire s2_c16_comp0_cout;
    wire s2_c16_comp1_sum;
    wire s2_c16_comp1_carry;
    wire s2_c16_comp1_cout;

    compressor_4_2_optimized comp0_s2_c16 (
        .x1(s1_c16[0]),
        .x2(s1_c16[1]),
        .x3(s1_c16[2]),
        .x4(s1_c16[3]),
        .cin(s1_c16[4]),
        .sum(s2_c16_comp0_sum),
        .carry(s2_c16_comp0_carry),
        .cout(s2_c16_comp0_cout)
    );

    compressor_4_2_optimized comp1_s2_c16 (
        .x1(s1_c16[5]),
        .x2(s1_c16[6]),
        .x3(s1_c16[7]),
        .x4(s1_c16[8]),
        .cin(s1_c16[9]),
        .sum(s2_c16_comp1_sum),
        .carry(s2_c16_comp1_carry),
        .cout(s2_c16_comp1_cout)
    );

    // Stage 2 - Column 17
    wire s2_c17_comp0_sum;
    wire s2_c17_comp0_carry;
    wire s2_c17_comp0_cout;
    wire s2_c17_comp1_sum;
    wire s2_c17_comp1_carry;
    wire s2_c17_comp1_cout;

    compressor_4_2_optimized comp0_s2_c17 (
        .x1(s1_c17[0]),
        .x2(s1_c17[1]),
        .x3(s1_c17[2]),
        .x4(s1_c17[3]),
        .cin(s1_c17[4]),
        .sum(s2_c17_comp0_sum),
        .carry(s2_c17_comp0_carry),
        .cout(s2_c17_comp0_cout)
    );

    compressor_4_2_optimized comp1_s2_c17 (
        .x1(s1_c17[5]),
        .x2(s1_c17[6]),
        .x3(s1_c17[7]),
        .x4(s1_c17[8]),
        .cin(s1_c17[9]),
        .sum(s2_c17_comp1_sum),
        .carry(s2_c17_comp1_carry),
        .cout(s2_c17_comp1_cout)
    );

    // Stage 2 - Column 18
    wire s2_c18_comp0_sum;
    wire s2_c18_comp0_carry;
    wire s2_c18_comp0_cout;
    wire s2_c18_comp1_sum;
    wire s2_c18_comp1_carry;
    wire s2_c18_comp1_cout;

    compressor_4_2_optimized comp0_s2_c18 (
        .x1(s1_c18[0]),
        .x2(s1_c18[1]),
        .x3(s1_c18[2]),
        .x4(s1_c18[3]),
        .cin(s1_c18[4]),
        .sum(s2_c18_comp0_sum),
        .carry(s2_c18_comp0_carry),
        .cout(s2_c18_comp0_cout)
    );

    compressor_4_2_optimized comp1_s2_c18 (
        .x1(s1_c18[5]),
        .x2(s1_c18[6]),
        .x3(s1_c18[7]),
        .x4(s1_c18[8]),
        .cin(s1_c18[9]),
        .sum(s2_c18_comp1_sum),
        .carry(s2_c18_comp1_carry),
        .cout(s2_c18_comp1_cout)
    );

    // Stage 2 - Column 19
    wire s2_c19_comp0_sum;
    wire s2_c19_comp0_carry;
    wire s2_c19_comp0_cout;
    wire s2_c19_comp1_sum;
    wire s2_c19_comp1_carry;
    wire s2_c19_comp1_cout;

    compressor_4_2_optimized comp0_s2_c19 (
        .x1(s1_c19[0]),
        .x2(s1_c19[1]),
        .x3(s1_c19[2]),
        .x4(s1_c19[3]),
        .cin(s1_c19[4]),
        .sum(s2_c19_comp0_sum),
        .carry(s2_c19_comp0_carry),
        .cout(s2_c19_comp0_cout)
    );

    compressor_4_2_optimized comp1_s2_c19 (
        .x1(s1_c19[5]),
        .x2(s1_c19[6]),
        .x3(s1_c19[7]),
        .x4(s1_c19[8]),
        .cin(s1_c19[9]),
        .sum(s2_c19_comp1_sum),
        .carry(s2_c19_comp1_carry),
        .cout(s2_c19_comp1_cout)
    );

    // Stage 2 - Column 20
    wire s2_c20_comp_sum;
    wire s2_c20_comp_carry;
    wire s2_c20_comp_cout;

    compressor_4_2_optimized comp_s2_c20 (
        .x1(s1_c20[0]),
        .x2(s1_c20[1]),
        .x3(s1_c20[2]),
        .x4(s1_c20[3]),
        .cin(s1_c20[4]),
        .sum(s2_c20_comp_sum),
        .carry(s2_c20_comp_carry),
        .cout(s2_c20_comp_cout)
    );

    wire s2_c20_fa_sum;
    wire s2_c20_fa_carry;

    compressor_3_2 fa_s2_c20 (
        .a(s1_c20[5]),
        .b(s1_c20[6]),
        .cin(s1_c20[7]),
        .sum(s2_c20_fa_sum),
        .carry(s2_c20_fa_carry)
    );

    // Stage 2 - Column 21
    wire s2_c21_comp_sum;
    wire s2_c21_comp_carry;
    wire s2_c21_comp_cout;

    compressor_4_2_optimized comp_s2_c21 (
        .x1(s1_c21[0]),
        .x2(s1_c21[1]),
        .x3(s1_c21[2]),
        .x4(s1_c21[3]),
        .cin(s1_c21[4]),
        .sum(s2_c21_comp_sum),
        .carry(s2_c21_comp_carry),
        .cout(s2_c21_comp_cout)
    );

    // Stage 2 - Column 22
    wire s2_c22_fa_sum;
    wire s2_c22_fa_carry;

    compressor_3_2 fa_s2_c22 (
        .a(s1_c22[0]),
        .b(s1_c22[1]),
        .cin(s1_c22[2]),
        .sum(s2_c22_fa_sum),
        .carry(s2_c22_fa_carry)
    );

    // STAGE 2 OUTPUT WIRING

    wire        s2_c0;
    wire [1:0]  s2_c1;
    wire [2:0]  s2_c2;
    wire [3:0]  s2_c3;
    wire [4:0]  s2_c4;
    wire [5:0]  s2_c5;
    wire [6:0]  s2_c6;
    wire [7:0]  s2_c7;
    wire [8:0]  s2_c8;

    assign s2_c0 = s1_c0;
    assign s2_c1 = s1_c1;
    assign s2_c2 = s1_c2;
    assign s2_c3 = s1_c3;
    assign s2_c4 = s1_c4;
    assign s2_c5 = s1_c5;
    assign s2_c6 = s1_c6;
    assign s2_c7 = s1_c7;
    assign s2_c8 = s1_c8;

    wire [8:0] s2_c9;
    assign s2_c9 = {
        s1_c9[9:2],
        s2_c9_ha_sum
    };

    wire [8:0] s2_c10;
    assign s2_c10 = {
        s1_c10[10:5],
        s2_c10_fa_sum,
        s2_c10_ha_sum,
        s2_c9_ha_carry
    };

    wire [8:0] s2_c11;
    assign s2_c11 = {
        s1_c11[11:7],
        s2_c11_comp_sum,
        s2_c11_ha_sum,
        s2_c10_fa_carry,
        s2_c10_ha_carry
    };

    wire [8:0] s2_c12;
    assign s2_c12 = {
        s1_c12[12:10],
        s2_c12_comp_sum,
        s2_c12_fa_sum,
        s2_c12_ha_sum,
        s2_c11_comp_carry,
        s2_c11_comp_cout,
        s2_c11_ha_carry
    };

    wire [8:0] s2_c13;
    assign s2_c13 = {
        s1_c13[12:10],
        s2_c13_comp0_sum,
        s2_c13_comp1_sum,
        s2_c12_comp_carry,
        s2_c12_comp_cout,
        s2_c12_fa_carry,
        s2_c12_ha_carry
    };

    wire [8:0] s2_c14;
    assign s2_c14 = {
        s1_c14[12:10],
        s2_c14_comp0_sum,
        s2_c14_comp1_sum,
        s2_c13_comp0_carry,
        s2_c13_comp0_cout,
        s2_c13_comp1_carry,
        s2_c13_comp1_cout
    };

    wire [8:0] s2_c15;
    assign s2_c15 = {
        s1_c15[12:10],
        s2_c15_comp0_sum,
        s2_c15_comp1_sum,
        s2_c14_comp0_carry,
        s2_c14_comp0_cout,
        s2_c14_comp1_carry,
        s2_c14_comp1_cout
    };

    wire [8:0] s2_c16;
    assign s2_c16 = {
        s1_c16[12:10],
        s2_c16_comp0_sum,
        s2_c16_comp1_sum,
        s2_c15_comp0_carry,
        s2_c15_comp0_cout,
        s2_c15_comp1_carry,
        s2_c15_comp1_cout
    };

    wire [8:0] s2_c17;
    assign s2_c17 = {
        s1_c17[12:10],
        s2_c17_comp0_sum,
        s2_c17_comp1_sum,
        s2_c16_comp0_carry,
        s2_c16_comp0_cout,
        s2_c16_comp1_carry,
        s2_c16_comp1_cout
    };

    wire [8:0] s2_c18;
    assign s2_c18 = {
        s1_c18[12:10],
        s2_c18_comp0_sum,
        s2_c18_comp1_sum,
        s2_c17_comp0_carry,
        s2_c17_comp0_cout,
        s2_c17_comp1_carry,
        s2_c17_comp1_cout
    };

    wire [8:0] s2_c19;
    assign s2_c19 = {
        s1_c19[12:10],
        s2_c19_comp0_sum,
        s2_c19_comp1_sum,
        s2_c18_comp0_carry,
        s2_c18_comp0_cout,
        s2_c18_comp1_carry,
        s2_c18_comp1_cout
    };

    wire [8:0] s2_c20;
    assign s2_c20 = {
        s1_c20[10:8],
        s2_c20_comp_sum,
        s2_c20_fa_sum,
        s2_c19_comp0_carry,
        s2_c19_comp0_cout,
        s2_c19_comp1_carry,
        s2_c19_comp1_cout
    };

    wire [8:0] s2_c21;
    assign s2_c21 = {
        s1_c21[9:5],
        s2_c21_comp_sum,
        s2_c20_comp_carry,
        s2_c20_comp_cout,
        s2_c20_fa_carry
    };

    wire [8:0] s2_c22;
    assign s2_c22 = {
        s1_c22[8:3],
        s2_c22_fa_sum,
        s2_c21_comp_carry,
        s2_c21_comp_cout
    };

    wire [8:0] s2_c23;
    assign s2_c23 = {
        s1_c23[7:0],
        s2_c22_fa_carry
    };


    wire [6:0] s2_c24;
    wire [5:0] s2_c25;
    wire [4:0] s2_c26;
    wire [3:0] s2_c27;
    wire [2:0] s2_c28;
    wire [1:0] s2_c29;
    wire       s2_c30;

    assign s2_c24 = s1_c24;
    assign s2_c25 = s1_c25;
    assign s2_c26 = s1_c26;
    assign s2_c27 = s1_c27;
    assign s2_c28 = s1_c28;
    assign s2_c29 = s1_c29;
    assign s2_c30 = s1_c30;

    /*---------------- END OF STAGE 2 ----------------*/


    /*----------------  STAGE 3 -------------------------*/

    // Stage 3 - Column 6
    wire s3_c6_ha_sum;
    wire s3_c6_ha_carry;

    half_adder ha_s3_c6 (
        .a(s2_c6[0]),
        .b(s2_c6[1]),
        .sum(s3_c6_ha_sum),
        .carry(s3_c6_ha_carry)
    );

    // Stage 3 - Column 7
    wire s3_c7_fa_sum;
    wire s3_c7_fa_carry;

    compressor_3_2 fa_s3_c7 (
        .a(s2_c7[0]),
        .b(s2_c7[1]),
        .cin(s2_c7[2]),
        .sum(s3_c7_fa_sum),
        .carry(s3_c7_fa_carry)
    );

    wire s3_c7_ha_sum;
    wire s3_c7_ha_carry;

    half_adder ha_s3_c7 (
        .a(s2_c7[3]),
        .b(s2_c7[4]),
        .sum(s3_c7_ha_sum),
        .carry(s3_c7_ha_carry)
    );

    // Stage 3 - Column 8
    wire s3_c8_comp_sum;
    wire s3_c8_comp_carry;
    wire s3_c8_comp_cout;

    compressor_4_2_optimized comp_s3_c8 (
        .x1(s2_c8[0]),
        .x2(s2_c8[1]),
        .x3(s2_c8[2]),
        .x4(s2_c8[3]),
        .cin(s2_c8[4]),
        .sum(s3_c8_comp_sum),
        .carry(s3_c8_comp_carry),
        .cout(s3_c8_comp_cout)
    );

    wire s3_c8_ha_sum;
    wire s3_c8_ha_carry;

    half_adder ha_s3_c8 (
        .a(s2_c8[5]),
        .b(s2_c8[6]),
        .sum(s3_c8_ha_sum),
        .carry(s3_c8_ha_carry)
    );

    // Stage 3 - Column 9
    wire s3_c9_comp_sum;
    wire s3_c9_comp_carry;
    wire s3_c9_comp_cout;

    compressor_4_2_optimized comp_s3_c9 (
        .x1(s2_c9[0]),
        .x2(s2_c9[1]),
        .x3(s2_c9[2]),
        .x4(s2_c9[3]),
        .cin(s2_c9[4]),
        .sum(s3_c9_comp_sum),
        .carry(s3_c9_comp_carry),
        .cout(s3_c9_comp_cout)
    );

    wire s3_c9_fa_sum;
    wire s3_c9_fa_carry;

    compressor_3_2 fa_s3_c9 (
        .a(s2_c9[5]),
        .b(s2_c9[6]),
        .cin(s2_c9[7]),
        .sum(s3_c9_fa_sum),
        .carry(s3_c9_fa_carry)
    );

    // Stage 3 - Column 10
    wire s3_c10_comp_sum;
    wire s3_c10_comp_carry;
    wire s3_c10_comp_cout;

    compressor_4_2_optimized comp_s3_c10 (
        .x1(s2_c10[0]),
        .x2(s2_c10[1]),
        .x3(s2_c10[2]),
        .x4(s2_c10[3]),
        .cin(s2_c10[4]),
        .sum(s3_c10_comp_sum),
        .carry(s3_c10_comp_carry),
        .cout(s3_c10_comp_cout)
    );

    wire s3_c10_fa_sum;
    wire s3_c10_fa_carry;

    compressor_3_2 fa_s3_c10 (
        .a(s2_c10[5]),
        .b(s2_c10[6]),
        .cin(s2_c10[7]),
        .sum(s3_c10_fa_sum),
        .carry(s3_c10_fa_carry)
    );

    // Stage 3 - Column 11
    wire s3_c11_comp_sum;
    wire s3_c11_comp_carry;
    wire s3_c11_comp_cout;

    compressor_4_2_optimized comp_s3_c11 (
        .x1(s2_c11[0]),
        .x2(s2_c11[1]),
        .x3(s2_c11[2]),
        .x4(s2_c11[3]),
        .cin(s2_c11[4]),
        .sum(s3_c11_comp_sum),
        .carry(s3_c11_comp_carry),
        .cout(s3_c11_comp_cout)
    );

    wire s3_c11_fa_sum;
    wire s3_c11_fa_carry;

    compressor_3_2 fa_s3_c11 (
        .a(s2_c11[5]),
        .b(s2_c11[6]),
        .cin(s2_c11[7]),
        .sum(s3_c11_fa_sum),
        .carry(s3_c11_fa_carry)
    );

    // Stage 3 - Column 12
    wire s3_c12_comp_sum;
    wire s3_c12_comp_carry;
    wire s3_c12_comp_cout;

    compressor_4_2_optimized comp_s3_c12 (
        .x1(s2_c12[0]),
        .x2(s2_c12[1]),
        .x3(s2_c12[2]),
        .x4(s2_c12[3]),
        .cin(s2_c12[4]),
        .sum(s3_c12_comp_sum),
        .carry(s3_c12_comp_carry),
        .cout(s3_c12_comp_cout)
    );

    wire s3_c12_fa_sum;
    wire s3_c12_fa_carry;

    compressor_3_2 fa_s3_c12 (
        .a(s2_c12[5]),
        .b(s2_c12[6]),
        .cin(s2_c12[7]),
        .sum(s3_c12_fa_sum),
        .carry(s3_c12_fa_carry)
    );

    // Stage 3 - Column 13
    wire s3_c13_comp_sum;
    wire s3_c13_comp_carry;
    wire s3_c13_comp_cout;

    compressor_4_2_optimized comp_s3_c13 (
        .x1(s2_c13[0]),
        .x2(s2_c13[1]),
        .x3(s2_c13[2]),
        .x4(s2_c13[3]),
        .cin(s2_c13[4]),
        .sum(s3_c13_comp_sum),
        .carry(s3_c13_comp_carry),
        .cout(s3_c13_comp_cout)
    );

    wire s3_c13_fa_sum;
    wire s3_c13_fa_carry;

    compressor_3_2 fa_s3_c13 (
        .a(s2_c13[5]),
        .b(s2_c13[6]),
        .cin(s2_c13[7]),
        .sum(s3_c13_fa_sum),
        .carry(s3_c13_fa_carry)
    );

    // Stage 3 - Column 14
    wire s3_c14_comp_sum;
    wire s3_c14_comp_carry;
    wire s3_c14_comp_cout;

    compressor_4_2_optimized comp_s3_c14 (
        .x1(s2_c14[0]),
        .x2(s2_c14[1]),
        .x3(s2_c14[2]),
        .x4(s2_c14[3]),
        .cin(s2_c14[4]),
        .sum(s3_c14_comp_sum),
        .carry(s3_c14_comp_carry),
        .cout(s3_c14_comp_cout)
    );

    wire s3_c14_fa_sum;
    wire s3_c14_fa_carry;

    compressor_3_2 fa_s3_c14 (
        .a(s2_c14[5]),
        .b(s2_c14[6]),
        .cin(s2_c14[7]),
        .sum(s3_c14_fa_sum),
        .carry(s3_c14_fa_carry)
    );

    // Stage 3 - Column 15
    wire s3_c15_comp_sum;
    wire s3_c15_comp_carry;
    wire s3_c15_comp_cout;

    compressor_4_2_optimized comp_s3_c15 (
        .x1(s2_c15[0]),
        .x2(s2_c15[1]),
        .x3(s2_c15[2]),
        .x4(s2_c15[3]),
        .cin(s2_c15[4]),
        .sum(s3_c15_comp_sum),
        .carry(s3_c15_comp_carry),
        .cout(s3_c15_comp_cout)
    );

    wire s3_c15_fa_sum;
    wire s3_c15_fa_carry;

    compressor_3_2 fa_s3_c15 (
        .a(s2_c15[5]),
        .b(s2_c15[6]),
        .cin(s2_c15[7]),
        .sum(s3_c15_fa_sum),
        .carry(s3_c15_fa_carry)
    );

    // Stage 3 - Column 16
    wire s3_c16_comp_sum;
    wire s3_c16_comp_carry;
    wire s3_c16_comp_cout;

    compressor_4_2_optimized comp_s3_c16 (
        .x1(s2_c16[0]),
        .x2(s2_c16[1]),
        .x3(s2_c16[2]),
        .x4(s2_c16[3]),
        .cin(s2_c16[4]),
        .sum(s3_c16_comp_sum),
        .carry(s3_c16_comp_carry),
        .cout(s3_c16_comp_cout)
    );

    wire s3_c16_fa_sum;
    wire s3_c16_fa_carry;

    compressor_3_2 fa_s3_c16 (
        .a(s2_c16[5]),
        .b(s2_c16[6]),
        .cin(s2_c16[7]),
        .sum(s3_c16_fa_sum),
        .carry(s3_c16_fa_carry)
    );

    // Stage 3 - Column 17
    wire s3_c17_comp_sum;
    wire s3_c17_comp_carry;
    wire s3_c17_comp_cout;

    compressor_4_2_optimized comp_s3_c17 (
        .x1(s2_c17[0]),
        .x2(s2_c17[1]),
        .x3(s2_c17[2]),
        .x4(s2_c17[3]),
        .cin(s2_c17[4]),
        .sum(s3_c17_comp_sum),
        .carry(s3_c17_comp_carry),
        .cout(s3_c17_comp_cout)
    );

    wire s3_c17_fa_sum;
    wire s3_c17_fa_carry;

    compressor_3_2 fa_s3_c17 (
        .a(s2_c17[5]),
        .b(s2_c17[6]),
        .cin(s2_c17[7]),
        .sum(s3_c17_fa_sum),
        .carry(s3_c17_fa_carry)
    );

    // Stage 3 - Column 18
    wire s3_c18_comp_sum;
    wire s3_c18_comp_carry;
    wire s3_c18_comp_cout;

    compressor_4_2_optimized comp_s3_c18 (
        .x1(s2_c18[0]),
        .x2(s2_c18[1]),
        .x3(s2_c18[2]),
        .x4(s2_c18[3]),
        .cin(s2_c18[4]),
        .sum(s3_c18_comp_sum),
        .carry(s3_c18_comp_carry),
        .cout(s3_c18_comp_cout)
    );

    wire s3_c18_fa_sum;
    wire s3_c18_fa_carry;

    compressor_3_2 fa_s3_c18 (
        .a(s2_c18[5]),
        .b(s2_c18[6]),
        .cin(s2_c18[7]),
        .sum(s3_c18_fa_sum),
        .carry(s3_c18_fa_carry)
    );

    // Stage 3 - Column 19
    wire s3_c19_comp_sum;
    wire s3_c19_comp_carry;
    wire s3_c19_comp_cout;

    compressor_4_2_optimized comp_s3_c19 (
        .x1(s2_c19[0]),
        .x2(s2_c19[1]),
        .x3(s2_c19[2]),
        .x4(s2_c19[3]),
        .cin(s2_c19[4]),
        .sum(s3_c19_comp_sum),
        .carry(s3_c19_comp_carry),
        .cout(s3_c19_comp_cout)
    );

    wire s3_c19_fa_sum;
    wire s3_c19_fa_carry;

    compressor_3_2 fa_s3_c19 (
        .a(s2_c19[5]),
        .b(s2_c19[6]),
        .cin(s2_c19[7]),
        .sum(s3_c19_fa_sum),
        .carry(s3_c19_fa_carry)
    );

    // Stage 3 - Column 20
    wire s3_c20_comp_sum;
    wire s3_c20_comp_carry;
    wire s3_c20_comp_cout;

    compressor_4_2_optimized comp_s3_c20 (
        .x1(s2_c20[0]),
        .x2(s2_c20[1]),
        .x3(s2_c20[2]),
        .x4(s2_c20[3]),
        .cin(s2_c20[4]),
        .sum(s3_c20_comp_sum),
        .carry(s3_c20_comp_carry),
        .cout(s3_c20_comp_cout)
    );

    wire s3_c20_fa_sum;
    wire s3_c20_fa_carry;

    compressor_3_2 fa_s3_c20 (
        .a(s2_c20[5]),
        .b(s2_c20[6]),
        .cin(s2_c20[7]),
        .sum(s3_c20_fa_sum),
        .carry(s3_c20_fa_carry)
    );

    // Stage 3 - Column 21
    wire s3_c21_comp_sum;
    wire s3_c21_comp_carry;
    wire s3_c21_comp_cout;

    compressor_4_2_optimized comp_s3_c21 (
        .x1(s2_c21[0]),
        .x2(s2_c21[1]),
        .x3(s2_c21[2]),
        .x4(s2_c21[3]),
        .cin(s2_c21[4]),
        .sum(s3_c21_comp_sum),
        .carry(s3_c21_comp_carry),
        .cout(s3_c21_comp_cout)
    );

    wire s3_c21_fa_sum;
    wire s3_c21_fa_carry;

    compressor_3_2 fa_s3_c21 (
        .a(s2_c21[5]),
        .b(s2_c21[6]),
        .cin(s2_c21[7]),
        .sum(s3_c21_fa_sum),
        .carry(s3_c21_fa_carry)
    );

    // Stage 3 - Column 22
    wire s3_c22_comp_sum;
    wire s3_c22_comp_carry;
    wire s3_c22_comp_cout;

    compressor_4_2_optimized comp_s3_c22 (
        .x1(s2_c22[0]),
        .x2(s2_c22[1]),
        .x3(s2_c22[2]),
        .x4(s2_c22[3]),
        .cin(s2_c22[4]),
        .sum(s3_c22_comp_sum),
        .carry(s3_c22_comp_carry),
        .cout(s3_c22_comp_cout)
    );

    wire s3_c22_fa_sum;
    wire s3_c22_fa_carry;

    compressor_3_2 fa_s3_c22 (
        .a(s2_c22[5]),
        .b(s2_c22[6]),
        .cin(s2_c22[7]),
        .sum(s3_c22_fa_sum),
        .carry(s3_c22_fa_carry)
    );

    // Stage 3 - Column 23
    wire s3_c23_comp_sum;
    wire s3_c23_comp_carry;
    wire s3_c23_comp_cout;

    compressor_4_2_optimized comp_s3_c23 (
        .x1(s2_c23[0]),
        .x2(s2_c23[1]),
        .x3(s2_c23[2]),
        .x4(s2_c23[3]),
        .cin(s2_c23[4]),
        .sum(s3_c23_comp_sum),
        .carry(s3_c23_comp_carry),
        .cout(s3_c23_comp_cout)
    );

    wire s3_c23_fa_sum;
    wire s3_c23_fa_carry;

    compressor_3_2 fa_s3_c23 (
        .a(s2_c23[5]),
        .b(s2_c23[6]),
        .cin(s2_c23[7]),
        .sum(s3_c23_fa_sum),
        .carry(s3_c23_fa_carry)
    );

    // Stage 3 - Column 24
    wire s3_c24_comp_sum;
    wire s3_c24_comp_carry;
    wire s3_c24_comp_cout;

    compressor_4_2_optimized comp_s3_c24 (
        .x1(s2_c24[0]),
        .x2(s2_c24[1]),
        .x3(s2_c24[2]),
        .x4(s2_c24[3]),
        .cin(s2_c24[4]),
        .sum(s3_c24_comp_sum),
        .carry(s3_c24_comp_carry),
        .cout(s3_c24_comp_cout)
    );

    // Stage 3 - Column 25
    wire s3_c25_fa_sum;
    wire s3_c25_fa_carry;

    compressor_3_2 fa_s3_c25 (
        .a(s2_c25[0]),
        .b(s2_c25[1]),
        .cin(s2_c25[2]),
        .sum(s3_c25_fa_sum),
        .carry(s3_c25_fa_carry)
    );

    // STAGE 3 OUTPUT WIRING

    wire       s3_c0;
    wire [1:0] s3_c1;
    wire [2:0] s3_c2;
    wire [3:0] s3_c3;
    wire [4:0] s3_c4;
    wire [5:0] s3_c5;

    assign s3_c0 = s2_c0;
    assign s3_c1 = s2_c1;
    assign s3_c2 = s2_c2;
    assign s3_c3 = s2_c3;
    assign s3_c4 = s2_c4;
    assign s3_c5 = s2_c5;

    wire [5:0] s3_c6;
    assign s3_c6 = {
        s2_c6[6:2],
        s3_c6_ha_sum
    };

    wire [5:0] s3_c7;
    assign s3_c7 = {
        s2_c7[7:5],
        s3_c7_fa_sum,
        s3_c7_ha_sum,
        s3_c6_ha_carry
    };

    wire [5:0] s3_c8;
    assign s3_c8 = {
        s2_c8[8:7],
        s3_c8_comp_sum,
        s3_c8_ha_sum,
        s3_c7_fa_carry,
        s3_c7_ha_carry
    };

    wire [5:0] s3_c9;
    assign s3_c9 = {
        s2_c9[8],
        s3_c9_comp_sum,
        s3_c9_fa_sum,
        s3_c8_comp_carry,
        s3_c8_comp_cout,
        s3_c8_ha_carry
    };

    wire [5:0] s3_c10;
    assign s3_c10 = {
        s2_c10[8],
        s3_c10_comp_sum,
        s3_c10_fa_sum,
        s3_c9_comp_carry,
        s3_c9_comp_cout,
        s3_c9_fa_carry
    };

    wire [5:0] s3_c11;
    assign s3_c11 = {
        s2_c11[8],
        s3_c11_comp_sum,
        s3_c11_fa_sum,
        s3_c10_comp_carry,
        s3_c10_comp_cout,
        s3_c10_fa_carry
    };

    wire [5:0] s3_c12;
    assign s3_c12 = {
        s2_c12[8],
        s3_c12_comp_sum,
        s3_c12_fa_sum,
        s3_c11_comp_carry,
        s3_c11_comp_cout,
        s3_c11_fa_carry
    };

    wire [5:0] s3_c13;
    assign s3_c13 = {
        s2_c13[8],
        s3_c13_comp_sum,
        s3_c13_fa_sum,
        s3_c12_comp_carry,
        s3_c12_comp_cout,
        s3_c12_fa_carry
    };

    wire [5:0] s3_c14;
    assign s3_c14 = {
        s2_c14[8],
        s3_c14_comp_sum,
        s3_c14_fa_sum,
        s3_c13_comp_carry,
        s3_c13_comp_cout,
        s3_c13_fa_carry
    };

    wire [5:0] s3_c15;
    assign s3_c15 = {
        s2_c15[8],
        s3_c15_comp_sum,
        s3_c15_fa_sum,
        s3_c14_comp_carry,
        s3_c14_comp_cout,
        s3_c14_fa_carry
    };

    wire [5:0] s3_c16;
    assign s3_c16 = {
        s2_c16[8],
        s3_c16_comp_sum,
        s3_c16_fa_sum,
        s3_c15_comp_carry,
        s3_c15_comp_cout,
        s3_c15_fa_carry
    };

    wire [5:0] s3_c17;
    assign s3_c17 = {
        s2_c17[8],
        s3_c17_comp_sum,
        s3_c17_fa_sum,
        s3_c16_comp_carry,
        s3_c16_comp_cout,
        s3_c16_fa_carry
    };

    wire [5:0] s3_c18;
    assign s3_c18 = {
        s2_c18[8],
        s3_c18_comp_sum,
        s3_c18_fa_sum,
        s3_c17_comp_carry,
        s3_c17_comp_cout,
        s3_c17_fa_carry
    };

    wire [5:0] s3_c19;
    assign s3_c19 = {
        s2_c19[8],
        s3_c19_comp_sum,
        s3_c19_fa_sum,
        s3_c18_comp_carry,
        s3_c18_comp_cout,
        s3_c18_fa_carry
    };

    // Column 20
    wire [5:0] s3_c20;
    assign s3_c20 = {
        s2_c20[8],
        s3_c20_comp_sum,
        s3_c20_fa_sum,
        s3_c19_comp_carry,
        s3_c19_comp_cout,
        s3_c19_fa_carry
    };

    wire [5:0] s3_c21;
    assign s3_c21 = {
        s2_c21[8],
        s3_c21_comp_sum,
        s3_c21_fa_sum,
        s3_c20_comp_carry,
        s3_c20_comp_cout,
        s3_c20_fa_carry
    };

    wire [5:0] s3_c22;
    assign s3_c22 = {
        s2_c22[8],
        s3_c22_comp_sum,
        s3_c22_fa_sum,
        s3_c21_comp_carry,
        s3_c21_comp_cout,
        s3_c21_fa_carry
    };

    wire [5:0] s3_c23;
    assign s3_c23 = {
        s2_c23[8],
        s3_c23_comp_sum,
        s3_c23_fa_sum,
        s3_c22_comp_carry,
        s3_c22_comp_cout,
        s3_c22_fa_carry
    };

    wire [5:0] s3_c24;
    assign s3_c24 = {
        s2_c24[6:5],
        s3_c24_comp_sum,
        s3_c23_comp_carry,
        s3_c23_comp_cout,
        s3_c23_fa_carry
    };

    wire [5:0] s3_c25;
    assign s3_c25 = {
        s2_c25[5:3],
        s3_c25_fa_sum,
        s3_c24_comp_carry,
        s3_c24_comp_cout
    };

    wire [5:0] s3_c26;
    assign s3_c26 = {
        s2_c26,
        s3_c25_fa_carry
    };

    wire [3:0] s3_c27;
    wire [2:0] s3_c28;
    wire [1:0] s3_c29;
    wire       s3_c30;

    assign s3_c27 = s2_c27;
    assign s3_c28 = s2_c28;
    assign s3_c29 = s2_c29;
    assign s3_c30 = s2_c30;

    /*---------------- END OF STAGE 3 ----------------*/


    /*----------------  STAGE 4 -------------------------*/

    // Stage 4 - Column 4
    wire s4_c4_ha_sum;
    wire s4_c4_ha_carry;

    half_adder ha_s4_c4 (
        .a(s3_c4[0]),
        .b(s3_c4[1]),
        .sum(s4_c4_ha_sum),
        .carry(s4_c4_ha_carry)
    );

    // Stage 4 - Column 5
    wire s4_c5_fa_sum;
    wire s4_c5_fa_carry;

    compressor_3_2 fa_s4_c5 (
        .a(s3_c5[0]),
        .b(s3_c5[1]),
        .cin(s3_c5[2]),
        .sum(s4_c5_fa_sum),
        .carry(s4_c5_fa_carry)
    );

    wire s4_c5_ha_sum;
    wire s4_c5_ha_carry;

    half_adder ha_s4_c5 (
        .a(s3_c5[3]),
        .b(s3_c5[4]),
        .sum(s4_c5_ha_sum),
        .carry(s4_c5_ha_carry)
    );

    // Stage 4 - Column 6
    wire s4_c6_comp_sum;
    wire s4_c6_comp_carry;
    wire s4_c6_comp_cout;

    compressor_4_2_optimized comp_s4_c6 (
        .x1(s3_c6[0]),
        .x2(s3_c6[1]),
        .x3(s3_c6[2]),
        .x4(s3_c6[3]),
        .cin(s3_c6[4]),
        .sum(s4_c6_comp_sum),
        .carry(s4_c6_comp_carry),
        .cout(s4_c6_comp_cout)
    );

    // Stage 4 - Column 7
    wire s4_c7_comp_sum;
    wire s4_c7_comp_carry;
    wire s4_c7_comp_cout;

    compressor_4_2_optimized comp_s4_c7 (
        .x1(s3_c7[0]),
        .x2(s3_c7[1]),
        .x3(s3_c7[2]),
        .x4(s3_c7[3]),
        .cin(s3_c7[4]),
        .sum(s4_c7_comp_sum),
        .carry(s4_c7_comp_carry),
        .cout(s4_c7_comp_cout)
    );

    // Stage 4 - Column 8
    wire s4_c8_comp_sum;
    wire s4_c8_comp_carry;
    wire s4_c8_comp_cout;

    compressor_4_2_optimized comp_s4_c8 (
        .x1(s3_c8[0]),
        .x2(s3_c8[1]),
        .x3(s3_c8[2]),
        .x4(s3_c8[3]),
        .cin(s3_c8[4]),
        .sum(s4_c8_comp_sum),
        .carry(s4_c8_comp_carry),
        .cout(s4_c8_comp_cout)
    );

    // Stage 4 - Column 9
    wire s4_c9_comp_sum;
    wire s4_c9_comp_carry;
    wire s4_c9_comp_cout;

    compressor_4_2_optimized comp_s4_c9 (
        .x1(s3_c9[0]),
        .x2(s3_c9[1]),
        .x3(s3_c9[2]),
        .x4(s3_c9[3]),
        .cin(s3_c9[4]),
        .sum(s4_c9_comp_sum),
        .carry(s4_c9_comp_carry),
        .cout(s4_c9_comp_cout)
    );

    // Stage 4 - Column 10
    wire s4_c10_comp_sum;
    wire s4_c10_comp_carry;
    wire s4_c10_comp_cout;

    compressor_4_2_optimized comp_s4_c10 (
        .x1(s3_c10[0]),
        .x2(s3_c10[1]),
        .x3(s3_c10[2]),
        .x4(s3_c10[3]),
        .cin(s3_c10[4]),
        .sum(s4_c10_comp_sum),
        .carry(s4_c10_comp_carry),
        .cout(s4_c10_comp_cout)
    );

    // Stage 4 - Column 11
    wire s4_c11_comp_sum;
    wire s4_c11_comp_carry;
    wire s4_c11_comp_cout;

    compressor_4_2_optimized comp_s4_c11 (
        .x1(s3_c11[0]),
        .x2(s3_c11[1]),
        .x3(s3_c11[2]),
        .x4(s3_c11[3]),
        .cin(s3_c11[4]),
        .sum(s4_c11_comp_sum),
        .carry(s4_c11_comp_carry),
        .cout(s4_c11_comp_cout)
    );

    // Stage 4 - Column 12
    wire s4_c12_comp_sum;
    wire s4_c12_comp_carry;
    wire s4_c12_comp_cout;

    compressor_4_2_optimized comp_s4_c12 (
        .x1(s3_c12[0]),
        .x2(s3_c12[1]),
        .x3(s3_c12[2]),
        .x4(s3_c12[3]),
        .cin(s3_c12[4]),
        .sum(s4_c12_comp_sum),
        .carry(s4_c12_comp_carry),
        .cout(s4_c12_comp_cout)
    );

    // Stage 4 - Column 13
    wire s4_c13_comp_sum;
    wire s4_c13_comp_carry;
    wire s4_c13_comp_cout;

    compressor_4_2_optimized comp_s4_c13 (
        .x1(s3_c13[0]),
        .x2(s3_c13[1]),
        .x3(s3_c13[2]),
        .x4(s3_c13[3]),
        .cin(s3_c13[4]),
        .sum(s4_c13_comp_sum),
        .carry(s4_c13_comp_carry),
        .cout(s4_c13_comp_cout)
    );

    // Stage 4 - Column 14
    wire s4_c14_comp_sum;
    wire s4_c14_comp_carry;
    wire s4_c14_comp_cout;

    compressor_4_2_optimized comp_s4_c14 (
        .x1(s3_c14[0]),
        .x2(s3_c14[1]),
        .x3(s3_c14[2]),
        .x4(s3_c14[3]),
        .cin(s3_c14[4]),
        .sum(s4_c14_comp_sum),
        .carry(s4_c14_comp_carry),
        .cout(s4_c14_comp_cout)
    );

    // Stage 4 - Column 15
    wire s4_c15_comp_sum;
    wire s4_c15_comp_carry;
    wire s4_c15_comp_cout;

    compressor_4_2_optimized comp_s4_c15 (
        .x1(s3_c15[0]),
        .x2(s3_c15[1]),
        .x3(s3_c15[2]),
        .x4(s3_c15[3]),
        .cin(s3_c15[4]),
        .sum(s4_c15_comp_sum),
        .carry(s4_c15_comp_carry),
        .cout(s4_c15_comp_cout)
    );

    // Stage 4 - Column 16
    wire s4_c16_comp_sum;
    wire s4_c16_comp_carry;
    wire s4_c16_comp_cout;

    compressor_4_2_optimized comp_s4_c16 (
        .x1(s3_c16[0]),
        .x2(s3_c16[1]),
        .x3(s3_c16[2]),
        .x4(s3_c16[3]),
        .cin(s3_c16[4]),
        .sum(s4_c16_comp_sum),
        .carry(s4_c16_comp_carry),
        .cout(s4_c16_comp_cout)
    );

    // Stage 4 - Column 17
    wire s4_c17_comp_sum;
    wire s4_c17_comp_carry;
    wire s4_c17_comp_cout;

    compressor_4_2_optimized comp_s4_c17 (
        .x1(s3_c17[0]),
        .x2(s3_c17[1]),
        .x3(s3_c17[2]),
        .x4(s3_c17[3]),
        .cin(s3_c17[4]),
        .sum(s4_c17_comp_sum),
        .carry(s4_c17_comp_carry),
        .cout(s4_c17_comp_cout)
    );

    // Stage 4 - Column 18
    wire s4_c18_comp_sum;
    wire s4_c18_comp_carry;
    wire s4_c18_comp_cout;

    compressor_4_2_optimized comp_s4_c18 (
        .x1(s3_c18[0]),
        .x2(s3_c18[1]),
        .x3(s3_c18[2]),
        .x4(s3_c18[3]),
        .cin(s3_c18[4]),
        .sum(s4_c18_comp_sum),
        .carry(s4_c18_comp_carry),
        .cout(s4_c18_comp_cout)
    );

    // Stage 4 - Column 19
    wire s4_c19_comp_sum;
    wire s4_c19_comp_carry;
    wire s4_c19_comp_cout;

    compressor_4_2_optimized comp_s4_c19 (
        .x1(s3_c19[0]),
        .x2(s3_c19[1]),
        .x3(s3_c19[2]),
        .x4(s3_c19[3]),
        .cin(s3_c19[4]),
        .sum(s4_c19_comp_sum),
        .carry(s4_c19_comp_carry),
        .cout(s4_c19_comp_cout)
    );

    // Stage 4 - Column 20
    wire s4_c20_comp_sum;
    wire s4_c20_comp_carry;
    wire s4_c20_comp_cout;

    compressor_4_2_optimized comp_s4_c20 (
        .x1(s3_c20[0]),
        .x2(s3_c20[1]),
        .x3(s3_c20[2]),
        .x4(s3_c20[3]),
        .cin(s3_c20[4]),
        .sum(s4_c20_comp_sum),
        .carry(s4_c20_comp_carry),
        .cout(s4_c20_comp_cout)
    );

    // Stage 4 - Column 21
    wire s4_c21_comp_sum;
    wire s4_c21_comp_carry;
    wire s4_c21_comp_cout;

    compressor_4_2_optimized comp_s4_c21 (
        .x1(s3_c21[0]),
        .x2(s3_c21[1]),
        .x3(s3_c21[2]),
        .x4(s3_c21[3]),
        .cin(s3_c21[4]),
        .sum(s4_c21_comp_sum),
        .carry(s4_c21_comp_carry),
        .cout(s4_c21_comp_cout)
    );

    // Stage 4 - Column 22
    wire s4_c22_comp_sum;
    wire s4_c22_comp_carry;
    wire s4_c22_comp_cout;

    compressor_4_2_optimized comp_s4_c22 (
        .x1(s3_c22[0]),
        .x2(s3_c22[1]),
        .x3(s3_c22[2]),
        .x4(s3_c22[3]),
        .cin(s3_c22[4]),
        .sum(s4_c22_comp_sum),
        .carry(s4_c22_comp_carry),
        .cout(s4_c22_comp_cout)
    );

    // Stage 4 - Column 23
    wire s4_c23_comp_sum;
    wire s4_c23_comp_carry;
    wire s4_c23_comp_cout;

    compressor_4_2_optimized comp_s4_c23 (
        .x1(s3_c23[0]),
        .x2(s3_c23[1]),
        .x3(s3_c23[2]),
        .x4(s3_c23[3]),
        .cin(s3_c23[4]),
        .sum(s4_c23_comp_sum),
        .carry(s4_c23_comp_carry),
        .cout(s4_c23_comp_cout)
    );

    // Stage 4 - Column 24
    wire s4_c24_comp_sum;
    wire s4_c24_comp_carry;
    wire s4_c24_comp_cout;

    compressor_4_2_optimized comp_s4_c24 (
        .x1(s3_c24[0]),
        .x2(s3_c24[1]),
        .x3(s3_c24[2]),
        .x4(s3_c24[3]),
        .cin(s3_c24[4]),
        .sum(s4_c24_comp_sum),
        .carry(s4_c24_comp_carry),
        .cout(s4_c24_comp_cout)
    );

    // Stage 4 - Column 25
    wire s4_c25_comp_sum;
    wire s4_c25_comp_carry;
    wire s4_c25_comp_cout;

    compressor_4_2_optimized comp_s4_c25 (
        .x1(s3_c25[0]),
        .x2(s3_c25[1]),
        .x3(s3_c25[2]),
        .x4(s3_c25[3]),
        .cin(s3_c25[4]),
        .sum(s4_c25_comp_sum),
        .carry(s4_c25_comp_carry),
        .cout(s4_c25_comp_cout)
    );

    // Stage 4 - Column 26
    wire s4_c26_comp_sum;
    wire s4_c26_comp_carry;
    wire s4_c26_comp_cout;

    compressor_4_2_optimized comp_s4_c26 (
        .x1(s3_c26[0]),
        .x2(s3_c26[1]),
        .x3(s3_c26[2]),
        .x4(s3_c26[3]),
        .cin(s3_c26[4]),
        .sum(s4_c26_comp_sum),
        .carry(s4_c26_comp_carry),
        .cout(s4_c26_comp_cout)
    );

    // Stage 4 - Column 27
    wire s4_c27_fa_sum;
    wire s4_c27_fa_carry;

    compressor_3_2 fa_s4_c27 (
        .a(s3_c27[0]),
        .b(s3_c27[1]),
        .cin(s3_c27[2]),
        .sum(s4_c27_fa_sum),
        .carry(s4_c27_fa_carry)
    );

    // STAGE 4 OUTPUT WIRING
    // Column 0-3: Pass-through
    wire       s4_c0;
    wire [1:0] s4_c1;
    wire [2:0] s4_c2;
    wire [3:0] s4_c3;

    assign s4_c0 = s3_c0;
    assign s4_c1 = s3_c1;
    assign s4_c2 = s3_c2;
    assign s4_c3 = s3_c3;

    // Column 4
    wire [3:0] s4_c4;
    assign s4_c4 = {
        s3_c4[4:2],
        s4_c4_ha_sum
    };

    // Column 5
    wire [3:0] s4_c5;
    assign s4_c5 = {
        s3_c5[5],
        s4_c5_fa_sum,
        s4_c5_ha_sum,
        s4_c4_ha_carry
    };

    // Column 6
    wire [3:0] s4_c6;
    assign s4_c6 = {
        s3_c6[5],
        s4_c6_comp_sum,
        s4_c5_fa_carry,
        s4_c5_ha_carry
    };

    // Column 7
    wire [3:0] s4_c7;
    assign s4_c7 = {
        s3_c7[5],
        s4_c7_comp_sum,
        s4_c6_comp_carry,
        s4_c6_comp_cout
    };

    // Column 8
    wire [3:0] s4_c8;
    assign s4_c8 = {
        s3_c8[5],
        s4_c8_comp_sum,
        s4_c7_comp_carry,
        s4_c7_comp_cout
    };

    // Column 9
    wire [3:0] s4_c9;
    assign s4_c9 = {
        s3_c9[5],
        s4_c9_comp_sum,
        s4_c8_comp_carry,
        s4_c8_comp_cout
    };

    // Column 10
    wire [3:0] s4_c10;
    assign s4_c10 = {
        s3_c10[5],
        s4_c10_comp_sum,
        s4_c9_comp_carry,
        s4_c9_comp_cout
    };

    // Column 11
    wire [3:0] s4_c11;
    assign s4_c11 = {
        s3_c11[5],
        s4_c11_comp_sum,
        s4_c10_comp_carry,
        s4_c10_comp_cout
    };

    // Column 12
    wire [3:0] s4_c12;
    assign s4_c12 = {
        s3_c12[5],
        s4_c12_comp_sum,
        s4_c11_comp_carry,
        s4_c11_comp_cout
    };

    // Column 13
    wire [3:0] s4_c13;
    assign s4_c13 = {
        s3_c13[5],
        s4_c13_comp_sum,
        s4_c12_comp_carry,
        s4_c12_comp_cout
    };

    // Column 14
    wire [3:0] s4_c14;
    assign s4_c14 = {
        s3_c14[5],
        s4_c14_comp_sum,
        s4_c13_comp_carry,
        s4_c13_comp_cout
    };

    // Column 15
    wire [3:0] s4_c15;
    assign s4_c15 = {
        s3_c15[5],
        s4_c15_comp_sum,
        s4_c14_comp_carry,
        s4_c14_comp_cout
    };

    // Column 16
    wire [3:0] s4_c16;
    assign s4_c16 = {
        s3_c16[5],
        s4_c16_comp_sum,
        s4_c15_comp_carry,
        s4_c15_comp_cout
    };

    // Column 17
    wire [3:0] s4_c17;
    assign s4_c17 = {
        s3_c17[5],
        s4_c17_comp_sum,
        s4_c16_comp_carry,
        s4_c16_comp_cout
    };

    // Column 18
    wire [3:0] s4_c18;
    assign s4_c18 = {
        s3_c18[5],
        s4_c18_comp_sum,
        s4_c17_comp_carry,
        s4_c17_comp_cout
    };

    // Column 19
    wire [3:0] s4_c19;
    assign s4_c19 = {
        s3_c19[5],
        s4_c19_comp_sum,
        s4_c18_comp_carry,
        s4_c18_comp_cout
    };

    // Column 20
    wire [3:0] s4_c20;
    assign s4_c20 = {
        s3_c20[5],
        s4_c20_comp_sum,
        s4_c19_comp_carry,
        s4_c19_comp_cout
    };

    // Column 21
    wire [3:0] s4_c21;
    assign s4_c21 = {
        s3_c21[5],
        s4_c21_comp_sum,
        s4_c20_comp_carry,
        s4_c20_comp_cout
    };

    // Column 22
    wire [3:0] s4_c22;
    assign s4_c22 = {
        s3_c22[5],
        s4_c22_comp_sum,
        s4_c21_comp_carry,
        s4_c21_comp_cout
    };

    // Column 23
    wire [3:0] s4_c23;
    assign s4_c23 = {
        s3_c23[5],
        s4_c23_comp_sum,
        s4_c22_comp_carry,
        s4_c22_comp_cout
    };

    // Column 24
    wire [3:0] s4_c24;
    assign s4_c24 = {
        s3_c24[5],
        s4_c24_comp_sum,
        s4_c23_comp_carry,
        s4_c23_comp_cout
    };

    // Column 25
    wire [3:0] s4_c25;
    assign s4_c25 = {
        s3_c25[5],
        s4_c25_comp_sum,
        s4_c24_comp_carry,
        s4_c24_comp_cout
    };

    // Column 26
    wire [3:0] s4_c26;
    assign s4_c26 = {
        s3_c26[5],
        s4_c26_comp_sum,
        s4_c25_comp_carry,
        s4_c25_comp_cout
    };

    // Column 27
    wire [3:0] s4_c27;
    assign s4_c27 = {
        s3_c27[3],
        s4_c27_fa_sum,
        s4_c26_comp_carry,
        s4_c26_comp_cout
    };

    // Column 28
    wire [3:0] s4_c28;
    assign s4_c28 = {
        s3_c28,
        s4_c27_fa_carry
    };

    // Column 29-30: Pass-through
    wire [1:0] s4_c29;
    wire       s4_c30;

    assign s4_c29 = s3_c29;
    assign s4_c30 = s3_c30;

    /*---------------- END OF STAGE 4 ----------------*/


    /*----------------  STAGE 5 -------------------------*/


    // Stage 5 - Column 3
    wire s5_c3_ha_sum;
    wire s5_c3_ha_carry;

    half_adder ha_s5_c3 (
        .a(s4_c3[0]),
        .b(s4_c3[1]),
        .sum(s5_c3_ha_sum),
        .carry(s5_c3_ha_carry)
    );

    // Stage 5 - Column 4
    wire s5_c4_fa_sum;
    wire s5_c4_fa_carry;

    compressor_3_2 fa_s5_c4 (
        .a(s4_c4[0]),
        .b(s4_c4[1]),
        .cin(s4_c4[2]),
        .sum(s5_c4_fa_sum),
        .carry(s5_c4_fa_carry)
    );

    // Stage 5 - Column 5
    wire s5_c5_fa_sum;
    wire s5_c5_fa_carry;

    compressor_3_2 fa_s5_c5 (
        .a(s4_c5[0]),
        .b(s4_c5[1]),
        .cin(s4_c5[2]),
        .sum(s5_c5_fa_sum),
        .carry(s5_c5_fa_carry)
    );

    // Stage 5 - Column 6
    wire s5_c6_fa_sum;
    wire s5_c6_fa_carry;

    compressor_3_2 fa_s5_c6 (
        .a(s4_c6[0]),
        .b(s4_c6[1]),
        .cin(s4_c6[2]),
        .sum(s5_c6_fa_sum),
        .carry(s5_c6_fa_carry)
    );

    // Stage 5 - Column 7
    wire s5_c7_fa_sum;
    wire s5_c7_fa_carry;

    compressor_3_2 fa_s5_c7 (
        .a(s4_c7[0]),
        .b(s4_c7[1]),
        .cin(s4_c7[2]),
        .sum(s5_c7_fa_sum),
        .carry(s5_c7_fa_carry)
    );

    // Stage 5 - Column 8
    wire s5_c8_fa_sum;
    wire s5_c8_fa_carry;

    compressor_3_2 fa_s5_c8 (
        .a(s4_c8[0]),
        .b(s4_c8[1]),
        .cin(s4_c8[2]),
        .sum(s5_c8_fa_sum),
        .carry(s5_c8_fa_carry)
    );

    // Stage 5 - Column 9
    wire s5_c9_fa_sum;
    wire s5_c9_fa_carry;

    compressor_3_2 fa_s5_c9 (
        .a(s4_c9[0]),
        .b(s4_c9[1]),
        .cin(s4_c9[2]),
        .sum(s5_c9_fa_sum),
        .carry(s5_c9_fa_carry)
    );

    // Stage 5 - Column 10
    wire s5_c10_fa_sum;
    wire s5_c10_fa_carry;

    compressor_3_2 fa_s5_c10 (
        .a(s4_c10[0]),
        .b(s4_c10[1]),
        .cin(s4_c10[2]),
        .sum(s5_c10_fa_sum),
        .carry(s5_c10_fa_carry)
    );

    // Stage 5 - Column 11
    wire s5_c11_fa_sum;
    wire s5_c11_fa_carry;

    compressor_3_2 fa_s5_c11 (
        .a(s4_c11[0]),
        .b(s4_c11[1]),
        .cin(s4_c11[2]),
        .sum(s5_c11_fa_sum),
        .carry(s5_c11_fa_carry)
    );

    // Stage 5 - Column 12
    wire s5_c12_fa_sum;
    wire s5_c12_fa_carry;

    compressor_3_2 fa_s5_c12 (
        .a(s4_c12[0]),
        .b(s4_c12[1]),
        .cin(s4_c12[2]),
        .sum(s5_c12_fa_sum),
        .carry(s5_c12_fa_carry)
    );

    // Stage 5 - Column 13
    wire s5_c13_fa_sum;
    wire s5_c13_fa_carry;

    compressor_3_2 fa_s5_c13 (
        .a(s4_c13[0]),
        .b(s4_c13[1]),
        .cin(s4_c13[2]),
        .sum(s5_c13_fa_sum),
        .carry(s5_c13_fa_carry)
    );

    // Stage 5 - Column 14
    wire s5_c14_fa_sum;
    wire s5_c14_fa_carry;

    compressor_3_2 fa_s5_c14 (
        .a(s4_c14[0]),
        .b(s4_c14[1]),
        .cin(s4_c14[2]),
        .sum(s5_c14_fa_sum),
        .carry(s5_c14_fa_carry)
    );

    // Stage 5 - Column 15
    wire s5_c15_fa_sum;
    wire s5_c15_fa_carry;

    compressor_3_2 fa_s5_c15 (
        .a(s4_c15[0]),
        .b(s4_c15[1]),
        .cin(s4_c15[2]),
        .sum(s5_c15_fa_sum),
        .carry(s5_c15_fa_carry)
    );

    // Stage 5 - Column 16
    wire s5_c16_fa_sum;
    wire s5_c16_fa_carry;

    compressor_3_2 fa_s5_c16 (
        .a(s4_c16[0]),
        .b(s4_c16[1]),
        .cin(s4_c16[2]),
        .sum(s5_c16_fa_sum),
        .carry(s5_c16_fa_carry)
    );

    // Stage 5 - Column 17
    wire s5_c17_fa_sum;
    wire s5_c17_fa_carry;

    compressor_3_2 fa_s5_c17 (
        .a(s4_c17[0]),
        .b(s4_c17[1]),
        .cin(s4_c17[2]),
        .sum(s5_c17_fa_sum),
        .carry(s5_c17_fa_carry)
    );

    // Stage 5 - Column 18
    wire s5_c18_fa_sum;
    wire s5_c18_fa_carry;

    compressor_3_2 fa_s5_c18 (
        .a(s4_c18[0]),
        .b(s4_c18[1]),
        .cin(s4_c18[2]),
        .sum(s5_c18_fa_sum),
        .carry(s5_c18_fa_carry)
    );

    // Stage 5 - Column 19
    wire s5_c19_fa_sum;
    wire s5_c19_fa_carry;

    compressor_3_2 fa_s5_c19 (
        .a(s4_c19[0]),
        .b(s4_c19[1]),
        .cin(s4_c19[2]),
        .sum(s5_c19_fa_sum),
        .carry(s5_c19_fa_carry)
    );

    // Stage 5 - Column 20
    wire s5_c20_fa_sum;
    wire s5_c20_fa_carry;

    compressor_3_2 fa_s5_c20 (
        .a(s4_c20[0]),
        .b(s4_c20[1]),
        .cin(s4_c20[2]),
        .sum(s5_c20_fa_sum),
        .carry(s5_c20_fa_carry)
    );

    // Stage 5 - Column 21
    wire s5_c21_fa_sum;
    wire s5_c21_fa_carry;

    compressor_3_2 fa_s5_c21 (
        .a(s4_c21[0]),
        .b(s4_c21[1]),
        .cin(s4_c21[2]),
        .sum(s5_c21_fa_sum),
        .carry(s5_c21_fa_carry)
    );

    // Stage 5 - Column 22
    wire s5_c22_fa_sum;
    wire s5_c22_fa_carry;

    compressor_3_2 fa_s5_c22 (
        .a(s4_c22[0]),
        .b(s4_c22[1]),
        .cin(s4_c22[2]),
        .sum(s5_c22_fa_sum),
        .carry(s5_c22_fa_carry)
    );

    // Stage 5 - Column 23
    wire s5_c23_fa_sum;
    wire s5_c23_fa_carry;

    compressor_3_2 fa_s5_c23 (
        .a(s4_c23[0]),
        .b(s4_c23[1]),
        .cin(s4_c23[2]),
        .sum(s5_c23_fa_sum),
        .carry(s5_c23_fa_carry)
    );

    // Stage 5 - Column 24
    wire s5_c24_fa_sum;
    wire s5_c24_fa_carry;

    compressor_3_2 fa_s5_c24 (
        .a(s4_c24[0]),
        .b(s4_c24[1]),
        .cin(s4_c24[2]),
        .sum(s5_c24_fa_sum),
        .carry(s5_c24_fa_carry)
    );

    // Stage 5 - Column 25
    wire s5_c25_fa_sum;
    wire s5_c25_fa_carry;

    compressor_3_2 fa_s5_c25 (
        .a(s4_c25[0]),
        .b(s4_c25[1]),
        .cin(s4_c25[2]),
        .sum(s5_c25_fa_sum),
        .carry(s5_c25_fa_carry)
    );

    // Stage 5 - Column 26
    wire s5_c26_fa_sum;
    wire s5_c26_fa_carry;

    compressor_3_2 fa_s5_c26 (
        .a(s4_c26[0]),
        .b(s4_c26[1]),
        .cin(s4_c26[2]),
        .sum(s5_c26_fa_sum),
        .carry(s5_c26_fa_carry)
    );

    // Stage 5 - Column 27
    wire s5_c27_fa_sum;
    wire s5_c27_fa_carry;

    compressor_3_2 fa_s5_c27 (
        .a(s4_c27[0]),
        .b(s4_c27[1]),
        .cin(s4_c27[2]),
        .sum(s5_c27_fa_sum),
        .carry(s5_c27_fa_carry)
    );

    // Stage 5 - Column 28
    wire s5_c28_fa_sum;
    wire s5_c28_fa_carry;

    compressor_3_2 fa_s5_c28 (
        .a(s4_c28[0]),
        .b(s4_c28[1]),
        .cin(s4_c28[2]),
        .sum(s5_c28_fa_sum),
        .carry(s5_c28_fa_carry)
    );

    // STAGE 5 OUTPUT WIRING
    // Column 0-2: Pass-through
    wire       s5_c0;
    wire [1:0] s5_c1;
    wire [2:0] s5_c2;

    assign s5_c0 = s4_c0;
    assign s5_c1 = s4_c1;
    assign s5_c2 = s4_c2;

    // Column 3
    wire [2:0] s5_c3;
    assign s5_c3 = {
        s4_c3[3:2],
        s5_c3_ha_sum
    };

    // Column 4
    wire [2:0] s5_c4;
    assign s5_c4 = {
        s4_c4[3],
        s5_c4_fa_sum,
        s5_c3_ha_carry
    };

    // Column 5
    wire [2:0] s5_c5;
    assign s5_c5 = {
        s4_c5[3],
        s5_c5_fa_sum,
        s5_c4_fa_carry
    };

    // Column 6
    wire [2:0] s5_c6;
    assign s5_c6 = {
        s4_c6[3],
        s5_c6_fa_sum,
        s5_c5_fa_carry
    };

    // Column 7
    wire [2:0] s5_c7;
    assign s5_c7 = {
        s4_c7[3],
        s5_c7_fa_sum,
        s5_c6_fa_carry
    };

    // Column 8
    wire [2:0] s5_c8;
    assign s5_c8 = {
        s4_c8[3],
        s5_c8_fa_sum,
        s5_c7_fa_carry
    };

    // Column 9
    wire [2:0] s5_c9;
    assign s5_c9 = {
        s4_c9[3],
        s5_c9_fa_sum,
        s5_c8_fa_carry
    };

    // Column 10
    wire [2:0] s5_c10;
    assign s5_c10 = {
        s4_c10[3],
        s5_c10_fa_sum,
        s5_c9_fa_carry
    };

    // Column 11
    wire [2:0] s5_c11;
    assign s5_c11 = {
        s4_c11[3],
        s5_c11_fa_sum,
        s5_c10_fa_carry
    };

    // Column 12
    wire [2:0] s5_c12;
    assign s5_c12 = {
        s4_c12[3],
        s5_c12_fa_sum,
        s5_c11_fa_carry
    };

    // Column 13
    wire [2:0] s5_c13;
    assign s5_c13 = {
        s4_c13[3],
        s5_c13_fa_sum,
        s5_c12_fa_carry
    };

    // Column 14
    wire [2:0] s5_c14;
    assign s5_c14 = {
        s4_c14[3],
        s5_c14_fa_sum,
        s5_c13_fa_carry
    };

    // Column 15
    wire [2:0] s5_c15;
    assign s5_c15 = {
        s4_c15[3],
        s5_c15_fa_sum,
        s5_c14_fa_carry
    };

    // Column 16
    wire [2:0] s5_c16;
    assign s5_c16 = {
        s4_c16[3],
        s5_c16_fa_sum,
        s5_c15_fa_carry
    };

    // Column 17
    wire [2:0] s5_c17;
    assign s5_c17 = {
        s4_c17[3],
        s5_c17_fa_sum,
        s5_c16_fa_carry
    };

    // Column 18
    wire [2:0] s5_c18;
    assign s5_c18 = {
        s4_c18[3],
        s5_c18_fa_sum,
        s5_c17_fa_carry
    };

    // Column 19
    wire [2:0] s5_c19;
    assign s5_c19 = {
        s4_c19[3],
        s5_c19_fa_sum,
        s5_c18_fa_carry
    };

    // Column 20
    wire [2:0] s5_c20;
    assign s5_c20 = {
        s4_c20[3],
        s5_c20_fa_sum,
        s5_c19_fa_carry
    };

    // Column 21
    wire [2:0] s5_c21;
    assign s5_c21 = {
        s4_c21[3],
        s5_c21_fa_sum,
        s5_c20_fa_carry
    };

    // Column 22
    wire [2:0] s5_c22;
    assign s5_c22 = {
        s4_c22[3],
        s5_c22_fa_sum,
        s5_c21_fa_carry
    };

    // Column 23
    wire [2:0] s5_c23;
    assign s5_c23 = {
        s4_c23[3],
        s5_c23_fa_sum,
        s5_c22_fa_carry
    };

    // Column 24
    wire [2:0] s5_c24;
    assign s5_c24 = {
        s4_c24[3],
        s5_c24_fa_sum,
        s5_c23_fa_carry
    };

    // Column 25
    wire [2:0] s5_c25;
    assign s5_c25 = {
        s4_c25[3],
        s5_c25_fa_sum,
        s5_c24_fa_carry
    };

    // Column 26
    wire [2:0] s5_c26;
    assign s5_c26 = {
        s4_c26[3],
        s5_c26_fa_sum,
        s5_c25_fa_carry
    };

    // Column 27
    wire [2:0] s5_c27;
    assign s5_c27 = {
        s4_c27[3],
        s5_c27_fa_sum,
        s5_c26_fa_carry
    };

    // Column 28
    wire [2:0] s5_c28;
    assign s5_c28 = {
        s4_c28[3],
        s5_c28_fa_sum,
        s5_c27_fa_carry
    };

    // Column 29
    wire [2:0] s5_c29;
    assign s5_c29 = {
        s4_c29,
        s5_c28_fa_carry
    };

    // Column 30: Pass-through
    wire s5_c30;
    assign s5_c30 = s4_c30;

    /*---------------- END OF STAGE 5 ----------------*/

    /*----------------  STAGE 6 -------------------------*/


    // Stage 6 - Column 2
    wire s6_c2_ha_sum;
    wire s6_c2_ha_carry;

    half_adder ha_s6_c2 (
        .a(s5_c2[0]),
        .b(s5_c2[1]),
        .sum(s6_c2_ha_sum),
        .carry(s6_c2_ha_carry)
    );

    // Stage 6 - Column 3
    wire s6_c3_fa_sum;
    wire s6_c3_fa_carry;

    compressor_3_2 fa_s6_c3 (
        .a(s5_c3[0]),
        .b(s5_c3[1]),
        .cin(s5_c3[2]),
        .sum(s6_c3_fa_sum),
        .carry(s6_c3_fa_carry)
    );

    // Stage 6 - Column 4
    wire s6_c4_fa_sum;
    wire s6_c4_fa_carry;

    compressor_3_2 fa_s6_c4 (
        .a(s5_c4[0]),
        .b(s5_c4[1]),
        .cin(s5_c4[2]),
        .sum(s6_c4_fa_sum),
        .carry(s6_c4_fa_carry)
    );

    // Stage 6 - Column 5
    wire s6_c5_fa_sum;
    wire s6_c5_fa_carry;

    compressor_3_2 fa_s6_c5 (
        .a(s5_c5[0]),
        .b(s5_c5[1]),
        .cin(s5_c5[2]),
        .sum(s6_c5_fa_sum),
        .carry(s6_c5_fa_carry)
    );

    // Stage 6 - Column 6
    wire s6_c6_fa_sum;
    wire s6_c6_fa_carry;

    compressor_3_2 fa_s6_c6 (
        .a(s5_c6[0]),
        .b(s5_c6[1]),
        .cin(s5_c6[2]),
        .sum(s6_c6_fa_sum),
        .carry(s6_c6_fa_carry)
    );

    // Stage 6 - Column 7
    wire s6_c7_fa_sum;
    wire s6_c7_fa_carry;

    compressor_3_2 fa_s6_c7 (
        .a(s5_c7[0]),
        .b(s5_c7[1]),
        .cin(s5_c7[2]),
        .sum(s6_c7_fa_sum),
        .carry(s6_c7_fa_carry)
    );

    // Stage 6 - Column 8
    wire s6_c8_fa_sum;
    wire s6_c8_fa_carry;

    compressor_3_2 fa_s6_c8 (
        .a(s5_c8[0]),
        .b(s5_c8[1]),
        .cin(s5_c8[2]),
        .sum(s6_c8_fa_sum),
        .carry(s6_c8_fa_carry)
    );

    // Stage 6 - Column 9
    wire s6_c9_fa_sum;
    wire s6_c9_fa_carry;

    compressor_3_2 fa_s6_c9 (
        .a(s5_c9[0]),
        .b(s5_c9[1]),
        .cin(s5_c9[2]),
        .sum(s6_c9_fa_sum),
        .carry(s6_c9_fa_carry)
    );

    // Stage 6 - Column 10
    wire s6_c10_fa_sum;
    wire s6_c10_fa_carry;

    compressor_3_2 fa_s6_c10 (
        .a(s5_c10[0]),
        .b(s5_c10[1]),
        .cin(s5_c10[2]),
        .sum(s6_c10_fa_sum),
        .carry(s6_c10_fa_carry)
    );

    // Stage 6 - Column 11
    wire s6_c11_fa_sum;
    wire s6_c11_fa_carry;

    compressor_3_2 fa_s6_c11 (
        .a(s5_c11[0]),
        .b(s5_c11[1]),
        .cin(s5_c11[2]),
        .sum(s6_c11_fa_sum),
        .carry(s6_c11_fa_carry)
    );

    // Stage 6 - Column 12
    wire s6_c12_fa_sum;
    wire s6_c12_fa_carry;

    compressor_3_2 fa_s6_c12 (
        .a(s5_c12[0]),
        .b(s5_c12[1]),
        .cin(s5_c12[2]),
        .sum(s6_c12_fa_sum),
        .carry(s6_c12_fa_carry)
    );

    // Stage 6 - Column 13
    wire s6_c13_fa_sum;
    wire s6_c13_fa_carry;

    compressor_3_2 fa_s6_c13 (
        .a(s5_c13[0]),
        .b(s5_c13[1]),
        .cin(s5_c13[2]),
        .sum(s6_c13_fa_sum),
        .carry(s6_c13_fa_carry)
    );

    // Stage 6 - Column 14
    wire s6_c14_fa_sum;
    wire s6_c14_fa_carry;

    compressor_3_2 fa_s6_c14 (
        .a(s5_c14[0]),
        .b(s5_c14[1]),
        .cin(s5_c14[2]),
        .sum(s6_c14_fa_sum),
        .carry(s6_c14_fa_carry)
    );

    // Stage 6 - Column 15
    wire s6_c15_fa_sum;
    wire s6_c15_fa_carry;

    compressor_3_2 fa_s6_c15 (
        .a(s5_c15[0]),
        .b(s5_c15[1]),
        .cin(s5_c15[2]),
        .sum(s6_c15_fa_sum),
        .carry(s6_c15_fa_carry)
    );

    // Stage 6 - Column 16
    wire s6_c16_fa_sum;
    wire s6_c16_fa_carry;

    compressor_3_2 fa_s6_c16 (
        .a(s5_c16[0]),
        .b(s5_c16[1]),
        .cin(s5_c16[2]),
        .sum(s6_c16_fa_sum),
        .carry(s6_c16_fa_carry)
    );

    // Stage 6 - Column 17
    wire s6_c17_fa_sum;
    wire s6_c17_fa_carry;

    compressor_3_2 fa_s6_c17 (
        .a(s5_c17[0]),
        .b(s5_c17[1]),
        .cin(s5_c17[2]),
        .sum(s6_c17_fa_sum),
        .carry(s6_c17_fa_carry)
    );

    // Stage 6 - Column 18
    wire s6_c18_fa_sum;
    wire s6_c18_fa_carry;

    compressor_3_2 fa_s6_c18 (
        .a(s5_c18[0]),
        .b(s5_c18[1]),
        .cin(s5_c18[2]),
        .sum(s6_c18_fa_sum),
        .carry(s6_c18_fa_carry)
    );

    // Stage 6 - Column 19
    wire s6_c19_fa_sum;
    wire s6_c19_fa_carry;

    compressor_3_2 fa_s6_c19 (
        .a(s5_c19[0]),
        .b(s5_c19[1]),
        .cin(s5_c19[2]),
        .sum(s6_c19_fa_sum),
        .carry(s6_c19_fa_carry)
    );

    // Stage 6 - Column 20
    wire s6_c20_fa_sum;
    wire s6_c20_fa_carry;

    compressor_3_2 fa_s6_c20 (
        .a(s5_c20[0]),
        .b(s5_c20[1]),
        .cin(s5_c20[2]),
        .sum(s6_c20_fa_sum),
        .carry(s6_c20_fa_carry)
    );

    // Stage 6 - Column 21
    wire s6_c21_fa_sum;
    wire s6_c21_fa_carry;

    compressor_3_2 fa_s6_c21 (
        .a(s5_c21[0]),
        .b(s5_c21[1]),
        .cin(s5_c21[2]),
        .sum(s6_c21_fa_sum),
        .carry(s6_c21_fa_carry)
    );

    // Stage 6 - Column 22
    wire s6_c22_fa_sum;
    wire s6_c22_fa_carry;

    compressor_3_2 fa_s6_c22 (
        .a(s5_c22[0]),
        .b(s5_c22[1]),
        .cin(s5_c22[2]),
        .sum(s6_c22_fa_sum),
        .carry(s6_c22_fa_carry)
    );

    // Stage 6 - Column 23
    wire s6_c23_fa_sum;
    wire s6_c23_fa_carry;

    compressor_3_2 fa_s6_c23 (
        .a(s5_c23[0]),
        .b(s5_c23[1]),
        .cin(s5_c23[2]),
        .sum(s6_c23_fa_sum),
        .carry(s6_c23_fa_carry)
    );

    // Stage 6 - Column 24
    wire s6_c24_fa_sum;
    wire s6_c24_fa_carry;

    compressor_3_2 fa_s6_c24 (
        .a(s5_c24[0]),
        .b(s5_c24[1]),
        .cin(s5_c24[2]),
        .sum(s6_c24_fa_sum),
        .carry(s6_c24_fa_carry)
    );

    // Stage 6 - Column 25
    wire s6_c25_fa_sum;
    wire s6_c25_fa_carry;

    compressor_3_2 fa_s6_c25 (
        .a(s5_c25[0]),
        .b(s5_c25[1]),
        .cin(s5_c25[2]),
        .sum(s6_c25_fa_sum),
        .carry(s6_c25_fa_carry)
    );

    // Stage 6 - Column 26
    wire s6_c26_fa_sum;
    wire s6_c26_fa_carry;

    compressor_3_2 fa_s6_c26 (
        .a(s5_c26[0]),
        .b(s5_c26[1]),
        .cin(s5_c26[2]),
        .sum(s6_c26_fa_sum),
        .carry(s6_c26_fa_carry)
    );

    // Stage 6 - Column 27
    wire s6_c27_fa_sum;
    wire s6_c27_fa_carry;

    compressor_3_2 fa_s6_c27 (
        .a(s5_c27[0]),
        .b(s5_c27[1]),
        .cin(s5_c27[2]),
        .sum(s6_c27_fa_sum),
        .carry(s6_c27_fa_carry)
    );

    // Stage 6 - Column 28
    wire s6_c28_fa_sum;
    wire s6_c28_fa_carry;

    compressor_3_2 fa_s6_c28 (
        .a(s5_c28[0]),
        .b(s5_c28[1]),
        .cin(s5_c28[2]),
        .sum(s6_c28_fa_sum),
        .carry(s6_c28_fa_carry)
    );

    // Stage 6 - Column 29
    wire s6_c29_fa_sum;
    wire s6_c29_fa_carry;

    compressor_3_2 fa_s6_c29 (
        .a(s5_c29[0]),
        .b(s5_c29[1]),
        .cin(s5_c29[2]),
        .sum(s6_c29_fa_sum),
        .carry(s6_c29_fa_carry)
    );

    // STAGE 6 OUTPUT WIRING
    // Column 0-1: Pass-through
    wire       s6_c0;
    wire [1:0] s6_c1;

    assign s6_c0 = s5_c0;
    assign s6_c1 = s5_c1;

    // Column 2
    wire [1:0] s6_c2;
    assign s6_c2 = {
        s5_c2[2],
        s6_c2_ha_sum
    };

    // Column 3
    wire [1:0] s6_c3;
    assign s6_c3 = {
        s6_c3_fa_sum,
        s6_c2_ha_carry
    };

    // Column 4
    wire [1:0] s6_c4;
    assign s6_c4 = {
        s6_c4_fa_sum,
        s6_c3_fa_carry
    };

    // Column 5
    wire [1:0] s6_c5;
    assign s6_c5 = {
        s6_c5_fa_sum,
        s6_c4_fa_carry
    };

    // Column 6
    wire [1:0] s6_c6;
    assign s6_c6 = {
        s6_c6_fa_sum,
        s6_c5_fa_carry
    };

    // Column 7
    wire [1:0] s6_c7;
    assign s6_c7 = {
        s6_c7_fa_sum,
        s6_c6_fa_carry
    };

    // Column 8
    wire [1:0] s6_c8;
    assign s6_c8 = {
        s6_c8_fa_sum,
        s6_c7_fa_carry
    };

    // Column 9
    wire [1:0] s6_c9;
    assign s6_c9 = {
        s6_c9_fa_sum,
        s6_c8_fa_carry
    };

    // Column 10
    wire [1:0] s6_c10;
    assign s6_c10 = {
        s6_c10_fa_sum,
        s6_c9_fa_carry
    };

    // Column 11
    wire [1:0] s6_c11;
    assign s6_c11 = {
        s6_c11_fa_sum,
        s6_c10_fa_carry
    };

    // Column 12
    wire [1:0] s6_c12;
    assign s6_c12 = {
        s6_c12_fa_sum,
        s6_c11_fa_carry
    };

    // Column 13
    wire [1:0] s6_c13;
    assign s6_c13 = {
        s6_c13_fa_sum,
        s6_c12_fa_carry
    };

    // Column 14
    wire [1:0] s6_c14;
    assign s6_c14 = {
        s6_c14_fa_sum,
        s6_c13_fa_carry
    };

    // Column 15
    wire [1:0] s6_c15;
    assign s6_c15 = {
        s6_c15_fa_sum,
        s6_c14_fa_carry
    };

    // Column 16
    wire [1:0] s6_c16;
    assign s6_c16 = {
        s6_c16_fa_sum,
        s6_c15_fa_carry
    };

    // Column 17
    wire [1:0] s6_c17;
    assign s6_c17 = {
        s6_c17_fa_sum,
        s6_c16_fa_carry
    };

    // Column 18
    wire [1:0] s6_c18;
    assign s6_c18 = {
        s6_c18_fa_sum,
        s6_c17_fa_carry
    };

    // Column 19
    wire [1:0] s6_c19;
    assign s6_c19 = {
        s6_c19_fa_sum,
        s6_c18_fa_carry
    };

    // Column 20
    wire [1:0] s6_c20;
    assign s6_c20 = {
        s6_c20_fa_sum,
        s6_c19_fa_carry
    };

    // Column 21
    wire [1:0] s6_c21;
    assign s6_c21 = {
        s6_c21_fa_sum,
        s6_c20_fa_carry
    };

    // Column 22
    wire [1:0] s6_c22;
    assign s6_c22 = {
        s6_c22_fa_sum,
        s6_c21_fa_carry
    };

    // Column 23
    wire [1:0] s6_c23;
    assign s6_c23 = {
        s6_c23_fa_sum,
        s6_c22_fa_carry
    };

    // Column 24
    wire [1:0] s6_c24;
    assign s6_c24 = {
        s6_c24_fa_sum,
        s6_c23_fa_carry
    };

    // Column 25
    wire [1:0] s6_c25;
    assign s6_c25 = {
        s6_c25_fa_sum,
        s6_c24_fa_carry
    };

    // Column 26
    wire [1:0] s6_c26;
    assign s6_c26 = {
        s6_c26_fa_sum,
        s6_c25_fa_carry
    };

    // Column 27
    wire [1:0] s6_c27;
    assign s6_c27 = {
        s6_c27_fa_sum,
        s6_c26_fa_carry
    };

    // Column 28
    wire [1:0] s6_c28;
    assign s6_c28 = {
        s6_c28_fa_sum,
        s6_c27_fa_carry
    };

    // Column 29
    wire [1:0] s6_c29;
    assign s6_c29 = {
        s6_c29_fa_sum,
        s6_c28_fa_carry
    };

    // Column 30
    wire [1:0] s6_c30;
    assign s6_c30 = {
        s5_c30,
        s6_c29_fa_carry
    };

    /*---------------- END OF STAGE 6 ----------------*/

    // Final two-row assignment

    assign row0 = {
        1'b0,
        s6_c30[0], s6_c29[0], s6_c28[0], s6_c27[0],
        s6_c26[0], s6_c25[0], s6_c24[0], s6_c23[0],
        s6_c22[0], s6_c21[0], s6_c20[0], s6_c19[0],
        s6_c18[0], s6_c17[0], s6_c16[0], s6_c15[0],
        s6_c14[0], s6_c13[0], s6_c12[0], s6_c11[0],
        s6_c10[0], s6_c9[0],  s6_c8[0],  s6_c7[0],
        s6_c6[0],  s6_c5[0],  s6_c4[0],  s6_c3[0],
        s6_c2[0],  s6_c1[0],  s6_c0
    };

    assign row1 = {
        1'b0,
        s6_c30[1], s6_c29[1], s6_c28[1], s6_c27[1],
        s6_c26[1], s6_c25[1], s6_c24[1], s6_c23[1],
        s6_c22[1], s6_c21[1], s6_c20[1], s6_c19[1],
        s6_c18[1], s6_c17[1], s6_c16[1], s6_c15[1],
        s6_c14[1], s6_c13[1], s6_c12[1], s6_c11[1],
        s6_c10[1], s6_c9[1],  s6_c8[1],  s6_c7[1],
        s6_c6[1],  s6_c5[1],  s6_c4[1],  s6_c3[1],
        s6_c2[1],  s6_c1[1],  1'b0
    };



endmodule
