// Step 1: Define the module TopModule
module TopModule(
  input c,
  input d,
  output [3:0] mux_in
);

// Step 2: Identify the required logic
// We need to implement the following logic:
// mux_in[0] = 0
// mux_in[1] = c && !d
// mux_in[2] = c && d
// mux_in[3] = c && (d || !d)

// Step 3: Determine the 2-to-1 multiplexers
// We need 2-to-1 multiplexers for mux_in[1], mux_in[2], and mux_in[3]
wire mux_in_1, mux_in_2, mux_in_3;

// Step 4: Implement the 2-to-1 multiplexers
// For mux_in[1]
// assign mux_in_1 = c ? (!d) : 0;
// For mux_in[2]
// assign mux_in_2 = c ? d : 0;
// For mux_in[3]
// assign mux_in_3 = c ? (d || !d) : 0;

// Using 2-to-1 multiplexers
// For mux_in[1]
assign mux_in_1 = c ? (!d) : 0;
assign mux_in_2 = c ? d : 0;
assign mux_in_3 = c ? 1'b1 : 0;

// Step 5: Assign the outputs
assign mux_in[0] = 1'b0;
assign mux_in[1] = mux_in_1;
assign mux_in[2] = mux_in_2;
assign mux_in[3] = mux_in_3;

endmodule