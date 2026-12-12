module multiplier_16x16 (
    input wire [15:0] a,
    input wire [15:0] b,
    output wire [31:0] product
);

    // partial product generation
    wire [255:0] pp;

    pp_generator_16x16 pp_gen (
        .a(a),
        .b(b),
        .pp(pp)
    );


    // partial product reduction
    wire [31:0] row0;
    wire [31:0] row1;

    reduction_tree_16x16 reduction_tree (
        .pp(pp),
        .row0(row0),
        .row1(row1)
    );


    // final 32-bit KSA
    wire cout_unused;

    kogge_stone_32 final_adder (
        .a(row0),
        .b(row1),
        .cin(1'b0),
        .sum(product),
        .cout(cout_unused)
    );

endmodule
