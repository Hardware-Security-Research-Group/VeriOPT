// Step 1: Declare the module TopModule with input and output ports
module TopModule(
    input [15:0] in,  // 16-bit input signal
    output [7:0] out_hi,  // 8-bit output signal for upper byte
    output [7:0] out_lo  // 8-bit output signal for lower byte
);

// Step 2: Split the input half-word into upper and lower bytes
// Use bit-slicing to extract the upper 8 bits (15:8) of the input signal in
assign out_hi = in[15:8];  // Step 2: Extract upper 8 bits
// Use bit-slicing to extract the lower 8 bits (7:0) of the input signal in
assign out_lo = in[7:0];  // Step 2: Extract lower 8 bits

// Step 3: Implement the combinational logic
// No additional combinational logic is required, as the assignments above
// already implement the required functionality

// Step 4: Ensure the module is combinational
// The module only uses combinational logic (assignments) and does not contain
// any sequential logic, so this step is implicitly satisfied

endmodule