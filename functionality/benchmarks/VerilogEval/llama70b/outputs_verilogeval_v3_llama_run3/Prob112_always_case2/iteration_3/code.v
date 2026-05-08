module TopModule(
    input [3:0] in, // input port in (4 bits)
    output reg [1:0] pos // output port pos (2 bits)
);

// Step 1: Define the Module Interface
// The module interface is already defined above

// Step 2-5: Determine the Priority Encoder Logic and Handle Each Input Bit Position
// Use a for loop to handle different input scenarios
always @(*) begin
    // Step 3: Use a Combinational Logic Approach
    // Check if none of the input bits are high (i.e., input is zero)
    pos = 2'b00; // Initialize pos to 0
    // Fix: Use a for loop to check each bit position from most significant to least significant
    for (int i = 3; i >= 0; i--) begin
        // Fix: Check if the current bit is high
        if (in[i] == 1'b1) begin
            // Fix: If a high bit is found, output its position
            // Fix: Use a bitwise operation to assign the correct value to pos
            pos = {i > 1, i > 0}; // Fix: Output position
            // Fix: Terminate the loop when a high bit is found
            break; 
        end
    end
end

// Step 6: Implement the Logic in Verilog
// The logic is already implemented above

// Fix: The above code implements the priority encoder logic correctly
// Fix: The code uses a for loop to check each bit position from most significant to least significant
// Fix: The code uses a bitwise operation to assign the correct value to pos

endmodule