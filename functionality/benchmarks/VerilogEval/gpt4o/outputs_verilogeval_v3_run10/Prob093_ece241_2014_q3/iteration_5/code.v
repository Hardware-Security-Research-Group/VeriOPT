// Implementing the TopModule to satisfy the given Karnaugh map using multiplexers
module TopModule(
    input c,           // Input c
    input d,           // Input d
    output [3:0] mux_in // 4-bit output for mux_in
);

// Intermediate signals for logic
wire not_c, not_d;
wire cd; 

// Compute complements
assign not_c = ~c;      
assign not_d = ~d;      

// Compute necessary logic
assign cd = c & d;

// Assign values to mux_in based on the corrected logic
// Fix: Corrected logic for mux_in[0]
assign mux_in[0] = (~c & d) | c;  // Correct logic as per K-map

assign mux_in[1] = 1'b0;          // Already correct (no change needed)

// Fix: Corrected logic for mux_in[2]
assign mux_in[2] = cd;            // c & d for mux_in[2]

// Fix: Corrected logic for mux_in[3]
assign mux_in[3] = ~c | cd;       // ~c | (c & d) for mux_in[3]

endmodule