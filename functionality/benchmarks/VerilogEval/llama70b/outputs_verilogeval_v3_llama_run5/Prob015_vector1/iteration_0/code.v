module TopModule(
    input [15:0] in,  // Step 1: Declare the input port
    output [7:0] out_hi,  // Step 1: Declare the output port out_hi
    output [7:0] out_lo  // Step 1: Declare the output port out_lo
);

// Step 2: Split the input into lower and upper bytes
// We can use Verilog's bit-slicing to extract the lower and upper bytes
// Step 3: Assign the outputs
assign out_lo = in[7:0];  // Step 3: Assign the lower byte to out_lo
// This line is implementing the combinational logic for out_lo

assign out_hi = in[15:8];  // Step 3: Assign the upper byte to out_hi
// This line is implementing the combinational logic for out_hi

// Step 4: Implement the combinational logic
// Since this is a simple assignment, the combinational logic is already implemented above

endmodule