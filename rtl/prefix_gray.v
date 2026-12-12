
module prefix_gray (
    input g_high,
    input p_high,
    input g_low,
    output g_out
);

    wire temp;

    and (temp, p_high, g_low);
    or  (g_out, g_high, temp);

endmodule
