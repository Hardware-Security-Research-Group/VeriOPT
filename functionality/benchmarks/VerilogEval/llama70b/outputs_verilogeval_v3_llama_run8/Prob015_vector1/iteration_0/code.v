module TopModule(
    input [15:0] in,  // Step 1: Module Declaration - Input port: in (16 bits)
    output [7:0] out_hi,  // Step 1: Module Declaration - Output port: out_hi (8 bits)
    output [7:0] out_lo  // Step 1: Module Declaration - Output port: out_lo (8 bits)
);

// Step 2: Input Signal - Identify the input signal in and its bit range [15:0]
// The input signal in is already declared as a 16-bit signal

// Step 3: Output Signal - Identify the output signals out_hi and out_lo and their bit ranges [7:0]
// The output signals out_hi and out_lo are already declared as 8-bit signals

// Step 4: Bit Extraction - Extract the upper byte [15:8] and lower byte [7:0] from the input signal in
assign out_hi = in[15:8];  // Extract upper byte [15:8] and assign to out_hi
assign out_lo = in[7:0];   // Extract lower byte [7:0] and assign to out_lo

// Step 5: Assignment - Assign the extracted upper byte to out_hi and the extracted lower byte to out_lo
// The assignments are done in the previous step using the assign statements

// Step 6: Combinational Logic - Ensure that the module implements a combinational circuit
// The module implements a combinational circuit as it only depends on the current input values

endmodule