module accumulator_adder_36 (
    input  wire [35:0] acc,
    input  wire [31:0] product,
    output wire [35:0] sum
);

    wire carry32;

    // Lower 32 bits
    kogge_stone_32 u_ksa (
        .a(acc[31:0]),
        .b(product),
        .cin(1'b0),
        .sum(sum[31:0]),
        .cout(carry32)
    );

    // Upper 4 bits
    assign sum[32] = acc[32] ^ carry32;

    assign sum[33] = acc[33] ^
                     (carry32 & acc[32]);

    assign sum[34] = acc[34] ^
                     (carry32 & (&acc[33:32]));

    assign sum[35] = acc[35] ^
                     (carry32 & (&acc[34:32]));

endmodule
