module TopModule (
    input wire a,       // Selector input a for the 4-to-1 multiplexer
    input wire b,       // Selector input b for the 4-to-1 multiplexer
    input wire c,       // Input signal c
    input wire d,       // Input signal d
    output wire [3:0] mux_in // 4-bit output for the 4-to-1 multiplexer
);

// Decode c, d combinations to determine what each mux_in[i] should be
wire cd_00, cd_01, cd_10, cd_11;
assign cd_00 = ~c & ~d;
assign cd_01 = ~c & d;
assign cd_10 = c & ~d;
assign cd_11 = c & d;

// Fix: Correct logic for mux_in[3:0] based on accurate interpretation of the Karnaugh map
// For ab = 00, mux_in[0] should be 1 when (c,d) = 10, 01, 11
assign mux_in[0] = cd_10 | cd_01 | cd_11;

// For ab = 01, mux_in[1] should be 0 for all (c,d) combinations
assign mux_in[1] = 0;

// For ab = 11, mux_in[2] should be 1 when (c,d) = 11, 00, 10
assign mux_in[2] = cd_11 | cd_00 | cd_10;

// For ab = 10, mux_in[3] should be 1 when (c,d) = 10, 00, 11
assign mux_in[3] = cd_10 | cd_00 | cd_11;

endmodule