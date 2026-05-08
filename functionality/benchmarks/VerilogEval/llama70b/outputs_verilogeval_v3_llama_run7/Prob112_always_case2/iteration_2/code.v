// Step 1: Define the Module Interface
module TopModule(
    input [3:0] in,  // input port 'in' as a 4-bit vector
    output reg [1:0] pos  // output port 'pos' as a 2-bit vector
);

// Step 2: Determine the Priority Encoder Logic
// No additional code needed for this step, just a comment to explain the logic

// Step 3: Implement the Combinational Logic
// Use a case statement to handle all possible input values
always @(*) begin
    // Step 3: Use a case statement to output the position of the first 1 bit
    case (in)
        // Check for input 4'b1000
        4'b1000: pos = 2'b11;  // Position 3
        // Check for input 4'b0100
        4'b0100: pos = 2'b10;  // Position 2
        // Check for input 4'b0010
        4'b0010: pos = 2'b01;  // Position 1
        // Check for input 4'b0001
        4'b0001: pos = 2'b00;  // Position 0
        // Default case: handle all other input values
        default: pos = 2'b00;  // Output 0 if no 1 bit is found
    endcase
end

// Fix: Changed the always block to use a case statement to handle all possible input values
// Fix: Added a default case to handle all other input values

endmodule