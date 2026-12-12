
module prefix_black (
    input g_high,
    input p_high,
    input g_low,
    input p_low,
    output g_out,
    output p_out
);

    wire temp;

    and (temp, p_high, g_low);
    or  (g_out, g_high, temp);

    and (p_out, p_high, p_low);

endmodule
