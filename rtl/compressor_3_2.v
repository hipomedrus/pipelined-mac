module compressor_3_2 (
    input wire a,
    input wire b,
    input wire cin,
    output wire sum,
    output wire carry
);

    assign sum = a ^ b ^ cin;
    assign carry = (a & b) | (a & cin) | (b & cin);

endmodule
