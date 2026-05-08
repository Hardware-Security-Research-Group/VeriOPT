// The module 'TopModule' implements a 4-bit priority encoder
module TopModule (
    // Define the input port 'in' as a 4-bit vector
    input [3:0] in,
    // Define the output port 'pos' as a 2-bit vector
    // Fix: Changed output type from 'wire' to 'reg' to match testbench declaration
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
// Use if-else statements to handle each possible input combination
always @(*) begin
    // Step 4: Assign Output Values
    // Assign the output value to the 'pos' port based on the priority encoding logic
    // Check for the first 1 bit in the input vector from most significant to least significant
    if (in[3] == 1'b1) begin
        // If the most significant bit is 1, output 3 (since we are using 0-based indexing)
        pos = 2'b11;
    end else if (in[2] == 1'b1) begin
        // If the second most significant bit is 1, output 2
        pos = 2'b10;
    end else if (in[1] == 1'b1) begin
        // If the second least significant bit is 1, output 1
        pos = 2'b01;
    end else if (in[0] == 1'b1) begin
        // If the least significant bit is 1, output 0
        pos = 2'b00;
    end else begin
        // If none of the input bits are high, output 0
        pos = 2'b00;
    end
end

// Step 5: Handle Edge Cases
// Handle the case where none of the input bits are high (i.e., input is zero)
// This case is already handled in the if-else statement above

endmodule