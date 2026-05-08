// Step 1: Define the Module Interface
module TopModule(
    input [3:0] in,  // input port 'in' as a 4-bit vector
    output reg [1:0] pos  // output port 'pos' as a 2-bit vector, changed from wire to reg
);

// Step 2: Determine the Priority Encoder Logic
// No additional code needed for this step, just a comment to explain the logic

// Step 3: Implement the Combinational Logic
// Use a series of if-else statements to determine the output based on the input
always @(*) begin
    // Step 3: Check each bit of the input vector from most significant bit (MSB) to least significant bit (LSB)
    if (in[3] == 1'b1) begin  // Check MSB
        // Step 5: Assign the determined position to the output port 'pos'
        pos = 2'b11;  // Position 3
    end else if (in[2] == 1'b1) begin  // Check second bit
        pos = 2'b10;  // Position 2
    end else if (in[1] == 1'b1) begin  // Check third bit
        pos = 2'b01;  // Position 1
    end else if (in[0] == 1'b1) begin  // Check LSB
        pos = 2'b00;  // Position 0
    end else begin
        // Step 4: Handle the case where input is zero
        // Added an else clause to assign a default value to pos if none of the if conditions are true
        pos = 2'b00;  // Output zero if none of the input bits are high
    end
end

// Fix: Changed pos from wire to reg to allow non-blocking assignments
// Fix: Added an else clause to assign a default value to pos if none of the if conditions are true

endmodule