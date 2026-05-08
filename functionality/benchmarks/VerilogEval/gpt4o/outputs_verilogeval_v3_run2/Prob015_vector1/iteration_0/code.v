// Step 1: Module Declaration
module TopModule (
    input [15:0] in,      // Step 2: Declare a 16-bit input port
    output [7:0] out_hi,  // Step 2: Declare an 8-bit output port for the upper byte
    output [7:0] out_lo   // Step 2: Declare an 8-bit output port for the lower byte
);

// Step 3: Combinational Logic
// Assign the upper 8 bits of 'in' to 'out_hi'
assign out_hi = in[15:8];

// Assign the lower 8 bits of 'in' to 'out_lo'
assign out_lo = in[7:0];

// Step 4: End Module
endmodule