`timescale 1ns/1ps

module tb_compressors;

    // 3:2 compressor signals
    reg a, b, cin3;
    wire sum3, carry3;

    // 4:2 compressor signals
    reg x1, x2, x3, x4, cin4;
    wire sum_t, carry_t, cout_t;
    wire sum_o, carry_o, cout_o;

    // Test variables
    integer i;
    integer errors;
    integer expected;
    integer actual3, actual_t, actual_o;

    // 3:2 Compressor
    compressor_3_2 uut3 (
        .a(a),
        .b(b),
        .cin(cin3),
        .sum(sum3),
        .carry(carry3)
    );

    // Traditional 4:2 Compressor
    compressor_4_2_traditional uut_t (
        .x1(x1),
        .x2(x2),
        .x3(x3),
        .x4(x4),
        .cin(cin4),
        .sum(sum_t),
        .carry(carry_t),
        .cout(cout_t)
    );

    // Optimized 4:2 Compressor
    compressor_4_2_optimized uut_o (
        .x1(x1),
        .x2(x2),
        .x3(x3),
        .x4(x4),
        .cin(cin4),
        .sum(sum_o),
        .carry(carry_o),
        .cout(cout_o)
    );

    initial begin
        errors = 0;

        // TEST 1: 3:2 Compressor
        $display("Testing 3:2 compressor...");

        for (i = 0; i < 8; i = i + 1) begin

            {a, b, cin3} = i;
            #1;

            expected = a + b + cin3;
            actual3 = sum3 + 2*carry3;

            if (actual3 !== expected) begin
                $display("3:2 FAIL: input=%b%b%b",
                         a, b, cin3);
                errors = errors + 1;
            end
        end

        // TEST 2: 4:2 Compressors
        $display("Testing 4:2 compressors...");

        for (i = 0; i < 32; i = i + 1) begin

            {x1, x2, x3, x4, cin4} = i;
            #1;

            expected = x1 + x2 + x3 + x4 + cin4;

            actual_t = sum_t + 2*carry_t + 2*cout_t;
            actual_o = sum_o + 2*carry_o + 2*cout_o;

            // Check traditional compressor
            if (actual_t !== expected) begin
                $display("Traditional 4:2 FAIL: input=%b",
                         i[4:0]);
                errors = errors + 1;
            end

            // Check optimized compressor
            if (actual_o !== expected) begin
                $display("Optimized 4:2 FAIL: input=%b",
                         i[4:0]);
                errors = errors + 1;
            end

            // Compare both implementations
            if ({sum_t, carry_t, cout_t} !==
                {sum_o, carry_o, cout_o}) begin

                $display("4:2 MISMATCH: input=%b",
                         i[4:0]);
                errors = errors + 1;
            end
        end

        // Final result
        if (errors == 0) begin
            $display("ALL COMPRESSOR TESTS PASSED!");
        end
        else begin
            $fatal(1, "FAILED: %0d errors", errors);
        end

        $finish;
    end

endmodule
