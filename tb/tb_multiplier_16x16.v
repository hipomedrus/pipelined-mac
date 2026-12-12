`timescale 1ns/1ps

module tb_multiplier_16x16;

    // Test sinyalleri (girisler reg, cikis wire)
    reg  [15:0] a;
    reg  [15:0] b;
    wire [31:0] product;

    integer passed;
    integer failed;

    multiplier_16x16 dut (
        .a(a),
        .b(b),
        .product(product)
    );

    initial begin
        passed = 0;
        failed = 0;

        $dumpfile("tmp/multiplier_16x16.vcd");
        $dumpvars(0, a, b, product);

        /* --- TEST 1 --- */
        a = 16'b1010101010101010;
        b = 16'b1010101010101010;
        #10;

        if (product == 32'h71C638E4) begin
            passed = passed + 1;
            $display("PASS Test 1: A=%016b B=%016b Product=%08h", a, b, product);
        end else begin
            failed = failed + 1;
            $display("FAIL Test 1: A=%016b B=%016b Expected=%08h Actual=%08h",
                     a, b, 32'h71C638E4, product);
        end

        /* --- TEST 2 --- */
        a = 16'b1011111111111110;
        b = 16'b1011111111111110;
        #10;

        if (product == 32'h8FFD0004) begin
            passed = passed + 1;
            $display("PASS Test 2: A=%016b B=%016b Product=%08h", a, b, product);
        end else begin
            failed = failed + 1;
            $display("FAIL Test 2: A=%016b B=%016b Expected=%08h Actual=%08h",
                     a, b, 32'h8FFD0004, product);
        end

        /* --- TEST 3 --- */
        a = 16'b1000000000000000;
        b = 16'b1000000000000000;
        #10;

        if (product == 32'h40000000) begin
            passed = passed + 1;
            $display("PASS Test 3: A=%016b B=%016b Product=%08h", a, b, product);
        end else begin
            failed = failed + 1;
            $display("FAIL Test 3: A=%016b B=%016b Expected=%08h Actual=%08h",
                     a, b, 32'h40000000, product);
        end


        $display("-----------------------------------------------");
        $display("Simulation summary: %0d passed, %0d failed", passed, failed);

        if (failed != 0)
            $fatal(1, "Multiplier functional verification FAILED.");
        else
            $display("PASS: All three multiplication tests passed.");

        $finish;
    end

endmodule
