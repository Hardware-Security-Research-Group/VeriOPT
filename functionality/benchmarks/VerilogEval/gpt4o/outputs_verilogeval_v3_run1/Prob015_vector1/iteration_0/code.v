// Module declaration for TopModule
module TopModule(
    input [15:0] in,      // 16-bit input
    output [7:0] out_hi,  // 8-bit output for upper byte
    output [7:0] out_lo   // 8-bit output for lower byte
);

// Step 1: Declare the module named TopModule with specified input and output ports

// Step 2: Define input and output ports
// - Input port: 16-bit input named 'in' already declared
// - Output ports: 8-bit outputs named 'out_hi' and 'out_lo' already declared

// Step 3: Implement combinational logic
// - Split the input: Assign the upper 8 bits of the input 'in' to 'out_hi'
assign out_hi = in[15:8];

// - Split the input: Assign the lower 8 bits of the input 'in' to 'out_lo'
assign out_lo = in[7:0];

// Step 4: Comments and Documentation
// - Comments added to indicate the purpose of each step

endmodule