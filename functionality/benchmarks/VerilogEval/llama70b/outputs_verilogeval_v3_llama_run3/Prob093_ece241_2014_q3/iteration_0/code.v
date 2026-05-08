// Step 1: Define the module TopModule with the required inputs and outputs
module TopModule(
    input c,
    input d,
    output [3:0] mux_in
);

// Step 2: Determine the logic required for each bit of mux_in based on the Karnaugh map
// mux_in[0] (ab = 00): c when d is 0, 0 when d is 1
// mux_in[1] (ab = 01): always 0
// mux_in[2] (ab = 11): c when d is 1, 0 when d is 0
// mux_in[3] (ab = 10): always c

// Step 3: Implement the logic using 2-to-1 multiplexers
// mux_in[0] = c when d is 0, 0 when d is 1
// Step 4: Implement the logic for mux_in[0]
assign mux_in[0] = d ? 1'b0 : c; // Implementing the logic for mux_in[0]

// Step 5: Implement the logic for mux_in[1]
// mux_in[1] = always 0
assign mux_in[1] = 1'b0; // Implementing the logic for mux_in[1]

// Step 6: Implement the logic for mux_in[2]
// mux_in[2] = c when d is 1, 0 when d is 0
assign mux_in[2] = d ? c : 1'b0; // Implementing the logic for mux_in[2]

// Step 7: Implement the logic for mux_in[3]
// mux_in[3] = always c
assign mux_in[3] = c; // Implementing the logic for mux_in[3]

endmodule