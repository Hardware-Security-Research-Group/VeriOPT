module TopModule(
    input [7:0] in,
    output [2:0] pos
);

// Step 1: Define the module interface (already done in the module declaration)

// Step 2: Initialize variables and parameters
// Define any necessary parameters, such as the width of the input and output vectors
parameter WIDTH = 8; // Width of the input vector
reg [2:0] position; // Internal variable to store the position of the first 1 bit

// Step 3: Implement the priority encoder logic
// Use a case statement or a series of if-else statements to check each bit of the input vector from least significant to most significant
always @(*) begin
    // Initialize position to 0
    position = 3'd0; 
    // Check each bit of the input vector from least significant to most significant
    if (in[0]) position = 3'd0; // Check bit 0
    else if (in[1]) position = 3'd1; // Check bit 1
    else if (in[2]) position = 3'd2; // Check bit 2
    else if (in[3]) position = 3'd3; // Check bit 3
    else if (in[4]) position = 3'd4; // Check bit 4
    else if (in[5]) position = 3'd5; // Check bit 5
    else if (in[6]) position = 3'd6; // Check bit 6
    else if (in[7]) position = 3'd7; // Check bit 7
end

// Step 4: Handle the output encoding
// Since the output is 3 bits, the position of the first 1 bit can be directly encoded in binary for positions 0-7
// No additional logic is required for this step

// Step 5: Assign the output
// Based on the position of the first 1 bit in the input vector, assign the corresponding binary value to the output port 'pos'
assign pos = position;

endmodule