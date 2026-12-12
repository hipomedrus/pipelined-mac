module mac36_custom (
    input  wire        clk,
    input  wire        rst,
    input  wire [15:0] a,
    input  wire [15:0] b,
    output wire [35:0] acc
);
    reg [15:0] a_reg;
    reg [15:0] b_reg;
    reg [31:0] product_reg;
    reg [35:0] acc_reg;

    wire [31:0] product_next;
    wire [35:0] acc_next;

    multiplier_16x16 u_multiplier (
        .a(a_reg),
        .b(b_reg),
        .product(product_next)
    );

    accumulator_adder_36 u_adder (
        .acc(acc_reg),
        .product(product_reg),
        .sum(acc_next)
    );

    always @(posedge clk) begin
        if (rst) begin
            a_reg       <= 16'b0;
            b_reg       <= 16'b0;
            product_reg <= 32'b0;
            acc_reg     <= 36'b0;
        end else begin
            a_reg       <= a;
            b_reg       <= b;
            product_reg <= product_next;
            acc_reg     <= acc_next;
        end
    end
    assign acc = acc_reg;
endmodule
