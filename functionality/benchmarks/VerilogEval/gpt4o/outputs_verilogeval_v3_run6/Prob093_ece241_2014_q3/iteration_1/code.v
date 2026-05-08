module TopModule(
    input c,
    input d,
    output [3:0] mux_in
);

    // Fix for mux_in[0]:
    // Correct implementation based on K-map: 1 for cd = 10, 11, 01
    assign mux_in[0] = (c & d) | (~c & d) | (c & ~d);

    // Fix for mux_in[1]:
    // Correct implementation based on K-map: 1 for cd = 00
    assign mux_in[1] = ~c & ~d;

    // Fix for mux_in[2]:
    // Correct implementation based on K-map: 1 for cd = 11, 10
    assign mux_in[2] = c | d;

    // Fix for mux_in[3]:
    // Correct implementation based on K-map: 1 for cd = 10, 11, 00
    assign mux_in[3] = (~c & ~d) | (c & d) | (c & ~d);

endmodule