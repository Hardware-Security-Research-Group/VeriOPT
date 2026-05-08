// Step 1: Define the Module Interface
module TopModule(
    input [3:0] in,  // input port 'in' as a 4-bit vector
    output reg [1:0] pos  // output port 'pos' as a 2-bit vector
);

// Step 2: Determine the Priority Encoder Logic
// No additional code needed for this step, just a comment to explain the logic

// Step 3: Implement the Combinational Logic
// Use a priority encoder logic that checks the input bits from most significant to least significant
always @(*) begin
    // Initialize pos to 0
    pos = 2'b00;  // Fix: Initialize pos to 0
    // Check the input bits from most significant to least significant
    if (in[3] == 1'b1) begin  // Check MSB
        // Step 5: Assign the determined position to the output port 'pos'
        pos = 2'b11;  // Position 3
    end else if (in[2] == 1'b1) begin  // Check second bit
        pos = 2'b10;  // Position 2
    end else if (in[1] == 1'b1) begin  // Check third bit
        pos = 2'b01;  // Position 1
    end else if (in[0] == 1'b1) begin  // Check LSB
        pos = 2'b00;  // Position 0
    end
    // No need for an else clause, as pos is already initialized to 0
end

// Fix: Initialize pos to 0 to handle the case where no input bits are 1
// Fix: Use a priority encoder logic that checks the input bits from most significant to least significant

endmodule