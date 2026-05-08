module TopModule (
    input wire c,       // Input signal c
    input wire d,       // Input signal d
    output wire [3:0] mux_in // 4-bit output for the 4-to-1 multiplexer
);

// Intermediate signals for the 2-to-1 multiplexers
wire mux0_out, mux1_out, mux2_out, mux3_out;

// Step 1: Determine Output Values for Each Selector State Using Given Karnaugh Map
// For ab = 00, mux_in[0] = 1 when (c,d) = 10, 11, 01, 10
assign mux_in[0] = (c & ~d) | (c & d) | (~c & d);

// For ab = 01, mux_in[1] = 0 for all (c,d) combinations
assign mux_in[1] = 0;

// For ab = 11, mux_in[2] = 1 when (c,d) = 11, 10
assign mux_in[2] = (c & d) | (c & ~d);

// For ab = 10, mux_in[3] = 1 when (c,d) = 10, 00
assign mux_in[3] = (~c & ~d) | (c & ~d);

endmodule