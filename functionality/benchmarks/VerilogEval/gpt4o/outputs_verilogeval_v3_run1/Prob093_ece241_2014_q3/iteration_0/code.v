module TopModule (
    input c,
    input d,
    output [3:0] mux_in
);

    // Step 4: Define logic for mux_in[0]
    // mux_in[0] = 1 if c = 1; otherwise, 0.
    assign mux_in[0] = c;

    // Step 4: Define logic for mux_in[1]
    // mux_in[1] is always 0.
    assign mux_in[1] = 1'b0;

    // Step 4: Define logic for mux_in[2]
    // mux_in[2] = 1 if c = 1 and d = 1; otherwise, 0.
    assign mux_in[2] = c & d;

    // Step 4: Define logic for mux_in[3]
    // mux_in[3] = 1 if c = 1 or (c = 0 and d = 0); otherwise, 0.
    assign mux_in[3] = c | (~c & ~d);

endmodule