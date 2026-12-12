`timescale 1ps/1ps
`ifndef MAC_DUT
    `define MAC_DUT mac36_baseline
`endif

module tb_mac36;
    parameter integer CLK_PERIOD_PS = 4000;
    parameter integer RANDOM_CYCLES = 1000;
    reg clk = 1'b0;
    reg rst = 1'b1;
    reg [15:0] a = 16'b0;
    reg [15:0] b = 16'b0;
    wire [35:0] acc;

    `MAC_DUT dut (.clk(clk), .rst(rst), .a(a), .b(b), .acc(acc));
    always #(CLK_PERIOD_PS/2) clk = ~clk;

    // Independent scoreboard: queue products at acceptance, accumulate
    // two rising edges later. No internal DUT signals are referenced.
    reg [31:0] pending0 = 0, pending1 = 0;
    reg [35:0] expected = 0;
    reg [36:0] wide_sum;
    reg [32:0] low_sum;
    integer checks = 0, upper_carries = 0, wraps = 0, resets = 0;
    integer i;
    reg [31:0] rng = 32'h401abcde;
    reg [15:0] random_a, random_b;

    function [31:0] next_random(input [31:0] state);
        reg [31:0] x;
        begin
            x = state ^ (state << 13);
            x = x ^ (x >> 17);
            next_random = x ^ (x << 5);
        end
    endfunction

    // Enter and return on falling edges; consecutive calls have no bubbles.
    // Check the external output half a clock after the active edge, not
    // in the NBA region. Inputs remain stable around the rising edge.
    task step(input [15:0] aa, input [15:0] bb, input reset_now);
        begin
            a = aa; b = bb; rst = reset_now;
            @(posedge clk);
            if (reset_now) begin
                pending0 = 0;
                pending1 = 0;
                expected = 0;
                resets = resets + 1;
            end else begin
                wide_sum = {1'b0, expected} + {5'b0, pending1};
                low_sum = {1'b0, expected[31:0]} + {1'b0, pending1};
                if (wide_sum[36]) wraps = wraps + 1;
                if (low_sum[32]) upper_carries = upper_carries + 1;
                expected = wide_sum[35:0];
                pending1 = pending0;
                pending0 = aa * bb;
            end
            @(negedge clk);
            checks = checks + 1;
            if (acc !== expected)
                $fatal(1, "FAIL check=%0d time=%0t rst=%b a=%h b=%h expected=%09h got=%09h",
                       checks, $time, reset_now, aa, bb, expected, acc);
        end
    endtask

    task flush;
        begin
            step(0, 0, 0);
            step(0, 0, 0);
            step(0, 0, 0); // third zero verifies the drained accumulator holds
        end
    endtask

    initial begin
        if (CLK_PERIOD_PS < 2 || CLK_PERIOD_PS % 2 != 0 || RANDOM_CYCLES < 0)
            $fatal(1, "Invalid testbench parameters");
        if ($test$plusargs("vcd")) begin
            $dumpfile("results/waveforms/mac36.vcd");
            $dumpvars(0, tb_mac36);
        end
        @(negedge clk);
        step(0, 0, 1);
        // Latency and back-to-back acceptance: contributions 6, 20, 42.
        step(2, 3, 0);
        step(4, 5, 0);
        step(6, 7, 0);
        flush;
        if (acc !== 36'd68) $fatal(1, "Directed latency/flush total failed");
        $display("PASS: latency, back-to-back, pipeline flush");

        // Directed multiplication vectors, plus zero cases.
        step(0, 0, 1);
        step(16'haaaa, 16'haaaa, 0);
        step(16'hbffe, 16'hbffe, 0);
        step(16'h8000, 16'h8000, 0);
        step(0, 16'hffff, 0);
        step(16'hffff, 0, 0);
        flush;
        if (acc !== 36'h141c338e8) $fatal(1, "Directed vector total failed");
        $display("PASS: directed MAC vectors and zero operands");

        step(0, 0, 1);
        for (i = 0; i < 17; i = i + 1)
            step(16'hffff, 16'hffff, 0);
        flush;
        if (acc !== 36'h0ffde0011) $fatal(1, "Directed wraparound total failed");
        if (upper_carries == 0 || wraps == 0) $fatal(1, "Carry/overflow coverage missing");
        $display("PASS: maximum operands, upper-bit carry, modulo overflow");

        // Reset while a product and another input are pending. Nonzero
        // reset inputs must be ignored; subsequent zeros must stay zero.
        step(11, 13, 0);
        step(17, 19, 0);
        step(16'hffff, 16'hffff, 1);
        flush;
        if (acc !== 36'b0) $fatal(1, "Reset/flush failed");
        step(7, 9, 0);
        flush;
        if (acc !== 36'd63) $fatal(1, "Reset recovery failed");
        $display("PASS: reset with in-flight work, recovery");

        step(0, 0, 1);
        for (i = 0; i < RANDOM_CYCLES; i = i + 1) begin
            rng = next_random(rng); random_a = rng[15:0];
            rng = next_random(rng); random_b = rng[15:0];
            step(random_a, random_b, 0);
        end
        flush;
        $display("PASS: randomized stream (%0d pairs)", RANDOM_CYCLES);
        $display("PASS: %0d checked cycles; upper carries=%0d; wraps=%0d; resets=%0d",
                 checks, upper_carries, wraps, resets);
        $finish;
    end
endmodule
