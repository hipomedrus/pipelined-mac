module compressor_4_2_optimized (
    input wire x1,
    input wire x2,
    input wire x3,
    input wire x4,
    input wire cin,
    output wire sum,
    output wire carry,
    output wire cout
);

    // Intermediate signals
    wire P, M, N;

    // arallel XOR logic
    assign P = x1 ^ x2;
    assign M = P  ^ x3;
    assign N = x4 ^ cin;

    // Sum output
    assign sum = M ^ N;

    // Cout MUX logic
    assign cout = P  ? x3 : x1;

    //Carry MUX logic
    assign carry = N  ? M : cin;


endmodule
