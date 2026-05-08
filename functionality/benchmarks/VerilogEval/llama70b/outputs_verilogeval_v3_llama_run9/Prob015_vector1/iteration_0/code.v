module TopModule(
    input [15:0] in, 
    output [7:0] out_hi, 
    output [7:0] out_lo
);

// Step 1: Define the module interface
// The module interface has already been defined in the module declaration above

// Step 2: Split the input half-word into upper and lower bytes
// Use bit-slicing to extract the upper and lower bytes from the input "in"
wire [7:0] upper_byte = in[15:8]; // Upper byte: bits [15:8] of "in"
wire [7:0] lower_byte = in[7:0];  // Lower byte: bits [7:0] of "in"

// Step 3: Assign the upper and lower bytes to the output ports
// Assign the upper byte to the output port "out_hi"
// Assign the lower byte to the output port "out_lo"
assign out_hi = upper_byte; // Assign the upper byte to out_hi
assign out_lo = lower_byte;  // Assign the lower byte to out_lo

// Step 4: Implement the combinational logic
// Since this is a simple assignment, no additional logic is required
// The module is now complete

endmodule