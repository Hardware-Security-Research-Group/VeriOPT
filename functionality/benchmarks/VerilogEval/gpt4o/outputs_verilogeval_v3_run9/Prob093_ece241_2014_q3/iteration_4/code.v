module TopModule (
    input wire c,    // Input c
    input wire d,    // Input d
    output wire [3:0] mux_in // 4-bit output mux_in
);
    // Fix for mux_in[0]: Corrected logic based on K-map analysis
    // mux_in[0] should be 1 when cd = 01, 11, 10
    assign mux_in[0] = (d & ~c) | (c & d) | (c & ~d);

    // mux_in[1]: ab = 01 -> From the K-map, output is always 0
    assign mux_in[1] = 1'b0; // No change needed

    // Fix for mux_in[2]: Corrected logic based on K-map analysis
    // mux_in[2] should be 1 when cd = 11
    assign mux_in[2] = (c & d);

    // Fix for mux_in[3]: Corrected logic based on K-map analysis
    // mux_in[3] should be 1 when cd = 00, 11, 10
    assign mux_in[3] = (~c & ~d) | (c & d) | (c & ~d);

endmodule