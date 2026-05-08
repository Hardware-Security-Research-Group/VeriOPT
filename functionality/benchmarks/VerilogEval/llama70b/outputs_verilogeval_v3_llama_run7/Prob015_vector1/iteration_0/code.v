// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input [15:0] in,  // 16-bit input
    output [7:0] out_hi,  // 8-bit output for upper byte
    output [7:0] out_lo  // 8-bit output for lower byte
);

// Step 2: Define the internal signals and wires
// Although no internal signals or wires are needed for this simple module,
// we explicitly mention this step in the comments for clarity
// No internal signals or wires are defined here

// Step 3: Split the input half-word into upper and lower bytes
// This step is implemented using bit-slicing in the assign statements below

// Step 4: Implement the combinational logic
// Assign the upper byte to out_hi and the lower byte to out_lo
// Using bit-slicing to extract the upper and lower bytes
assign out_hi = in[15:8];  // Assign upper byte [15:8] to out_hi
assign out_lo = in[7:0];   // Assign lower byte [7:0] to out_lo

endmodule