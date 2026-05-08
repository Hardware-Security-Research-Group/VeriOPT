module TopModule(
    input [15:0] in, // Step 1: Define the module interface - input port "in" with a width of 16 bits
    output [7:0] out_hi, // Step 1: Define the module interface - output port "out_hi" with a width of 8 bits
    output [7:0] out_lo // Step 1: Define the module interface - output port "out_lo" with a width of 8 bits
);

// Step 2: Split the input into upper and lower bytes
// Use bit-slicing to extract the upper byte (bits [15:8]) from the input "in"
wire [7:0] upper_byte = in[15:8]; // Extract upper byte
// Use bit-slicing to extract the lower byte (bits [7:0]) from the input "in"
wire [7:0] lower_byte = in[7:0]; // Extract lower byte

// Step 3: Assign the extracted bytes to the output ports
// Assign the upper byte to the output port "out_hi"
assign out_hi = upper_byte; // Assign upper byte to out_hi
// Assign the lower byte to the output port "out_lo"
assign out_lo = lower_byte; // Assign lower byte to out_lo

// Step 4: Implement the module
// (already implemented in the above code)

endmodule