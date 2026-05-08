module TopModule(
    input [1023:0] in,
    input [7:0] sel,
    output [3:0] out
);

// Step 1: Declare the module (already done above)

// Step 2: Calculate the input index
// Calculate the index of the 4-bit input to be selected based on the sel value
wire [10:0] index;
assign index = sel * 4;

// Step 3: Extract the selected 4-bit input
// Extract the selected 4-bit input from the 1024-bit input vector using the calculated index
wire [3:0] selected_input;
assign selected_input = in[index + 3 : index];

// Step 4: Assign the selected input to the output
// Assign the extracted 4-bit input to the output port out
assign out = selected_input;

// Step 5: Handle the case where sel is out of range
// Since there are 256 possible inputs (0 to 255), ensure that the sel value is within the valid range (0 to 255)
// If the sel value is out of range, assign a default value to the output port out
// However, this step can be skipped as the sel value is 8 bits and can represent values up to 255

// Step 6: Implement the logic in Verilog code (already done above)

endmodule