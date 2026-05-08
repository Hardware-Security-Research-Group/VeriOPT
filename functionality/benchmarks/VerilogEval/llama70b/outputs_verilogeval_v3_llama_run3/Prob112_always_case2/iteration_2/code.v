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
            // Convert the bit position to a 2-bit binary number
            case (i)
                3: pos = 2'b11; // Fix: Output position 3
                2: pos = 2'b10; // Fix: Output position 2
                1: pos = 2'b01; // Fix: Output position 1
                0: pos = 2'b00; // Fix: Output position 0
            endcase
            // Fix: Terminate the loop when a high bit is found
            break; 
        end
    end
end

// Step 6: Implement the Logic in Verilog
// The logic is already implemented above

endmodule