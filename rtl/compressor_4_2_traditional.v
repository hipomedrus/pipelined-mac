module compressor_4_2_traditional (
    input wire x1,
    input wire x2,
    input wire x3,
    input wire x4,
    input wire cin,
    output wire sum,
    output wire carry,
    output wire cout
);

    wire int_sum;

    compressor_3_2 fa1 (
    .a(x1),
    .b(x2),
    .cin(x3),
    .sum(int_sum),
    .carry(cout)
);

    compressor_3_2 fa2 (
    .a(x4),
    .b(int_sum),
    .cin(cin),
    .sum(sum),
    .carry(carry)
);


endmodule
