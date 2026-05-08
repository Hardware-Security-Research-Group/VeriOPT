// Step 1: Module Declaration
// Declare the module TopModule with the specified input and output ports
module TopModule(
    // Define the input port 'in' as a 16-bit signal
    input [15:0] in,
    // Define the output ports 'out_hi' and 'out_lo' as 8-bit signals
    output [7:0] out_hi,
    output [7:0] out_lo
);

// Step 2: Signal Assignment
// Assign the upper 8 bits of the input signal 'in' to the output signal 'out_hi'
// Assign the lower 8 bits of the input signal 'in' to the output signal 'out_lo'
// Step 3: Bit-Slicing
// Use bit-slicing to extract the upper and lower 8 bits from the input signal 'in'
assign out_hi = in[15:8];  // Extract upper 8 bits
assign out_lo = in[7:0];   // Extract lower 8 bits

endmodule