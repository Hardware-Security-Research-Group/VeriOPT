// Implementing the TopModule to satisfy the given Karnaugh map using multiplexers
module TopModule(
    input c,           // Input c
    input d,           // Input d
    output [3:0] mux_in // 4-bit output for mux_in
);

// Step 2: Define Intermediate Signals
wire not_d;  // Complement of d
wire cd;     // c AND d

// Step 3: Implement necessary logic
assign not_d = ~d;       // Compute d'
assign cd = c & d;       // Compute c AND d

// Step 4: Assign Values to mux_in
assign mux_in[0] = c | not_d; // mux_in[0] = c + d'
assign mux_in[1] = 1'b0;      // mux_in[1] = 0 (constant)
assign mux_in[2] = cd;        // mux_in[2] = c * d
assign mux_in[3] = c | d;     // mux_in[3] = c + d

// Step 5: Logic verification is implicit as assignment directly follows K-map

endmodule