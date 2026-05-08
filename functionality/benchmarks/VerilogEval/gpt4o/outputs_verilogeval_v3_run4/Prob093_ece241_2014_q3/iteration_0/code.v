module TopModule (
    input c,
    input d,
    output [3:0] mux_in
);

// Step 3.1: Implement mux_in[0] and mux_in[3] using a 2-to-1 multiplexer
// Use 'd' as the select line for the multiplexer
// mux_in[0] = d' + c
// mux_in[3] = d' + c
wire mux_in_0_3;
assign mux_in_0_3 = (~d) | c; // This is equivalent to d' + c

// Assign mux_in[0] and mux_in[3] using the multiplexer's output
assign mux_in[0] = mux_in_0_3;
assign mux_in[3] = mux_in_0_3;

// Sub-step 3.2: Directly assign mux_in[1] to 0
assign mux_in[1] = 1'b0;

// Sub-step 3.3: Directly assign mux_in[2] to c
assign mux_in[2] = c;

endmodule