// The module 'TopModule' implements a 4-bit priority encoder
module TopModule (
    // Define the input port 'in' as a 4-bit vector
    input [3:0] in,
    // Define the output port 'pos' as a 2-bit vector
    output reg [1:0] pos
);

// Step 1: Define the Module Interface
// The interface is defined above with the correct input and output ports

// Step 2: Determine the Priority Encoding Logic
// Identify the priority encoding rules
// If none of the input bits are high, output 0
// Otherwise, output the position of the first 1 bit in the input vector

// Step 3: Implement the Priority Encoding Logic
// Use combinational logic to implement the priority encoding rules
// Use a loop to find the most significant 1 bit in the input vector
always @(*) begin
    // Initialize the output to 0
    pos = 2'b00;
    // Check if the input vector is all zeros
    if (in == 4'b0000) begin
        // If the input vector is all zeros, output 0
        pos = 2'b00;
    end else begin
        // Check each bit in the input vector from most significant to least significant
        for (int i = 3; i >= 0; i--) begin
            // If the current bit is 1, output its position
            if (in[i] == 1'b1) begin
                // Calculate the output value based on the position of the most significant 1 bit
                // The position is calculated as 2'b11 for bit 3, 2'b10 for bit 2, 2'b01 for bit 1, and 2'b00 for bit 0
                pos = i[1:0];
                // Break out of the loop since we've found the first 1 bit
                break;
            end
        end
    end
end

// Step 4: Assign Output Values
// The output value is assigned to the 'pos' port based on the priority encoding logic
// This is handled in the always block above

// Step 5: Handle Edge Cases
// Handle the case where none of the input bits are high (i.e., input is zero)
// This case is handled in the always block above, where the output is initialized to 0

endmodule